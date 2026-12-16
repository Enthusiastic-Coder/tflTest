@echo off
setlocal
set "TFL_REFRESH_EXE=%~dp0TFLTest.exe"
set "TFL_REFRESH_DIR=%~dp0bus-staging"
if not exist "%TFL_REFRESH_EXE%" exit /b 1
if not exist "%TFL_REFRESH_DIR%\" mkdir "%TFL_REFRESH_DIR%" || exit /b 1
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference = 'Stop'; Start-Process -FilePath $env:TFL_REFRESH_EXE -WorkingDirectory $env:TFL_REFRESH_DIR -ArgumentList '--download-routes' -WindowStyle Hidden"
exit /b %errorlevel%
