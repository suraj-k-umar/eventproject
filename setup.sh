#!/bin/bash

# ============================================
# Event Management System - Setup Script
# ============================================

echo "🎪 Event Management System - Automated Setup"
echo "============================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Step 1: Check Java Installation
echo "📌 Step 1: Checking Java installation..."
if command -v java &> /dev/null; then
    JAVA_VERSION=$(java -version 2>&1 | awk -F '"' '/version/ {print $2}')
    echo -e "${GREEN}✓ Java is installed: $JAVA_VERSION${NC}"
else
    echo -e "${RED}✗ Java is not installed!${NC}"
    echo "Please install JDK 11 or higher from: https://www.oracle.com/java/technologies/downloads/"
    exit 1
fi

# Step 2: Check Maven Installation
echo ""
echo "📌 Step 2: Checking Maven installation..."
if command -v mvn &> /dev/null; then
    MVN_VERSION=$(mvn -version | head -n 1)
    echo -e "${GREEN}✓ Maven is installed: $MVN_VERSION${NC}"
else
    echo -e "${RED}✗ Maven is not installed!${NC}"
    echo "Please install Maven from: https://maven.apache.org/download.cgi"
    exit 1
fi

# Step 3: Check MySQL Installation
echo ""
echo "📌 Step 3: Checking MySQL installation..."
if command -v mysql &> /dev/null; then
    echo -e "${GREEN}✓ MySQL is installed${NC}"
else
    echo -e "${RED}✗ MySQL is not installed!${NC}"
    echo "Please install MySQL from: https://dev.mysql.com/downloads/mysql/"
    exit 1
fi

# Step 4: Create Database
echo ""
echo "📌 Step 4: Setting up database..."
echo -e "${YELLOW}Please enter your MySQL root password:${NC}"
read -s MYSQL_PASSWORD

echo "Creating database and tables..."
mysql -u root -p$MYSQL_PASSWORD < database/schema.sql

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Database created successfully!${NC}"
else
    echo -e "${RED}✗ Failed to create database!${NC}"
    exit 1
fi

# Step 5: Update Database Credentials
echo ""
echo "📌 Step 5: Updating database credentials..."
DB_FILE="src/main/java/com/event/dao/DBConnection.java"

if [ -f "$DB_FILE" ]; then
    # Backup original file
    cp $DB_FILE ${DB_FILE}.bak
    
    # Update password (simple sed replacement - may need adjustment)
    echo -e "${YELLOW}Please update the password in: $DB_FILE${NC}"
    echo "Change 'your_password' to your actual MySQL password"
else
    echo -e "${RED}✗ DBConnection.java not found!${NC}"
fi

# Step 6: Build Project
echo ""
echo "📌 Step 6: Building project with Maven..."
mvn clean install

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✓ Project built successfully!${NC}"
    echo "WAR file created at: target/EventManagementSystem.war"
else
    echo -e "${RED}✗ Build failed!${NC}"
    exit 1
fi

# Step 7: Check Tomcat
echo ""
echo "📌 Step 7: Checking Tomcat installation..."
if [ -z "$CATALINA_HOME" ]; then
    echo -e "${YELLOW}⚠ CATALINA_HOME is not set${NC}"
    echo "Please set CATALINA_HOME environment variable pointing to your Tomcat installation"
    echo "Example: export CATALINA_HOME=/path/to/tomcat"
else
    echo -e "${GREEN}✓ Tomcat found at: $CATALINA_HOME${NC}"
    
    # Ask if user wants to deploy
    echo ""
    echo "Do you want to deploy to Tomcat now? (y/n)"
    read -r DEPLOY_CHOICE
    
    if [ "$DEPLOY_CHOICE" = "y" ] || [ "$DEPLOY_CHOICE" = "Y" ]; then
        echo "Deploying to Tomcat..."
        cp target/EventManagementSystem.war $CATALINA_HOME/webapps/
        
        if [ $? -eq 0 ]; then
            echo -e "${GREEN}✓ Deployed successfully!${NC}"
            echo "Starting Tomcat..."
            $CATALINA_HOME/bin/startup.sh
            echo ""
            echo -e "${GREEN}🎉 Setup Complete!${NC}"
            echo "Access the application at: http://localhost:8080/EventManagementSystem/"
        else
            echo -e "${RED}✗ Deployment failed!${NC}"
        fi
    else
        echo "To deploy manually, copy the WAR file to Tomcat webapps directory:"
        echo "cp target/EventManagementSystem.war \$CATALINA_HOME/webapps/"
    fi
fi

# Summary
echo ""
echo "============================================="
echo "📝 Setup Summary"
echo "============================================="
echo "Database: event_management_system"
echo "Default Admin: admin@event.com / admin123"
echo "Access URL: http://localhost:8080/EventManagementSystem/"
echo ""
echo "For more information, check README.md and DEPLOYMENT_GUIDE.md"
echo "============================================="