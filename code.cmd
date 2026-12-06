@echo off
setlocal
set "SCRIPT_DIR=%~dp0"
if /I "%~1"=="vscode" (
    shift /1
    if exist "C:\Users\Darshan P L\AppData\Local\Programs\Microsoft VS Code\bin\code.cmd" (
        "C:\Users\Darshan P L\AppData\Local\Programs\Microsoft VS Code\bin\code.cmd" %*
        goto :eof
    )
)
if /I "%~1"=="with" if /I "%~2"=="code" (
    shift /1
    shift /1
)
if /I "%~1"=="ag" (
    shift /1
)
set "PYTHONPATH=%SCRIPT_DIR%;%PYTHONPATH%"
"%SCRIPT_DIR%.venv\Scripts\python.exe" -m codeagent.main %*


