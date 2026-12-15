# Star Magnitude Examples

This directory contains example programs that read star data from a CSV file and calculate apparent magnitudes for multiple stars.

## Files

- `starDistances.csv` - Input data file containing star information
- `starExamples.bas` - QB64 version that reads CSV and displays results
- `starExamples.c` - C version with CSV parsing
- `starExamples.py` - Python version using csv module
- `run_examples.sh` - Unix/Linux script to run examples
- `run_examples.bat` - Windows batch file to run examples

## CSV File Format

The `starDistances.csv` file should have the following columns:
- **Star Name** - Name of the star
- **Distance (ly)** - Distance from Earth in light years
- **Absolute Magnitude** - Intrinsic brightness at 10 parsecs
- **Notes** - Additional information about the star

Example:
```csv
Star Name,Distance (ly),Absolute Magnitude,Notes
Sun (Sol),0.00001581251,4.83,Our star
Proxima Centauri,4.24,15.53,Nearest star to Sun
Alpha Centauri A,4.37,4.38,Nearest Sun-like star
Alpha Centauri B,4.37,5.71,Binary companion
Sirius A,8.66,1.42,Brightest star in night sky
Sirius B,8.66,11.18,White dwarf companion
40 Eridani A,16.26,4.4,Vulcan's star (Star Trek)
...
```

## Running the Examples

### Quick Start (All platforms)

```bash
# Unix/Linux/macOS
chmod +x run_examples.sh
./run_examples.sh

# Windows
run_examples.bat
```

### Individual Languages

#### Python
```bash
python3 starExamples.py
# or
python starExamples.py
```

#### C
```bash
gcc -o starExamples starExamples.c -lm
./starExamples
```

#### QB64
```bash
qb64 -x starExamples.bas -o starExamplesQB64
./starExamplesQB64
```

## Sample Output

```
Star Magnitude Calculations from CSV Data
=========================================

Star Name                Distance(ly)  Abs.Mag  App.Mag  Visible  Notes                                             
--------------------------------------------------------------------------------------------------------
Sun (Sol)                        0.00     4.83   -26.74      Yes  Our star                                          
Proxima Centauri                 4.24    15.53    11.10       No  Nearest star to Sun                               
Alpha Centauri A                 4.37     4.38     0.02      Yes  Nearest Sun-like star                             
Alpha Centauri B                 4.37     5.71     1.35      Yes  Binary companion                                  
Sirius A                         8.66     1.42    -1.46      Yes  Brightest star in night sky                       
Sirius B                         8.66    11.18     8.30       No  White dwarf companion                             
40 Eridani A                    16.26     4.40     2.89      Yes  Vulcan's star (Star Trek)                         
Vega                            25.04     0.58     0.01      Yes  Former pole star                                  
Arcturus                        36.70    -0.31    -0.05      Yes  Orange giant                                      
Betelgeuse                     640.00    -5.85     0.61      Yes  Red supergiant                                    
Rigel                          860.00    -7.84    -0.73      Yes  Blue supergiant                                   
Polaris                        433.00     3.20     8.82       No  Current pole star                                 
Canopus                        310.00    -5.71    -0.82      Yes  Second brightest star                             
Altair                          16.73     2.21     0.76      Yes  Part of Summer Triangle                           
Deneb                         2616.00    -8.38     1.14      Yes  Most distant first magnitude star                 
Sun from Risa                   90.00     4.83     7.03       No  Star Trek: Enterprise example                     
Sun from Alpha Centauri          4.37     4.83     0.47      Yes  How we appear to nearest star                     
Sun from Vulcan                 16.00     4.83     3.28      Yes  How we appear from Spock's home                   

Summary:
--------
Total stars processed: 18
Visible to naked eye:  14
Requires telescope:    4

Notes:
- Absolute magnitude is how bright the star would appear at 10 parsecs
- Apparent magnitude is how bright it appears from Earth
- Lower numbers = brighter stars (negative = very bright)
- Human eye limit is approximately magnitude +6.5
```

## Features

All versions include:
- CSV file parsing
- Apparent magnitude calculation
- Visibility determination (magnitude ≤ 6.5)
- Formatted table output
- Summary statistics
- Notes column display

The Python version additionally shows:
- Brightest/faintest stars
- Nearest/farthest stars

## Adding New Stars

To add new stars to the examples:
1. Edit `starDistances.csv`
2. Add a new line with: `Star Name,Distance,Absolute Magnitude,Notes`
3. Run any of the example programs

## Understanding the Output

- **Absolute Magnitude**: How bright the star would appear at 10 parsecs (32.6 light years)
- **Apparent Magnitude**: How bright the star appears from Earth
- **Visible?**: Whether the star can be seen with the naked eye (magnitude ≤ 6.5)
- **Lower numbers = brighter**: Negative magnitudes are very bright

## Troubleshooting

### "File not found" error
- Ensure `starDistances.csv` is in the same directory as the program
- Check file permissions

### Compilation errors
- C: Ensure you link the math library with `-lm`
- QB64: Use QB64 Phoenix Edition for best compatibility

### Incorrect calculations
- Verify the CSV data format
- Check for extra spaces or quotes in the data
- Ensure numeric fields contain valid numbers

<div style="text-align: center">⁂</div>