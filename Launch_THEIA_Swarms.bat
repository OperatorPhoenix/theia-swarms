@echo off
setlocal
set "SCRIPT_DIR=%~dp0"
set "SWARMS_SRC=%SCRIPT_DIR%src"
set "CORE_SRC=%SCRIPT_DIR%..\theia-core\src"

if exist "%CORE_SRC%" (
    if defined PYTHONPATH (
        set "PYTHONPATH=%CORE_SRC%;%SWARMS_SRC%;%PYTHONPATH%"
    ) else (
        set "PYTHONPATH=%CORE_SRC%;%SWARMS_SRC%"
    )
) else (
    if defined PYTHONPATH (
        set "PYTHONPATH=%SWARMS_SRC%;%PYTHONPATH%"
    ) else (
        set "PYTHONPATH=%SWARMS_SRC%"
    )
)

echo Launching THEIA Studio with AI Swarms ^& Governance...
python -B -X utf8 -m theia_dynamics studio %*
if errorlevel 1 (
    echo.
    echo [THEIA Swarms] Studio exited with an error. Ensure Python 3.10+, NumPy, and theia-core are available.
    pause
)
endlocal
