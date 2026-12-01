// FAQ is optional public content, introduced in Phase 3. Never hide other database errors.
export async function optionalFaqs(client) {
  try {
    return await client.fAQ.findMany({where:{active:true},orderBy:{id:'asc'},take:50});
  } catch (error) {
    if (error?.code !== 'P2021') throw error;
    console.warn('[HMIS] Optional FAQ table is missing. Check pending Prisma migrations.');
    return [];
  }
}
