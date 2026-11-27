# SabzLearn Frontend — Persian E-Learning Storefront

[![CI](https://github.com/pixel24-0/sabzlearn-frontend/actions/workflows/ci.yml/badge.svg)](https://github.com/pixel24-0/sabzlearn-frontend/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-3fb950.svg)](LICENSE)

The **frontend** of my SabzLearn clone — a complete RTL Persian e-learning storefront built with **vanilla JavaScript ES6 modules**: no framework, no build step, no dependencies. Every page, every component and every API call is hand-written and understandable line by line.

> <img src="assets/shir-o-khorshid.svg" width="28" alt="Shir-o-Khorshid" valign="middle"> توضیحات فارسی: [README-fa.md](README-fa.md)

<p align="center"><img src="docs/screenshots/home.png" alt="home page" width="720"></p>

## What's inside

| Pages | Highlights |
|---|---|
| **17 HTML pages** | home, courses, course detail, articles, article, cart, login (OTP), account/dashboard, teachers, about, FAQ, contact, rules, sandbox payment, 404 |
| **Vanilla ES6 modules** | router-less SPA-style navigation, cart + coupon logic, form validation, RTL layout, no framework and no build step |
| **API-ready** | every page talks to the backend through a small request layer — point it at the private backend (see below) or at any compatible API |

<p align="center">
  <img src="docs/screenshots/courses.png" alt="courses" width="440">&nbsp;
  <img src="docs/screenshots/course-detail.png" alt="course detail" width="440">
</p>

## Run it

```bash
cd project
python3 -m http.server 8000
# open http://localhost:8000
```

Static by design: works from any web server, CDN or cPanel directory. `python3 tests/run_tests.sh` runs the offline checks (page inventory, JS syntax, asset references).

## 💼 The backend is sold separately — $10

The **Django 5 backend** that powers this storefront is **not part of this public repository** — it is sold privately, delivered to the buyer after purchase.

| | |
|---|---|
| **Price** | **$10** (one payment, full source) |
| **Security** | **Full security**: 94 automated tests, token auth, OTP login flow, per-user ownership scoping, rate limiting on sensitive endpoints |
| **Scope** | 60+ API endpoints: auth, courses, cart + coupons, orders, wallet, tickets, sandbox payments, admin console |
| **Delivery** | After payment you receive the complete source ZIP directly (code, API reference, tests, cPanel + nginx/gunicorn deployment recipes) |
| **Contact** | [syx4000.s@gmail.com](mailto:syx4000.s@gmail.com) |

Full details: [docs/BACKEND-FOR-SALE.md](docs/BACKEND-FOR-SALE.md)

## Why this split?

The frontend is my public portfolio — I want employers and other developers to read it freely. The backend is a finished product: it contains the parts I would rather keep under version control in private, and it is available to anyone who wants the complete, working store instead of building one.

## Tested on

* CI on every push: page inventory, `node --check` on every ES6 module, placeholder scan, asset-reference resolution.
* Verified in Chromium and Firefox, desktop and mobile widths.

## License

MIT — see [LICENSE](LICENSE). Project: **Sabzlearn Frontend**.
