# Deploy on Render (only)

Free Thinkers Club runs as **one Render web service**: static pages, API, PDF uploads, and admin login on the same URL.

**Repo:** [github.com/Tedj01/free-thinkers-club](https://github.com/Tedj01/free-thinkers-club)

---

## Quick steps

1. Push code to GitHub (see `PUSH_TO_GITHUB.md` or `GITHUB_AND_RENDER.md` Part 1).
2. Sign up at [render.com](https://render.com) → **Sign in with GitHub**.
3. **New +** → **Blueprint** → select `free-thinkers-club`.
4. Render reads `render.yaml` and creates the service.
5. In **Environment**, add the variables below (from your local `.env`, never commit `.env`).
6. Set `SITE_URL` to your live URL, e.g. `https://free-thinkers-club.onrender.com`.
7. **Save** → deploy. Open your URL and `/admin.html`.

---

## Environment variables (Render dashboard)

| Variable | Required | Notes |
|----------|----------|--------|
| `NODE_ENV` | Yes | `production` (set in `render.yaml`) |
| `SITE_URL` | Yes | Your public URL, no trailing slash |
| `ADMIN_USERNAME` | Yes | e.g. `TedJ` |
| `ADMIN_PASSWORD` | Yes | Strong password |
| `SESSION_SECRET` | Yes | Long random string |
| `ADMIN_EMAIL` | Optional | For notifications |
| `SMTP_*` | Optional | See `.env.example` |

Do **not** set `FRONTEND_URL` for Render-only hosting (same origin). Cookies work on your Render URL without extra CORS setup.

---

## After deploy

| URL | Purpose |
|-----|---------|
| `https://YOUR-SERVICE.onrender.com` | Home |
| `https://YOUR-SERVICE.onrender.com/upload.html` | Upload PDF |
| `https://YOUR-SERVICE.onrender.com/admin.html` | Admin login |

**Health check:** `https://YOUR-SERVICE.onrender.com/api/health`

---

## Free tier notes

- Service **sleeps** after ~15 minutes idle; first visit may take **30–60 seconds** to wake.
- Files on the default disk **reset when you redeploy**; back up important PDFs locally or re-upload after deploy.
- For **persistent storage** (paid instance): add a disk mounted at `/var/data`, set `PERSIST_PATH=/var/data`, redeploy.

---

## Local development

```powershell
cd "c:\Users\oladun\Documents\cursor ai folder\free thinkers research group website"
copy .env.example .env
# Edit .env — set ADMIN_PASSWORD, SESSION_SECRET, etc.
npm install
npm start
```

Open http://localhost:3000 — same app as production.

---

## Updates

Push to `main` on GitHub → Render auto-deploys (if auto-deploy is enabled).

```powershell
git add .
git commit -m "Your message"
git push
```

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| Admin login fails | Set `ADMIN_USERNAME`, `ADMIN_PASSWORD`, `SESSION_SECRET` on Render; redeploy |
| “Admin not configured” | `ADMIN_PASSWORD` missing in Environment |
| Slow first load | Free tier cold start — wait and refresh |
| Papers gone after deploy | Expected on free tier; re-upload or add persistent disk (paid) |
| Wrong username hint | Must match `ADMIN_USERNAME` exactly (case-sensitive) |

---

## What not to use

This project is configured for **Render only**. You do not need Vercel, Cloudflare Pages, or a separate API host. Old guides (`VERCEL.md`, `CLOUDFLARE.md`) are optional legacy references.
