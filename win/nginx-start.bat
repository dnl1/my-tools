@echo off
setlocal

if "%NGINX_HOME%"=="" set "NGINX_HOME=C:\nginx-1.28.0"
set "NGINX_EXE=%NGINX_HOME%\nginx.exe"

if not exist "%NGINX_EXE%" (
  echo nginx.exe was not found at %NGINX_EXE%
  echo Set NGINX_HOME or install nginx in the expected location.
  exit /b 1
)

tasklist /FI "IMAGENAME eq nginx.exe" 2>nul | find /I "nginx.exe" >nul
if not errorlevel 1 (
  echo nginx is already running.
  exit /b 0
)

echo Starting nginx from %NGINX_HOME%
start "" "%NGINX_EXE%"
exit /b 0
