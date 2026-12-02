import 'dotenv/config';
import {db} from '../lib/db.js';
import {inspectStaffAccess,staffErrorCode} from '../lib/staff-access.js';
const email=(process.argv[2]||process.env.HOSPITAL_ADMIN_EMAIL||'').trim().toLowerCase();
try{
 if(!email||!email.includes('@'))throw new Error('Supply the administrator email');
 const [server]=await db.$queryRaw`SELECT DATABASE() AS databaseName`;
 console.log('Connected database:',server.databaseName);
 const row=await db.user.findUnique({where:{email},select:{id:true,active:true,hospitalId:true,branchId:true,sessionVersion:true}});
 if(!row){console.log('Result: USER_NOT_FOUND');process.exitCode=1;}
 else{
  console.log('Account:',{active:row.active,hospitalId:row.hospitalId,branchId:row.branchId,sessionVersion:row.sessionVersion});
  const hospitals=await db.hospital.findMany({select:{id:true,code:true,active:true},take:100});
  console.log('Hospital IDs/codes (first 100):',hospitals);
  console.log('Configured HOSPITAL_CODE:',process.env.HOSPITAL_CODE||'(unset)');
  const roles=await db.userRole.findMany({where:{userId:row.id},include:{rel_roleId:{select:{code:true}}}});
  console.log('Assigned roles:',roles.map(r=>r.rel_roleId?.code||'(missing role)'));
  const access=await inspectStaffAccess(db,row.id);
  console.log('Result:',access.code);
  if(access.user)console.log('Permission count:',access.user.permissions.length,'(password and browser cookie not checked)');
  else process.exitCode=1;
 }
}catch(e){console.error('Diagnostic failed:',staffErrorCode(e));process.exitCode=1;}
finally{try{await db.$disconnect();}catch{}}
