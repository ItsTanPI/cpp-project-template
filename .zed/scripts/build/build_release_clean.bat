@echo off
setlocal

cd /d "%~dp0..\..\.."

echo ==============================
echo   Project - Clean Release
echo ==============================

cmake --preset release-local
if errorlevel 1 goto error

cmake --build --preset release --clean-first
if errorlevel 1 goto error

echo.
echo Clean Release build completed!
pause
exit /b 0

:error
echo.
echo Clean Release Build failed!
pause
exit /b 1
