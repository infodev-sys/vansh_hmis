# V4.0.3 — WebsitePage error and database preflight

The source schema and original Phase 1 migration already define WebsitePage and Testimonial. FAQ is defined in Phase 3. A P2021 error in production means the current connection cannot find an expected table. Possible causes include pending/failed migrations, schema drift, an incorrect DATABASE_URL, or table name casing. This patch does not guess which cause applies to your database.

## Public website repair

All four public routes (home, generic public page, sales hub, and sales segment) use optional CMS reads. Missing WebsitePage falls back to existing page copy; missing Testimonial hides testimonials. The previous optional FAQ behavior remains. A P2021 warning is logged server-side; other Prisma errors are rethrown. Clinical, financial, login, and enquiry queries are NOT bypassed. Unpublished legal content is not replaced with fabricated policies.

## Database diagnosis before production use

From the project root with the same DATABASE_URL as the live application (never publish its password):

```sh
npm install --include=dev
npm run db:generate
npm run db:check
npx prisma migrate status
```

The checker reads INFORMATION_SCHEMA only. It shows the connected database name, missing model tables and columns, and whether migration history is visible. It does not inspect patient records, perform DDL or repair tables. A successful check only verifies presence, not types, constraints, indexes, foreign keys or permissions. It includes retained legacy SaaS models because the Prisma schema still defines them. Production data and existing migration history are unchanged by the patch.

In Hostinger phpMyAdmin, select the database intended for HMIS and run `SELECT DATABASE();` and `SHOW TABLES;` to verify its name and inventory if SSH is unavailable.

## Recover the schema safely

1. Confirm DATABASE_URL points to the intended HMIS MySQL database and that the application and migration CLI use the same environment. Take a full backup and verify restore on a staging database before changes.
2. If this is a genuinely empty database, or the existing database has a consistent migration history and pending migrations, use `npm run db:migrate` (Prisma 6.19 migrate deploy) on staging first, then on production during maintenance. The included migrations are the original Phase 1, Phase 2 and Phase 3 SQL files. No destructive reset is necessary. Fresh installs also need secure one-hospital setup (`npm run db:single-hospital`) with configured credentials, not demo seeding. Do not run setup blindly on an existing database.
3. If the database already contains tables but no migration history (e.g., created with db push), or migration history says applied while tables are missing, do not blindly deploy or mark migrations applied. Review the actual schema against the checked-in schema and migration files, repair on staging, and reconcile/baseline only after verifying matching objects. Prisma migrate deploy does not detect/repair schema drift. Failed migrations must be diagnosed separately.
4. Run db:check and migrate status again; verify login and department workflows using fictional records in staging. Build and redeploy the application. Keep real records private.

Never use migrate reset, db push --force-reset, db push --accept-data-loss, or demo seeding as a production repair. If any checker reports missing objects or migration status errors, share the output with credentials redacted. Do not send database passwords or patient data.

## Verification

65/65 offline tests passed; 72 JS/JSX files parsed. The actual database and production build are not accessible from this environment and remain unverified.
