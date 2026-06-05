@echo off
title Launching Master Tool...

echo Starting Backend Server...
start /min "" "main.exe"

timeout /t 2 /nobreak >nul

echo Starting Frontend UI...
start /wait "" "master_tool.exe"

echo Closing Backend Server...
taskkill /f /im "main.exe" >nul 2>&1

exit
