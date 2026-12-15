$CONSOLE:ONLY
' test_calculations.bas - Test program to verify magnitude calculations
' This tests the formula against known values

OPTION _EXPLICIT

CONST LIGHT_YEAR_TO_PARSEC = 0.3066

DIM testName         AS STRING
DIM distance         AS DOUBLE
DIM absMag           AS DOUBLE
DIM expectedAppMag   AS DOUBLE
DIM calculatedAppMag AS DOUBLE
DIM distanceParsecs  AS DOUBLE
DIM logTerm          AS DOUBLE
DIM difference       AS DOUBLE
DIM passed           AS INTEGER
DIM failed           AS INTEGER

PRINT "Star Magnitude Calculation Tests"
PRINT "================================"
PRINT

passed = 0
failed = 0

' Test 1: Sun at 10 parsecs (should equal absolute magnitude)
testName = "Sun at 10 parsecs"
distance = 10 / LIGHT_YEAR_TO_PARSEC  ' Convert parsecs to light years
absMag = 4.83
expectedAppMag = 4.83  ' At 10 parsecs, apparent = absolute
GOSUB RunTest

' Test 2: Sun at 1 parsec (should be 5 magnitudes brighter)
testName = "Sun at 1 parsec"
distance = 1 / LIGHT_YEAR_TO_PARSEC
absMag = 4.83
expectedAppMag = -0.17  ' 4.83 - 5 = -0.17
GOSUB RunTest

' Test 3: Sun at 100 parsecs (should be 5 magnitudes fainter)
testName = "Sun at 100 parsecs"
distance = 100 / LIGHT_YEAR_TO_PARSEC
absMag = 4.83
expectedAppMag = 9.83  ' 4.83 + 5 = 9.83
GOSUB RunTest

' Test 4: Sirius actual values
testName = "Sirius (actual)"
distance = 8.66
absMag = 1.42
expectedAppMag = -1.46  ' Actual apparent magnitude of Sirius
GOSUB RunTest

' Test 5: Very distant star
testName = "Star at 1000 light years"
distance = 1000
absMag = 0
expectedAppMag = 7.915  ' Calculated value
GOSUB RunTest

PRINT
PRINT "Test Summary:"
PRINT "============="
PRINT "Passed: "; passed
PRINT "Failed: "; failed

IF failed = 0 THEN
    PRINT
    PRINT "All tests passed!"
ELSE
    PRINT
    PRINT "Some tests failed - check calculations"
END IF

PRINT
PRINT "Press any key to exit..."
SLEEP
SYSTEM

'==============================================================================
' Run a single test
'==============================================================================
RunTest:
    ' Calculate apparent magnitude
    distanceParsecs = distance * LIGHT_YEAR_TO_PARSEC
    logTerm = LOG(distanceParsecs) / LOG(10)
    calculatedAppMag = absMag + 5.0 * logTerm - 5.0
    
    ' Check difference
    difference = ABS(calculatedAppMag - expectedAppMag)
    
    PRINT "Test: "; testName
    PRINT "  Distance: ";
    PRINT USING "####.##"; distance;
    PRINT " ly (";
    PRINT USING "####.##"; distanceParsecs;
    PRINT " pc)"
    PRINT "  Absolute magnitude: ";
    PRINT USING "###.##"; absMag
    PRINT "  Expected apparent: ";
    PRINT USING "###.##"; expectedAppMag
    PRINT "  Calculated apparent: ";
    PRINT USING "###.##"; calculatedAppMag
    
    IF difference < 0.01 THEN
        PRINT "  Result: PASS"
        passed = passed + 1
    ELSE
        PRINT "  Result: FAIL (difference = ";
        PRINT USING "##.####"; difference;
        PRINT ")"
        failed = failed + 1
    END IF
    PRINT
RETURN