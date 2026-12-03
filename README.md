<div align="center">

# GiZano Portfolio

### Giovanni Zanotti — BSc Computer Science Student @ UniPi

Personal portfolio website focused on Embedded Systems, Edge Computing, IoT, and software projects.

<br>

![HTML5](https://img.shields.io/badge/html5-%23E34F26.svg?style=for-the-badge&logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/css3-%231572B6.svg?style=for-the-badge&logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/javascript-%23323330.svg?style=for-the-badge&logo=javascript&logoColor=%23F7DF1E)
![Bootstrap](https://img.shields.io/badge/bootstrap-%238511FA.svg?style=for-the-badge&logo=bootstrap&logoColor=white)
![GitHub Pages](https://img.shields.io/badge/github%20pages-121013?style=for-the-badge&logo=github&logoColor=white)

<br>

[![Website Status](https://img.shields.io/website?label=Live%20Site&style=flat-square&url=https%3A%2F%2Fgiovanni-zanotti.is-a.dev)](https://giovanni-zanotti.is-a.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square)](https://opensource.org/licenses/MIT)

**Live:** [giovanni-zanotti.is-a.dev](https://giovanni-zanotti.is-a.dev)

</div>

---

## Overview

Static portfolio website for Giovanni Zanotti (GiZano), built with plain HTML, CSS, and vanilla JavaScript. No framework, no bundler, no build step required for local development — the site is deployed directly on GitHub Pages.

The site includes the main portfolio, project case studies, a linktree page, privacy policy, custom 404, interactive demos, and EN/IT internationalization.

## Key Features

- **Static & lightweight**: Semantic HTML5, custom CSS, ES6+ JavaScript, Bootstrap 5 (local), Font Awesome (local).
- **Responsive UI**: Mobile-first layout with Bootstrap utilities and custom styles.
- **Internationalization**: EN/IT toggle with per-page dictionaries in `Script/i18n/`.
- **SEO & discoverability**: Canonical URLs, Open Graph/Twitter metadata, JSON-LD, `sitemap.xml`, `robots.txt`, `llms.txt`.
- **Privacy & consent**: Google Analytics 4 loaded through consent handling (`Script/consent.js`) and documented in [`privacy.html`](./privacy.html).
- **Shared components**: Centralized project/privacy footer via `Script/footer.js`; homepage keeps its own inline footer/contact layout.
- **Interactive project content**: Dedicated project pages, demos (Burrows-Wheeler, QuakeGuard), and Reveal.js-based presentation subprojects.
- **Automation/QA**: GitHub Actions for sitemap generation, Hashnode sync, badge refresh, QR generation, and audit/deploy checks.

## Tech Stack

| Area | Technologies |
|------|--------------|
| Frontend | HTML5, CSS3, Vanilla JavaScript (ES6+) |
| UI | Bootstrap 5 (local), Font Awesome 6 (local), self-hosted fonts |
| SEO/Metadata | Open Graph, Twitter Cards, JSON-LD, sitemap, robots, web manifest |
| Analytics | Google Analytics 4 (consent-gated) |
| Hosting/CI | GitHub Pages, GitHub Actions |

## Featured Projects

| Project | Description | Page |
|---------|-------------|------|
| **QuakeGuard** | Distributed IoT earthquake early-warning architecture (ESP32-C3, MQTT, FastAPI, Redis, PostGIS, React Native). | [`projects/quakeguard.html`](./projects/quakeguard.html) |
| **ClimbStack** | Local-first, offline-first gamified productivity mobile app (React Native, SQLite). | [`projects/climbstack.html`](./projects/climbstack.html) |
| **bE-More** | Corporate energy monitoring/optimization system with IoT and Edge AI. | [`projects/be-more.html`](./projects/be-more.html) |
| **Curious Traveler** | Async Python/API orchestration project for travel data aggregation. | [`projects/curious-traveler.html`](./projects/curious-traveler.html) |
| **Telegram Secretary Bot** | Python bot bridging Telegram and Google Calendar workflows. | [`projects/telegram-bot.html`](./projects/telegram-bot.html) |
| **Burrows-Wheeler Transform** | Algorithm deep-dive with interactive BWT demo. | [`projects/burrows-wheeler.html`](./projects/burrows-wheeler.html) |
| **Private Chat** | LAN/CLI chat project page. | [`projects/private-chat.html`](./projects/private-chat.html) |
| **Bench of Kindness** | Real-life engineering/design project. | [`projects/bench.html`](./projects/bench.html) |
| **Web Presentations** | Collection of web-based presentations and Reveal.js subprojects. | [`projects/web-presentations.html`](./projects/web-presentations.html) |

## Project Structure

```text
.
├── index.html                  # Homepage / portfolio
├── links.html                  # Linktree-style links page
├── privacy.html                # Privacy policy
├── 404.html                    # Custom 404 page
├── llms.txt                    # LLM-friendly site summary
├── site.webmanifest            # PWA/web manifest metadata
├── sitemap.xml                 # Generated sitemap
├── robots.txt
├── CNAME
├── assets/                     # Images, PDFs, badges, media (kebab-case)
├── projects/                   # Project case-study pages + presentation subprojects
│   ├── *.html                  # Main project pages
│   ├── be-more/                # Compiled React sub-app
│   ├── LevelUp/                # Redirect pages
│   └── *-presentation/         # Reveal.js presentation subprojects
├── Script/
│   ├── consent.js              # Analytics consent handling
│   ├── footer.js               # Centralized footer for project/privacy pages
│   ├── nav.js                  # Navbar behavior
│   ├── projects-grid.js        # Portfolio grid interactions
│   ├── i18n.js                 # I18n engine
│   ├── i18n/                   # Per-page EN/IT dictionaries
│   ├── *-demo.js               # Interactive demos
│   ├── generate-qr.py          # Linktree QR generator
│   └── update-hashnode.py      # Hashnode article sync
├── Style/
│   ├── globals.css             # Shared variables/base styles
│   ├── index.css               # Homepage styles
│   ├── projects.css            # Shared project page styles
│   ├── quakeguard.css          # QuakeGuard-specific styles
│   ├── bootstrap.min.css
│   └── font-awesome/           # Local Font Awesome assets
├── scripts/                    # Audit/QA scripts used by CI
└── .github/workflows/          # CI/CD and automation workflows
```

## Development

This is a static site. You can open `index.html` directly or serve the repository with any static file server for local testing.

```bash
# example
python3 -m http.server 8000
```

### QA / Audit

CI runs audit scripts before deploy:

```bash
./scripts/audit.sh
```

The deploy workflow also stamps a build SHA into `index.html` and runs a post-deploy live audit.

## GitHub Actions

| Workflow | Purpose |
|----------|---------|
| `audit.yml` | Pre-flight audit, GitHub Pages deploy, post-deploy live audit |
| `generate-sitemap.yml` | Regenerates `sitemap.xml` and opens a PR |
| `hashnode-rss.yml` | Syncs latest Hashnode article and opens a PR |
| `badges.yml` | Refreshes static badges/assets and opens a PR |
| `qr-linktree.yml` | Regenerates linktree QR and opens a PR |

Automation workflows open pull requests because `main` requires a PR and a passing pre-flight audit. Approve any pending workflow runs, then merge once the check is green.

## Notes

- `index.html` has its own inline contact/footer social links; project/privacy pages use the centralized footer from `Script/footer.js`.
- `projects/quakeguard.html` currently uses a custom footer layout.
- When editing footer social links, update `Script/footer.js` and `index.html` (and check QuakeGuard if applicable).
- `projects/be-more/` is a compiled sub-app; source is not maintained in this repository.

<div align="center">

---

© 2026 Giovanni Zanotti. All Rights Reserved.

<!-- QR-LINKTREE-START -->
### 📱 Linktree QR Code

Scan to view all my links:

<img src="assets/home/linktree-qr.png" alt="Linktree QR Code" width="200">

**🔗 [https://giovanni-zanotti.is-a.dev/links](https://giovanni-zanotti.is-a.dev/links)**
<!-- QR-LINKTREE-END -->

</div>
