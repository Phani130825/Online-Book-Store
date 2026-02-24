# Maven Environment Setup Script
# Run this as Administrator

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "   Maven Environment Variable Setup" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

$mavenHome = "C:\apache-maven-3.9.9"

# Verify Maven directory exists
if (-Not (Test-Path $mavenHome)) {
    Write-Host "ERROR: Maven not found at $mavenHome" -ForegroundColor Red
    Write-Host "Please verify the installation path." -ForegroundColor Red
    pause
    exit 1
}

Write-Host "Maven found at: $mavenHome" -ForegroundColor Green
Write-Host ""

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-Not $isAdmin) {
    Write-Host "WARNING: Not running as Administrator!" -ForegroundColor Yellow
    Write-Host "This script needs administrator privileges to set system environment variables." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Please:" -ForegroundColor Yellow
    Write-Host "1. Close this window" -ForegroundColor Yellow
    Write-Host "2. Right-click on PowerShell" -ForegroundColor Yellow
    Write-Host "3. Select 'Run as Administrator'" -ForegroundColor Yellow
    Write-Host "4. Run this script again" -ForegroundColor Yellow
    Write-Host ""
    pause
    exit 1
}

Write-Host "Setting up environment variables..." -ForegroundColor Cyan
Write-Host ""

try {
    # Set MAVEN_HOME system environment variable
    [System.Environment]::SetEnvironmentVariable("MAVEN_HOME", $mavenHome, [System.EnvironmentVariableTarget]::Machine)
    Write-Host "[OK] MAVEN_HOME set to: $mavenHome" -ForegroundColor Green
    
    # Get current PATH
    $currentPath = [System.Environment]::GetEnvironmentVariable("Path", [System.EnvironmentVariableTarget]::Machine)
    
    # Check if Maven bin is already in PATH
    $mavenBin = "$mavenHome\bin"
    if ($currentPath -notlike "*$mavenBin*") {
        # Add Maven bin to PATH
        $newPath = "$currentPath;$mavenBin"
        [System.Environment]::SetEnvironmentVariable("Path", $newPath, [System.EnvironmentVariableTarget]::Machine)
        Write-Host "[OK] Added to PATH: $mavenBin" -ForegroundColor Green
    }
    else {
        Write-Host "[OK] Maven bin already in PATH" -ForegroundColor Green
    }
    
    Write-Host ""
    Write-Host "================================================" -ForegroundColor Green
    Write-Host "   SUCCESS! Maven configured successfully!" -ForegroundColor Green
    Write-Host "================================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "IMPORTANT: You must restart PowerShell/CMD for changes to take effect!" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "After restarting, verify with:" -ForegroundColor Cyan
    Write-Host "  mvn -version" -ForegroundColor White
    Write-Host ""
    
}
catch {
    Write-Host ""
    Write-Host "ERROR: Failed to set environment variables" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    Write-Host ""
    Write-Host "Please try the manual setup method instead." -ForegroundColor Yellow
    Write-Host ""
}

pause
