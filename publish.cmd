@echo off
if "%~1"=="" (
    echo Usage: .\publish.cmd "01-ds18b20"
    exit /b 1
)
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0publish.ps1" -Project "%~1"
exit /b %errorlevel%

