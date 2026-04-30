@echo off
setlocal

set BUILD=x64\Debug
set SERVER=%BUILD%\PGLab4.exe
set CLIENT=%BUILD%\PGLab4Client.exe

echo.
echo [1/2] Starting server in a new window...
start "RPC Server" "%SERVER%"

timeout /t 2 /nobreak >nul

echo [2/2] Starting client (localhost)...
echo.
echo --- Test input: add 2 products, query price and count, then exit ---
echo.

(
    echo 1
    echo Apple
    echo 1.50
    echo 100
    echo 1
    echo Banana
    echo 0.75
    echo 200
    echo 2
    echo Apple
    echo 3
    echo Banana
    echo 2
    echo Ghost
    echo 3
    echo Ghost
    echo 0
) | "%CLIENT%" localhost

echo.
echo [Done] Close the server window manually (press Enter in it).
echo.
pause
endlocal
