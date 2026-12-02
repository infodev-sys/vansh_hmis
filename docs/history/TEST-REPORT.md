# Phase 1 verification report

## Executed checks

- `node --test tests/*.test.js`: **6 passed, 0 failed**. Schema/migration table alignment (43 models), foreign key references, identifier lengths, role/module resolution, append-only policy, tenant ownership fields.
- JavaScript/JSX parser: **23 source files parsed, 0 syntax errors**. Parser used only for offline verification; no TypeScript source is used in the application.
- `node --check` on non-JSX JavaScript: passed at initial check.
- npm registry connectivity: failed with `EAI_AGAIN` (DNS unavailable). MySQL service/client not available for execution. No end-to-end tests were executed.

## Acceptance checklist — not yet executed

1. `npm install`, `npx prisma validate`, `npm run db:generate`, `npm run db:migrate` on a disposable MySQL database; inspect foreign keys and indexes.
2. Run the demo seed; verify expected counts and sign in with every role. Confirm inactive accounts and wrong passwords are rejected. Check password change and single-use reset token.
3. Create a second test hospital and branch. Try to access each resource, report and foreign-key ID across tenants and branches. Verify role restrictions and doctor-to-patient access after completing the outstanding authorization work.
4. Register a patient and verify UHID, edit/search and consent; verify duplicate handling after implementation.
5. Create doctor availability, book an appointment within it, reject an overlapping appointment and a leave-period booking, then reschedule/cancel. Repeat concurrently using two sessions.
6. Open an OPD visit, enter vitals, diagnosis, prescription and requested orders; verify all relationships belong to the same patient and encounter.
7. Admit patient; allocate a bed, attempt competing allocations in two sessions, transfer bed, discharge and check occupancy.
8. Create invoice and items, record partial/full payment, reject overpayment, record a valid refund and reject an excessive refund, verify Decimal totals and ledger. Verify IPD billing workflow once completed.
9. Generate module PDF/Excel exports, open them and verify scoped contents. Check dashboard against direct SQL counts and payments.
10. Exercise account, theme, navigation, mobile layout, forms, pagination, loading and error states; verify accessibility.
11. Run `npm run build` and `npm start` in a TLS-enabled staging environment; complete privacy/security and clinical safety review before launch.

This is a static verification report, not an end-to-end certification.
