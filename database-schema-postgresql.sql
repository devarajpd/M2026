-- ============================================================================
-- Employee Leave Management System - PostgreSQL Database Schema
-- ============================================================================
-- Database: leave_management_db
-- Purpose: Complete database schema with sample data for PostgreSQL
-- Created: December 8, 2026
-- Compatible: PostgreSQL 10+
-- ============================================================================

-- ============================================================================
-- DROP EXISTING OBJECTS (Optional - for clean install)
-- ============================================================================

DROP VIEW IF EXISTS v_employee_leave_summary CASCADE;
DROP VIEW IF EXISTS v_approved_applications CASCADE;
DROP VIEW IF EXISTS v_pending_applications CASCADE;
DROP TABLE IF EXISTS leave_applications CASCADE;
DROP TABLE IF EXISTS employees CASCADE;

-- ============================================================================
-- SEQUENCE DEFINITIONS
-- ============================================================================

CREATE SEQUENCE seq_employees_id START 1;
CREATE SEQUENCE seq_leave_applications_id START 1;

-- ============================================================================
-- TABLE: employees
-- ============================================================================
-- Purpose: Store employee information
-- ============================================================================

CREATE TABLE employees (
  employee_id BIGINT PRIMARY KEY DEFAULT nextval('seq_employees_id'),
  employee_name VARCHAR(255) NOT NULL,
  department VARCHAR(255) NOT NULL,
  designation VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  CONSTRAINT chk_email CHECK (email LIKE '%@%.%'),
  CONSTRAINT chk_name_not_empty CHECK (LENGTH(TRIM(employee_name)) > 0),
  CONSTRAINT chk_department_not_empty CHECK (LENGTH(TRIM(department)) > 0),
  CONSTRAINT chk_designation_not_empty CHECK (LENGTH(TRIM(designation)) > 0)
);

-- Create Indexes for employees table
CREATE INDEX idx_emp_email ON employees(email);
CREATE INDEX idx_emp_department ON employees(department);
CREATE INDEX idx_emp_designation ON employees(designation);

-- Add comment
COMMENT ON TABLE employees IS 'Employee information table';
COMMENT ON COLUMN employees.employee_id IS 'Unique employee identifier';
COMMENT ON COLUMN employees.employee_name IS 'Full name of the employee';
COMMENT ON COLUMN employees.department IS 'Department name';
COMMENT ON COLUMN employees.designation IS 'Job designation/title';
COMMENT ON COLUMN employees.email IS 'Employee email address (unique)';

-- ============================================================================
-- TABLE: leave_applications
-- ============================================================================
-- Purpose: Store leave application requests and approvals
-- ============================================================================

CREATE TABLE leave_applications (
  application_id BIGINT PRIMARY KEY DEFAULT nextval('seq_leave_applications_id'),
  employee_id BIGINT NOT NULL,
  leave_type VARCHAR(50) NOT NULL,
  from_date DATE NOT NULL,
  to_date DATE NOT NULL,
  reason TEXT NOT NULL,
  application_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
  remarks TEXT,
  processed_date TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  CONSTRAINT fk_employee_id FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id) ON DELETE RESTRICT ON UPDATE CASCADE,
  
  CONSTRAINT chk_valid_dates CHECK (to_date >= from_date),
  CONSTRAINT chk_valid_status CHECK (status IN ('PENDING', 'APPROVED', 'REJECTED')),
  CONSTRAINT chk_valid_leave_type CHECK (leave_type IN ('CASUAL_LEAVE', 'SICK_LEAVE', 'EARNED_LEAVE')),
  CONSTRAINT chk_reason_not_empty CHECK (LENGTH(TRIM(reason)) > 0)
);

-- Create Indexes for leave_applications table
CREATE INDEX idx_leave_employee ON leave_applications(employee_id);
CREATE INDEX idx_leave_status ON leave_applications(status);
CREATE INDEX idx_leave_type ON leave_applications(leave_type);
CREATE INDEX idx_leave_dates ON leave_applications(from_date, to_date);
CREATE INDEX idx_leave_app_date ON leave_applications(application_date);
CREATE INDEX idx_leave_processed ON leave_applications(processed_date);

-- Add comment
COMMENT ON TABLE leave_applications IS 'Leave application requests and status';
COMMENT ON COLUMN leave_applications.application_id IS 'Unique application identifier';
COMMENT ON COLUMN leave_applications.employee_id IS 'Foreign key to employees table';
COMMENT ON COLUMN leave_applications.leave_type IS 'Type of leave: CASUAL_LEAVE, SICK_LEAVE, EARNED_LEAVE';
COMMENT ON COLUMN leave_applications.status IS 'Status: PENDING, APPROVED, REJECTED';

-- ============================================================================
-- SAMPLE DATA - EMPLOYEES
-- ============================================================================

INSERT INTO employees (employee_id, employee_name, department, designation, email) VALUES
(1, 'John Doe', 'Information Technology', 'Senior Software Engineer', 'john.doe@company.com'),
(2, 'Jane Smith', 'Human Resources', 'HR Manager', 'jane.smith@company.com'),
(3, 'Mike Johnson', 'Finance', 'Senior Accountant', 'mike.johnson@company.com'),
(4, 'Sarah Williams', 'Sales', 'Sales Manager', 'sarah.williams@company.com'),
(5, 'Robert Brown', 'Information Technology', 'System Administrator', 'robert.brown@company.com'),
(6, 'Emily Davis', 'Marketing', 'Marketing Executive', 'emily.davis@company.com'),
(7, 'David Miller', 'Operations', 'Operations Manager', 'david.miller@company.com'),
(8, 'Lisa Anderson', 'Finance', 'Finance Analyst', 'lisa.anderson@company.com'),
(9, 'James Wilson', 'Information Technology', 'Software Developer', 'james.wilson@company.com'),
(10, 'Jennifer Taylor', 'Human Resources', 'Recruitment Specialist', 'jennifer.taylor@company.com')
ON CONFLICT DO NOTHING;

-- Update sequence
SELECT setval('seq_employees_id', (SELECT MAX(employee_id) FROM employees));

-- ============================================================================
-- SAMPLE DATA - LEAVE APPLICATIONS
-- ============================================================================

INSERT INTO leave_applications 
(application_id, employee_id, leave_type, from_date, to_date, reason, application_date, status, remarks, processed_date)
VALUES
-- Pending Applications
(1, 1, 'CASUAL_LEAVE', '2026-12-15', '2026-12-17', 'Family vacation planned for winter break', '2026-12-05 09:30:00', 'PENDING', NULL, NULL),
(2, 2, 'CASUAL_LEAVE', '2026-12-20', '2026-12-24', 'Year-end holidays and family time', '2026-12-06 10:15:00', 'PENDING', NULL, NULL),
(3, 3, 'SICK_LEAVE', '2026-12-10', '2026-12-11', 'Medical check-up and treatment', '2026-12-07 11:45:00', 'PENDING', NULL, NULL),
(4, 4, 'EARNED_LEAVE', '2026-12-25', '2026-12-31', 'End of year vacation and relaxation', '2026-12-08 14:20:00', 'PENDING', NULL, NULL),
(5, 5, 'CASUAL_LEAVE', '2026-12-18', '2026-12-19', 'Personal work and home improvement', '2026-12-04 08:00:00', 'PENDING', NULL, NULL),

-- Approved Applications
(6, 6, 'CASUAL_LEAVE', '2026-12-14', '2026-12-14', 'Company team outing', '2026-12-02 09:00:00', 'APPROVED', 'Approved for team outing', '2026-12-02 15:30:00'),
(7, 7, 'EARNED_LEAVE', '2026-12-16', '2026-12-21', 'Personal vacation planned long ago', '2026-12-01 10:00:00', 'APPROVED', 'Approved as per policy', '2026-12-01 16:45:00'),
(8, 8, 'SICK_LEAVE', '2026-12-09', '2026-12-10', 'Dental work and recovery', '2026-12-05 12:30:00', 'APPROVED', 'Approved for medical reasons', '2026-12-05 17:00:00'),
(9, 9, 'CASUAL_LEAVE', '2026-12-12', '2026-12-13', 'Wedding attendance and family obligations', '2026-12-03 11:15:00', 'APPROVED', 'Approved for special occasion', '2026-12-03 14:00:00'),

-- Rejected Applications
(10, 10, 'EARNED_LEAVE', '2026-12-15', '2026-12-22', 'Planned international trip', '2026-11-28 08:30:00', 'REJECTED', 'Insufficient notice period. Please apply 30 days in advance for extended leaves.', '2026-11-28 13:00:00'),
(11, 1, 'CASUAL_LEAVE', '2026-12-11', '2026-12-11', 'Last-minute personal errand', '2026-12-07 15:45:00', 'REJECTED', 'Already 2 casual leaves approved this month. Consider alternative arrangements.', '2026-12-07 16:30:00'),
(12, 3, 'CASUAL_LEAVE', '2026-12-08', '2026-12-08', 'Shopping and personal appointments', '2026-12-04 13:20:00', 'REJECTED', 'Critical project deadline. Leave cannot be approved during this period.', '2026-12-04 14:15:00'),

-- Additional Pending Applications
(13, 2, 'EARNED_LEAVE', '2027-01-10', '2027-01-14', 'Post-holiday extended vacation', '2026-12-07 09:00:00', 'PENDING', NULL, NULL),
(14, 4, 'SICK_LEAVE', '2026-12-22', '2026-12-23', 'Flu symptoms and recovery time', '2026-12-05 10:30:00', 'PENDING', NULL, NULL),
(15, 6, 'CASUAL_LEAVE', '2026-12-27', '2026-12-27', 'Post-Christmas personal time', '2026-12-06 14:00:00', 'PENDING', NULL, NULL),
(16, 8, 'CASUAL_LEAVE', '2027-01-02', '2027-01-03', 'New year fresh start and family time', '2026-12-07 11:15:00', 'PENDING', NULL, NULL),
(17, 10, 'EARNED_LEAVE', '2027-01-15', '2027-01-19', 'Long overdue vacation time', '2026-12-04 08:45:00', 'PENDING', NULL, NULL),
(18, 5, 'SICK_LEAVE', '2026-12-16', '2026-12-17', 'Migraine and medical treatment', '2026-12-06 13:30:00', 'PENDING', NULL, NULL)
ON CONFLICT DO NOTHING;

-- Update sequence
SELECT setval('seq_leave_applications_id', (SELECT MAX(application_id) FROM leave_applications));

-- ============================================================================
-- VIEWS
-- ============================================================================

-- View: Pending Applications
CREATE OR REPLACE VIEW v_pending_applications AS
SELECT 
  la.application_id,
  la.employee_id,
  e.employee_name,
  e.department,
  e.email,
  la.leave_type,
  la.from_date,
  la.to_date,
  (la.to_date - la.from_date + 1) AS leave_days,
  la.reason,
  la.application_date,
  la.status
FROM leave_applications la
JOIN employees e ON la.employee_id = e.employee_id
WHERE la.status = 'PENDING'
ORDER BY la.application_date DESC;

-- View: Approved Applications
CREATE OR REPLACE VIEW v_approved_applications AS
SELECT 
  la.application_id,
  la.employee_id,
  e.employee_name,
  e.department,
  la.leave_type,
  la.from_date,
  la.to_date,
  (la.to_date - la.from_date + 1) AS leave_days,
  la.application_date,
  la.processed_date,
  la.remarks
FROM leave_applications la
JOIN employees e ON la.employee_id = e.employee_id
WHERE la.status = 'APPROVED'
ORDER BY la.processed_date DESC;

-- View: Employee Leave Summary
CREATE OR REPLACE VIEW v_employee_leave_summary AS
SELECT 
  e.employee_id,
  e.employee_name,
  e.department,
  COUNT(CASE WHEN la.status = 'PENDING' THEN 1 END) AS pending_count,
  COUNT(CASE WHEN la.status = 'APPROVED' THEN 1 END) AS approved_count,
  COUNT(CASE WHEN la.status = 'REJECTED' THEN 1 END) AS rejected_count,
  COUNT(la.application_id) AS total_applications,
  COALESCE(SUM(CASE WHEN la.status = 'APPROVED' THEN (la.to_date - la.from_date + 1) ELSE 0 END), 0) AS total_approved_days
FROM employees e
LEFT JOIN leave_applications la ON e.employee_id = la.employee_id
GROUP BY e.employee_id, e.employee_name, e.department;

-- ============================================================================
-- STORED FUNCTIONS
-- ============================================================================

-- Function: Approve Leave Application
CREATE OR REPLACE FUNCTION approve_leave(
  p_application_id BIGINT,
  p_remarks TEXT
) RETURNS BOOLEAN AS $$
DECLARE
  v_updated INTEGER;
BEGIN
  UPDATE leave_applications
  SET status = 'APPROVED',
      remarks = p_remarks,
      processed_date = CURRENT_TIMESTAMP,
      updated_at = CURRENT_TIMESTAMP
  WHERE application_id = p_application_id
  AND status = 'PENDING';
  
  GET DIAGNOSTICS v_updated = ROW_COUNT;
  
  IF v_updated = 0 THEN
    RAISE EXCEPTION 'Application not found or already processed';
  END IF;
  
  RETURN TRUE;
END;
$$ LANGUAGE plpgsql;

-- Function: Reject Leave Application
CREATE OR REPLACE FUNCTION reject_leave(
  p_application_id BIGINT,
  p_remarks TEXT
) RETURNS BOOLEAN AS $$
DECLARE
  v_updated INTEGER;
BEGIN
  UPDATE leave_applications
  SET status = 'REJECTED',
      remarks = p_remarks,
      processed_date = CURRENT_TIMESTAMP,
      updated_at = CURRENT_TIMESTAMP
  WHERE application_id = p_application_id
  AND status = 'PENDING';
  
  GET DIAGNOSTICS v_updated = ROW_COUNT;
  
  IF v_updated = 0 THEN
    RAISE EXCEPTION 'Application not found or already processed';
  END IF;
  
  RETURN TRUE;
END;
$$ LANGUAGE plpgsql;

-- Function: Get Employee Leave Summary
CREATE OR REPLACE FUNCTION get_employee_leave_summary(p_employee_id BIGINT)
RETURNS TABLE (
  emp_id BIGINT,
  emp_name VARCHAR,
  dept VARCHAR,
  pending_count BIGINT,
  approved_count BIGINT,
  rejected_count BIGINT,
  total_apps BIGINT,
  total_days INTEGER
) AS $$
BEGIN
  RETURN QUERY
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
END;
$$ LANGUAGE plpgsql;

-- ============================================================================
-- TRIGGERS (Optional - for audit trail)
-- ============================================================================

-- Create audit table
CREATE TABLE IF NOT EXISTS employees_audit (
  audit_id SERIAL PRIMARY KEY,
  employee_id BIGINT,
  action VARCHAR(20),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  old_values JSONB,
  new_values JSONB
);

-- Trigger: Log employee changes
CREATE OR REPLACE FUNCTION log_employee_changes()
RETURNS TRIGGER AS $$
BEGIN
  IF TG_OP = 'UPDATE' THEN
    INSERT INTO employees_audit (employee_id, action, old_values, new_values)
    VALUES (NEW.employee_id, 'UPDATE', row_to_json(OLD), row_to_json(NEW));
  ELSIF TG_OP = 'DELETE' THEN
    INSERT INTO employees_audit (employee_id, action, old_values, new_values)
    VALUES (OLD.employee_id, 'DELETE', row_to_json(OLD), NULL);
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER employees_audit_trigger
AFTER UPDATE OR DELETE ON employees
FOR EACH ROW EXECUTE FUNCTION log_employee_changes();

-- ============================================================================
-- STATISTICS AND ANALYSIS
-- ============================================================================

-- Analyze tables for query optimization
ANALYZE employees;
ANALYZE leave_applications;

-- ============================================================================
-- DATABASE INFORMATION
-- ============================================================================

-- Total Employees: 10
-- Total Leave Applications: 18
-- Pending Applications: 11
-- Approved Applications: 4
-- Rejected Applications: 3

-- ============================================================================
-- END OF POSTGRESQL DATABASE SCHEMA
-- ============================================================================
-- Last Updated: December 8, 2026
-- Version: 1.0.0
-- Compatible: PostgreSQL 10+
-- ============================================================================
