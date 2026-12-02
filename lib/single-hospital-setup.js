import bcrypt from 'bcryptjs';
import {installationHospital} from './single-hospital.js';
// Explicit operator action, never invoked by HTTP. Never moves patients or deletes clinical data.
export async function configureHospital(client,env=process.env){
 const email=(env.HOSPITAL_ADMIN_EMAIL||env.SUPER_ADMIN_EMAIL||'').trim().toLowerCase();
 const password=env.HOSPITAL_ADMIN_PASSWORD||env.SUPER_ADMIN_PASSWORD||'';
 if(!email||!email.includes('@'))throw Error('Configure HOSPITAL_ADMIN_EMAIL (or existing SUPER_ADMIN_EMAIL)');
 return client.$transaction(async tx=>{
  const total=await tx.hospital.count();const code=(env.HOSPITAL_CODE||'').trim();
  if(!total){if((env.HOSPITAL_ID||'').trim())throw Error('HOSPITAL_ID requires an existing hospital; leave it unset for initial setup');if(!code||!env.HOSPITAL_NAME?.trim())throw Error('For a new installation configure HOSPITAL_CODE and HOSPITAL_NAME');await tx.hospital.create({data:{code,name:env.HOSPITAL_NAME.trim()}});}
  const h=await installationHospital(tx,env);
  const role=await tx.role.findUnique({where:{code:'HOSPITAL_ADMIN'}});if(!role)throw Error('Initialize role permissions with npm run db:seed first');
  let u=await tx.user.findUnique({where:{email},include:{back_UserRole_userId:{include:{rel_roleId:true}}}});
  if(u&&(u.hospitalId!==null&&u.hospitalId!==h.id||!u.active||!u.back_UserRole_userId.some(r=>r.rel_roleId.code===(u.hospitalId===null?'SUPER_ADMIN':'HOSPITAL_ADMIN'))))throw Error('Existing account is not an active administrator of the selected hospital');
  if(!u){if(password.length<12||Buffer.byteLength(password)>72)throw Error('Configure a strong administrator password (12–72 bytes)');u=await tx.user.create({data:{email,name:'Hospital Administrator',hospitalId:h.id,passwordHash:await bcrypt.hash(password,12)}});}
  if(u.hospitalId===null){await tx.user.update({where:{id:u.id},data:{hospitalId:h.id,branchId:null,...(u.name==='Platform Administrator'?{name:'Hospital Administrator'}:{}),sessionVersion:{increment:1}}});await tx.userRole.deleteMany({where:{userId:u.id,rel_roleId:{code:'SUPER_ADMIN'}}});}
  await tx.userRole.upsert({where:{userId_roleId:{userId:u.id,roleId:role.id}},create:{userId:u.id,roleId:role.id},update:{}});
  for(const code of ['Hospital:read','Hospital:write','Role:read']){const p=await tx.permission.upsert({where:{code},update:{},create:{code,name:code}});await tx.rolePermission.upsert({where:{roleId_permissionId:{roleId:role.id,permissionId:p.id}},update:{},create:{roleId:role.id,permissionId:p.id}});}
  if(!await tx.branch.count({where:{hospitalId:h.id}}))await tx.branch.create({data:{hospitalId:h.id,code:'MAIN',name:'Main Hospital'}});
  await tx.auditLog.create({data:{hospitalId:h.id,userId:u.id,action:'SINGLE_HOSPITAL_SETUP',entity:'Hospital',recordId:h.id}});
  return {hospital:h,adminEmail:email};
 },{isolationLevel:'Serializable',timeout:20000});
}
