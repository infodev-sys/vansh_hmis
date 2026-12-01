# Vansh HMIS 1.1 — Premium UI update

This is a UI redesign of the existing Phase 1 project, not a database migration or a new clinical feature release.

## Changes
- Premium teal and deep clinical navy design system, typography hierarchy, spacing and responsive layouts.
- Marketing homepage with a schematic product preview, module cards, workflow section, database-managed hero content, pricing and verified testimonials.
- Responsive admin sidebar, role-aware shortcuts, module finder (Ctrl/Cmd+K), breadcrumbs, notifications and account menu, persisted theme preference.
- Database-driven overview with metric cards, registration chart, bed occupancy, recent records and role-aware quick access. Refresh and permitted-branch dropdown use existing APIs.
- Record management with search, status pills, row avatars, export actions and slide-out forms.
- Redesigned staff login with password visibility toggle.

## Upgrade from 1.0
Back up your existing project and database. Extract the new ZIP separately, retain your existing `.env` securely, and copy it into the new project. Run `npm install`, `npm run db:generate`, and `npm run dev`. Existing migration files, schema, API routes, service and seed remain unchanged. Do not reseed an existing live database. For a fresh installation follow README.md.

## Verification
- All 23 JS/JSX source files passed offline syntax parsing.
- All 6 existing static tests passed.
- Prisma schema, migration, seed and backend API code are unchanged.
- An offline markup generation check completed for the homepage and dashboard. Browser screenshot rendering timed out; the appearance has not been visually verified in a running browser.
- Dependencies are not installed in this environment. Production build, runtime UI interactions, responsive rendering and live database workflows remain unverified. Do not deploy to a real clinical environment without the existing security and acceptance review described in TEST-REPORT.md.
- No real patient records are bundled. The public dashboard illustration is explicitly labeled as an illustrative preview; live dashboard metrics still come from the API.

The prior Phase 1 limitations still apply; this release focuses on presentation, not completion of the outstanding clinical workflows.
