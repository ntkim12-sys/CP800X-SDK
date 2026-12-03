@echo off
setlocal EnableExtensions
chcp 936 >nul 2>&1

pushd "%~dp0" >nul 2>&1
if errorlevel 1 (
    echo 无法进入脚本所在目录。
    pause
    exit /b 1
)

rem 可直接修改下面 3 个路径。
set "FLASH_LIB_DIR=../../../../components/libraries/24g"
set "OTP_LIB_DIR=../../../../components/libraries/24g/OTP_LIB"
set "LD_DIR=../../../../components/core"

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0startup_mode_update.ps1"
set "EXIT_CODE=%ERRORLEVEL%"

popd >nul 2>&1
exit /b %EXIT_CODE%
