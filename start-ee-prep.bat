@echo off
setlocal enabledelayedexpansion
chcp 65001 >nul
title Technion EE Prep OS — Launcher

cd /d "%~dp0"

echo ============================================================
echo   Technion EE Prep OS — Viterbi Electrical Engineering Hub
echo ============================================================
echo.

where node >nul 2>nul
if errorlevel 1 (
    echo [ERROR] Node.js was not found in PATH.
    echo Please install Node.js LTS from https://nodejs.org/ and retry.
    pause
    exit /b 1
)

if not exist "node_modules" (
    echo [1/3] Installing dependencies ^(first run^)...
    call npm install
    if errorlevel 1 (
        echo [ERROR] npm install failed.
        pause
        exit /b 1
    )
)

set "APP_URL=http://localhost:3000"

if exist ".next\BUILD_ID" (
    echo [2/3] Starting Technion EE Prep OS ^(production build^) on %APP_URL% ...
    start "Technion EE Prep OS Server" /min cmd /c "npm run start"
) else (
    echo [2/3] Starting Technion EE Prep OS ^(dev server^) on %APP_URL% ...
    start "Technion EE Prep OS Server" /min cmd /c "npm run dev"
)

echo [3/3] Waiting for server at %APP_URL% ...
set /a TRIES=0
:wait_loop
set /a TRIES+=1
powershell -NoProfile -Command "try { $r = Invoke-WebRequest -UseBasicParsing -Uri '%APP_URL%/api/health' -TimeoutSec 2; if ($r.StatusCode -eq 200) { exit 0 } else { exit 1 } } catch { exit 1 }" >nul 2>nul
if %errorlevel%==0 goto open_app
if %TRIES% GEQ 45 (
    echo [WARN] Server took longer than expected; opening window anyway...
    goto open_app
)
timeout /t 1 /nobreak >nul
goto wait_loop

:open_app
echo Opening standalone desktop window...

set "CHROME_EXE="
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "CHROME_EXE=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set "CHROME_EXE=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if exist "%LocalAppData%\Google\Chrome\Application\chrome.exe" set "CHROME_EXE=%LocalAppData%\Google\Chrome\Application\chrome.exe"

if defined CHROME_EXE (
    start "" "%CHROME_EXE%" --app=%APP_URL%
    exit /b 0
)

set "EDGE_EXE="
if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "EDGE_EXE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" set "EDGE_EXE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"

if defined EDGE_EXE (
    start "" "%EDGE_EXE%" --app=%APP_URL%
    exit /b 0
)

start "" %APP_URL%
exit /b 0
