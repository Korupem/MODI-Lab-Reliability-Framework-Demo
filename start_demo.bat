@echo off
setlocal
chcp 65001 >nul
cd /d "%~dp0"
set AUTH_DISABLED=true
set SEED_SAMPLES=true
set PYTHONUTF8=1
if not exist "python\python.exe" (
  echo [ERROR] Bundled Python not found.
  pause
  exit /b 1
)
echo Starting 可靠性框架 Chinese demo on http://127.0.0.1:8000 ...
echo Close this window to stop the server.
start "" cmd /c "timeout /t 4 >nul & start http://127.0.0.1:8000"
"python\python.exe" -m uvicorn backend.main:app --host 127.0.0.1 --port 8000
pause
