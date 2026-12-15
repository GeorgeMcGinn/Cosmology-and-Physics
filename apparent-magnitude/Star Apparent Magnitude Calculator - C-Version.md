# Star Apparent Magnitude Calculator - C Version

A C program that calculates the apparent magnitude of a star from a given distance and determines telescope requirements for observation.

## Features

- Calculates apparent magnitude using the distance-magnitude formula: `m_v = M_v + 5 * log10(d) - 5`
- Converts distances from light years to parsecs
- Determines if a star is visible to the naked eye
- Provides telescope recommendations for observing faint stars
- Shows step-by-step calculations

## Compilation

### Using Make
```bash
make
```

### Manual Compilation
```bash
gcc -O2 -o apparentMagnitude apparentMagnitude.c -lm
```

Note: The `-lm` flag is required to link the math library.

## Usage

```bash
./apparentMagnitude [-d distance] [-m magnitude]
```

### Options

- `-d, --distance DISTANCE`: Distance to the star in light years (default: 90.0)
- `-m, --magnitude MAGNITUDE`: Absolute magnitude of the star (default: 4.83 for the Sun)
- `-h, --help`: Show help message

### Examples

1. **Default calculation** (Sun at 90 light years):
2. 
   ```bash
   ./apparentMagnitude
   ```

3. **Star at 100 light years** with default absolute magnitude:
4. 
   ```bash
   ./apparentMagnitude -d 100
   ```

5. **Specific star** at 50 light years with absolute magnitude 4.83:
6. 
   ```bash
   ./apparentMagnitude -d 50 -m 4.83
   ```

7. **Run example calculations**:
8. 
   ```bash
   make examples
   ```
   
   **Output from `make examples`:**

```text
   === Example 1: Default (Sun at 90 light years) ===
--------------------------------------------------------------
Calculating apparent magnitude for a star at 90.00 light years
--------------------------------------------------------------
1. Convert distance to parsecs: 90.00 × 0.3066 = 27.5940 parsecs
2. Calculate log10(27.5940) = 1.4408
3. Apply formula: m_v = M_v + 5 × log10(d) - 5
   m_v = 4.83 + 5 × 1.4408 - 5
   m_v = 4.83 + 7.2041 - 5
   m_v = 7.0341

Results:
- Star's absolute magnitude (M_v): 4.83
- Distance: 90.00 light years (27.5940 parsecs)
- Apparent magnitude (m_v): 7.0341

Visibility to human eye:
✗ The star would NOT be visible to the naked human eye.
  (Human eye can typically see stars with magnitude up to +6.5)
  A telescope would be needed to observe this star.

Telescope requirements:
• Theoretical minimum aperture: 9.0mm
• Practical recommendation: Small telescope or large binoculars (50-60mm) - theoretical minimum very small
• Examples: Small refractor, maksutov-cassegrain, or large binoculars

=== Example 2: Bright star at 50 light years ===
--------------------------------------------------------------
Calculating apparent magnitude for a star at 50.00 light years
--------------------------------------------------------------
1. Convert distance to parsecs: 50.00 × 0.3066 = 15.3300 parsecs
2. Calculate log10(15.3300) = 1.1855
3. Apply formula: m_v = M_v + 5 × log10(d) - 5
   m_v = 1.00 + 5 × 1.1855 - 5
   m_v = 1.00 + 5.9277 - 5
   m_v = 1.9277

Results:
- Star's absolute magnitude (M_v): 1.00
- Distance: 50.00 light years (15.3300 parsecs)
- Apparent magnitude (m_v): 1.9277

Visibility to human eye:
✓ The star would be visible to the human eye under ideal conditions.
  (Human eye can typically see stars with magnitude up to +6.5)

Telescope requirements:
• No telescope needed - visible to naked eye under dark skies

=== Example 3: Faint star at 200 light years ===
--------------------------------------------------------------
Calculating apparent magnitude for a star at 200.00 light years
--------------------------------------------------------------
1. Convert distance to parsecs: 200.00 × 0.3066 = 61.3200 parsecs
2. Calculate log10(61.3200) = 1.7876
3. Apply formula: m_v = M_v + 5 × log10(d) - 5
   m_v = 8.00 + 5 × 1.7876 - 5
   m_v = 8.00 + 8.9380 - 5
   m_v = 11.9380

Results:
- Star's absolute magnitude (M_v): 8.00
- Distance: 200.00 light years (61.3200 parsecs)
- Apparent magnitude (m_v): 11.9380

Visibility to human eye:
✗ The star would NOT be visible to the naked human eye.
  (Human eye can typically see stars with magnitude up to +6.5)
  A telescope would be needed to observe this star.

Telescope requirements:
• Theoretical minimum aperture: 85.6mm
• Practical recommendation: Medium telescope (100-114mm)
• Note: Magnitude 11.9 is quite faint and may require
  excellent viewing conditions and experience to locate
• Examples: Small to medium Newtonian, SCT, or refractor
```


## Understanding the Output

The program provides:

1. **Step-by-step calculation** showing the conversion and formula application
2. **Results summary** with absolute magnitude, distance, and apparent magnitude
3. **Visibility assessment** indicating if the star is visible to the naked eye
4. **Telescope requirements** including theoretical minimum aperture and practical recommendations

### Magnitude Scale
 
- Lower numbers = brighter stars
- Human eye limit: approximately +6.5
- Brightest stars: negative magnitudes
- Faintest stars visible in large telescopes: +30 or fainter

## Constants Used

- Light year to parsec conversion: 0.3066
- Human eye magnitude limit: 6.5
- Dark-adapted human pupil diameter: 7mm

<div style="text-align: center">⁂</div>