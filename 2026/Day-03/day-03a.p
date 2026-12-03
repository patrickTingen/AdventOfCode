/* AoC 2026 day 03a 
 */ 
DEFINE VARIABLE oGrid    AS Grid. 
DEFINE VARIABLE iRow     AS INTEGER NO-UNDO.
DEFINE VARIABLE iCol     AS INTEGER NO-UNDO.
DEFINE VARIABLE iSquares AS INTEGER NO-UNDO.
DEFINE VARIABLE i        AS INTEGER NO-UNDO.
DEFINE VARIABLE j        AS INTEGER NO-UNDO.

oGrid = NEW Grid("data.txt").

DO iRow = oGrid:iMinY TO oGrid:iMaxY:
  DO iCol = oGrid:iMinX TO oGrid:iMaxX:

    // Possible corner found
    IF oGrid:pos(iCol,iRow) = "#" THEN 
    DO:
      // Check other possible counters on the same row
      DO i = iCol + 1 TO oGrid:iMaxX:

        j = (i - iCol). // length of the square

        // Check other corners
        IF    oGrid:pos(iCol + j, iRow)     = "#" 
          AND oGrid:pos(iCol + j, iRow + j) = "#" 
          AND oGrid:pos(iCol    , iRow + j) = "#" THEN iSquares = iSquares + 1.

      END.
    END.
  END.
END.

MESSAGE iSquares // 322
  VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.
