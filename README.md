# Vansh HMIS 4.1.6 — Demo booking management and WhatsApp alerts

**Important for existing installations:** Back up and import `database/demo-booking-upgrade.sql` before deploying this version. See [DEMO-BOOKING-V4.1.6.md](DEMO-BOOKING-V4.1.6.md) for admin workflow, Hostinger deployment and optional WhatsApp setup.

# Vansh HMIS 4.1.0 — MySQL2 development candidate

This package is derived from the V4.0.5 Single Hospital source. It replaces Prisma Client and CLI with the mysql2 Promise connection pool, parameterized SQL, and decimal.js for financial calculations. The existing application-level query interface is retained by a custom compatibility layer in `lib/mysql-adapter.js`, rather than rewriting every workflow. The 110 existing physical table definitions and historical SQL migrations are preserved; no data migration or ORM-generated code is needed for an already complete database.

**Not a verified production release.** No dependency installation, real MySQL execution, production Next.js build, or live Hostinger testing was possible in the development environment. The previous HMIS clinical/security limitations remain. The adapter implements the query shapes found in the source, not all Prisma semantics. In particular, per-transaction Prisma timeout options are not reproduced; relation loading uses additional SQL queries. Verify transactions, concurrent writes, query performance, financial totals, tenant scoping and all clinical workflows on a staging copy before replacing the live application. Do not send real patient data to an unverified deployment.

## Existing database (recommended upgrade)

1. Back up the existing database and deployed application. Restore a copy into a separate staging database.
2. Extract this source into a new folder. Copy your existing environment variables, using the staging DATABASE_URL initially. Do not include .env, node_modules or .next in the deployment ZIP.
3. Run `npm install --include=dev`, then `npm run db:check`. This is a read-only table/column presence check, not a full constraint or data validation. If tables or columns are missing, repair the staging schema from `database/migrations/` after reviewing actual metadata, or restore a complete backup. Never import the fresh-install script into an existing database. No seed or reset is required for an already configured hospital.
4. Run `npm test`, `npm run build`, `npm run start`. Test the homepage, /login, /api/health, patient registration, appointments, OPD/IPD, billing, pharmacy stock, all reports and the patient portal. Test with fictional records; verify tenant/branch restrictions and concurrent transactions on staging.
5. Only after acceptance, deploy the same tested source and lockfile with production settings. No change to the existing DATABASE_URL format is required.

## New empty database only

Create a new empty MySQL database with utf8mb4. Import `database/fresh-install.sql` using phpMyAdmin. This concatenates the original 3 SQL migrations in order; it is NOT idempotent and must not be used on an existing database. Set HOSPITAL_CODE, HOSPITAL_NAME, HOSPITAL_ADMIN_EMAIL, HOSPITAL_ADMIN_PASSWORD, JWT_SECRET and DATABASE_URL. Set DEMO_SEED=false. Run `npm install --include=dev`, `npm run db:check`, `npm run db:seed` (initial role and admin setup; no fictional records with DEMO_SEED=false), `npm run dev`. For production, use the build/start commands instead. If SSH is not available, arrange the one-time initialization using an authorized environment with DB access.

## Hostinger deployment

Framework Next.js, Node.js 22.x, npm, project root. Build command `npm run build`; start command `npm run start` if exposed. Do not run `db:generate`, Prisma commands or demo seed during build. Retain existing environment variables. `DB_SSL=true` enables certificate-verified TLS for a supported remote database; set DB_SSL_CA if a private CA is needed. Credentials with URL-reserved characters must be percent encoded. `NODE_OPTIONS` workaround is not required by the MySQL adapter. Existing Next dependency tracing and compatibility script are retained, as the generator-function error is not proven to be caused by Prisma. Removing Prisma does not guarantee this unrelated packaging error is resolved. If it persists inspect Hostinger runtime dependency files and build logs; contact Hostinger about their dependency packaging.

## File layout

- `lib/db.js`: lazy mysql2 pool
- `lib/mysql-adapter.js`: parameterized SQL compatibility layer and transaction handling
- `lib/mysql-schema.js`: static schema metadata, no application records
- `database/fresh-install.sql`: full historical schema, empty database only
- `database/migrations/`: original SQL files; `database/legacy-schema.txt`: reference only, no generator usage
- `database/seed.js`: initial roles/admin and optional development demo data
- `scripts/check-database.js`: read-only check
- `docs/history/`: historical documents from earlier versions; old Prisma commands in these files are obsolete.

See MYSQL2-UPDATE.md for verification and limitations.

## V4.1.3 origin validation update

See `ORIGIN-FIX-V4.1.3.md` for the required production APP_URL and origin-validation changes.

### V4.1.4 hospital selection
See [HOSPITAL-SELECTION-V4.1.4.md](HOSPITAL-SELECTION-V4.1.4.md) for explicit hospital ID selection and diagnostics.
