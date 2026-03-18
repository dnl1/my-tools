@echo off
setlocal

set "INPUT=%~1"

if "%INPUT%"=="" (
  echo Usage: audio-info INPUT_FILE
  echo Example: audio-info song.mp3
  exit /b 1
)

if not exist "%INPUT%" (
  echo Input file not found: %INPUT%
  exit /b 1
)

ffprobe -v error -show_entries format^=filename,format_name,duration,bit_rate -show_entries stream^=codec_name,codec_type,sample_rate,channels -of default^=noprint_wrappers=1 "%INPUT%"
exit /b %errorlevel%
