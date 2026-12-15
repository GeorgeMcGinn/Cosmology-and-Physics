@echo off
REM run_all_tests.bat - Run test suites for all three language implementations

echo ==========================================
echo Star Magnitude Calculator - Test Suite
echo ==========================================
echo.

REM Run Python tests
echo Running Python tests...
echo -----------------------
where python >nul 2>nul
if %errorlevel% equ 0 (
    python test_calculations.py
    if %errorlevel% equ 0 (
        echo Python tests passed!
    ) else (
        echo Python tests failed!
    )
) else (
    where python3 >nul 2>nul
    if %errorlevel% equ 0 (
        python3 test_calculations.py
        if %errorlevel% equ 0 (
            echo Python tests passed!
        ) else (
            echo Python tests failed!
        )
    ) else (
        echo Skipping Python tests - Python not found
    )
)
echo.

REM Run C tests
echo Running C tests...
echo ------------------
where gcc >nul 2>nul
if %errorlevel% equ 0 (
    REM Compile if not already compiled
    if not exist test_calculations.exe (
        echo Compiling C test program...
        gcc -Wall -Wextra -O2 -o test_calculations.exe test_calculations.c -lm
    )
    
    if exist test_calculations.exe (
        test_calculations.exe
        if %errorlevel% equ 0 (
            echo C tests passed!
        ) else (
            echo C tests failed!
        )
    ) else (
        echo Failed to compile C tests
    )
) else (
    echo Skipping C tests - gcc not found
)
echo.

REM Run QB64 tests
echo Running QB64 tests...
echo ---------------------
where qb64 >nul 2>nul
if %errorlevel% equ 0 (
    REM Compile if not already compiled
    if not exist test_calculations_qb64.exe (
        echo Compiling QB64 test program...
        qb64 -c test_calculations.bas -o test_calculations_qb64.exe
    )
    
    if exist test_calculations_qb64.exe (
        test_calculations_qb64.exe
        if %errorlevel% equ 0 (
            echo QB64 tests passed!
        ) else (
            echo QB64 tests failed!
        )
    ) else (
        echo Failed to compile QB64 tests
    )
) else (
    echo Skipping QB64 tests - QB64 not found
)
echo.

echo ==========================================
echo Test suite complete!
echo ==========================================
echo.
pause