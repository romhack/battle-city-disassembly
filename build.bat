@echo off
setlocal

REM Configuration
set SRC="Battle City (J).asm"
set OBJ="Battle City (J).o"
set ROM="Battle City assembled.nes"
set ORIGROM=Battle City (J).nes
set GFX="graphics.chr"
set CFG=nes.cfg
set EMU=fceux

cls
REM Parse arguments
if "%1"=="clean" goto clean
if "%1"=="run" goto build_and_run

:build
echo Extracting graphics...
python -c "f=open('%ORIGROM%','rb');f.seek(0x4010);d=f.read(0x4000);f.close();open('%GFX%','wb').write(d)"
if errorlevel 1 goto error

echo Converting levels...
call convert_all_levels.bat levels > nul
if errorlevel 1 goto error

echo Assembling...
ca65 %SRC% -o %OBJ%
if errorlevel 1 goto error

echo Linking...
ld65 %OBJ% -C %CFG% -o %ROM%
if errorlevel 1 goto error

echo.
echo Build successful: %ROM%
goto end

:build_and_run
call :build
if errorlevel 1 goto end
echo.
echo Running in emulator...
%EMU% %ROM%
goto end

:clean
echo Cleaning build artifacts...
del /Q %OBJ% %FIXED_SRC% %ROM% %GFX% levels\*.bin 2>nul
echo Clean complete
goto end

:error
echo.
echo Build failed!
exit /b 1

:end
endlocal