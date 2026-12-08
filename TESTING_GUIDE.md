# Testing Guide - Employee Leave Management System

This guide provides step-by-step instructions to test all features of the Leave Management System.

## Quick Start

1. **Build and run the application**
   ```bash
   mvn clean install
   mvn spring-boot:run
   ```

2. **Access the application**
   - Open: `http://localhost:8080/lms/`

---

## Test Cases

### A. EMPLOYEE MANAGEMENT TESTING

#### Test 1: Add a New Employee
**Steps:**
1. Click "Employees" in navigation
2. Click "+ Add New Employee" button
3. Fill in the form:
   - Employee Name: John Doe
   - Department: IT
   - Designation: Software Engineer
   - Email: john.doe@company.com
4. Click "Add Employee"

**Expected Result:**
- Employee added successfully
- Redirected to employee list
- New employee appears in table with ID auto-generated

**Test 2: Add Employee with Duplicate Email**
**Steps:**
1. Try adding another employee with email: john.doe@company.com
2. Click "Add Employee"

**Expected Result:**
- Error message: "Email already exists"
- Employee not added

**Test 3: Add Employee with Invalid Email**
**Steps:**
1. Try adding employee with invalid email format
2. Click "Add Employee"

**Expected Result:**
- Validation error: "Email should be valid"
- Form is not submitted

**Test 4: Add Employee with Empty Fields**
**Steps:**
1. Leave any required field empty
2. Click "Add Employee"

**Expected Result:**
- Validation error for each empty required field
- Form is not submitted

#### Test 5: View Employee List
**Steps:**
1. Click "Employees"

**Expected Result:**
- Table displays all employees
- Shows columns: ID, Name, Department, Designation, Email
- Each employee has Action buttons (View, Edit, Delete)

#### Test 6: View Employee Details
**Steps:**
1. Go to Employees list
2. Click "View" button for any employee

**Expected Result:**
- Displays employee details in formatted layout
- Shows all employee information
- Has "View Leave Applications" button
- Has "Edit Employee" button

#### Test 7: Edit Employee
**Steps:**
1. Go to Employees list
2. Click "Edit" button for any employee
3. Update:
   - Employee Name: Jane Doe
   - Department: HR
4. Click "Update Employee"

**Expected Result:**
- Employee updated successfully
- Redirected to employee details page
- Changes are reflected

#### Test 8: Edit Employee with Duplicate Email
**Steps:**
1. Edit an employee and change email to another employee's email
2. Click "Update Employee"

**Expected Result:**
- Error message: "Email already exists"
- Employee not updated

#### Test 9: Delete Employee (Without Leave Applications)
**Steps:**
1. Add a new employee
2. Go to Employees list
3. Click "Delete" button
4. Confirm deletion in dialog

**Expected Result:**
- Employee deleted successfully
- Removed from list

#### Test 10: Delete Employee (With Leave Applications)
**Steps:**
1. Select an employee who has leave applications
2. Click "Delete" button

**Expected Result:**
- Error message: "Cannot delete employee with existing leave applications"
- Employee not deleted

---

### B. LEAVE APPLICATION TESTING

#### Test 11: Submit Leave Application
**Steps:**
1. Click "Apply Leave"
2. Fill form:
   - Employee: Select John Doe (or any employee)
   - Leave Type: Casual Leave
   - From Date: 15-12-2026
   - To Date: 17-12-2026
   - Reason: Family vacation
3. Click "Submit Application"

**Expected Result:**
- Application submitted successfully
- Status set to "Pending"
- Redirected to applications list
- New application appears in table

#### Test 12: Submit Leave Application with Invalid Dates
**Steps:**
1. Click "Apply Leave"
2. Try setting To Date before From Date
3. Click "Submit Application"

**Expected Result:**
- Validation error (depends on HTML5 date input validation)
- Application not submitted

#### Test 13: Submit Leave Application with Empty Reason
**Steps:**
1. Click "Apply Leave"
2. Fill all fields except Reason
3. Click "Submit Application"

**Expected Result:**
- Validation error: "Reason is required"
- Application not submitted

#### Test 14: View Leave Application
**Steps:**
1. Click "Leave Applications"
2. Click "View" button for any application

**Expected Result:**
- Shows all application details
- Displays reason
- Shows application date
- Shows current status

#### Test 15: Calculate Leave Days
**Steps:**
1. Create application with:
   - From Date: 15-12-2026 (Friday)
   - To Date: 17-12-2026 (Sunday)
2. View application

**Expected Result:**
- Total Days calculated as 3 days

---

### C. LEAVE APPLICATION MANAGEMENT TESTING

#### Test 16: Filter Applications by Status - Pending
**Steps:**
1. Click "Manage Leaves"
2. Select Status: "Pending"
3. Click "Filter"

**Expected Result:**
- Shows only applications with "Pending" status
- Other applications hidden

#### Test 17: Filter Applications by Employee
**Steps:**
1. Click "Manage Leaves"
2. Select Employee: John Doe
3. Click "Filter"

**Expected Result:**
- Shows only John Doe's applications
- Other employees' applications hidden

#### Test 18: Filter by Leave Type
**Steps:**
1. Click "Manage Leaves"
2. Select Leave Type: "Sick Leave"
3. Click "Filter"

**Expected Result:**
- Shows only Sick Leave applications
- Other leave types hidden

#### Test 19: Combined Filter (Employee + Status + Leave Type)
**Steps:**
1. Click "Manage Leaves"
2. Select:
   - Employee: John Doe
   - Status: Pending
   - Leave Type: Casual Leave
3. Click "Filter"

**Expected Result:**
- Shows only applications matching ALL criteria
- Other applications hidden

#### Test 20: Review Pending Application
**Steps:**
1. Click "Manage Leaves"
2. Click "Review" for any Pending application
3. View all details

**Expected Result:**
- Shows application with approval/rejection forms
- Both Approve and Reject buttons visible

#### Test 21: Approve Application with Remarks
**Steps:**
1. Click "Manage Leaves"
2. Find a Pending application
3. Click "Review"
4. In "Approve" section:
   - Add remarks: "Approved - enjoy your leave"
5. Click "✓ Approve Application"

**Expected Result:**
- Application status changed to "Approved"
- Remarks saved
- Processed date recorded
- Cannot be re-processed

#### Test 22: Approve Application without Remarks
**Steps:**
1. Click "Manage Leaves"
2. Find a Pending application
3. Click "Review"
4. Leave remarks empty
5. Click "✓ Approve Application"

**Expected Result:**
- Application approved successfully
- Remarks field left empty
- Status changed to "Approved"

#### Test 23: Reject Application with Remarks
**Steps:**
1. Click "Manage Leaves"
2. Find a Pending application
3. Click "Review"
4. In "Reject" section:
   - Add remarks: "Rejected - insufficient notice"
5. Click "✗ Reject Application"

**Expected Result:**
- Application status changed to "Rejected"
- Remarks saved
- Processed date recorded
- Cannot be re-processed

#### Test 24: Try to Re-approve Rejected Application
**Steps:**
1. Click "Manage Leaves"
2. Click "Review" on already rejected application

**Expected Result:**
- Approve/Reject forms NOT shown
- Shows message indicating application already processed
- Cannot take action

#### Test 25: Try to Re-reject Approved Application
**Steps:**
1. Click "Manage Leaves"
2. Click "Review" on already approved application

**Expected Result:**
- Approve/Reject forms NOT shown
- Cannot take action on approved application

---

### D. SEARCH AND FILTERING TESTING

#### Test 26: View Employee's Leave Applications
**Steps:**
1. Click "Employees"
2. Click "View" on an employee
3. Click "View Leave Applications"

**Expected Result:**
- Shows all leave applications for that employee
- Displays employee information
- Table shows all their applications

#### Test 27: Search Application by Employee from Manage Page
**Steps:**
1. Click "Manage Leaves"
2. Select specific employee
3. Click "Filter"

**Expected Result:**
- Shows only that employee's applications
- Filter works as expected

#### Test 28: Clear Filters
**Steps:**
1. Apply any filter(s) on "Manage Leaves"
2. Set all dropdowns to default (empty)
3. Click "Filter"

**Expected Result:**
- Shows all applications
- Filters cleared

---

### E. NAVIGATION AND UI TESTING

#### Test 29: Navigation Menu
**Steps:**
1. Click each navigation link:
   - Home
   - Employees
   - Leave Applications
   - Apply Leave
   - Manage Leaves

**Expected Result:**
- Each link navigates to correct page
- No broken links

#### Test 30: Responsive Design - Mobile
**Steps:**
1. Open application on mobile device or use browser's mobile emulation
2. Check all pages on mobile view

**Expected Result:**
- Layout adapts to mobile screen
- All content readable
- Navigation remains functional

#### Test 31: Status Badge Colors
**Steps:**
1. Navigate through application
2. Look at status badges

**Expected Result:**
- Pending: Yellow/Orange background
- Approved: Green background
- Rejected: Red background

---

### F. DATA INTEGRITY TESTING

#### Test 32: Employee ID Auto-increment
**Steps:**
1. Add multiple employees
2. Check Employee IDs

**Expected Result:**
- IDs are unique
- IDs increment sequentially (1, 2, 3, ...)

#### Test 33: Application Date Auto-population
**Steps:**
1. Submit leave application
2. View the application details

**Expected Result:**
- Application Date is current date and time
- Not editable
- Shows in correct format

#### Test 34: Initial Status Always Pending
**Steps:**
1. Submit multiple leave applications
2. Check status immediately after submission

**Expected Result:**
- All new applications have status "Pending"
- Never auto-approved

#### Test 35: Processed Date Records
**Steps:**
1. Approve/Reject an application
2. View application details

**Expected Result:**
- Processed Date is recorded
- Shows approval/rejection date and time

---

### G. ERROR HANDLING TESTING

#### Test 36: Handle Page Not Found
**Steps:**
1. Try accessing invalid employee ID: `/employees/9999`
2. Try accessing invalid application ID: `/leaves/9999`

**Expected Result:**
- Error message displayed
- Redirected to list page

#### Test 37: Handle Missing Required Fields
**Steps:**
1. Try submitting forms with empty required fields
2. Submit applications with incomplete data

**Expected Result:**
- Validation errors shown
- No data saved

#### Test 38: Database Consistency
**Steps:**
1. Add multiple employees and applications
2. Restart application
3. Check if data persists

**Expected Result:**
- Data persists across application restart
- Database integrity maintained

---

## Performance Testing

### Test 39: Load Multiple Records
**Steps:**
1. Add 50+ employees
2. Add 100+ leave applications
3. Perform filtering on "Manage Leaves"

**Expected Result:**
- Application remains responsive
- No timeout
- Filtering works smoothly

---

## Browser Compatibility Testing

Test on:
- [ ] Chrome
- [ ] Firefox
- [ ] Safari
- [ ] Edge

Expected: Same functionality across all browsers

---

## Accessibility Testing

#### Test 40: Keyboard Navigation
**Steps:**
1. Use Tab key to navigate through forms
2. Use Enter to submit forms
3. Use Escape if applicable

**Expected Result:**
- All interactive elements accessible via keyboard
- Logical tab order

#### Test 41: Form Labels
**Steps:**
1. Check that all form inputs have associated labels
2. Click on labels to focus inputs

**Expected Result:**
- Clicking label focuses corresponding input
- All inputs properly labeled

---

## Summary Checklist

- [ ] Employee Management: Add, View, Edit, Delete
- [ ] Leave Application: Submit, View
- [ ] Leave Management: Review, Approve, Reject
- [ ] Filtering: By Status, Employee, Leave Type
- [ ] Data Persistence: Across application restart
- [ ] Error Handling: Validation, Not Found
- [ ] UI/UX: Responsive, Accessible, Consistent
- [ ] Navigation: All links working
- [ ] Performance: Handles multiple records

---

## Test Data

### Sample Employees to Create
1. John Doe | IT | Software Engineer | john.doe@company.com
2. Jane Smith | HR | HR Manager | jane.smith@company.com
3. Mike Johnson | Finance | Accountant | mike.johnson@company.com
4. Sarah Williams | Sales | Sales Manager | sarah.williams@company.com
5. Robert Brown | IT | System Administrator | robert.brown@company.com

### Sample Leave Applications
1. John Doe | Casual Leave | 2026-12-15 to 2026-12-17 | Family vacation
2. Jane Smith | Sick Leave | 2026-12-18 to 2026-12-18 | Medical appointment
3. Mike Johnson | Earned Leave | 2026-12-20 to 2026-12-24 | Year-end vacation
4. Sarah Williams | Casual Leave | 2026-12-25 to 2026-12-25 | Personal reasons
5. Robert Brown | Sick Leave | 2026-12-21 to 2026-12-22 | Illness

---

## Success Criteria

A successful deployment means:
✓ All test cases pass
✓ No data loss
✓ Smooth user experience
✓ Proper error handling
✓ Database integrity maintained
✓ All validations work
✓ Responsive design functions correctly
✓ Navigation is intuitive
