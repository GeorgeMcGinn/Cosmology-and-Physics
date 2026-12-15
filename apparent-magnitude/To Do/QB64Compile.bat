@echo off
REM Batch file to compile and run the QB64 star magnitude calculator
REM Make sure QB64 is in your PATH or modify the qb64 command path below

echo ===================================
echo Star Magnitude Calculator - QB64
echo ===================================
echo.

REM Check if QB64 is available
where qb64 >nul 2>nul
if %errorlevel% neq 0 (
    echo ERROR: QB64 not found in PATH!
    echo Please install QB64 and add it to your PATH, or modify this batch file
    echo to include the full path to qb64.exe
    echo.
    echo Download QB64 from: https://qb64.com
    pause
    exit /b 1
)

REM Compile the program
echo Compiling star_apparent_magnitude.bas...
qb64 -x star_apparent_magnitude.bas -o star_magnitude.exe

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Compilation failed!
    pause
    exit /b 1
)

echo Compilation successful!
echo.

REM Check if any arguments were provided
if "%~1"=="" (
    echo Running with default values (Sun at 90 light years)...
    echo.
    star_magnitude.exe
) else if "%~1"=="examples" (
    echo === Example 1: Default (Sun at 90 light years) ===
    star_magnitude.exe
    echo.
    echo.
    echo === Example 2: Bright star at 50 light years ===
    star_magnitude.exe 50 1.0
    echo.
    echo.
    echo === Example 3: Faint star at 200 light years ===
    star_magnitude.exe 200 8.0
) else if "%~1"=="help" (
    star_magnitude.exe /?
) else (
    echo Running with provided arguments...
    echo.
    star_magnitude.exe %*
)

echo.
pause