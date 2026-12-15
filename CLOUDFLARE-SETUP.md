# Shaye Couture — Cloudflare deployment

Stack: Vite + Svelte 5 (same frontend as before) + a **Cloudflare Pages
Function** (`functions/api/[[path]].js`) backed by **D1** (database) and
**R2** (file uploads). The old Google Apps Script backend and Vercel Blob
storage are both gone — this is now a self-contained Cloudflare stack.

## What changed vs. the Vercel version

- **Database**: bookings are stored in a D1 table (`bookings`) instead of
  being proxied to Google Apps Script / Sheets. Availability is computed
  directly from confirmed bookings in D1.
- **Catalog storage**: the dress catalog lives in real D1 tables — `dresses`
  (one row per dress), `dress_styles`, and `dress_colors` (one row per
  style/color) — instead of a single JSON blob (first a Vercel Blob file,
  later one JSON row in `kv_store`). Each add/edit/delete in the Catalog tab
  is a real per-row insert/update/delete, not a whole-catalog rewrite. Each
  dress also has a `code` (SKU) field, editable in the Catalog tab.
- **Existing inventory import**: `migrations/0003_dress_code_and_csv_import.sql`
  one-time-imports "Shaye Couture - Dress Inventory.csv" (name/code/size/
  status only — category, style, price, and photos are blank until you fill
  them in via the Catalog tab). Matched by name; anything already in the
  catalog is left untouched. Run once with `npm run db:import-inventory:remote`
  — **not** part of `db:migrate:remote`, since it's not safe to re-run.
- **Historical data import**: `migrations/0004_import_existing_data.sql`
  one-time-imports the `shay_existing_data/` spreadsheets:
  - `Pricing.csv` → fills in `price2`/`price3` on existing dresses (matched by
    name).
  - `Bookings.csv` → the one real legacy booking request (an obvious test row
    was excluded). Its original Google Drive ID/payment-proof links are kept
    in new `validIdExternalUrl`/`paymentProofExternalUrl` columns on
    `bookings`, used as a fallback in the API whenever a booking has no
    R2-backed file (new bookings always have one, so this only ever applies
    to this migrated legacy row).
  - `Transactions.csv` → 250 historical rental records into a new read-only
    `transactions` table, which the AI Business Assistant also queries (most-
    booked dresses, completed revenue, date range) alongside live bookings.
  - `Payments.csv` (no real amounts, skipped) and the three calendar/dashboard
    exports (`Annual.csv`, `BOOKINGS CAL.csv`, `Per Dress Calendar.csv` — all
    visual-only) were not imported.
  Run once with `npm run db:import-history:remote` — **not** part of
  `db:migrate:remote`, since it's not safe to re-run.
- **Form responses import**: `migrations/0005_import_form_responses.sql`
  one-time-imports `"DRESS RENTAL BOOKINGS - Form Responses 1.csv"` (the raw
  Google Form submissions). Matched against `transactions` by (customer name,
  pickup date): a match enriches that transaction row with the phone number
  and Google Drive valid-ID/payment-proof links (new `phone`,
  `validIdExternalUrl`, `paymentProofExternalUrl` columns on `transactions`);
  no match inserts a new row into `bookings` instead (148 of 252 rows).
  ~31 rows had a mangled year in a date field (e.g. "0026" instead of "2026")
  — corrected using that row's submission timestamp year, since the month/day
  were intact. Run once with `npm run db:import-form-responses:remote` —
  **not** part of `db:migrate:remote`, since it's not safe to re-run.
- **Real pickup/return times + same-day dress turnover**:
  `migrations/0006_booking_times.sql` adds `pickupTime`/`returnTime` columns
  to `bookings`. The booking form now requires a pickup time, and the public
  availability calendar + the booking-creation endpoint both do real
  date-range conflict checking per dress (previously only a client-side
  visual hint with no server-side enforcement at all). A dress's return day
  is no longer automatically blocked for the next renter — same-day pickup
  is allowed as long as it's at least 5 hours after the recorded return time;
  otherwise it's rejected (`409`) same as a genuine date overlap. Any request
  that hasn't been declined (not just ones already marked Confirmed) blocks
  its dates — otherwise two customers could both book the same dress/date
  while the first request still sits at "Pending owner review". Run once
  with `npm run db:add-booking-times:remote` — **not** part of
  `db:migrate:remote`, since it's not safe to re-run. Bookings that predate
  this feature (imported from the old spreadsheets, or a handful of early
  live bookings) have no recorded pickup/return time, so the conflict check
  can't verify a safe gap and blocks their return day entirely. The owner can
  fill in the real times for any booking from the Bookings tab ("Pickup
  time"/"Return time" dropdowns + "Save times") to open up same-day
  rebooking for it.
- **File uploads**: the valid-ID and payment-proof images submitted with a
  booking are decoded and stored in an R2 bucket (`UPLOADS`), not forwarded
  as base64 to an external script. They're served back to the owner
  dashboard through an owner-session-gated route, `GET /api/files/:key`.
- Owner login/session cookie logic (HMAC-signed, `Web Crypto`) is unchanged —
  it already ran on Workers-compatible APIs.
- **Admin merged into Owner**: the separate `/admin/` catalog editor app is
  gone. Catalog management (add/edit/delete dresses, colors, categories) is
  now a "Catalog" tab inside the `/owner/` dashboard, alongside "Bookings" —
  one app, one login, one URL.
- **Change password from the dashboard**: `OWNER_PASSWORD` (the Cloudflare
  secret) is only used to bootstrap the very first login. Using "Change
  password" in `/owner/` stores a salted PBKDF2 hash in the D1 `kv_store`
  table, which then takes over from the secret — no redeploy needed to
  rotate the password.
- **Workers AI** (binding `AI` in `wrangler.toml`, no extra provisioning
  needed): powers a customer chatbot + dress recommendations (floating
  widget, bottom-right of the homepage) and an "AI Assistant" tab in
  `/owner/` for questions like "which dresses are most frequently booked?"
  or "summarize this month's bookings." All three only ever see aggregated
  data or the public catalog — never raw customer PII.

## One-time setup

1. Install dependencies:
   ```
   npm install
   ```

2. Create the D1 database and update `wrangler.toml` with the printed ID:
   ```
   npx wrangler d1 create shaye-couture
   # copy the "database_id" into wrangler.toml -> [[d1_databases]].database_id
   ```

3. Run the schema migration (local dev DB, then the real remote one):
   ```
   npm run db:migrate:local
   npm run db:migrate:remote
   ```

4. Create the R2 bucket for uploads:
   ```
   npx wrangler r2 bucket create shaye-couture-uploads
   ```

5. Set the owner-dashboard secrets (you'll be prompted for the value):
   ```
   npx wrangler pages secret put OWNER_PASSWORD
   npx wrangler pages secret put OWNER_SESSION_SECRET
   ```
   - `OWNER_PASSWORD` must be 12+ characters.
   - `OWNER_SESSION_SECRET` should be a long random string, e.g.
     `openssl rand -hex 32`.

6. Create the Pages project and link it to this directory (first deploy will
   prompt you to create the project if it doesn't exist yet):
   ```
   npm run build
   npm run pages:deploy
   ```

   After the first deploy, go to the Pages project in the Cloudflare
   dashboard → **Settings → Functions** and confirm the `DB` (D1) and
   `UPLOADS` (R2) bindings are attached for both Production and Preview
   (bindings declared in `wrangler.toml` are picked up automatically when
   deploying with Wrangler, but double-check on first deploy).

## Local development

```
npm run build && npm run pages:dev
```
This serves the built site plus the live Pages Function (with local D1/R2
emulation) at `http://127.0.0.1:8788`.

For iterating on the frontend with hot reload while still hitting the local
API, run `npm run pages:dev` in one terminal and `npm run dev` (Vite) in
another — `vite.config.js` proxies `/api/*` to `127.0.0.1:8788`.

**Workers AI in local dev**: unlike D1/R2, Workers AI is never emulated
locally — every call (even from `wrangler pages dev`) goes to your real
Cloudflare account and **incurs real usage** (Wrangler prints a warning
about this on startup). You must be logged in (`npx wrangler login`) for it
to work locally at all; without that, `/api/chat`, `/api/recommend`, and
`/api/admin-business-ai` will return an error (the app degrades gracefully —
`/api/recommend` still returns filtered results without AI reasoning if the
model call fails).

**Model deprecation**: Cloudflare periodically retires/renames Workers AI
models. If AI features start failing with an error like `"@cf/... was
deprecated"`, open https://developers.cloudflare.com/workers-ai/models/,
pick a current text-generation model, and update `AI_MODEL` in
`wrangler.toml`'s `[vars]` block (then redeploy) — no code change needed.

## Routes

Same contract as before:

- `GET /api/availability` — public; confirmed-rental date ranges + return
  time per dress (no customer PII).
- `POST /api/bookings` — public; creates a booking request. Rejects (`409`)
  if the chosen dress/dates genuinely conflict with an existing confirmed
  rental, unless the new pickup lands on that rental's exact return day with
  a pickup time >= 5 hours after the recorded return time.
- `GET /api/bookings` — owner session required; lists all bookings.
- `PATCH /api/bookings` — owner session required; updates a booking's status
  (`{ id, status }`), or its pickup/return time (`{ id, pickupTime,
  returnTime }`) — used to backfill times on bookings that predate this
  feature.
- `DELETE /api/bookings` — owner session required; permanently deletes a
  booking and any valid-ID/payment-proof files it had in R2.
- `POST /api/owner-login`, `POST /api/owner-logout`
- `GET /api/owner-session` — owner session required; used to check login state.
- `POST /api/owner-change-password` — owner session required; verifies the
  current password and stores a new one (12+ characters) in D1.
- `GET /api/catalog` — public; returns the dress catalog (assembled from the
  `dresses`/`dress_styles`/`dress_colors` tables).
- `POST /api/catalog/dresses` — owner session required; adds one dress.
- `PATCH /api/catalog/dresses` — owner session required; updates one dress
  (body: `{ id, ...changes }`).
- `DELETE /api/catalog/dresses` — owner session required; removes one dress
  (body: `{ id }`).
- `POST /api/catalog/styles`, `DELETE /api/catalog/styles` — owner session
  required; add/remove one style (body: `{ name }`).
- `POST /api/catalog/colors`, `DELETE /api/catalog/colors` — owner session
  required; add/remove one color (body: `{ name }`).
- `GET /api/files/:key` — owner session required; streams an uploaded valid
  ID / payment-proof image out of R2.
- `POST /api/chat` — public; customer chatbot (availability/prices/booking
  procedure/policies), answers from the live catalog + a fixed policy
  summary only.
- `POST /api/recommend` — public; dress recommendations from
  occasion/color/style/budget, pre-filtered against the real catalog so it
  can never recommend an unavailable or out-of-budget dress.
- `POST /api/admin-business-ai` — owner session required; answers questions
  from aggregated booking stats (most-booked dresses, status breakdown,
  this-month vs last-month counts) — never raw customer data.
- `GET /api/transactions` — owner session required; lists historical
  transactions, filterable by `?status=` (exact match, omit/`all` = no
  filter) and `?from=`/`?to=` (bounds on `startDate`, `YYYY-MM-DD`).

## Testing after deploy

Test the `*.pages.dev` preview URL before pointing any custom domain at it:
homepage, booking modal + calendar, owner login at `/owner/`, and all owner
tabs — Bookings (only active requests show; Declined/Completed are hidden
there, status update, delete), Calendar (month view with delivery/return/
fitting dots per day), Delivery today, Return today, Catalog (add/edit/delete
a dress, add a color/category), Transactions (filter by status/date range,
Generate, then Generate PDF), and AI Assistant.
