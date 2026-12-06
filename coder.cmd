@echo off
setlocal
set "SCRIPT_DIR=%~dp0"
if /I "%~1"=="with" if /I "%~2"=="code" (
    shift /1
    shift /1
)
call "%SCRIPT_DIR%code.cmd" %*

