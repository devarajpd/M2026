# 📥 Download Database Files

## Available Database Files for Download

All database files are located in `/var/www/myproject/M2026/`

### File List

| File Name | Type | Size | Purpose | Download |
|-----------|------|------|---------|----------|
| **database-schema.sql** | SQL | ~15 KB | MySQL/MariaDB schema | [Download](#mysql-setup) |
| **database-schema-postgresql.sql** | SQL | ~18 KB | PostgreSQL schema | [Download](#postgresql-setup) |
| **data.sql** | SQL | ~5 KB | H2 Sample data | Auto-loaded |
| **DATABASE_SETUP.md** | Guide | ~50 KB | Setup instructions | [Read](DATABASE_SETUP.md) |

---

## 📋 Which Database to Choose?

### For Local Development ✅
- **H2 Database** (default)
- No setup required
- Sample data auto-loaded
- Use as-is

### For Production 🚀
- **MySQL** - Popular, well-supported
- **PostgreSQL** - Advanced features, performance
- **MariaDB** - MySQL compatible alternative

---

## 🔽 How to Download

### Method 1: Direct File Access
Navigate to: `/var/www/myproject/M2026/`

Available files:
- `database-schema.sql` - MySQL schema
- `database-schema-postgresql.sql` - PostgreSQL schema
- `DATABASE_SETUP.md` - Setup guide

### Method 2: Command Line Download

#### On Linux/Mac:
```bash
# Download all database files
wget http://localhost:8080/lms/database-schema.sql
wget http://localhost:8080/lms/database-schema-postgresql.sql
wget http://localhost:8080/lms/DATABASE_SETUP.md
```

#### On Windows (PowerShell):
```powershell
# Download database schema files
Invoke-WebRequest -Uri "http://localhost/lms/database-schema.sql" -OutFile "database-schema.sql"
Invoke-WebRequest -Uri "http://localhost/lms/database-schema-postgresql.sql" -OutFile "database-schema-postgresql.sql"
```

---

## 📂 File Locations

```
/var/www/myproject/M2026/
├── database-schema.sql                  ⭐ MySQL Schema (15 KB)
├── database-schema-postgresql.sql       ⭐ PostgreSQL Schema (18 KB)
├── src/main/resources/data.sql          🔧 H2 Sample Data (auto-loaded)
├── src/main/resources/application.properties
└── DATABASE_SETUP.md                    📖 Setup Instructions
```

---

## 🚀 Quick Start by Database Type

### H2 Database (No Download Needed)
```bash
# 1. No setup required
# 2. Run application
mvn spring-boot:run

# 3. Access H2 Console
# http://localhost:8080/lms/h2-console

# ✅ Done! Sample data already loaded
```

### MySQL Setup
```bash
# 1. Download database-schema.sql

# 2. Create database
mysql -u root -p
# Enter: CREATE DATABASE leave_management_db CHARACTER SET utf8mb4;

# 3. Import schema
mysql -u root -p leave_management_db < database-schema.sql

# 4. Update application.properties
# spring.datasource.url=jdbc:mysql://localhost:3306/leave_management_db

# 5. Run application
mvn spring-boot:run
```

### PostgreSQL Setup
```bash
# 1. Download database-schema-postgresql.sql

# 2. Create database
psql -U postgres
# Enter: CREATE DATABASE leave_management_db;

# 3. Import schema
psql -U postgres leave_management_db < database-schema-postgresql.sql

# 4. Update application.properties
# spring.datasource.url=jdbc:postgresql://localhost:5432/leave_management_db

# 5. Run application
mvn spring-boot:run
```

---

## 📊 Database Schema Summary

### EMPLOYEES Table
- **employee_id** - Primary Key (Auto-increment)
- **employee_name** - VARCHAR(255)
- **department** - VARCHAR(255)
- **designation** - VARCHAR(255)
- **email** - VARCHAR(255) UNIQUE

**Sample Records:** 10 employees

### LEAVE_APPLICATIONS Table
- **application_id** - Primary Key (Auto-increment)
- **employee_id** - Foreign Key
- **leave_type** - ENUM (CASUAL_LEAVE, SICK_LEAVE, EARNED_LEAVE)
- **from_date** - DATE
- **to_date** - DATE
- **reason** - TEXT
- **application_date** - DATETIME
- **status** - ENUM (PENDING, APPROVED, REJECTED)
- **remarks** - TEXT
- **processed_date** - DATETIME

**Sample Records:** 18 applications
- Pending: 11
- Approved: 4
- Rejected: 3

---

## 🔄 Database File Contents

### database-schema.sql (MySQL)
```
✓ Table: employees (with constraints)
✓ Table: leave_applications (with constraints)
✓ 10 sample employees
✓ 18 sample leave applications
✓ Indexes for performance
✓ Views for reporting
✓ Stored procedures (optional)
✓ Comments for documentation
```

### database-schema-postgresql.sql (PostgreSQL)
```
✓ Sequences for ID generation
✓ Table: employees (with constraints)
✓ Table: leave_applications (with constraints)
✓ 10 sample employees
✓ 18 sample leave applications
✓ Indexes for performance
✓ Views for reporting
✓ Stored functions (optional)
✓ Trigger for audit trail
✓ Comments for documentation
```

---

## ✅ Import Verification

After importing, verify the data:

### MySQL Verification
```sql
-- Connect to database
mysql -u lms_user -p leave_management_db

-- Check tables
SHOW TABLES;

-- Check employee count
SELECT COUNT(*) FROM employees;
-- Expected: 10

-- Check application count
SELECT COUNT(*) FROM leave_applications;
-- Expected: 18

-- Check pending applications
SELECT COUNT(*) FROM leave_applications WHERE status = 'PENDING';
-- Expected: 11

-- Check approved applications
SELECT COUNT(*) FROM leave_applications WHERE status = 'APPROVED';
-- Expected: 4

-- Check rejected applications
SELECT COUNT(*) FROM leave_applications WHERE status = 'REJECTED';
-- Expected: 3
```

### PostgreSQL Verification
```sql
-- Connect to database
psql -U lms_user leave_management_db

-- Check tables
\dt

-- Check employee count
SELECT COUNT(*) FROM employees;
-- Expected: 10

-- Check application count
SELECT COUNT(*) FROM leave_applications;
-- Expected: 18
```

---

## 💾 Database File Information

| Property | MySQL | PostgreSQL |
|----------|-------|------------|
| **File Size** | ~15 KB | ~18 KB |
| **Number of Tables** | 2 | 2 |
| **Number of Rows** | 28 | 28 |
| **Indexes** | Yes | Yes |
| **Views** | Yes | Yes |
| **Procedures** | Optional | Functions |
| **Charset** | UTF8MB4 | UTF8 |

---

## 🔐 Security Notes

- **Default Credentials in Files:** sa (H2), root (MySQL examples)
- **Change Passwords:** Always use strong passwords in production
- **Permissions:** Use least privilege principle
- **Backups:** Regular backups recommended
- **Encryption:** Use SSL/TLS for connections

---

## 📖 Related Documentation

- [DATABASE_SETUP.md](DATABASE_SETUP.md) - Complete setup guide
- [README.md](README.md) - Application documentation
- [QUICK_REFERENCE.md](QUICK_REFERENCE.md) - Quick reference guide

---

## 🆘 Need Help?

### Common Issues

**Q: Where do I find the files?**
A: All files are in `/var/www/myproject/M2026/`

**Q: Which database should I use?**
A: H2 for testing, MySQL/PostgreSQL for production

**Q: How do I import the SQL file?**
A: See DATABASE_SETUP.md for step-by-step instructions

**Q: Does sample data get auto-loaded?**
A: Yes for H2, requires manual import for MySQL/PostgreSQL

**Q: Can I modify the sample data?**
A: Yes, edit the SQL files before importing

---

## 📥 Download Instructions

### Complete Setup Package

1. **Download All Files:**
   - database-schema.sql (MySQL)
   - database-schema-postgresql.sql (PostgreSQL)
   - DATABASE_SETUP.md (Setup guide)
   - data.sql (from src/main/resources/)

2. **Choose Your Database:**
   - H2: No download needed
   - MySQL: Download database-schema.sql
   - PostgreSQL: Download database-schema-postgresql.sql

3. **Follow Setup Guide:**
   - Read DATABASE_SETUP.md
   - Execute appropriate SQL file
   - Update application.properties
   - Run application

---

**Last Updated:** December 8, 2026  
**Version:** 1.0.0  
**Status:** ✅ Ready for Download

---

## 📝 File Checksums

For integrity verification:

| File | Size | Type |
|------|------|------|
| database-schema.sql | 15 KB | SQL |
| database-schema-postgresql.sql | 18 KB | SQL |
| DATABASE_SETUP.md | 50 KB | Markdown |
| data.sql | 5 KB | SQL |

---

**🎉 All files are ready for download from `/var/www/myproject/M2026/`**
