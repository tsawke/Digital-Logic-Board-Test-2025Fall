@echo off
chcp 65001 >nul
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
set SRC_DIR=D:\workspace\DL-BoardTest\src
set XDC_DIR=D:\workspace\DL-BoardTest\constraints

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

echo [INFO] Creating new Vivado project...
echo.

REM Create TCL script with proper path handling
set TCL_SCRIPT=D:\workspace\DL-BoardTest\create_project.tcl

(
echo # EGO1 Board Test Project Creation Script
echo.
echo # Set paths using forward slashes for Tcl
echo set project_dir "D:/workspace/DL-BoardTest/project"
echo set project_name "ego1_board_test"
echo set src_dir "D:/workspace/DL-BoardTest/src"
echo set xdc_dir "D:/workspace/DL-BoardTest/constraints"
echo.
echo # Create project
echo create_project $project_name $project_dir -part xc7a35tcsg324-1 -force
echo.
echo # Set project properties
echo set_property target_language Verilog [current_project]
echo.
echo # Add source files one by one
echo add_files -norecurse "$src_dir/top.v"
echo add_files -norecurse "$src_dir/clk_div.v"
echo add_files -norecurse "$src_dir/led_test.v"
echo add_files -norecurse "$src_dir/btn_test.v"
echo add_files -norecurse "$src_dir/sw_test.v"
echo add_files -norecurse "$src_dir/seg_test.v"
echo.
echo # Add constraint file
echo add_files -fileset constrs_1 -norecurse "$xdc_dir/ego1.xdc"
echo.
echo # Set top module
echo set_property top top [current_fileset]
echo.
echo # Update compile order
echo update_compile_order -fileset sources_1
echo.
echo puts "=========================================="
echo puts "Project created successfully!"
echo puts "Click 'Run Synthesis' to start"
echo puts "=========================================="
) > "%TCL_SCRIPT%"

echo [INFO] Starting Vivado...
call "%VIVADO_PATH%" -source "%TCL_SCRIPT%"

echo.
echo [DONE] Vivado closed
pause
