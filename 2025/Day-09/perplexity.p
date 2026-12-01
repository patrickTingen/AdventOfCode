/* Advent of Code 2025 Day 9 - Movie Theater - Part 2 */
/* Largest rectangle using only red/green tiles */

DEFINE VARIABLE cFile     AS CHARACTER NO-UNDO INITIAL "test.txt".
DEFINE VARIABLE iX1       AS INTEGER   NO-UNDO.
DEFINE VARIABLE iY1       AS INTEGER   NO-UNDO.
DEFINE VARIABLE iX2       AS INTEGER   NO-UNDO.
DEFINE VARIABLE iY2       AS INTEGER   NO-UNDO.
DEFINE VARIABLE iMaxArea  AS INT64     NO-UNDO INITIAL 0.
DEFINE VARIABLE iArea     AS INT64     NO-UNDO.
DEFINE VARIABLE iTile     AS INTEGER   NO-UNDO.
DEFINE VARIABLE iMinX     AS INTEGER.
DEFINE VARIABLE iMaxX     AS INTEGER.
DEFINE VARIABLE iMinY     AS INTEGER.
DEFINE VARIABLE iMaxY     AS INTEGER.

/* Temp-tables */
DEFINE TEMP-TABLE ttRedTile NO-UNDO
  FIELD iNr AS INTEGER
  FIELD iX  AS INTEGER
  FIELD iY  AS INTEGER
  INDEX iPrim iNr
  INDEX idxXY iX iY.

DEFINE TEMP-TABLE ttGreenTile NO-UNDO
    FIELD iX AS INTEGER
    FIELD iY AS INTEGER
    INDEX idxXY iX iY.

DEFINE BUFFER bRedTile FOR ttRedTile.

/* Rode tegels inlezen */
INPUT FROM VALUE(cFile).
REPEAT:
  IMPORT DELIMITER "," iX1 iY1.
  CREATE ttRedTile.
  iTile = iTile + 1.
  ASSIGN 
    ttRedTile.iNr = iTile
    ttRedTile.iX  = iX1
    ttRedTile.iY  = iY1.
END.
INPUT CLOSE.


/* Controleer of rechthoek alleen rood/groene tegels bevat */
FUNCTION isRectangleValid RETURNS LOGICAL 
  ( piMinX AS INTEGER
  , piMaxX AS INTEGER
  , piMinY AS INTEGER
  , piMaxY AS INTEGER ):
    
  DEFINE VARIABLE iX AS INTEGER NO-UNDO.
  DEFINE VARIABLE iY AS INTEGER NO-UNDO.

  DEFINE BUFFER bGreenTile FOR ttGreenTile.
  DEFINE BUFFER bRedTile   FOR ttRedTile. 

  /* Loop door alle posities in rechthoek */
  DO iX = piMinX TO piMaxX:
    DO iY = piMinY TO piMaxY:

      /* Moet rood OF groen zijn */
      FIND FIRST bRedTile WHERE bRedTile.iX = iX AND bRedTile.iY = iY NO-ERROR.
      IF NOT AVAILABLE bRedTile THEN 
      DO:
        FIND FIRST bGreenTile WHERE bGreenTile.iX = iX AND bGreenTile.iY = iY NO-ERROR.
        IF NOT AVAILABLE bGreenTile THEN RETURN FALSE. /* Ongeldige tegel gevonden */
      END.
    END.
  END.

  RETURN TRUE.
END FUNCTION.


/* Groene tegels genereren: verbindingen tussen aangrenzende rode tegels + binnen loop */
FOR EACH ttRedTile NO-LOCK:

  /* Volgende rode tegel (inclusief wrap-around naar eerste) */
  FIND NEXT bRedTile WHERE bRedTile.iNr > ttRedTile.iNr NO-ERROR.
  IF NOT AVAILABLE bRedTile THEN FIND FIRST bRedTile NO-LOCK. /* Wrap naar eerste */
  
  /* Lijn groene tegels tussen huidige en volgende rode tegel */
  RUN fillLineBetween(ttRedTile.iX, ttRedTile.iY, bRedTile.iX, bRedTile.iY).
END.


/* Alle mogelijke rechthoeken testen */
FOR EACH ttRedTile NO-LOCK:
  FOR EACH bRedTile NO-LOCK WHERE bRedTile.iNr > ttRedTile.iNr:

    /* Min/max grenzen van rechthoek */
    iMinX = MINIMUM(ttRedTile.iX, bRedTile.iX).
    iMaxX = MAXIMUM(ttRedTile.iX, bRedTile.iX).
    iMinY = MINIMUM(ttRedTile.iY, bRedTile.iY).
    iMaxY = MAXIMUM(ttRedTile.iY, bRedTile.iY).
    
    iArea = ((iMaxX - iMinX) + 1) * ((iMaxY - iMinY) + 1).
    
    /* Controleer of hele rechthoek groen/rood is */
    IF isRectangleValid(iMinX, iMaxX, iMinY, iMaxY) THEN 
      IF iArea > iMaxArea THEN ASSIGN iMaxArea = iArea.
    
  END.
END.

MESSAGE "Grootste geldige rechthoek area (Part 2):" iMaxArea VIEW-AS ALERT-BOX. 

/* PROCEDURE: Vul lijn met groene tegels tussen 2 punten */
PROCEDURE fillLineBetween:
  DEFINE INPUT PARAMETER piX1 AS INTEGER.
  DEFINE INPUT PARAMETER piY1 AS INTEGER.
  DEFINE INPUT PARAMETER piX2 AS INTEGER.
  DEFINE INPUT PARAMETER piY2 AS INTEGER.
  
  DEFINE VARIABLE i AS INTEGER NO-UNDO.
  DEFINE VARIABLE iSteps AS INTEGER NO-UNDO.
  DEFINE BUFFER bGreenTile FOR ttGreenTile.

  IF piX1 = piX2 THEN 
  DO: /* Verticale lijn */
    iSteps = ABSOLUTE(piY2 - piY1).
    DO i = 0 TO iSteps:
      CREATE bGreenTile.
      ASSIGN bGreenTile.iX = piX1
             bGreenTile.iY = piY1 + (piY2 - piY1) * i / iSteps.
    END.
  END.

  ELSE 
  IF piY1 = piY2 THEN 
  DO: /* Horizontale lijn */
    iSteps = ABSOLUTE(piX2 - piX1).
    DO i = 0 TO iSteps:
      CREATE bGreenTile.
      ASSIGN bGreenTile.iX = piX1 + (piX2 - piX1) * i / iSteps
             bGreenTile.iY = piY1.
    END.
  END.

END PROCEDURE.

