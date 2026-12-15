#!/usr/bin/env python3
"""
star_apparent_magnitude.py - Calculate the apparent magnitude of a star from a given distance

This program implements the magnitude-distance formula:
   m_v = M_v + 5 * log10(d) - 5

Where:
  - m_v is the apparent magnitude (what we're calculating)
  - M_v is the absolute magnitude of the star
  - d is the distance in parsecs

Usage:
  python star_magnitude.py [--distance DISTANCE] [--magnitude MAGNITUDE]

Examples:
  python star_magnitude.py                      - Uses default values (Sun at 90 light years)
  python star_magnitude.py --distance 100       - Calculates for 100 light years with default M_v
  python star_magnitude.py -d 50 -m 4.83        - Calculates for 50 light years with M_v = 4.83
"""

import argparse
import math


# Constants
LIGHT_YEAR_TO_PARSEC = 0.3066  # Conversion factor from light years to parsecs
HUMAN_EYE_LIMIT = 6.5          # Upper magnitude limit for human eye under ideal conditions


def calculate_apparent_magnitude(distance_light_years, absolute_magnitude):
    """
    Calculate the apparent magnitude of a star using the distance-magnitude formula.
    
    Args:
        distance_light_years (float): Distance to the star in light years
        absolute_magnitude (float): Absolute magnitude of the star
        
    Returns:
        tuple: A tuple containing:
            - distance_parsecs (float): The distance converted to parsecs
            - log_term (float): The logarithm term from the formula
            - apparent_magnitude (float): The calculated apparent magnitude
    """
    # Convert distance from light years to parsecs
    distance_parsecs = distance_light_years * LIGHT_YEAR_TO_PARSEC
    
    # Calculate the logarithm term
    log_term = math.log10(distance_parsecs)
    
    # Calculate apparent magnitude using the formula: m_v = M_v + 5 * log10(d) - 5
    apparent_magnitude = absolute_magnitude + 5.0 * log_term - 5.0
    
    return distance_parsecs, log_term, apparent_magnitude


def display_results(distance_light_years, absolute_magnitude):
    """
    Calculate and display the step-by-step results of the apparent magnitude calculation.
    
    Args:
        distance_light_years (float): Distance to the star in light years
        absolute_magnitude (float): Absolute magnitude of the star
    """
    # Perform calculation
    distance_parsecs, log_term, apparent_magnitude = calculate_apparent_magnitude(
        distance_light_years, absolute_magnitude
    )
    
    # Display the calculation step by step
    print("--------------------------------------------------------------")
    print(f"Calculating apparent magnitude for a star at {distance_light_years:.2f} light years")
    print("--------------------------------------------------------------")
    print(f"1. Convert distance to parsecs: {distance_light_years:.2f} × {LIGHT_YEAR_TO_PARSEC:.4f} = {distance_parsecs:.4f} parsecs")
    print(f"2. Calculate log10({distance_parsecs:.4f}) = {log_term:.4f}")
    print(f"3. Apply formula: m_v = M_v + 5 × log10(d) - 5")
    print(f"   m_v = {absolute_magnitude:.2f} + 5 × {log_term:.4f} - 5")
    print(f"   m_v = {absolute_magnitude:.2f} + {5.0 * log_term:.4f} - 5")
    print(f"   m_v = {apparent_magnitude:.4f}")
    print("\nResults:")
    print(f"- Star's absolute magnitude (M_v): {absolute_magnitude:.2f}")
    print(f"- Distance: {distance_light_years:.2f} light years ({distance_parsecs:.4f} parsecs)")
    print(f"- Apparent magnitude (m_v): {apparent_magnitude:.4f}")
    
    # Check if visible to the human eye if requested
    print("\nVisibility to human eye:")
    if apparent_magnitude <= HUMAN_EYE_LIMIT:
        print(f"✓ The star would be visible to the human eye under ideal conditions.")
        print(f"  (Human eye can typically see stars with magnitude up to +{HUMAN_EYE_LIMIT:.1f})")
    else:
        print(f"✗ The star would NOT be visible to the naked human eye.")
        print(f"  (Human eye can typically see stars with magnitude up to +{HUMAN_EYE_LIMIT:.1f})")
        print(f"  A telescope would be needed to observe this star.")


def main():
    """
    Parse command-line arguments and run the program.
    """
    # Set up argument parser
    parser = argparse.ArgumentParser(
        description="Calculate the apparent magnitude of a star from a given distance.",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=__doc__.split("\n\n")[2]  # Use the examples section from the module docstring
    )
    
    # Add command-line arguments
    parser.add_argument("-d", "--distance", type=float, default=90.0,
                        help="Distance to the star in light years (default: 90.0)")
    parser.add_argument("-m", "--magnitude", type=float, default=4.83,
                        help="Absolute magnitude of the star (default: 4.83 for the Sun)")
    parser.add_argument("-v", "--check-visibility", action="store_true",
                        help="Check if the star would be visible to the human eye")
    
    # Parse arguments
    args = parser.parse_args()
    
    # Validate inputs
    if args.distance <= 0:
        parser.error("Distance must be a positive number")
    
    # Display results
    display_results(args.distance, args.magnitude)


if __name__ == "__main__":
    main()