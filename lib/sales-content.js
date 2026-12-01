// Editorial landing-page copy only. Pricing and lead records are fetched/stored in MySQL.
export const salesSegments = {
  hospital: {
    label:'Hospitals', eyebrow:'HOSPITAL MANAGEMENT SOFTWARE', title:'Connect every department. Simplify every hospital workflow.', description:'Bring patient registration, OPD, IPD, billing and diagnostic workspaces into one organized hospital management platform.', photo:'lobby',
    audience:'Small and medium hospitals, nursing homes and multi-specialty facilities',
    benefits:[['One patient journey','Coordinate registration, appointments, clinical visits and billing.'],['Better visibility','Review patient activity, bed occupancy and collections from the dashboard.'],['Connected teams','Give clinical and administrative staff dedicated workspaces.']],
    modules:[['Patient management','Registration, UHID and patient history.'],['OPD & IPD','Consultations, admissions, beds and discharge records.'],['Billing & accounts','Invoices, collections and outstanding payments.'],['Pharmacy','Medicine batches, expiry tracking and dispensing.'],['Laboratory & radiology','Orders, result entry and authorized approvals.'],['Inventory','Suppliers, receipts and stock movements.']],
    steps:['Register the patient','Coordinate care and diagnostics','Record billing and payments','Review operational reports']
  },
  clinic: {
    label:'Clinics', eyebrow:'CLINIC MANAGEMENT SOFTWARE', title:'Less paperwork. More time for your patients.', description:'Organize appointments, consultations, patient records and clinic billing in a single digital workspace designed for outpatient teams.', photo:'care',
    audience:'Independent doctors, private clinics and outpatient practices',
    benefits:[['Organized appointments','Coordinate doctor availability, reception and patient schedules.'],['Accessible visit history','Review authorized patient records during consultations.'],['Simplified collections','Create invoices and record clinic payments in one place.']],
    modules:[['Patient directory','Register patients and maintain visit histories.'],['Appointments','Schedule and manage patient appointments.'],['OPD consultations','Record complaints, notes and diagnoses.'],['Digital prescriptions','Record clinician-entered prescriptions.'],['Billing','Track invoices and payments.'],['Reports','Review registration and collection activity.']],
    steps:['Register or find the patient','Schedule the consultation','Record clinical notes','Create the invoice']
  },
  diagnostics: {
    label:'Diagnostics', eyebrow:'LABORATORY & RADIOLOGY SOFTWARE', title:'A clearer workflow from test order to approved report.', description:'Coordinate laboratory and radiology orders, sample handling, findings and authorized report approval within the HMIS platform.', photo:'research',
    audience:'Hospital diagnostic departments and facilities evaluating integrated LIS and RIS workflows',
    benefits:[['Traceable orders','Connect diagnostic requests to patient records.'],['Structured reporting','Record results and imaging findings for authorized review.'],['Connected billing','Coordinate diagnostic services with the existing billing architecture.']],
    modules:[['Test master','Maintain laboratory and imaging test directories.'],['Laboratory orders','Organize test orders and sample tracking.'],['Result entry','Capture laboratory findings for verification.'],['Radiology orders','Manage imaging requests and report findings.'],['Report approval','Review and approve reports using authorized roles.'],['Patient records','Connect released reports with authorized patient access.']],
    steps:['Create a diagnostic order','Collect sample or perform imaging','Enter findings for review','Approve and release eligible reports']
  },
  enterprise: {
    label:'Enterprise', eyebrow:'MULTI-BRANCH HOSPITAL SOFTWARE', title:'One connected platform for your growing healthcare network.', description:'Coordinate hospital and branch workspaces, authorized staff, department records and administrative oversight as your organization expands.', photo:'interior',
    audience:'Hospital groups and healthcare organizations evaluating multi-branch deployment',
    benefits:[['Branch visibility','Organize hospital and branch operations within the existing architecture.'],['Role-based workspaces','Assign staff access according to configured roles and permissions.'],['Deployment planning','Review module configuration, hosting and implementation requirements before rollout.']],
    modules:[['Hospital administration','Manage hospitals, branches and staff.'],['Department workspaces','Coordinate clinical and operational records.'],['HR & payroll','Employee records, attendance and draft payroll.'],['Inventory','Track suppliers and inventory movements.'],['SaaS administration','Manage subscription plans and customer records.'],['Analytics','Review available database-driven operational reports.']],
    steps:['Review facility requirements','Configure hospital and branches','Set up roles and workflows','Validate and plan rollout']
  }
};
export const salesKeys=Object.keys(salesSegments);
export const salesHref=key=>`/sales/${key}`;
export const salesFaqs=[['Can I see the software before purchasing?','Yes. Request a demonstration to review available workflows and discuss your facility requirements.'],['Can I choose only the modules I need?','Discuss the available subscription plans and module configuration with our team. Confirm the final scope before purchase.'],['Can you help with deployment and training?','We can discuss hosting, onboarding, migration and training requirements during the demonstration. The final implementation scope will be agreed separately.'],['Is the software ready for clinical deployment?','The current development version requires live workflow, security and clinical acceptance testing before use with real patient information. External integrations require configuration and verification.']];
