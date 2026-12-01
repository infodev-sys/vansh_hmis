# Upgrade Premium 1.1 to Phase 2 baseline

1. Back up your database and application. Create a **staging copy** of your existing MySQL database. Keep your original project folder unchanged.
2. Extract this package to a new directory. Copy your existing `.env` and set `DATABASE_URL` to the staging copy. Use the same strong JWT secret and existing super-admin credentials. Never paste passwords into source code.
3. If you initialized the earlier database with Prisma migrations, run the commands below. If you used `prisma db push` instead, do not blindly deploy the initial migration again: reconcile the migration history using Prisma's baselining procedure after checking that the actual Phase 1 schema matches. Do not reset or use `--accept-data-loss` on an existing database.

```
npm install
npx prisma validate
npm run db:generate
npx prisma migrate status
npm run db:migrate
npm run db:seed
npm test
npm run dev
```

`db:seed` adds required roles/permissions even with DEMO_SEED=false. To seed fictional data, set DEMO_SEED=true and supply the existing DEMO_PASSWORD on a development-only database. No existing demo user passwords are reset. New demo emails are pharmacist@demo.invalid, lab_technician@demo.invalid, pathologist@demo.invalid, radiologist@demo.invalid, radiology_technician@demo.invalid, hr_manager@demo.invalid, payroll_manager@demo.invalid, inventory_manager@demo.invalid, store_manager@demo.invalid, ot_manager@demo.invalid, emergency_doctor@demo.invalid, employee@demo.invalid. All are fictional; do not expose them on a public deployment. Existing roles remain unchanged except additive permissions. Log out and log in after seeding.

Visit `http://localhost:3000/login`, open a department in sidebar and choose Department overview. Master data can be created via directories. Department workflow forms use record IDs from those directories. To test new actions, use fictional patients and staff only. Run `npm run build` after live tests. The build was not run in the packaging environment.

See PHASE2-REPORT.md for the implemented and incomplete features; PHASE2-API.md for endpoints. Earlier README and TEST-REPORT are historical Phase 1 docs; this setup and report supersede Phase 1 status where applicable.
