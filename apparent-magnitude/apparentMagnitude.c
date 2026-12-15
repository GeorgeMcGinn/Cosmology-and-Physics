/*
 * apparentMagnitude.c - Calculate the apparent magnitude of a star from a given distance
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
 *   ./apparentMagnitude [-d distance] [-m magnitude]
 *
 * Examples:
 *   ./apparentMagnitude                      - Uses default values (Sun at 90 light years)
 *   ./apparentMagnitude -d 100               - Calculates for 100 light years with default M_v
 *   ./apparentMagnitude -d 50 -m 4.83        - Calculates for 50 light years with M_v = 4.83
 */

#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include <getopt.h>

/* Constants */
#define LIGHT_YEAR_TO_PARSEC 0.3066  /* Conversion factor from light years to parsecs */
#define HUMAN_EYE_LIMIT 6.5          /* Upper magnitude limit for human eye under ideal conditions */
#define HUMAN_PUPIL_DIAMETER 7       /* Dark-adapted human pupil diameter in millimeters */

/* Structure to hold calculation results */
typedef struct {
    double distance_parsecs;
    double log_term;
    double apparent_magnitude;
} MagnitudeResult;

/* Structure to hold telescope recommendation */
typedef struct {
    int practical_size;
    char description[100];
} TelescopeRecommendation;

/**
 * Calculate the apparent magnitude of a star using the distance-magnitude formula.
 * 
 * @param distance_light_years Distance to the star in light years
 * @param absolute_magnitude Absolute magnitude of the star
 * @return MagnitudeResult structure containing calculated values
 */
MagnitudeResult calculate_apparent_magnitude(double distance_light_years, double absolute_magnitude) {
    MagnitudeResult result;
    
    /* Convert distance from light years to parsecs */
    result.distance_parsecs = distance_light_years * LIGHT_YEAR_TO_PARSEC;
    
    /* Calculate the logarithm term */
    result.log_term = log10(result.distance_parsecs);
    
    /* Calculate apparent magnitude using the formula: m_v = M_v + 5 * log10(d) - 5 */
    result.apparent_magnitude = absolute_magnitude + 5.0 * result.log_term - 5.0;
    
    return result;
}

/**
 * Calculate the minimum telescope diameter needed to see a star of given magnitude.
 * 
 * Uses the formula: D = 7 * 10^((m - 6.5)/5)
 * Where D is diameter in mm, m is apparent magnitude
 * 
 * @param apparent_magnitude The apparent magnitude of the star
 * @return Minimum telescope diameter in millimeters
 */
double calculate_minimum_telescope_diameter(double apparent_magnitude) {
    if (apparent_magnitude <= HUMAN_EYE_LIMIT) {
        return 0;  /* Visible to naked eye */
    }
    
    /* Formula: m_limit = 6.5 + 5 * log10(D/7) */
    /* Rearranged: D = 7 * 10^((m - 6.5)/5) */
    double diameter_mm = HUMAN_PUPIL_DIAMETER * pow(10, (apparent_magnitude - HUMAN_EYE_LIMIT) / 5);
    
    return diameter_mm;
}

/**
 * Provide practical telescope recommendations based on calculated minimum diameter.
 * 
 * @param diameter_mm Minimum theoretical diameter in millimeters
 * @return TelescopeRecommendation structure
 */
TelescopeRecommendation get_telescope_recommendation(double diameter_mm) {
    TelescopeRecommendation rec;
    
    if (diameter_mm == 0) {
        rec.practical_size = 0;
        strcpy(rec.description, "No telescope needed - visible to naked eye");
    } else if (diameter_mm <= 25) {
        rec.practical_size = 50;
        strcpy(rec.description, "Small telescope or large binoculars (50-60mm) - theoretical minimum very small");
    } else if (diameter_mm <= 50) {
        rec.practical_size = 60;
        strcpy(rec.description, "Small telescope (60-80mm)");
    } else if (diameter_mm <= 100) {
        rec.practical_size = 114;
        strcpy(rec.description, "Medium telescope (100-114mm)");
    } else if (diameter_mm <= 200) {
        rec.practical_size = 200;
        strcpy(rec.description, "Large amateur telescope (150-200mm)");
    } else {
        rec.practical_size = (int)(diameter_mm + 50);
        sprintf(rec.description, "Very large telescope (%dmm+)", (int)diameter_mm);
    }
    
    return rec;
}

/**
 * Calculate and display the step-by-step results of the apparent magnitude calculation.
 * 
 * @param distance_light_years Distance to the star in light years
 * @param absolute_magnitude Absolute magnitude of the star
 */
void display_results(double distance_light_years, double absolute_magnitude) {
    /* Perform calculation */
    MagnitudeResult result = calculate_apparent_magnitude(distance_light_years, absolute_magnitude);
    
    /* Calculate telescope requirements */
    double min_diameter = calculate_minimum_telescope_diameter(result.apparent_magnitude);
    TelescopeRecommendation telescope_rec = get_telescope_recommendation(min_diameter);
    
    /* Display the calculation step by step */
    printf("--------------------------------------------------------------\n");
    printf("Calculating apparent magnitude for a star at %.2f light years\n", distance_light_years);
    printf("--------------------------------------------------------------\n");
    printf("1. Convert distance to parsecs: %.2f × %.4f = %.4f parsecs\n", 
           distance_light_years, LIGHT_YEAR_TO_PARSEC, result.distance_parsecs);
    printf("2. Calculate log10(%.4f) = %.4f\n", result.distance_parsecs, result.log_term);
    printf("3. Apply formula: m_v = M_v + 5 × log10(d) - 5\n");
    printf("   m_v = %.2f + 5 × %.4f - 5\n", absolute_magnitude, result.log_term);
    printf("   m_v = %.2f + %.4f - 5\n", absolute_magnitude, 5.0 * result.log_term);
    printf("   m_v = %.4f\n", result.apparent_magnitude);
    printf("\nResults:\n");
    printf("- Star's absolute magnitude (M_v): %.2f\n", absolute_magnitude);
    printf("- Distance: %.2f light years (%.4f parsecs)\n", 
           distance_light_years, result.distance_parsecs);
    printf("- Apparent magnitude (m_v): %.4f\n", result.apparent_magnitude);
    
    /* Visibility assessment */
    printf("\nVisibility to human eye:\n");
    if (result.apparent_magnitude <= HUMAN_EYE_LIMIT) {
        printf("✓ The star would be visible to the human eye under ideal conditions.\n");
        printf("  (Human eye can typically see stars with magnitude up to +%.1f)\n", HUMAN_EYE_LIMIT);
    } else {
        printf("✗ The star would NOT be visible to the naked human eye.\n");
        printf("  (Human eye can typically see stars with magnitude up to +%.1f)\n", HUMAN_EYE_LIMIT);
        printf("  A telescope would be needed to observe this star.\n");
    }
    
    /* Telescope requirements */
    printf("\nTelescope requirements:\n");
    if (min_diameter == 0) {
        printf("• No telescope needed - visible to naked eye under dark skies\n");
    } else {
        printf("• Theoretical minimum aperture: %.1fmm\n", min_diameter);
        printf("• Practical recommendation: %s\n", telescope_rec.description);
        
        /* Additional context for very faint stars */
        if (result.apparent_magnitude > 10) {
            printf("• Note: Magnitude %.1f is quite faint and may require\n", result.apparent_magnitude);
            printf("  excellent viewing conditions and experience to locate\n");
        }
        
        /* Examples of telescope types */
        if (telescope_rec.practical_size <= 80) {
            printf("• Examples: Small refractor, maksutov-cassegrain, or large binoculars\n");
        } else if (telescope_rec.practical_size <= 114) {
            printf("• Examples: Small to medium Newtonian, SCT, or refractor\n");
        } else if (telescope_rec.practical_size <= 200) {
            printf("• Examples: Medium Newtonian reflector or Schmidt-Cassegrain\n");
        } else {
            printf("• Examples: Large Dobsonian reflector or professional equipment\n");
        }
    }
}

/**
 * Display usage information
 */
void print_usage(char *program_name) {
    printf("Usage: %s [-d distance] [-m magnitude]\n", program_name);
    printf("\nOptions:\n");
    printf("  -d, --distance DISTANCE   Distance to the star in light years (default: 90.0)\n");
    printf("  -m, --magnitude MAGNITUDE Absolute magnitude of the star (default: 4.83 for the Sun)\n");
    printf("  -h, --help               Show this help message\n");
    printf("\nExamples:\n");
    printf("  %s                      Uses default values (Sun at 90 light years)\n", program_name);
    printf("  %s -d 100               Calculates for 100 light years with default M_v\n", program_name);
    printf("  %s -d 50 -m 4.83        Calculates for 50 light years with M_v = 4.83\n", program_name);
}

/**
 * Main function - parse command-line arguments and run the program
 */
int main(int argc, char *argv[]) {
    double distance = 90.0;      /* Default distance in light years */
    double magnitude = 4.83;     /* Default absolute magnitude (Sun) */
    
    int opt;
    static struct option long_options[] = {
        {"distance", required_argument, 0, 'd'},
        {"magnitude", required_argument, 0, 'm'},
        {"help", no_argument, 0, 'h'},
        {0, 0, 0, 0}
    };
    
    /* Parse command-line arguments */
    while ((opt = getopt_long(argc, argv, "d:m:h", long_options, NULL)) != -1) {
        switch (opt) {
            case 'd':
                distance = atof(optarg);
                if (distance <= 0) {
                    fprintf(stderr, "Error: Distance must be a positive number\n");
                    return 1;
                }
                break;
            case 'm':
                magnitude = atof(optarg);
                break;
            case 'h':
                print_usage(argv[0]);
                return 0;
            default:
                print_usage(argv[0]);
                return 1;
        }
    }
    
    /* Display results */
    display_results(distance, magnitude);
    
    return 0;
}