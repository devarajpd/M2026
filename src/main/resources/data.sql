-- Sample Employee Data
INSERT INTO employees (employee_name, department, designation, email) VALUES
('John Doe', 'Information Technology', 'Senior Software Engineer', 'john.doe@company.com'),
('Jane Smith', 'Human Resources', 'HR Manager', 'jane.smith@company.com'),
('Mike Johnson', 'Finance', 'Senior Accountant', 'mike.johnson@company.com'),
('Sarah Williams', 'Sales', 'Sales Manager', 'sarah.williams@company.com'),
('Robert Brown', 'Information Technology', 'System Administrator', 'robert.brown@company.com'),
('Emily Davis', 'Marketing', 'Marketing Executive', 'emily.davis@company.com'),
('David Miller', 'Operations', 'Operations Manager', 'david.miller@company.com'),
('Lisa Anderson', 'Finance', 'Finance Analyst', 'lisa.anderson@company.com'),
('James Wilson', 'Information Technology', 'Software Developer', 'james.wilson@company.com'),
('Jennifer Taylor', 'Human Resources', 'Recruitment Specialist', 'jennifer.taylor@company.com');

-- Sample Leave Application Data
-- Pending Applications
INSERT INTO leave_applications (employee_id, leave_type, from_date, to_date, reason, application_date, status) VALUES
(1, 'CASUAL_LEAVE', '2026-12-15', '2026-12-17', 'Family vacation planned for winter break', '2026-12-05 09:30:00', 'PENDING'),
(2, 'CASUAL_LEAVE', '2026-12-20', '2026-12-24', 'Year-end holidays and family time', '2026-12-06 10:15:00', 'PENDING'),
(3, 'SICK_LEAVE', '2026-12-10', '2026-12-11', 'Medical check-up and treatment', '2026-12-07 11:45:00', 'PENDING'),
(4, 'EARNED_LEAVE', '2026-12-25', '2026-12-31', 'End of year vacation and relaxation', '2026-12-08 14:20:00', 'PENDING'),
(5, 'CASUAL_LEAVE', '2026-12-18', '2026-12-19', 'Personal work and home improvement', '2026-12-04 08:00:00', 'PENDING');

-- Approved Applications with Remarks
INSERT INTO leave_applications (employee_id, leave_type, from_date, to_date, reason, application_date, status, remarks, processed_date) VALUES
(6, 'CASUAL_LEAVE', '2026-12-14', '2026-12-14', 'Company team outing', '2026-12-02 09:00:00', 'APPROVED', 'Approved for team outing', '2026-12-02 15:30:00'),
(7, 'EARNED_LEAVE', '2026-12-16', '2026-12-21', 'Personal vacation planned long ago', '2026-12-01 10:00:00', 'APPROVED', 'Approved as per policy', '2026-12-01 16:45:00'),
(8, 'SICK_LEAVE', '2026-12-09', '2026-12-10', 'Dental work and recovery', '2026-12-05 12:30:00', 'APPROVED', 'Approved for medical reasons', '2026-12-05 17:00:00'),
(9, 'CASUAL_LEAVE', '2026-12-12', '2026-12-13', 'Wedding attendance and family obligations', '2026-12-03 11:15:00', 'APPROVED', 'Approved for special occasion', '2026-12-03 14:00:00');

-- Rejected Applications with Remarks
INSERT INTO leave_applications (employee_id, leave_type, from_date, to_date, reason, application_date, status, remarks, processed_date) VALUES
(10, 'EARNED_LEAVE', '2026-12-15', '2026-12-22', 'Planned international trip', '2026-11-28 08:30:00', 'REJECTED', 'Insufficient notice period. Please apply 30 days in advance for extended leaves.', '2026-11-28 13:00:00'),
(1, 'CASUAL_LEAVE', '2026-12-11', '2026-12-11', 'Last-minute personal errand', '2026-12-07 15:45:00', 'REJECTED', 'Already 2 casual leaves approved this month. Consider alternative arrangements.', '2026-12-07 16:30:00'),
(3, 'CASUAL_LEAVE', '2026-12-08', '2026-12-08', 'Shopping and personal appointments', '2026-12-04 13:20:00', 'REJECTED', 'Critical project deadline. Leave cannot be approved during this period.', '2026-12-04 14:15:00');

-- Additional pending applications for testing
INSERT INTO leave_applications (employee_id, leave_type, from_date, to_date, reason, application_date, status) VALUES
(2, 'EARNED_LEAVE', '2027-01-10', '2027-01-14', 'Post-holiday extended vacation', '2026-12-07 09:00:00', 'PENDING'),
(4, 'SICK_LEAVE', '2026-12-22', '2026-12-23', 'Flu symptoms and recovery time', '2026-12-05 10:30:00', 'PENDING'),
(6, 'CASUAL_LEAVE', '2026-12-27', '2026-12-27', 'Post-Christmas personal time', '2026-12-06 14:00:00', 'PENDING'),
(8, 'CASUAL_LEAVE', '2027-01-02', '2027-01-03', 'New year fresh start and family time', '2026-12-07 11:15:00', 'PENDING'),
(10, 'EARNED_LEAVE', '2027-01-15', '2027-01-19', 'Long overdue vacation time', '2026-12-04 08:45:00', 'PENDING');

-- Note: Timestamps are set to current test date (December 2026)
-- Employee IDs range from 1-10 (created from INSERT INTO employees)
-- Leave Types: CASUAL_LEAVE, SICK_LEAVE, EARNED_LEAVE
-- Status: PENDING, APPROVED, REJECTED
-- processed_date and remarks are optional and set only for APPROVED and REJECTED applications
