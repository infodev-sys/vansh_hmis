# Vansh HMIS V4.0 — Single Hospital Edition

The operational application now accepts staff and patient sessions only for one selected active hospital. Other hospital records, historical subscription payments, schema and migrations remain unchanged. Branches within the selected hospital are still supported; a fresh installation gets a single Main Hospital branch. Do not merge or delete existing hospital records.

## Existing database upgrade (back up first)

1. Stop old application instances and scheduled workers. Back up MySQL and use a staging database initially. Extract this ZIP into a separate directory and copy your existing .env file.
2. Set HOSPITAL_CODE to the existing hospital's actual unique code. Read the available hospital codes using `SELECT id, name, code, active FROM Hospital;` in your database console. For the existing fictional seeded hospital, the code is DEMO. A missing code is accepted only when there is exactly one hospital and it is active; multi-hospital databases require explicit selection.
3. Set HOSPITAL_ADMIN_EMAIL to an existing hospital administrator in the selected hospital, or the original global Super Admin email. If no account exists with that email, set HOSPITAL_ADMIN_PASSWORD to a new strong password. Existing account passwords are unchanged. The setup converts an explicitly selected global administrator into a scoped Hospital Admin, removes their global role assignment, and increments their session version. It refuses to move an account from another hospital. Legacy SUPER_ADMIN_EMAIL and SUPER_ADMIN_PASSWORD are supported as fallbacks. Do not use an administrator email from another hospital.
4. Run `npm install`, `npm run db:generate`, then `npm run db:single-hospital`. No new migrations are required when your V3.9 database is current. Run `npm run dev` and sign in again at /login. If the setup says role definitions are missing, initialize the existing schema using the fresh-install instructions, not a database reset.
5. Verify patient counts and existing records against the backup, test all roles, test direct foreign hospital IDs in APIs and reports, test portal login/record release, and check printing. Rotate JWT_SECRET when switching from old deployment if appropriate; this invalidates old staff sessions.

## Fresh install

Set HOSPITAL_CODE, HOSPITAL_NAME, HOSPITAL_ADMIN_EMAIL and a strong HOSPITAL_ADMIN_PASSWORD, plus DATABASE_URL, JWT_SECRET and APP_URL. Use DEMO_SEED=false for real installations. Run `npm install`, `npm run db:generate`, `npm run db:migrate`, `npm run db:seed`, then `npm run dev`. This creates the hospital, main branch, scoped admin and role definitions. The optional fictional demo seeder requires HOSPITAL_CODE=DEMO and a database with no non-demo hospital. It never creates a second hospital in an existing real database.

## Changes

- Unified login offers 18 staff roles plus Patient Login; global Super Admin is not a login option and global accounts cannot obtain operational sessions.
- Hospital profile edits only the configured hospital. Creating or deleting hospitals is blocked; hospital code and active flag cannot be altered in the UI/API. Use Administration > Hospital profile for branding information and existing SystemSetting for print letterhead.
- Hospital services replaces SaaS command center, preserving patient account provisioning, release/revoke, analytics, email reminders, support and aggregate AI tools. Optional provider credentials/consent still required; no subscription entitlement is needed. Subscription checkout, trial creation, plans management and payment webhooks are disabled. The old /dashboard/saas route redirects. Legacy /api/saas namespace stays for existing portal clients. Patient billing is unchanged.
- The public marketing/sales website is retained; global marketing CMS and platform resource editing through the staff console are disabled. Existing sales pages and legacy marketing pricing data are unchanged, not operational subscriptions.
- The background email worker is scoped to the configured hospital. The database backup script is still an operator-level whole-database backup, so retain strict access and use a separate database for an independent deployment where possible.
- No database schema or migration changes; no clinical records deleted. Old inactive hospital accounts are rejected by this instance but not deleted from MySQL. Prior platform support and subscription tables remain for history; do not use old versions against the same database concurrently.

## Validation and limitations

Offline tests and JavaScript/JSX syntax checks were run. No live MySQL server or installed project dependencies were available, so real database upgrades, authentication, browser UI, PDF rendering and production build have not been verified. This is a development update and does not certify clinical, privacy or security compliance. Existing limitations from earlier phases remain. Use staging with fictional records before production.
