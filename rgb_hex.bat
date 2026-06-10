@echo off
title hex0rgb
chcp 65001 >nul
setlocal enabledelayedexpansion

:menu
cls
echo RGB to HEX Converter
echo 1. RGB to HEX
echo 2. HEX to RGB
echo 3. Exit
choice /c 123 /n /m "Select action: "

if errorlevel 3 exit /b
if errorlevel 2 goto hex2rgb
if errorlevel 1 goto rgb2hex

:rgb2hex
cls
set /p "r=Enter R (0-255): "
set /p "g=Enter G (0-255): "
set /p "b=Enter B (0-255): "

if %r% lss 0 goto inval
if %r% gtr 255 goto inval
if %g% lss 0 goto inval
if %g% gtr 255 goto inval
if %b% lss 0 goto inval
if %b% gtr 255 goto inval

call :dec2hex %r% r_hex
call :dec2hex %g% g_hex
call :dec2hex %b% b_hex

set "hex=#%r_hex%%g_hex%%b_hex%"
echo RGB(%r%,%g%,%b%) = %hex%
pause
goto menu

:hex2rgb
cls
set /p "hex=Enter HEX (e.g. #FFA500 or FFA500): "
set "hex=%hex:#=%"
if "%hex%"=="" goto inval

set "len=0"
set "temp=%hex%"
:lenloop
if not "!temp!"=="" (
    set /a len+=1
    set "temp=!temp:~1!"
    goto lenloop
)
if not %len%==6 (
    echo Error: HEX must be 6 characters long
    pause
    goto menu
)

set "r_hex=%hex:~0,2%"
set "g_hex=%hex:~2,2%"
set "b_hex=%hex:~4,2%"

call :hex2dec %r_hex% r
call :hex2dec %g_hex% g
call :hex2dec %b_hex% b

echo #%hex% = RGB(%r%,%g%,%b%)
pause
goto menu

:dec2hex
set "num=%1"
set "hex_chars=0123456789ABCDEF"
set /a "first=%num%/16"
set /a "second=%num%%%16"
set "result=!hex_chars:~%first%,1!!hex_chars:~%second%,1!"
set "%2=%result%"
exit /b

:hex2dec
set "hex=%1"
set "dec=0"
set "hex_chars=0123456789ABCDEF"
set "hex=!hex: =!"
for /l %%i in (0,1,1) do (
    set "char=!hex:~%%i,1!"
    for /l %%j in (0,1,15) do (
        if "!char!"=="!hex_chars:~%%j,1!" (
            set /a "dec=dec*16+%%j"
        )
    )
)
set "%~2=%dec%"
exit /b

:inval
echo Error: invalid input
pause
goto menu
