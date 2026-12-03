-- Safe additive upgrade; existing booking rows are retained. Select the live database first.
CREATE TABLE IF NOT EXISTS `DemoRequest` (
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

SET @demo_ddl = IF(EXISTS(SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='DemoRequest' AND COLUMN_NAME='adminNotes'), 'SELECT 1', 'ALTER TABLE `DemoRequest` ADD COLUMN `adminNotes` TEXT NULL');
PREPARE demo_stmt FROM @demo_ddl;
EXECUTE demo_stmt;
DEALLOCATE PREPARE demo_stmt;

SET @demo_ddl = IF(EXISTS(SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='DemoRequest' AND COLUMN_NAME='scheduledAt'), 'SELECT 1', 'ALTER TABLE `DemoRequest` ADD COLUMN `scheduledAt` DATETIME(3) NULL');
PREPARE demo_stmt FROM @demo_ddl;
EXECUTE demo_stmt;
DEALLOCATE PREPARE demo_stmt;

SET @demo_ddl = IF(EXISTS(SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='DemoRequest' AND COLUMN_NAME='followUpAt'), 'SELECT 1', 'ALTER TABLE `DemoRequest` ADD COLUMN `followUpAt` DATETIME(3) NULL');
PREPARE demo_stmt FROM @demo_ddl;
EXECUTE demo_stmt;
DEALLOCATE PREPARE demo_stmt;

SET @demo_ddl = IF(EXISTS(SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='DemoRequest' AND COLUMN_NAME='whatsappStatus'), 'SELECT 1', 'ALTER TABLE `DemoRequest` ADD COLUMN `whatsappStatus` VARCHAR(30) NOT NULL DEFAULT ''PENDING''');
PREPARE demo_stmt FROM @demo_ddl;
EXECUTE demo_stmt;
DEALLOCATE PREPARE demo_stmt;

SET @demo_ddl = IF(EXISTS(SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='DemoRequest' AND COLUMN_NAME='whatsappError'), 'SELECT 1', 'ALTER TABLE `DemoRequest` ADD COLUMN `whatsappError` TEXT NULL');
PREPARE demo_stmt FROM @demo_ddl;
EXECUTE demo_stmt;
DEALLOCATE PREPARE demo_stmt;

SET @demo_ddl = IF(EXISTS(SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME='DemoRequest' AND COLUMN_NAME='whatsappMessageId'), 'SELECT 1', 'ALTER TABLE `DemoRequest` ADD COLUMN `whatsappMessageId` VARCHAR(255) NULL');
PREPARE demo_stmt FROM @demo_ddl;
EXECUTE demo_stmt;
DEALLOCATE PREPARE demo_stmt;
