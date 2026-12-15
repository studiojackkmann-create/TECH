@echo off
rem TaskBoard: double-click to open your task board.
rem Starts a tiny local server (PowerShell, built into Windows) and opens the app.
rem Close the minimised "TaskBoard server" window to stop it.
cd /d "%~dp0"
start "TaskBoard server" /min powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0server.ps1"
