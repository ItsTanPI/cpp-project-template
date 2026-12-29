@echo off
setlocal

cd /d "%~dp0..\..\.."

echo =================================
echo       Project - Setup
echo =================================

echo.
echo [1/2] Configuring development environment...

cmake --preset dev
if errorlevel 1 goto error

echo.
echo [2/2] Building and checking dependencies...

cmake --build --preset dev
if errorlevel 1 goto error

echo.
echo =================================
echo       Setup Complete!
echo =================================

pause
exit /b 0


:error
echo.
echo =================================
echo       Setup Failed!
echo =================================

pause
exit /b 1
