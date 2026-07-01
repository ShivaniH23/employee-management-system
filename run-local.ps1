# EMS CORE Local Server Deployer Script
# This script automates downloading Tomcat 10.1, deploying the WAR file, and starting the local server.

$ErrorActionPreference = "Stop"

# Define paths
$TomcatVersion = "10.1.18"
$TomcatFolder = "tomcat-local"
$ZipFile = "$TomcatFolder/apache-tomcat-$TomcatVersion.zip"
$TargetExtractPath = "$TomcatFolder"
$TomcatHome = "$TomcatFolder/apache-tomcat-$TomcatVersion"
$WarSource = "target/employee-management-system.war"
$WarDestination = "$TomcatHome/webapps/employee-management-system.war"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "          EMS CORE Local Deployment Manager               " -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

# 1. Check if WAR file exists
if (-not (Test-Path $WarSource)) {
    Write-Host "[x] Error: Compiled WAR file not found at $WarSource." -ForegroundColor Red
    Write-Host "[-] Please build the project first by running: mvn clean package -DskipTests" -ForegroundColor Yellow
    Exit
}

# 2. Create local tomcat folder if not exists
if (-not (Test-Path $TomcatFolder)) {
    New-Item -ItemType Directory -Path $TomcatFolder | Out-Null
}

# 3. Download Tomcat if not present
if (-not (Test-Path $TomcatHome)) {
    Write-Host "[*] Tomcat 10.1 not found locally. Downloading Apache Tomcat $TomcatVersion..." -ForegroundColor Green
    $TomcatUrl = "https://archive.apache.org/dist/tomcat/tomcat-10/v$TomcatVersion/bin/apache-tomcat-$TomcatVersion-windows-x64.zip"
    
    # Download with progress bar hidden for speed
    $ProgressPreference = 'SilentlyContinue'
    Invoke-WebRequest -Uri $TomcatUrl -OutFile $ZipFile
    $ProgressPreference = 'Continue'
    
    Write-Host "[*] Extracting Tomcat archive..." -ForegroundColor Green
    Expand-Archive -Path $ZipFile -DestinationPath $TargetExtractPath
    
    # Clean up zip file
    Remove-Item $ZipFile -Force
    Write-Host "[+] Tomcat downloaded and extracted to $TomcatHome" -ForegroundColor Green
} else {
    Write-Host "[+] Tomcat $TomcatVersion is already installed locally." -ForegroundColor Green
}

# 4. Deploy the WAR file
Write-Host "[*] Deploying employee-management-system.war to Tomcat webapps..." -ForegroundColor Green
Copy-Item -Path $WarSource -Destination $WarDestination -Force
Write-Host "[+] Deployment completed successfully." -ForegroundColor Green

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "Starting Tomcat Local Server..." -ForegroundColor Yellow
Write-Host "Close the popup command window to stop the server." -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Cyan

# 5. Start Tomcat in a separate window
Start-Process -FilePath "$TomcatHome/bin/startup.bat" -WorkingDirectory "$TomcatHome/bin"

# 6. Success message
Write-Host "[*] Server starting up..." -ForegroundColor Green
Write-Host "[+] Access URL: http://localhost:8080/employee-management-system/" -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Cyan
