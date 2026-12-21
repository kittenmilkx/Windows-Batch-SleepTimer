@echo off
chcp 65001 >nul
color 0b
title Sleep Timer

:menu
cls
echo =====================================
echo           SLEEP TIMER
echo =====================================
echo.
echo   1 - Minutes
echo   2 - Hours
echo   3 - Days
echo   4 - Cancel pending shutdown
echo   0 - Exit
echo.
echo =====================================

set /p choice=Select an option: 

if "%choice%"=="1" goto minutes
if "%choice%"=="2" goto hours
if "%choice%"=="3" goto days
if "%choice%"=="4" goto cancel
if "%choice%"=="0" exit

goto menu

:minutes
set /p value=Enter minutes: 
set /a seconds=%value%*60
goto start

:hours
set /p value=Enter hours: 
set /a seconds=%value%*3600
goto start

:days
set /p value=Enter days: 
set /a seconds=%value%*86400
goto start

:cancel
shutdown /a
if errorlevel 1 (
    echo.
    echo [!] No pending shutdown was cancelled.
) else (
    echo.
    echo [!] Shutdown cancelled.
)
pause
goto menu

:start
cls
echo Countdown started!
echo Close this window to stop the countdown.
echo Save your work: shutdown will force applications to close.
timeout /t 2 >nul

:loop
cls

set /a h=seconds/3600
set /a m=(seconds%%3600)/60
set /a s=seconds%%60

echo =====================================
echo           COUNTDOWN
echo =====================================
echo.
echo        %h% Hours %m% Minutes %s% Seconds
echo.
echo =====================================
echo.

timeout /t 1 >nul
set /a seconds-=1

if %seconds% LEQ 0 goto shutdown_pc
goto loop

:shutdown_pc
cls
color 0c
echo =====================================
echo        SHUTTING DOWN...
echo =====================================
timeout /t 2 >nul
shutdown /s /f /t 0