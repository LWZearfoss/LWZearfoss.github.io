# luke.zone

Personal site and resume for Luke W. Zearfoss, hosted at [luke.zone](https://luke.zone) on Cloudflare Pages.

## Structure
- `index.html` — Berkshire-inspired landing page (light + heritage navy/gold dark mode)
- `resume.html` — Responsive HiDPI PDF.js resume viewer
- `resume.pdf` — Rendered 1-page resume PDF
- `404.html` — Custom 404 page
- `favicon.svg` — Navy & gold monogram favicon
- `resume-src/resume.html` — Editable print-CSS HTML source for `resume.pdf`
- `scripts/build-resume.sh` — Re-renders `resume.pdf` from `resume-src/resume.html` via headless Chrome

## Updating the Resume
1. Edit `resume-src/resume.html`.
2. Run `./scripts/build-resume.sh` to regenerate `resume.pdf`.
3. Commit and push to GitHub (auto-deploys if connected to Cloudflare Pages or GitHub Pages).
