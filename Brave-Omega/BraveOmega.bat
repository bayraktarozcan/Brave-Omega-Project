@echo off
rem Brave Omega launcher
rem
rem Runs the unified script sitting beside this file with the right
rem interpreter, execution policy and privileges:
rem   - pwsh (PowerShell 7) when installed, otherwise Windows PowerShell
rem   - -NoProfile -ExecutionPolicy Bypass as a launch flag only (no registry
rem     change, no machine-wide policy)
rem   - administrator rights for a real run; -WhatIf only previews, so it
rem     stays unelevated
rem The script itself is the bilingual UI; this launcher prints ASCII only,
rem because cmd.exe renders non-ASCII text in the console's OEM code page.
setlocal EnableExtensions

set "OMEGA_ROOT=%~dp0"
set "OMEGA_SCRIPT=%OMEGA_ROOT%BraveOmega.ps1"
set "OMEGA_SELF=%~f0"
set "OMEGA_ARGS=%*"
set "OMEGA_PREVIEW="

if not exist "%OMEGA_SCRIPT%" (
    echo [ERROR] BraveOmega.ps1 not found:
    echo         "%OMEGA_SCRIPT%"
    echo Keep this launcher beside BraveOmega.ps1 and extract the whole package.
    goto :finish_with_error
)

rem Remember whether this is a preview while the arguments are still readable:
rem shift consumes them, and the saved copy above is what the run uses.
:parse_args
if "%~1"=="" goto :args_parsed
if /i "%~1"=="-whatif" set "OMEGA_PREVIEW=1"
shift
goto :parse_args
:args_parsed

rem A write run needs administrator rights for HKLM. Relaunch this launcher
rem elevated; the child window keeps the same arguments and menu. fltmc is
rem the admin probe: unlike net session it does not depend on the Server
rem service, so a machine with that service stopped cannot loop here.
fltmc >nul 2>&1
if not errorlevel 1 goto :run
if defined OMEGA_PREVIEW goto :run

echo Requesting administrator privileges...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$a=$env:OMEGA_ARGS; if($a){Start-Process -FilePath $env:OMEGA_SELF -Verb RunAs -ArgumentList $a}else{Start-Process -FilePath $env:OMEGA_SELF -Verb RunAs}"
if errorlevel 1 (
    echo Could not open an elevated window. Right-click this file and choose
    echo "Run as administrator" to retry.
    goto :finish_with_error
)
exit /b 0

:run
set "OMEGA_PS=powershell"
where pwsh >nul 2>&1 && set "OMEGA_PS=pwsh"
"%OMEGA_PS%" -NoProfile -ExecutionPolicy Bypass -File "%OMEGA_SCRIPT%" %OMEGA_ARGS%
set "OMEGA_RC=%errorlevel%"
goto :finish

:finish_with_error
set "OMEGA_RC=1"

:finish
rem A double-click leaves the window open so the result stays readable; a run
rem with arguments already sits in a console the caller owns.
if not defined OMEGA_ARGS pause
exit /b %OMEGA_RC%
