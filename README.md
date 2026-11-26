# pescelab.com — deployed site

This repo is the **deployment target** for [https://www.pescelab.com](https://www.pescelab.com) — Roberto Pesce's personal homepage, served by GitHub Pages.

> **Don't edit this repo.** It is force-pushed as a single squashed commit by an automated publish script from the private source repo (`rpesce/pesce-lab-growth`), which is the source of truth and holds the full git history. Manual changes here are overwritten on the next publish.

## How it deploys

- Every push to `main` triggers the GitHub Actions workflow (`.github/workflows/deploy.yml`): build with Vite → upload artifact → deploy to GitHub Pages.
- The custom domain `www.pescelab.com` is configured via `public/CNAME`.
- The source lives in the private repo — to change the site, publish from there.

## The site

A single-page portfolio — Hero, work stories, testimonials, about, building, contact — plus a downloadable CV PDF. Fully static: no backend, no external data. Bundle ≈ 56 kB gzipped JS + 3 kB CSS.
