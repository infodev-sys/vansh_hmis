-- EMPTY database only. Never run against an existing hospital database.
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
  `adminNotes` TEXT NULL,
  `scheduledAt` DATETIME(3) NULL,
  `followUpAt` DATETIME(3) NULL,
  `whatsappStatus` VARCHAR(30) NOT NULL DEFAULT 'PENDING',
  `whatsappError` TEXT NULL,
  `whatsappMessageId` VARCHAR(255) NULL,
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


CREATE TABLE `SubscriptionPlan` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `code` VARCHAR(150) NOT NULL,
  UNIQUE INDEX `SubscriptionPlan_code_key` (`code`),
  `name` VARCHAR(150) NOT NULL,
  `monthlyPaise` INTEGER NOT NULL,
  `annualPaise` INTEGER NOT NULL,
  `modules` TEXT NOT NULL,
  `userLimit` INTEGER NOT NULL,
  `branchLimit` INTEGER NOT NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Subscription` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  UNIQUE INDEX `Subscription_hospitalId_key` (`hospitalId`),
  `planId` INTEGER NOT NULL,
  `period` VARCHAR(150) NOT NULL,
  `status` VARCHAR(150) NOT NULL,
  `expiresAt` DATETIME(3) NOT NULL,
  `startedAt` DATETIME(3) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  INDEX `Subscription_planId_idx` (`planId`),
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `SubscriptionPayment` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `planId` INTEGER NOT NULL,
  `period` VARCHAR(150) NOT NULL,
  `amountPaise` INTEGER NOT NULL,
  `receipt` VARCHAR(150) NOT NULL,
  UNIQUE INDEX `SubscriptionPayment_receipt_key` (`receipt`),
  `orderId` VARCHAR(150) NULL,
  UNIQUE INDEX `SubscriptionPayment_orderId_key` (`orderId`),
  `providerPaymentId` VARCHAR(150) NULL,
  UNIQUE INDEX `SubscriptionPayment_providerPaymentId_key` (`providerPaymentId`),
  `status` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  INDEX `SubscriptionPayment_hospitalId_idx` (`hospitalId`),
  INDEX `SubscriptionPayment_planId_idx` (`planId`),
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PaymentWebhook` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `eventId` VARCHAR(150) NOT NULL,
  UNIQUE INDEX `PaymentWebhook_eventId_key` (`eventId`),
  `orderId` VARCHAR(150) NOT NULL,
  `eventType` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PatientAccount` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `patientId` INTEGER NOT NULL,
  UNIQUE INDEX `PatientAccount_patientId_key` (`patientId`),
  `hospitalId` INTEGER NOT NULL,
  `email` VARCHAR(150) NOT NULL,
  UNIQUE INDEX `PatientAccount_email_key` (`email`),
  `passwordHash` VARCHAR(150) NOT NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `mustChange` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  INDEX `PatientAccount_hospitalId_idx` (`hospitalId`),
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PatientSession` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `accountId` INTEGER NOT NULL,
  `tokenHash` VARCHAR(150) NOT NULL,
  UNIQUE INDEX `PatientSession_tokenHash_key` (`tokenHash`),
  `expiresAt` DATETIME(3) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  INDEX `PatientSession_accountId_idx` (`accountId`),
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PortalAccessLog` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `accountId` INTEGER NOT NULL,
  `action` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  INDEX `PortalAccessLog_accountId_idx` (`accountId`),
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `PortalRelease` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `patientId` INTEGER NOT NULL,
  `hospitalId` INTEGER NOT NULL,
  `kind` VARCHAR(150) NOT NULL,
  `recordId` INTEGER NOT NULL,
  UNIQUE INDEX `PortalRelease_scope_key` (`patientId`, `kind`, `recordId`),
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  INDEX `PortalRelease_patientId_idx` (`patientId`),
  INDEX `PortalRelease_hospitalId_idx` (`hospitalId`),
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `CommunicationConsent` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `patientId` INTEGER NOT NULL,
  UNIQUE INDEX `CommunicationConsent_patientId_key` (`patientId`),
  `hospitalId` INTEGER NOT NULL,
  `emailAllowed` BOOLEAN NOT NULL DEFAULT FALSE,
  `whatsappAllowed` BOOLEAN NOT NULL DEFAULT FALSE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  INDEX `CommunicationConsent_hospitalId_idx` (`hospitalId`),
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `ScheduledMessage` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `patientId` INTEGER NOT NULL,
  `channel` VARCHAR(150) NOT NULL,
  `kind` VARCHAR(150) NOT NULL,
  `status` VARCHAR(150) NOT NULL,
  `scheduledAt` DATETIME(3) NOT NULL,
  `attempts` INTEGER NOT NULL DEFAULT 0,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  INDEX `ScheduledMessage_hospitalId_idx` (`hospitalId`),
  INDEX `ScheduledMessage_patientId_idx` (`patientId`),
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `SupportTicket` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `subject` VARCHAR(150) NOT NULL,
  `message` TEXT NOT NULL,
  `status` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  INDEX `SupportTicket_hospitalId_idx` (`hospitalId`),
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `AIUsageLog` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `hospitalId` INTEGER NOT NULL,
  `userId` INTEGER NOT NULL,
  `kind` VARCHAR(150) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  INDEX `AIUsageLog_hospitalId_idx` (`hospitalId`),
  INDEX `AIUsageLog_userId_idx` (`userId`),
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `LoginThrottle` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `keyHash` VARCHAR(150) NOT NULL,
  UNIQUE INDEX `LoginThrottle_keyHash_key` (`keyHash`),
  `attempts` INTEGER NOT NULL DEFAULT 0,
  `windowEnd` DATETIME(3) NOT NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `Announcement` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(150) NOT NULL,
  `body` TEXT NOT NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `FAQ` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `question` VARCHAR(150) NOT NULL,
  `answer` TEXT NOT NULL,
  `active` BOOLEAN NOT NULL DEFAULT TRUE,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

CREATE TABLE `BackupLog` (
  `id` INTEGER NOT NULL AUTO_INCREMENT,
  `filename` VARCHAR(150) NOT NULL,
  UNIQUE INDEX `BackupLog_filename_key` (`filename`),
  `status` VARCHAR(150) NOT NULL,
  `sha256` VARCHAR(150) NULL,
  `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updatedAt` DATETIME(3) NOT NULL,
  PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci ENGINE=InnoDB;

ALTER TABLE `Subscription` ADD CONSTRAINT `Subscription_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Subscription` ADD CONSTRAINT `Subscription_planId_fk` FOREIGN KEY (`planId`) REFERENCES `SubscriptionPlan`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SubscriptionPayment` ADD CONSTRAINT `SubscriptionPayment_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SubscriptionPayment` ADD CONSTRAINT `SubscriptionPayment_planId_fk` FOREIGN KEY (`planId`) REFERENCES `SubscriptionPlan`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PatientAccount` ADD CONSTRAINT `PatientAccount_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PatientAccount` ADD CONSTRAINT `PatientAccount_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PatientSession` ADD CONSTRAINT `PatientSession_accountId_fk` FOREIGN KEY (`accountId`) REFERENCES `PatientAccount`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PortalAccessLog` ADD CONSTRAINT `PortalAccessLog_accountId_fk` FOREIGN KEY (`accountId`) REFERENCES `PatientAccount`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PortalRelease` ADD CONSTRAINT `PortalRelease_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `PortalRelease` ADD CONSTRAINT `PortalRelease_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `CommunicationConsent` ADD CONSTRAINT `CommunicationConsent_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `CommunicationConsent` ADD CONSTRAINT `CommunicationConsent_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `ScheduledMessage` ADD CONSTRAINT `ScheduledMessage_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `ScheduledMessage` ADD CONSTRAINT `ScheduledMessage_patientId_fk` FOREIGN KEY (`patientId`) REFERENCES `Patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `SupportTicket` ADD CONSTRAINT `SupportTicket_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `AIUsageLog` ADD CONSTRAINT `AIUsageLog_hospitalId_fk` FOREIGN KEY (`hospitalId`) REFERENCES `Hospital`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `AIUsageLog` ADD CONSTRAINT `AIUsageLog_userId_fk` FOREIGN KEY (`userId`) REFERENCES `User`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE;
