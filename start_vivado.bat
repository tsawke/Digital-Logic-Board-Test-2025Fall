@echo off
title EGO1 Board Test - Vivado Launcher
echo ========================================
echo   EGO1 Board Test Project
echo   Vivado Auto Launcher
echo ========================================
echo.

set VIVADO_PATH=E:\Xilinx\2025.1\Vivado\bin\vivado.bat
set PROJECT_DIR=D:\workspace\DL-BoardTest\project
set PROJECT_NAME=ego1_board_test
set PROJECT_FILE=%PROJECT_DIR%\%PROJECT_NAME%.xpr
set TCL_SCRIPT=D:\workspace\DL-BoardTest\create_project.tcl

REM Check if Vivado exists
if not exist "%VIVADO_PATH%" (
    echo [ERROR] Vivado not found at: %VIVADO_PATH%
    pause
    exit /b 1
)

REM Create project directory
if not exist "%PROJECT_DIR%" (
    mkdir "%PROJECT_DIR%"
    echo [INFO] Created project directory
)

REM If project exists, open it directly
if exist "%PROJECT_FILE%" (
    echo [INFO] Opening existing project...
    call "%VIVADO_PATH%" "%PROJECT_FILE%"
    exit /b 0
)

echo [INFO] Creating new Vivado project using TCL script...
echo.

REM Run Vivado with TCL script
call "%VIVADO_PATH%" -source "%TCL_SCRIPT%"

echo.
echo [DONE] Vivado closed
pause
