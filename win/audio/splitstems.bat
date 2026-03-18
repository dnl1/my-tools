@echo off
setlocal

set "INPUT=%~1"
set "MODEL=%~2"
set "OUTPUT_DIR=%~3"

if "%INPUT%"=="" (
  echo Usage: splitstems INPUT_FILE [MODEL] [OUTPUT_DIR]
  echo Example: splitstems song.mp3 htdemucs stems
  exit /b 1
)

if not exist "%INPUT%" (
  echo Input file not found: %INPUT%
  exit /b 1
)

if "%MODEL%"=="" set "MODEL=htdemucs"
if "%OUTPUT_DIR%"=="" set "OUTPUT_DIR=stems"

if not exist "%OUTPUT_DIR%" mkdir "%OUTPUT_DIR%"

echo Splitting stems for %INPUT%
echo Model: %MODEL%
echo Output: %OUTPUT_DIR%

call demucs -n "%MODEL%" --out "%OUTPUT_DIR%" "%INPUT%"
exit /b %errorlevel%
