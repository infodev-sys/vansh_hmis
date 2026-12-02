import {installationHospital,belongsToHospital} from './single-hospital.js';

// Fetch scalar records in bounded batches instead of recursively loading one
// permission per query. Keep all requests sequential within a staff lookup.
async function byIds(delegate,field,ids,select){
 const unique=[...new Set(ids)];const rows=[];
 for(let i=0;i<unique.length;i+=500){rows.push(...await delegate.findMany({where:{[field]:{in:unique.slice(i,i+500)}},select}));}
 return rows;
}
// Called after credential verification, on every signed session, and by the operator-only diagnostic.
export async function inspectStaffAccess(client,id,env=process.env){
 const deny=code=>({code,user:null});
 if(!Number.isSafeInteger(id)||id<=0)return deny('INVALID_USER_ID');
 const u=await client.user.findUnique({where:{id},select:{id:true,name:true,email:true,hospitalId:true,branchId:true,active:true,sessionVersion:true}});
 if(!u)return deny('USER_NOT_FOUND');
 if(!u.active)return deny('USER_INACTIVE');
 if(!Number.isSafeInteger(u.sessionVersion)||u.sessionVersion<0)return deny('SESSION_VERSION_INVALID');
 if(!u.hospitalId)return deny('HOSPITAL_NOT_ASSIGNED');
 const assigned=await client.hospital.findUnique({where:{id:u.hospitalId},select:{id:true,active:true}});
 if(!assigned?.active)return deny('HOSPITAL_INACTIVE_OR_MISSING');
 const branch=u.branchId?await client.branch.findUnique({where:{id:u.branchId},select:{id:true,active:true,hospitalId:true}}):null;
 if(u.branchId&&!branch?.active)return deny('BRANCH_INACTIVE_OR_MISSING');
 const links=await client.userRole.findMany({where:{userId:u.id},select:{roleId:true}});
 if(!links.length)return deny('ROLE_MISSING');
 const roleRows=await byIds(client.role,'id',links.map(r=>r.roleId),{id:true,code:true});
 const roleMap=new Map(roleRows.map(r=>[r.id,r.code]));
 if(links.some(r=>!roleMap.get(r.roleId)))return deny('ROLE_REFERENCE_INVALID');
 const codes=[...new Set(links.map(r=>roleMap.get(r.roleId)))];
 if(codes.includes('SUPER_ADMIN'))return deny('LEGACY_SUPER_ADMIN_ROLE');
 const hospital=await installationHospital(client,env);
 if(!belongsToHospital(u,hospital))return deny('HOSPITAL_MISMATCH');
 if(u.branchId&&branch.hospitalId!==hospital.id)return deny('BRANCH_HOSPITAL_MISMATCH');
 const grants=await byIds(client.rolePermission,'roleId',links.map(r=>r.roleId),{roleId:true,permissionId:true});
 const permissionRows=await byIds(client.permission,'id',grants.map(p=>p.permissionId),{id:true,code:true});
 const permissionMap=new Map(permissionRows.map(p=>[p.id,p.code]));
 if(grants.some(p=>!permissionMap.get(p.permissionId)))return deny('PERMISSION_REFERENCE_INVALID');
 const permissions=[...new Set(grants.map(p=>permissionMap.get(p.permissionId)))];
 return {code:'OK',sessionVersion:u.sessionVersion,user:{id:u.id,name:u.name,email:u.email,hospitalId:u.hospitalId,branchId:u.branchId,roles:codes,super:false,hospitalName:hospital.name,permissions}};
}
// Keep error detail out of public responses and logs; only log allowlisted diagnostic identifiers.
export function staffErrorCode(error){
 if(['HOSPITAL_ID_INVALID','HOSPITAL_ID_NOT_FOUND','HOSPITAL_CODE_NOT_FOUND','HOSPITAL_TABLE_EMPTY','HOSPITAL_SELECTION_AMBIGUOUS','HOSPITAL_CODE_MISMATCH','HOSPITAL_SELECTED_INACTIVE'].includes(error?.code))return error.code;
 if(error?.message==='Configure HOSPITAL_CODE for exactly one active hospital')return 'HOSPITAL_CONFIGURATION_INVALID';
 if(error?.message==='Queue limit reached.')return 'DB_QUEUE_LIMIT';
 if(error?.message==='No connections available.')return 'DB_CONNECTIONS_BUSY';
 if(error?.message==='Pool is closed.')return 'DB_POOL_CLOSED';
 const code=error?.code;
 return typeof code==='string'&&/^(P\d{4}|ER_[A-Z0-9_]+|ECONNREFUSED|ETIMEDOUT|ENOTFOUND|EHOSTUNREACH)$/.test(code)?code:'AUTH_INTERNAL_ERROR';
}
