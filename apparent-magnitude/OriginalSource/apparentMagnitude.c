/**
 * apparentMagnitude - Calculate the apparent magnitude of a star from a given distance
 * 
 * This program implements the magnitude-distance formula:
 *    m_v = M_v + 5 * log10(d) - 5
 * 
 * Where:
 *   - m_v is the apparent magnitude (what we're calculating)
 *   - M_v is the absolute magnitude of the star
 *   - d is the distance in parsecs
 *
 * Usage:
 *   ./apparentMagnitude [distance_light_years] [absolute_magnitude] [is_visible]
 *
 * Examples:
 *   ./apparentMagnitude             - Uses default values (Sun at 90 light years)
 *   ./apparentMagnitude 100         - Calculates for 100 light years with default M_v
 *   ./apparentMagnitude 50 4.83     - Calculates for 50 light years with M_v = 4.83
 * 
 * To compile: gcc -o apparentMagnitude apparentMagnitude.c -lm
 */

#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>

// Constants
#define LIGHT_YEAR_TO_PARSEC 0.3066  // Conversion factor from light years to parsecs
#define HUMAN_EYE_LIMIT 6.5          // Upper magnitude limit for human eye under ideal conditions

void print_usage(const char* program_name) {
    printf("Usage: %s [distance_light_years] [absolute_magnitude] [is_visible]\n\n", program_name);
    printf("Calculate the apparent magnitude of a star from a given distance.\n\n");
    printf("Arguments:\n");
    printf("  distance_light_years  - Distance to the star in light years (default: 90)\n");
    printf("  absolute_magnitude    - Absolute magnitude of the star (default: 4.83 for the Sun)\n");
    printf("  is_visible            - Set to 1 to check visibility to human eye (default: 0)\n\n");
    printf("Examples:\n");
    printf("  %s                - Uses default values (Sun at 90 light years)\n", program_name);
    printf("  %s 100            - Calculates for 100 light years with default M_v\n", program_name);
    printf("  %s 50 4.83        - Calculates for 50 light years with M_v = 4.83\n", program_name);
}

int main(int argc, char *argv[]) {
    // Default values based on the Sun
    double absolute_magnitude = 4.83;     // M_v of the Sun
    double distance_light_years = 90.0;   // Default distance in light years
    
    // Check if help was requested
    if (argc > 1 && (strcmp(argv[1], "-h") == 0 || strcmp(argv[1], "--help") == 0)) {
        print_usage(argv[0]);
        return 0;
    }
    
    // Parse command-line arguments
    if (argc > 1) {
        char* endptr;
        double arg_val = strtod(argv[1], &endptr);
        
        // Check if conversion was successful
        if (*endptr == '\0' && arg_val > 0) {
            distance_light_years = arg_val;
        } else {
            printf("Error: Invalid distance value '%s'. Must be a positive number.\n", argv[1]);
            return 1;
        }
    }
    
    if (argc > 2) {
        char* endptr;
        double arg_val = strtod(argv[2], &endptr);
        
        // Check if conversion was successful
        if (*endptr == '\0') {
            absolute_magnitude = arg_val;
        } else {
            printf("Error: Invalid absolute magnitude value '%s'. Must be a number.\n", argv[2]);
            return 1;
        }
    }
    
//    if (argc > 3) {
//        check_visibility = atoi(argv[3]) != 0;
//    }
    
    // Convert distance from light years to parsecs
    double distance_parsecs = distance_light_years * LIGHT_YEAR_TO_PARSEC;
    
    // Calculate apparent magnitude using the formula: m_v = M_v + 5 * log10(d) - 5
    double log_term = log10(distance_parsecs);
    double apparent_magnitude = absolute_magnitude + 5.0 * log_term - 5.0;
    
    // Display the calculation step by step
    printf("--------------------------------------------------------------\n");
    printf("Calculating apparent magnitude for a star at %.2f light years\n", distance_light_years);
    printf("--------------------------------------------------------------\n");
    printf("1. Convert distance to parsecs: %.2f × %.4f = %.4f parsecs\n", 
           distance_light_years, LIGHT_YEAR_TO_PARSEC, distance_parsecs);
    printf("2. Calculate log10(%.4f) = %.4f\n", distance_parsecs, log_term);
    printf("3. Apply formula: m_v = M_v + 5 × log10(d) - 5\n");
    printf("   m_v = %.2f + 5 × %.4f - 5\n", absolute_magnitude, log_term);
    printf("   m_v = %.2f + %.4f - 5\n", absolute_magnitude, 5.0 * log_term);
    printf("   m_v = %.4f\n", apparent_magnitude);
    printf("\nResults:\n");
    printf("- Star's absolute magnitude (M_v): %.2f\n", absolute_magnitude);
    printf("- Distance: %.2f light years (%.4f parsecs)\n", distance_light_years, distance_parsecs);
    printf("- Apparent magnitude (m_v): %.4f\n", apparent_magnitude);
    
    // Check if visible to the human eye
    printf("\nVisibility to human eye:\n");
    if (apparent_magnitude <= HUMAN_EYE_LIMIT) {
        printf("✓ The star would be visible to the human eye under ideal conditions.\n");
        printf("  (Human eye can typically see stars with magnitude up to +%.1f)\n", HUMAN_EYE_LIMIT);
    } else {
        printf("✗ The star would NOT be visible to the naked human eye.\n");
        printf("  (Human eye can typically see stars with magnitude up to +%.1f)\n", HUMAN_EYE_LIMIT);
        printf("  A telescope would be needed to observe this star.\n");
    }
    
    return 0;
}