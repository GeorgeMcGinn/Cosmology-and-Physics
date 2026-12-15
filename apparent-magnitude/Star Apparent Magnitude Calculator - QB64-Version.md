# Star Apparent Magnitude Calculator - QB64 Version

A QB64 implementation of the star apparent magnitude calculator that determines how bright a star appears from Earth and what telescope equipment is needed to observe it.

## Requirements

- QB64 (QB64 Phoenix Edition recommended) - Download from [https://qb64phoenix.com](https://qb64phoenix.com)
- Windows, Linux, or macOS

## Installation

1. Install QB64 if you haven't already
2. Save `apparentMagnitude.bas` to your desired directory
3. Compile using one of the methods below

## Compilation

### Method 1: Using QB64 IDE

1. Open QB64
2. Load `apparentMagnitude.bas` (File → Open)
3. Compile and run (F5) or just compile (F11)

### Method 2: Command Line

```bash
qb64 -x star_apparent_magnitude.bas -o star_magnitude.exe
```

### Method 3: Using Batch File (Windows)

```batch
compile_and_run.bat
```

## Usage

```
apparentMagnitude.exe [distance] [magnitude]
```

### Arguments

- `distance`: Distance to the star in light years (default: 90.0)
- `magnitude`: Absolute magnitude of the star (default: 4.83 for the Sun)

### Examples

1. **Default calculation** (Sun at 90 light years):
   ```
   apparentMagnitude.exe
   ```

2. **Star at 100 light years** with default absolute magnitude:
   ```
   apparentMagnitude.exe 100
   ```

3. **Specific star** at 50 light years with absolute magnitude 4.83:
   ```
   apparentMagnitude.exe 50 4.83
   ```

4. **Show help**:
   ```
   apparentMagnitude.exe /?
   ```

5. **Run examples** (using batch file):
   ```
   compile_and_run.bat examples
   ```

## QB64-Specific Features

This QB64 version includes:

- **CONSOLE:ONLY** To display run output in terminal
- **OPTION _EXPLICIT** for better error checking
- **Formatted output** using PRINT USING statements
- **Bullet points** using ASCII characters (CHR$)
- **Simplified command-line parsing** suitable for QB64
- **Modular design** with SUBs and FUNCTIONs

## Key Differences from C Version

1. **Command-line parsing**: Simpler positional arguments instead of getopt
2. **No structs**: Uses separate variables and SUB parameters
3. **String handling**: QB64's built-in string functions
4. **Math functions**: Uses LOG(x)/LOG(10) for LOG10
5. **Output formatting**: PRINT USING instead of printf

## Program Structure

- **Main Program**: Handles initialization and command-line parsing
- **ParseCommandLine**: Splits and processes command arguments
- **ShowHelp**: Displays usage information
- **CalculateApparentMagnitude**: Core calculation function
- **CalculateMinimumTelescopeDiameter**: Telescope size calculation
- **GetTelescopeRecommendation**: Provides practical telescope advice
- **DisplayResults**: Formats and displays all results

## Output Features

The program displays:
- Step-by-step calculations with proper formatting
- Visual indicators (✓/✗) for naked-eye visibility
- Detailed telescope recommendations
- Examples of appropriate telescope types

## Tips for QB64 Users

1. The program uses DOUBLE precision for all calculations
2. PRINT USING provides formatted numeric output
3. Command$ retrieves the entire command line as a string
4. The batch file provides an easy way to compile and run examples

## Troubleshooting

- **"QB64 not found"**: Ensure QB64 is installed and in your PATH
- **Compilation errors**: Check that you have the latest QB64 version
- **Display issues**: Some terminals may not display special characters correctly

## Original Versions

This QB64 program is a translation of:

- Python script: `apparentMagnitude.py`
- C program: `apparentMagnitude.c`

All versions maintain the same calculations and functionality.

<div style="text-align: center">⁂</div>