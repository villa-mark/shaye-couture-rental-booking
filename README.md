# Shaye Couture

A dress rental booking platform for Shaye Couture (Cebu City, Philippines) — built with Svelte 5 and deployed entirely on Cloudflare (Pages, D1, R2, Workers AI).

## Stack

- **Frontend**: Vite + Svelte 5
- **Hosting**: Cloudflare Pages
- **API**: Cloudflare Pages Function (`functions/api/[[path]].js`)
- **Database**: Cloudflare D1 (SQLite)
- **File storage**: Cloudflare R2 (valid-ID / payment-proof uploads)
- **AI**: Cloudflare Workers AI (customer chatbot, dress recommendations, admin business assistant)

## Apps

- **`/`** — public site: dress catalog, booking request flow (rental or fitting), terms & conditions, AI chat widget with dress recommendations.
- **`/owner/`** — private owner dashboard (single login) with tabs for Bookings, Calendar, Delivery today, Return today, Catalog management, and an AI business assistant.

## Data model

- `bookings` — one row per rental/fitting request.
- `dresses`, `dress_styles`, `dress_colors` — the dress catalog, as real tables (not a JSON blob).
- `kv_store` — small key/value table used for the owner password hash (and historically the old catalog blob, now migrated away from).

Uploaded valid-ID and payment-proof images are stored in R2; only their keys are stored in D1.

## API routes

See [`CLOUDFLARE-SETUP.md`](./CLOUDFLARE-SETUP.md) for the full route list, request/response contracts, and what changed from the original Vercel + Google Apps Script version this was migrated from.

## Local development

```
npm install
npm run build
npm run pages:dev   # serves the built site + API at http://127.0.0.1:8788
npm run dev          # optional: Vite dev server with hot reload, proxies /api to pages:dev
```

You'll need a `.dev.vars` file (copy `.dev.vars.example`) with `OWNER_PASSWORD` and `OWNER_SESSION_SECRET` set for local owner-dashboard login to work.

## Deployment

Full one-time setup (D1 database, R2 bucket, secrets, first deploy) and routine redeploy steps are documented in [`CLOUDFLARE-SETUP.md`](./CLOUDFLARE-SETUP.md).

Quick redeploy after a code change:
```
npm run build
npx wrangler pages deploy dist
```

Quick migration after a schema change:
```
npm run db:migrate:remote
```
