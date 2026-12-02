/** @type {import('next').NextConfig} */
const config = {
  serverExternalPackages: ['pdfkit', 'exceljs'],
  poweredByHeader: false,
  // Node 22+ can resolve the module-sync export to require.mjs.
  // Retain these files when a deployment packages traced server files.
  outputFileTracingIncludes: {
    '/**': [
      './node_modules/generator-function/**/*',
      './node_modules/async-function/**/*',
      './node_modules/async-generator-function/**/*',
      './node_modules/**/generator-function/require.mjs',
      './node_modules/**/async-function/require.mjs',
      './node_modules/**/async-generator-function/require.mjs',
    ],
  },
  async headers() {
    return [{
      source: '/dashboard/patient-reports/:path*',
      headers: [
        { key: 'Cache-Control', value: 'private, no-store, max-age=0' },
        { key: 'Referrer-Policy', value: 'no-referrer' },
        { key: 'X-Robots-Tag', value: 'noindex, nofollow' },
      ],
    }];
  },
};
export default config;
