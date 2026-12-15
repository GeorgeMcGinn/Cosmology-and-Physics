/*
 * starExamples.c - Calculate apparent magnitudes for stars from CSV file
 * Reads star data from starDistances.csv and displays calculations
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

/* Constants */
#define LIGHT_YEAR_TO_PARSEC 0.3066
#define HUMAN_EYE_LIMIT 6.5
#define MAX_STARS 50
#define MAX_LINE_LENGTH 256
#define MAX_FIELD_LENGTH 100

/* Star data structure */
typedef struct {
    char   name[MAX_FIELD_LENGTH];
    double distance;
    double abs_magnitude;
    char   notes[MAX_FIELD_LENGTH];
    double app_magnitude;
    int    visible;
} StarData;

/* Function prototypes */
int read_csv_file(const char *filename, StarData stars[], int *count);
int parse_csv_line(char *line, char fields[][MAX_FIELD_LENGTH], int max_fields);
void trim_string(char *str);
void calculate_apparent_magnitude(StarData *star);

/* Main function */
int main() {
    StarData stars[MAX_STARS];
    int star_count = 0;
    int visible_count = 0;
    
    /* Read CSV file */
    if (!read_csv_file("starDistances.csv", stars, &star_count)) {
        fprintf(stderr, "Error: Could not read starDistances.csv\n");
        fprintf(stderr, "Make sure the file exists in the current directory.\n");
        return 1;
    }
    
    /* Display header */
    printf("Star Magnitude Calculations from CSV Data\n");
    printf("=========================================\n\n");
    printf("%-24s %12s %8s %8s %8s  %-50s\n", 
           "Star Name", "Distance(ly)", "Abs.Mag", "App.Mag", "Visible", "Notes");
    printf("%s\n", "--------------------------------------------------------------------------------------------------------");
    
    /* Process and display each star */
    for (int i = 0; i < star_count; i++) {
        /* Calculate apparent magnitude and visibility */
        calculate_apparent_magnitude(&stars[i]);
        
        /* Count visible stars */
        if (stars[i].visible) {
            visible_count++;
        }
        
        /* Display results */
        printf("%-24.24s %12.2f %8.2f %8.2f %8s  %-50.50s\n",
               stars[i].name,
               stars[i].distance,
               stars[i].abs_magnitude,
               stars[i].app_magnitude,
               stars[i].visible ? "Yes" : "No",
               stars[i].notes);
    }
    
    /* Summary statistics */
    printf("\nSummary:\n");
    printf("--------\n");
    printf("Total stars processed: %d\n", star_count);
    printf("Visible to naked eye:  %d\n", visible_count);
    printf("Requires telescope:    %d\n", star_count - visible_count);
    
    printf("\nNotes:\n");
    printf("- Absolute magnitude is how bright the star would appear at 10 parsecs\n");
    printf("- Apparent magnitude is how bright it appears from Earth\n");
    printf("- Lower numbers = brighter stars (negative = very bright)\n");
    printf("- Human eye limit is approximately magnitude +6.5\n");
    
    return 0;
}

/* Read star data from CSV file */
int read_csv_file(const char *filename, StarData stars[], int *count) {
    FILE *file;
    char line[MAX_LINE_LENGTH];
    char fields[4][MAX_FIELD_LENGTH];
    int line_num = 0;
    int field_count;
    
    *count = 0;
    
    /* Open file */
    file = fopen(filename, "r");
    if (!file) {
        return 0;
    }
    
    /* Read each line */
    while (fgets(line, sizeof(line), file) && *count < MAX_STARS) {
        line_num++;
        
        /* Skip header line */
        if (line_num == 1 && strstr(line, "Star Name")) {
            continue;
        }
        
        /* Parse CSV line */
        field_count = parse_csv_line(line, fields, 4);
        
        if (field_count >= 3) {
            /* Store star data */
            strncpy(stars[*count].name, fields[0], MAX_FIELD_LENGTH - 1);
            stars[*count].name[MAX_FIELD_LENGTH - 1] = '\0';
            stars[*count].distance = atof(fields[1]);
            stars[*count].abs_magnitude = atof(fields[2]);
            
            if (field_count >= 4) {
                strncpy(stars[*count].notes, fields[3], MAX_FIELD_LENGTH - 1);
                stars[*count].notes[MAX_FIELD_LENGTH - 1] = '\0';
            } else {
                stars[*count].notes[0] = '\0';
            }
            
            (*count)++;
        }
    }
    
    fclose(file);
    return 1;
}

/* Parse a CSV line into fields */
int parse_csv_line(char *line, char fields[][MAX_FIELD_LENGTH], int max_fields) {
    int field_num = 0;
    int in_quotes = 0;
    char *current_field = fields[0];
    int field_pos = 0;
    
    /* Clear fields */
    for (int i = 0; i < max_fields; i++) {
        fields[i][0] = '\0';
    }
    
    /* Parse character by character */
    for (int i = 0; line[i] != '\0' && line[i] != '\n' && field_num < max_fields; i++) {
        if (line[i] == '"') {
            in_quotes = !in_quotes;
        } else if (line[i] == ',' && !in_quotes) {
            /* End of field */
            current_field[field_pos] = '\0';
            trim_string(fields[field_num]);
            field_num++;
            if (field_num < max_fields) {
                current_field = fields[field_num];
                field_pos = 0;
            }
        } else if (field_pos < MAX_FIELD_LENGTH - 1) {
            current_field[field_pos++] = line[i];
        }
    }
    
    /* Store last field */
    if (field_pos > 0 && field_num < max_fields) {
        current_field[field_pos] = '\0';
        trim_string(fields[field_num]);
        field_num++;
    }
    
    return field_num;
}

/* Trim whitespace from string */
void trim_string(char *str) {
    char *start = str;
    char *end;
    
    /* Trim leading whitespace */
    while (*start == ' ' || *start == '\t' || *start == '\r') {
        start++;
    }
    
    /* Trim trailing whitespace */
    end = start + strlen(start) - 1;
    while (end > start && (*end == ' ' || *end == '\t' || *end == '\r')) {
        end--;
    }
    *(end + 1) = '\0';
    
    /* Move trimmed string to beginning */
    if (start != str) {
        memmove(str, start, strlen(start) + 1);
    }
}

/* Calculate apparent magnitude and visibility */
void calculate_apparent_magnitude(StarData *star) {
    double distance_parsecs = star->distance * LIGHT_YEAR_TO_PARSEC;
    double log_term = log10(distance_parsecs);
    
    star->app_magnitude = star->abs_magnitude + 5.0 * log_term - 5.0;
    star->visible = (star->app_magnitude <= HUMAN_EYE_LIMIT) ? 1 : 0;
}