@echo off
setlocal

if "%NGINX_HOME%"=="" set "NGINX_HOME=C:\nginx-1.28.0"
set "NGINX_EXE=%NGINX_HOME%\nginx.exe"

if not exist "%NGINX_EXE%" (
  echo nginx.exe was not found at %NGINX_EXE%
  echo Set NGINX_HOME or install nginx in the expected location.
  exit /b 1
)

echo Testing nginx configuration from %NGINX_HOME%
"%NGINX_EXE%" -t
exit /b %errorlevel%
