# Scout — Complete Deployment Guide

## Step 1 — Set up Supabase (free backend)

1. Go to https://supabase.com → "Start for free" → create a project
2. In the SQL Editor, paste and run `supabase/schema.sql`
3. Then run `supabase/seed.sql` to add sample places and coupons
4. Go to **Settings → API** and copy:
   - Project URL  (looks like `https://xxxx.supabase.co`)
   - anon / public key
5. Open `index.html`, find the top of the `<script>` section and fill in:
   ```js
   const SUPABASE_URL      = 'YOUR_PROJECT_URL';
   const SUPABASE_ANON_KEY = 'YOUR_ANON_KEY';
   ```
6. Also go to **Authentication → URL Configuration** and add your Netlify URL
   to "Site URL" and "Redirect URLs" (you'll get this in Step 2)

---

## Step 2 — Deploy to Netlify (free hosting + HTTPS)

### Option A — Netlify Drop (no CLI, 60 seconds)
1. Go to https://app.netlify.com/drop
2. Drag your entire project folder onto the page
3. Netlify gives you a live HTTPS URL instantly (e.g. `scout-abc123.netlify.app`)
4. Optional: go to Site Settings → Domain → rename to `scout-app.netlify.app`

### Option B — Deploy from GitHub (auto-deploys on every push)
1. Go to https://app.netlify.com → "Add new site" → "Import from Git"
2. Connect your GitHub repo: `iam-dglory/Scout---The-Referral-App`
3. Build settings: leave blank (no build command needed)
4. Click "Deploy site"
5. Every `git push` auto-deploys the latest version

---

## Step 3 — Update assetlinks.json (needed for Play Store)

Once you have your Netlify URL:
1. Open `.well-known/assetlinks.json`
2. You'll update `sha256_cert_fingerprints` AFTER running bubblewrap (Step 4)

---

## Step 4 — Publish to Google Play Store

### Prerequisites
- Node.js installed on your Mac
- Google Play Developer account ($25 one-time) at https://play.google.com/console

### Commands (run in Terminal)
```bash
# Install bubblewrap
npm install -g @bubblewrap/cli

# Init TWA project (uses twa-manifest.json)
mkdir scout-android && cd scout-android
bubblewrap init --manifest https://YOUR_NETLIFY_URL/manifest.json

# Build the Android App Bundle
bubblewrap build

# This creates app-release-bundle.aab — upload this to Play Console
```

### Copy SHA256 fingerprint back
After `bubblewrap init`, it shows a SHA256 fingerprint. Copy it into:
`.well-known/assetlinks.json` → `sha256_cert_fingerprints`
Then redeploy to Netlify so Play Store can verify ownership.

### Upload to Play Console
1. Go to https://play.google.com/console
2. Create app → Android → Free
3. Internal Testing → Create release → Upload `app-release-bundle.aab`
4. Fill in store listing (name, description, screenshots)
5. Promote to Production when ready

---

## Step 5 — Push everything to GitHub

```bash
cd /path/to/your/project
git add .
git commit -m "Scout v1.0 — Full stack with Supabase backend"
git push origin main
```

---

## File Structure

```
scout/
├── index.html                    # Full app (frontend + Supabase integration)
├── manifest.json                 # PWA manifest
├── sw.js                         # Service worker (offline)
├── netlify.toml                  # Netlify deployment config
├── _redirects                    # SPA routing
├── twa-manifest.json             # Play Store TWA config
├── .well-known/
│   └── assetlinks.json           # Play Store domain verification
├── supabase/
│   ├── schema.sql                # Database schema + RLS policies
│   └── seed.sql                  # Sample places and coupons
└── DEPLOY.md                     # This file
```

---

## Environment Summary

| Service  | Purpose         | Cost     | Link                        |
|----------|-----------------|----------|-----------------------------|
| Supabase | Auth + Database | Free     | supabase.com                |
| Netlify  | Hosting + CDN   | Free     | netlify.com                 |
| Play Store | Android dist  | $25 once | play.google.com/console     |
| App Store  | iOS dist      | $99/yr   | developer.apple.com         |
