@echo off
echo ================================================
echo   Online Bookstore Application Launcher
echo ================================================
echo.

REM Check if Maven is installed
where mvn >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    echo Maven found! Building and running application...
    echo.
    mvn clean spring-boot:run
) else (
    REM Check if Maven Wrapper exists
    if exist mvnw.cmd (
        echo Using Maven Wrapper...
        echo.
        .\mvnw.cmd clean spring-boot:run
    ) else (
        echo ERROR: Maven is not installed and Maven Wrapper not found!
        echo.
        echo Please:
        echo 1. Install Maven from https://maven.apache.org/download.cgi
        echo    OR
        echo 2. Run install-maven-wrapper.bat first
        echo    OR
        echo 3. Use an IDE like IntelliJ IDEA or Eclipse
        echo.
        pause
        exit /b 1
    )
)
