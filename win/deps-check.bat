@echo off
setlocal

call :check winget winget
call :check yt-dlp yt-dlp
call :check ffmpeg ffmpeg
call :check ffprobe ffprobe
call :check python python
call :check demucs demucs
call :check nginx nginx
call :check nssm nssm

exit /b 0

:check
where %~2 >nul 2>&1
if errorlevel 1 (
  echo [MISSING] %~1
) else (
  echo [OK] %~1
)
exit /b 0
