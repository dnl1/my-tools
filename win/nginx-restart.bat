@echo off
setlocal

call nginx-stop
if errorlevel 1 exit /b %errorlevel%
call nginx-start
exit /b %errorlevel%
