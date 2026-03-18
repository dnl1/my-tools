@echo off
setlocal enabledelayedexpansion

set "INPUT=%~1"
set "OUTPUT=%~2"

if "%INPUT%"=="" (
  echo Usage: karaoke INPUT_FILE [OUTPUT_FILE]
  echo Example: karaoke song.mp3
  exit /b 1
)

if not exist "%INPUT%" (
  echo Input file not found: %INPUT%
  exit /b 1
)

for %%I in ("%INPUT%") do (
  set "NAME=%%~nI"
)

set "STEMS_DIR=stems"
call splitstems "%INPUT%" htdemucs "%STEMS_DIR%"
if errorlevel 1 exit /b %errorlevel%

set "INSTRUMENTAL=%STEMS_DIR%\htdemucs\%NAME%\no_vocals.wav"
if not exist "!INSTRUMENTAL!" set "INSTRUMENTAL=%STEMS_DIR%\htdemucs\%NAME%\other.wav"

if not exist "!INSTRUMENTAL!" (
  echo Could not find an instrumental stem for %INPUT%.
  exit /b 1
)

if "%OUTPUT%"=="" set "OUTPUT=exports\%NAME%-karaoke.mp3"
if not exist "exports" mkdir "exports"

call export-audio "!INSTRUMENTAL!" mp3 "%OUTPUT%"
exit /b %errorlevel%
