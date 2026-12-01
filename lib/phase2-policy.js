export const advancedGroups={
 Pharmacy:['Medicine','MedicineCategory','Manufacturer','MedicineBatch','MedicineMovement','PharmacySale','PharmacySaleItem','PharmacyReturn'],
 Laboratory:['LaboratoryTest','LaboratoryPackage','LaboratoryOrder','LaboratorySample','LaboratoryResult','LaboratoryReport'],
 Radiology:['RadiologyTest','RadiologyOrder','RadiologyReport'],
 'Electronic medical records':['MedicalRecord','MedicalRecordVersion','Allergy','Immunization'],
 'HR & payroll':['Employee','Shift','Attendance','DutyRoster','Leave','SalaryStructure','Payroll','SalarySlip'],
 Inventory:['Supplier','InventoryItem','Warehouse','WarehouseStock','PurchaseRequisition','PurchaseOrder','PurchaseItem','GoodsReceipt','StockMovement','StockTransfer','Asset','AssetMaintenance'],
 'Advanced accounts':['TPA','InsuranceClaim','JournalEntry'],
 'Emergency & OT':['EmergencyVisit','OperationTheatre','Surgery','SurgicalConsent','Ambulance','BloodBank','PatientFeedback']};
export const advancedModels=Object.values(advancedGroups).flat();
export const workflowOnly=['MedicineBatch','MedicineMovement','PharmacySale','PharmacySaleItem','PharmacyReturn','LaboratoryOrder','LaboratorySample','LaboratoryResult','LaboratoryReport','RadiologyOrder','RadiologyReport','MedicalRecord','MedicalRecordVersion','Payroll','SalarySlip','WarehouseStock','GoodsReceipt','StockMovement','StockTransfer','JournalEntry','PurchaseRequisition','PurchaseOrder','PurchaseItem','Leave','InsuranceClaim','EmergencyVisit','Surgery','SurgicalConsent','BloodBank','LaboratoryPackage','Attendance','DutyRoster'];
export const advancedRoles={
 PHARMACIST:[...advancedGroups.Pharmacy,'Patient','Prescription','PrescriptionItem','Supplier','Invoice'],
 LAB_TECHNICIAN:[...advancedGroups.Laboratory,'Patient','Doctor','Invoice'], PATHOLOGIST:[...advancedGroups.Laboratory,'Patient','Doctor','Invoice'],
 RADIOLOGIST:[...advancedGroups.Radiology,'Patient','Doctor','Invoice'], RADIOLOGY_TECHNICIAN:[...advancedGroups.Radiology,'Patient','Doctor','Invoice'],
 HR_MANAGER:['Employee','Shift','Attendance','DutyRoster','Leave','Asset'], PAYROLL_MANAGER:['Employee','Attendance','SalaryStructure','Payroll','SalarySlip'],
 INVENTORY_MANAGER:advancedGroups.Inventory, STORE_MANAGER:advancedGroups.Inventory,
 OT_MANAGER:['OperationTheatre','Surgery','SurgicalConsent','Patient','Doctor','PatientConsent','Asset'], EMERGENCY_DOCTOR:['EmergencyVisit','Ambulance','Patient','Doctor','Allergy','MedicalRecord','MedicalRecordVersion'], EMPLOYEE:['Notification']};
export const advancedReadonly={PHARMACIST:['Patient','Prescription','PrescriptionItem','Supplier','Invoice'],LAB_TECHNICIAN:['Patient','Doctor','Invoice','LaboratoryReport','LaboratoryTest','LaboratoryPackage'],PATHOLOGIST:['Patient','Doctor','Invoice','LaboratoryTest','LaboratoryPackage'],RADIOLOGIST:['Patient','Doctor','Invoice','RadiologyTest'],RADIOLOGY_TECHNICIAN:['Patient','Doctor','Invoice','RadiologyTest'],PAYROLL_MANAGER:['Employee','Attendance'],OT_MANAGER:['Patient','Doctor','PatientConsent'],EMERGENCY_DOCTOR:['Patient','Doctor']};
export const departmentPaths={pharmacy:'Pharmacy',laboratory:'Laboratory',radiology:'Radiology',emr:'Electronic medical records',hr:'HR & payroll',inventory:'Inventory',accounts:'Advanced accounts',emergency:'Emergency & OT'};
