@echo off
echo ============================================================
echo  AI Placement Intelligence Agent — Windows Startup Script
echo ============================================================

if not exist jd_files mkdir jd_files

echo [1/3] Verifying Ollama local service...
curl -s http://localhost:11434/api/tags > nul
if %errorlevel% neq 0 (
    echo Ollama service is not running on http://localhost:11434.
    echo Please open the Ollama application before running this script.
    pause
    exit /b 1
)
echo      Ollama is online.

echo [2/3] Starting FastAPI backend on http://localhost:8000...
start "FastAPI Backend" cmd /k "venv\Scripts\python.exe main.py"

echo [3/3] Starting React + Vite frontend...
start "React Frontend" cmd /k "cd /d ui && npm run dev"

echo ============================================================
echo  Portal startup initiated!
echo     - React UI: check the Vite URL shown in its terminal.
echo     - API: http://localhost:8000
echo     - API docs: http://localhost:8000/docs
echo ============================================================
pause
