CREATE TABLE `Hospital` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `code` VARCHAR(150) NOT NULL,
  `email` VARCHAR(150) NULL,
  `phone` VARCHAR(150) NULL,
  `address` TEXT NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `Hospital_code_key` (`code`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Branch` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `code` VARCHAR(150) NOT NULL,
  `address` TEXT NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `Branch_hospitalId_code_key` (`hospitalId`, `code`),
  INDEX `Branch_hospitalId_idx` (`hospitalId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Department` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NULL,
  `name` VARCHAR(150) NOT NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Department_hospitalId_idx` (`hospitalId`),
  INDEX `Department_branchId_idx` (`branchId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `User` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NULL,
  `branchId` INTEGER NULL,
  `name` VARCHAR(150) NOT NULL,
  `email` VARCHAR(150) NOT NULL,
  `passwordHash` VARCHAR(150) NOT NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `image` VARCHAR(150) NULL,
  `sessionVersion` INTEGER NOT NULL DEFAULT 0,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `User_email_key` (`email`),
  INDEX `User_hospitalId_idx` (`hospitalId`),
  INDEX `User_branchId_idx` (`branchId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Role` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `code` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `Role_code_key` (`code`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Permission` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `code` VARCHAR(150) NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `Permission_code_key` (`code`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `RolePermission` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `roleId` INTEGER NOT NULL,
  `permissionId` INTEGER NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `RolePermission_roleId_permissionId_key` (`roleId`, `permissionId`),
  INDEX `RolePermission_roleId_idx` (`roleId`),
  INDEX `RolePermission_permissionId_idx` (`permissionId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `UserRole` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `userId` INTEGER NOT NULL,
  `roleId` INTEGER NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `UserRole_userId_roleId_key` (`userId`, `roleId`),
  INDEX `UserRole_userId_idx` (`userId`),
  INDEX `UserRole_roleId_idx` (`roleId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Patient` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `uhid` VARCHAR(150) NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `dob` DATETIME(3) NULL,
  `gender` VARCHAR(150) NULL,
  `phone` VARCHAR(150) NULL,
  `email` VARCHAR(150) NULL,
  `address` TEXT NULL,
  `bloodGroup` VARCHAR(150) NULL,
  `emergencyContact` VARCHAR(150) NULL,
  `medicalHistory` TEXT NULL,
  `allergies` TEXT NULL,
  `insurance` TEXT NULL,
  `photo` VARCHAR(150) NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `Patient_hospitalId_uhid_key` (`hospitalId`, `uhid`),
  INDEX `Patient_hospitalId_idx` (`hospitalId`),
  INDEX `Patient_branchId_idx` (`branchId`),
  INDEX `Patient_hospitalId_branchId_idx` (`hospitalId`, `branchId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PatientDocument` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `title` VARCHAR(150) NOT NULL,
  `filePath` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `PatientDocument_hospitalId_idx` (`hospitalId`),
  INDEX `PatientDocument_branchId_idx` (`branchId`),
  INDEX `PatientDocument_patientId_idx` (`patientId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PatientConsent` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `consentType` VARCHAR(150) NOT NULL,
  `granted` BOOLEAN NOT NULL DEFAULT FALSE,
  `notes` TEXT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `PatientConsent_hospitalId_idx` (`hospitalId`),
  INDEX `PatientConsent_branchId_idx` (`branchId`),
  INDEX `PatientConsent_patientId_idx` (`patientId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Doctor` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `departmentId` INTEGER NULL,
  `userId` INTEGER NULL,
  `name` VARCHAR(150) NOT NULL,
  `specialization` VARCHAR(150) NOT NULL,
  `fee` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `phone` VARCHAR(150) NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Doctor_hospitalId_idx` (`hospitalId`),
  INDEX `Doctor_branchId_idx` (`branchId`),
  INDEX `Doctor_departmentId_idx` (`departmentId`),
  INDEX `Doctor_userId_idx` (`userId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `DoctorSchedule` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `doctorId` INTEGER NOT NULL,
  `startAt` DATETIME(3) NOT NULL,
  `endAt` DATETIME(3) NOT NULL,
  `type` VARCHAR(150) NOT NULL DEFAULT 'AVAILABLE',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `DoctorSchedule_hospitalId_idx` (`hospitalId`),
  INDEX `DoctorSchedule_branchId_idx` (`branchId`),
  INDEX `DoctorSchedule_doctorId_idx` (`doctorId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Appointment` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `doctorId` INTEGER NOT NULL,
  `startAt` DATETIME(3) NOT NULL,
  `endAt` DATETIME(3) NOT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'BOOKED',
  `token` VARCHAR(150) NULL,
  `reason` TEXT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Appointment_hospitalId_idx` (`hospitalId`),
  INDEX `Appointment_branchId_idx` (`branchId`),
  INDEX `Appointment_patientId_idx` (`patientId`),
  INDEX `Appointment_doctorId_idx` (`doctorId`),
  INDEX `Appointment_hospitalId_branchId_idx` (`hospitalId`, `branchId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `OPDVisit` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `doctorId` INTEGER NOT NULL,
  `appointmentId` INTEGER NULL,
  `visitNo` VARCHAR(150) NOT NULL,
  `complaint` TEXT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'OPEN',
  `followUp` DATETIME(3) NULL,
  `referral` TEXT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `OPDVisit_hospitalId_visitNo_key` (`hospitalId`, `visitNo`),
  INDEX `OPDVisit_hospitalId_idx` (`hospitalId`),
  INDEX `OPDVisit_branchId_idx` (`branchId`),
  INDEX `OPDVisit_patientId_idx` (`patientId`),
  INDEX `OPDVisit_doctorId_idx` (`doctorId`),
  INDEX `OPDVisit_appointmentId_idx` (`appointmentId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Ward` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Ward_hospitalId_idx` (`hospitalId`),
  INDEX `Ward_branchId_idx` (`branchId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Room` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `wardId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `dailyRate` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Room_hospitalId_idx` (`hospitalId`),
  INDEX `Room_branchId_idx` (`branchId`),
  INDEX `Room_wardId_idx` (`wardId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Bed` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `roomId` INTEGER NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Bed_hospitalId_idx` (`hospitalId`),
  INDEX `Bed_branchId_idx` (`branchId`),
  INDEX `Bed_roomId_idx` (`roomId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `IPDAdmission` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `doctorId` INTEGER NOT NULL,
  `admissionNo` VARCHAR(150) NOT NULL,
  `admittedAt` DATETIME(3) NOT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'ADMITTED',
  `dischargedAt` DATETIME(3) NULL,
  `reason` TEXT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `IPDAdmission_hospitalId_admissionNo_key` (`hospitalId`, `admissionNo`),
  INDEX `IPDAdmission_hospitalId_idx` (`hospitalId`),
  INDEX `IPDAdmission_branchId_idx` (`branchId`),
  INDEX `IPDAdmission_patientId_idx` (`patientId`),
  INDEX `IPDAdmission_doctorId_idx` (`doctorId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `BedAllocation` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `admissionId` INTEGER NOT NULL,
  `bedId` INTEGER NOT NULL,
  `startAt` DATETIME(3) NOT NULL,
  `endAt` DATETIME(3) NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `BedAllocation_hospitalId_idx` (`hospitalId`),
  INDEX `BedAllocation_branchId_idx` (`branchId`),
  INDEX `BedAllocation_admissionId_idx` (`admissionId`),
  INDEX `BedAllocation_bedId_idx` (`bedId`),
  INDEX `BedAllocation_hospitalId_branchId_idx` (`hospitalId`, `branchId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `ClinicalNote` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `opdVisitId` INTEGER NULL,
  `admissionId` INTEGER NULL,
  `authorId` INTEGER NOT NULL,
  `noteType` VARCHAR(150) NOT NULL,
  `notes` TEXT NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `ClinicalNote_hospitalId_idx` (`hospitalId`),
  INDEX `ClinicalNote_branchId_idx` (`branchId`),
  INDEX `ClinicalNote_patientId_idx` (`patientId`),
  INDEX `ClinicalNote_opdVisitId_idx` (`opdVisitId`),
  INDEX `ClinicalNote_admissionId_idx` (`admissionId`),
  INDEX `ClinicalNote_authorId_idx` (`authorId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `VitalSign` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `opdVisitId` INTEGER NULL,
  `admissionId` INTEGER NULL,
  `bloodPressure` VARCHAR(150) NULL,
  `pulse` INTEGER NULL,
  `temperature` VARCHAR(150) NULL,
  `oxygen` INTEGER NULL,
  `weight` VARCHAR(150) NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `VitalSign_hospitalId_idx` (`hospitalId`),
  INDEX `VitalSign_branchId_idx` (`branchId`),
  INDEX `VitalSign_patientId_idx` (`patientId`),
  INDEX `VitalSign_opdVisitId_idx` (`opdVisitId`),
  INDEX `VitalSign_admissionId_idx` (`admissionId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Diagnosis` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `opdVisitId` INTEGER NULL,
  `admissionId` INTEGER NULL,
  `code` VARCHAR(150) NULL,
  `description` TEXT NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Diagnosis_hospitalId_idx` (`hospitalId`),
  INDEX `Diagnosis_branchId_idx` (`branchId`),
  INDEX `Diagnosis_patientId_idx` (`patientId`),
  INDEX `Diagnosis_opdVisitId_idx` (`opdVisitId`),
  INDEX `Diagnosis_admissionId_idx` (`admissionId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Prescription` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `doctorId` INTEGER NOT NULL,
  `opdVisitId` INTEGER NULL,
  `admissionId` INTEGER NULL,
  `notes` TEXT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Prescription_hospitalId_idx` (`hospitalId`),
  INDEX `Prescription_branchId_idx` (`branchId`),
  INDEX `Prescription_patientId_idx` (`patientId`),
  INDEX `Prescription_doctorId_idx` (`doctorId`),
  INDEX `Prescription_opdVisitId_idx` (`opdVisitId`),
  INDEX `Prescription_admissionId_idx` (`admissionId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PrescriptionItem` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `prescriptionId` INTEGER NOT NULL,
  `medicine` VARCHAR(150) NOT NULL,
  `dosage` VARCHAR(150) NOT NULL,
  `frequency` VARCHAR(150) NOT NULL,
  `duration` VARCHAR(150) NOT NULL,
  `instructions` TEXT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `PrescriptionItem_hospitalId_idx` (`hospitalId`),
  INDEX `PrescriptionItem_branchId_idx` (`branchId`),
  INDEX `PrescriptionItem_prescriptionId_idx` (`prescriptionId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Invoice` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `opdVisitId` INTEGER NULL,
  `admissionId` INTEGER NULL,
  `invoiceNo` VARCHAR(150) NOT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'OPEN',
  `total` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `paid` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `Invoice_hospitalId_invoiceNo_key` (`hospitalId`, `invoiceNo`),
  INDEX `Invoice_hospitalId_idx` (`hospitalId`),
  INDEX `Invoice_branchId_idx` (`branchId`),
  INDEX `Invoice_patientId_idx` (`patientId`),
  INDEX `Invoice_opdVisitId_idx` (`opdVisitId`),
  INDEX `Invoice_admissionId_idx` (`admissionId`),
  INDEX `Invoice_hospitalId_branchId_idx` (`hospitalId`, `branchId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `InvoiceItem` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `invoiceId` INTEGER NOT NULL,
  `description` VARCHAR(150) NOT NULL,
  `quantity` INTEGER NOT NULL DEFAULT 1,
  `unitPrice` DECIMAL(14,2) NOT NULL DEFAULT 0,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `InvoiceItem_hospitalId_idx` (`hospitalId`),
  INDEX `InvoiceItem_branchId_idx` (`branchId`),
  INDEX `InvoiceItem_invoiceId_idx` (`invoiceId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Payment` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `invoiceId` INTEGER NOT NULL,
  `amount` DECIMAL(14,2) NOT NULL,
  `method` VARCHAR(150) NOT NULL,
  `reference` VARCHAR(150) NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Payment_hospitalId_idx` (`hospitalId`),
  INDEX `Payment_branchId_idx` (`branchId`),
  INDEX `Payment_invoiceId_idx` (`invoiceId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Refund` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `invoiceId` INTEGER NOT NULL,
  `amount` DECIMAL(14,2) NOT NULL,
  `reason` TEXT NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Refund_hospitalId_idx` (`hospitalId`),
  INDEX `Refund_branchId_idx` (`branchId`),
  INDEX `Refund_invoiceId_idx` (`invoiceId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Expense` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `description` VARCHAR(150) NOT NULL,
  `amount` DECIMAL(14,2) NOT NULL,
  `category` VARCHAR(150) NOT NULL,
  `date` DATETIME(3) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Expense_hospitalId_idx` (`hospitalId`),
  INDEX `Expense_branchId_idx` (`branchId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `LedgerEntry` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `invoiceId` INTEGER NULL,
  `direction` VARCHAR(150) NOT NULL,
  `amount` DECIMAL(14,2) NOT NULL,
  `description` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `LedgerEntry_hospitalId_idx` (`hospitalId`),
  INDEX `LedgerEntry_branchId_idx` (`branchId`),
  INDEX `LedgerEntry_invoiceId_idx` (`invoiceId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `DischargeSummary` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `admissionId` INTEGER NOT NULL,
  `summary` TEXT NOT NULL,
  `instructions` TEXT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `DischargeSummary_admissionId_key` (`admissionId`),
  INDEX `DischargeSummary_hospitalId_idx` (`hospitalId`),
  INDEX `DischargeSummary_branchId_idx` (`branchId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `WebsitePage` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `slug` VARCHAR(150) NOT NULL,
  `title` VARCHAR(150) NOT NULL,
  `content` TEXT NOT NULL,
  `published` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `WebsitePage_slug_key` (`slug`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `DemoRequest` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `hospital` VARCHAR(150) NOT NULL,
  `email` VARCHAR(150) NOT NULL,
  `phone` VARCHAR(150) NULL,
  `message` TEXT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'NEW',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Notification` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NULL,
  `userId` INTEGER NOT NULL,
  `message` TEXT NOT NULL,
  `read` BOOLEAN NOT NULL DEFAULT FALSE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `Notification_hospitalId_idx` (`hospitalId`),
  INDEX `Notification_userId_idx` (`userId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `AuditLog` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NULL,
  `branchId` INTEGER NULL,
  `userId` INTEGER NULL,
  `action` VARCHAR(150) NOT NULL,
  `entity` VARCHAR(150) NOT NULL,
  `recordId` INTEGER NULL,
  `detail` TEXT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `AuditLog_hospitalId_idx` (`hospitalId`),
  INDEX `AuditLog_branchId_idx` (`branchId`),
  INDEX `AuditLog_userId_idx` (`userId`),
  INDEX `AuditLog_hospitalId_branchId_idx` (`hospitalId`, `branchId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `SystemSetting` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NULL,
  `key` VARCHAR(150) NOT NULL,
  `value` TEXT NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `SystemSetting_hospitalId_idx` (`hospitalId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PasswordReset` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `userId` INTEGER NOT NULL,
  `tokenHash` VARCHAR(150) NOT NULL,
  `expiresAt` DATETIME(3) NOT NULL,
  `used` BOOLEAN NOT NULL DEFAULT FALSE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `PasswordReset_tokenHash_key` (`tokenHash`),
  INDEX `PasswordReset_userId_idx` (`userId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `OrderRequest` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `opdVisitId` INTEGER NULL,
  `admissionId` INTEGER NULL,
  `type` VARCHAR(150) NOT NULL,
  `description` TEXT NOT NULL,
  `status` VARCHAR(150) NOT NULL DEFAULT 'REQUESTED',
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `OrderRequest_hospitalId_idx` (`hospitalId`),
  INDEX `OrderRequest_branchId_idx` (`branchId`),
  INDEX `OrderRequest_patientId_idx` (`patientId`),
  INDEX `OrderRequest_opdVisitId_idx` (`opdVisitId`),
  INDEX `OrderRequest_admissionId_idx` (`admissionId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `MedicationAdministration` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `branchId` INTEGER NOT NULL,
  `admissionId` INTEGER NOT NULL,
  `medicine` VARCHAR(150) NOT NULL,
  `dosage` VARCHAR(150) NOT NULL,
  `administeredAt` DATETIME(3) NOT NULL,
  `administeredById` INTEGER NOT NULL,
  `notes` TEXT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `MedicationAdministration_hospitalId_idx` (`hospitalId`),
  INDEX `MedicationAdministration_branchId_idx` (`branchId`),
  INDEX `MedicationAdministration_admissionId_idx` (`admissionId`),
  INDEX `MedicationAdministration_administeredById_idx` (`administeredById`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PricingPlan` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `price` DECIMAL(14,2) NOT NULL,
  `features` TEXT NOT NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Testimonial` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `organization` VARCHAR(150) NOT NULL,
  `quote` TEXT NOT NULL,
  `verified` BOOLEAN NOT NULL DEFAULT FALSE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `ModuleActivation` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `module` VARCHAR(150) NOT NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE INDEX `ModuleActivation_hospitalId_module_key` (`hospitalId`, `module`),
  INDEX `ModuleActivation_hospitalId_idx` (`hospitalId`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

ALTER TABLE `Branch` ADD CONSTRAINT `Branch_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Department` ADD CONSTRAINT `Department_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Department` ADD CONSTRAINT `Department_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `User` ADD CONSTRAINT `User_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `User` ADD CONSTRAINT `User_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `RolePermission` ADD CONSTRAINT `RolePermission_roleId_fk` FOREIGN KEY (`roleId`) REFERENCES `Role`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `RolePermission` ADD CONSTRAINT `RolePermission_permissionId_fk` FOREIGN KEY (`permissionId`) REFERENCES `Permission`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `UserRole` ADD CONSTRAINT `UserRole_userId_fk` FOREIGN KEY (`userId`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `UserRole` ADD CONSTRAINT `UserRole_roleId_fk` FOREIGN KEY (`roleId`) REFERENCES `Role`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Patient` ADD CONSTRAINT `Patient_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Patient` ADD CONSTRAINT `Patient_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `PatientDocument` ADD CONSTRAINT `PatientDocument_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `PatientDocument` ADD CONSTRAINT `PatientDocument_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `PatientDocument` ADD CONSTRAINT `PatientDocument_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `PatientConsent` ADD CONSTRAINT `PatientConsent_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `PatientConsent` ADD CONSTRAINT `PatientConsent_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `PatientConsent` ADD CONSTRAINT `PatientConsent_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Doctor` ADD CONSTRAINT `Doctor_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Doctor` ADD CONSTRAINT `Doctor_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Doctor` ADD CONSTRAINT `Doctor_departmentId_fk` FOREIGN KEY (`departmentId`) REFERENCES `Department`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Doctor` ADD CONSTRAINT `Doctor_userId_fk` FOREIGN KEY (`userId`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `DoctorSchedule` ADD CONSTRAINT `DoctorSchedule_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `DoctorSchedule` ADD CONSTRAINT `DoctorSchedule_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `DoctorSchedule` ADD CONSTRAINT `DoctorSchedule_doctorId_fk` FOREIGN KEY (`doctorId`) REFERENCES `Doctor`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Appointment` ADD CONSTRAINT `Appointment_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Appointment` ADD CONSTRAINT `Appointment_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Appointment` ADD CONSTRAINT `Appointment_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Appointment` ADD CONSTRAINT `Appointment_doctorId_fk` FOREIGN KEY (`doctorId`) REFERENCES `Doctor`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `OPDVisit` ADD CONSTRAINT `OPDVisit_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `OPDVisit` ADD CONSTRAINT `OPDVisit_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `OPDVisit` ADD CONSTRAINT `OPDVisit_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `OPDVisit` ADD CONSTRAINT `OPDVisit_doctorId_fk` FOREIGN KEY (`doctorId`) REFERENCES `Doctor`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `OPDVisit` ADD CONSTRAINT `OPDVisit_appointmentId_fk` FOREIGN KEY (`appointmentId`) REFERENCES `Appointment`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Ward` ADD CONSTRAINT `Ward_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Ward` ADD CONSTRAINT `Ward_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Room` ADD CONSTRAINT `Room_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Room` ADD CONSTRAINT `Room_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Room` ADD CONSTRAINT `Room_wardId_fk` FOREIGN KEY (`wardId`) REFERENCES `Ward`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Bed` ADD CONSTRAINT `Bed_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Bed` ADD CONSTRAINT `Bed_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Bed` ADD CONSTRAINT `Bed_roomId_fk` FOREIGN KEY (`roomId`) REFERENCES `Room`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `IPDAdmission` ADD CONSTRAINT `IPDAdmission_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `IPDAdmission` ADD CONSTRAINT `IPDAdmission_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `IPDAdmission` ADD CONSTRAINT `IPDAdmission_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `IPDAdmission` ADD CONSTRAINT `IPDAdmission_doctorId_fk` FOREIGN KEY (`doctorId`) REFERENCES `Doctor`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `BedAllocation` ADD CONSTRAINT `BedAllocation_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `BedAllocation` ADD CONSTRAINT `BedAllocation_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `BedAllocation` ADD CONSTRAINT `BedAllocation_admissionId_fk` FOREIGN KEY (`admissionId`) REFERENCES `IPDAdmission`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `BedAllocation` ADD CONSTRAINT `BedAllocation_bedId_fk` FOREIGN KEY (`bedId`) REFERENCES `Bed`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `ClinicalNote` ADD CONSTRAINT `ClinicalNote_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `ClinicalNote` ADD CONSTRAINT `ClinicalNote_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `ClinicalNote` ADD CONSTRAINT `ClinicalNote_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `ClinicalNote` ADD CONSTRAINT `ClinicalNote_opdVisitId_fk` FOREIGN KEY (`opdVisitId`) REFERENCES `OPDVisit`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `ClinicalNote` ADD CONSTRAINT `ClinicalNote_admissionId_fk` FOREIGN KEY (`admissionId`) REFERENCES `IPDAdmission`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `ClinicalNote` ADD CONSTRAINT `ClinicalNote_authorId_fk` FOREIGN KEY (`authorId`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `VitalSign` ADD CONSTRAINT `VitalSign_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `VitalSign` ADD CONSTRAINT `VitalSign_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `VitalSign` ADD CONSTRAINT `VitalSign_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `VitalSign` ADD CONSTRAINT `VitalSign_opdVisitId_fk` FOREIGN KEY (`opdVisitId`) REFERENCES `OPDVisit`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `VitalSign` ADD CONSTRAINT `VitalSign_admissionId_fk` FOREIGN KEY (`admissionId`) REFERENCES `IPDAdmission`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Diagnosis` ADD CONSTRAINT `Diagnosis_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Diagnosis` ADD CONSTRAINT `Diagnosis_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Diagnosis` ADD CONSTRAINT `Diagnosis_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Diagnosis` ADD CONSTRAINT `Diagnosis_opdVisitId_fk` FOREIGN KEY (`opdVisitId`) REFERENCES `OPDVisit`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Diagnosis` ADD CONSTRAINT `Diagnosis_admissionId_fk` FOREIGN KEY (`admissionId`) REFERENCES `IPDAdmission`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Prescription` ADD CONSTRAINT `Prescription_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Prescription` ADD CONSTRAINT `Prescription_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Prescription` ADD CONSTRAINT `Prescription_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Prescription` ADD CONSTRAINT `Prescription_doctorId_fk` FOREIGN KEY (`doctorId`) REFERENCES `Doctor`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Prescription` ADD CONSTRAINT `Prescription_opdVisitId_fk` FOREIGN KEY (`opdVisitId`) REFERENCES `OPDVisit`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Prescription` ADD CONSTRAINT `Prescription_admissionId_fk` FOREIGN KEY (`admissionId`) REFERENCES `IPDAdmission`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `PrescriptionItem` ADD CONSTRAINT `PrescriptionItem_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `PrescriptionItem` ADD CONSTRAINT `PrescriptionItem_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `PrescriptionItem` ADD CONSTRAINT `PrescriptionItem_prescriptionId_fk` FOREIGN KEY (`prescriptionId`) REFERENCES `Prescription`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Invoice` ADD CONSTRAINT `Invoice_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Invoice` ADD CONSTRAINT `Invoice_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Invoice` ADD CONSTRAINT `Invoice_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Invoice` ADD CONSTRAINT `Invoice_opdVisitId_fk` FOREIGN KEY (`opdVisitId`) REFERENCES `OPDVisit`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Invoice` ADD CONSTRAINT `Invoice_admissionId_fk` FOREIGN KEY (`admissionId`) REFERENCES `IPDAdmission`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `InvoiceItem` ADD CONSTRAINT `InvoiceItem_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `InvoiceItem` ADD CONSTRAINT `InvoiceItem_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `InvoiceItem` ADD CONSTRAINT `InvoiceItem_invoiceId_fk` FOREIGN KEY (`invoiceId`) REFERENCES `Invoice`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Payment` ADD CONSTRAINT `Payment_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Payment` ADD CONSTRAINT `Payment_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Payment` ADD CONSTRAINT `Payment_invoiceId_fk` FOREIGN KEY (`invoiceId`) REFERENCES `Invoice`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Refund` ADD CONSTRAINT `Refund_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Refund` ADD CONSTRAINT `Refund_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Refund` ADD CONSTRAINT `Refund_invoiceId_fk` FOREIGN KEY (`invoiceId`) REFERENCES `Invoice`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Expense` ADD CONSTRAINT `Expense_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Expense` ADD CONSTRAINT `Expense_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `LedgerEntry` ADD CONSTRAINT `LedgerEntry_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `LedgerEntry` ADD CONSTRAINT `LedgerEntry_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `LedgerEntry` ADD CONSTRAINT `LedgerEntry_invoiceId_fk` FOREIGN KEY (`invoiceId`) REFERENCES `Invoice`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `DischargeSummary` ADD CONSTRAINT `DischargeSummary_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `DischargeSummary` ADD CONSTRAINT `DischargeSummary_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `DischargeSummary` ADD CONSTRAINT `DischargeSummary_admissionId_fk` FOREIGN KEY (`admissionId`) REFERENCES `IPDAdmission`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Notification` ADD CONSTRAINT `Notification_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `Notification` ADD CONSTRAINT `Notification_userId_fk` FOREIGN KEY (`userId`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `AuditLog` ADD CONSTRAINT `AuditLog_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `AuditLog` ADD CONSTRAINT `AuditLog_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `AuditLog` ADD CONSTRAINT `AuditLog_userId_fk` FOREIGN KEY (`userId`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `SystemSetting` ADD CONSTRAINT `SystemSetting_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `PasswordReset` ADD CONSTRAINT `PasswordReset_userId_fk` FOREIGN KEY (`userId`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `OrderRequest` ADD CONSTRAINT `OrderRequest_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `OrderRequest` ADD CONSTRAINT `OrderRequest_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `OrderRequest` ADD CONSTRAINT `OrderRequest_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `OrderRequest` ADD CONSTRAINT `OrderRequest_opdVisitId_fk` FOREIGN KEY (`opdVisitId`) REFERENCES `OPDVisit`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `OrderRequest` ADD CONSTRAINT `OrderRequest_admissionId_fk` FOREIGN KEY (`admissionId`) REFERENCES `IPDAdmission`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `MedicationAdministration` ADD CONSTRAINT `MedicationAdministration_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `MedicationAdministration` ADD CONSTRAINT `MedicationAdministration_branchId_fk` FOREIGN KEY (`branchId`) REFERENCES `Branch`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `MedicationAdministration` ADD CONSTRAINT `MedicationAdministration_admissionId_fk` FOREIGN KEY (`admissionId`) REFERENCES `IPDAdmission`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `MedicationAdministration` ADD CONSTRAINT `MedicationAdministration_administeredById_fk` FOREIGN KEY (`administeredById`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE `ModuleActivation` ADD CONSTRAINT `ModuleActivation_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
