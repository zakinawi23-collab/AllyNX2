@echo off
setlocal
title AllyNX2 - Ocarina Safe Test

if not exist "%~dp0lichii.exe" (
    echo ERROR: lichii.exe was not found beside this launcher.
    echo Extract the complete AllyNX2 package before running this file.
    pause
    exit /b 1
)

rem Diagnostic-only profile for the ROG Ally Ocarina Vulkan device-loss report.
rem Lower texture-cache thresholds so collection starts earlier on the 4 GiB
rem reported device budget. This may increase texture reloads; compare against
rem the normal launcher and keep this profile only if it improves stability.
set "EDEN_NX2_TC_EXPECTED_MIB=2304"
set "EDEN_NX2_TC_CRITICAL_MIB=3072"

echo Starting AllyNX2 with the Ocarina conservative texture-memory profile...
echo Use this launcher for the Zelda test only.
echo.
"%~dp0lichii.exe" %*
set "EXIT_CODE=%ERRORLEVEL%"
endlocal & exit /b %EXIT_CODE%
