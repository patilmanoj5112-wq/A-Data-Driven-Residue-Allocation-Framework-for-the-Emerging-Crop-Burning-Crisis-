@echo off
setlocal
cd /d "%~dp0"
where python >nul 2>&1 || (echo Python is required.& exit /b 1)
where node >nul 2>&1 || (echo Node.js is required.& exit /b 1)
where npm >nul 2>&1 || (echo npm is required.& exit /b 1)
if exist ".venv\Scripts\python.exe" (
	".venv\Scripts\python.exe" --version >nul 2>&1
	if errorlevel 1 (
		echo Existing virtual environment is unusable; preserving it as a backup.
		ren ".venv" ".venv-stale-%RANDOM%"
		if errorlevel 1 goto setup_failed
	)
)
if not exist ".venv\Scripts\python.exe" (
	python -m venv .venv
	if errorlevel 1 goto setup_failed
)
call .venv\Scripts\activate.bat
if errorlevel 1 goto setup_failed
python -m pip install --upgrade pip
if errorlevel 1 goto setup_failed
python -m pip install -r requirements.txt
if errorlevel 1 goto setup_failed
cd frontend
call npm install
if errorlevel 1 goto setup_failed
call npm run build
if errorlevel 1 goto setup_failed
cd ..
python scripts\train_all.py
if errorlevel 1 goto setup_failed
python -m pytest tests -q
if errorlevel 1 goto setup_failed
pause
exit /b 0

:setup_failed
echo Setup failed. Review the error above, fix the reported issue, then run setup.bat again.
pause
exit /b 1
