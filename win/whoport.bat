@echo off
set PORT=%1

if "%PORT%"=="" (
  echo Usage: whoport PORT
  exit /b
)

netstat -ano | findstr :%PORT%