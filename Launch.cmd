@echo off
setlocal
powershell.exe -NoProfile -STA -ExecutionPolicy RemoteSigned -File "%~dp0Launch.ps1" -Browse %*
set "result=%errorlevel%"
if not "%result%"=="0" pause
exit /b %result%
