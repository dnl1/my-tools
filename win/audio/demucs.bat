@echo off
setlocal

where demucs >nul 2>&1
if not errorlevel 1 (
  demucs %*
  exit /b %errorlevel%
)

where python >nul 2>&1
if not errorlevel 1 (
  python -m demucs %*
  exit /b %errorlevel%
)

where py >nul 2>&1
if not errorlevel 1 (
  py -m demucs %*
  exit /b %errorlevel%
)

echo demucs was not found in PATH.
echo Run install-deps.bat or install demucs manually.
exit /b 1
