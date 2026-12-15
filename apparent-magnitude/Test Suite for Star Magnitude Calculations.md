# Test Suite for Star Magnitude Calculator

This directory contains test programs that verify the accuracy of the apparent magnitude calculations across all three language implementations.

## Test Cases

The test suite includes the following test cases:

1. **Sun at 10 parsecs** - Should equal absolute magnitude (4.83)
2. **Sun at 1 parsec** - Should be 5 magnitudes brighter (-0.17)
3. **Sun at 100 parsecs** - Should be 5 magnitudes fainter (9.83)
4. **Sirius actual values** - Real star data (distance: 8.66 ly, apparent: -1.46)
5. **Star at 1000 light years** - Very distant star calculation

## Running Tests

### All Languages at Once

```bash
# Linux/macOS
chmod +x run_all_tests.sh
./run_all_tests.sh

# Windows
run_all_tests.bat
```

### Individual Languages

#### Python
```bash
python3 testCalculations.py
```

#### C
```bash
# Compile and run
gcc -o testCalculations testCalculations.c -lm
./test_calculations

# Or using make
make test-c
```

#### QB64
```bash
# Compile and run
qb64 -x testCalculations.bas -o testCalculations
./test_calculations
```

## Expected Output

Each test should show:
- Test name
- Distance in light years and parsecs
- Absolute magnitude
- Expected apparent magnitude
- Calculated apparent magnitude
- PASS/FAIL result

All tests should pass with differences less than 0.01 magnitude.

## Understanding the Tests

### Test 1: Baseline
At exactly 10 parsecs, apparent magnitude equals absolute magnitude by definition.

### Tests 2 & 3: Distance Effects

- At 1 parsec: 10x closer = 5 magnitudes brighter
- At 100 parsecs: 10x farther = 5 magnitudes fainter

### Test 4: Real World Validation
Uses actual data for Sirius to verify the formula works with real stars.

### Test 5: Extreme Distance
Tests the calculation at large distances where precision matters.

## Adding New Tests

To add a new test case:

1. **Python**: Add a tuple to the `test_cases` list
2. **C**: Add a new entry to the `tests` array
3. **QB64**: Add a new test block with appropriate GOSUB

Format: `(name, distance_ly, absolute_magnitude, expected_apparent_magnitude)`

## Troubleshooting

- **All tests fail**: Check the formula implementation
- **Precision errors**: Verify LIGHT_YEAR_TO_PARSEC constant (0.3066)
- **One test fails**: Check the expected value calculation

## Mathematical Verification

The formula being tested:
```
m_v = M_v + 5 × log₁₀(d) - 5
```

Where:
- m_v = apparent magnitude
- M_v = absolute magnitude
- d = distance in parsecs

<div style="text-align: center">⁂</div>