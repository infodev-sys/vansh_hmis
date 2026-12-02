// Check the browser's Origin against the deployment's explicitly configured URL.
// Do not trust arbitrary X-Forwarded-Host/Proto headers behind a reverse proxy.
function parseHttpUrl(value) {
  try {
    const url = new URL(value);
    return ['http:', 'https:'].includes(url.protocol) && !url.username && !url.password ? url : null;
  } catch { return null; }
}
export function isAllowedRequestOrigin(req, env = process.env) {
  const origin = req.headers.get('origin');
  const fetchSite = req.headers.get('sec-fetch-site');
  // Preserve non-browser clients without an Origin, but reject browser
  // cross-origin writes that lack one. An opaque Origin ('null') is rejected below.
  if (origin === null) return !fetchSite || fetchSite === 'same-origin';
  const browser = parseHttpUrl(origin);
  if (!browser || browser.origin !== origin) return false;
  const configured = (env.APP_URL || '').trim();
  if (configured) {
    const base = parseHttpUrl(configured);
    if (!base || base.pathname !== '/' || base.search || base.hash) return false;
    // In production use the public URL, not the proxy's internal URL.
    if (browser.origin === base.origin) return true;
    if (env.NODE_ENV === 'production') return false;
  }
  // Local development or existing installations with no explicit APP_URL.
  const request = parseHttpUrl(req.url);
  return !!request && browser.origin === request.origin;
}
