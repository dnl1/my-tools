@echo off
setlocal enabledelayedexpansion
set "PORT=%~1"
set "FOUND=0"

if "%PORT%"=="" (
  echo Usage: killport PORT
  exit /b 1
)

for /f "tokens=5" %%a in ('netstat -ano ^| findstr :%PORT%') do (
  set "FOUND=1"
  echo Killing PID %%a on port %PORT%
  taskkill /PID %%a /F >nul 2>&1
)

if "!FOUND!"=="0" (
  echo No process found using port %PORT%.
  exit /b 0
)

echo Done.
exit /b 0
