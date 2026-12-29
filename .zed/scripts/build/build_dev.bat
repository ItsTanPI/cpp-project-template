@echo off
setlocal

cd /d "%~dp0..\..\.."

echo ==============================
echo   Project - Development Build
echo ==============================

cmake --preset dev-local
if errorlevel 1 goto error

cmake --build --preset dev
if errorlevel 1 goto error

echo.
echo Debug build successful!
pause
exit /b 0

:error
echo.
echo Debug build failed!
pause
exit /b 1
