// These reads are optional presentation content, never clinical or financial data.
async function optionalRead(label, fallback, query) {
  try { return await query(); }
  catch (error) {
    if (error?.code !== 'P2021') throw error;
    console.warn(`[HMIS] Optional ${label} table missing. Run npm run db:check.`);
    return fallback;
  }
}
export function optionalWebsitePage(client, slug) {
  return optionalRead('WebsitePage', null, () => client.websitePage.findFirst({where:{slug,published:true}}));
}
export function optionalTestimonials(client) {
  return optionalRead('Testimonial', [], () => client.testimonial.findMany({where:{verified:true}}));
}
