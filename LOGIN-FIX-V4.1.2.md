# V4.1.2 — MySQL2 staff authorization query fix

V4.1.1 recursively loaded each role permission with a separate concurrent SQL query. The default pool has 5 connections and 50 queued requests; the seeded Hospital Admin policy has 164 permissions. A simulated pool with this capacity reproduced `Queue limit reached.` mapped to `AUTH_INTERNAL_ERROR`.

V4.1.2 reads staff, assigned hospital, optional branch, roles and grants using sequential queries with parameterized IN batches of at most 500 IDs. For the simulated administrator without a branch the access check uses seven queries, peak concurrency one, and retains all 164 permissions. Hospital, branch, active status, legacy role, missing reference, and session version checks remain enforced. Recognized pool failures receive safe specific diagnostic codes. No database changes or pool limit changes.

## Apply
Replace `lib/staff-access.js` from the patch (relative to project root). The patch also contains updated regression tests. Or deploy the complete V4.1.2 ZIP. Keep existing environment variables and database. Build with `npm run build`, deploy/restart using Hostinger's standard process. Do not reseed or reset. If SSH is available, run `npm run db:check-login -- admin@hmis.com` from the project directory with the production environment configured. Share the result code and `[hmis-auth]` log lines, without credentials, tokens or patient data, if login fails.

## Tests and limitations
86/86 offline tests passed, including a bounded-pool 164-permission regression and missing-reference checks. The reproduced queue overflow is a concrete source bug; the actual production error is not confirmed without live database/runtime logs. Live MySQL, Hostinger runtime and production build have not been tested. Other modules may still perform expensive relation hydration; this patch targets staff authorization only.
