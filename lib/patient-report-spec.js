// Explicit display fields; credentials, internal storage paths and unrelated records never enter exports.
const f=(name,label,kind='text')=>({name,label,kind});
const date=(name,label='Date')=>f(name,label,'date');const money=(name,label)=>f(name,label,'money');const doctor=(name='doctorId')=>f(name,'Doctor','doctor');
const direct=(model,title,fields,extra={})=>({model,title,fields,...extra});
const child=(model,title,parents,fields,extra={})=>direct(model,title,fields,{parents,...extra});
export const reportSections=[
 direct('Appointment','Appointments',[date('startAt','Appointment time'),doctor(),f('token','Token'),f('status','Status'),f('reason','Reason')]),
 direct('OPDVisit','OPD consultations',[f('visitNo','Visit number'),date('createdAt'),doctor(),f('complaint','Complaint'),f('status','Status'),date('followUp','Follow-up'),f('referral','Referral')]),
 direct('IPDAdmission','IPD admissions',[f('admissionNo','Admission number'),date('admittedAt','Admitted'),date('dischargedAt','Discharged'),doctor(),f('reason','Reason'),f('status','Status')]),
 direct('ClinicalNote','Clinical notes',[date('createdAt'),f('opdVisitId','OPD record'),f('admissionId','Admission record'),f('noteType','Note type'),f('notes','Notes')]),
 direct('VitalSign','Vital signs',[date('createdAt'),f('opdVisitId','OPD record'),f('admissionId','Admission record'),f('bloodPressure','Blood pressure'),f('pulse','Pulse'),f('temperature','Temperature'),f('oxygen','Oxygen saturation'),f('weight','Weight')]),
 direct('Diagnosis','Recorded diagnoses',[date('createdAt'),f('opdVisitId','OPD record'),f('admissionId','Admission record'),f('code','Code'),f('description','Diagnosis')]),
 direct('Prescription','Prescriptions',[date('createdAt'),doctor(),f('opdVisitId','OPD record'),f('admissionId','Admission record'),f('notes','Notes')]),
 child('PrescriptionItem','Prescribed medicines',['rel_prescriptionId'],[f('prescriptionId','Prescription record'),f('medicine','Medicine'),f('dosage','Dosage'),f('frequency','Frequency'),f('duration','Duration'),f('instructions','Instructions')],{requires:['Prescription']}),
 child('MedicationAdministration','Administered medicines',['rel_admissionId'],[date('administeredAt','Administered'),f('admissionId','Admission record'),f('medicine','Medicine'),f('dosage','Dosage'),f('notes','Notes')],{requires:['IPDAdmission']}),
 direct('PharmacySale','Pharmacy dispensing / sales',[date('createdAt'),f('prescriptionId','Prescription record'),f('invoiceId','Invoice record'),money('total','Total')]),
 child('PharmacySaleItem','Dispensed medicine items',['rel_saleId'],[f('saleId','Sale record'),f('batchId','Medicine / batch','batch'),f('quantity','Quantity'),money('unitPrice','Unit price')],{requires:['PharmacySale']}),
 child('PharmacyReturn','Medicine returns',['rel_saleItemId','rel_saleId'],[date('createdAt'),f('saleItemId','Sale item record'),f('quantity','Quantity'),f('reason','Reason')],{requires:['PharmacySale','PharmacySaleItem']}),
 direct('Invoice','Patient invoices',[f('invoiceNo','Invoice number'),date('createdAt'),money('total','Total'),money('paid','Net paid'),f('status','Status')]),
 child('InvoiceItem','Bill line items',['rel_invoiceId'],[f('invoiceId','Invoice record'),f('description','Service / item'),f('quantity','Quantity'),money('unitPrice','Unit price')],{requires:['Invoice']}),
 child('Payment','Payments',['rel_invoiceId'],[date('createdAt'),f('invoiceId','Invoice record'),money('amount','Amount'),f('method','Method')],{requires:['Invoice']}),
 child('Refund','Refunds',['rel_invoiceId'],[date('createdAt'),f('invoiceId','Invoice record'),money('amount','Amount'),f('reason','Reason')],{requires:['Invoice']}),
 direct('OrderRequest','Clinical test / procedure requests',[date('createdAt'),f('type','Type'),f('description','Request'),f('status','Status')]),
 direct('LaboratoryOrder','Laboratory orders',[date('createdAt'),doctor(),f('testId','Test','labTest'),f('status','Status')]),
 child('LaboratorySample','Laboratory samples',['rel_orderId'],[f('orderId','Order record'),date('collectedAt','Collected'),f('status','Status'),f('rejectionReason','Rejection reason')],{requires:['LaboratoryOrder']}),
 child('LaboratoryReport','Approved laboratory reports',['rel_orderId'],[f('orderId','Order record'),date('approvedAt','Approved'),f('reportText','Report')],{requires:['LaboratoryOrder']}),
 child('LaboratoryResult','Approved laboratory results',['rel_orderId'],[f('orderId','Order record'),f('value','Result'),f('unit','Unit'),f('referenceRange','Reference range'),f('abnormal','Abnormal','boolean')],{requires:['LaboratoryOrder','LaboratoryReport'],approvedResult:true}),
 direct('RadiologyOrder','Radiology orders',[date('createdAt'),date('scheduledAt','Scheduled'),doctor(),f('testId','Test','radTest'),f('status','Status')]),
 child('RadiologyReport','Approved radiology reports',['rel_orderId'],[f('orderId','Order record'),date('approvedAt','Approved'),f('findings','Findings'),f('impression','Impression')],{requires:['RadiologyOrder'],extra:{approvedAt:{not:null}}}),
 direct('MedicalRecord','EMR / EHR records',[date('createdAt'),doctor(),f('title','Title'),f('icd10','ICD-10'),f('content','Record'),f('version','Version')]),
 child('MedicalRecordVersion','Medical record version history',['rel_recordId'],[date('createdAt'),f('recordId','Medical record'),f('version','Version'),f('content','Record')],{requires:['MedicalRecord']}),
 direct('Allergy','Allergies',[date('createdAt'),f('substance','Substance'),f('reaction','Reaction'),f('severity','Severity')]),
 direct('Immunization','Immunizations',[date('administeredAt','Administered'),f('vaccine','Vaccine'),f('notes','Notes')]),
 child('DischargeSummary','Discharge summaries',['rel_admissionId'],[date('createdAt'),f('admissionId','Admission record'),f('summary','Summary'),f('instructions','Instructions')],{requires:['IPDAdmission']}),
 child('BedAllocation','Bed allocation history',['rel_admissionId'],[f('admissionId','Admission record'),f('bedId','Bed record'),date('startAt','From'),date('endAt','Until')],{requires:['IPDAdmission']}),
 direct('EmergencyVisit','Emergency visits',[date('createdAt'),doctor(),f('triage','Triage'),f('complaint','Complaint'),f('status','Status')]),
 direct('Surgery','Surgery records',[date('startAt','Scheduled'),doctor('surgeonId'),f('procedure','Procedure'),f('status','Status')]),
 child('SurgicalConsent','Surgical consent references',['rel_surgeryId'],[date('createdAt'),f('surgeryId','Surgery record'),f('patientConsentId','Consent record')],{requires:['Surgery','PatientConsent']}),
 direct('InsuranceClaim','Insurance claims',[f('claimNo','Claim number'),date('createdAt'),f('invoiceId','Invoice record'),money('amount','Claim amount'),f('status','Status')]),
 direct('PatientConsent','Patient consent records',[date('createdAt'),f('consentType','Consent type'),f('granted','Granted','boolean'),f('notes','Notes')]),
 direct('PatientDocument','Patient document index',[date('createdAt'),f('title','Document title')]),
 direct('PatientFeedback','Patient feedback',[date('createdAt'),f('rating','Rating'),f('comment','Comment')])
];
