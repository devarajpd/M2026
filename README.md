# Employee Leave Management System

A complete web-based Employee Leave Management System built with Java Spring Boot, Thymeleaf, and H2 Database.

## Features

### A. Employee Management
- **Add New Employee**: Create new employee records with all required details
- **View Employee List**: Display all employees in a table format
- **View Employee Details**: See complete information for individual employees
- **Edit Employee**: Update employee information
- **Delete Employee**: Remove employees (with constraint checks)

**Employee Details Captured:**
- Employee ID (Unique, Auto-generated)
- Employee Name
- Department
- Designation
- Email Address (Unique)

### B. Leave Application
Submit leave applications with the following information:
- Employee ID / Employee Name (dropdown selection)
- Leave Type: Casual Leave, Sick Leave, Earned Leave
- From Date and To Date
- Reason for Leave
- Application Date (auto-populated)
- Leave Status (auto-set to "Pending")

### C. Leave Application Management
Administrator/Manager interface features:
- **View All Applications**: See all leave applications in one place
- **View Individual Details**: Detailed view of each application
- **Approve Applications**: Accept pending applications with optional remarks
- **Reject Applications**: Decline pending applications with required remarks
- **Process Only Pending**: Prevents re-processing of approved/rejected applications
- **View Status**: Current status of each application (Pending, Approved, Rejected)

### D. Search and Filtering
- **Search by Employee**: Filter applications by employee ID
- **Filter by Status**: View applications by their status
- **Filter by Leave Type**: Filter applications by leave type
- **Combined Filters**: Use multiple filters simultaneously

## Project Structure

```
leave-management-system/
├── src/main/
│   ├── java/com/lms/
│   │   ├── LeaveManagementSystemApplication.java (Main App)
│   │   ├── entity/
│   │   │   ├── Employee.java
│   │   │   ├── LeaveApplication.java
│   │   │   ├── LeaveType.java
│   │   │   └── LeaveStatus.java
│   │   ├── repository/
│   │   │   ├── EmployeeRepository.java
│   │   │   └── LeaveApplicationRepository.java
│   │   ├── service/
│   │   │   ├── EmployeeService.java
│   │   │   └── LeaveApplicationService.java
│   │   └── controller/
│   │       ├── HomeController.java
│   │       ├── EmployeeController.java
│   │       └── LeaveApplicationController.java
│   └── resources/
│       ├── application.properties
│       └── templates/
│           ├── index.html
│           ├── layout.html
│           ├── employees/
│           │   ├── list.html
│           │   ├── add.html
│           │   ├── view.html
│           │   └── edit.html
│           └── leaves/
│               ├── apply.html
│               ├── list.html
│               ├── view.html
│               ├── manage.html
│               ├── manage-view.html
│               └── employee-leaves.html
├── pom.xml
└── README.md
```

## Technology Stack

- **Backend Framework**: Spring Boot 3.1.5
- **Language**: Java 17
- **Build Tool**: Maven
- **Template Engine**: Thymeleaf
- **Database**: H2 (In-memory relational database)
- **ORM**: Spring Data JPA with Hibernate
- **Frontend**: HTML5, CSS3

## Dependencies

```xml
- spring-boot-starter-web (Web server)
- spring-boot-starter-data-jpa (ORM)
- spring-boot-starter-thymeleaf (Template engine)
- spring-boot-starter-validation (Input validation)
- h2 (In-memory database)
- lombok (Code generation - optional)
```

## Installation & Setup

### Prerequisites
- Java 17 or higher
- Maven 3.6+
- Git

### Steps

1. **Clone/Navigate to the project directory**
   ```bash
   cd /var/www/myproject/M2026
   ```

2. **Build the project**
   ```bash
   mvn clean install
   ```

3. **Run the application**
   ```bash
   mvn spring-boot:run
   ```

4. **Access the application**
   - Open your browser and go to: `http://localhost:8080/lms/`

## Application Configuration

### Database Configuration (application.properties)
- **URL**: `jdbc:h2:mem:testdb`
- **Driver**: H2
- **Username**: `sa`
- **Password**: (empty)
- **DDL Mode**: `create-drop` (creates tables on startup, drops on shutdown)

### Server Configuration
- **Port**: 8080
- **Context Path**: `/lms`

### H2 Console (Optional)
- Access at: `http://localhost:8080/lms/h2-console`
- Use the same credentials as above

## User Interface

### Pages Overview

#### Home Page (`/`)
- Welcome screen with feature overview
- Quick navigation to main features
- Three main cards for Employee Management, Leave Applications, and Leave Management

#### Employee Management Pages
1. **Employee List** (`/employees`)
   - View all employees
   - Add, edit, view, delete operations
   - Quick action buttons

2. **Add Employee** (`/employees/add`)
   - Form to add new employee
   - Validation for all required fields
   - Unique email constraint

3. **View Employee** (`/employees/{id}`)
   - Display employee details
   - View employee's leave applications
   - Edit option

4. **Edit Employee** (`/employees/edit/{id}`)
   - Update employee information
   - Email uniqueness validation

#### Leave Application Pages
1. **Apply for Leave** (`/leaves/apply`)
   - Dropdown to select employee
   - Select leave type
   - Choose date range
   - Enter reason
   - Auto-submit with pending status

2. **View Applications** (`/leaves`)
   - List all leave applications
   - Quick view option
   - Status badges

3. **View Application Details** (`/leaves/{id}`)
   - Complete application details
   - Reason displayed
   - Manager remarks (if processed)
   - Application status

4. **Manage Applications** (`/leaves/manage`)
   - **Filtering Interface**:
     - Filter by Employee
     - Filter by Status (Pending, Approved, Rejected)
     - Filter by Leave Type
   - Table with all matching applications
   - Review button for each application

5. **Review Application** (`/leaves/manage/{id}`)
   - Detailed application view
   - **For Pending Applications**:
     - Approve button with optional remarks field
     - Reject button with required remarks field
   - Display rejection prevents re-processing

6. **Employee Leaves** (`/leaves/employee/{id}`)
   - View all leaves for specific employee
   - Employee information displayed
   - All applications listed

## API Endpoints

### Employee Management
- `GET /employees` - List all employees
- `GET /employees/add` - Show add form
- `POST /employees/add` - Add new employee
- `GET /employees/{id}` - View employee
- `GET /employees/edit/{id}` - Show edit form
- `POST /employees/edit/{id}` - Update employee
- `POST /employees/delete/{id}` - Delete employee

### Leave Applications
- `GET /leaves` - List all applications
- `GET /leaves/apply` - Show apply form
- `POST /leaves/apply` - Submit application
- `GET /leaves/{id}` - View application
- `GET /leaves/manage` - Manage applications with filters
- `GET /leaves/manage/{id}` - Review application
- `POST /leaves/approve/{id}` - Approve application
- `POST /leaves/reject/{id}` - Reject application
- `GET /leaves/employee/{id}` - View employee's leaves

## Entity Relationships

```
Employee (1) ---- (N) LeaveApplication
- One employee can have multiple leave applications
- Deleting an employee requires no associated leave applications
```

## Validations

### Employee
- Employee Name: Required, non-empty
- Department: Required, non-empty
- Designation: Required, non-empty
- Email: Required, valid email format, unique

### Leave Application
- Employee: Required
- Leave Type: Required
- From Date: Required
- To Date: Required (must be >= From Date)
- Reason: Required, non-empty

## Status Management

### Leave Application Status Flow
1. **PENDING** (Initial State)
   - Application just submitted
   - Only state where approval/rejection is allowed

2. **APPROVED**
   - Application approved by manager
   - Manager can add optional remarks
   - Cannot be re-processed

3. **REJECTED**
   - Application rejected by manager
   - Manager must provide rejection reason
   - Cannot be re-processed

## Error Handling

- **Employee Deletion**: Shows error if employee has leave applications
- **Duplicate Email**: Shows error when attempting to add/update with existing email
- **Invalid Data**: Form validation shows field-specific errors
- **Not Found**: Redirects to list page with error message

## Database Schema

### EMPLOYEES Table
```sql
CREATE TABLE employees (
  employee_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  employee_name VARCHAR(255) NOT NULL,
  department VARCHAR(255) NOT NULL,
  designation VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE
);
```

### LEAVE_APPLICATIONS Table
```sql
CREATE TABLE leave_applications (
  application_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  employee_id BIGINT NOT NULL,
  leave_type VARCHAR(50) NOT NULL,
  from_date DATE NOT NULL,
  to_date DATE NOT NULL,
  reason TEXT NOT NULL,
  application_date DATETIME NOT NULL,
  status VARCHAR(50) NOT NULL,
  remarks TEXT,
  processed_date DATETIME,
  FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
```

## Running the Application

### Development Mode
```bash
mvn spring-boot:run
```

### Production Build
```bash
mvn clean package
java -jar target/leave-management-system-1.0.0.jar
```

## Browser Compatibility
- Chrome (Latest)
- Firefox (Latest)
- Safari (Latest)
- Edge (Latest)

## Responsive Design
The application is fully responsive and works on:
- Desktop (1024px and above)
- Tablet (768px - 1023px)
- Mobile (Below 768px)

## Future Enhancements
- User authentication and authorization
- Role-based access control (Employee, Manager, Admin)
- Email notifications
- Leave balance tracking
- Reporting and analytics
- Mobile app
- Integration with calendar systems

## Troubleshooting

### Common Issues

1. **Port 8080 already in use**
   - Change port in `application.properties`: `server.port=8081`

2. **Database connection errors**
   - Ensure H2 is properly configured
   - Check `spring.datasource.url` setting

3. **Template not found errors**
   - Verify template files are in `src/main/resources/templates/`
   - Check Thymeleaf configuration

4. **Validation errors on submit**
   - Ensure all required fields are filled
   - Check email format and uniqueness

## Support

For issues or questions, please refer to:
- Spring Boot Documentation: https://spring.io/projects/spring-boot
- Thymeleaf Documentation: https://www.thymeleaf.org/
- H2 Database: http://h2database.com/

## License

This project is provided as-is for educational and demonstration purposes.

## Author

Leave Management System Development Team
December 2026
