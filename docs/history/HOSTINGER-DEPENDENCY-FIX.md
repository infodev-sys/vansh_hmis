# Hostinger dependency tracing fix (V4.0.3 source)

This patch only modifies next.config.mjs. It adds explicit output tracing for generator-function, async-function and async-generator-function, whose module-sync export can select require.mjs on recent Node.js versions. It preserves the previous external package settings and private report headers. This is a proposed fix for the reported runtime error, not a verified live deployment. Reference: https://github.com/vercel/next.js/issues/90567

1. Keep your database and production environment configuration unchanged. Back up the current source.
2. Replace next.config.mjs or upload the supplied full source ZIP. Do not upload node_modules, .next or a local .env. The original source did not contain a package-lock.json; generate and retain a lockfile after successful npm install for reproducibility.
3. Hostinger hPanel > website dashboard > Redeploy > Upload new files. Select the Next.js framework and npm, use a consistent Node.js version for build/runtime (22.x recommended if supported), and build command `npm run db:generate && npm run build`. Preserve environment variables. Start with the normal Next.js preset. Do not run database seed/reset commands.
4. Check runtime logs after deployment. If still failing, inspect the installed package using `npm ls generator-function async-function async-generator-function` and check `node -p "require.resolve('generator-function')"` in a fresh install. A package may be nested; use the full stack to identify the importer. The hosting packager may omit files independently of Next.js tracing; contact Hostinger with the log if needed.
5. For a local clean installation: delete only node_modules and .next, retain the lockfile if present, run `npm ci` if a valid lockfile exists or `npm install` if it doesn't, then `npm run db:generate` and `npm run build`. If needed, generate a new ZIP containing source and lockfile only.

No MySQL schema or database changes are included. The actual live build and installed dependency tree are not accessible in this environment.
