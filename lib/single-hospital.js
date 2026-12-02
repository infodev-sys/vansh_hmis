// Server-side installation boundary. Never select a hospital from the login account.
const configValue=value=>{const s=String(value??'').trim();return /^(".*"|'.*')$/.test(s)?s.slice(1,-1).trim():s;};
function configurationError(code){const e=new Error('Configure HOSPITAL_CODE for exactly one active hospital');e.code=code;return e;}
export function chooseHospital(rows, code='') {
 const normalized=configValue(code);
 const selected=normalized?rows.filter(h=>h.code===normalized):rows;
 return selected.length===1&&selected[0].active?selected[0]:null;
}
export async function installationHospital(client,env=process.env){
 const rawId=configValue(env.HOSPITAL_ID);
 const code=configValue(env.HOSPITAL_CODE);
 const select={id:true,code:true,name:true,active:true};
 // Explicit operator-provided ID takes precedence over the legacy code setting.
 if(rawId){
  const id=Number(rawId);
  if(!/^[1-9]\d*$/.test(rawId)||!Number.isSafeInteger(id)||id>2147483647)throw configurationError('HOSPITAL_ID_INVALID');
  const h=await client.hospital.findUnique({where:{id},select});
  if(!h||h.id!==id)throw configurationError('HOSPITAL_ID_NOT_FOUND');
  if(!h.active)throw configurationError('HOSPITAL_SELECTED_INACTIVE');
  return h;
 }
 const rows=await client.hospital.findMany({where:code?{code}:{},select,take:2});
 const h=chooseHospital(rows,code);
 if(h)return h;
 if(!rows.length)throw configurationError(code?'HOSPITAL_CODE_NOT_FOUND':'HOSPITAL_TABLE_EMPTY');
 if(rows.length!==1)throw configurationError('HOSPITAL_SELECTION_AMBIGUOUS');
 if(code&&rows[0].code!==code)throw configurationError('HOSPITAL_CODE_MISMATCH');
 throw configurationError('HOSPITAL_SELECTED_INACTIVE');
}
export function belongsToHospital(account,hospital){return !!hospital?.active&&!!account&&account.hospitalId===hospital.id;}
export const disabledSaasActions=new Set(['plans','trial','checkout','razorpay-webhook']);
