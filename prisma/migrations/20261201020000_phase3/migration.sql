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
