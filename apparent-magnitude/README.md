# Star Apparent Magnitude Calculator 🌟

Calculate how bright stars appear from different distances, inspired by Star Trek: Enterprise

## 🚀 Overview

In Star Trek: Enterprise episode "Two Days and Two Nights" (S1E25), Captain Archer points out Earth's Sun (Sol) to an alien companion from the planet Risa, approximately 90 light years away. This project explores whether this scene is scientifically accurate.

**Spoiler: It is!** Sol would have an apparent magnitude of ~7.03 from Risa, just beyond naked-eye visibility, making Archer's use of a telescope both necessary and scientifically accurate.

## 📖 Full Article

Read the complete analysis: [Can Archer See The Sun From Risa?](Articles/Can%20Archer%20See%20The%20Sun%20From%20Risa.md)

## 🔧 What's Included

This repository contains three implementations of the apparent magnitude calculator:

- **Python** (`apparentMagnitude.py`) - Implementation with command-line arguments
- **C** (`apparentMagnitude.c`) - High-performance version with full getopt support
- **QB64** (`apparentMagnitude.bas`) - BASIC implementation for retro computing enthusiasts

All versions calculate:
- Apparent magnitude from any distance
- Whether the star is visible to the naked eye
- Telescope requirements for observation
- Step-by-step calculation breakdown

## 🧮 The Science

The calculator uses the magnitude-distance formula:
```
m_v = M_v + 5 × log₁₀(d) - 5
```
Where:
- `m_v` = apparent magnitude (how bright it appears)
- `M_v` = absolute magnitude (intrinsic brightness)
- `d` = distance in parsecs

## 💻 Quick Start

### Python Version

```bash
# Default: Sun at 90 light years (like in the episode)
python3 apparentMagnitude.py

# Custom distance and magnitude
python3 apparentMagnitude.py -d 50 -m 4.83

# Help
python3 apparentMagnitude.py --help
```

### C Version

```bash
# Compile
gcc -o apparentMagnitude apparentMagnitude.c -lm
# Or use make
make

# Run with defaults
./apparentMagnitude

# Custom parameters
./apparentMagnitude -d 100 -m 4.83
```

For more detailed instructions, read: [Star Apparent Magnitude Calculator - C Version](Star%20Apparent%20Magnitude%20Calculator%20-%2C-Version.md)

### QB64 Version

Simple compile and run from command line:

```bash
# Compile with QB64
qb64 -x apparentMagnitude.bas -o apparentMagnitude

# Run
./apparentMagnitude 90 4.83
```

For more detailed instructions, read: [Star Apparent Magnitude Calculator - QB64 Version](Star%20Apparent%20Magnitude%20Calculator%20-%20QB64-Version.md)


## 📊 Example Output

```text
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
• Practical recommendation: Small telescope or large binoculars (50-60mm)
• Examples: Small refractor, maksutov-cassegrain, or large binoculars
```

## 🎯 Key Findings

1. **Sol from Risa (90 ly)**: Magnitude 7.03 - Not visible to naked eye, requires telescope ✅
2. **Human eye limit**: Approximately magnitude 6.5 under ideal conditions
3. **Telescope needed**: Even small binoculars (50mm) would easily show Sol from Risa
4. **Star Trek got it right**: The episode accurately depicts Archer using a telescope

## 🔭 Try These Calculations

- **Proxima Centauri from Earth**: `-d 4.24 -m 15.53` (Our nearest star)
- **Sirius from Earth**: `-d 8.66 -m 1.42` (Brightest star in our sky)
- **Betelgeuse from Earth**: `-d 640 -m -5.85` (Red supergiant)
- **40 Eridani A from Earth**: `-d 16 -m 4.4` (Vulcan's star)

## 🌌 Interesting Questions to Explore

1. How far could you travel from Earth and still see the Sun with the naked eye?
2. From which exoplanets would our Sun be visible?
3. What's the faintest star visible with typical amateur telescopes?

## 📚 Star Trek Connection

This project was inspired by the Star Trek: Enterprise episode where Captain Archer shows an alien companion Earth's sun through a telescope. The scene demonstrates both emotional storytelling (homesickness) and scientific accuracy—a hallmark of Star Trek.

**Episode Quote:**

```text
ARCHER: See the bright blue star at the top?  
KEYLA: Is that your sun?  
ARCHER: No, look just below it. See that dim yellow pinpoint?  
KEYLA: That's your home?  
ARCHER: Ninety light years away.
```

## 🛠️ Requirements

- **Python**: Python 3.x with standard library (math, argparse)
- **C**: GCC or compatible C compiler with math library
- **QB64**: QB64 Phoenix Edition or compatible BASIC compiler

## 📄 License

This project is provided for educational and entertainment purposes. Feel free to use and modify for your own stellar calculations! The article "Can Archer See the Sun From Risa?" is copyright protected (Copyright © 2025 George McGinn - All rights reserved). The software and other supporting documents are free under the MIT license.

## 🙏 Acknowledgments

- Star Trek: Enterprise writers for the scientifically accurate scene
- André Bormanis, Star Trek's science consultant
- The astronomy community for magnitude scale standards
- Memory Alpha for Star Trek reference data

## 🔗 References

- [Memory Alpha - Risa](https://memory-alpha.fandom.com/wiki/Risa)
- [Memory Alpha - Two Days and Two Nights](https://memory-alpha.fandom.com/wiki/Two_Days_and_Two_Nights_(episode))
- [Stellar Magnitude (Wikipedia)](https://en.wikipedia.org/wiki/Apparent_magnitude)

---

*"Space: the final frontier..." - Calculate your own stellar journeys!* 🖖

<div style="text-align: center">⁂</div>