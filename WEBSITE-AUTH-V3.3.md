# V3.3 – Staff and patient login redesign

This update extends V3.2, without changing authentication endpoints, Prisma, database migrations, or admin modules.

## Routes
- `/login` – staff login, existing email/password login and existing password recovery link.
- `/patient-portal` – patient login, initial loading screen, required password change screen, existing authenticated portal with refreshed banner.

Both sign-in pages use `components/AuthFrame.jsx` and `components/auth-frame.css` with responsive full-width background photography, navy/teal overlays, white translucent cards, clear form inputs, password visibility toggles, loading/error states and links between staff and patient portals. The authenticated patient portal retains its existing records and consent flows.

## Background configuration
The shared public background variables in `app/(site)/section-backgrounds.css` supply `--photo-team` for staff and `--photo-care` for patients. These point to the existing external Pexels URLs. The bundled `public/images/hospital-hero-fallback.svg` remains the offline fallback. Direct downloading failed due to DNS resolution; the actual photos were not verified. To use licensed local images, copy them into `public/images/` and override the two `--auth-photo` declarations in `components/auth-frame.css` with `url('/images/your-file.webp')` paths. No separate website mockup is included.

## Installation
Extract the full ZIP, copy your existing `.env`, then run `npm install`, `npm run db:generate` (if needed), `npm run dev`. No migrations or seeding are required if V3.2 was already installed. Restart the development server and hard-refresh the pages. If deployed, rebuild and redeploy the site.

## Verification
- 42 application JavaScript/JSX files parsed without errors.
- 23 offline source and workflow-rule tests (including three new auth UI source checks).
- Prisma schema, migrations, API files and backend library files unchanged from V3.2.
- Actual browser rendering, live authentication, external images and production build remain unverified. The environment cannot resolve external photo hosts and does not have the app dependencies or a running MySQL database installed. This UI update does not resolve previously documented production-readiness gaps.
