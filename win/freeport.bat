@echo off
setlocal

set "PORT=%~1"

if "%PORT%"=="" (
  echo Usage: freeport PORT
  echo Example: freeport 3000
  exit /b 1
)

echo Checking port %PORT%...
call whoport %PORT%
echo.
echo Releasing port %PORT%...
call killport %PORT%
if errorlevel 1 exit /b %errorlevel%
echo Port %PORT% is now free or had no active owner.
exit /b 0
