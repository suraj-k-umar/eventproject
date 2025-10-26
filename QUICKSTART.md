# 🚀 Quick Start Guide - Event Management System

## ⚡ 5-Minute Setup

### Prerequisites Checklist
- [ ] JDK 11+ installed
- [ ] Maven 3.6+ installed
- [ ] MySQL 8.0+ installed
- [ ] Apache Tomcat 9/10 downloaded
- [ ] Git (optional)

---

## 🎯 Setup Steps

### **Option 1: Automated Setup (Recommended)**

#### Linux/Mac:
```bash
# Make setup script executable
chmod +x setup.sh

# Run setup
./setup.sh
```

#### Windows:
```batch
# Run setup script
setup.bat
```

---

### **Option 2: Manual Setup**

#### Step 1: Clone/Download Project
```bash
# If using Git
git clone <repository-url>
cd EventManagementSystem

# Or download and extract ZIP
```

#### Step 2: Create Database
```bash
# Login to MySQL
mysql -u root -p

# Run the schema file
source database/schema.sql

# Or directly
mysql -u root -p < database/schema.sql
```

#### Step 3: Configure Database Connection
Open `src/main/java/com/event/dao/DBConnection.java`

Update these lines:
```java
private static final String USER = "root";
private static final String PASSWORD = "your_mysql_password";
```

#### Step 4: Build Project
```bash
# Clean and build
mvn clean install

# This creates: target/EventManagementSystem.war
```

#### Step 5: Deploy to Tomcat
```bash
# Copy WAR file
cp target/EventManagementSystem.war $CATALINA_HOME/webapps/

# Start Tomcat
$CATALINA_HOME/bin/startup.sh    # Linux/Mac
$CATALINA_HOME/bin/startup.bat   # Windows
```

#### Step 6: Access Application
Open browser: `http://localhost:8080/EventManagementSystem/`

---

## 🔑 Default Credentials

### Admin Access
- **Email**: admin@event.com
- **Password**: admin123

### Sample Organizer
- **Email**: raj@events.com
- **Password**: raj123

### Sample User
- **Email**: vikram@gmail.com
- **Password**: vikram123

---

## 📁 Project Structure Overview

```
EventManagementSystem/
├── database/schema.sql          # Database setup
├── src/main/java/               # Backend Java code
├── src/main/webapp/             # Frontend JSP/CSS
├── pom.xml                      # Maven config
└── README.md                    # Documentation
```

---

## ✅ Verification Steps

### 1. Check Database
```sql
mysql -u root -p
USE event_management_system;
SHOW TABLES;
SELECT COUNT(*) FROM users;
```
Expected output: 3 tables, 7 users

### 2. Check Build
```bash
ls -l target/EventManagementSystem.war
```
File should exist and be ~10-15MB

### 3. Check Deployment
```bash
ls -l $CATALINA_HOME/webapps/EventManagementSystem/
```
Directory should exist with WAR contents

### 4. Check Application
```bash
curl http://localhost:8080/EventManagementSystem/
```
Should return HTML content

---

## 🐛 Common Issues

### Issue 1: Port 8080 Already in Use
**Solution**: Change Tomcat port
```bash
# Edit server.xml
nano $CATALINA_HOME/conf/server.xml

# Change line:
<Connector port="8080" ...
# To:
<Connector port="8081" ...
```

### Issue 2: Database Connection Failed
**Solution**: Check credentials
```bash
# Test MySQL connection
mysql -u root -p -e "SHOW DATABASES;"

# Update DBConnection.java with correct password
```

### Issue 3: ClassNotFoundException
**Solution**: Rebuild project
```bash
mvn clean install -U
```

### Issue 4: 404 Error
**Solution**: Check deployment
```bash
# Remove old deployment
rm -rf $CATALINA_HOME/webapps/EventManagementSystem*

# Redeploy
cp target/EventManagementSystem.war $CATALINA_HOME/webapps/

# Restart Tomcat
$CATALINA_HOME/bin/shutdown.sh
$CATALINA_HOME/bin/startup.sh
```

---

## 🧪 Test the Application

### Test 1: Register New User
1. Go to http://localhost:8080/EventManagementSystem/
2. Click "Register"
3. Fill form and submit
4. Login with new credentials

### Test 2: Create Event (as Organizer)
1. Register as organizer
2. Login
3. Click "Create Event"
4. Fill event details
5. Submit

### Test 3: Book Event (as Attendee)
1. Register as attendee
2. Login
3. Browse events
4. Click "View Details"
5. Book tickets

### Test 4: Admin Functions
1. Login as admin
2. View all users
3. Approve organizer
4. View statistics

---

## 📊 Sample Data

The database includes:
- **1 Admin** user
- **3 Organizers**
- **3 Attendees**
- **8 Sample Events** (Music, Sports, Tech, etc.)
- **8 Sample Bookings**

---

## 🔧 Development Mode

### Run with IDE (Eclipse)
1. Import as Maven project
2. Right-click project → Run As → Maven Build
3. Goals: `clean install`
4. Run on Server → Apache Tomcat

### Run with IDE (IntelliJ)
1. Open project
2. Maven → Lifecycle → clean → install
3. Run → Edit Configurations → Tomcat Server
4. Deploy artifact and run

---

## 📝 Next Steps

After successful setup:

1. ✅ **Customize**: Modify colors, logos, text
2. ✅ **Add Features**: Email notifications, QR codes
3. ✅ **Security**: Implement password hashing
4. ✅ **Testing**: Write JUnit tests
5. ✅ **Deploy**: Move to production server

---

## 📞 Support

### View Logs
```bash
# Tomcat logs
tail -f $CATALINA_HOME/logs/catalina.out

# Application logs
tail -f $CATALINA_HOME/logs/localhost.*.log
```

### Database Queries
```sql
-- Check all users
SELECT * FROM users;

-- Check all events
SELECT * FROM events;

-- Check bookings
SELECT * FROM registrations;

-- Revenue report
SELECT SUM(total_amount) FROM registrations;
```

---

## 🎉 Success Checklist

- [ ] Database created with sample data
- [ ] Application builds without errors
- [ ] WAR file deployed to Tomcat
- [ ] Can access home page
- [ ] Can login as admin
- [ ] Can register new user
- [ ] Can create event as organizer
- [ ] Can book event as attendee
- [ ] All dashboards working
- [ ] Search functionality working

---

## 📚 Additional Resources

- **Full Documentation**: README.md
- **Deployment Guide**: DEPLOYMENT_GUIDE.md
- **Database Schema**: database/schema.sql
- **Tomcat Docs**: https://tomcat.apache.org/tomcat-9.0-doc/
- **Maven Guide**: https://maven.apache.org/guides/

---

## ⏱️ Estimated Time

- **Download & Install Prerequisites**: 30 minutes
- **Project Setup**: 5 minutes
- **Database Configuration**: 5 minutes
- **Build & Deploy**: 5 minutes
- **Testing**: 10 minutes

**Total**: ~1 hour (first time)

---

Happy Coding! 🚀