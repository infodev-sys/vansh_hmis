import {inspectStaffAccess,staffErrorCode} from './staff-access.js';
import { SignJWT,jwtVerify } from 'jose';
import { cookies } from 'next/headers';
import { db } from './db.js';
import { can,roles } from './modules.js';
export class HttpError extends Error{constructor(status,message){super(message);this.status=status;}}
export const fail=(status,message)=>{throw new HttpError(status,message)};
function secret(){const s=process.env.JWT_SECRET;if(!s||s.length<32||s.startsWith('replace-with'))fail(500,'Configure a strong JWT_SECRET');return new TextEncoder().encode(s)}
export async function issue(user){const token=await new SignJWT({sv:user.sessionVersion}).setProtectedHeader({alg:'HS256'}).setSubject(String(user.id)).setIssuedAt().setExpirationTime('8h').sign(secret());(await cookies()).set('hmis_session',token,{httpOnly:true,sameSite:'strict',secure:process.env.NODE_ENV==='production',path:'/',maxAge:28800});}
export async function session(){
 const token=(await cookies()).get('hmis_session')?.value;if(!token)return null;
 let payload;try{({payload}=await jwtVerify(token,secret(),{algorithms:['HS256']}));}catch{return null;}
 try{const access=await inspectStaffAccess(db,Number(payload.sub));if(!access.user||access.sessionVersion!==payload.sv)return null;return access.user;}
 catch(e){console.error('[hmis-auth] session lookup failed:',staffErrorCode(e));return null;}
}
export async function requireUser(){const u=await session();if(!u)fail(401,'Please sign in');return u}
export function scope(user,model,fields){if(!user.hospitalId||user.super)fail(403,'Hospital account required');if(model==='Role')return {code:{not:'SUPER_ADMIN'}};if(model==='Hospital')return {id:user.hospitalId};if(!fields.some(f=>f.name==='hospitalId'))fail(403,'Platform resource');const where={hospitalId:user.hospitalId};if(user.branchId&&fields.some(f=>f.name==='branchId'))where.branchId=user.branchId;if(model==='Branch'&&user.branchId)where.id=user.branchId; if(model==='Notification')where.userId=user.id;if(model==='RadiologyReport'&&uDoctor(user))where.approvedAt={not:null};return where;}
export function authorize(user,model,write=false){if(!can(user,model,write))fail(403,'Permission denied');}

function uDoctor(user){return user.roles.includes('DOCTOR')&&!user.roles.some(r=>['HOSPITAL_ADMIN','BRANCH_ADMIN','RADIOLOGIST','RADIOLOGY_TECHNICIAN'].includes(r));}
