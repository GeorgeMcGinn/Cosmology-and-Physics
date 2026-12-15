#!/usr/bin/env python3
"""
starExamples.py - Calculate apparent magnitudes for stars from CSV file
Reads star data from starDistances.csv and displays calculations
"""

import csv
import math
import sys
from typing import List, Tuple

# Constants
LIGHT_YEAR_TO_PARSEC = 0.3066
HUMAN_EYE_LIMIT = 6.5


class Star:
    """Class to hold star data and calculations."""
    
    def __init__(self, name: str, distance: float, abs_magnitude: float, notes: str = ""):
        self.name = name
        self.distance = distance
        self.abs_magnitude = abs_magnitude
        self.notes = notes
        self.app_magnitude = 0.0
        self.visible = False
        self.calculate_apparent_magnitude()
    
    def calculate_apparent_magnitude(self):
        """Calculate apparent magnitude and visibility."""
        distance_parsecs = self.distance * LIGHT_YEAR_TO_PARSEC
        log_term = math.log10(distance_parsecs)
        self.app_magnitude = self.abs_magnitude + 5.0 * log_term - 5.0
        self.visible = self.app_magnitude <= HUMAN_EYE_LIMIT


def read_csv_file(filename: str) -> List[Star]:
    """Read star data from CSV file."""
    stars = []
    
    try:
        with open(filename, 'r', encoding='utf-8') as file:
            reader = csv.DictReader(file)
            
            for row in reader:
                try:
                    name = row.get('Star Name', '').strip()
                    distance = float(row.get('Distance (ly)', 0))
                    abs_magnitude = float(row.get('Absolute Magnitude', 0))
                    notes = row.get('Notes', '').strip()
                    
                    if name and distance > 0:
                        star = Star(name, distance, abs_magnitude, notes)
                        stars.append(star)
                except ValueError as e:
                    print(f"Warning: Skipping invalid row: {row}")
                    
    except FileNotFoundError:
        print(f"Error: Could not find {filename}")
        print("Make sure the file exists in the current directory.")
        sys.exit(1)
    except Exception as e:
        print(f"Error reading CSV file: {e}")
        sys.exit(1)
    
    return stars


def display_table(stars: List[Star]):
    """Display formatted table of star data."""
    # Header
    print("Star Magnitude Calculations from CSV Data")
    print("=========================================")
    print()
    print(f"{'Star Name':<24} {'Distance(ly)':>12} {'Abs.Mag':>8} {'App.Mag':>8} {'Visible':>8}  {'Notes':<50}")
    print("-" * 106)
    
    # Data rows
    for star in stars:
        visible_text = "Yes" if star.visible else "No"
        print(f"{star.name:<24} {star.distance:>12.2f} {star.abs_magnitude:>8.2f} "
              f"{star.app_magnitude:>8.2f} {visible_text:>8}  {star.notes:<50}")


def display_summary(stars: List[Star]):
    """Display summary statistics."""
    visible_count = sum(1 for star in stars if star.visible)
    
    print("\nSummary:")
    print("--------")
    print(f"Total stars processed: {len(stars)}")
    print(f"Visible to naked eye:  {visible_count}")
    print(f"Requires telescope:    {len(stars) - visible_count}")
    
    print("\nNotes:")
    print("- Absolute magnitude is how bright the star would appear at 10 parsecs")
    print("- Apparent magnitude is how bright it appears from Earth")
    print("- Lower numbers = brighter stars (negative = very bright)")
    print("- Human eye limit is approximately magnitude +6.5")


def main():
    """Main program function."""
    # Read star data from CSV
    stars = read_csv_file("starDistances.csv")
    
    if not stars:
        print("No valid star data found in CSV file.")
        return 1
    
    # Display results
    display_table(stars)
    display_summary(stars)
    
    # Optional: Display additional statistics
    if len(stars) > 0:
        brightest = min(stars, key=lambda s: s.app_magnitude)
        faintest = max(stars, key=lambda s: s.app_magnitude)
        nearest = min(stars, key=lambda s: s.distance)
        farthest = max(stars, key=lambda s: s.distance)
        
        print("\nAdditional Statistics:")
        print("---------------------")
        print(f"Brightest star: {brightest.name} (magnitude {brightest.app_magnitude:.2f})")
        print(f"Faintest star:  {faintest.name} (magnitude {faintest.app_magnitude:.2f})")
        print(f"Nearest star:   {nearest.name} ({nearest.distance:.2f} ly)")
        print(f"Farthest star:  {farthest.name} ({farthest.distance:.2f} ly)")
    
    return 0


if __name__ == "__main__":
    sys.exit(main())