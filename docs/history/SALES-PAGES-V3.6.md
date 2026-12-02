# Vansh HMIS V3.6 — Sales landing pages

The existing V3.5 application is extended with five public landing pages:

| Route | Purpose |
|---|---|
| `/sales` | Main sales hub with all target audiences |
| `/sales/hospital` | Hospitals, nursing homes, multi-specialty facilities |
| `/sales/clinic` | Doctors and outpatient clinics |
| `/sales/diagnostics` | Laboratory and radiology departments |
| `/sales/enterprise` | Multi-branch healthcare organizations |

## Design and conversion flow

Each page uses audience-specific editorial copy, full-width hospital photography backgrounds, legible overlays, an illustrative workflow panel, benefit cards, modules, workflow steps, database-driven pricing, a lead capture form, FAQ and mobile sticky demo CTA. The navigation, footer and home hero link to the sales hub. The existing hospital/clinic information pages remain available. No invented testimonials, statistics, certification or discounts have been added.

## Data and lead handling

- Active `SubscriptionPlan` records provide monthly/annual prices and configured module lists; verify the seeded demo prices before publishing commercially.
- Optional published `WebsitePage` rows with slugs `sales`, `sales-hospital`, `sales-clinic`, `sales-diagnostics`, `sales-enterprise` override the corresponding hero heading and copy. Other editorial copy is maintained in `lib/sales-content.js` (not business records).
- The lead form sends name, facility, email, phone, facility size, enquiry follow-up consent and requirements to the existing `/api/public/demo` endpoint. Size, audience and consent are included in the message field; no new columns or tables are needed. Existing DemoRequest management can review these leads. No automatic email, WhatsApp or marketing tracking has been added. This is enquiry follow-up consent, not blanket marketing consent; server-side consent enforcement and public endpoint anti-abuse controls need separate review.
- The form is not a patient intake form. Do not submit medical information.
- All pricing buttons lead to a demo/quotation form rather than collecting payment directly.

## Images and styling

`app/(site)/sales/sales.css` controls the sales experience. It uses the existing photographic CSS variables in `app/(site)/section-backgrounds.css` and bundled hospital illustration fallback. Existing images are remote URLs; their availability has not been checked. For production, replace these variables with properly licensed local photographs. No new image files are required for the page update.

## Local setup

Extract the ZIP to a separate folder. Copy your existing `.env` securely. For an already migrated V3.5 database, no migration or reseeding is needed.

```sh
npm install
npm run db:generate
npm test
npm run dev
```

Open `http://localhost:3000/sales` and navigate to each audience page. Submit a fictional business enquiry and check the existing admin demo-request list. Verify configured prices, mobile navigation, focus order, background image rendering, form failure/success states, and production build (`npm run build`).

## Verification and limitations

Offline source tests: 35/35 passing. JavaScript/JSX parse: 49 files, 0 syntax errors. New CSS parsed with PostCSS. The original API, Prisma schema/migrations, dashboards and authentication source files remain unchanged. No live Next.js/MySQL instance or browser-based end-to-end test was run, and the production build is unverified. Prior Phase 1–3 clinical, security and workflow limitations remain. This version is not a clinically validated production release.
