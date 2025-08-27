# Banana Hunt — Railway Deployment

This repo lets you deploy the single-file game to **Railway** and attach your own **custom domain**.

## Quick Start (GitHub flow)

1. Create a new GitHub repo and upload these files:
   - `index.html`
   - `Dockerfile`
   - `nginx.conf`

2. In **Railway**:
   - Create **New Project → Deploy from GitHub Repo** and pick this repo.
   - Railway will build the Dockerfile and expose **Port 80** automatically.
   - Once deployed, open the generated `*.railway.app` URL to test.

3. **Add your custom domain**:
   - In your Railway service → **Settings → Custom Domains**, add your domain.
   - Railway will show the exact **DNS record(s)** (usually a `CNAME`) to create at your domain registrar.
   - Create those DNS records and wait for DNS to propagate, then click **Verify** in Railway.

> Tip: Railway maps port 80 from the container to the public URL, so no extra config is needed.

## Notes about the game

- The page uses Firebase Firestore (compat). Make sure your Firebase project allows reads/writes from your site origin or set appropriate Firestore Security Rules.
- If you later add static assets (images, fonts…), place them in an `assets/` folder and edit `index.html` references accordingly. The provided `nginx.conf` already includes caching headers for typical static files.

## Local test (optional)

```bash
# Build the image
docker build -t banana-hunt .

# Run locally (port 8080 -> container 80)
docker run --rm -p 8080:80 banana-hunt

# Open http://localhost:8080
```

## Alternative: Node/Express (if you prefer)

You can serve the same `index.html` with Express instead of Nginx. Create a `server.js` like this:

```js
import express from "express";
import path from "path";
import { fileURLToPath } from "url";

const app = express();
const __dirname = path.dirname(fileURLToPath(import.meta.url));

app.use(express.static(__dirname));

app.get("*", (req, res) => {
  res.sendFile(path.join(__dirname, "index.html"));
});

const port = process.env.PORT || 3000;
app.listen(port, () => console.log("Listening on", port));
```

And use a Node-based Dockerfile. The Nginx setup in this repo is simpler and faster for static files.

---

Happy shipping 🚀
