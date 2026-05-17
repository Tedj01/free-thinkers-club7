# Cloudflare-only deployment (no Render)

Cloudflare **Pages alone** only hosts static HTML. It cannot run your Node.js API, PDF storage, or admin passwords from disk.

**Solution:** One **Cloudflare Worker** serves:

- your website (`frontend/`)
- `/api/*` (database + admin)
- `/uploads/*` (PDF files in R2)

Same domain → **admin login works** (no cross-site cookie issues).

---

## What you need

1. [Cloudflare account](https://dash.cloudflare.com) (free)
2. [Node.js](https://nodejs.org) on your PC
3. GitHub repo: https://github.com/Tedj01/free-thinkers-club

---

## Step 1 — Install tools (once)

```powershell
cd "c:\Users\oladun\Documents\cursor ai folder\free thinkers research group website"
npm install
```

---

## Step 2 — Log in to Cloudflare

```powershell
npx wrangler login
```

Browser opens → approve access.

---

## Step 3 — Create D1 database

```powershell
npx wrangler d1 create free-thinkers-club
```

Copy the `database_id` from the output into `wrangler.toml`:

```toml
database_id = "paste-id-here"
```

Run migrations:

```powershell
npx wrangler d1 execute free-thinkers-club --file=schema.sql
```

---

## Step 4 — Create R2 bucket for PDFs

```powershell
npx wrangler r2 bucket create free-thinkers-pdfs
```

(Name must match `bucket_name` in `wrangler.toml`.)

---

## Step 5 — Set admin password (secret)

**Do not** commit passwords to GitHub.

```powershell
npx wrangler secret put ADMIN_PASSWORD
npx wrangler secret put SESSION_SECRET
```

Type your password when prompted. `SESSION_SECRET` = any long random string.

`ADMIN_USERNAME` is already `TedJ` in `wrangler.toml` (change there if needed).

---

## Step 6 — Deploy

```powershell
npx wrangler deploy
```

Wrangler prints your live URL, e.g.:

`https://free-thinkers-club.YOUR-SUBDOMAIN.workers.dev`

Open that URL → **Admin:** `/admin.html`

---

## Step 7 — Custom domain (optional)

Cloudflare Dashboard → **Workers & Pages** → your worker → **Settings** → **Domains** → add your domain.

---

## If you used Cloudflare Pages before

- **Disable** the old Pages project (or stop using it), OR
- Point your domain to the **Worker** from Step 6 instead.
- Remove `frontend/_redirects` pointing to Render — not needed for Worker deploy.
- Keep `frontend/js/config.js` with empty `API_BASE`:

```js
window.API_BASE = window.API_BASE || '';
```

---

## Updating the site

```powershell
git pull
npx wrangler deploy
```

---

## Troubleshooting admin login

| Problem | Fix |
|---------|-----|
| Invalid password | `npx wrangler secret put ADMIN_PASSWORD` then redeploy |
| API returns HTML | You are on old Pages-only deploy — use `wrangler deploy` |
| 500 on login | Run `npx wrangler d1 execute free-thinkers-club --file=schema.sql` |
| PDF won't load | Check R2 bucket `free-thinkers-pdfs` exists |

---

## Local test (optional)

```powershell
npx wrangler dev
```

Uses local D1/R2 simulation; admin uses secrets from `.dev.vars` file:

Create `.dev.vars` (not committed):

```
ADMIN_PASSWORD=your-local-password
SESSION_SECRET=local-dev-secret
```
