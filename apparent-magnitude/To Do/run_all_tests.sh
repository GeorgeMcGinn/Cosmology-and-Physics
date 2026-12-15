#!/bin/bash
# run_all_tests.sh - Run test suites for all three language implementations

echo "=========================================="
echo "Star Magnitude Calculator - Test Suite"
echo "=========================================="
echo

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if commands exist
check_command() {
    if ! command -v "$1" &> /dev/null; then
        echo -e "${RED}Error: $1 not found!${NC}"
        return 1
    fi
    return 0
}

# Run Python tests
run_python_tests() {
    echo -e "${YELLOW}Running Python tests...${NC}"
    if check_command python3; then
        python3 test_calculations.py
        if [ $? -eq 0 ]; then
            echo -e "${GREEN}Python tests passed!${NC}"
        else
            echo -e "${RED}Python tests failed!${NC}"
        fi
    else
        echo "Skipping Python tests"
    fi
    echo
}

# Run C tests
run_c_tests() {
    echo -e "${YELLOW}Running C tests...${NC}"
    if check_command gcc; then
        # Compile if not already compiled
        if [ ! -f test_calculations ]; then
            echo "Compiling C test program..."
            gcc -Wall -Wextra -O2 -o test_calculations test_calculations.c -lm
        fi
        
        if [ -f test_calculations ]; then
            ./test_calculations
            if [ $? -eq 0 ]; then
                echo -e "${GREEN}C tests passed!${NC}"
            else
                echo -e "${RED}C tests failed!${NC}"
            fi
        else
            echo -e "${RED}Failed to compile C tests${NC}"
        fi
    else
        echo "Skipping C tests (gcc not found)"
    fi
    echo
}

# Run QB64 tests
run_qb64_tests() {
    echo -e "${YELLOW}Running QB64 tests...${NC}"
    if check_command qb64; then
        # Compile if not already compiled
        if [ ! -f test_calculations_qb64 ]; then
            echo "Compiling QB64 test program..."
            qb64 -c test_calculations.bas -o test_calculations_qb64
        fi
        
        if [ -f test_calculations_qb64 ]; then
            ./test_calculations_qb64
            if [ $? -eq 0 ]; then
                echo -e "${GREEN}QB64 tests passed!${NC}"
            else
                echo -e "${RED}QB64 tests failed!${NC}"
            fi
        else
            echo -e "${RED}Failed to compile QB64 tests${NC}"
        fi
    else
        echo "Skipping QB64 tests (qb64 not found)"
    fi
    echo
}

# Main execution
echo "This script will run tests for all available language implementations."
echo

# Check for test files
if [ ! -f test_calculations.py ]; then
    echo -e "${RED}Warning: test_calculations.py not found${NC}"
fi
if [ ! -f test_calculations.c ]; then
    echo -e "${RED}Warning: test_calculations.c not found${NC}"
fi
if [ ! -f test_calculations.bas ]; then
    echo -e "${RED}Warning: test_calculations.bas not found${NC}"
fi

# Run all tests
run_python_tests
run_c_tests
run_qb64_tests

echo "=========================================="
echo "Test suite complete!"
echo "=========================================="