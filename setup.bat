@echo off
REM ============================================
REM Event Management System - Windows Setup Script
REM ============================================

echo ========================================
echo Event Management System - Automated Setup
echo ========================================
echo.

REM Step 1: Check Java
echo Step 1: Checking Java installation...
java -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Java is not installed!
    echo Please install JDK 11 or higher from: https://www.oracle.com/java/technologies/downloads/
    pause
    exit /b 1
) else (
    echo [OK] Java is installed
)

REM Step 2: Check Maven
echo.
echo Step 2: Checking Maven installation...
mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Maven is not installed!
    echo Please install Maven from: https://maven.apache.org/download.cgi
    pause
    exit /b 1
) else (
    echo [OK] Maven is installed
)

REM Step 3: Check MySQL
echo.
echo Step 3: Checking MySQL installation...
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] MySQL is not installed!
    echo Please install MySQL from: https://dev.mysql.com/downloads/mysql/
    pause
    exit /b 1
) else (
    echo [OK] MySQL is installed
)

REM Step 4: Database Setup
echo.
echo Step 4: Setting up database...
set /p MYSQL_USER="Enter MySQL username (default: root): "
if "%MYSQL_USER%"=="" set MYSQL_USER=root

echo Executing database schema...
mysql -u %MYSQL_USER% -p < database\schema.sql
if %errorlevel% neq 0 (
    echo [ERROR] Failed to create database!
    pause
    exit /b 1
) else (
    echo [OK] Database created successfully!
)

REM Step 5: Build Project
echo.
echo Step 5: Building project...
call mvn clean install
if %errorlevel% neq 0 (
    echo [ERROR] Build failed!
    pause
    exit /b 1
) else (
    echo [OK] Project built successfully!
)

REM Step 6: Deployment Info
echo.
echo Step 6: Deployment...
if defined CATALINA_HOME (
    echo [OK] Tomcat found at: %CATALINA_HOME%
    echo.
    set /p DEPLOY="Deploy to Tomcat now? (Y/N): "
    if /i "%DEPLOY%"=="Y" (
        copy target\EventManagementSystem.war "%CATALINA_HOME%\webapps\"
        echo [OK] WAR file copied to Tomcat
        echo.
        echo Starting Tomcat...
        call "%CATALINA_HOME%\bin\startup.bat"
    )
) else (
    echo [WARNING] CATALINA_HOME not set
    echo To deploy manually:
    echo 1. Copy target\EventManagementSystem.war to Tomcat webapps folder
    echo 2. Start Tomcat
)

REM Summary
echo.
echo ========================================
echo Setup Complete!
echo ========================================
echo Database: event_management_system
echo Admin Login: admin@event.com / admin123
echo Access URL: http://localhost:8080/EventManagementSystem/
echo.
echo For detailed instructions, check DEPLOYMENT_GUIDE.md
echo ========================================
pause