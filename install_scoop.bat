@echo off
REM ============================================================================
REM install_scoop.bat
REM
REM Installs the latest version of Scoop (https://scoop.sh), a command-line
REM installer for Windows. If Scoop is already installed, it is updated to the
REM latest version instead.
REM
REM Usage: double-click this file, or run "install_scoop.bat" from a terminal.
REM        Run it from a NORMAL (non-administrator) prompt, as Scoop installs
REM        per-user by default and its installer refuses to run as admin.
REM ============================================================================

setlocal

REM --- If Scoop is already installed, just update it to the latest version ---
where scoop >nul 2>&1
if %errorlevel% equ 0 (
    echo Scoop is already installed. Updating to the latest version...
    call scoop update || (pause & exit /b 1)
    pause
    exit /b 0
)

REM --- Warn and stop if running as administrator ---
REM "net session" only succeeds when the prompt has admin rights.
net session >nul 2>&1
if %errorlevel% equ 0 (
    echo This script is running as administrator.
    echo Scoop should be installed from a normal, non-admin prompt.
    echo Please re-run this file without "Run as administrator".
    pause
    exit /b 1
)

REM --- Install Scoop via the official installer script ---
REM 1. Allow locally created scripts to run for the current user only.
REM 2. Download and run the latest installer from get.scoop.sh.
echo Installing the latest version of Scoop...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force; Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression"

if %errorlevel% neq 0 (
    echo.
    echo Scoop installation failed. See the output above for details.
    pause
    exit /b %errorlevel%
)

echo.
echo Scoop installed successfully.
echo Open a new terminal window so the "scoop" command is available on PATH.
pause
endlocal
