# Vansh HMIS V3.1 — premium public website update

This is the Phase 3 V3.0 project with public website-only design changes. All existing APIs, database schema/migrations, seeders, dashboard components, authentication and configuration are preserved byte-for-byte.

## Changes
- Full-width hospital photographic background with a dark clinical navy readability overlay, larger headline, mint primary CTA, transparent secondary CTA and a small glass-style product card.
- Separate product showcase using the existing illustrative dashboard component (no fabricated patient data).
- Refined module cards, workflow section, final call-to-action, and mobile navigation.
- Mobile-specific photo crop, keyboard focus styles and reduced-motion support.
- Homepage title, copy, subscription plans, verified testimonials and FAQ still read from MySQL as before.

## Photo and local hosting
The CSS references the hospital-themed Unsplash image at https://images.unsplash.com/photo-1516549655169-df83a0774514 with separate desktop/mobile sizes. The image is loaded by the visitor's browser, not by the Node server. Direct image download was blocked by the development environment's DNS/network restrictions, so no photographic file is bundled. An original local SVG illustration of a hospital reception is bundled as a fallback, with a solid background behind both image layers. Remote photo availability and final appearance were not verified in a browser. Review the source image and its licensing before public commercial use; Unsplash license information: https://unsplash.com/license.

For production, use a locally hosted photograph you have rights to use:
1. Save an approved landscape hospital photo as `public/images/hospital-hero.webp` (recommended width 2000–2400 px, optimized WebP).
2. In `app/(site)/home-premium.css`, replace **both** `url('https://images.unsplash.com/...')` values with `url('/images/hospital-hero.webp')`. Keep the gradient and SVG fallback layers intact.
3. Reload the website and check the desktop and mobile hero cropping. This also avoids third-party photo requests.

## Apply to an existing project
If the existing Phase 3 application has local changes, copy only these files into their matching locations:
- `app/(site)/page.jsx`
- `app/(site)/layout.jsx`
- `app/(site)/home-premium.css`
- `app/(site)/public-nav.css`
- `public/images/hospital-hero-fallback.svg`

Otherwise extract the complete ZIP to a new directory and copy the existing `.env` file. Run `npm install` if dependencies are not installed, then `npm run dev`. No migration, database reset or seeding is required for this design-only update on a working Phase 3 database. For production, run `npm run build` and follow the existing deployment instructions after verification.

## Verification and limitations
- Existing offline tests: 20/20 passed.
- JavaScript/JSX syntax: 41 files parsed without errors.
- Existing backend files and earlier migrations unchanged (byte comparison).
- SVG XML and CSS tokenization checked.
- Actual browser layout, remote image rendering, production build and live database operations are not verified here. Earlier Phase 3 functional and security limitations remain unchanged. This is a UI-only update, not a production-readiness certification.
