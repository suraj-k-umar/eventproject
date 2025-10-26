# 🚀 Event Management System - Complete Deployment Guide

## Prerequisites

### Required Software:
1. **JDK 11 or higher** - [Download](https://www.oracle.com/java/technologies/downloads/)
2. **Apache Tomcat 9 or 10** - [Download](https://tomcat.apache.org/download-10.cgi)
3. **MySQL Server 8.0** - [Download](https://dev.mysql.com/downloads/mysql/)
4. **Maven 3.6+** - [Download](https://maven.apache.org/download.cgi)
5. **IDE (Optional)** - Eclipse/IntelliJ IDEA/NetBeans

---

## Step 1: Database Setup

### 1.1 Start MySQL Server
```bash
# Windows
net start MySQL80

# Linux/Mac
sudo systemctl start mysql
```

### 1.2 Create Database
```bash
mysql -u root -p
```

Execute the SQL script:
```sql
CREATE DATABASE event_management_system;
USE event_management_system;

-- Copy all SQL from the database schema provided earlier
-- (Users, Events, Registrations tables)
```

### 1.3 Update Database Credentials
Open `DBConnection.java` and update:
```java
private static final String USER = "root";
private static final String PASSWORD = "your_mysql_password";
```

---

## Step 2: Project Setup

### 2.1 Create Project Directory
```bash
mkdir EventManagementSystem
cd EventManagementSystem
```

### 2.2 Create Maven Project Structure
```
EventManagementSystem/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/event/
│       │       ├── dao/
│       │       ├── model/
│       │       └── servlet/
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml
│           ├── css/
│           ├── js/
│           ├── images/
│           └── *.jsp files
└── pom.xml
```

### 2.3 Copy All Files
- Copy all Java files to respective packages
- Copy all JSP files to `webapp/`
- Copy CSS to `webapp/css/`
- Copy `web.xml` to `webapp/WEB-INF/`
- Copy `pom.xml` to project root

---

## Step 3: Build Project

### 3.1 Using Maven Command Line
```bash
cd EventManagementSystem
mvn clean install
```

This will create `EventManagementSystem.war` in `target/` directory.

### 3.2 Using IDE
- **Eclipse**: Right-click project → Run As → Maven Build → Goals: `clean install`
- **IntelliJ**: Maven → Lifecycle → clean → install

---

## Step 4: Deploy to Tomcat

### Method 1: Manual Deployment
```bash
# Copy WAR file to Tomcat
cp target/EventManagementSystem.war /path/to/tomcat/webapps/

# Start Tomcat
cd /path/to/tomcat/bin
./startup.sh  # Linux/Mac
startup.bat   # Windows
```

### Method 2: Tomcat Manager
1. Access: `http://localhost:8080/manager`
2. Login with Tomcat credentials
3. Upload WAR file under "WAR file to deploy"
4. Click "Deploy"

### Method 3: IDE Integration
**Eclipse:**
- Window → Preferences → Server → Runtime Environments
- Add → Apache Tomcat
- Right-click project → Run As → Run on Server

---

## Step 5: Access Application

### URLs:
- **Home Page**: `http://localhost:8080/EventManagementSystem/`
- **Login**: `http://localhost:8080/EventManagementSystem/login.jsp`
- **Register**: `http://localhost:8080/EventManagementSystem/register.jsp`

### Default Admin Credentials:
- **Email**: admin@event.com
- **Password**: admin123

---

## Step 6: Testing the Application

### Test User Flows:

#### 1. **Admin Flow**
- Login as admin
- View all users and events
- Approve/block organizers
- Delete events
- View revenue statistics

#### 2. **Organizer Flow**
- Register as organizer
- Wait for admin approval (or manually set status to 'active' in DB)
- Create events
- View registrations
- Edit/delete events

#### 3. **Attendee Flow**
- Register as attendee
- Browse events
- Search events
- Book tickets
- View bookings

---

## Common Issues & Solutions

### Issue 1: Port Already in Use
```bash
# Change Tomcat port in server.xml
<Connector port="8081" protocol="HTTP/1.1"/>
```

### Issue 2: MySQL Connection Failed
- Check MySQL service is running
- Verify credentials in `DBConnection.java`
- Check firewall settings

### Issue 3: 404 Error
- Ensure WAR deployed successfully
- Check Tomcat logs: `tomcat/logs/catalina.out`
- Verify context path

### Issue 4: ClassNotFoundException
```bash
# Rebuild project
mvn clean install -U
```

### Issue 5: JSP Compilation Error
- Clear Tomcat work directory: `tomcat/work/`
- Restart Tomcat

---

## Production Deployment Tips

### 1. Security Enhancements
```java
// Use password hashing (BCrypt)
import org.mindrot.jbcrypt.BCrypt;

String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
boolean isMatch = BCrypt.checkpw(inputPassword, hashedPassword);
```

### 2. Database Connection Pooling
```xml
<!-- Add to pom.xml -->
<dependency>
    <groupId>com.zaxxer</groupId>
    <artifactId>HikariCP</artifactId>
    <version>5.0.1</version>
</dependency>
```

### 3. Environment Variables
```java
// Use environment variables for sensitive data
String dbPassword = System.getenv("DB_PASSWORD");
```

### 4. HTTPS Setup
Configure SSL certificate in Tomcat `server.xml`

### 5. Database Backup
```bash
# Automated backup script
mysqldump -u root -p event_management_system > backup_$(date +%Y%m%d).sql
```

---

## Performance Optimization

1. **Enable GZIP Compression** in Tomcat
2. **Use CDN** for static resources
3. **Implement Caching** (Redis/Memcached)
4. **Database Indexing**:
```sql
CREATE INDEX idx_event_date ON events(event_date);
CREATE INDEX idx_user_email ON users(email);
```

5. **Connection Pooling**

---

## Monitoring & Logs

### Tomcat Logs Location:
- **Linux/Mac**: `/opt/tomcat/logs/`
- **Windows**: `C:\Program Files\Apache Tomcat\logs\`

### Important Log Files:
- `catalina.out` - Server logs
- `localhost.log` - Application logs
- `access.log` - HTTP requests

---

## Advanced Features (Optional)

### 1. Email Notifications
```xml
<!-- Add JavaMail dependency -->
<dependency>
    <groupId>javax.mail</groupId>
    <artifactId>mail</artifactId>
    <version>1.5.0-b01</version>
</dependency>
```

### 2. QR Code Generation
```xml
<!-- Add ZXing dependency -->
<dependency>
    <groupId>com.google.zxing</groupId>
    <artifactId>core</artifactId>
    <version>3.5.1</version>
</dependency>
```

### 3. Payment Integration
- Razorpay/PayPal API integration

### 4. File Upload (Event Banners)
```java
@MultipartConfig
public class EventServlet extends HttpServlet {
    // Handle file uploads
}
```

---

## Support & Troubleshooting

### Debug Mode:
```bash
# Run Tomcat in debug mode
catalina.sh jpda start
```

### Check Application Status:
```bash
curl http://localhost:8080/EventManagementSystem/
```

### Database Connection Test:
```bash
mysql -u root -p -e "USE event_management_system; SELECT COUNT(*) FROM users;"
```

---

## 📞 Quick Reference Commands

```bash
# Build
mvn clean install

# Deploy
cp target/*.war $CATALINA_HOME/webapps/

# Start Tomcat
$CATALINA_HOME/bin/startup.sh

# Stop Tomcat
$CATALINA_HOME/bin/shutdown.sh

# View Logs
tail -f $CATALINA_HOME/logs/catalina.out

# Backup Database
mysqldump -u root -p event_management_system > backup.sql
```

---

## ✅ Deployment Checklist

- [ ] JDK installed and JAVA_HOME set
- [ ] MySQL server running
- [ ] Database created and tables initialized
- [ ] Maven build successful
- [ ] Tomcat configured
- [ ] WAR file deployed
- [ ] Application accessible
- [ ] Admin login working
- [ ] User registration working
- [ ] Event creation working
- [ ] Booking system working

---

## 🎉 Success!

Your Event Management System is now live! 

Access it at: `http://localhost:8080/EventManagementSystem/`