#!/usr/bin/env python3
"""
apparentMagnitude.py - Calculate the apparent magnitude of a star from a given distance

This program implements the magnitude-distance formula:
   m_v = M_v + 5 * log10(d) - 5

Where:
  - m_v is the apparent magnitude (what we're calculating)
  - M_v is the absolute magnitude of the star
  - d is the distance in parsecs

Usage:
  python apparentMagnitude.py [--distance DISTANCE] [--magnitude MAGNITUDE]

Examples:
  python apparentMagnitude.py                      - Uses default values (Sun at 90 light years)
  python apparentMagnitude.py --distance 100       - Calculates for 100 light years with default M_v
  python apparentMagnitude.py -d 50 -m 4.83        - Calculates for 50 light years with M_v = 4.83
"""

import argparse
import math


# Constants
LIGHT_YEAR_TO_PARSEC = 0.3066  # Conversion factor from light years to parsecs
HUMAN_EYE_LIMIT = 6.5          # Upper magnitude limit for human eye under ideal conditions
HUMAN_PUPIL_DIAMETER = 7       # Dark-adapted human pupil diameter in millimeters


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


def calculate_minimum_telescope_diameter(apparent_magnitude):
    """
    Calculate the minimum telescope diameter needed to see a star of given magnitude.
    
    Uses the formula: D = 7 * 10^((m - 6.5)/5)
    Where D is diameter in mm, m is apparent magnitude
    
    Args:
        apparent_magnitude (float): The apparent magnitude of the star
        
    Returns:
        float: Minimum telescope diameter in millimeters
    """
    if apparent_magnitude <= HUMAN_EYE_LIMIT:
        return 0  # Visible to naked eye
    
    # Formula: m_limit = 6.5 + 5 * log10(D/7)
    # Rearranged: D = 7 * 10^((m - 6.5)/5)
    diameter_mm = HUMAN_PUPIL_DIAMETER * (10 ** ((apparent_magnitude - HUMAN_EYE_LIMIT) / 5))
    
    return diameter_mm


def get_telescope_recommendation(diameter_mm):
    """
    Provide practical telescope recommendations based on calculated minimum diameter.
    
    Args:
        diameter_mm (float): Minimum theoretical diameter in millimeters
        
    Returns:
        tuple: (practical_size, description)
    """
    if diameter_mm == 0:
        return 0, "No telescope needed - visible to naked eye"
    elif diameter_mm <= 25:
        return 50, "Small telescope or large binoculars (50-60mm) - theoretical minimum very small"
    elif diameter_mm <= 50:
        return 60, "Small telescope (60-80mm)"
    elif diameter_mm <= 100:
        return 114, "Medium telescope (100-114mm)"
    elif diameter_mm <= 200:
        return 200, "Large amateur telescope (150-200mm)"
    else:
        return int(diameter_mm + 50), f"Very large telescope ({int(diameter_mm)}mm+)"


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
    
    # Calculate telescope requirements
    min_diameter = calculate_minimum_telescope_diameter(apparent_magnitude)
    practical_size, telescope_desc = get_telescope_recommendation(min_diameter)
    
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
    
    # Visibility assessment
    print("\nVisibility to human eye:")
    if apparent_magnitude <= HUMAN_EYE_LIMIT:
        print(f"✓ The star would be visible to the human eye under ideal conditions.")
        print(f"  (Human eye can typically see stars with magnitude up to +{HUMAN_EYE_LIMIT:.1f})")
    else:
        print(f"✗ The star would NOT be visible to the naked human eye.")
        print(f"  (Human eye can typically see stars with magnitude up to +{HUMAN_EYE_LIMIT:.1f})")
        print(f"  A telescope would be needed to observe this star.")
    
    # Telescope requirements
    print("\nTelescope requirements:")
    if min_diameter == 0:
        print("• No telescope needed - visible to naked eye under dark skies")
    else:
        print(f"• Theoretical minimum aperture: {min_diameter:.1f}mm")
        print(f"• Practical recommendation: {telescope_desc}")
        
        # Additional context for very faint stars
        if apparent_magnitude > 10:
            print(f"• Note: Magnitude {apparent_magnitude:.1f} is quite faint and may require")
            print(f"  excellent viewing conditions and experience to locate")
        
        # Examples of telescope types
        if practical_size <= 80:
            print("• Examples: Small refractor, maksutov-cassegrain, or large binoculars")
        elif practical_size <= 114:
            print("• Examples: Small to medium Newtonian, SCT, or refractor")
        elif practical_size <= 200:
            print("• Examples: Medium Newtonian reflector or Schmidt-Cassegrain")
        else:
            print("• Examples: Large Dobsonian reflector or professional equipment")


def main():
    """
    Parse command-line arguments and run the program.
    """
    # Set up argument parser
    parser = argparse.ArgumentParser(
        description="Calculate the apparent magnitude of a star from a given distance and telescope requirements.",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=__doc__.split("\n\n")[2]  # Use the examples section from the module docstring
    )
    
    # Add command-line arguments
    parser.add_argument("-d", "--distance", type=float, default=90.0,
                        help="Distance to the star in light years (default: 90.0)")
    parser.add_argument("-m", "--magnitude", type=float, default=4.83,
                        help="Absolute magnitude of the star (default: 4.83 for the Sun)")
    
    # Parse arguments
    args = parser.parse_args()
    
    # Validate inputs
    if args.distance <= 0:
        parser.error("Distance must be a positive number")
    
    # Display results
    display_results(args.distance, args.magnitude)


if __name__ == "__main__":
    main()