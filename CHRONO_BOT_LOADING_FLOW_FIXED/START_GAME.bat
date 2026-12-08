@echo off
setlocal
cd /d "%~dp0"
if not exist "index.html" (
  echo ERROR: index.html is missing.
  pause
  exit /b 1
)
if not exist "assets\chrono_intro.mp4" (
  echo ERROR: assets folder is incomplete. Re-extract the entire ZIP.
  pause
  exit /b 1
)
start "" "%~dp0index.html"
endlocal
