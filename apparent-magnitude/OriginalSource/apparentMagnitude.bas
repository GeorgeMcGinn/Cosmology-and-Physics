$CONSOLE:ONLY
'' ******************************************************************************
'' Star Apparent Magnitude Calculator
'' ******************************************************************************
'' This program calculates the apparent magnitude of a star (default: Sun)
'' based on its distance and absolute magnitude.
''
'' Formula used: m_v = M_v + 5 * LOG10(d) - 5
''
'' Where:
''   - m_v is the apparent magnitude (what we're calculating)
''   - M_v is the absolute magnitude of the star
''   - d is the distance in parsecs
''
'' Usage:
''   star_magnitude [distance_light_years] [absolute_magnitude] [check_visibility]
''
'' Examples:
''   star_magnitude             - Uses default values (Sun at 90 light years)
''   star_magnitude 100         - Calculates for 100 light years with default M_v
''   star_magnitude 50 4.83     - Calculates for 50 light years with M_v = 4.83
'' ******************************************************************************

'' Constants
CONST LIGHT_YEAR_TO_PARSEC = 0.3066  ' Conversion factor from light years to parsecs
CONST HUMAN_EYE_LIMIT = 6.5          ' Upper magnitude limit for human eye under ideal conditions

'' Default values based on the Sun
distanceLightYears = 90.0      ' Default distance in light years
absoluteMagnitude = 4.83       ' M_v of the Sun

'' Parse command-line arguments
cmdLine$ = COMMAND$
IF cmdLine$ <> "" THEN
    args$ = cmdLine$ + " "
    argCount = 0
    arg$ = ""
    
    ' Extract each argument
    FOR i = 1 TO LEN(args$)
        char$ = MID$(args$, i, 1)
        IF char$ = " " THEN
            IF arg$ <> "" THEN
                argCount = argCount + 1
                
                ' Process argument based on position
                SELECT CASE argCount
                    CASE 1 ' Distance
                        distanceLightYears = VAL(arg$)
                        IF distanceLightYears <= 0 THEN
                            PRINT "Error: Distance must be a positive number."
                            END
                        END IF
                    CASE 2 ' Absolute magnitude
                        absoluteMagnitude = VAL(arg$)
                END SELECT
                
                arg$ = ""
            END IF
        ELSE
            arg$ = arg$ + char$
        END IF
    NEXT i
END IF

'' Display header
PRINT "--------------------------------------------------------------"
PRINT "Calculating apparent magnitude for a star at"; distanceLightYears; "light years"
PRINT "--------------------------------------------------------------"

'' Perform calculation
' 1. Convert distance from light years to parsecs
distanceParsecs = distanceLightYears * LIGHT_YEAR_TO_PARSEC
PRINT "1. Convert distance to parsecs:"; distanceLightYears; "×"; LIGHT_YEAR_TO_PARSEC; "="; distanceParsecs; "parsecs"

' 2. Calculate log term
logTerm = LOG10(distanceParsecs)
PRINT "2. Calculate log10("; distanceParsecs; ") ="; logTerm

' 3. Apply formula: m_v = M_v + 5 × log10(d) - 5
PRINT "3. Apply formula: m_v = M_v + 5 × log10(d) - 5"
PRINT "   m_v ="; absoluteMagnitude; "+ 5 ×"; logTerm; "- 5"
PRINT "   m_v ="; absoluteMagnitude; "+"; 5.0 * logTerm; "- 5"

apparentMagnitude = absoluteMagnitude + 5.0 * logTerm - 5.0
PRINT "   m_v ="; apparentMagnitude

'' Display results
PRINT
PRINT "Results:"
PRINT "- Star's absolute magnitude (M_v):"; absoluteMagnitude
PRINT "- Distance:"; distanceLightYears; "light years ("; distanceParsecs; "parsecs)"
PRINT "- Apparent magnitude (m_v):"; apparentMagnitude

'' Check if visible to the human eye
PRINT
PRINT "Visibility to human eye:"
IF apparentMagnitude <= HUMAN_EYE_LIMIT THEN
    PRINT "✓ The star would be visible to the human eye under ideal conditions."
    PRINT "  (Human eye can typically see stars with magnitude up to +"; HUMAN_EYE_LIMIT; ")"
ELSE
    PRINT "✗ The star would NOT be visible to the naked human eye."
    PRINT "  (Human eye can typically see stars with magnitude up to +"; HUMAN_EYE_LIMIT; ")"
    PRINT "  A telescope would be needed to observe this star."
END IF

'' End program
END

'' ******************************************************************************
'' Helper function: LOG10(x) - Calculate base-10 logarithm
'' Note: QB64 has this built-in, but including for clarity
'' ******************************************************************************
FUNCTION LOG10# (x AS DOUBLE)
    LOG10# = LOG(x) / LOG(10)
END FUNCTION