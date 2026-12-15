#!/usr/bin/env python3
"""
test_calculations.py - Test program to verify magnitude calculations
This tests the formula against known values
"""

import math
import sys

# Constants
LIGHT_YEAR_TO_PARSEC = 0.3066


def calculate_apparent_magnitude(distance_ly, abs_mag):
    """
    Calculate apparent magnitude from distance and absolute magnitude.
    
    Args:
        distance_ly (float): Distance in light years
        abs_mag (float): Absolute magnitude
        
    Returns:
        float: Calculated apparent magnitude
    """
    distance_parsecs = distance_ly * LIGHT_YEAR_TO_PARSEC
    log_term = math.log10(distance_parsecs)
    return abs_mag + 5.0 * log_term - 5.0


def run_test(test_name, distance, abs_mag, expected_app_mag):
    """
    Run a single test case.
    
    Args:
        test_name (str): Name of the test
        distance (float): Distance in light years
        abs_mag (float): Absolute magnitude
        expected_app_mag (float): Expected apparent magnitude
        
    Returns:
        bool: True if test passed, False otherwise
    """
    calculated_app_mag = calculate_apparent_magnitude(distance, abs_mag)
    distance_parsecs = distance * LIGHT_YEAR_TO_PARSEC
    difference = abs(calculated_app_mag - expected_app_mag)
    
    print(f"Test: {test_name}")
    print(f"  Distance: {distance:7.2f} ly ({distance_parsecs:7.2f} pc)")
    print(f"  Absolute magnitude: {abs_mag:6.2f}")
    print(f"  Expected apparent: {expected_app_mag:6.2f}")
    print(f"  Calculated apparent: {calculated_app_mag:6.2f}")
    
    if difference < 0.01:
        print("  Result: PASS")
        return True
    else:
        print(f"  Result: FAIL (difference = {difference:.4f})")
        return False


def main():
    """Run all tests and report results."""
    print("Star Magnitude Calculation Tests")
    print("================================")
    print()
    
    # Define test cases
    test_cases = [
        # (name, distance, abs_mag, expected_app_mag)
        ("Sun at 10 parsecs", 10.0 / LIGHT_YEAR_TO_PARSEC, 4.83, 4.83),
        ("Sun at 1 parsec", 1.0 / LIGHT_YEAR_TO_PARSEC, 4.83, -0.17),
        ("Sun at 100 parsecs", 100.0 / LIGHT_YEAR_TO_PARSEC, 4.83, 9.83),
        ("Sirius (actual)", 8.66, 1.42, -1.46),
        ("Star at 1000 light years", 1000.0, 0.0, 7.915)
    ]
    
    passed = 0
    failed = 0
    
    # Run all tests
    for test_name, distance, abs_mag, expected_app_mag in test_cases:
        if run_test(test_name, distance, abs_mag, expected_app_mag):
            passed += 1
        else:
            failed += 1
        print()
    
    # Print summary
    print("Test Summary:")
    print("=============")
    print(f"Passed: {passed}")
    print(f"Failed: {failed}")
    print()
    
    if failed == 0:
        print("All tests passed!")
    else:
        print("Some tests failed - check calculations")
    
    # Return non-zero exit code if any tests failed
    return 1 if failed > 0 else 0


if __name__ == "__main__":
    sys.exit(main())