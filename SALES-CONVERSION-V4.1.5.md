# Vansh HMIS — Sales design update V4.1.5

Based on V4.1.4 Single Hospital / MySQL2. This is a public marketing UI update, not a clinical or authentication release.

## Routes
- `/sales` — primary advertising landing page.
- `/sales/hospital`, `/sales/clinic`, `/sales/diagnostics`, `/sales/enterprise` — existing targeted routes, now using the shared conversion layout. The enterprise URL is retained for compatibility but its content describes advanced departments in one hospital.

## Changes
- Hospital photography backgrounds (existing external Pexels URLs and local SVG fallback), premium dark navy / mint hero, illustrative dashboard and complete patient report previews, problem/solution cards, module breakdown, patient journey, role workspaces, tailored quotation, demo enquiry, FAQs and responsive sticky CTA.
- Uses existing optional WebsitePage CMS title/content if present; edit the `sales` or `sales-<segment>` records if they override the new default text.
- Enquiry still posts to `/api/public/demo` and stores business contact details in the existing DemoRequest table. No new API, table or dependency. No patient data should be entered in the marketing form.
- No fabricated testimonials, numerical performance guarantees, commercial prices, contact numbers or certification claims.

## Deploy
Copy the existing environment configuration into the new project; retain the current APP_URL, DATABASE_URL, JWT_SECRET and HOSPITAL_ID. Build using `npm install` then `npm run build`. Deploy with the existing Hostinger settings. No database migration or reseeding needed for this UI update. Do not upload node_modules or .next. Verify the demo form on staging and confirm the sales enquiry is stored; the DemoRequest table must already exist.

## Verification
101/101 offline automated tests passed, including three additional sales checks; 77 JavaScript/JSX files parsed without errors; sales stylesheet parsed with PostCSS. Production build, live browser rendering, external photo availability and live lead submission have not been verified. Product previews are illustrations, not live screenshots. The current product still needs live clinical, security and workflow acceptance testing before use with real patient information. The layout is designed to support conversions, but conversion uplift has not been measured.
