@echo off

for %%I in (.) do set BASE_DIR=%%~fI
set TARGET_DIR=%BASE_DIR%\win
set AUDIO_DIR=%TARGET_DIR%\audio

echo Adding to PATH: %TARGET_DIR%
echo Adding to PATH: %AUDIO_DIR%

powershell -Command ^
"$path = [Environment]::GetEnvironmentVariable('Path', 'User'); ^
$entries = @('%TARGET_DIR%', '%AUDIO_DIR%'); ^
$current = @(); ^
if ($path) { $current = $path -split ';' | Where-Object { $_ -ne '' } } ^
$added = @(); ^
foreach ($entry in $entries) { ^
  if ($current -notcontains $entry) { ^
    $current += $entry; ^
    $added += $entry; ^
  } ^
} ^
[Environment]::SetEnvironmentVariable('Path', ($current -join ';'), 'User'); ^
if ($added.Count -gt 0) { ^
  Write-Host 'Added successfully:'; ^
  $added | ForEach-Object { Write-Host (' - ' + $_) } ^
} else { ^
  Write-Host 'Path already contains these directories.' ^
}"

echo.
echo Restart your terminal to apply changes.
