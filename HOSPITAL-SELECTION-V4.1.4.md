# HMIS V4.1.4 — Hospital selection fix

For an existing database, an operator may select the hospital by primary key instead of by text code. HOSPITAL_ID takes precedence over HOSPITAL_CODE when nonempty. The selected record must exist, be active and match the authenticated account's hospital assignment. No access is granted to another hospital or to inactive accounts. With neither selector set, the previous fail-closed single-row behavior remains. Matching quotation marks around a configured value are stripped.

## Hostinger
1. Confirm the database in the application's DATABASE_URL matches phpMyAdmin. Run `SELECT DATABASE(); SELECT id, code, active FROM Hospital;` in that database.
2. For the previously supplied demo database only, the imported hospital has id 1, code DEMO and active 1. If the live database confirms this row, add HOSPITAL_ID with value 1 to the application environment. For other installations, enter the intended existing hospital's actual ID. Remove HOSPITAL_CODE or leave it as a legacy fallback (ignored when ID is set).
3. Redeploy V4.1.4 using `npm run build` and `npm run start`. Preserve DATABASE_URL, JWT_SECRET, APP_URL and the remaining configuration.
4. If login still fails, run `npm run db:check-login -- admin@hmis.com` in the same environment as the live app. It prints the database name, hospital selectors, selected hospital, account assignment and diagnostic result, not passwords. The shell and managed runtime can have different environments.

New errors: HOSPITAL_ID_INVALID, HOSPITAL_ID_NOT_FOUND, HOSPITAL_CODE_NOT_FOUND, HOSPITAL_CODE_MISMATCH, HOSPITAL_TABLE_EMPTY, HOSPITAL_SELECTION_AMBIGUOUS, HOSPITAL_SELECTED_INACTIVE. Existing HOSPITAL_MISMATCH continues to deny accounts assigned elsewhere.

No SQL changes, role changes, password reset, demo seeding or Prisma installation are required to apply this patch. Do not select an unintended hospital or reassign users just to bypass a rejection.

Verification: 98 offline tests passed, including four new tests using a simulated SQL executor. No real MySQL or Hostinger runtime was available for live verification. The precise live configuration mismatch remains unknown.
