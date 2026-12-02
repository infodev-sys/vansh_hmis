import {isAllowedRequestOrigin} from '../../../../lib/request-origin.js';
import {session} from '../../../../lib/auth.js';
import {canOpenPatientReport,normalizeRegistration} from '../../../../lib/patient-report-rules.js';
import {lookupRegistration} from '../../../../lib/patient-report.js';
import {throttle} from '../../../../lib/phase3-service.js';
export const dynamic='force-dynamic';export const runtime='nodejs';
const json=(body,status=200)=>Response.json(body,{status,headers:{'Cache-Control':'private, no-store','Referrer-Policy':'no-referrer'}});
export async function POST(req){try{if(!isAllowedRequestOrigin(req))return json({error:'Invalid request origin'},403);const u=await session();if(!u)return json({error:'Please sign in'},401);if(!canOpenPatientReport(u))return json({error:'Permission denied'},403);const body=await req.json();const uhid=normalizeRegistration(body?.uhid);if(!uhid)return json({error:'Enter a valid patient registration ID (UHID).'},400);await throttle('patient-report-search:'+u.id);const matches=await lookupRegistration(u,uhid);return json({matches});}catch(e){return json({error:e.status===429?'Too many searches. Try again later.':'Unable to search patient records.'},e.status===429?429:500);}}
