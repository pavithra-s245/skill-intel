@echo off
title Skill Intel - Career Intelligence System
cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo [ERROR] Virtual environment not found. Please see README.md for setup instructions.
    pause
    exit /b 1
)

if not exist "ml\model_artifact.joblib" (
    echo [Skill Intel] Training Machine Learning career model...
    ".venv\Scripts\python.exe" ml\train_model.py
)

echo [Skill Intel] Starting Flask server at http://127.0.0.1:5000 ...
start "" http://127.0.0.1:5000
".venv\Scripts\python.exe" app.py
pause
