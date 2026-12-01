# Vansh HMIS V4.0 — Single Hospital Edition

**Important:** Read [SINGLE-HOSPITAL-V4.0.md](./SINGLE-HOSPITAL-V4.0.md) first. Older instructions below describe historical versions; global Super Admin and SaaS checkout are disabled in V4.0.

# Vansh HMIS Premium 2.0 — Phase 2 development baseline

**Start here:** [Phase 2 setup](PHASE2-SETUP.md), [completion and limitations](PHASE2-REPORT.md), [API guide](PHASE2-API.md). The following content is retained Phase 1 documentation. This is not a production-ready clinical system.

# Vansh HMIS — Phase 1

**Digitalize Your Hospital. Simplify Every Department.**  
Powered by Vansh Marketplace.

This archive is an implementation baseline for Phase 1, not a certified production-ready clinical system. It contains a single Next.js App Router application, JavaScript/JSX, MySQL, Prisma, REST endpoints, and a responsive healthcare-themed interface. No Docker, separate backend, static application-data JSON, or Phase 2/3 modules are included. The schema metadata JavaScript is code describing database fields, not stored business records.

## Install locally (Windows / macOS / Linux)

Prerequisites: Node.js 22 LTS, npm, MySQL 8 (InnoDB, utf8mb4), and access to npm. Use a new database, not an existing production hospital database.

1. Extract the ZIP and open a terminal in `vansh-hmis`.
2. Create a database and a restricted database user in MySQL. Example (run as your database administrator and choose a strong unique password):

```sql
CREATE DATABASE vansh_hmis CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'hmis_user'@'localhost' IDENTIFIED BY 'your-strong-db-password';
GRANT ALL PRIVILEGES ON vansh_hmis.* TO 'hmis_user'@'localhost';
```

3. Copy `.env.example` to `.env` (`Copy-Item .env.example .env` in PowerShell, or `cp .env.example .env` in a Unix shell). Set `DATABASE_URL`, `APP_URL` and `SUPER_ADMIN_EMAIL`. URL-encode special characters in the database password. Generate a JWT secret with:

```bash
node -e "console.log(require('crypto').randomBytes(48).toString('hex'))"
```

Set `SUPER_ADMIN_PASSWORD` to a unique 12–72 byte password. For local fictional demo records, set `DEMO_SEED="true"` and `DEMO_PASSWORD` to a different unique 12–72 byte password. Never use demo credentials in a live hospital.

4. Run the commands in order:

```bash
npm install
npm run db:generate
npx prisma validate
npm run db:migrate
npm run db:seed
npm test
npm run dev
```

5. Open http://localhost:3000. Sign in at `/login`. The dashboard is `/dashboard`. Super Admin has platform navigation; hospital users have permission-scoped navigation. If the application fails to connect, verify the URL, database permissions, MySQL service, and migration output.

To test a production build, after successfully migrating a test database:

```bash
npm run build
npm start
```

Use HTTPS in production because production session cookies are marked Secure. Demo data must not be seeded into a production database. For production set `DEMO_SEED=false`, `NODE_ENV=production` when invoking the seed, and use unique environment secrets. The seed only creates initial role permissions and the platform account when demo seeding is off. Do not publish the sample privacy/terms content without review.

## Demo accounts

| Role | Email | Password |
|---|---|---|
| Super Admin | `SUPER_ADMIN_EMAIL` from .env | `SUPER_ADMIN_PASSWORD` |
| Hospital Admin | `hospital_admin@demo.invalid` | `DEMO_PASSWORD` |
| Branch Admin | `branch_admin@demo.invalid` | `DEMO_PASSWORD` |
| Doctor | `doctor@demo.invalid` | `DEMO_PASSWORD` |
| Receptionist | `receptionist@demo.invalid` | `DEMO_PASSWORD` |
| Nurse | `nurse@demo.invalid` | `DEMO_PASSWORD` |
| Accountant | `accountant@demo.invalid` | `DEMO_PASSWORD` |

Demo seeding creates a fictional hospital, two branches, 10 doctors, 100 patients, 50 appointments, 30 beds, 12 OPD records, 5 admissions, sample prescriptions, invoices and payments. The passwords are environment-controlled and hashed. Run demo seeding only in an isolated development database. Re-running the seed skips the demo hospital if it already exists; it does not reset passwords.

## Implemented source code

- Public marketing pages, DB-backed CMS page content, pricing and verified testimonial records, demo/contact enquiry submission.
- Responsive workspace with teal/navy styling, role-scoped sidebar, light/dark mode, account/password management, notifications dropdown and dashboard metrics from API queries.
- JWT cookie authentication, bcrypt password hashing (bcryptjs), database role/permission records, administrator-issued one-time password-reset tokens, login audit entries and session version checks.
- Hospital, branch, department, patient, doctor, schedule, appointment, OPD, IPD, ward/room/bed, clinical-note, vitals, diagnosis, prescription, order-request, consent, invoice/item, payment/refund, expense and ledger data forms/list endpoints.
- Appointment interval and availability checks; bed allocation/transfer/discharge transaction logic; invoice totals and payment/refund recalculation using Decimal; financial audit/ledger entries.
- Pagination, text search, generic module PDF/Excel exports (up to 2,000 records per request) and table printing. Date range supported in the export endpoint (`from`, `to`).
- Prisma schema with 43 models, initial SQL migration, seed, and offline static checks. String indexes are limited to VARCHAR(150) or integer combinations (utf8mb4), within the requested 1,000-byte ceiling for these indexes. MySQL engine validation is still required.

## Main files

- `app/(site)/`: marketing and authentication pages.
- `app/dashboard/`: workspace overview, generic module and account routes.
- `app/api/[...path]/route.js`: REST dispatcher, auth, dashboard, administration and reports.
- `lib/auth.js`: server-side session and permission checks.
- `lib/service.js`: scoped data operations and transactional workflows.
- `lib/schema-meta.js`: model metadata used for validation and UI forms.
- `lib/modules.js`: role policy and route aliases.
- `prisma/schema.prisma`: database models and relations.
- `prisma/migrations/`: initial SQL migration (no destructive reset).
- `prisma/seed.js`: role and fictional demo records.
- `tests/`: dependency-free source tests and optional parser check.

## REST API examples

All protected requests require the HTTP-only session cookie. POST/PATCH request bodies are JSON. The browser client uses same-origin fetch.

| Method | Endpoint | Purpose |
|---|---|---|
| POST | `/api/auth/login` | Email/password sign-in |
| GET | `/api/auth/me` | Session and role information |
| POST | `/api/auth/logout` | Sign out |
| GET | `/api/dashboard` | Scoped live metrics |
| GET, POST | `/api/patients` | Patient listing/creation |
| GET, PATCH | `/api/patients/:id` | View/update a patient |
| GET, POST | `/api/appointments` | Appointment listing/booking |
| PATCH | `/api/appointments/:id` | Reschedule or change status |
| GET, POST | `/api/opd` | OPD visits |
| GET, POST | `/api/ipd` | IPD admissions |
| POST | `/api/ipd/:id/allocate` | `{ "bedId": 1 }` |
| POST | `/api/ipd/:id/discharge` | `{ "summary": "...", "instructions": "..." }` |
| POST | `/api/billing` | Create invoice |
| POST | `/api/invoice-item` | Add invoice item |
| POST | `/api/payments` | Record payment |
| POST | `/api/refund` | Record refund |
| GET | `/api/reports/patients?format=xlsx` | Excel export |
| GET | `/api/reports/patients?format=pdf` | PDF export |
| POST | `/api/admin/assign-role` | `{ "userId": 1, "roleId": 2 }` |
| POST | `/api/admin/reset-token` | Admin-issued one-time reset token |
| POST | `/api/public/demo` | Public enquiry |

Most additional models use singular kebab-case paths, e.g. `/api/doctor-schedule`, `/api/prescription-item`, `/api/website-page`. List endpoints support `q`, `page`, `limit`, `branchId`. Hard deletion is intentionally disabled in the baseline to preserve medical and financial history; append-only records require reviewed correction workflows.

## Verification and outstanding work

Six dependency-free source tests and JavaScript/JSX syntax parsing passed in the authoring environment. npm registry DNS access and a MySQL server were unavailable, so **dependencies, Prisma validation, SQL migration execution, seed execution, live role logins, clinical workflows, concurrent operations, and `next build` are unverified**. See `TEST-REPORT.md` and run its acceptance checklist before use.

Important limitations: Generic data-entry screens are not yet specialized appointment calendar, EMR timeline, ward board, patient ID card or invoice/prescription PDF layouts. Actual file upload/storage, profile photographs, duplicate-patient matching, doctor-specific/field-level clinical record restrictions, online patient booking portal, automatic room charges, full discharge billing, discounts/credit notes, configurable permission editor/module activation enforcement, department-specific reports, notification generation, password reset email delivery, verified customer data, WhatsApp contact configuration and licensed brand fonts require further work. Payment entry records transactions; no external payment gateway is implemented. Clinical and financial audit behavior needs independent review. The UI uses custom components and Tailwind configuration rather than installed shadcn/ui components; font family declarations fall back to system fonts when not installed. The included SVG is an original illustrative mockup, not a live dashboard screenshot. No third-party images or font files are bundled.

Security before real patient use: complete role/field/doctor-patient assignment authorization, test cross-tenant access to every endpoint, prevent cross-patient encounter linkage, add rate limiting and abuse protection, audit export/access events, review session revocation and reset flows, encrypt and protect file storage, backup/restore, monitoring, retention and consent policies, and review applicable privacy/healthcare obligations. **Do not enter real patient records or deploy as a production clinical system until this review and acceptance testing are complete.**

Phase 2 and Phase 3 are intentionally not implemented.

## Premium interface update (v1.1)
See [PREMIUM-UPDATE.md](PREMIUM-UPDATE.md) for redesign scope, upgrade instructions and verification limitations. Existing database schema and APIs are unchanged.

## Version 3.0 staging extension
See [PHASE3-REPORT.md](PHASE3-REPORT.md), [PHASE3-API.md](PHASE3-API.md), and [PHASE3-DEPLOYMENT.md](PHASE3-DEPLOYMENT.md). This is a partial Phase 3 development baseline, not a production-ready clinical or commercial system. Earlier limitations remain. Public subscription pricing now uses SubscriptionPlan; legacy PricingPlan records remain intact. Phase 3 new APIs are namespaced `/api/saas` to avoid collision with existing patient billing endpoints.

## V3.3 sign-in redesign
See [WEBSITE-AUTH-V3.3.md](WEBSITE-AUTH-V3.3.md) for the updated staff and patient login routes and verification limits.

## V3.4 enterprise dashboard redesign
See [DASHBOARD-ENTERPRISE-V3.4.md](DASHBOARD-ENTERPRISE-V3.4.md) for UI changes, setup and verification scope.

## V3.5: Unified login page

Open `/login` to see every staff role and the Patient Login option. See [LOGIN-DIRECTORY-V3.5.md](LOGIN-DIRECTORY-V3.5.md) for the development-only demo email directory and upgrade details. No schema migration is required.

## V3.6 sales landing pages

See [SALES-PAGES-V3.6.md](SALES-PAGES-V3.6.md) for the five new public sales routes, lead capture, pricing and verification instructions. Existing V3.5 database users do not need a migration or reseed.

## V3.7: Patient view and hospital print letterhead
Open Patients and select the eye or printer action. For configuration, A4 Save as PDF instructions and verification status, see [PATIENT-VIEW-PRINT-V3.7.md](PATIENT-VIEW-PRINT-V3.7.md).

## V3.8 — Complete patient report
See [PATIENT-COMPLETE-REPORT-V3.8.md](PATIENT-COMPLETE-REPORT-V3.8.md) for UHID search, doctor access, patient billing/medicine history and PDF download. No database migration required.


## V3.9 sidebar cleanup
See [SIDEBAR-CLEANUP-V3.9.md](SIDEBAR-CLEANUP-V3.9.md).
