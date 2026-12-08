@echo off
REM ============================================================================
REM format_gdscript.bat
REM
REM Formats and lints every GDScript file in the Godot project using
REM gdscript-formatter (https://www.gdquest.com/library/gdscript_formatter).
REM
REM Uses the same options as the .githooks/pre-commit hook, but WITHOUT the
REM --check flag, so files are actually rewritten instead of only checked.
REM
REM Before formatting, this script makes sure gdscript-formatter is installed
REM and up to date via Scoop (from the "extras" bucket).
REM
REM Usage: double-click this file, or run "format_gdscript.bat" from a terminal.
REM        Requires Scoop. Run install_scoop.bat first if it is not installed.
REM ============================================================================

setlocal

REM Folder containing the Godot project. Defaults to the folder this script lives in.
REM %~dp0 includes a trailing backslash, so "." keeps the quoted path valid.
set "PROJECT_DIR=%~dp0."

REM --- Make sure Scoop is available ---
where scoop >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Scoop is not installed or not available on PATH.
    echo Run install_scoop.bat first, then try again.
    pause
    exit /b 1
)

REM --- Update Scoop itself so it knows about the latest app versions ---
echo Updating scoop...
call scoop update || echo WARNING: 'scoop update' failed, continuing anyway.

REM --- Install gdscript-formatter if missing, otherwise update it ---
where gdscript-formatter >nul 2>&1
if %errorlevel% neq 0 (
    REM gdscript-formatter lives in the "extras" bucket, so add it if needed.
    call scoop bucket list | findstr /r /c:"^extras " >nul 2>&1 || call scoop bucket add extras

    echo Installing gdscript-formatter...
    call scoop install gdscript-formatter || (
        echo ERROR: Failed to install gdscript-formatter.
        pause
        exit /b 1
    )
) else (
    echo Updating gdscript-formatter...
    call scoop update gdscript-formatter || echo WARNING: 'scoop update gdscript-formatter' failed, continuing with the installed version.
)

REM --- Format all GDScript files (same options as pre-commit, minus --check) ---
echo.
echo Formatting GDScript files in "%PROJECT_DIR%"...
gdscript-formatter --reorder-code --use-spaces --verbose "%PROJECT_DIR%" || (
    echo.
    echo ERROR: gdscript-formatter failed to format one or more files.
    pause
    exit /b 1
)

REM --- Lint all GDScript files (same options as pre-commit) ---
echo.
echo Linting GDScript files in "%PROJECT_DIR%"...
gdscript-formatter lint --disable unused-argument --pretty "%PROJECT_DIR%" || (
    echo.
    echo WARNING: GDScript linting found issues. Fix the warnings/errors above.
    pause
    exit /b 1
)

echo.
echo GDScript formatting and lint checks complete.
echo Review the changes with "git diff" before committing.
pause
endlocal
