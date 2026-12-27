@echo off
setlocal
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
	echo Project dependencies are not installed yet.
	echo Run setup.bat first, then run this file again.
	pause
	exit /b 1
)
if not exist "frontend\node_modules\vite\bin\vite.js" (
	echo Frontend dependencies are not installed yet.
	echo Run setup.bat first, then run this file again.
	pause
	exit /b 1
)
start "Crop Residue Backend" cmd /k call "%~dp0run_backend.bat"
start "Crop Residue Frontend" cmd /k call "%~dp0run_frontend.bat"
start "" http://127.0.0.1:5173
