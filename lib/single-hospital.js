// Server-side installation boundary. No default to the first hospital in a multi-hospital database.
export function chooseHospital(rows, code='') {
 const selected=code.trim()?rows.filter(h=>h.code===code.trim()):rows;
 return selected.length===1&&selected[0].active?selected[0]:null;
}
export async function installationHospital(client,env=process.env){
 const code=(env.HOSPITAL_CODE||'').trim();
 const rows=await client.hospital.findMany({where:code?{code}:{},select:{id:true,code:true,name:true,active:true},take:2});
 const h=chooseHospital(rows,code);if(!h)throw new Error('Configure HOSPITAL_CODE for exactly one active hospital');return h;
}
export function belongsToHospital(account,hospital){return !!hospital?.active&&!!account&&account.hospitalId===hospital.id;}
export const disabledSaasActions=new Set(['plans','trial','checkout','razorpay-webhook']);
