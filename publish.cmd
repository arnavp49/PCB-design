@echo off
if "%~1"=="" (
    echo Usage: .\publish.cmd "project-folder-name" or .\publish.cmd "C:\path\to\project-folder"
    exit /b 1
)
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0publish.ps1" -Project "%~1"
exit /b %errorlevel%

