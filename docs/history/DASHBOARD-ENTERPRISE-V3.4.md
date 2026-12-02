# Vansh HMIS V3.4 — Enterprise workspace UI

This update extends the actual V3.3 Next.js source. It does not change the MySQL schema, API implementations, permissions, migrations, seeders, or public marketing routes. It is a UI update to the existing development baseline, not a new production-ready release.

## Design changes
- Shared staff shell: navy sidebar, clearer active state, distinct department icons, correct breadcrumbs for department and SaaS pages, refined search, notification/profile menus, light/dark themes, responsive navigation.
- Command center: two-column gradient welcome area and permitted live snapshot; color-coded KPI cards; real registration-period total, existing Recharts registration chart and improved bed capacity visualization; recent registrations and shortcut tiles. No invented growth percentages or chart statistics.
- Record directories: shared header and real API result count/page count, access label, refined search/export toolbar, alternating table rows, status indicators, and slide-out form styling. Applies to all existing generic Phase 1 and Phase 2 record routes (including billing, hospital management and CMS directories).
- Department dashboards: distinct icons and accent colors for pharmacy, lab, radiology, EMR, HR, inventory, accounts and emergency/OT. Existing action handlers and role filters remain intact.
- SaaS command center: new tab, metric, plan, form, chart-panel and table styling.
- My account: profile and password cards. Patient portal: authenticated dashboard, metrics, record lists and communication preferences styling; sign-in screens retained from V3.3.
- Shared styles: `components/enterprise-dashboard.css` is imported by `app/dashboard/layout.jsx`; authenticated patient portal styles are appended to `components/auth-frame.css`. All styling is scoped to avoid changing public pages.

## Upgrade
1. Extract the ZIP to a separate directory. Copy the existing `.env` into it. Do not share credentials.
2. Install dependencies (`npm install`) and regenerate the existing Prisma client (`npm run db:generate`) if needed.
3. Start (`npm run dev`). Sign in at `/login`, then inspect `/dashboard`, record pages, `/dashboard/saas`, `/dashboard/account`, and `/patient-portal`. Use a staging database with fictional records for tests.
4. If the browser retains old CSS, stop the old server, restart from the extracted folder and hard-refresh (Ctrl+Shift+R). No schema migration or reseeding is required for a database already at Phase 3.

## Verification
- 42 JS/JSX source files parsed without syntax errors.
- 27/27 dependency-free tests passed (23 prior + 4 new UI source checks).
- Both updated CSS files parse successfully with PostCSS.
- API, Prisma, server library, script and public asset files are byte-identical to V3.3.
- Offline browser layout check of the actual Shell and Dashboard JSX structure, using mocked React state, links, icons, and chart component with fictional data, at 1440px and 390px: no horizontal document overflow. This is not a live Next.js render, real Recharts check, or end-to-end test.
- Full production build, real authentication, data loading, workflow behavior and full browser coverage of every page remain unverified because application dependencies and a running MySQL server are not available here. No new business workflows were implemented. Existing earlier clinical, regulatory and security limitations still apply; do not deploy with real patient data until acceptance and security testing pass.
