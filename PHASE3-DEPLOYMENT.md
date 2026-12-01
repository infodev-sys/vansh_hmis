# Phase 3 staging / deployment guide (no Docker)

This guide prepares an acceptance-testing instance, not a commercial production launch. Use fictional records, payment test keys and isolated providers. Phase 1/2 limitations remain. No infrastructure has been provisioned. A VPS is preferred for Node.js, cron, persistent private storage and local MySQL backup tooling; confirm your managed hosting capabilities before using it.

## Local upgrade / Windows
1. Extract into a new directory. Copy prior .env locally, never into a public repository. Back up the old DB. Point DATABASE_URL to a separate staging copy. Use a supported Node.js 22 runtime and MySQL/InnoDB with utf8mb4. If original setup used `prisma db push`, reconcile baseline migration history with an experienced DBA first. Do not reset or force-push a database containing records.
2. Set JWT_SECRET, APP_URL, admin credentials. Generate `node -e "console.log(require('crypto').randomBytes(48).toString('hex'))"` and use result as JWT_SECRET. Use DEMO_SEED=true only on isolated development databases.
3. Run:
```
npm install
npx prisma validate
npm run db:generate
npx prisma migrate status
npm run db:migrate
npm run db:seed
npm test
npm run build
npm run dev
```
Stop if any step fails. `npm run db:migrate` is `prisma migrate deploy`; apply on staging first. Seed refuses demo in NODE_ENV=production. Do not rerun with live customer data. Seed creates admin using configured email/password and does not overwrite existing passwords.
4. Website: http://localhost:3000 ; staff login /login ; admin SaaS /dashboard/saas ; patient portal /patient-portal ; health /api/health. Existing staff demo emails use DEMO_PASSWORD. New demo portal email patient@demo.invalid, DEMO_PASSWORD; change password on first login.

## Razorpay sandbox
Configure test key ID, key secret and a separately generated webhook secret in .env. In Razorpay dashboard configure HTTPS webhook https://YOUR-STAGING-DOMAIN/api/saas/razorpay-webhook for payment.captured. Use a staging domain and test keys. The checkout only creates an order; a captured webhook verifies amount, currency, order, raw signature and event identity before granting a term. Client callbacks cannot grant access. Test duplicate/out-of-order events and manual reconciliation of REVIEW/CREATING. Never take real money in this baseline. No PayPal, mandates, refunds or tax invoice flow.

## Optional AI
Set AI_AGGREGATE_EXPORT_ENABLED=true only after approving aggregate export; set OPENAI_API_KEY and OPENAI_MODEL. Keep default false until validated. Aggregate counts only; administrative summaries are drafts and never clinical advice.

## SMTP worker
Set EMAIL_WORKER_ENABLED=true and SMTP_HOST, SMTP_PORT (465 implicit TLS or 587 STARTTLS), SMTP_USER, SMTP_PASSWORD, SMTP_FROM. Use a test recipient that has consented. Run `npm run worker:email` once; on VPS schedule once per minute with a supervised scheduler and prevent overlapping workers where possible. Rows are atomically claimed and consent rechecked. ACCEPTED means SMTP accepted, not confirmed delivered. Investigate REVIEW or stale PROCESSING before any resend. WhatsApp/SMS not implemented.

## VPS staging topology
- Dedicated unprivileged OS user, separate staging DB/user with restricted privileges, Node.js 22, MySQL and mysqldump installed locally; keep app files outside public document root. Install dependencies with npm install, generate Prisma, validate and migrate on staging; run build. Run `npm run start -- --hostname 127.0.0.1 --port 3000` supervised by systemd or equivalent, with NODE_ENV=production, DEMO_SEED=false, APP_URL=https://your-staging-domain. Do not enable production demo accounts. Use a protected .env (chmod 600). Existing demo data should never be migrated to production.
- HTTPS reverse proxy (Nginx or equivalent) with validated certificate, forward Host and X-Forwarded-Proto; restrict public access to staging by VPN/IP allowlist while permitting sandbox webhook endpoint. Configure request-size limits, security headers after testing checkout, TLS, no public caches, and firewall. Keep MySQL on private network. Verify same-origin and cookies behind proxy.
- Configure log collection with restricted permissions, no PHI in logs, alert on health endpoint failure, job and backup failures. Set up persistent private storage if implementing uploads later. Confirm managed hosting supports scheduled jobs, encryption, disk persistence and backup tools; otherwise VPS.
- Verify `GET /api/health` returns 200 only with DB connectivity; test all workflows and security acceptance before production. Do not deploy as a commercial clinical product yet.

## Backup / recovery
Set BACKUP_DIR to absolute private directory outside app/web root (chmod 700). Generate key with `node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"`, set BACKUP_KEY_HEX, store offline copy separately from backups. `npm run backup` runs local mysqldump and streams AES-256-GCM encrypted bytes to file; it checks authentication tag and logs ciphertext SHA-256. Use dedicated backup credentials with appropriate least privileges; script currently uses DATABASE_URL for dump and logs. Remote MySQL backup unsupported by this helper. Verify `node scripts/backup.js verify /private/path/hmis-....enc`. Authenticated ciphertext verification is NOT a database restore test. Encrypted format: ASCII `VHMIS3` plus NUL, 12-byte IV, ciphertext, 16-byte GCM tag. For restore, have a qualified administrator implement/test an authenticated decrypt-to-restricted-temp workflow and import into an isolated database; note dump includes CREATE DATABASE/USE from --databases, so never import into a server containing the production database. Test row counts and integrity, document recovery times, rotate/retain backups with an approved policy, and transfer encrypted copies offsite. Automated restore and retention are not implemented.

## Acceptance test checklist (not executed)
- Apply all migrations to clean MySQL, staging DB copy and check schema drift; validate non-destructive upgrade. Run production build and browser desktop/mobile checks.
- Two hospitals and branches: test cross-tenant request IDs, role permissions, session revocation, direct URLs, exports, clinical treatment access.
- Payment sandbox: order amount cannot be overridden, wrong HMAC rejected, mismatch rejected, authorized-only event ignored, repeated valid event grants one term, concurrent events, expiration, renewal, wrong provider payment, REVIEW flow.
- Portal: separate identities, temp password change, session expiry, inactive user, release/withdraw, cross-patient ID rejection, only approved records, audit logs, historical access after term expiration.
- Queue: no opt-in no send, revoked consent cancels, concurrent claims, SMTP unavailable REVIEW, verify worker disabled by default.
- AI: disabled by default, no free-form patient input, aggregate payload only, provider error, rate limit, output review.
- Restore verified backup on isolated server; independent privacy, security, clinical, financial, and operational sign-off.
