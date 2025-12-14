@echo off
setlocal enabledelayedexpansion

echo Battle City Level Batch Converter
echo ===================================
echo.

REM Check if folder argument is provided
if "%~1"=="" (
    echo Usage: convert_all_levels.bat ^<folder_path^>
    echo Example: convert_all_levels.bat levels
    exit /b 1
)

set "folder=%~1"

REM Check if folder exists
if not exist "%folder%" (
    echo Error: Folder "%folder%" does not exist
    exit /b 1
)

REM Counter for converted files
set count=0

for %%f in ("%folder%\*.txt") do (
    set "input=%%f"
    set "output=%%~dpnf.bin"
    
    echo Converting: %%~nxf
    python battle_city_level_converter.py "!input!" "!output!"
    
    set /a count+=1
)

echo.
echo ===================================
echo Conversion complete: %count% files converted