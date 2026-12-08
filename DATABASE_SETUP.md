# Database Setup Guide

## Available Database Files

This project includes database schemas for multiple database systems:

1. **database-schema.sql** - MySQL/MariaDB schema with sample data
2. **database-schema-postgresql.sql** - PostgreSQL schema with sample data
3. **data.sql** - Sample data for H2 database (auto-loaded with Spring Boot)

---

## 🔄 Option 1: H2 Database (Default - In-Memory)

### Best For
- Development and testing
- Quick local testing
- No database setup required

### How to Use
1. The H2 database is **automatically configured** in Spring Boot
2. Sample data is **automatically loaded** on startup
3. Data persists while application is running
4. Data is **lost on application restart**

### Access H2 Console
1. Start application: `mvn spring-boot:run`
2. Open browser: `http://localhost:8080/lms/h2-console`
3. Settings:
   - **Driver Class:** org.h2.Driver
   - **JDBC URL:** jdbc:h2:mem:testdb
   - **User Name:** sa
   - **Password:** (leave empty)
4. Click "Connect"

### View H2 Database
```sql
-- View all employees
SELECT * FROM employees;

-- View all leave applications
SELECT * FROM leave_applications;

-- View pending applications
SELECT * FROM leave_applications WHERE status = 'PENDING';

-- View approved applications
SELECT * FROM leave_applications WHERE status = 'APPROVED';
```

---

## 🔄 Option 2: MySQL Setup

### Prerequisites
- MySQL 5.7+ or MySQL 8.0+
- MySQL Client or Workbench
- Root access

### Installation Steps

#### Step 1: Create Database
```bash
mysql -u root -p
```

Enter password, then run:
```sql
-- Create database
CREATE DATABASE leave_management_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Create user
CREATE USER 'lms_user'@'localhost' IDENTIFIED BY 'secure_password123';

-- Grant privileges
GRANT ALL PRIVILEGES ON leave_management_db.* TO 'lms_user'@'localhost';

-- Apply changes
FLUSH PRIVILEGES;

-- Exit
EXIT;
```

#### Step 2: Import Database Schema
```bash
# Using mysql command line
mysql -u lms_user -p leave_management_db < database-schema.sql

# Or using Workbench:
# 1. Open Workbench
# 2. File → Open SQL Script
# 3. Select database-schema.sql
# 4. Execute (Ctrl + Shift + Enter)
```

#### Step 3: Verify Installation
```bash
mysql -u lms_user -p leave_management_db -e "SELECT COUNT(*) as total_employees FROM employees;"
```

Expected output: `total_employees: 10`

#### Step 4: Update Spring Boot Configuration

Edit `src/main/resources/application.properties`:

```properties
# Remove or comment out H2 configuration
# spring.datasource.url=jdbc:h2:mem:testdb

# Add MySQL configuration
spring.datasource.url=jdbc:mysql://localhost:3306/leave_management_db
spring.datasource.username=lms_user
spring.datasource.password=secure_password123
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA/Hibernate Configuration
spring.jpa.database-platform=org.hibernate.dialect.MySQL8Dialect
spring.jpa.hibernate.ddl-auto=validate
spring.jpa.show-sql=false

# Data initialization (disable for existing database)
spring.sql.init.mode=never
```

#### Step 5: Add MySQL Dependency

Edit `pom.xml`, add after H2 dependency:

```xml
<!-- MySQL JDBC Driver -->
<dependency>
    <groupId>com.mysql</groupId>
    <artifactId>mysql-connector-java</artifactId>
    <version>8.0.33</version>
</dependency>
```

#### Step 6: Rebuild and Run
```bash
mvn clean install
mvn spring-boot:run
```

### MySQL Useful Commands

```sql
-- View all databases
SHOW DATABASES;

-- Use specific database
USE leave_management_db;

-- View all tables
SHOW TABLES;

-- View table structure
DESCRIBE employees;
DESCRIBE leave_applications;

-- View all employees
SELECT * FROM employees;

-- View all leave applications
SELECT * FROM leave_applications;

-- View employee leave summary
SELECT e.employee_name, 
       COUNT(CASE WHEN la.status = 'PENDING' THEN 1 END) as pending,
       COUNT(CASE WHEN la.status = 'APPROVED' THEN 1 END) as approved,
       COUNT(CASE WHEN la.status = 'REJECTED' THEN 1 END) as rejected
FROM employees e
LEFT JOIN leave_applications la ON e.employee_id = la.employee_id
GROUP BY e.employee_id, e.employee_name;

-- Backup database
mysqldump -u lms_user -p leave_management_db > backup.sql

-- Restore database
mysql -u lms_user -p leave_management_db < backup.sql
```

---

## 🔄 Option 3: PostgreSQL Setup

### Prerequisites
- PostgreSQL 10+
- psql client
- Superuser access

### Installation Steps

#### Step 1: Create Database and User
```bash
# Connect to PostgreSQL
psql -U postgres

# Create database
CREATE DATABASE leave_management_db WITH 
    ENCODING 'UTF8' 
    LC_COLLATE='C' 
    LC_CTYPE='C';

# Create user
CREATE USER lms_user WITH PASSWORD 'secure_password123';

# Grant privileges
GRANT ALL PRIVILEGES ON DATABASE leave_management_db TO lms_user;

# Connect to database
\c leave_management_db

# Grant schema privileges
GRANT ALL ON SCHEMA public TO lms_user;

# Exit
\q
```

#### Step 2: Import Database Schema
```bash
# Using psql
psql -U lms_user -d leave_management_db -f database-schema-postgresql.sql

# Or enter password when prompted:
# Password for user lms_user:
```

#### Step 3: Verify Installation
```bash
psql -U lms_user -d leave_management_db -c "SELECT COUNT(*) as total_employees FROM employees;"
```

Expected output: `total_employees: 10`

#### Step 4: Update Spring Boot Configuration

Edit `src/main/resources/application.properties`:

```properties
# Remove or comment out H2 configuration
# spring.datasource.url=jdbc:h2:mem:testdb

# Add PostgreSQL configuration
spring.datasource.url=jdbc:postgresql://localhost:5432/leave_management_db
spring.datasource.username=lms_user
spring.datasource.password=secure_password123
spring.datasource.driver-class-name=org.postgresql.Driver

# JPA/Hibernate Configuration
spring.jpa.database-platform=org.hibernate.dialect.PostgreSQL10Dialect
spring.jpa.hibernate.ddl-auto=validate
spring.jpa.show-sql=false

# Data initialization
spring.sql.init.mode=never
```

#### Step 5: Add PostgreSQL Dependency

Edit `pom.xml`:

```xml
<!-- PostgreSQL JDBC Driver -->
<dependency>
    <groupId>org.postgresql</groupId>
    <artifactId>postgresql</artifactId>
    <version>42.6.0</version>
</dependency>
```

#### Step 6: Rebuild and Run
```bash
mvn clean install
mvn spring-boot:run
```

### PostgreSQL Useful Commands

```bash
# Connect to database
psql -U lms_user -d leave_management_db

# List all databases
\l

# List all tables
\dt

# View table structure
\d employees
\d leave_applications

# View all employees (in psql)
SELECT * FROM employees;

# View all leave applications
SELECT * FROM leave_applications;

# Backup database
pg_dump -U lms_user leave_management_db > backup.sql

# Restore database
psql -U lms_user leave_management_db < backup.sql

# Exit
\q
```

---

## 🔄 Option 4: MariaDB Setup

### Prerequisites
- MariaDB 10.3+
- Root access

### Installation Steps

Similar to MySQL:

```bash
# Create database
mysql -u root -p
```

```sql
CREATE DATABASE leave_management_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE USER 'lms_user'@'localhost' IDENTIFIED BY 'secure_password123';
GRANT ALL PRIVILEGES ON leave_management_db.* TO 'lms_user'@'localhost';
FLUSH PRIVILEGES;
EXIT;
```

```bash
# Import schema
mysql -u lms_user -p leave_management_db < database-schema.sql
```

### Update application.properties
```properties
spring.datasource.url=jdbc:mariadb://localhost:3306/leave_management_db
spring.datasource.username=lms_user
spring.datasource.password=secure_password123
spring.datasource.driver-class-name=org.mariadb.jdbc.Driver

spring.jpa.database-platform=org.hibernate.dialect.MariaDB103Dialect
spring.jpa.hibernate.ddl-auto=validate
```

### Add MariaDB Dependency
```xml
<dependency>
    <groupId>org.mariadb.jdbc</groupId>
    <artifactId>mariadb-java-client</artifactId>
    <version>3.1.4</version>
</dependency>
```

---

## 📊 Database Comparison

| Feature | H2 | MySQL | PostgreSQL | MariaDB |
|---------|----|----|------------|---------|
| **Setup** | None | Medium | Medium | Medium |
| **Performance** | Good | Excellent | Excellent | Excellent |
| **Data Persistence** | No | Yes | Yes | Yes |
| **Production Ready** | No | Yes | Yes | Yes |
| **Free** | Yes | Yes | Yes | Yes |
| **Windows** | Easy | Easy | Easy | Easy |
| **Linux** | Easy | Easy | Easy | Easy |
| **Cloud** | - | Yes | Yes | Yes |

---

## 🔧 Database Migration

### From H2 to MySQL

1. **Export H2 Data** (using H2 Console):
```sql
SCRIPT TO 'backup.sql';
```

2. **Create MySQL Database**:
```sql
CREATE DATABASE leave_management_db CHARACTER SET utf8mb4;
CREATE USER 'lms_user'@'localhost' IDENTIFIED BY 'password';
GRANT ALL PRIVILEGES ON leave_management_db.* TO 'lms_user'@'localhost';
```

3. **Import Schema**:
```bash
mysql -u lms_user -p leave_management_db < database-schema.sql
```

4. **Update Configuration**:
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/leave_management_db
spring.datasource.username=lms_user
spring.datasource.password=password
```

---

## 🔄 Backup & Restore

### MySQL Backup
```bash
# Backup
mysqldump -u lms_user -p leave_management_db > backup_$(date +%Y%m%d).sql

# Restore
mysql -u lms_user -p leave_management_db < backup_20261208.sql
```

### PostgreSQL Backup
```bash
# Backup
pg_dump -U lms_user leave_management_db > backup_$(date +%Y%m%d).sql

# Restore
psql -U lms_user leave_management_db < backup_20261208.sql
```

---

## 🔐 Security Best Practices

### Database User Permissions (MySQL)
```sql
-- Minimal required permissions for application user
GRANT SELECT, INSERT, UPDATE, DELETE ON leave_management_db.* TO 'app_user'@'localhost';

-- For DDL operations (schema changes)
GRANT ALTER, CREATE, DROP ON leave_management_db.* TO 'admin_user'@'localhost';

-- Readonly user (for reporting)
GRANT SELECT ON leave_management_db.* TO 'report_user'@'localhost';
```

### Password Security
- Use strong passwords (12+ characters)
- Use different passwords for different environments (dev, staging, prod)
- Never commit passwords to source control
- Use environment variables for sensitive data

### Environment Variables (Spring Boot)
```bash
export DB_URL=jdbc:mysql://localhost:3306/leave_management_db
export DB_USERNAME=lms_user
export DB_PASSWORD=secure_password

mvn spring-boot:run
```

Update `application.properties`:
```properties
spring.datasource.url=${DB_URL}
spring.datasource.username=${DB_USERNAME}
spring.datasource.password=${DB_PASSWORD}
```

---

## 🆘 Troubleshooting

### "Connection refused" Error
```
Solution: Ensure database server is running
MySQL: sudo systemctl start mysql
PostgreSQL: sudo systemctl start postgresql
```

### "Access denied" Error
```
Solution: Check username, password, and permissions
mysql -u username -p -h localhost
```

### "Database not found" Error
```
Solution: Create database or check database name in connection URL
```

### "Data not loading" Error
```
Solution: Check if data.sql exists and spring.sql.init.mode is set correctly
For existing database: spring.sql.init.mode=never
```

### Performance Issues
```
Solution: Create indexes (already included in schema files)
Check slow query log
Optimize table: OPTIMIZE TABLE employees;
```

---

## 📋 Database Verification Checklist

- [ ] Database created successfully
- [ ] User account created with correct permissions
- [ ] Schema imported without errors
- [ ] 10 employees loaded
- [ ] 18 leave applications loaded
- [ ] Views created successfully
- [ ] Indexes created successfully
- [ ] Application connects without errors
- [ ] Data displays correctly in web interface
- [ ] Filtering and search works properly

---

## 📞 Support

For database-related issues:
1. Check database logs: `/var/log/mysql.log` or PostgreSQL logs
2. Test connection: `mysql -u user -p -h host`
3. Verify credentials in `application.properties`
4. Check firewall rules (port 3306 for MySQL, 5432 for PostgreSQL)
5. Ensure database service is running

---

**Version:** 1.0.0  
**Last Updated:** December 8, 2026  
**Status:** ✅ Complete
