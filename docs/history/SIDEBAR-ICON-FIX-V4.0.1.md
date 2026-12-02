# V4.0.1 — Single Hospital sidebar fix

Based on the uploaded V4.0(1) archive, not the older V3.9 multi-hospital project.

## Changes
- Desktop sidebar switches between the existing 266px expanded navigation and a 76px icon-only rail.
- The main workspace is explicitly placed in grid column 2; on mobile it is placed in column 1, with the existing off-canvas drawer.
- All primary navigation icons and department group icons remain available. Native tooltips and accessible names identify the links. Clicking a collapsed department icon expands the sidebar and opens the group.
- Hospital services navigation, role filtering, profile, notifications and theme remain intact.

## Apply
Extract the full ZIP into a new directory or replace only `app/globals.css`, `components/enterprise-dashboard.css` and `components/Shell.jsx` from the patch (preserving the paths). Stop and restart the Next.js server. If stale styles persist, delete only the generated `.next` directory and restart, then hard-refresh the browser. Keep your current `.env` private and unchanged. No new database migration or seed is required for this UI fix.

## Verification
59 offline Node tests passed, 68 JavaScript/JSX source files parsed without syntax errors. Chromium checked representative shell markup with the actual CSS at widths 1440, 1024, 900 and 390px, in both sidebar states. At 1440px the collapsed rail is 76px wide and main content is 1364px wide. At 390px the main content is 390px wide, with the mobile drawer separate. Live Next.js authentication and production build were not tested. Existing single-hospital backend and Prisma files remain unchanged.
