# Hostinger runtime compatibility workaround V4.0.5

The earlier tracing patch and runtime flag were reported unsuccessful. This build-time workaround removes the `module-sync` preference from the three known affected dependency manifests only when the export points to `./require.mjs` and has a valid existing CommonJS `./index.js` fallback. It preserves ESM imports, package versions, implementation files and other exports. It traverses npm-installed nested dependencies and also normalizes Next.js standalone output when present. Unexpected export layouts are rejected rather than silently changed. This is a temporary compatibility workaround, not an upstream fix.

## Deploy

- Back up the current deployment. Retain the existing Hostinger environment variables and database. Remove only the previously added `--no-experimental-require-module` flag from NODE_OPTIONS (if present).
- Upload this source ZIP using a fresh deployment; choose npm, Next.js and Node.js 22.x. Do not upload node_modules, .next, .env or a database dump.
- Build command: `npm run db:generate && npm run build`. If the host accepts only the normal build command, use `npm run build` and ensure Prisma client generation runs as part of installation/setup.
- Use the default Next.js runtime or `npm run start` if requested. Check build logs for `[hmis-compat]` and package names. If the build logs lack the marker, the build script may not have run. If zero matching packages are updated and the same runtime error persists, ask Hostinger to inspect the final packaged runtime, including whether it reinstalls dependencies after building.
- Test homepage, login, authenticated workflows and PDF/Excel exports on a staging deployment with fictional data. Do not reset or seed the live database.

## Tests and limitations

68 offline tests passed under Node v22.16.0. The three new tests use synthetic dependency fixtures reproducing the module-sync error, verify CommonJS and ESM loading after the change, nested dependencies, idempotence and rejection of unsupported layouts. npm registry DNS is unavailable here, so a real dependency install, Next.js build and Hostinger deployment could not be tested. No lockfile was available in the previous source; generate and retain one after a successful clean installation. This update leaves application and Prisma files unchanged. Existing database and clinical acceptance limitations remain.

Reference: https://github.com/vercel/next.js/issues/90567
