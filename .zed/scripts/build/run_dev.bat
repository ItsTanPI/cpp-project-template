@echo off
setlocal

cd /d "%~dp0..\..\.."

cmake --build --preset dev
if errorlevel 1 goto error

cls

for %%F in ("build\dev\*.exe") do (
    if exist "%%~F" (
        "%%~F"
        goto finished
    )
)

echo Executable not found!
goto error

:finished
pause
exit /b 0

:error
echo.
echo Build failed!
pause
exit /b 1
