@echo off
setlocal

cd /d "%~dp0..\..\.."

echo ==============================
echo   Project - Release Build
echo ==============================

cmake --preset release-local
if errorlevel 1 goto error

cmake --build --preset release
if errorlevel 1 goto error

echo.
echo Release build completed!
pause
exit /b 0

:error
echo.
echo Release build failed!
pause
exit /b 1
