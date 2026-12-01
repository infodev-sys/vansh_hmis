import {session} from '../../../../../lib/auth.js';
import {reportPatient,buildPatientReport,auditPatient} from '../../../../../lib/patient-report.js';
import {renderPatientReportPDF} from '../../../../../lib/patient-report-pdf.js';
export const dynamic='force-dynamic';export const runtime='nodejs';
const headers={'Cache-Control':'private, no-store, max-age=0','Referrer-Policy':'no-referrer','X-Content-Type-Options':'nosniff'};
const error=(message,status)=>new Response(message,{status,headers:{...headers,'Content-Type':'text/plain; charset=utf-8'}});
export async function GET(req,{params}){try{const u=await session();if(!u)return error('Please sign in',401);const {id}=await params;const p=await reportPatient(u,id);if(!p)return error('Patient report unavailable',404);const report=await buildPatientReport(u,p);const output=await renderPatientReportPDF(report);await auditPatient(u,p,'PATIENT_COMPLETE_REPORT_DOWNLOAD');return new Response(new Uint8Array(output),{headers:{...headers,'Content-Type':'application/pdf','Content-Disposition':`attachment; filename="patient-report-${p.id}${report.truncated?'-partial':''}.pdf"`}});}catch(e){if(e.status===422)return error(e.message,422);return error('Unable to create patient report. Please retry or use Print / Save PDF.',500);}}
