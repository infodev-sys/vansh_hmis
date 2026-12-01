import {can} from './modules.js';
export const REPORT_LIMIT=1000;
export const isReportAdmin=u=>!!u&&u.roles.some(r=>['HOSPITAL_ADMIN','BRANCH_ADMIN'].includes(r));
export const canOpenPatientReport=u=>!!u&&can(u,'Patient')&&(isReportAdmin(u)||u.roles.includes('DOCTOR'))&&!!u.hospitalId&&!u.super;
// Explicit, patient-report-only extension of the doctor role. No general API rights are changed.
const doctorReportReads=new Set(['Invoice','InvoiceItem','Payment','Refund','PharmacySale','PharmacySaleItem','PharmacyReturn','MedicationAdministration','LaboratoryResult','EmergencyVisit']);
export const reportRead=(u,model)=>can(u,model)||(!isReportAdmin(u)&&u.roles.includes('DOCTOR')&&doctorReportReads.has(model));
export function normalizeRegistration(value){return typeof value==='string'&&value.trim().length>0&&value.trim().length<=150&&!/[\x00-\x1f\x7f]/.test(value)?value.trim():null;}
export function reportPatientScope(u){if(!u.hospitalId||u.super)throw Error('Hospital account required');return {hospitalId:u.hospitalId,...(u.branchId?{branchId:u.branchId}:{})};}
export function reportRecordScope(p){return {hospitalId:p.hospitalId,branchId:p.branchId};}
// Follow required parent relations to the patient, verifying the scope at each hop.
export function reportWhere(p,parents=[],extra={}){const scope=reportRecordScope(p);let inner={...scope,patientId:p.id};for(const relation of [...parents].reverse())inner={...scope,[relation]:{is:inner}};return {...inner,...extra};}
export function limitedRows(rows,limit=REPORT_LIMIT){return {rows:rows.slice(0,limit),truncated:rows.length>limit};}
export const financeSummary=(total,paid)=>({total:total.toFixed(2),paid:paid.toFixed(2),due:total.minus(paid).toFixed(2)});
