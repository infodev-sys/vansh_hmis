# Staff login diagnostic and flow fix — 4.1.1

Based on the supplied MySQL2 V4.1.0 source. No database schema changes, no Prisma, and no changes to roles or user records during installation. The previous login attempted to read a newly set cookie in the same request; failures in session loading were all treated as a disabled account. This update verifies the password, reloads the user and checks hospital, branch, roles and permissions before issuing the cookie. Subsequent requests still verify the signed JWT, session version and account access. It does not bypass single-hospital restrictions.

Deploy the full ZIP (or replace patch files at their existing paths) with the existing Hostinger environment variables. Use `npm run build`, then restart/redeploy. No seeding or reset is needed. Clear the old website cookies if necessary and sign in.

From the deployment's project root, with its actual environment variables loaded, run:

```
npm run db:check-login -- admin@hmis.com
```

This is read-only and prints the connected database name, configured hospital code, account status and role assignments. It does not print passwords, hashes, JWT secrets or the connection URL. It does not test the password or actual browser cookie. A CLI run outside the application's environment might connect to a different database.

| Result | Meaning |
| --- | --- |
| OK | Account scope and role checks pass; inspect browser cookies and runtime logs if login still fails. |
| HOSPITAL_NOT_ASSIGNED | Account has no hospital assignment. |
| LEGACY_SUPER_ADMIN_ROLE | Old global role still assigned; approved conversion is required. |
| HOSPITAL_MISMATCH | Account assigned to a different hospital than the configured one. |
| HOSPITAL_CONFIGURATION_INVALID | No unique active hospital matches the configured code. |
| ROLE_MISSING / ROLE_REFERENCE_INVALID | Missing or invalid role assignment. |
| BRANCH_INACTIVE_OR_MISSING / BRANCH_HOSPITAL_MISMATCH | Invalid branch assignment. |
| SESSION_VERSION_INVALID | Session version is not a valid integer. |
| PERMISSION_REFERENCE_INVALID | Broken role permission reference. |
| P2021 / P2022 | Missing table / column; use npm run db:check. |
| AUTH_INTERNAL_ERROR | Inspect server logs with operator; no exception details are exposed to browser. |

The existing setup tool may convert an eligible active unassigned legacy administrator into Hospital Admin. It is not a general account elevation tool. Review actual records before making authorization changes. Do not reset or reseed a live database.

Verification: 83 offline tests passed (78 prior plus 5 new). MySQL adapter hydration was tested using simulated SQL results; no live DB or Hostinger browser login or full production build was tested. The actual cause of this installation's failure remains unconfirmed. A fresh login after deployment or the diagnostic output will distinguish configuration and data-access errors.
