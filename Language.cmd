@echo off
powershell.exe -NoProfile -STA -ExecutionPolicy Bypass -File "%~dp0Install.ps1" -SelectLanguage
if errorlevel 1 (pause & exit /b 1)
pause
