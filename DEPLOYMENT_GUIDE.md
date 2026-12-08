# Deployment Guide - Employee Leave Management System

## Deployment Options

### Option 1: Local Development Deployment

#### Prerequisites
- Java Development Kit (JDK) 17 or higher
- Maven 3.6 or higher
- Git (optional)

#### Installation Steps

1. **Navigate to project directory**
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
   - Open browser and navigate to: `http://localhost:8080/lms/`

#### Stopping the Application
- Press `Ctrl+C` in the terminal

---

### Option 2: JAR File Deployment

#### Build JAR File
```bash
cd /var/www/myproject/M2026
mvn clean package
```

This creates `target/leave-management-system-1.0.0.jar`

#### Run JAR File
```bash
java -jar target/leave-management-system-1.0.0.jar
```

#### Run JAR with Custom Port
```bash
java -Dserver.port=8888 -jar target/leave-management-system-1.0.0.jar
```

#### Run JAR with Custom Context Path
```bash
java -Dserver.servlet.context-path=/lms -jar target/leave-management-system-1.0.0.jar
```

---

### Option 3: Docker Deployment

#### Create Dockerfile
```dockerfile
FROM openjdk:17-jdk-slim

WORKDIR /app

COPY target/leave-management-system-1.0.0.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java","-jar","app.jar"]
```

#### Build Docker Image
```bash
docker build -t leave-management-system:1.0.0 .
```

#### Run Docker Container
```bash
docker run -p 8080:8080 leave-management-system:1.0.0
```

#### Run with Environment Variables
```bash
docker run -p 8080:8080 \
  -e SERVER_PORT=8080 \
  -e SERVER_SERVLET_CONTEXT_PATH=/lms \
  leave-management-system:1.0.0
```

---

### Option 4: Cloud Deployment

#### Deploy to Heroku

1. **Install Heroku CLI**
   ```bash
   # macOS
   brew tap heroku/brew && brew install heroku
   
   # Ubuntu/Linux
   curl https://cli-assets.heroku.com/install-ubuntu.sh | sh
   ```

2. **Login to Heroku**
   ```bash
   heroku login
   ```

3. **Create Heroku App**
   ```bash
   heroku create leave-management-system
   ```

4. **Add Java Buildpack**
   ```bash
   heroku buildpacks:set heroku/java
   ```

5. **Deploy Application**
   ```bash
   git push heroku main
   ```

6. **View Application**
   ```bash
   heroku open
   ```

#### Deploy to AWS Elastic Beanstalk

1. **Install AWS CLI and EB CLI**
   ```bash
   pip install awsebcli --upgrade --user
   ```

2. **Initialize EB Application**
   ```bash
   eb init -p java-17 leave-management-system
   ```

3. **Create Environment and Deploy**
   ```bash
   eb create leave-management-system-env
   eb deploy
   ```

4. **Open Application**
   ```bash
   eb open
   ```

#### Deploy to Azure App Service

1. **Build JAR file**
   ```bash
   mvn clean package
   ```

2. **Create Azure App Service**
   ```bash
   az appservice plan create --name lms-plan --resource-group myResourceGroup --sku B1 --is-linux
   az webapp create --resource-group myResourceGroup --plan lms-plan --name lms-app --runtime "JAVA|17-java17"
   ```

3. **Deploy JAR**
   ```bash
   az webapp up --name lms-app --resource-group myResourceGroup
   ```

---

## Production Configuration

### Update application.properties for Production

```properties
# Server Configuration
server.port=8080
server.servlet.context-path=/lms

# Database Configuration (Use external database)
spring.datasource.url=jdbc:mysql://localhost:3306/leave_management_db
spring.datasource.username=root
spring.datasource.password=your_password
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA/Hibernate Configuration
spring.jpa.database-platform=org.hibernate.dialect.MySQL8Dialect
spring.jpa.hibernate.ddl-auto=validate
spring.jpa.show-sql=false

# Logging
logging.level.root=WARN
logging.level.com.lms=INFO
logging.file.name=logs/application.log
logging.file.max-size=10MB
logging.file.max-history=30

# SSL Configuration (optional)
server.ssl.key-store=classpath:keystore.p12
server.ssl.key-store-password=your_password
server.ssl.key-store-type=PKCS12

# Thymeleaf Configuration
spring.thymeleaf.cache=true
spring.thymeleaf.check-template-location=true

# Application Name
spring.application.name=Leave Management System
```

---

## Database Deployment

### Using MySQL Instead of H2

1. **Add MySQL Dependency to pom.xml**
   ```xml
   <dependency>
       <groupId>com.mysql</groupId>
       <artifactId>mysql-connector-java</artifactId>
       <version>8.0.33</version>
   </dependency>
   ```

2. **Create Database**
   ```sql
   CREATE DATABASE leave_management_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

3. **Create Database User**
   ```sql
   CREATE USER 'lms_user'@'localhost' IDENTIFIED BY 'secure_password';
   GRANT ALL PRIVILEGES ON leave_management_db.* TO 'lms_user'@'localhost';
   FLUSH PRIVILEGES;
   ```

4. **Update application.properties**
   ```properties
   spring.datasource.url=jdbc:mysql://localhost:3306/leave_management_db
   spring.datasource.username=lms_user
   spring.datasource.password=secure_password
   spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
   spring.jpa.database-platform=org.hibernate.dialect.MySQL8Dialect
   spring.jpa.hibernate.ddl-auto=update
   ```

---

## Performance Optimization

### 1. Enable Caching
```properties
spring.cache.type=simple
```

### 2. Database Connection Pool
```properties
spring.datasource.hikari.maximum-pool-size=20
spring.datasource.hikari.minimum-idle=5
spring.datasource.hikari.connection-timeout=20000
```

### 3. Enable Compression
```properties
server.compression.enabled=true
server.compression.min-response-size=1024
```

### 4. Session Timeout
```properties
server.servlet.session.timeout=30m
```

---

## Security Configuration (Production)

### 1. Add Spring Security
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-security</artifactId>
</dependency>
```

### 2. Enable HTTPS
```properties
server.ssl.enabled=true
server.ssl.key-store-type=PKCS12
server.ssl.key-store=classpath:keystore.p12
server.ssl.key-store-password=your_password
```

### 3. Set Security Headers
```properties
server.servlet.session.cookie.secure=true
server.servlet.session.cookie.http-only=true
server.servlet.session.cookie.same-site=strict
```

---

## Monitoring & Logging

### Enable Actuator Endpoints
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-actuator</artifactId>
</dependency>
```

### Configure Logging
```properties
logging.level.root=WARN
logging.level.com.lms=INFO
logging.pattern.console=%d{yyyy-MM-dd HH:mm:ss} - %msg%n
logging.file.name=logs/application.log
logging.file.max-size=10MB
logging.file.max-history=30
```

### Access Monitoring
- Health: `http://localhost:8080/lms/actuator/health`
- Metrics: `http://localhost:8080/lms/actuator/metrics`

---

## Backup & Recovery

### Database Backup (MySQL)
```bash
mysqldump -u lms_user -p leave_management_db > backup.sql
```

### Database Restore
```bash
mysql -u lms_user -p leave_management_db < backup.sql
```

### Application Backup
```bash
# Backup entire application directory
tar -czf leave-management-system-backup.tar.gz /var/www/myproject/M2026/
```

---

## Scaling Strategies

### Horizontal Scaling
1. Deploy multiple instances behind a load balancer
2. Use external database (MySQL/PostgreSQL)
3. Configure session persistence

### Load Balancer Configuration (Nginx)
```nginx
upstream lms_backend {
    server localhost:8080;
    server localhost:8081;
    server localhost:8082;
}

server {
    listen 80;
    server_name leave-management.example.com;

    location / {
        proxy_pass http://lms_backend;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

---

## Troubleshooting

### Application Won't Start
```bash
# Check if port is in use
lsof -i :8080

# Kill process on port 8080
kill -9 <PID>
```

### Database Connection Issues
```bash
# Check database connection
mysql -u lms_user -p -e "SELECT 1;"
```

### High Memory Usage
```bash
# Run with custom memory settings
java -Xmx512m -Xms256m -jar leave-management-system-1.0.0.jar
```

### Logs Location
- Local: `logs/application.log`
- Docker: `docker logs <container_id>`
- Cloud: Respective cloud provider's logging service

---

## Maintenance

### Regular Tasks
- **Weekly**: Check application logs for errors
- **Monthly**: Backup database
- **Quarterly**: Update dependencies
- **Annually**: Security audit

### Database Maintenance (MySQL)
```sql
-- Optimize tables
OPTIMIZE TABLE employees;
OPTIMIZE TABLE leave_applications;

-- Check table integrity
CHECK TABLE employees;
CHECK TABLE leave_applications;
```

### Clean Old Logs
```bash
# Keep logs for last 30 days
find logs/ -name "*.log" -mtime +30 -delete
```

---

## Upgrade Guide

### Minor Version Upgrade (1.0.0 → 1.0.1)
1. Build new JAR file
2. Stop current application
3. Backup database
4. Replace JAR file
5. Start new application

### Major Version Upgrade (1.0.0 → 2.0.0)
1. Test in staging environment first
2. Backup database
3. Update dependencies
4. Run database migrations if needed
5. Deploy to production during low-traffic period

---

## Support & Assistance

For issues during deployment:
1. Check application logs
2. Verify database connectivity
3. Ensure Java version compatibility (17+)
4. Review Spring Boot documentation
5. Contact support team if issues persist

---

## Deployment Checklist

- [ ] Java 17+ installed
- [ ] Maven installed and configured
- [ ] Source code cloned/downloaded
- [ ] pom.xml dependencies resolved
- [ ] application.properties configured
- [ ] Database prepared and accessible
- [ ] Application built successfully
- [ ] Application started without errors
- [ ] Web interface accessible
- [ ] All features tested
- [ ] Logs monitoring configured
- [ ] Backup strategy in place
- [ ] Documentation updated
- [ ] Team trained on deployment

---

Last Updated: December 2026
