# Vansh HMIS V3.2 — actual public website redesign

This update modifies the working Next.js source, not a website mockup. It preserves the V3.1 schema, migrations, APIs, staff dashboards, patient portal functionality, authentication and package dependencies. No database migration or reseeding is needed for an existing working V3.1 database.

## Changes
- Eight named hospital/healthcare photo sources are assigned using CSS variables. Each homepage section has a photographic background, a contrasting overlay, and the existing bundled SVG fallback. The testimonials section is still shown only when verified testimonials exist in MySQL. Footer and login artwork also have backgrounds; no new mockup or generated photo file is included.
- About, Features, Solutions, Hospital Management Software, Clinic Management Software, Pricing, Book Demo, Contact, Privacy, Terms and account recovery use a new full-width hero and section-based layout. About has platform, audience, team, implementation and demo sections. Module pages have detailed explanatory cards and working navigation links. The existing patient portal is not redesigned.
- Existing CMS title/content, pricing, testimonials, FAQ and enquiry submission are preserved. New explanatory marketing copy is written in JSX as interface copy, not new business records. Published legal text is retained, not fabricated. Pricing is not hardcoded.
- Light and dark photographic overlays, responsive cards, readable form panels and mobile adjustments are included. The original header and footer navigation links remain.

## Photo sources and local replacement
Photo references below are free-stock photo pages found on Pexels. Review their license and suitability for commercial use. Stock subjects do not represent actual customers or employees.

| CSS variable | Source |
|---|---|
| --photo-lobby | https://www.pexels.com/photo/hospital-beds-in-the-hallway-11660582/ |
| --photo-tech | https://www.pexels.com/photo/medical-professional-using-computer-9574502/ |
| --photo-team | https://www.pexels.com/photo/doctors-and-nurses-in-a-hospital-6129507/ |
| --photo-care | https://www.pexels.com/photo/medical-professionals-using-a-laptop-7800551/ |
| --photo-corridor | https://www.pexels.com/photo/photo-of-a-hospital-hallway-6234630/ |
| --photo-interior | https://www.pexels.com/photo/interior-of-a-hospital-21073473/ |
| --photo-ward | https://www.pexels.com/photo/hospital-beds-in-the-hallway-11660581/ |
| --photo-research | https://www.pexels.com/photo/doctors-working-together-on-a-research-5452228/ |

Direct CDN requests/downloads are blocked in this environment; CDN rendering has not been verified. For reliable production display, download your chosen licensed photos, optimize as WebP and place under `public/images/`. In `app/(site)/section-backgrounds.css`, replace the eight remote CSS variable values with local paths, e.g. `--photo-team: url('/images/hospital-team.webp');`. This also removes third-party photo requests. All sections retain a local SVG fallback and a solid background color if remote requests fail.

## Apply the update
Either extract the full ZIP and copy your existing .env into it, or copy only these four files into your existing V3.1 project:
- `app/(site)/layout.jsx`
- `app/(site)/page.jsx`
- `app/(site)/[slug]/page.jsx`
- `app/(site)/section-backgrounds.css`

Run `npm install` if dependencies are missing, then `npm run dev`. Check `/`, `/about`, `/features`, `/solutions`, `/hospital-management-software`, `/clinic-management-software`, `/pricing`, `/book-demo`, `/contact`, `/privacy`, `/terms`, and `/login`. Test photo loading and mobile layouts. For deployment, run `npm run build` first.

## Verification
20/20 existing offline tests pass; all 41 JS/JSX files parse. Only the four public-site source files and this guide differ from V3.1. Browser screenshots, CDN rendering, production build and live database workflows have not been verified. The Phase 1–3 limitations remain; this update is not a clinical or production-readiness certification.
