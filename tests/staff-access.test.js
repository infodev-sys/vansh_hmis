import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {inspectStaffAccess,staffErrorCode} from '../lib/staff-access.js';
import {makeClient} from '../lib/mysql-adapter.js';
const hospital={id:4,code:'MAIN',name:'Test Hospital',active:true};
const role={code:'HOSPITAL_ADMIN',back_RolePermission_roleId:[{rel_permissionId:{code:'Patient:read'}}]};
const row={id:9,name:'Test admin',email:'test@example.invalid',active:true,hospitalId:4,branchId:null,sessionVersion:1,rel_hospitalId:hospital,rel_branchId:null,back_UserRole_userId:[{rel_roleId:role}]};
const client=(user=row,hospitals=[hospital])=>({
 user:{findUnique:async()=>user},hospital:{findUnique:async()=>user.rel_hospitalId,findMany:async()=>hospitals},branch:{findUnique:async()=>user.rel_branchId},
 userRole:{findMany:async()=>user.back_UserRole_userId.map((r,i)=>({roleId:i+1}))},
 role:{findMany:async()=>user.back_UserRole_userId.map((r,i)=>({id:i+1,code:r.rel_roleId?.code}))},
 rolePermission:{findMany:async()=>user.back_UserRole_userId.flatMap((r,i)=>r.rel_roleId.back_RolePermission_roleId.map((p,j)=>({roleId:i+1,permissionId:1000*i+j+1})))},
 permission:{findMany:async()=>user.back_UserRole_userId.flatMap((r,i)=>r.rel_roleId.back_RolePermission_roleId.map((p,j)=>({id:1000*i+j+1,code:p.rel_permissionId?.code})))}
});
test('authorized staff load without cookies and without returning secrets',async()=>{const result=await inspectStaffAccess(client({...row,passwordHash:'secret'}),9,{HOSPITAL_CODE:'MAIN'});assert.equal(result.code,'OK');assert.deepEqual(result.user.roles,['HOSPITAL_ADMIN']);assert.deepEqual(result.user.permissions,['Patient:read']);assert.equal(result.sessionVersion,1);assert.equal(result.user.super,false);assert.ok(!('passwordHash' in result.user));});
test('account policy still rejects inactive, unassigned, legacy and wrong-branch accounts',async()=>{for(const [patch,code] of [[{active:false},'USER_INACTIVE'],[{hospitalId:null},'HOSPITAL_NOT_ASSIGNED'],[{rel_hospitalId:{active:false}},'HOSPITAL_INACTIVE_OR_MISSING'],[{sessionVersion:null},'SESSION_VERSION_INVALID'],[{back_UserRole_userId:[]},'ROLE_MISSING'],[{back_UserRole_userId:[{rel_roleId:{...role,code:'SUPER_ADMIN'}}]},'LEGACY_SUPER_ADMIN_ROLE'],[{hospitalId:5},'HOSPITAL_MISMATCH'],[{branchId:1,rel_branchId:{active:true,hospitalId:5}},'BRANCH_HOSPITAL_MISMATCH'],[{branchId:1,rel_branchId:null},'BRANCH_INACTIVE_OR_MISSING']]){const result=await inspectStaffAccess(client({...row,...patch}),9,{});assert.equal(result.code,code);assert.equal(result.user,null);}});
test('invalid hospital configuration and database errors never authorize',async()=>{await assert.rejects(inspectStaffAccess(client(row,[]),9,{}),/Configure HOSPITAL_CODE/);assert.equal(staffErrorCode(new Error('Configure HOSPITAL_CODE for exactly one active hospital')),'HOSPITAL_CONFIGURATION_INVALID');assert.equal(staffErrorCode({code:'P2021'}),'P2021');assert.equal(staffErrorCode(new Error('secret connection details')),'AUTH_INTERNAL_ERROR');});
test('actual MySQL adapter hydrates staff role, permissions and hospital on a simulated SQL executor',async()=>{const data={User:[{id:9,name:row.name,email:row.email,active:1,hospitalId:4,branchId:null,sessionVersion:1}],Hospital:[{...hospital,active:1}],UserRole:[{id:1,userId:9,roleId:2}],Role:[{id:2,code:role.code}],RolePermission:[{id:3,roleId:2,permissionId:4}],Permission:[{id:4,code:'Patient:read'}]};const calls=[];const db=makeClient({execute:async(sql,params)=>{const table=sql.match(/ FROM `([^`]+)`/)[1];calls.push([table,params]);assert.ok(data[table],table);return [data[table]];}});const result=await inspectStaffAccess(db,9,{HOSPITAL_CODE:'MAIN'});assert.equal(result.code,'OK');assert.deepEqual(result.user.permissions,['Patient:read']);assert.ok(calls.some(([t,p])=>t==='UserRole'&&p[0]===9));});
test('login validates credentials and authorization before issuing session; subsequent session rechecks version',()=>{const route=readFileSync('app/api/[...path]/route.js','utf8');const login=route.split("if(action==='login'")[1].split("if(action==='logout'")[0];assert.ok(login.indexOf('bcrypt.compare')<login.indexOf('inspectStaffAccess'));assert.ok(login.indexOf('inspectStaffAccess')<login.indexOf('await issue'));assert.doesNotMatch(login,/await session\(/);assert.match(readFileSync('lib/auth.js','utf8'),/access.sessionVersion!==payload.sv/);});

test('164 administrator permissions load sequentially without overflowing a bounded pool',async()=>{
 const data={User:[{id:9,name:row.name,email:row.email,active:1,hospitalId:4,branchId:null,sessionVersion:1}],Hospital:[{...hospital,active:1}],UserRole:[{id:1,userId:9,roleId:2}],Role:[{id:2,code:'HOSPITAL_ADMIN'}],RolePermission:Array.from({length:164},(_,i)=>({id:i+1,roleId:2,permissionId:i+1})),Permission:Array.from({length:164},(_,i)=>({id:i+1,code:'test:'+i}))};
 let active=0,peak=0,count=0;
 const db=makeClient({execute:async(sql,params)=>{if(active>=55)throw Error('Queue limit reached.');active++;count++;peak=Math.max(peak,active);try{await new Promise(r=>setTimeout(r,1));const table=sql.match(/ FROM `([^`]+)`/)[1];return [table==='Permission'?data[table].filter(r=>params.includes(r.id)):data[table]];}finally{active--;}}});
 const result=await inspectStaffAccess(db,9,{HOSPITAL_CODE:'MAIN'});assert.equal(result.code,'OK');assert.equal(result.user.permissions.length,164);assert.equal(peak,1);assert.equal(count,7);
});
test('missing role or permission references fail closed',async()=>{
 const missingRole={...row,back_UserRole_userId:[{rel_roleId:{...role,code:null}}]};assert.equal((await inspectStaffAccess(client(missingRole),9)).code,'ROLE_REFERENCE_INVALID');
 const missingPermission={...row,back_UserRole_userId:[{rel_roleId:{...role,back_RolePermission_roleId:[{rel_permissionId:null}]}}]};assert.equal((await inspectStaffAccess(client(missingPermission),9)).code,'PERMISSION_REFERENCE_INVALID');
});
test('pool errors get safe specific diagnostic identifiers',()=>{assert.equal(staffErrorCode(Error('Queue limit reached.')),'DB_QUEUE_LIMIT');assert.equal(staffErrorCode(Error('No connections available.')),'DB_CONNECTIONS_BUSY');assert.equal(staffErrorCode(Error('Pool is closed.')),'DB_POOL_CLOSED');});
