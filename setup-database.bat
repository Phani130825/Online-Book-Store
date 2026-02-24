@echo off
setlocal enabledelayedexpansion

echo ================================================
echo   Database Setup for Online Bookstore
echo ================================================
echo.
echo MySQL Server 9.0 detected!
echo.

set /p username="Enter MySQL username (default: root): "
if "%username%"=="" set username=root

echo.
echo Enter your MySQL password:
set "psCommand=powershell -Command "$pword = read-host 'Password' -AsSecureString ; ^
    $BSTR=[System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($pword); ^
    [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($BSTR)""
for /f "usebackq delims=" %%p in (`%psCommand%`) do set password=%%p

echo.
echo Creating database 'bookstore_db'...
echo.

"C:\Program Files\MySQL\MySQL Server 9.0\bin\mysql.exe" -u %username% -p%password% -e "CREATE DATABASE IF NOT EXISTS bookstore_db;" 2>nul

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ================================================
    echo   SUCCESS! Database created!
    echo ================================================
    echo.
    echo Database 'bookstore_db' is ready.
    echo.
    echo IMPORTANT: Update your credentials in:
    echo   src\main\resources\application.properties
    echo.
    echo Change these lines:
    echo   spring.datasource.username=%username%
    echo   spring.datasource.password=YOUR_PASSWORD
    echo.
) else (
    echo.
    echo ================================================
    echo   ERROR: Could not create database!
    echo ================================================
    echo.
    echo Please try one of these alternatives:
    echo.
    echo 1. Use MySQL Workbench:
    echo    - Open MySQL Workbench
    echo    - Connect to your server
    echo    - Run: CREATE DATABASE bookstore_db;
    echo.
    echo 2. Use MySQL Command Line Client from Start Menu
    echo    - Enter your password
    echo    - Run: CREATE DATABASE bookstore_db;
    echo.
)

echo.
pause
