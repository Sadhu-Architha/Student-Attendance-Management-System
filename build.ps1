
$ErrorActionPreference = "Stop"

# 1. Project directory
$ProjectRoot = $PSScriptRoot

# 2. Tomcat installation
$TomcatHome = $env:TOMCAT_HOME

if ([string]::IsNullOrWhiteSpace($TomcatHome)) {
    $TomcatHome = "C:\Users\sadhu\Downloads\apache-tomcat\apache-tomcat-10.1.63"
}

if (!(Test-Path $TomcatHome)) {
    throw "Tomcat installation not found: $TomcatHome"
}

# 3. Servlet API
$ServletJar = Join-Path $TomcatHome "lib\servlet-api.jar"

if (!(Test-Path $ServletJar)) {
    throw "servlet-api.jar not found: $ServletJar"
}

# 4. MySQL JDBC driver
$MySQLJar = Join-Path $ProjectRoot "lib\mysql-connector-j.jar"

if (!(Test-Path $MySQLJar)) {
    throw "MySQL Connector/J not found: $MySQLJar"
}

# 5. Project directories
$SourceFolder = Join-Path $ProjectRoot "src"
$WebFolder = Join-Path $ProjectRoot "web"

$ClassesFolder = Join-Path $WebFolder "WEB-INF\classes"
$WebLibFolder = Join-Path $WebFolder "WEB-INF\lib"
$BuildFolder = Join-Path $ProjectRoot "build"

# 6. Check source directory
if (!(Test-Path $SourceFolder)) {
    throw "Source folder not found: $SourceFolder"
}

# 7. Create required directories
New-Item -ItemType Directory -Force -Path $ClassesFolder | Out-Null
New-Item -ItemType Directory -Force -Path $WebLibFolder | Out-Null
New-Item -ItemType Directory -Force -Path $BuildFolder | Out-Null

# 8. Find Java files
$JavaFiles = @(
    Get-ChildItem -Path $SourceFolder -Recurse -Filter "*.java"
)

if ($JavaFiles.Count -eq 0) {
    throw "No Java source files found."
}

# 9. Clean previous compiled classes
Write-Host "Cleaning old compiled classes..." -ForegroundColor Cyan

Get-ChildItem -Path $ClassesFolder -Force |
    Remove-Item -Recurse -Force

# 10. Copy MySQL driver
Write-Host "Copying MySQL Connector/J..." -ForegroundColor Cyan

Copy-Item -Path $MySQLJar `
    -Destination (Join-Path $WebLibFolder "mysql-connector-j.jar") `
    -Force

# 11. Compile Java files
Write-Host "Compiling Java source files..." -ForegroundColor Cyan

$JavaFilePaths = @(
    $JavaFiles | ForEach-Object { $_.FullName }
)

$ClassPath = "$ServletJar;$MySQLJar"

& javac -encoding UTF-8 `
    -cp $ClassPath `
    -d $ClassesFolder `
    $JavaFilePaths

if ($LASTEXITCODE -ne 0) {
    throw "Java compilation failed. Check the errors above."
}

Write-Host "Java compilation successful!" -ForegroundColor Green

# 12. Create WAR
$WarFile = Join-Path $BuildFolder "StudentAttendanceSystem.war"

if (Test-Path $WarFile) {
    Remove-Item $WarFile -Force
}

Write-Host "Creating WAR file..." -ForegroundColor Cyan

Push-Location $WebFolder

try {
    & jar -cvf $WarFile .

    if ($LASTEXITCODE -ne 0) {
        throw "WAR packaging failed."
    }
}
finally {
    Pop-Location
}

# 13. Verify WAR
if (!(Test-Path $WarFile)) {
    throw "WAR file was not created."
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "BUILD COMPLETED SUCCESSFULLY!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green

Write-Host "Project: $ProjectRoot"
Write-Host "Tomcat: $TomcatHome"
Write-Host "WAR file: $WarFile"
Write-Host "MySQL driver packaged successfully."
