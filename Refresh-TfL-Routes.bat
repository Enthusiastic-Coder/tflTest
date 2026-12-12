@echo off
setlocal
set "TFL_REFRESH_DIR=%~dp0"
set "TFL_REFRESH_EXE=%~dp0TFLTest.exe"
if not exist "%TFL_REFRESH_EXE%" (
    echo Place this batch file next to the rebuilt TFLTest.exe.
    exit /b 1
)
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference = 'Stop'; Start-Process -FilePath $env:TFL_REFRESH_EXE -WorkingDirectory $env:TFL_REFRESH_DIR -ArgumentList '--download-routes' -WindowStyle Hidden"
exit /b %errorlevel%
