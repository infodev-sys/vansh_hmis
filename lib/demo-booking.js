export const demoStatuses=['NEW','CONTACTED','SCHEDULED','COMPLETED','CONVERTED','NOT_INTERESTED','CANCELLED'];
export const closedDemoStatuses=['CONVERTED','NOT_INTERESTED','CANCELLED'];
export const canManageDemoBookings=u=>Boolean(u?.hospitalId&&!u.super&&u.roles?.includes('HOSPITAL_ADMIN'));
const error=(status,message)=>Object.assign(new Error(message),{status});
export function parseDemoUpdate(input){
 if(!input||typeof input!=='object'||Array.isArray(input)||Object.keys(input).some(k=>!['status','adminNotes','scheduledAt','followUpAt'].includes(k)))throw error(400,'Invalid booking update');
 if(!demoStatuses.includes(input.status))throw error(400,'Invalid booking status');
 if(typeof input.adminNotes!=='string'||input.adminNotes.length>5000)throw error(400,'Notes must be at most 5000 characters');
 const date=(v)=>{if(v===null)return null;if(typeof v!=='string'||!/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}\.\d{3}Z$/.test(v))throw error(400,'Invalid date');const d=new Date(v);if(!Number.isFinite(+d)||d.toISOString()!==v)throw error(400,'Invalid date');return d;};
 const scheduledAt=date(input.scheduledAt),followUpAt=date(input.followUpAt);
 if(input.status==='SCHEDULED'&&!scheduledAt)throw error(400,'Choose a demo date and time');
 return {status:input.status,adminNotes:input.adminNotes.trim(),scheduledAt,followUpAt};
}
export async function listDemoBookings(client,params,now=new Date()){
 const q=(params.get('q')||'').trim().slice(0,150),status=params.get('status')||'ALL';
 if(!['ALL','FOLLOW_UP',...demoStatuses].includes(status))throw error(400,'Invalid filter');
 const page=Math.max(1,Math.min(100000,Math.floor(Number(params.get('page'))||1))),take=20;
 const due={followUpAt:{lte:now},status:{notIn:closedDemoStatuses}};
 const where={...(q?{OR:['name','hospital','email','phone','message'].map(field=>({[field]:{contains:q}}))}:{}),...(status==='FOLLOW_UP'?due:status==='ALL'?{}:{status})};
 const d=client.demoRequest;
 const [rows,total,all,newCount,scheduled,followUp,converted]=await Promise.all([
 d.findMany({where,orderBy:{id:'desc'},skip:(page-1)*take,take}),d.count({where}),d.count(),d.count({where:{status:'NEW'}}),d.count({where:{status:'SCHEDULED'}}),d.count({where:due}),d.count({where:{status:'CONVERTED'}})]);
 return {rows,total,page,take,counts:{all,new:newCount,scheduled,followUp,converted}};
}
export async function updateDemoBooking(client,u,id,input,audit){
 if(!Number.isSafeInteger(id)||id<=0)throw error(400,'Invalid booking ID');
 const data=parseDemoUpdate(input);
 return client.$transaction(async tx=>{
  if(!await tx.demoRequest.findUnique({where:{id},select:{id:true}}))throw error(404,'Booking not found');
  const row=await tx.demoRequest.update({where:{id},data});
  await audit(tx,u,'DemoRequest','UPDATE',id);return row;
 });
}
