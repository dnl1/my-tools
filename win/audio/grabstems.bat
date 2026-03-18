@echo off
setlocal enabledelayedexpansion

set "URL=%~1"
set "MODEL=%~2"
set "OUTPUT_DIR=%~3"

if "%URL%"=="" (
  echo Usage: grabstems URL [MODEL] [OUTPUT_DIR]
  echo Example: grabstems "https://www.youtube.com/watch?v=EXAMPLE"
  exit /b 1
)

if "%MODEL%"=="" set "MODEL=htdemucs"
if "%OUTPUT_DIR%"=="" set "OUTPUT_DIR=stems"

for /f "delims=" %%F in ('dir /b /a-d /o-d "*.mp3" 2^>nul') do set "BEFORE_LATEST=%%F" & goto before_done
:before_done

call ytdlp "%URL%"
if errorlevel 1 exit /b %errorlevel%

set "DOWNLOADED="
for /f "delims=" %%F in ('dir /b /a-d /o-d "*.mp3" 2^>nul') do (
  if not defined DOWNLOADED (
    if /I not "%%F"=="!BEFORE_LATEST!" set "DOWNLOADED=%%F"
  )
)

if not defined DOWNLOADED (
  echo Could not determine the downloaded MP3 file.
  echo Run splitstems manually after downloading.
  exit /b 1
)

echo Downloaded file: !DOWNLOADED!
call splitstems "!DOWNLOADED!" "%MODEL%" "%OUTPUT_DIR%"
exit /b %errorlevel%
