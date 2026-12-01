-- Additive Phase 2 migration. No Phase 1 tables or records are deleted.
CREATE TABLE `MedicineCategory` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `MedicineCategory_hospitalId_idx` (`hospitalId`),
  INDEX `MedicineCategory_branchId_idx` (`branchId`),
  UNIQUE INDEX `MedicineCategory_scope_key` (`hospitalId`, `branchId`, `name`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Manufacturer` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `phone` VARCHAR(150) NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Manufacturer_hospitalId_idx` (`hospitalId`),
  INDEX `Manufacturer_branchId_idx` (`branchId`),
  UNIQUE INDEX `Manufacturer_scope_key` (`hospitalId`, `branchId`, `name`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Supplier` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `phone` VARCHAR(150) NULL,
  `email` VARCHAR(150) NULL,
  `address` TEXT NULL,
  `taxNumber` VARCHAR(150) NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Supplier_hospitalId_idx` (`hospitalId`),
  INDEX `Supplier_branchId_idx` (`branchId`),
  UNIQUE INDEX `Supplier_scope_key` (`hospitalId`, `branchId`, `name`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Medicine` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `sku` VARCHAR(150) NOT NULL,
  `genericName` VARCHAR(150) NULL,
  `categoryId` INTEGER NULL,
  `manufacturerId` INTEGER NULL,
  `sellingPrice` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `reorderLevel` INTEGER NOT NULL DEFAULT 10,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Medicine_hospitalId_idx` (`hospitalId`),
  INDEX `Medicine_branchId_idx` (`branchId`),
  INDEX `Medicine_categoryId_idx` (`categoryId`),
  INDEX `Medicine_manufacturerId_idx` (`manufacturerId`),
  UNIQUE INDEX `Medicine_scope_key` (`hospitalId`, `branchId`, `sku`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `MedicineBatch` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `medicineId` INTEGER NOT NULL,
  `batchNo` VARCHAR(150) NOT NULL,
  `expiryDate` DATETIME(3) NOT NULL,
  `quantity` INTEGER NOT NULL DEFAULT 0,
  `unitCost` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `sellingPrice` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `MedicineBatch_hospitalId_idx` (`hospitalId`),
  INDEX `MedicineBatch_branchId_idx` (`branchId`),
  INDEX `MedicineBatch_medicineId_idx` (`medicineId`),
  UNIQUE INDEX `MedicineBatch_scope_key` (`hospitalId`, `branchId`, `medicineId`, `batchNo`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PharmacySale` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `prescriptionId` INTEGER NULL,
  `invoiceId` INTEGER NOT NULL,
  `total` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `PharmacySale_hospitalId_idx` (`hospitalId`),
  INDEX `PharmacySale_branchId_idx` (`branchId`),
  INDEX `PharmacySale_patientId_idx` (`patientId`),
  INDEX `PharmacySale_prescriptionId_idx` (`prescriptionId`),
  INDEX `PharmacySale_invoiceId_idx` (`invoiceId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PharmacySaleItem` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `saleId` INTEGER NOT NULL,
  `batchId` INTEGER NOT NULL,
  `quantity` INTEGER NOT NULL,
  `unitPrice` DECIMAL(14,2) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `PharmacySaleItem_hospitalId_idx` (`hospitalId`),
  INDEX `PharmacySaleItem_branchId_idx` (`branchId`),
  INDEX `PharmacySaleItem_saleId_idx` (`saleId`),
  INDEX `PharmacySaleItem_batchId_idx` (`batchId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PharmacyReturn` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `saleItemId` INTEGER NOT NULL,
  `quantity` INTEGER NOT NULL,
  `reason` TEXT NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `PharmacyReturn_hospitalId_idx` (`hospitalId`),
  INDEX `PharmacyReturn_branchId_idx` (`branchId`),
  INDEX `PharmacyReturn_saleItemId_idx` (`saleItemId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `LaboratoryTest` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `code` VARCHAR(150) NOT NULL,
  `category` VARCHAR(150) NULL,
  `price` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `referenceRange` VARCHAR(150) NULL,
  `unit` VARCHAR(150) NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `LaboratoryTest_hospitalId_idx` (`hospitalId`),
  INDEX `LaboratoryTest_branchId_idx` (`branchId`),
  UNIQUE INDEX `LaboratoryTest_scope_key` (`hospitalId`, `branchId`, `code`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `LaboratoryPackage` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `description` TEXT NULL,
  `price` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `LaboratoryPackage_hospitalId_idx` (`hospitalId`),
  INDEX `LaboratoryPackage_branchId_idx` (`branchId`),
  UNIQUE INDEX `LaboratoryPackage_scope_key` (`hospitalId`, `branchId`, `name`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `LaboratoryOrder` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `doctorId` INTEGER NOT NULL,
  `testId` INTEGER NOT NULL,
  `invoiceId` INTEGER NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'ORDERED',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `LaboratoryOrder_hospitalId_idx` (`hospitalId`),
  INDEX `LaboratoryOrder_branchId_idx` (`branchId`),
  INDEX `LaboratoryOrder_patientId_idx` (`patientId`),
  INDEX `LaboratoryOrder_doctorId_idx` (`doctorId`),
  INDEX `LaboratoryOrder_testId_idx` (`testId`),
  INDEX `LaboratoryOrder_invoiceId_idx` (`invoiceId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `LaboratorySample` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `orderId` INTEGER NOT NULL,
  `barcode` VARCHAR(150) NOT NULL,
  `collectedAt` DATETIME(3) NOT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'COLLECTED',
  `rejectionReason` TEXT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `LaboratorySample_hospitalId_idx` (`hospitalId`),
  INDEX `LaboratorySample_branchId_idx` (`branchId`),
  INDEX `LaboratorySample_orderId_idx` (`orderId`),
  UNIQUE INDEX `LaboratorySample_scope_key` (`hospitalId`, `branchId`, `orderId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `LaboratoryResult` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `orderId` INTEGER NOT NULL,
  `value` VARCHAR(150) NOT NULL,
  `unit` VARCHAR(150) NULL,
  `referenceRange` VARCHAR(150) NULL,
  `abnormal` BOOLEAN NOT NULL DEFAULT FALSE,
  `enteredById` INTEGER NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `LaboratoryResult_hospitalId_idx` (`hospitalId`),
  INDEX `LaboratoryResult_branchId_idx` (`branchId`),
  INDEX `LaboratoryResult_orderId_idx` (`orderId`),
  INDEX `LaboratoryResult_enteredById_idx` (`enteredById`),
  UNIQUE INDEX `LaboratoryResult_scope_key` (`hospitalId`, `branchId`, `orderId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `LaboratoryReport` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `orderId` INTEGER NOT NULL,
  `resultId` INTEGER NOT NULL,
  `approvedById` INTEGER NOT NULL,
  `approvedAt` DATETIME(3) NOT NULL,
  `reportText` TEXT NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `LaboratoryReport_hospitalId_idx` (`hospitalId`),
  INDEX `LaboratoryReport_branchId_idx` (`branchId`),
  INDEX `LaboratoryReport_orderId_idx` (`orderId`),
  INDEX `LaboratoryReport_resultId_idx` (`resultId`),
  INDEX `LaboratoryReport_approvedById_idx` (`approvedById`),
  UNIQUE INDEX `LaboratoryReport_scope_key` (`hospitalId`, `branchId`, `orderId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `RadiologyTest` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `code` VARCHAR(150) NOT NULL,
  `modality` VARCHAR(150) NOT NULL,
  `price` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `RadiologyTest_hospitalId_idx` (`hospitalId`),
  INDEX `RadiologyTest_branchId_idx` (`branchId`),
  UNIQUE INDEX `RadiologyTest_scope_key` (`hospitalId`, `branchId`, `code`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `RadiologyOrder` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `doctorId` INTEGER NOT NULL,
  `testId` INTEGER NOT NULL,
  `invoiceId` INTEGER NULL,
  `scheduledAt` DATETIME(3) NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'ORDERED',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `RadiologyOrder_hospitalId_idx` (`hospitalId`),
  INDEX `RadiologyOrder_branchId_idx` (`branchId`),
  INDEX `RadiologyOrder_patientId_idx` (`patientId`),
  INDEX `RadiologyOrder_doctorId_idx` (`doctorId`),
  INDEX `RadiologyOrder_testId_idx` (`testId`),
  INDEX `RadiologyOrder_invoiceId_idx` (`invoiceId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `RadiologyReport` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `orderId` INTEGER NOT NULL,
  `findings` TEXT NOT NULL,
  `impression` TEXT NOT NULL,
  `enteredById` INTEGER NOT NULL,
  `approvedById` INTEGER NULL,
  `approvedAt` DATETIME(3) NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `RadiologyReport_hospitalId_idx` (`hospitalId`),
  INDEX `RadiologyReport_branchId_idx` (`branchId`),
  INDEX `RadiologyReport_orderId_idx` (`orderId`),
  INDEX `RadiologyReport_enteredById_idx` (`enteredById`),
  INDEX `RadiologyReport_approvedById_idx` (`approvedById`),
  UNIQUE INDEX `RadiologyReport_scope_key` (`hospitalId`, `branchId`, `orderId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `MedicalRecord` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `doctorId` INTEGER NOT NULL,
  `title` VARCHAR(150) NOT NULL,
  `content` TEXT NOT NULL,
  `icd10` VARCHAR(150) NULL,
  `version` INTEGER NOT NULL DEFAULT 1,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `MedicalRecord_hospitalId_idx` (`hospitalId`),
  INDEX `MedicalRecord_branchId_idx` (`branchId`),
  INDEX `MedicalRecord_patientId_idx` (`patientId`),
  INDEX `MedicalRecord_doctorId_idx` (`doctorId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `MedicalRecordVersion` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `recordId` INTEGER NOT NULL,
  `version` INTEGER NOT NULL,
  `content` TEXT NOT NULL,
  `authorId` INTEGER NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `MedicalRecordVersion_hospitalId_idx` (`hospitalId`),
  INDEX `MedicalRecordVersion_branchId_idx` (`branchId`),
  INDEX `MedicalRecordVersion_recordId_idx` (`recordId`),
  INDEX `MedicalRecordVersion_authorId_idx` (`authorId`),
  UNIQUE INDEX `MedicalRecordVersion_scope_key` (`hospitalId`, `branchId`, `recordId`, `version`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Allergy` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `substance` VARCHAR(150) NOT NULL,
  `reaction` TEXT NULL,
  `severity` VARCHAR(150) NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Allergy_hospitalId_idx` (`hospitalId`),
  INDEX `Allergy_branchId_idx` (`branchId`),
  INDEX `Allergy_patientId_idx` (`patientId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Immunization` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `vaccine` VARCHAR(150) NOT NULL,
  `administeredAt` DATETIME(3) NOT NULL,
  `notes` TEXT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Immunization_hospitalId_idx` (`hospitalId`),
  INDEX `Immunization_branchId_idx` (`branchId`),
  INDEX `Immunization_patientId_idx` (`patientId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Employee` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `employeeNo` VARCHAR(150) NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `departmentId` INTEGER NULL,
  `designation` VARCHAR(150) NOT NULL,
  `email` VARCHAR(150) NULL,
  `phone` VARCHAR(150) NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Employee_hospitalId_idx` (`hospitalId`),
  INDEX `Employee_branchId_idx` (`branchId`),
  INDEX `Employee_departmentId_idx` (`departmentId`),
  UNIQUE INDEX `Employee_scope_key` (`hospitalId`, `branchId`, `employeeNo`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Shift` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `starts` VARCHAR(150) NOT NULL,
  `ends` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Shift_hospitalId_idx` (`hospitalId`),
  INDEX `Shift_branchId_idx` (`branchId`),
  UNIQUE INDEX `Shift_scope_key` (`hospitalId`, `branchId`, `name`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Attendance` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `employeeId` INTEGER NOT NULL,
  `workDate` DATETIME(3) NOT NULL,
  `checkIn` DATETIME(3) NOT NULL,
  `checkOut` DATETIME(3) NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Attendance_hospitalId_idx` (`hospitalId`),
  INDEX `Attendance_branchId_idx` (`branchId`),
  INDEX `Attendance_employeeId_idx` (`employeeId`),
  UNIQUE INDEX `Attendance_scope_key` (`hospitalId`, `branchId`, `employeeId`, `workDate`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `DutyRoster` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `employeeId` INTEGER NOT NULL,
  `shiftId` INTEGER NOT NULL,
  `dutyDate` DATETIME(3) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `DutyRoster_hospitalId_idx` (`hospitalId`),
  INDEX `DutyRoster_branchId_idx` (`branchId`),
  INDEX `DutyRoster_employeeId_idx` (`employeeId`),
  INDEX `DutyRoster_shiftId_idx` (`shiftId`),
  UNIQUE INDEX `DutyRoster_scope_key` (`hospitalId`, `branchId`, `employeeId`, `dutyDate`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Leave` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `employeeId` INTEGER NOT NULL,
  `startAt` DATETIME(3) NOT NULL,
  `endAt` DATETIME(3) NOT NULL,
  `reason` TEXT NOT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'PENDING',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Leave_hospitalId_idx` (`hospitalId`),
  INDEX `Leave_branchId_idx` (`branchId`),
  INDEX `Leave_employeeId_idx` (`employeeId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `SalaryStructure` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `employeeId` INTEGER NOT NULL,
  `basic` DECIMAL(14,2) NOT NULL,
  `allowances` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `deductions` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `SalaryStructure_hospitalId_idx` (`hospitalId`),
  INDEX `SalaryStructure_branchId_idx` (`branchId`),
  INDEX `SalaryStructure_employeeId_idx` (`employeeId`),
  UNIQUE INDEX `SalaryStructure_scope_key` (`hospitalId`, `branchId`, `employeeId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Payroll` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `employeeId` INTEGER NOT NULL,
  `period` VARCHAR(150) NOT NULL,
  `gross` DECIMAL(14,2) NOT NULL,
  `deductions` DECIMAL(14,2) NOT NULL,
  `net` DECIMAL(14,2) NOT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'DRAFT',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Payroll_hospitalId_idx` (`hospitalId`),
  INDEX `Payroll_branchId_idx` (`branchId`),
  INDEX `Payroll_employeeId_idx` (`employeeId`),
  UNIQUE INDEX `Payroll_scope_key` (`hospitalId`, `branchId`, `employeeId`, `period`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `SalarySlip` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `payrollId` INTEGER NOT NULL,
  `issuedAt` DATETIME(3) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `SalarySlip_hospitalId_idx` (`hospitalId`),
  INDEX `SalarySlip_branchId_idx` (`branchId`),
  INDEX `SalarySlip_payrollId_idx` (`payrollId`),
  UNIQUE INDEX `SalarySlip_scope_key` (`hospitalId`, `branchId`, `payrollId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `InventoryItem` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `sku` VARCHAR(150) NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `category` VARCHAR(150) NULL,
  `reorderLevel` INTEGER NOT NULL DEFAULT 10,
  `unitCost` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `InventoryItem_hospitalId_idx` (`hospitalId`),
  INDEX `InventoryItem_branchId_idx` (`branchId`),
  UNIQUE INDEX `InventoryItem_scope_key` (`hospitalId`, `branchId`, `sku`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Warehouse` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `code` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Warehouse_hospitalId_idx` (`hospitalId`),
  INDEX `Warehouse_branchId_idx` (`branchId`),
  UNIQUE INDEX `Warehouse_scope_key` (`hospitalId`, `branchId`, `code`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `WarehouseStock` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `warehouseId` INTEGER NOT NULL,
  `itemId` INTEGER NOT NULL,
  `quantity` INTEGER NOT NULL DEFAULT 0,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `WarehouseStock_hospitalId_idx` (`hospitalId`),
  INDEX `WarehouseStock_branchId_idx` (`branchId`),
  INDEX `WarehouseStock_warehouseId_idx` (`warehouseId`),
  INDEX `WarehouseStock_itemId_idx` (`itemId`),
  UNIQUE INDEX `WarehouseStock_scope_key` (`hospitalId`, `branchId`, `warehouseId`, `itemId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PurchaseRequisition` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `itemId` INTEGER NOT NULL,
  `quantity` INTEGER NOT NULL,
  `reason` TEXT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'DRAFT',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `PurchaseRequisition_hospitalId_idx` (`hospitalId`),
  INDEX `PurchaseRequisition_branchId_idx` (`branchId`),
  INDEX `PurchaseRequisition_itemId_idx` (`itemId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PurchaseOrder` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `supplierId` INTEGER NOT NULL,
  `orderNo` VARCHAR(150) NOT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'DRAFT',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `PurchaseOrder_hospitalId_idx` (`hospitalId`),
  INDEX `PurchaseOrder_branchId_idx` (`branchId`),
  INDEX `PurchaseOrder_supplierId_idx` (`supplierId`),
  UNIQUE INDEX `PurchaseOrder_scope_key` (`hospitalId`, `branchId`, `orderNo`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PurchaseItem` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `purchaseId` INTEGER NOT NULL,
  `itemId` INTEGER NOT NULL,
  `quantity` INTEGER NOT NULL,
  `unitCost` DECIMAL(14,2) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `PurchaseItem_hospitalId_idx` (`hospitalId`),
  INDEX `PurchaseItem_branchId_idx` (`branchId`),
  INDEX `PurchaseItem_purchaseId_idx` (`purchaseId`),
  INDEX `PurchaseItem_itemId_idx` (`itemId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `GoodsReceipt` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `purchaseItemId` INTEGER NOT NULL,
  `warehouseId` INTEGER NOT NULL,
  `quantity` INTEGER NOT NULL,
  `receivedAt` DATETIME(3) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `GoodsReceipt_hospitalId_idx` (`hospitalId`),
  INDEX `GoodsReceipt_branchId_idx` (`branchId`),
  INDEX `GoodsReceipt_purchaseItemId_idx` (`purchaseItemId`),
  INDEX `GoodsReceipt_warehouseId_idx` (`warehouseId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `StockMovement` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `warehouseId` INTEGER NOT NULL,
  `itemId` INTEGER NOT NULL,
  `direction` VARCHAR(150) NOT NULL,
  `quantity` INTEGER NOT NULL,
  `reason` TEXT NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `StockMovement_hospitalId_idx` (`hospitalId`),
  INDEX `StockMovement_branchId_idx` (`branchId`),
  INDEX `StockMovement_warehouseId_idx` (`warehouseId`),
  INDEX `StockMovement_itemId_idx` (`itemId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `StockTransfer` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `itemId` INTEGER NOT NULL,
  `fromWarehouseId` INTEGER NOT NULL,
  `toWarehouseId` INTEGER NOT NULL,
  `quantity` INTEGER NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `StockTransfer_hospitalId_idx` (`hospitalId`),
  INDEX `StockTransfer_branchId_idx` (`branchId`),
  INDEX `StockTransfer_itemId_idx` (`itemId`),
  INDEX `StockTransfer_fromWarehouseId_idx` (`fromWarehouseId`),
  INDEX `StockTransfer_toWarehouseId_idx` (`toWarehouseId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Asset` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `assetCode` VARCHAR(150) NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `departmentId` INTEGER NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'ACTIVE',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Asset_hospitalId_idx` (`hospitalId`),
  INDEX `Asset_branchId_idx` (`branchId`),
  INDEX `Asset_departmentId_idx` (`departmentId`),
  UNIQUE INDEX `Asset_scope_key` (`hospitalId`, `branchId`, `assetCode`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `AssetMaintenance` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `assetId` INTEGER NOT NULL,
  `scheduledAt` DATETIME(3) NOT NULL,
  `notes` TEXT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'PLANNED',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `AssetMaintenance_hospitalId_idx` (`hospitalId`),
  INDEX `AssetMaintenance_branchId_idx` (`branchId`),
  INDEX `AssetMaintenance_assetId_idx` (`assetId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `TPA` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `phone` VARCHAR(150) NULL,
  `email` VARCHAR(150) NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `TPA_hospitalId_idx` (`hospitalId`),
  INDEX `TPA_branchId_idx` (`branchId`),
  UNIQUE INDEX `TPA_scope_key` (`hospitalId`, `branchId`, `name`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `InsuranceClaim` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `invoiceId` INTEGER NOT NULL,
  `tpaId` INTEGER NOT NULL,
  `claimNo` VARCHAR(150) NOT NULL,
  `amount` DECIMAL(14,2) NOT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'DRAFT',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `InsuranceClaim_hospitalId_idx` (`hospitalId`),
  INDEX `InsuranceClaim_branchId_idx` (`branchId`),
  INDEX `InsuranceClaim_patientId_idx` (`patientId`),
  INDEX `InsuranceClaim_invoiceId_idx` (`invoiceId`),
  INDEX `InsuranceClaim_tpaId_idx` (`tpaId`),
  UNIQUE INDEX `InsuranceClaim_scope_key` (`hospitalId`, `branchId`, `claimNo`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `JournalEntry` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `reference` VARCHAR(150) NOT NULL,
  `description` TEXT NOT NULL,
  `debitAccount` VARCHAR(150) NOT NULL,
  `creditAccount` VARCHAR(150) NOT NULL,
  `amount` DECIMAL(14,2) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `JournalEntry_hospitalId_idx` (`hospitalId`),
  INDEX `JournalEntry_branchId_idx` (`branchId`),
  UNIQUE INDEX `JournalEntry_scope_key` (`hospitalId`, `branchId`, `reference`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `EmergencyVisit` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `doctorId` INTEGER NULL,
  `triage` VARCHAR(150) NOT NULL,
  `complaint` TEXT NOT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'OPEN',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `EmergencyVisit_hospitalId_idx` (`hospitalId`),
  INDEX `EmergencyVisit_branchId_idx` (`branchId`),
  INDEX `EmergencyVisit_patientId_idx` (`patientId`),
  INDEX `EmergencyVisit_doctorId_idx` (`doctorId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `OperationTheatre` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `code` VARCHAR(150) NOT NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `OperationTheatre_hospitalId_idx` (`hospitalId`),
  INDEX `OperationTheatre_branchId_idx` (`branchId`),
  UNIQUE INDEX `OperationTheatre_scope_key` (`hospitalId`, `branchId`, `code`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Surgery` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `theatreId` INTEGER NOT NULL,
  `surgeonId` INTEGER NOT NULL,
  `startAt` DATETIME(3) NOT NULL,
  `endAt` DATETIME(3) NOT NULL,
  `procedure` VARCHAR(150) NOT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'PLANNED',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Surgery_hospitalId_idx` (`hospitalId`),
  INDEX `Surgery_branchId_idx` (`branchId`),
  INDEX `Surgery_patientId_idx` (`patientId`),
  INDEX `Surgery_theatreId_idx` (`theatreId`),
  INDEX `Surgery_surgeonId_idx` (`surgeonId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `SurgicalConsent` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `surgeryId` INTEGER NOT NULL,
  `patientConsentId` INTEGER NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `SurgicalConsent_hospitalId_idx` (`hospitalId`),
  INDEX `SurgicalConsent_branchId_idx` (`branchId`),
  INDEX `SurgicalConsent_surgeryId_idx` (`surgeryId`),
  INDEX `SurgicalConsent_patientConsentId_idx` (`patientConsentId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Ambulance` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `registrationNo` VARCHAR(150) NOT NULL,
  `driverName` VARCHAR(150) NULL,
  `phone` VARCHAR(150) NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Ambulance_hospitalId_idx` (`hospitalId`),
  INDEX `Ambulance_branchId_idx` (`branchId`),
  UNIQUE INDEX `Ambulance_scope_key` (`hospitalId`, `branchId`, `registrationNo`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `BloodBank` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `bloodGroup` VARCHAR(150) NOT NULL,
  `unitCode` VARCHAR(150) NOT NULL,
  `expiryDate` DATETIME(3) NOT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'QUARANTINED',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `BloodBank_hospitalId_idx` (`hospitalId`),
  INDEX `BloodBank_branchId_idx` (`branchId`),
  UNIQUE INDEX `BloodBank_scope_key` (`hospitalId`, `branchId`, `unitCode`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PatientFeedback` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `rating` INTEGER NOT NULL,
  `comment` TEXT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `PatientFeedback_hospitalId_idx` (`hospitalId`),
  INDEX `PatientFeedback_branchId_idx` (`branchId`),
  INDEX `PatientFeedback_patientId_idx` (`patientId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `MedicineMovement` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `batchId` INTEGER NOT NULL,
  `direction` VARCHAR(150) NOT NULL,
  `quantity` INTEGER NOT NULL,
  `reason` TEXT NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `MedicineMovement_hospitalId_idx` (`hospitalId`),
  INDEX `MedicineMovement_branchId_idx` (`branchId`),
  INDEX `MedicineMovement_batchId_idx` (`batchId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

ALTER TABLE `MedicineCategory` ADD CONSTRAINT `MedicineCategory_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicineCategory` ADD CONSTRAINT `MedicineCategory_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Manufacturer` ADD CONSTRAINT `Manufacturer_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Manufacturer` ADD CONSTRAINT `Manufacturer_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Supplier` ADD CONSTRAINT `Supplier_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Supplier` ADD CONSTRAINT `Supplier_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Medicine` ADD CONSTRAINT `Medicine_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Medicine` ADD CONSTRAINT `Medicine_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Medicine` ADD CONSTRAINT `Medicine_categoryId_fk` FOREIGN KEY (`categoryId`) REFERENCES `MedicineCategory`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Medicine` ADD CONSTRAINT `Medicine_manufacturerId_fk` FOREIGN KEY (`manufacturerId`) REFERENCES `Manufacturer`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicineBatch` ADD CONSTRAINT `MedicineBatch_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicineBatch` ADD CONSTRAINT `MedicineBatch_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicineBatch` ADD CONSTRAINT `MedicineBatch_medicineId_fk` FOREIGN KEY (`medicineId`) REFERENCES `Medicine`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PharmacySale` ADD CONSTRAINT `PharmacySale_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PharmacySale` ADD CONSTRAINT `PharmacySale_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PharmacySale` ADD CONSTRAINT `PharmacySale_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PharmacySale` ADD CONSTRAINT `PharmacySale_prescriptionId_fk` FOREIGN KEY (`prescriptionId`) REFERENCES `Prescription`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PharmacySale` ADD CONSTRAINT `PharmacySale_invoiceId_fk` FOREIGN KEY (`invoiceId`) REFERENCES `Invoice`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PharmacySaleItem` ADD CONSTRAINT `PharmacySaleItem_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PharmacySaleItem` ADD CONSTRAINT `PharmacySaleItem_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PharmacySaleItem` ADD CONSTRAINT `PharmacySaleItem_saleId_fk` FOREIGN KEY (`saleId`) REFERENCES `PharmacySale`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PharmacySaleItem` ADD CONSTRAINT `PharmacySaleItem_batchId_fk` FOREIGN KEY (`batchId`) REFERENCES `MedicineBatch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PharmacyReturn` ADD CONSTRAINT `PharmacyReturn_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PharmacyReturn` ADD CONSTRAINT `PharmacyReturn_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PharmacyReturn` ADD CONSTRAINT `PharmacyReturn_saleItemId_fk` FOREIGN KEY (`saleItemId`) REFERENCES `PharmacySaleItem`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryTest` ADD CONSTRAINT `LaboratoryTest_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryTest` ADD CONSTRAINT `LaboratoryTest_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryPackage` ADD CONSTRAINT `LaboratoryPackage_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryPackage` ADD CONSTRAINT `LaboratoryPackage_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryOrder` ADD CONSTRAINT `LaboratoryOrder_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryOrder` ADD CONSTRAINT `LaboratoryOrder_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryOrder` ADD CONSTRAINT `LaboratoryOrder_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryOrder` ADD CONSTRAINT `LaboratoryOrder_doctorId_fk` FOREIGN KEY (`doctorId`) REFERENCES `Doctor`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryOrder` ADD CONSTRAINT `LaboratoryOrder_testId_fk` FOREIGN KEY (`testId`) REFERENCES `LaboratoryTest`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryOrder` ADD CONSTRAINT `LaboratoryOrder_invoiceId_fk` FOREIGN KEY (`invoiceId`) REFERENCES `Invoice`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratorySample` ADD CONSTRAINT `LaboratorySample_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratorySample` ADD CONSTRAINT `LaboratorySample_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratorySample` ADD CONSTRAINT `LaboratorySample_orderId_fk` FOREIGN KEY (`orderId`) REFERENCES `LaboratoryOrder`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryResult` ADD CONSTRAINT `LaboratoryResult_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryResult` ADD CONSTRAINT `LaboratoryResult_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryResult` ADD CONSTRAINT `LaboratoryResult_orderId_fk` FOREIGN KEY (`orderId`) REFERENCES `LaboratoryOrder`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryResult` ADD CONSTRAINT `LaboratoryResult_enteredById_fk` FOREIGN KEY (`enteredById`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryReport` ADD CONSTRAINT `LaboratoryReport_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryReport` ADD CONSTRAINT `LaboratoryReport_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryReport` ADD CONSTRAINT `LaboratoryReport_orderId_fk` FOREIGN KEY (`orderId`) REFERENCES `LaboratoryOrder`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryReport` ADD CONSTRAINT `LaboratoryReport_resultId_fk` FOREIGN KEY (`resultId`) REFERENCES `LaboratoryResult`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `LaboratoryReport` ADD CONSTRAINT `LaboratoryReport_approvedById_fk` FOREIGN KEY (`approvedById`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyTest` ADD CONSTRAINT `RadiologyTest_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyTest` ADD CONSTRAINT `RadiologyTest_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyOrder` ADD CONSTRAINT `RadiologyOrder_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyOrder` ADD CONSTRAINT `RadiologyOrder_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyOrder` ADD CONSTRAINT `RadiologyOrder_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyOrder` ADD CONSTRAINT `RadiologyOrder_doctorId_fk` FOREIGN KEY (`doctorId`) REFERENCES `Doctor`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyOrder` ADD CONSTRAINT `RadiologyOrder_testId_fk` FOREIGN KEY (`testId`) REFERENCES `RadiologyTest`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyOrder` ADD CONSTRAINT `RadiologyOrder_invoiceId_fk` FOREIGN KEY (`invoiceId`) REFERENCES `Invoice`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyReport` ADD CONSTRAINT `RadiologyReport_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyReport` ADD CONSTRAINT `RadiologyReport_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyReport` ADD CONSTRAINT `RadiologyReport_orderId_fk` FOREIGN KEY (`orderId`) REFERENCES `RadiologyOrder`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyReport` ADD CONSTRAINT `RadiologyReport_enteredById_fk` FOREIGN KEY (`enteredById`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `RadiologyReport` ADD CONSTRAINT `RadiologyReport_approvedById_fk` FOREIGN KEY (`approvedById`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicalRecord` ADD CONSTRAINT `MedicalRecord_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicalRecord` ADD CONSTRAINT `MedicalRecord_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicalRecord` ADD CONSTRAINT `MedicalRecord_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicalRecord` ADD CONSTRAINT `MedicalRecord_doctorId_fk` FOREIGN KEY (`doctorId`) REFERENCES `Doctor`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicalRecordVersion` ADD CONSTRAINT `MedicalRecordVersion_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicalRecordVersion` ADD CONSTRAINT `MedicalRecordVersion_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicalRecordVersion` ADD CONSTRAINT `MedicalRecordVersion_recordId_fk` FOREIGN KEY (`recordId`) REFERENCES `MedicalRecord`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicalRecordVersion` ADD CONSTRAINT `MedicalRecordVersion_authorId_fk` FOREIGN KEY (`authorId`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Allergy` ADD CONSTRAINT `Allergy_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Allergy` ADD CONSTRAINT `Allergy_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Allergy` ADD CONSTRAINT `Allergy_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Immunization` ADD CONSTRAINT `Immunization_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Immunization` ADD CONSTRAINT `Immunization_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Immunization` ADD CONSTRAINT `Immunization_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Employee` ADD CONSTRAINT `Employee_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Employee` ADD CONSTRAINT `Employee_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Employee` ADD CONSTRAINT `Employee_departmentId_fk` FOREIGN KEY (`departmentId`) REFERENCES `Department`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Shift` ADD CONSTRAINT `Shift_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Shift` ADD CONSTRAINT `Shift_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Attendance` ADD CONSTRAINT `Attendance_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Attendance` ADD CONSTRAINT `Attendance_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Attendance` ADD CONSTRAINT `Attendance_employeeId_fk` FOREIGN KEY (`employeeId`) REFERENCES `Employee`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `DutyRoster` ADD CONSTRAINT `DutyRoster_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `DutyRoster` ADD CONSTRAINT `DutyRoster_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `DutyRoster` ADD CONSTRAINT `DutyRoster_employeeId_fk` FOREIGN KEY (`employeeId`) REFERENCES `Employee`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `DutyRoster` ADD CONSTRAINT `DutyRoster_shiftId_fk` FOREIGN KEY (`shiftId`) REFERENCES `Shift`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Leave` ADD CONSTRAINT `Leave_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Leave` ADD CONSTRAINT `Leave_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Leave` ADD CONSTRAINT `Leave_employeeId_fk` FOREIGN KEY (`employeeId`) REFERENCES `Employee`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SalaryStructure` ADD CONSTRAINT `SalaryStructure_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SalaryStructure` ADD CONSTRAINT `SalaryStructure_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SalaryStructure` ADD CONSTRAINT `SalaryStructure_employeeId_fk` FOREIGN KEY (`employeeId`) REFERENCES `Employee`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Payroll` ADD CONSTRAINT `Payroll_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Payroll` ADD CONSTRAINT `Payroll_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Payroll` ADD CONSTRAINT `Payroll_employeeId_fk` FOREIGN KEY (`employeeId`) REFERENCES `Employee`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SalarySlip` ADD CONSTRAINT `SalarySlip_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SalarySlip` ADD CONSTRAINT `SalarySlip_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SalarySlip` ADD CONSTRAINT `SalarySlip_payrollId_fk` FOREIGN KEY (`payrollId`) REFERENCES `Payroll`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `InventoryItem` ADD CONSTRAINT `InventoryItem_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `InventoryItem` ADD CONSTRAINT `InventoryItem_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Warehouse` ADD CONSTRAINT `Warehouse_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Warehouse` ADD CONSTRAINT `Warehouse_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `WarehouseStock` ADD CONSTRAINT `WarehouseStock_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `WarehouseStock` ADD CONSTRAINT `WarehouseStock_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `WarehouseStock` ADD CONSTRAINT `WarehouseStock_warehouseId_fk` FOREIGN KEY (`warehouseId`) REFERENCES `Warehouse`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `WarehouseStock` ADD CONSTRAINT `WarehouseStock_itemId_fk` FOREIGN KEY (`itemId`) REFERENCES `InventoryItem`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PurchaseRequisition` ADD CONSTRAINT `PurchaseRequisition_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PurchaseRequisition` ADD CONSTRAINT `PurchaseRequisition_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PurchaseRequisition` ADD CONSTRAINT `PurchaseRequisition_itemId_fk` FOREIGN KEY (`itemId`) REFERENCES `InventoryItem`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PurchaseOrder` ADD CONSTRAINT `PurchaseOrder_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PurchaseOrder` ADD CONSTRAINT `PurchaseOrder_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PurchaseOrder` ADD CONSTRAINT `PurchaseOrder_supplierId_fk` FOREIGN KEY (`supplierId`) REFERENCES `Supplier`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PurchaseItem` ADD CONSTRAINT `PurchaseItem_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PurchaseItem` ADD CONSTRAINT `PurchaseItem_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PurchaseItem` ADD CONSTRAINT `PurchaseItem_purchaseId_fk` FOREIGN KEY (`purchaseId`) REFERENCES `PurchaseOrder`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PurchaseItem` ADD CONSTRAINT `PurchaseItem_itemId_fk` FOREIGN KEY (`itemId`) REFERENCES `InventoryItem`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `GoodsReceipt` ADD CONSTRAINT `GoodsReceipt_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `GoodsReceipt` ADD CONSTRAINT `GoodsReceipt_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `GoodsReceipt` ADD CONSTRAINT `GoodsReceipt_purchaseItemId_fk` FOREIGN KEY (`purchaseItemId`) REFERENCES `PurchaseItem`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `GoodsReceipt` ADD CONSTRAINT `GoodsReceipt_warehouseId_fk` FOREIGN KEY (`warehouseId`) REFERENCES `Warehouse`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `StockMovement` ADD CONSTRAINT `StockMovement_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `StockMovement` ADD CONSTRAINT `StockMovement_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `StockMovement` ADD CONSTRAINT `StockMovement_warehouseId_fk` FOREIGN KEY (`warehouseId`) REFERENCES `Warehouse`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `StockMovement` ADD CONSTRAINT `StockMovement_itemId_fk` FOREIGN KEY (`itemId`) REFERENCES `InventoryItem`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `StockTransfer` ADD CONSTRAINT `StockTransfer_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `StockTransfer` ADD CONSTRAINT `StockTransfer_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `StockTransfer` ADD CONSTRAINT `StockTransfer_itemId_fk` FOREIGN KEY (`itemId`) REFERENCES `InventoryItem`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `StockTransfer` ADD CONSTRAINT `StockTransfer_fromWarehouseId_fk` FOREIGN KEY (`fromWarehouseId`) REFERENCES `Warehouse`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `StockTransfer` ADD CONSTRAINT `StockTransfer_toWarehouseId_fk` FOREIGN KEY (`toWarehouseId`) REFERENCES `Warehouse`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Asset` ADD CONSTRAINT `Asset_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Asset` ADD CONSTRAINT `Asset_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Asset` ADD CONSTRAINT `Asset_departmentId_fk` FOREIGN KEY (`departmentId`) REFERENCES `Department`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `AssetMaintenance` ADD CONSTRAINT `AssetMaintenance_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `AssetMaintenance` ADD CONSTRAINT `AssetMaintenance_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `AssetMaintenance` ADD CONSTRAINT `AssetMaintenance_assetId_fk` FOREIGN KEY (`assetId`) REFERENCES `Asset`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `TPA` ADD CONSTRAINT `TPA_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `TPA` ADD CONSTRAINT `TPA_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `InsuranceClaim` ADD CONSTRAINT `InsuranceClaim_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `InsuranceClaim` ADD CONSTRAINT `InsuranceClaim_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `InsuranceClaim` ADD CONSTRAINT `InsuranceClaim_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `InsuranceClaim` ADD CONSTRAINT `InsuranceClaim_invoiceId_fk` FOREIGN KEY (`invoiceId`) REFERENCES `Invoice`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `InsuranceClaim` ADD CONSTRAINT `InsuranceClaim_tpaId_fk` FOREIGN KEY (`tpaId`) REFERENCES `TPA`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `JournalEntry` ADD CONSTRAINT `JournalEntry_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `JournalEntry` ADD CONSTRAINT `JournalEntry_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `EmergencyVisit` ADD CONSTRAINT `EmergencyVisit_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `EmergencyVisit` ADD CONSTRAINT `EmergencyVisit_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `EmergencyVisit` ADD CONSTRAINT `EmergencyVisit_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `EmergencyVisit` ADD CONSTRAINT `EmergencyVisit_doctorId_fk` FOREIGN KEY (`doctorId`) REFERENCES `Doctor`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `OperationTheatre` ADD CONSTRAINT `OperationTheatre_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `OperationTheatre` ADD CONSTRAINT `OperationTheatre_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Surgery` ADD CONSTRAINT `Surgery_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Surgery` ADD CONSTRAINT `Surgery_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Surgery` ADD CONSTRAINT `Surgery_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Surgery` ADD CONSTRAINT `Surgery_theatreId_fk` FOREIGN KEY (`theatreId`) REFERENCES `OperationTheatre`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Surgery` ADD CONSTRAINT `Surgery_surgeonId_fk` FOREIGN KEY (`surgeonId`) REFERENCES `Doctor`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SurgicalConsent` ADD CONSTRAINT `SurgicalConsent_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SurgicalConsent` ADD CONSTRAINT `SurgicalConsent_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SurgicalConsent` ADD CONSTRAINT `SurgicalConsent_surgeryId_fk` FOREIGN KEY (`surgeryId`) REFERENCES `Surgery`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SurgicalConsent` ADD CONSTRAINT `SurgicalConsent_patientConsentId_fk` FOREIGN KEY (`patientConsentId`) REFERENCES `PatientConsent`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Ambulance` ADD CONSTRAINT `Ambulance_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Ambulance` ADD CONSTRAINT `Ambulance_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `BloodBank` ADD CONSTRAINT `BloodBank_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `BloodBank` ADD CONSTRAINT `BloodBank_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PatientFeedback` ADD CONSTRAINT `PatientFeedback_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PatientFeedback` ADD CONSTRAINT `PatientFeedback_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PatientFeedback` ADD CONSTRAINT `PatientFeedback_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicineMovement` ADD CONSTRAINT `MedicineMovement_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicineMovement` ADD CONSTRAINT `MedicineMovement_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `MedicineMovement` ADD CONSTRAINT `MedicineMovement_batchId_fk` FOREIGN KEY (`batchId`) REFERENCES `MedicineBatch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
