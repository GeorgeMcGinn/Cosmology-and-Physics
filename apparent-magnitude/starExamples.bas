$CONSOLE:ONLY
' starExamples.bas
'==============================================================================
' This program demonstrates reading star data from a CSV file and calculating
' apparent magnitudes based on absolute magnitudes and distances.
' It uses a simple CSV format with fields for star name, distance, absolute magnitude,`
' and optional notes.
'
' This reads star data from starDistances.csv and calculates apparent magnitudes

OPTION _EXPLICIT

' Constants from main program
CONST LIGHT_YEAR_TO_PARSEC = 0.3066
CONST HUMAN_EYE_LIMIT = 6.5
CONST MAX_STARS = 50  ' Maximum number of stars we can handle

' Star data type
TYPE StarData
    name         AS STRING * 50
    distance     AS DOUBLE
    absMagnitude AS DOUBLE
    notes        AS STRING * 100
    appMagnitude AS DOUBLE
    visible      AS INTEGER
END TYPE

' Variables
DIM stars(1 TO MAX_STARS) AS StarData
DIM starCount             AS INTEGER
DIM i                     AS INTEGER
DIM distanceParsecs       AS DOUBLE
DIM fileNum               AS INTEGER
DIM csvLine               AS STRING
DIM lineCount             AS INTEGER
DIM success               AS INTEGER

' Try to read the CSV file
success = ReadCSVFile("starDistances.csv", stars(), starCount)

IF success = 0 THEN
    PRINT "Error: Could not read starDistances.csv"
    PRINT "Make sure the file exists in the current directory."
    END
END IF

' Display header
PRINT
PRINT "Star Magnitude Calculations from CSV Data"
PRINT "========================================="
PRINT
PRINT "Star Name"; TAB(18); "Distance(ly)"; TAB(3); "Abs.Mag"; TAB(4); "App.Mag"; TAB(3); "Visible"; TAB(5); "Notes"
PRINT STRING$(120, "-")

' Process and display each star
FOR i = 1 TO starCount
    ' Calculate apparent magnitude
    distanceParsecs = stars(i).distance * LIGHT_YEAR_TO_PARSEC
    stars(i).appMagnitude = stars(i).absMagnitude + 5 * (LOG(distanceParsecs) / LOG(10)) - 5
    
    ' Determine visibility
    IF stars(i).appMagnitude <= HUMAN_EYE_LIMIT THEN
        stars(i).visible = 1
    ELSE
        stars(i).visible = 0
    END IF
    
    ' Display results         
    PRINT USING "\                     \  "; LEFT$(RTRIM$(stars(i).name), 24);
    PRINT TAB(7);
    PRINT USING "####.##"; stars(i).distance;
    PRINT TAB(4);
    PRINT USING "###.##"; stars(i).absMagnitude;
    PRINT TAB(5);
    PRINT USING "###.##"; stars(i).appMagnitude;
    PRINT TAB(5);
    
    IF stars(i).visible = 1 THEN
        PRINT "  Yes";
    ELSE
        PRINT "   No";
    END IF
    
    PRINT TAB(5);
    PRINT LEFT$(RTRIM$(stars(i).notes), 50)
NEXT i

' Summary statistics
PRINT
PRINT "Summary:"
PRINT "--------"
PRINT "Total stars processed: "; starCount

DIM visibleCount AS INTEGER
visibleCount = 0
FOR i = 1 TO starCount
    IF stars(i).visible = 1 THEN visibleCount = visibleCount + 1
NEXT i

PRINT "Visible to naked eye:  "; visibleCount
PRINT "Requires telescope:    "; starCount - visibleCount

PRINT
PRINT "Notes:"
PRINT "- Absolute magnitude is how bright the star would appear at 10 parsecs"
PRINT "- Apparent magnitude is how bright it appears from Earth"
PRINT "- Lower numbers = brighter stars (negative = very bright)"
PRINT "- Human eye limit is approximately magnitude +6.5"

END

'==============================================================================
' Function: ReadCSVFile
' Read star data from CSV file
' Returns: 1 on success, 0 on failure
'==============================================================================
FUNCTION ReadCSVFile% (filename AS STRING, starArray() AS StarData, count AS INTEGER)
    DIM fileNum AS INTEGER
    DIM csvLine AS STRING
    DIM lineNum AS INTEGER
    DIM fieldCount AS INTEGER
    DIM fields(1 TO 4) AS STRING
    
    count = 0
    lineNum = 0
    
    ' Open file
    fileNum = FREEFILE
''    ON ERROR GOTO FileError
    OPEN filename FOR INPUT AS #fileNum
    
    ' Process each line
    DO WHILE NOT EOF(fileNum)
        LINE INPUT #fileNum, csvLine
        lineNum = lineNum + 1
        
        ' Skip header line
        IF lineNum = 1 THEN
            IF INSTR(csvLine, "Star Name") > 0 THEN
                _CONTINUE
            END IF
        END IF
        
        ' Parse CSV line
        fieldCount = ParseCSVLine(csvLine, fields())
        
        IF fieldCount >= 3 THEN
            count = count + 1
            IF count > MAX_STARS THEN
                PRINT "Warning: Maximum star limit reached ("; MAX_STARS; ")"
                EXIT DO
            END IF
            
            ' Store star data
            starArray(count).name = fields(1)
            starArray(count).distance = VAL(fields(2))
            starArray(count).absMagnitude = VAL(fields(3))
            IF fieldCount >= 4 THEN
                starArray(count).notes = fields(4)
            ELSE
                starArray(count).notes = ""
            END IF
        END IF
    LOOP
''PRINT "Star Name"; TAB(18); "Distance (ly)"; TAB(3); "Abs. Mag"; TAB(4); "App. Mag"; TAB(3); "Visible?"
''PRINT STRING$(70, "-")
    
    CLOSE #fileNum
    ReadCSVFile% = 1
    EXIT FUNCTION
    
''FileError:
''    ReadCSVFile% = 0
''    RESUME NEXT

END FUNCTION

'==============================================================================
' Function: ParseCSVLine
' Parse a CSV line into fields
' Returns: Number of fields found
'==============================================================================
FUNCTION ParseCSVLine% (csvLine AS STRING, fields() AS STRING)
    DIM i AS INTEGER
    DIM fieldNum AS INTEGER
    DIM inQuotes AS INTEGER
    DIM currentField AS STRING
    DIM char AS STRING
    
    ' Clear fields
    FOR i = 1 TO 4
        fields(i) = ""
    NEXT i
    
    fieldNum = 1
    inQuotes = 0
    currentField = ""
    
    FOR i = 1 TO LEN(csvLine)
        char = MID$(csvLine, i, 1)
        
        IF char = CHR$(34) THEN  ' Quote character
            inQuotes = NOT inQuotes
        ELSEIF char = "," AND NOT inQuotes THEN
            ' End of field
            fields(fieldNum) = LTRIM$(RTRIM$(currentField))
            fieldNum = fieldNum + 1
            currentField = ""
            IF fieldNum > 4 THEN EXIT FOR
        ELSE
            currentField = currentField + char
        END IF
    NEXT i
    
    ' Store last field
    IF fieldNum <= 4 AND currentField <> "" THEN
        fields(fieldNum) = LTRIM$(RTRIM$(currentField))
        ParseCSVLine% = fieldNum
    ELSE
        ParseCSVLine% = fieldNum - 1
    END IF
END FUNCTION