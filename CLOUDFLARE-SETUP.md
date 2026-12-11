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
  is a real per-row insert/update/delete, not a whole-catalog rewrite.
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

- `GET /api/availability` — public; confirmed-rental date ranges only (no
  customer PII).
- `POST /api/bookings` — public; creates a booking request.
- `GET /api/bookings` — owner session required; lists all bookings.
- `PATCH /api/bookings` — owner session required; updates a booking's status.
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

## Testing after deploy

Test the `*.pages.dev` preview URL before pointing any custom domain at it:
homepage, booking modal + calendar, owner login at `/owner/`, and all five
owner tabs — Bookings (listing, status update, delete), Calendar (month view
with delivery/return/fitting dots per day), Delivery today, Return today, and
Catalog (add/edit/delete a dress, add a color/category).
