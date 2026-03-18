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
if errorlevel 1 (
  echo nginx is not running. Starting it instead.
  call nginx-start
  exit /b %errorlevel%
)

echo Reloading nginx from %NGINX_HOME%
"%NGINX_EXE%" -s reload
if errorlevel 1 exit /b %errorlevel%
echo nginx reloaded.
exit /b 0
