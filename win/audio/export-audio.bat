@echo off
setlocal

set "INPUT=%~1"
set "FORMAT=%~2"
set "OUTPUT=%~3"

if "%INPUT%"=="" (
  echo Usage: export-audio INPUT_FILE [FORMAT] [OUTPUT_FILE]
  echo Example: export-audio input.wav mp3
  exit /b 1
)

if not exist "%INPUT%" (
  echo Input file not found: %INPUT%
  exit /b 1
)

if "%FORMAT%"=="" set "FORMAT=mp3"

for %%I in ("%INPUT%") do (
  set "INPUT_NAME=%%~nI"
)

if not exist "exports" mkdir "exports"
if "%OUTPUT%"=="" set "OUTPUT=exports\%INPUT_NAME%.%FORMAT%"

if /I "%FORMAT%"=="mp3" (
  ffmpeg -y -i "%INPUT%" -vn -codec:a libmp3lame -b:a 320k "%OUTPUT%"
  exit /b %errorlevel%
)

if /I "%FORMAT%"=="wav" (
  ffmpeg -y -i "%INPUT%" -vn -codec:a pcm_s16le "%OUTPUT%"
  exit /b %errorlevel%
)

if /I "%FORMAT%"=="flac" (
  ffmpeg -y -i "%INPUT%" -vn -codec:a flac "%OUTPUT%"
  exit /b %errorlevel%
)

echo Unsupported format: %FORMAT%
echo Supported formats: mp3, wav, flac
exit /b 1
