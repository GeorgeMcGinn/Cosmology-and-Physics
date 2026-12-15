/*
 * testCalculations.c - Test program to verify magnitude calculations
 * This tests the formula against known values
 */

#include <stdio.h>
#include <math.h>
#include <string.h>

/* Constants */
#define LIGHT_YEAR_TO_PARSEC 0.3066

/* Test case structure */
typedef struct {
    char name[50];
    double distance;
    double abs_magnitude;
    double expected_app_magnitude;
} TestCase;

/* Function prototypes */
double calculate_apparent_magnitude(double distance_ly, double abs_mag);
int run_test(TestCase test, int *passed, int *failed);

/* Calculate apparent magnitude from distance and absolute magnitude */
double calculate_apparent_magnitude(double distance_ly, double abs_mag) {
    double distance_parsecs = distance_ly * LIGHT_YEAR_TO_PARSEC;
    double log_term = log10(distance_parsecs);
    return abs_mag + 5.0 * log_term - 5.0;
}

/* Run a single test case */
int run_test(TestCase test, int *passed, int *failed) {
    double calculated_app_mag = calculate_apparent_magnitude(test.distance, test.abs_magnitude);
    double distance_parsecs = test.distance * LIGHT_YEAR_TO_PARSEC;
    double difference = fabs(calculated_app_mag - test.expected_app_magnitude);
    
    printf("Test: %s\n", test.name);
    printf("  Distance: %7.2f ly (%7.2f pc)\n", test.distance, distance_parsecs);
    printf("  Absolute magnitude: %6.2f\n", test.abs_magnitude);
    printf("  Expected apparent: %6.2f\n", test.expected_app_magnitude);
    printf("  Calculated apparent: %6.2f\n", calculated_app_mag);
    
    if (difference < 0.01) {
        printf("  Result: PASS\n");
        (*passed)++;
        return 1;
    } else {
        printf("  Result: FAIL (difference = %.4f)\n", difference);
        (*failed)++;
        return 0;
    }
}

int main() {
    int passed = 0;
    int failed = 0;
    
    printf("Star Magnitude Calculation Tests\n");
    printf("================================\n\n");
    
    /* Define test cases */
    TestCase tests[] = {
        /* Test 1: Sun at 10 parsecs (should equal absolute magnitude) */
        {"Sun at 10 parsecs", 10.0 / LIGHT_YEAR_TO_PARSEC, 4.83, 4.83},
        
        /* Test 2: Sun at 1 parsec (should be 5 magnitudes brighter) */
        {"Sun at 1 parsec", 1.0 / LIGHT_YEAR_TO_PARSEC, 4.83, -0.17},
        
        /* Test 3: Sun at 100 parsecs (should be 5 magnitudes fainter) */
        {"Sun at 100 parsecs", 100.0 / LIGHT_YEAR_TO_PARSEC, 4.83, 9.83},
        
        /* Test 4: Sirius actual values */
        {"Sirius (actual)", 8.66, 1.42, -1.46},
        
        /* Test 5: Very distant star */
        {"Star at 1000 light years", 1000.0, 0.0, 7.915}
    };
    
    int num_tests = sizeof(tests) / sizeof(tests[0]);
    
    /* Run all tests */
    for (int i = 0; i < num_tests; i++) {
        run_test(tests[i], &passed, &failed);
        printf("\n");
    }
    
    /* Print summary */
    printf("Test Summary:\n");
    printf("=============\n");
    printf("Passed: %d\n", passed);
    printf("Failed: %d\n\n", failed);
    
    if (failed == 0) {
        printf("All tests passed!\n");
    } else {
        printf("Some tests failed - check calculations\n");
    }
    
    return failed > 0 ? 1 : 0;
}