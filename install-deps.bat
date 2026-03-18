@echo off
setlocal

set "PYTHON_CMD="

where winget >nul 2>&1
if errorlevel 1 (
  echo winget was not found on this machine.
  echo Please install App Installer from Microsoft Store or install the dependencies manually.
  exit /b 1
)

echo Checking and installing required dependencies...
echo.

where python >nul 2>&1
if errorlevel 1 (
  where py >nul 2>&1
  if errorlevel 1 (
    echo Installing Python...
    winget install --id Python.Python.3.13 -e --accept-package-agreements --accept-source-agreements
    if errorlevel 1 (
      echo Python installation failed.
      exit /b 1
    )
    where python >nul 2>&1
    if not errorlevel 1 set "PYTHON_CMD=python"
  ) else (
    echo Python launcher is already available in PATH.
    set "PYTHON_CMD=py"
  )
) else (
  echo Python is already available in PATH.
  set "PYTHON_CMD=python"
)

echo.

where yt-dlp >nul 2>&1
if errorlevel 1 (
  echo Installing yt-dlp...
  winget install --id yt-dlp.yt-dlp -e --accept-package-agreements --accept-source-agreements
  if errorlevel 1 (
    echo yt-dlp installation failed.
    exit /b 1
  )
) else (
  echo yt-dlp is already available in PATH.
)

echo.

where ffmpeg >nul 2>&1
if errorlevel 1 (
  echo Installing ffmpeg...
  winget install --id Gyan.FFmpeg -e --accept-package-agreements --accept-source-agreements
  if errorlevel 1 (
    echo ffmpeg installation failed.
    exit /b 1
  )
) else (
  echo ffmpeg is already available in PATH.
)

echo.
where demucs >nul 2>&1
if errorlevel 1 (
  if not "%PYTHON_CMD%"=="" (
    echo Installing demucs with pip...
    %PYTHON_CMD% -m pip install --upgrade pip
    if errorlevel 1 (
      echo Failed to upgrade pip.
      exit /b 1
    )
    %PYTHON_CMD% -m pip install demucs
    if errorlevel 1 (
      echo demucs installation failed.
      exit /b 1
    )
  ) else (
    echo Python was not found after installation attempt. Skipping demucs.
    exit /b 1
  )
) else (
  echo demucs is already available in PATH.
)

echo.
echo Dependency installation finished.
echo Restart your terminal if newly installed commands are not available yet.
