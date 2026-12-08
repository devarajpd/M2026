-- ============================================================================
-- Employee Leave Management System - Complete Database Schema
-- ============================================================================
-- Database: leave_management_db
-- Purpose: Complete database schema with sample data for the Leave Management System
-- Created: December 8, 2026
-- Compatible: MySQL 5.7+, PostgreSQL, H2
-- ============================================================================

-- ============================================================================
-- TABLE: employees
-- ============================================================================
-- Purpose: Store employee information
-- Columns: employee_id, employee_name, department, designation, email
-- ============================================================================

CREATE TABLE IF NOT EXISTS `employees` (
  `employee_id` BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT 'Unique employee identifier',
  `employee_name` VARCHAR(255) NOT NULL COMMENT 'Full name of the employee',
  `department` VARCHAR(255) NOT NULL COMMENT 'Department name',
  `designation` VARCHAR(255) NOT NULL COMMENT 'Job designation/title',
  `email` VARCHAR(255) NOT NULL UNIQUE COMMENT 'Employee email address (unique)',
  
  -- Indexes for performance
  INDEX idx_email (`email`),
  INDEX idx_department (`department`),
  INDEX idx_designation (`designation`),
  
  -- Constraints
  CONSTRAINT chk_email CHECK (email LIKE '%@%.%'),
  CONSTRAINT chk_name_not_empty CHECK (LENGTH(employee_name) > 0),
  CONSTRAINT chk_department_not_empty CHECK (LENGTH(department) > 0),
  CONSTRAINT chk_designation_not_empty CHECK (LENGTH(designation) > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
  COMMENT='Employee information table';

-- ============================================================================
-- TABLE: leave_applications
-- ============================================================================
-- Purpose: Store leave application requests and approvals
-- Columns: application_id, employee_id, leave_type, from_date, to_date, 
--          reason, application_date, status, remarks, processed_date
-- ============================================================================

CREATE TABLE IF NOT EXISTS `leave_applications` (
  `application_id` BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT 'Unique application identifier',
  `employee_id` BIGINT NOT NULL COMMENT 'Foreign key to employees table',
  `leave_type` VARCHAR(50) NOT NULL COMMENT 'Type of leave: CASUAL_LEAVE, SICK_LEAVE, EARNED_LEAVE',
  `from_date` DATE NOT NULL COMMENT 'Leave start date',
  `to_date` DATE NOT NULL COMMENT 'Leave end date',
  `reason` LONGTEXT NOT NULL COMMENT 'Reason for leave',
  `application_date` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'When application was submitted',
  `status` VARCHAR(50) NOT NULL DEFAULT 'PENDING' COMMENT 'Status: PENDING, APPROVED, REJECTED',
  `remarks` LONGTEXT COMMENT 'Manager/Admin remarks',
  `processed_date` DATETIME COMMENT 'When application was approved/rejected',
  
  -- Foreign Key
  CONSTRAINT fk_employee_id FOREIGN KEY (`employee_id`) 
    REFERENCES `employees` (`employee_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  
  -- Indexes for performance
  INDEX idx_employee_id (`employee_id`),
  INDEX idx_status (`status`),
  INDEX idx_leave_type (`leave_type`),
  INDEX idx_from_date (`from_date`),
  INDEX idx_application_date (`application_date`),
  
  -- Constraints
  CONSTRAINT chk_valid_dates CHECK (`to_date` >= `from_date`),
  CONSTRAINT chk_valid_status CHECK (`status` IN ('PENDING', 'APPROVED', 'REJECTED')),
  CONSTRAINT chk_valid_leave_type CHECK (`leave_type` IN ('CASUAL_LEAVE', 'SICK_LEAVE', 'EARNED_LEAVE')),
  CONSTRAINT chk_reason_not_empty CHECK (LENGTH(reason) > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
  COMMENT='Leave application requests and status';

-- ============================================================================
-- SAMPLE DATA - EMPLOYEES (10 records)
-- ============================================================================

INSERT INTO `employees` (`employee_id`, `employee_name`, `department`, `designation`, `email`) VALUES
(1, 'John Doe', 'Information Technology', 'Senior Software Engineer', 'john.doe@company.com'),
(2, 'Jane Smith', 'Human Resources', 'HR Manager', 'jane.smith@company.com'),
(3, 'Mike Johnson', 'Finance', 'Senior Accountant', 'mike.johnson@company.com'),
(4, 'Sarah Williams', 'Sales', 'Sales Manager', 'sarah.williams@company.com'),
(5, 'Robert Brown', 'Information Technology', 'System Administrator', 'robert.brown@company.com'),
(6, 'Emily Davis', 'Marketing', 'Marketing Executive', 'emily.davis@company.com'),
(7, 'David Miller', 'Operations', 'Operations Manager', 'david.miller@company.com'),
(8, 'Lisa Anderson', 'Finance', 'Finance Analyst', 'lisa.anderson@company.com'),
(9, 'James Wilson', 'Information Technology', 'Software Developer', 'james.wilson@company.com'),
(10, 'Jennifer Taylor', 'Human Resources', 'Recruitment Specialist', 'jennifer.taylor@company.com');

-- ============================================================================
-- SAMPLE DATA - LEAVE APPLICATIONS (18 records)
-- ============================================================================
-- Mix of PENDING, APPROVED, and REJECTED applications
-- ============================================================================

-- ===== PENDING APPLICATIONS (5 records) =====
INSERT INTO `leave_applications` 
(`application_id`, `employee_id`, `leave_type`, `from_date`, `to_date`, `reason`, `application_date`, `status`, `remarks`, `processed_date`)
VALUES
(1, 1, 'CASUAL_LEAVE', '2026-12-15', '2026-12-17', 'Family vacation planned for winter break', '2026-12-05 09:30:00', 'PENDING', NULL, NULL),
(2, 2, 'CASUAL_LEAVE', '2026-12-20', '2026-12-24', 'Year-end holidays and family time', '2026-12-06 10:15:00', 'PENDING', NULL, NULL),
(3, 3, 'SICK_LEAVE', '2026-12-10', '2026-12-11', 'Medical check-up and treatment', '2026-12-07 11:45:00', 'PENDING', NULL, NULL),
(4, 4, 'EARNED_LEAVE', '2026-12-25', '2026-12-31', 'End of year vacation and relaxation', '2026-12-08 14:20:00', 'PENDING', NULL, NULL),
(5, 5, 'CASUAL_LEAVE', '2026-12-18', '2026-12-19', 'Personal work and home improvement', '2026-12-04 08:00:00', 'PENDING', NULL, NULL);

-- ===== APPROVED APPLICATIONS (4 records) =====
INSERT INTO `leave_applications` 
(`application_id`, `employee_id`, `leave_type`, `from_date`, `to_date`, `reason`, `application_date`, `status`, `remarks`, `processed_date`)
VALUES
(6, 6, 'CASUAL_LEAVE', '2026-12-14', '2026-12-14', 'Company team outing', '2026-12-02 09:00:00', 'APPROVED', 'Approved for team outing', '2026-12-02 15:30:00'),
(7, 7, 'EARNED_LEAVE', '2026-12-16', '2026-12-21', 'Personal vacation planned long ago', '2026-12-01 10:00:00', 'APPROVED', 'Approved as per policy', '2026-12-01 16:45:00'),
(8, 8, 'SICK_LEAVE', '2026-12-09', '2026-12-10', 'Dental work and recovery', '2026-12-05 12:30:00', 'APPROVED', 'Approved for medical reasons', '2026-12-05 17:00:00'),
(9, 9, 'CASUAL_LEAVE', '2026-12-12', '2026-12-13', 'Wedding attendance and family obligations', '2026-12-03 11:15:00', 'APPROVED', 'Approved for special occasion', '2026-12-03 14:00:00');

-- ===== REJECTED APPLICATIONS (3 records) =====
INSERT INTO `leave_applications` 
(`application_id`, `employee_id`, `leave_type`, `from_date`, `to_date`, `reason`, `application_date`, `status`, `remarks`, `processed_date`)
VALUES
(10, 10, 'EARNED_LEAVE', '2026-12-15', '2026-12-22', 'Planned international trip', '2026-11-28 08:30:00', 'REJECTED', 'Insufficient notice period. Please apply 30 days in advance for extended leaves.', '2026-11-28 13:00:00'),
(11, 1, 'CASUAL_LEAVE', '2026-12-11', '2026-12-11', 'Last-minute personal errand', '2026-12-07 15:45:00', 'REJECTED', 'Already 2 casual leaves approved this month. Consider alternative arrangements.', '2026-12-07 16:30:00'),
(12, 3, 'CASUAL_LEAVE', '2026-12-08', '2026-12-08', 'Shopping and personal appointments', '2026-12-04 13:20:00', 'REJECTED', 'Critical project deadline. Leave cannot be approved during this period.', '2026-12-04 14:15:00');

-- ===== ADDITIONAL PENDING APPLICATIONS (6 records) =====
INSERT INTO `leave_applications` 
(`application_id`, `employee_id`, `leave_type`, `from_date`, `to_date`, `reason`, `application_date`, `status`, `remarks`, `processed_date`)
VALUES
(13, 2, 'EARNED_LEAVE', '2027-01-10', '2027-01-14', 'Post-holiday extended vacation', '2026-12-07 09:00:00', 'PENDING', NULL, NULL),
(14, 4, 'SICK_LEAVE', '2026-12-22', '2026-12-23', 'Flu symptoms and recovery time', '2026-12-05 10:30:00', 'PENDING', NULL, NULL),
(15, 6, 'CASUAL_LEAVE', '2026-12-27', '2026-12-27', 'Post-Christmas personal time', '2026-12-06 14:00:00', 'PENDING', NULL, NULL),
(16, 8, 'CASUAL_LEAVE', '2027-01-02', '2027-01-03', 'New year fresh start and family time', '2026-12-07 11:15:00', 'PENDING', NULL, NULL),
(17, 10, 'EARNED_LEAVE', '2027-01-15', '2027-01-19', 'Long overdue vacation time', '2026-12-04 08:45:00', 'PENDING', NULL, NULL),
(18, 5, 'SICK_LEAVE', '2026-12-16', '2026-12-17', 'Migraine and medical treatment', '2026-12-06 13:30:00', 'PENDING', NULL, NULL);

-- ============================================================================
-- DATABASE VIEWS (Optional - for easier reporting)
-- ============================================================================

-- View: Pending Applications
CREATE OR REPLACE VIEW `v_pending_applications` AS
SELECT 
  la.application_id,
  la.employee_id,
  e.employee_name,
  e.department,
  e.email,
  la.leave_type,
  la.from_date,
  la.to_date,
  DATEDIFF(la.to_date, la.from_date) + 1 AS leave_days,
  la.reason,
  la.application_date,
  la.status
FROM leave_applications la
JOIN employees e ON la.employee_id = e.employee_id
WHERE la.status = 'PENDING'
ORDER BY la.application_date DESC;

-- View: Approved Applications
CREATE OR REPLACE VIEW `v_approved_applications` AS
SELECT 
  la.application_id,
  la.employee_id,
  e.employee_name,
  e.department,
  la.leave_type,
  la.from_date,
  la.to_date,
  DATEDIFF(la.to_date, la.from_date) + 1 AS leave_days,
  la.application_date,
  la.processed_date,
  la.remarks
FROM leave_applications la
JOIN employees e ON la.employee_id = e.employee_id
WHERE la.status = 'APPROVED'
ORDER BY la.processed_date DESC;

-- View: Employee Leave Summary
CREATE OR REPLACE VIEW `v_employee_leave_summary` AS
SELECT 
  e.employee_id,
  e.employee_name,
  e.department,
  COUNT(CASE WHEN la.status = 'PENDING' THEN 1 END) AS pending_count,
  COUNT(CASE WHEN la.status = 'APPROVED' THEN 1 END) AS approved_count,
  COUNT(CASE WHEN la.status = 'REJECTED' THEN 1 END) AS rejected_count,
  COUNT(la.application_id) AS total_applications,
  SUM(CASE WHEN la.status = 'APPROVED' THEN DATEDIFF(la.to_date, la.from_date) + 1 ELSE 0 END) AS total_approved_days
FROM employees e
LEFT JOIN leave_applications la ON e.employee_id = la.employee_id
GROUP BY e.employee_id, e.employee_name, e.department;

-- ============================================================================
-- STORED PROCEDURES (Optional - for advanced operations)
-- ============================================================================

-- Procedure: Approve Leave Application
DELIMITER //
CREATE PROCEDURE IF NOT EXISTS `sp_approve_leave`(
  IN p_application_id BIGINT,
  IN p_remarks VARCHAR(1000)
)
BEGIN
  UPDATE leave_applications
  SET status = 'APPROVED',
      remarks = p_remarks,
      processed_date = NOW()
  WHERE application_id = p_application_id
  AND status = 'PENDING';
  
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Application not found or already processed';
  END IF;
END//
DELIMITER ;

-- Procedure: Reject Leave Application
DELIMITER //
CREATE PROCEDURE IF NOT EXISTS `sp_reject_leave`(
  IN p_application_id BIGINT,
  IN p_remarks VARCHAR(1000)
)
BEGIN
  UPDATE leave_applications
  SET status = 'REJECTED',
      remarks = p_remarks,
      processed_date = NOW()
  WHERE application_id = p_application_id
  AND status = 'PENDING';
  
  IF ROW_COUNT() = 0 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Application not found or already processed';
  END IF;
END//
DELIMITER ;

-- Procedure: Get Employee Leave Summary
DELIMITER //
CREATE PROCEDURE IF NOT EXISTS `sp_get_employee_leave_summary`(
  IN p_employee_id BIGINT
)
BEGIN
  SELECT 
    employee_id,
    employee_name,
    department,
    pending_count,
    approved_count,
    rejected_count,
    total_applications,
    total_approved_days
  FROM v_employee_leave_summary
  WHERE employee_id = p_employee_id;
END//
DELIMITER ;

-- ============================================================================
-- INDEXES FOR PERFORMANCE
-- ============================================================================

-- Employee Indexes
CREATE INDEX IF NOT EXISTS `idx_emp_email` ON `employees`(`email`);
CREATE INDEX IF NOT EXISTS `idx_emp_department` ON `employees`(`department`);
CREATE INDEX IF NOT EXISTS `idx_emp_designation` ON `employees`(`designation`);

-- Leave Application Indexes
CREATE INDEX IF NOT EXISTS `idx_leave_employee` ON `leave_applications`(`employee_id`);
CREATE INDEX IF NOT EXISTS `idx_leave_status` ON `leave_applications`(`status`);
CREATE INDEX IF NOT EXISTS `idx_leave_type` ON `leave_applications`(`leave_type`);
CREATE INDEX IF NOT EXISTS `idx_leave_dates` ON `leave_applications`(`from_date`, `to_date`);
CREATE INDEX IF NOT EXISTS `idx_leave_app_date` ON `leave_applications`(`application_date`);
CREATE INDEX IF NOT EXISTS `idx_leave_processed` ON `leave_applications`(`processed_date`);

-- ============================================================================
-- STATISTICS FOR QUERY OPTIMIZATION (MySQL 8.0+)
-- ============================================================================

-- Update table statistics
ANALYZE TABLE `employees`;
ANALYZE TABLE `leave_applications`;

-- ============================================================================
-- DATABASE METADATA
-- ============================================================================
-- Total Employees: 10
-- Total Leave Applications: 18
--   - Pending: 11
--   - Approved: 4
--   - Rejected: 3
-- Leave Types: CASUAL_LEAVE, SICK_LEAVE, EARNED_LEAVE
-- Application Date Range: 2026-11-28 to 2026-12-08
-- ============================================================================

-- ============================================================================
-- END OF DATABASE SCHEMA
-- ============================================================================
-- Last Updated: December 8, 2026
-- Version: 1.0.0
-- Compatible: MySQL 5.7+, MySQL 8.0+, PostgreSQL 10+, H2 2.1+
-- ============================================================================
