@echo off
title PT TechNova Solusindo - Dev Server
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
    if exist "C:\laragon\bin\nodejs\node-v18\node.exe" (
        set "PATH=C:\laragon\bin\nodejs\node-v18;%PATH%"
    ) else (
        echo Node.js tidak ditemukan. Instal Node.js atau Laragon terlebih dahulu.
        pause
        exit /b 1
    )
)

where npm.cmd >nul 2>nul
if errorlevel 1 (
    echo NPM tidak ditemukan. Pastikan Node.js sudah terpasang.
    pause
    exit /b 1
)

echo =======================================================
echo   Menjalankan Server Web PT TechNova Solusindo...
echo   Buka di browser: http://localhost:5173/
echo =======================================================
echo.

if not exist "node_modules\.bin\vite.cmd" (
    echo Dependensi belum terpasang. Sedang menjalankan npm install...
    call npm install
    if errorlevel 1 (
        echo Instalasi dependensi gagal.
        pause
        exit /b 1
    )
)

start "" "http://localhost:5173/"
call npm run dev
if errorlevel 1 pause
exit /b
pause

