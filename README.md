# Leadz landing page

This repository is ready to publish as a static site.

## Project structure

- `index.html` is the full landing page.
- `logo-leadz.png` is the logo asset used by the page.
- `.github/workflows/deploy-pages.yml` deploys the site to GitHub Pages on pushes to `main`.
- `.nojekyll` disables Jekyll processing on GitHub Pages.
- `404.html` redirects unknown routes back to the site root.
- `deploy/` contains the nginx snippet and VPS helper script for mounting the site under `/leadz/`.

## Deploy options

### GitHub Pages with Actions

1. Push this repository to GitHub.
2. In the repository settings, open `Pages`.
3. Under `Build and deployment`, set `Source` to `GitHub Actions`.
4. Push to `main` or run the `Deploy Static Site` workflow manually.

### GitHub Pages from the branch root

Because this site has no build step, you can also publish it directly from the repository root.

1. Push this repository to GitHub.
2. In the repository settings, open `Pages`.
3. Under `Build and deployment`, set `Source` to `Deploy from a branch`.
4. Select branch `main` and folder `/(root)`.

### Any static host

You can also deploy the repository root directly to Netlify, Vercel, Cloudflare Pages, Surge, or any other static host.

- No build command is required.
- The publish directory is the repository root.
