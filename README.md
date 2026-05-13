# 🔍 Scout

> **Discover • Review • Earn • Repeat**
> Your everyday guide to the best places around you.

Scout is a free, open-source mobile discovery and review app. Find top-rated restaurants, cafés, hotels, movies, gyms, salons, and more near you — and earn real rewards every time you write a review.

[![License: MIT](https://img.shields.io/badge/License-MIT-6C47FF.svg)](LICENSE)
[![PWA Ready](https://img.shields.io/badge/PWA-Ready-10B981.svg)](#)
[![Single File](https://img.shields.io/badge/Single%20File-No%20Build%20Required-F59E0B.svg)](#)

---

## ✨ Features

- **Smart Location Search** — Type "noodles" and Scout instantly shows every nearby restaurant serving them, sorted by rating
- **Camera / Image Search** — Point your phone at a dish or storefront; Scout identifies it and finds similar places nearby
- **Live Interactive Map** — See every place pinned on a real-time map, tap any pin to open its full profile
- **Movies & Entertainment** — Browse now-showing films with ratings, runtime, and audience reviews
- **Community Reviews** — Honest, dated reviews from real people with tier badges
- **Loyalty Tiers** — Bronze → Silver → Gold → Platinum, with escalating perks and discounts
- **QR Coupon Redemption** — Earn points from reviews, redeem coupons at venues with a QR code
- **Rich Notifications** — In-app notifications for likes, dislikes, comments, points earned, coupons, and referrals
- **8 Categories** — Restaurants, Hotels, Cafés, Movies, Shopping, Beauty, Fitness, Nightlife

---

## 🚀 Quick Start

No build step required. Just open `scout.html` in any modern browser.

```bash
git clone https://github.com/YOUR_USERNAME/scout.git
cd scout
open scout.html   # macOS
# or
start scout.html  # Windows
```

---

## 📱 Deploying as a PWA

### GitHub Pages (Free, instant)
1. Fork this repo
2. Go to **Settings → Pages → Branch: main → Save**
3. Your app is live at `https://YOUR_USERNAME.github.io/scout`
4. On mobile, users tap **"Add to Home Screen"** — it installs like a native app

### Vercel (One click)
Rename `scout.html` to `index.html`, then deploy to [vercel.com](https://vercel.com) — free tier is more than enough.

---

## 📦 Publishing to App Stores

### Google Play Store (Android)
Use [Bubblewrap](https://github.com/GoogleChromeLabs/bubblewrap) to wrap the PWA as a Trusted Web Activity (TWA):

```bash
npm i -g @bubblewrap/cli
bubblewrap init --manifest https://YOUR_USERNAME.github.io/scout/manifest.json
bubblewrap build
```
Upload the `.aab` to [Google Play Console](https://play.google.com/console). One-time **$25** developer fee.

### Apple App Store (iOS)
Use [Capacitor](https://capacitorjs.com/):

```bash
npm install -g @capacitor/cli
npm init @capacitor/app
npx cap add ios
npx cap copy
npx cap open ios   # Opens Xcode → Archive → App Store Connect
```
Requires an **Apple Developer account ($99/year)**.

---

## 🗂 File Structure

```
scout/
├── scout.html      # Full app — single self-contained file
├── manifest.json   # PWA manifest (icons, theme, display mode)
├── sw.js           # Service worker (offline caching)
└── README.md       # This file
```

---

## 🛠 Tech Stack

| Layer | Technology |
|-------|-----------|
| UI | Vanilla HTML5 + CSS3 |
| Logic | Vanilla JavaScript (ES6+, no frameworks) |
| Maps | Leaflet.js v1.9.4 + CartoDB tiles |
| Offline | Service Worker (PWA) |
| Build | None required |

---

## 🤝 Contributing

Contributions are welcome! Open an issue, submit a PR, or fork and build your own version.

---

## 📄 License

MIT License — free to use, modify, and distribute.

---

*Built with ❤️ by Gopika Aravind*
