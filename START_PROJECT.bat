@echo off
REM Cognitive GPS System - Startup Batch File
REM This script opens a PowerShell terminal and runs the startup script

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0START_PROJECT.ps1"
pause
