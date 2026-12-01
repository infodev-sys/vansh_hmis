import {advancedGroups,advancedRoles,advancedReadonly,advancedModels} from './phase2-policy.js';
// Model metadata and authorization policy; business records always come from MySQL.
export const groups={
 'Hospital operations':['Patient','Doctor','DoctorSchedule','Appointment','OPDVisit','IPDAdmission','Ward','Room','Bed','BedAllocation','Department'],
 'Clinical records':['PatientConsent','PatientDocument','ClinicalNote','VitalSign','Diagnosis','Prescription','PrescriptionItem','OrderRequest','MedicationAdministration','DischargeSummary'],
 'Finance':['Invoice','InvoiceItem','Payment','Refund','Expense','LedgerEntry'],
 'Administration':['Hospital','Branch','User','Role','Permission','RolePermission','UserRole','ModuleActivation','SystemSetting','AuditLog','Notification'],
 'Website management':['WebsitePage','PricingPlan','Testimonial','DemoRequest'],...advancedGroups};
export const modules=Object.values(groups).flat();
export const title=s=>s.replace(/([a-z])([A-Z])/g,'$1 $2').replace(/([A-Z]+)([A-Z][a-z])/g,'$1 $2');
export const slug=s=>s.replace(/([a-z])([A-Z])/g,'$1-$2').toLowerCase();
export const aliases={patients:'Patient',doctors:'Doctor',appointments:'Appointment',opd:'OPDVisit',ipd:'IPDAdmission',wards:'Ward',rooms:'Room',beds:'Bed',billing:'Invoice',payments:'Payment',users:'User',roles:'Role',permissions:'Permission',hospitals:'Hospital',branches:'Branch',departments:'Department',settings:'SystemSetting'};
export const modelFor=s=>aliases[s]??modules.find(m=>slug(m)===s);
const ops=groups['Hospital operations'], clinical=groups['Clinical records'],finance=groups.Finance;
export const roles={SUPER_ADMIN:modules,HOSPITAL_ADMIN:[...ops,...clinical,...finance,'Hospital','Branch','User','Role','SystemSetting','AuditLog','Notification'],BRANCH_ADMIN:[...ops,...clinical,...finance,'Notification'],DOCTOR:['Patient','Doctor','DoctorSchedule','Appointment','OPDVisit','IPDAdmission','ClinicalNote','VitalSign','Diagnosis','Prescription','PrescriptionItem','OrderRequest','DischargeSummary','Notification'],RECEPTIONIST:['Patient','PatientConsent','Doctor','DoctorSchedule','Appointment','OPDVisit','IPDAdmission','Ward','Room','Bed','BedAllocation','Invoice','Payment','Notification'],NURSE:['Patient','Doctor','IPDAdmission','Ward','Room','Bed','BedAllocation','ClinicalNote','VitalSign','MedicationAdministration','Notification'],ACCOUNTANT:['Patient','Invoice','InvoiceItem','Payment','Refund','Expense','LedgerEntry','Notification']};
Object.assign(roles,advancedRoles);
for(const role of ['HOSPITAL_ADMIN','BRANCH_ADMIN'])roles[role].push(...advancedModels);
roles.DOCTOR.push('LaboratoryTest','LaboratoryOrder','LaboratoryReport','RadiologyTest','RadiologyOrder','RadiologyReport','MedicalRecord','MedicalRecordVersion','Allergy','Immunization');
roles.ACCOUNTANT.push('TPA','InsuranceClaim','JournalEntry');
Object.assign(aliases,{medicines:'Medicine',employees:'Employee',suppliers:'Supplier',purchases:'PurchaseOrder',warehouses:'Warehouse',insurance:'InsuranceClaim',ot:'OperationTheatre',assets:'Asset','blood-bank':'BloodBank',ehr:'MedicalRecord'});
export const readonly={HOSPITAL_ADMIN:['Role'],DOCTOR:['Patient','Doctor','IPDAdmission'],NURSE:['Patient','Doctor','IPDAdmission','Ward','Room','Bed','BedAllocation'],RECEPTIONIST:['Doctor','DoctorSchedule','Ward','Room','Bed','Invoice','Payment'],ACCOUNTANT:['Patient']};
Object.assign(readonly,advancedReadonly);readonly.DOCTOR.push('LaboratoryTest','LaboratoryReport','RadiologyTest','RadiologyReport','MedicalRecordVersion');
export const immutable=['AuditLog','LedgerEntry','Payment','Refund','BedAllocation','DischargeSummary','Prescription','PrescriptionItem','ClinicalNote','Diagnosis','VitalSign','MedicationAdministration','Expense'];
export const special=['BedAllocation','LedgerEntry','AuditLog','DischargeSummary','Notification'];
export function can(user,model,write=false){return !['Permission','RolePermission','UserRole','ModuleActivation','WebsitePage','PricingPlan','Testimonial','DemoRequest'].includes(model)&&!(model==='Role'&&write)&&user.permissions.includes(`${model}:${write?'write':'read'}`);}
