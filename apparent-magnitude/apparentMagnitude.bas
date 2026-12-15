$CONSOLE:ONLY
' ******************************************************************************
' Star Apparent Magnitude Calculator
' ******************************************************************************
' This program calculates the apparent magnitude of a star (default: Sun)
' based on its distance and absolute magnitude.
'
' Formula used: m_v = M_v + 5 * LOG10(d) - 5
'
' Where:
'   - m_v is the apparent magnitude (what we're calculating)
'   - M_v is the absolute magnitude of the star
'   - d is the distance in parsecs
'
' Usage:
'   apparentMagnitude [distance_light_years] [absolute_magnitude] [check_visibility]
'
' Examples:
'   apparentMagnitude             - Uses default values (Sun at 90 light years)
'   apparentMagnitude 100         - Calculates for 100 light years with default M_v
'   apparentMagnitude 50 4.83     - Calculates for 50 light years with M_v = 4.83
' ******************************************************************************


' Constants
CONST LIGHT_YEAR_TO_PARSEC = 0.3066
CONST HUMAN_EYE_LIMIT = 6.5
CONST HUMAN_PUPIL_DIAMETER = 7

' Main program
DIM distanceLightYears AS DOUBLE
DIM absoluteMagnitude AS DOUBLE
DIM distanceParsecs AS DOUBLE
DIM logTerm AS DOUBLE
DIM apparentMagnitude AS DOUBLE
DIM minDiameter AS DOUBLE
DIM practicalSize AS INTEGER
DIM telescopeDesc AS STRING * 80
DIM cmdLine AS STRING
DIM firstSpace AS INTEGER
DIM arg1 AS STRING
DIM arg2 AS STRING

' Set defaults
distanceLightYears = 90.0
absoluteMagnitude = 4.83

' Get command line
cmdLine = LTRIM$(RTRIM$(COMMAND$))

' Check for help
IF cmdLine = "?" OR cmdLine = "/?" OR cmdLine = "-h" OR cmdLine = "--help" THEN
    GOSUB ShowHelp
    SYSTEM
END IF

' Parse command line arguments (simple version)
IF cmdLine <> "" THEN
    firstSpace = INSTR(cmdLine, " ")
    IF firstSpace > 0 THEN
        arg1 = LEFT$(cmdLine, firstSpace - 1)
        arg2 = LTRIM$(MID$(cmdLine, firstSpace + 1))
        distanceLightYears = VAL(arg1)
        absoluteMagnitude = VAL(arg2)
    ELSE
        distanceLightYears = VAL(cmdLine)
    END IF
END IF

' Validate inputs
IF distanceLightYears <= 0 THEN
    PRINT "Error: Distance must be a positive number"
    SYSTEM
END IF

' Perform calculations
GOSUB CalculateMagnitude
GOSUB CalculateTelescope
GOSUB DisplayResults

SYSTEM

'==============================================================================
' Calculate apparent magnitude
'==============================================================================
CalculateMagnitude:
    distanceParsecs = distanceLightYears * LIGHT_YEAR_TO_PARSEC
    logTerm = LOG(distanceParsecs) / LOG(10)
    apparentMagnitude = absoluteMagnitude + 5.0 * logTerm - 5.0
RETURN

'==============================================================================
' Calculate telescope requirements
'==============================================================================
CalculateTelescope:
    IF apparentMagnitude <= HUMAN_EYE_LIMIT THEN
        minDiameter = 0
    ELSE
        minDiameter = HUMAN_PUPIL_DIAMETER * (10 ^ ((apparentMagnitude - HUMAN_EYE_LIMIT) / 5))
    END IF
    
    ' Get recommendation
    IF minDiameter = 0 THEN
        practicalSize = 0
        telescopeDesc = "No telescope needed - visible to naked eye"
    ELSEIF minDiameter <= 25 THEN
        practicalSize = 50
        telescopeDesc = "Small telescope or large binoculars (50-60mm)"
    ELSEIF minDiameter <= 50 THEN
        practicalSize = 60
        telescopeDesc = "Small telescope (60-80mm)"
    ELSEIF minDiameter <= 100 THEN
        practicalSize = 114
        telescopeDesc = "Medium telescope (100-114mm)"
    ELSEIF minDiameter <= 200 THEN
        practicalSize = 200
        telescopeDesc = "Large amateur telescope (150-200mm)"
    ELSE
        practicalSize = INT(minDiameter + 50)
        telescopeDesc = "Very large telescope (" + STR$(INT(minDiameter)) + "mm+)"
    END IF
RETURN

'==============================================================================
' Display results
'==============================================================================
DisplayResults:
    PRINT "--------------------------------------------------------------"
    PRINT "Calculating apparent magnitude for a star at ";
    PRINT USING "###.##"; distanceLightYears;
    PRINT " light years"
    PRINT "--------------------------------------------------------------"
    
    PRINT "1. Convert distance to parsecs: ";
    PRINT USING "###.##"; distanceLightYears;
    PRINT " x ";
    PRINT USING "##.####"; LIGHT_YEAR_TO_PARSEC;
    PRINT " = ";
    PRINT USING "####.####"; distanceParsecs;
    PRINT " parsecs"
    
    PRINT "2. Calculate log10(";
    PRINT USING "####.####"; distanceParsecs;
    PRINT ") = ";
    PRINT USING "###.####"; logTerm
    
    PRINT "3. Apply formula: m_v = M_v + 5 x log10(d) - 5"
    PRINT "   m_v = ";
    PRINT USING "###.##"; absoluteMagnitude;
    PRINT " + 5 x ";
    PRINT USING "###.####"; logTerm;
    PRINT " - 5"
    
    PRINT "   m_v = ";
    PRINT USING "###.##"; absoluteMagnitude;
    PRINT " + ";
    PRINT USING "###.####"; 5.0 * logTerm;
    PRINT " - 5"
    
    PRINT "   m_v = ";
    PRINT USING "###.####"; apparentMagnitude
    
    PRINT
    PRINT "Results:"
    PRINT "- Star's absolute magnitude (M_v): ";
    PRINT USING "###.##"; absoluteMagnitude
    
    PRINT "- Distance: ";
    PRINT USING "###.##"; distanceLightYears;
    PRINT " light years (";
    PRINT USING "####.####"; distanceParsecs;
    PRINT " parsecs)"
    
    PRINT "- Apparent magnitude (m_v): ";
    PRINT USING "###.####"; apparentMagnitude
    
    ' Visibility assessment
    PRINT
    PRINT "Visibility to human eye:"
    IF apparentMagnitude <= HUMAN_EYE_LIMIT THEN
        PRINT "* The star would be visible to the human eye under ideal conditions."
        PRINT "  (Human eye can typically see stars with magnitude up to +";
        PRINT USING "##.#"; HUMAN_EYE_LIMIT;
        PRINT ")"
    ELSE
        PRINT "X The star would NOT be visible to the naked human eye."
        PRINT "  (Human eye can typically see stars with magnitude up to +";
        PRINT USING "##.#"; HUMAN_EYE_LIMIT;
        PRINT ")"
        PRINT "  A telescope would be needed to observe this star."
    END IF
    
    ' Telescope requirements
    PRINT
    PRINT "Telescope requirements:"
    IF minDiameter = 0 THEN
        PRINT "* No telescope needed - visible to naked eye under dark skies"
    ELSE
        PRINT "* Theoretical minimum aperture: ";
        PRINT USING "####.#"; minDiameter;
        PRINT "mm"
        
        PRINT "* Practical recommendation: "; RTRIM$(telescopeDesc)
        
        ' Additional context for very faint stars
        IF apparentMagnitude > 10 THEN
            PRINT "* Note: Magnitude ";
            PRINT USING "###.#"; apparentMagnitude;
            PRINT " is quite faint and may require"
            PRINT "  excellent viewing conditions and experience to locate"
        END IF
        
        ' Examples of telescope types
        IF practicalSize <= 80 THEN
            PRINT "* Examples: Small refractor, maksutov-cassegrain, or large binoculars"
        ELSEIF practicalSize <= 114 THEN
            PRINT "* Examples: Small to medium Newtonian, SCT, or refractor"
        ELSEIF practicalSize <= 200 THEN
            PRINT "* Examples: Medium Newtonian reflector or Schmidt-Cassegrain"
        ELSE
            PRINT "* Examples: Large Dobsonian reflector or professional equipment"
        END IF
    END IF
RETURN

'==============================================================================
' Show help
'==============================================================================
ShowHelp:
    PRINT "Star Apparent Magnitude Calculator"
    PRINT "=================================="
    PRINT
    PRINT "Usage: apparentMagnitude.exe [distance] [magnitude]"
    PRINT
    PRINT "Arguments:"
    PRINT "  distance  - Distance to the star in light years (default: 90.0)"
    PRINT "  magnitude - Absolute magnitude of the star (default: 4.83 for the Sun)"
    PRINT
    PRINT "Examples:"
    PRINT "  apparentMagnitude.exe                    Uses default values"
    PRINT "  apparentMagnitude.exe 100                Calculates for 100 light years"
    PRINT "  apparentMagnitude.exe 50 4.83            Calculates for 50 ly with M_v = 4.83"
    PRINT
    PRINT "Use /?, -h, or --help to show this help message"
RETURN