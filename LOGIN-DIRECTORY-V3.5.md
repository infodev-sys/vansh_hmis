# V3.5 – Unified login directory

The existing `/login` page now shows all 19 staff roles from the existing authorization policy, plus Patient Login. The role cards are grouped by department. Selecting a staff card updates the sign-in heading, resets the form, and focuses the email input; staff authentication remains `/api/auth/login`, and successful sign-in opens `/dashboard` with the actual account's database permissions. Selecting a role is not an authorization grant or a role override. Patient Login opens `/patient-portal` and uses the existing separate patient authentication system. Staff and patient sign-out return to `/login` after successful patient sign-out (staff sign-out behavior is unchanged).

## Optional fictional demo email directory

Use only with a fictional local development database. In `.env`:

```env
DEMO_SEED="true"
SHOW_DEMO_LOGINS="true"
```

Run `npm run dev` (restart if changing environment variables). All seeded staff demo emails except the platform administrator are displayed and prefilled on role selection. Patient Login also prefills `patient@demo.invalid` when opened from the directory. These are example identities from the existing seed policy, not a list of actual database users or a guarantee that a given demo account has already been seeded. Enter the password used when seeding the account (`DEMO_PASSWORD`). For Super Admin, use the configured `SUPER_ADMIN_EMAIL` and `SUPER_ADMIN_PASSWORD` used during initial seeding. Reseeding does not reset existing passwords. Never publish actual passwords or expose a demo database to the public. Demo email display is disabled unless all three conditions are met: NODE_ENV=development, DEMO_SEED=true, SHOW_DEMO_LOGINS=true. No password or platform administrator email is sent as a client prop. Production still shows role names and a standard login form, not demo account identities.

## Upgrade

Extract to a fresh folder, copy your existing `.env`, run `npm install`, `npm run db:generate`, and `npm run dev`. No migration, reset or reseed is needed for an already initialized V3.4 database. Existing backend, Prisma schema/migrations, permissions, website and admin dashboard remain unchanged.

## Verification

31/31 offline automated tests passed, 44 JS/JSX files parsed, and the new CSS parsed. These checks are not live browser or database authentication tests. The package has not been built or run against a live database in this environment. Earlier clinical and production limitations remain. The demo directory's role names are UI metadata from the existing policy; it intentionally does not query or list actual users on a public page.
