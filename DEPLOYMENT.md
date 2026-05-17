# Deploying Free Thinkers Club

**Production hosting: [Render](https://render.com) only.** Full steps: **`RENDER.md`**.

GitHub + Render walkthrough: **`GITHUB_AND_RENDER.md`**.

---

## Before you deploy

1. Copy `.env.example` to `.env` and set:
   - `ADMIN_PASSWORD` — strong password (only you can delete papers)
   - `SESSION_SECRET` — long random string
   - `SITE_URL` — locally `http://localhost:3000`; on Render your `https://….onrender.com` URL

2. Test locally:

   ```powershell
   npm install
   npm start
   ```

   Open http://localhost:3000 and http://localhost:3000/admin.html

---

## Render (production)

1. Push the project to GitHub (do not commit `.env` or `uploads/`).
2. [render.com](https://render.com) → **Blueprint** → connect `free-thinkers-club`.
3. `render.yaml` sets build `npm install`, start `npm start`, health `/api/health`.
4. Add environment variables in the Render dashboard (see `RENDER.md`).
5. Set `SITE_URL` to your Render URL after the first deploy.

One service serves `frontend/`, `/api/*`, and PDF files from `backend/uploads/` (or `PERSIST_PATH` if you add a disk on a paid plan).

---

## Production checklist

| Topic | Note |
|--------|------|
| Secrets | Only in Render Environment — never in git |
| Admin | `/admin.html` — username from `ADMIN_USERNAME` |
| Email | Optional SMTP vars; leave blank to disable |
| Data | Free tier: papers/PDFs may be lost on redeploy — back up locally |
| HTTPS | Render provides TLS; app uses `trust proxy` for cookies |

---

## Local vs Render

| | Local | Render |
|---|--------|--------|
| Start | `npm start` | Auto from `render.yaml` |
| Port | `3000` | `PORT` from Render |
| Config | `.env` file | Dashboard → Environment |
| API URL | Same origin (`API_BASE` empty) | Same origin |
