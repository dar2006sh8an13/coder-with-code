@echo off
echo ========================================================
echo Setting up Coder with Code terminal commands...
echo ========================================================
echo.
set "PROJ_DIR=%~dp0"
if "%PROJ_DIR:~-1%"=="\" set "PROJ_DIR=%PROJ_DIR:~0,-1%"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$userPath = [Environment]::GetEnvironmentVariable('Path', 'User'); $proj = '%PROJ_DIR%'; $venv = '%PROJ_DIR%\.venv\Scripts'; $oldProj = 'C:\Users\Darshan P L\Desktop\code AG'; $oldVenv = 'C:\Users\Darshan P L\Desktop\code AG\.venv\Scripts'; $parts = $userPath -split ';' | Where-Object { $_ -ne '' -and $_ -ne $proj -and $_ -ne $venv -and $_ -ne $oldProj -and $_ -ne $oldVenv }; $newPath = ($proj, $venv + $parts) -join ';'; [Environment]::SetEnvironmentVariable('Path', $newPath, 'User'); Write-Host 'Successfully configured PATH!' -ForegroundColor Green"
echo.
echo Setup Complete!
echo.
echo Please CLOSE and REOPEN your terminal window.
echo Then you can type:
echo   coder with code   (opens Coder with Code)
echo   coder             (opens Coder with Code)
echo   coderwithcode     (opens Coder with Code)
echo.
pause

