// Shaye Couture — Cloudflare Pages Function
//
// Replaces the old Vercel Edge Function (api/[...path].js). The Google Apps
// Script backend is gone: bookings and availability are now read/written
// directly against Cloudflare D1 (binding `DB`). File uploads (valid ID /
// payment proof) go to Cloudflare R2 (binding `UPLOADS`) instead of being
// forwarded as base64 to Apps Script. The dress catalog lives in real tables
// (`dresses`, `dress_styles`, `dress_colors`) — one row per dress/style/color,
// not a single JSON blob.

const COOKIE_NAME = "shaye_owner_session";
const encoder = new TextEncoder();

function toBase64Url(bytes) {
  let binary = "";
  for (const b of bytes) binary += String.fromCharCode(b);
  return btoa(binary).replace(/\+/g, "-").replace(/\//g, "_").replace(/=+$/g, "");
}
function fromBase64Url(value) {
  const base64 = value.replace(/-/g, "+").replace(/_/g, "/") + "=".repeat((4 - (value.length % 4)) % 4);
  const binary = atob(base64);
  return Uint8Array.from(binary, (c) => c.charCodeAt(0));
}
async function hmac(value, secret) {
  const key = await crypto.subtle.importKey("raw", encoder.encode(secret), { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
  return new Uint8Array(await crypto.subtle.sign("HMAC", key, encoder.encode(value)));
}
async function makeSession(secret) {
  const payload = toBase64Url(
    encoder.encode(JSON.stringify({ exp: Date.now() + 8 * 60 * 60 * 1000, nonce: crypto.randomUUID() })),
  );
  return `${payload}.${toBase64Url(await hmac(payload, secret))}`;
}
async function validSession(request, secret) {
  const raw = request.headers.get("Cookie") || "";
  const token = raw
    .split(";")
    .map((x) => x.trim())
    .find((x) => x.startsWith(COOKIE_NAME + "="))
    ?.slice(COOKIE_NAME.length + 1);
  if (!token) return false;
  const [payload, signature] = token.split(".");
  if (!payload || !signature) return false;
  try {
    const key = await crypto.subtle.importKey("raw", encoder.encode(secret), { name: "HMAC", hash: "SHA-256" }, false, ["verify"]);
    if (!(await crypto.subtle.verify("HMAC", key, fromBase64Url(signature), encoder.encode(payload)))) return false;
    const data = JSON.parse(new TextDecoder().decode(fromBase64Url(payload)));
    return data.exp > Date.now();
  } catch {
    return false;
  }
}
function timingSafeEqual(a, b) {
  let diff = a.length ^ b.length;
  for (let i = 0; i < Math.max(a.length, b.length); i++) diff |= (a[i] || 0) ^ (b[i] || 0);
  return diff === 0;
}

// ---- Owner password (D1-backed, PBKDF2) -----------------------------------
//
// OWNER_PASSWORD (env secret) is only a bootstrap value for the very first
// login. Once a password is set via "change password", it's stored as a
// salted PBKDF2 hash in the `kv_store` table and takes precedence, so it can
// be changed at runtime without redeploying or touching secrets.

const OWNER_PASSWORD_HASH_KEY = "owner_password_hash";
const PBKDF2_ITERATIONS = 100_000;

async function derivePasswordHash(password, salt, iterations = PBKDF2_ITERATIONS) {
  const key = await crypto.subtle.importKey("raw", encoder.encode(password), { name: "PBKDF2" }, false, ["deriveBits"]);
  const bits = await crypto.subtle.deriveBits(
    { name: "PBKDF2", salt, iterations, hash: "SHA-256" },
    key,
    256,
  );
  return new Uint8Array(bits);
}

async function hashPassword(password) {
  const salt = crypto.getRandomValues(new Uint8Array(16));
  const hash = await derivePasswordHash(password, salt);
  return `${PBKDF2_ITERATIONS}.${toBase64Url(salt)}.${toBase64Url(hash)}`;
}

async function verifyPasswordHash(password, stored) {
  const [iterationsRaw, saltB64, hashB64] = stored.split(".");
  const iterations = Number(iterationsRaw);
  if (!iterations || !saltB64 || !hashB64) return false;
  const salt = fromBase64Url(saltB64);
  const expected = fromBase64Url(hashB64);
  const actual = await derivePasswordHash(password, salt, iterations);
  return timingSafeEqual(actual, expected);
}

async function getStoredPasswordHash(env) {
  const row = await env.DB.prepare("SELECT value FROM kv_store WHERE key = ?").bind(OWNER_PASSWORD_HASH_KEY).first();
  return row?.value || null;
}

async function setStoredPasswordHash(env, hash) {
  await env.DB.prepare(
    "INSERT INTO kv_store (key, value) VALUES (?, ?) ON CONFLICT(key) DO UPDATE SET value = excluded.value",
  )
    .bind(OWNER_PASSWORD_HASH_KEY, hash)
    .run();
}

async function verifyOwnerPassword(env, password) {
  const storedHash = await getStoredPasswordHash(env);
  if (storedHash) return verifyPasswordHash(password, storedHash);
  // Bootstrap path: no password has been set via the dashboard yet, fall
  // back to the OWNER_PASSWORD secret.
  const expected = env.OWNER_PASSWORD || "";
  if (expected.length < 12) return false;
  return timingSafeEqual(encoder.encode(String(password || "")), encoder.encode(expected));
}
function json(status, body, headers = {}) {
  const h = new Headers(headers);
  h.set("content-type", "application/json; charset=utf-8");
  h.set("cache-control", "no-store");
  return new Response(JSON.stringify(body), { status, headers: h });
}
async function readBody(request) {
  try {
    return await request.json();
  } catch {
    return {};
  }
}
function newId(prefix) {
  return `${prefix}_${Date.now()}_${crypto.randomUUID().slice(0, 8)}`;
}

// ---- R2-backed uploads (valid ID / payment proof) ------------------------

async function storeUpload(env, bucketKeyPrefix, file) {
  if (!file?.data) return null;
  if (!env.UPLOADS) throw new Error("Uploads storage is not configured. Bind an R2 bucket named UPLOADS.");
  const bytes = fromBase64Url(file.data.replace(/\+/g, "-").replace(/\//g, "_"));
  const key = `${bucketKeyPrefix}/${newId("f")}-${(file.name || "upload").replace(/[^a-zA-Z0-9._-]/g, "_")}`;
  await env.UPLOADS.put(key, bytes, {
    httpMetadata: { contentType: file.mimeType || "application/octet-stream" },
  });
  return key;
}

// ---- Catalog (D1 tables: dresses, dress_styles, dress_colors) --------------

async function readCatalog(env) {
  const [dresses, styles, colors] = await Promise.all([
    env.DB.prepare("SELECT * FROM dresses ORDER BY createdAt ASC").all(),
    env.DB.prepare("SELECT name FROM dress_styles ORDER BY name ASC").all(),
    env.DB.prepare("SELECT name FROM dress_colors ORDER BY name ASC").all(),
  ]);
  return {
    dresses: dresses.results,
    styles: styles.results.map((r) => r.name),
    colors: colors.results.map((r) => r.name),
  };
}

async function addDress(env, d) {
  const id = newId("dress");
  const now = new Date().toISOString();
  await env.DB.prepare(
    `INSERT INTO dresses (id, name, code, category, style, size, status, price2, price3, image, image2, createdAt, updatedAt)
     VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?)`,
  )
    .bind(
      id,
      d.name || "",
      d.code || "",
      d.category || "",
      d.style || "Regular Collection",
      d.size || "",
      d.status || "Available",
      d.price2 || "",
      d.price3 || "",
      d.image || "",
      d.image2 || "",
      now,
      now,
    )
    .run();
  return { id };
}

async function updateDress(env, id, changes) {
  const existing = await env.DB.prepare("SELECT * FROM dresses WHERE id = ?").bind(id).first();
  if (!existing) throw new Error("Dress not found.");
  const merged = { ...existing, ...changes };
  const now = new Date().toISOString();
  await env.DB.prepare(
    `UPDATE dresses SET name = ?, code = ?, category = ?, style = ?, size = ?, status = ?, price2 = ?, price3 = ?,
       image = ?, image2 = ?, updatedAt = ? WHERE id = ?`,
  )
    .bind(
      merged.name || "",
      merged.code || "",
      merged.category || "",
      merged.style || "Regular Collection",
      merged.size || "",
      merged.status || "Available",
      merged.price2 || "",
      merged.price3 || "",
      merged.image || "",
      merged.image2 || "",
      now,
      id,
    )
    .run();
  return { ok: true };
}

async function removeDress(env, id) {
  await env.DB.prepare("DELETE FROM dresses WHERE id = ?").bind(id).run();
  return { ok: true };
}

async function addTag(env, table, name) {
  await env.DB.prepare(`INSERT OR IGNORE INTO ${table} (name) VALUES (?)`).bind(name).run();
  return { ok: true };
}

async function removeTag(env, table, name) {
  await env.DB.prepare(`DELETE FROM ${table} WHERE name = ?`).bind(name).run();
  return { ok: true };
}

// ---- Bookings (D1) ---------------------------------------------------------

function rowToBooking(row) {
  return {
    id: row.id,
    type: row.type,
    name: row.name,
    phone: row.phone,
    address: row.address,
    dress: row.dress,
    pickupDate: row.pickupDate,
    pickupTime: row.pickupTime,
    returnTime: row.returnTime,
    duration: row.duration,
    eventDate: row.eventDate,
    returnDate: row.returnDate,
    fulfillment: row.fulfillment,
    deliveryTime: row.deliveryTime,
    fittingRequested: !!row.fittingRequested,
    fittingDate: row.fittingDate,
    fittingTime: row.fittingTime,
    fittingDresses: row.fittingDresses,
    notes: row.notes,
    // validIdExternalUrl/paymentProofExternalUrl only exist on bookings
    // migrated from the pre-Cloudflare system (Google Drive links); new
    // bookings always use the R2-backed key instead.
    validIdUrl: row.validIdKey
      ? `/api/files/${encodeURIComponent(row.validIdKey)}`
      : row.validIdExternalUrl || null,
    paymentProofUrl: row.paymentProofKey
      ? `/api/files/${encodeURIComponent(row.paymentProofKey)}`
      : row.paymentProofExternalUrl || null,
    status: row.status,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  };
}

async function createBooking(env, body) {
  const id = newId("bk");
  const now = new Date().toISOString();
  const validIdKey = body.type !== "Fitting" ? await storeUpload(env, "valid-ids", body.validId) : null;
  const paymentProofKey = await storeUpload(env, "payment-proofs", body.paymentProof);
  const status = body.type === "Fitting" ? "Fitting request" : "Pending owner review";

  await env.DB.prepare(
    `INSERT INTO bookings
      (id, type, name, phone, address, dress, pickupDate, pickupTime, duration, eventDate, returnDate,
       returnTime, fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
       notes, validIdKey, paymentProofKey, status, createdAt, updatedAt)
     VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)`,
  )
    .bind(
      id,
      body.type,
      body.name,
      body.phone,
      body.address || "",
      body.dress || "",
      body.pickupDate || "",
      body.pickupTime || "",
      body.duration || null,
      body.eventDate || "",
      body.returnDate || "",
      body.returnTime || "",
      body.fulfillment || "",
      body.deliveryTime || "",
      body.fittingRequested ? 1 : 0,
      body.fittingDate || "",
      body.fittingTime || "",
      body.fittingDresses || "",
      body.notes || "",
      validIdKey,
      paymentProofKey,
      status,
      now,
      now,
    )
    .run();

  return { id };
}

const MIN_TURNAROUND_HOURS = 5;

function timeToMinutes(t) {
  const m = /^(\d{1,2}):(\d{2})/.exec(String(t || ""));
  if (!m) return null;
  return Number(m[1]) * 60 + Number(m[2]);
}

function hoursBetween(earlierTime, laterTime) {
  const a = timeToMinutes(earlierTime);
  const b = timeToMinutes(laterTime);
  if (a === null || b === null) return null;
  return (b - a) / 60;
}

// Finds a confirmed rental of the same dress whose date range genuinely
// overlaps the requested [pickupDate, returnDate]. A request that only
// touches an existing booking at a single boundary day (new pickup ==
// existing return, or new return == existing pickup) is allowed through if
// both sides recorded a time and the gap is >= MIN_TURNAROUND_HOURS —
// same-day dress turnover. Returns the conflicting row, or null if clear.
async function findDressConflict(env, dress, pickupDate, returnDate, pickupTime, returnTime) {
  if (!dress || !pickupDate || !returnDate) return null;
  // Any request that hasn't been declined occupies the dress for its dates —
  // not just ones the owner has already confirmed. Otherwise two customers
  // could both book the same dress/date while the first request is still
  // "Pending owner review".
  const { results } = await env.DB.prepare(
    `SELECT id, pickupDate, returnDate, pickupTime, returnTime FROM bookings
     WHERE dress = ? AND status != 'Declined' AND type != 'Fitting'
       AND pickupDate <= ? AND returnDate >= ?`,
  )
    .bind(dress, returnDate, pickupDate)
    .all();

  for (const row of results) {
    if (row.returnDate === pickupDate && row.pickupDate !== returnDate) {
      const gap = hoursBetween(row.returnTime, pickupTime);
      if (gap !== null && gap >= MIN_TURNAROUND_HOURS) continue;
      return row;
    }
    if (row.pickupDate === returnDate && row.returnDate !== pickupDate) {
      const gap = hoursBetween(returnTime, row.pickupTime);
      if (gap !== null && gap >= MIN_TURNAROUND_HOURS) continue;
      return row;
    }
    return row;
  }
  return null;
}

async function listBookings(env) {
  const { results } = await env.DB.prepare("SELECT * FROM bookings ORDER BY createdAt DESC").all();
  return { bookings: results.map(rowToBooking) };
}

async function updateBookingStatus(env, id, status) {
  const now = new Date().toISOString();
  const res = await env.DB.prepare("UPDATE bookings SET status = ?, updatedAt = ? WHERE id = ?")
    .bind(status, now, id)
    .run();
  if (res.meta.rows_written === 0) throw new Error("Booking not found.");
  return { ok: true };
}

const TIME_RE = /^([01]\d|2[0-3]):([0-5]\d)$/;

// Many bookings imported from the pre-existing spreadsheets (and some early
// live bookings made before pickup/return time fields existed) have no
// pickupTime/returnTime on file. Without a recorded return time, the
// same-day-turnover conflict check can't verify a safe gap and has to treat
// the whole day as busy. This lets the owner fill in the real times from the
// dashboard so same-day rebooking opens up correctly for those bookings.
async function updateBookingTimes(env, id, pickupTime, returnTime) {
  if (pickupTime !== undefined && pickupTime !== "" && !TIME_RE.test(pickupTime)) {
    throw new Error("Pickup time must be in HH:MM format.");
  }
  if (returnTime !== undefined && returnTime !== "" && !TIME_RE.test(returnTime)) {
    throw new Error("Return time must be in HH:MM format.");
  }
  const existing = await env.DB.prepare("SELECT pickupTime, returnTime FROM bookings WHERE id = ?").bind(id).first();
  if (!existing) throw new Error("Booking not found.");
  const nextPickupTime = pickupTime !== undefined ? pickupTime || null : existing.pickupTime;
  const nextReturnTime = returnTime !== undefined ? returnTime || null : existing.returnTime;
  const now = new Date().toISOString();
  await env.DB.prepare("UPDATE bookings SET pickupTime = ?, returnTime = ?, updatedAt = ? WHERE id = ?")
    .bind(nextPickupTime, nextReturnTime, now, id)
    .run();
  return { ok: true };
}

async function deleteBooking(env, id) {
  const row = await env.DB.prepare("SELECT validIdKey, paymentProofKey FROM bookings WHERE id = ?")
    .bind(id)
    .first();
  if (!row) throw new Error("Booking not found.");

  if (env.UPLOADS) {
    for (const key of [row.validIdKey, row.paymentProofKey]) {
      if (key) await env.UPLOADS.delete(key).catch(() => {});
    }
  }

  await env.DB.prepare("DELETE FROM bookings WHERE id = ?").bind(id).run();
  return { ok: true };
}

async function availability(env) {
  // Public endpoint: only expose what the booking calendar needs to block
  // dates, never customer PII (name/phone/address/uploads). Any request that
  // hasn't been declined blocks the date, not just ones already confirmed.
  const { results } = await env.DB.prepare(
    `SELECT type, status, dress, pickupDate, returnDate, returnTime FROM bookings
     WHERE status != 'Declined' AND type != 'Fitting'`,
  ).all();
  return { bookings: results };
}

// ---- Workers AI (customer chatbot, recommendations, admin assistant) ------

const DEFAULT_AI_CHAT_MODEL = "@cf/meta/llama-3.3-70b-instruct-fp8-fast";

async function runChatModel(env, messages) {
  if (!env.AI) throw new Error("AI is not configured. Add the Workers AI binding (AI) in wrangler.toml.");
  const model = env.AI_MODEL || DEFAULT_AI_CHAT_MODEL;
  const result = await env.AI.run(model, { messages, max_tokens: 600 });
  return (result?.response || "").trim();
}

function catalogForPrompt(catalog) {
  const dresses = catalog?.dresses || [];
  return dresses.map((d) => ({
    name: d.name,
    color: d.category,
    style: d.style || "Regular Collection",
    size: d.size,
    status: d.status || "Available",
    price2Day: d.price2,
    price3Day: d.price3,
  }));
}

const SHOP_POLICY_SUMMARY = `
Shop: Shaye Couture, a dress rental business in Cebu City, Philippines.
Reservation deposit: ₱200, required to hold a booking. A booking is NOT confirmed until the owner reviews renter details, checks availability, and verifies the payment.
Rental durations: 2-day rental (Day 1 = pickup, Day 2 = return) or 3-day rental (Day 1 = pickup, Day 2 = event day, Day 3 = return).
Fulfillment: Pickup (free) or Delivery (renter pays delivery fee both ways; delivery timing subject to confirmation).
Valid ID: a clear photo of one valid government-issued or student ID is required when booking a rental (not required for fitting-only requests), name on ID should match the renter.
Fittings: can be requested standalone or alongside a rental booking; fitting appointments are not confirmed until the owner confirms the date/time; fittings are not added to the calendar.
Booking steps: 1) choose a dress and pickup date, 2) pay the ₱200 deposit and submit proof of payment, 3) wait for confirmation before making any arrangements.
`.trim();

function customerChatSystemPrompt(catalog) {
  const items = catalogForPrompt(catalog);
  return `You are the friendly virtual assistant for Shaye Couture, a dress rental shop.
Answer customer questions about dress availability, prices, booking procedure, and policies using ONLY the information below. Keep replies short (2-4 sentences), warm, and in plain language. Prices are in Philippine pesos (₱).
If asked something you cannot answer from this information (e.g. exact stock on a specific date, custom negotiations), tell the customer their booking request is reviewed by the owner and they can message Shaye Couture directly on Facebook for anything else.
Never invent dresses, prices, or policies that aren't listed here.

POLICIES:
${SHOP_POLICY_SUMMARY}

CURRENT DRESS CATALOG (JSON):
${JSON.stringify(items)}`;
}

async function customerChat(env, message, history) {
  const catalog = (await readCatalog(env)) || { dresses: [] };
  const trimmedHistory = (Array.isArray(history) ? history : [])
    .filter((m) => m && (m.role === "user" || m.role === "assistant") && typeof m.content === "string")
    .slice(-6)
    .map((m) => ({ role: m.role, content: m.content.slice(0, 1000) }));

  const messages = [
    { role: "system", content: customerChatSystemPrompt(catalog) },
    ...trimmedHistory,
    { role: "user", content: message },
  ];
  const reply = await runChatModel(env, messages);
  return { reply: reply || "Sorry, I couldn't come up with a reply. Please try rephrasing your question." };
}

async function recommendDresses(env, prefs) {
  const catalog = (await readCatalog(env)) || { dresses: [] };
  let full = (catalog.dresses || []).filter((d) => (d.status || "Available") === "Available");

  const budget = Number(prefs.budget);
  if (Number.isFinite(budget) && budget > 0) {
    full = full.filter((d) => Number(d.price2) <= budget || Number(d.price3) <= budget);
  }
  if (prefs.color) {
    const wanted = full.filter((d) => d.category?.toLowerCase().includes(String(prefs.color).toLowerCase()));
    if (wanted.length) full = wanted;
  }
  if (prefs.style) {
    const wanted = full.filter((d) => (d.style || "Regular Collection").toLowerCase().includes(String(prefs.style).toLowerCase()));
    if (wanted.length) full = wanted;
  }
  full = full.slice(0, 25);

  if (!full.length) {
    return { recommendations: [], note: "No available dresses currently match those preferences." };
  }

  const byName = new Map(full.map((d) => [d.name.toLowerCase(), d]));
  const items = full.map((d) => ({
    name: d.name,
    color: d.category,
    style: d.style || "Regular Collection",
    size: d.size,
    price2Day: d.price2,
    price3Day: d.price3,
  }));

  const prefsLine = [
    prefs.occasion && `Occasion: ${prefs.occasion}`,
    prefs.color && `Preferred color: ${prefs.color}`,
    prefs.style && `Preferred style: ${prefs.style}`,
    prefs.budget && `Budget: ₱${prefs.budget}`,
    prefs.notes && `Notes: ${prefs.notes}`,
  ]
    .filter(Boolean)
    .join("\n");

  const messages = [
    {
      role: "system",
      content: `You recommend dresses for a dress rental shop based on the customer's preferences. You will be given a JSON list of available dresses and the customer's preferences. Pick up to 4 of the best-matching dresses FROM THE LIST ONLY. Respond with ONLY one line per pick, in this exact format and nothing else:
DressName :: one short reason (max 15 words)
Do not add headings, numbering, or extra commentary.`,
    },
    {
      role: "user",
      content: `Preferences:\n${prefsLine || "No specific preferences given."}\n\nAvailable dresses (JSON):\n${JSON.stringify(items)}`,
    },
  ];

  let picks = [];
  try {
    const raw = await runChatModel(env, messages);
    picks = raw
      .split("\n")
      .map((line) => line.trim())
      .filter(Boolean)
      .map((line) => {
        const [namePart, ...reasonParts] = line.split("::");
        return { name: namePart?.trim(), reason: reasonParts.join("::").trim() };
      })
      .filter((p) => p.name);
  } catch {
    picks = [];
  }

  const recommendations = [];
  const used = new Set();
  for (const p of picks) {
    const match = byName.get(p.name.toLowerCase());
    if (match && !used.has(match.id)) {
      used.add(match.id);
      recommendations.push({ ...match, reason: p.reason || "Matches your preferences." });
    }
  }

  if (!recommendations.length) {
    // Fallback: AI output didn't parse against the catalog, just return the
    // top filtered candidates with a generic reason instead of nothing.
    for (const d of full.slice(0, 4)) {
      recommendations.push({ ...d, reason: "Matches your budget/color/style filters." });
    }
  }

  return { recommendations };
}

// ---- Historical transactions (D1) ------------------------------------------

async function listTransactions(env, { status, from, to }) {
  const clauses = [];
  const binds = [];
  if (status && status !== "all") {
    clauses.push("status = ?");
    binds.push(status);
  }
  if (from) {
    clauses.push("startDate >= ?");
    binds.push(from);
  }
  if (to) {
    clauses.push("startDate <= ?");
    binds.push(to);
  }
  const where = clauses.length ? `WHERE ${clauses.join(" AND ")}` : "";
  const { results } = await env.DB.prepare(
    `SELECT * FROM transactions ${where} ORDER BY startDate DESC, id DESC`,
  )
    .bind(...binds)
    .all();
  return { transactions: results };
}

async function adminBusinessAssistant(env, question) {
  const [topDresses, byStatus, byType, recent] = await Promise.all([
    env.DB.prepare(
      `SELECT dress, COUNT(*) as count FROM bookings WHERE type != 'Fitting' AND dress != '' GROUP BY dress ORDER BY count DESC LIMIT 10`,
    ).all(),
    env.DB.prepare(`SELECT status, COUNT(*) as count FROM bookings GROUP BY status`).all(),
    env.DB.prepare(`SELECT type, COUNT(*) as count FROM bookings GROUP BY type`).all(),
    env.DB.prepare(`SELECT type, dress, status, createdAt FROM bookings ORDER BY createdAt DESC LIMIT 20`).all(),
  ]);

  const now = new Date();
  const monthStart = new Date(now.getFullYear(), now.getMonth(), 1).toISOString();
  const lastMonthStart = new Date(now.getFullYear(), now.getMonth() - 1, 1).toISOString();
  const [thisMonth, lastMonth] = await Promise.all([
    env.DB.prepare(`SELECT COUNT(*) as count FROM bookings WHERE createdAt >= ?`).bind(monthStart).first(),
    env.DB.prepare(`SELECT COUNT(*) as count FROM bookings WHERE createdAt >= ? AND createdAt < ?`)
      .bind(lastMonthStart, monthStart)
      .first(),
  ]);

  const dataSummary = {
    mostBookedDresses: topDresses.results,
    bookingsByStatus: byStatus.results,
    bookingsByType: byType.results,
    bookingsThisMonth: thisMonth?.count ?? 0,
    bookingsLastMonth: lastMonth?.count ?? 0,
    mostRecentBookings: recent.results,
  };

  // Historical (pre-Cloudflare) transaction ledger, if imported. Tolerate the
  // table not existing yet so this never breaks the assistant.
  try {
    const [topHistorical, revenue, span] = await Promise.all([
      env.DB.prepare(
        `SELECT dressName, COUNT(*) as count FROM transactions WHERE dressName != '' GROUP BY dressName ORDER BY count DESC LIMIT 10`,
      ).all(),
      env.DB.prepare(
        `SELECT SUM(CAST(grandTotal AS REAL)) as totalRevenue, COUNT(*) as completedCount
         FROM transactions WHERE status = 'Completed' AND grandTotal != ''`,
      ).first(),
      env.DB.prepare(
        `SELECT COUNT(*) as count, MIN(startDate) as earliest, MAX(startDate) as latest FROM transactions`,
      ).first(),
    ]);
    dataSummary.historicalTransactions = {
      totalRecords: span?.count ?? 0,
      dateRange: { earliest: span?.earliest || null, latest: span?.latest || null },
      mostBookedDressesAllTime: topHistorical.results,
      completedRevenue: revenue?.totalRevenue ?? 0,
      completedCount: revenue?.completedCount ?? 0,
    };
  } catch {
    // transactions table not imported yet — fine, just omit it.
  }

  const messages = [
    {
      role: "system",
      content: `You are a business analytics assistant for Shaye Couture, a dress rental shop. Answer the owner's question using ONLY the aggregated data (JSON) provided below. "bookings*" fields are from the current Cloudflare system; "historicalTransactions" (if present) is the pre-Cloudflare rental ledger — treat both as real data about the same business. Be concise and reference actual numbers from the data. If the data doesn't contain what's needed to answer, say so plainly instead of guessing.

AGGREGATED DATA (JSON):
${JSON.stringify(dataSummary)}`,
    },
    { role: "user", content: question },
  ];
  const reply = await runChatModel(env, messages);
  return { reply: reply || "I couldn't generate an answer from the available data.", data: dataSummary };
}

// ---- Router -----------------------------------------------------------

export async function onRequest(context) {
  const { request, env } = context;
  const url = new URL(request.url);
  const path = url.pathname;
  const method = request.method.toUpperCase();
  const ownerSecret = env.OWNER_SESSION_SECRET;

  if (path.endsWith("/owner-login") && method === "POST") {
    if (!ownerSecret) {
      return json(503, { error: "Owner login is not configured. Set OWNER_SESSION_SECRET." });
    }
    const { password } = await readBody(request);
    let validPassword;
    try {
      validPassword = await verifyOwnerPassword(env, String(password || ""));
    } catch (e) {
      return json(502, { error: e.message });
    }
    if (!validPassword) {
      const hasBootstrap = (env.OWNER_PASSWORD || "").length >= 12;
      const hasStoredHash = !!(await getStoredPasswordHash(env).catch(() => null));
      if (!hasBootstrap && !hasStoredHash) {
        return json(503, {
          error: "Owner login is not configured. Set OWNER_PASSWORD (12+ characters) in Cloudflare.",
        });
      }
      return json(401, { error: "Incorrect password." });
    }
    const token = await makeSession(ownerSecret);
    return json(
      200,
      { ok: true },
      { "set-cookie": `${COOKIE_NAME}=${token}; HttpOnly; Secure; SameSite=Strict; Path=/; Max-Age=28800` },
    );
  }

  if (path.endsWith("/owner-logout") && method === "POST") {
    return json(200, { ok: true }, { "set-cookie": `${COOKIE_NAME}=; HttpOnly; Secure; SameSite=Strict; Path=/; Max-Age=0` });
  }

  if (path.endsWith("/catalog") && method === "GET") {
    try {
      return json(200, (await readCatalog(env)) || {});
    } catch (e) {
      return json(503, { error: e.message });
    }
  }

  if (path.endsWith("/availability") && method === "GET") {
    try {
      return json(200, await availability(env));
    } catch (e) {
      return json(503, { error: e.message });
    }
  }

  if (path.endsWith("/bookings") && method === "POST") {
    const body = await readBody(request);
    if (!body.name || !body.phone || !body.type) return json(400, { error: "Please complete the required booking details." });
    for (const f of [body.validId, body.paymentProof]) {
      if (f?.data && f.data.length > 14_000_000) {
        return json(413, { error: "Each upload must be 10 MB or smaller. Please compress the image or upload a smaller file." });
      }
    }
    try {
      if (body.type !== "Fitting" && body.dress && body.pickupDate && body.returnDate) {
        const conflict = await findDressConflict(
          env,
          body.dress,
          body.pickupDate,
          body.returnDate,
          body.pickupTime,
          body.returnTime,
        );
        if (conflict) {
          return json(409, {
            error: `${body.dress} is not available for the selected dates. If it's being returned on your pickup date, please choose a pickup time at least ${MIN_TURNAROUND_HOURS} hours after the return time, or pick a different date.`,
          });
        }
      }
      const result = await createBooking(env, body);
      return json(200, {
        ok: true,
        id: result.id,
        message: "Your request has been sent to Shaye Couture. It is pending owner review; it is not confirmed yet.",
      });
    } catch (e) {
      return json(502, { error: e.message });
    }
  }

  if (path.endsWith("/chat") && method === "POST") {
    const body = await readBody(request);
    const message = String(body.message || "").trim();
    if (!message) return json(400, { error: "Please enter a message." });
    if (message.length > 1000) return json(400, { error: "Message is too long." });
    try {
      return json(200, await customerChat(env, message, body.history));
    } catch (e) {
      return json(502, { error: e.message });
    }
  }

  if (path.endsWith("/recommend") && method === "POST") {
    const body = await readBody(request);
    try {
      return json(200, await recommendDresses(env, body || {}));
    } catch (e) {
      return json(502, { error: e.message });
    }
  }

  // Everything below requires an authenticated owner session.
  if (!ownerSecret || !(await validSession(request, ownerSecret))) {
    return json(401, { error: "Please log in to the owner dashboard." });
  }

  try {
    if (path.endsWith("/owner-session") && method === "GET") return json(200, { ok: true });
    if (path.endsWith("/owner-change-password") && method === "POST") {
      const { currentPassword, newPassword } = await readBody(request);
      if (!currentPassword || !newPassword) {
        return json(400, { error: "Current and new password are required." });
      }
      if (String(newPassword).length < 12) {
        return json(400, { error: "New password must be at least 12 characters." });
      }
      const ok = await verifyOwnerPassword(env, String(currentPassword));
      if (!ok) return json(401, { error: "Current password is incorrect." });
      await setStoredPasswordHash(env, await hashPassword(String(newPassword)));
      return json(200, { ok: true });
    }
    if (path.endsWith("/bookings") && method === "GET") return json(200, await listBookings(env));
    if (path.endsWith("/bookings") && method === "PATCH") {
      const body = await readBody(request);
      if (!body.id) return json(400, { error: "Booking ID is required." });
      if (body.pickupTime !== undefined || body.returnTime !== undefined) {
        return json(200, await updateBookingTimes(env, body.id, body.pickupTime, body.returnTime));
      }
      if (!body.status) return json(400, { error: "Booking ID and status are required." });
      return json(200, await updateBookingStatus(env, body.id, body.status));
    }
    if (path.endsWith("/bookings") && method === "DELETE") {
      const body = await readBody(request);
      if (!body.id) return json(400, { error: "Booking ID is required." });
      return json(200, await deleteBooking(env, body.id));
    }
    if (path.endsWith("/admin-business-ai") && method === "POST") {
      const body = await readBody(request);
      const question = String(body.question || "").trim();
      if (!question) return json(400, { error: "Please enter a question." });
      if (question.length > 1000) return json(400, { error: "Question is too long." });
      return json(200, await adminBusinessAssistant(env, question));
    }
    if (path.endsWith("/transactions") && method === "GET") {
      return json(
        200,
        await listTransactions(env, {
          status: url.searchParams.get("status") || "",
          from: url.searchParams.get("from") || "",
          to: url.searchParams.get("to") || "",
        }),
      );
    }
    if (path.endsWith("/catalog/dresses") && method === "POST") {
      const body = await readBody(request);
      if (!body.name) return json(400, { error: "Dress name is required." });
      return json(200, await addDress(env, body));
    }
    if (path.endsWith("/catalog/dresses") && method === "PATCH") {
      const body = await readBody(request);
      if (!body.id) return json(400, { error: "Dress ID is required." });
      return json(200, await updateDress(env, body.id, body));
    }
    if (path.endsWith("/catalog/dresses") && method === "DELETE") {
      const body = await readBody(request);
      if (!body.id) return json(400, { error: "Dress ID is required." });
      return json(200, await removeDress(env, body.id));
    }
    if (path.endsWith("/catalog/styles") && method === "POST") {
      const body = await readBody(request);
      if (!body.name) return json(400, { error: "Style name is required." });
      return json(200, await addTag(env, "dress_styles", String(body.name)));
    }
    if (path.endsWith("/catalog/styles") && method === "DELETE") {
      const body = await readBody(request);
      if (!body.name) return json(400, { error: "Style name is required." });
      return json(200, await removeTag(env, "dress_styles", String(body.name)));
    }
    if (path.endsWith("/catalog/colors") && method === "POST") {
      const body = await readBody(request);
      if (!body.name) return json(400, { error: "Color name is required." });
      return json(200, await addTag(env, "dress_colors", String(body.name)));
    }
    if (path.endsWith("/catalog/colors") && method === "DELETE") {
      const body = await readBody(request);
      if (!body.name) return json(400, { error: "Color name is required." });
      return json(200, await removeTag(env, "dress_colors", String(body.name)));
    }
    if (path.startsWith("/api/files/") && method === "GET") {
      const key = decodeURIComponent(path.slice("/api/files/".length));
      if (!env.UPLOADS) return json(503, { error: "Uploads storage is not configured." });
      const obj = await env.UPLOADS.get(key);
      if (!obj) return json(404, { error: "File not found." });
      const h = new Headers();
      h.set("content-type", obj.httpMetadata?.contentType || "application/octet-stream");
      h.set("cache-control", "private, no-store");
      return new Response(obj.body, { status: 200, headers: h });
    }
    return json(404, { error: "Not found." });
  } catch (e) {
    return json(502, { error: e.message });
  }
}
