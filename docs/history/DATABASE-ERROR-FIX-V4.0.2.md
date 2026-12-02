# V4.0.2 — Single Hospital public pricing fix

The V4.0.1 public homepage, pricing and sales routes still queried `SubscriptionPlan`, even though subscription checkout was disabled. This could fail with Prisma P2021 when the Phase 3 table did not exist. All four public route files now omit the subscription queries. The pricing UI offers a quotation via the existing demo enquiry workflow instead. The development seeder no longer creates subscription plans. Optional public FAQ content degrades to an empty list only for P2021, logging a warning; other database failures still propagate.

## Deploy

Back up your current live database and source first. Replace the source with the full V4.0.2 package or apply the patch preserving relative paths. Keep your existing production environment variables, including DATABASE_URL and HOSPITAL_CODE. Rebuild and redeploy in Hostinger; the compiled .next directory must be regenerated. Do not overwrite your live .env.

```sh
npm install
npm run db:generate
npm run build
```

Use `npm run start` as the production start command if configured manually.

## Database status

No Prisma schema or migration files were changed by this fix. Removing an obsolete public read does not repair other missing clinical or Phase 3 tables. Verify that DATABASE_URL points to the intended live MySQL database (do not share its password) and run `npx prisma migrate status` using that configuration. For a database managed by Prisma migrations, back up first and run `npm run db:migrate` if migrations are pending. For a database previously initialized with `prisma db push` or manual SQL, reconcile/baseline its migration history first; do not blindly apply the initial migration to existing tables. Do not run migrate reset or db push --accept-data-loss. Do not seed demonstration records in production.

## Checks

61 offline tests pass, including no subscription pricing dependency on public routes and optional FAQ error handling. Source syntax parsed successfully. No live MySQL or Hostinger deployment was tested. Legacy disabled SaaS implementation and database models/migrations remain for compatibility; this is not a schema removal.
