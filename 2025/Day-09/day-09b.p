/* AoC 2025 day 09b 
 */ 
{..\snippets\smallGrid.p}

RUN loadFile("test2.txt").
RUN connectTiles.
MESSAGE getGrid() VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.


PROCEDURE loadFile:
  DEFINE INPUT PARAMETER pcFile AS CHARACTER NO-UNDO.

  DEFINE VARIABLE iCol AS INTEGER NO-UNDO.
  DEFINE VARIABLE iRow AS INTEGER NO-UNDO.

  INPUT FROM VALUE(pcFile).
  REPEAT TRANSACTION:
    IMPORT DELIMITER "," iCol iRow.
    setPos(iCol,iRow,"R").
  END.
  INPUT CLOSE. 
END PROCEDURE. // loadFile


PROCEDURE connectTiles:

  DEFINE BUFFER bGrid  FOR ttGrid.
  DEFINE BUFFER bGridA FOR ttGrid.
  DEFINE BUFFER bGridB FOR ttGrid.
  DEFINE VARIABLE iMaxID AS INTEGER NO-UNDO.

  // Add extra tiles around existing red ones
  iMaxID = giMaxID.

  FOR EACH bGrid WHERE bGrid.iID < iMaxID:
    IF pos(bGrid.iCol + 1, bGrid.iRow    ) = "?" THEN setPos(bGrid.iCol + 1, bGrid.iRow    , "o").
    IF pos(bGrid.iCol - 1, bGrid.iRow    ) = "?" THEN setPos(bGrid.iCol - 1, bGrid.iRow    , "o").
    IF pos(bGrid.iCol    , bGrid.iRow + 1) = "?" THEN setPos(bGrid.iCol    , bGrid.iRow + 1, "o").
    IF pos(bGrid.iCol    , bGrid.iRow - 1) = "?" THEN setPos(bGrid.iCol    , bGrid.iRow - 1, "o").
  END.

  // Connect the tiles
  FOR EACH bGridA WHERE bGridA.cVal = "R":
    
    // Previous
    FIND bGridB WHERE bGridB.cVal = "R" AND bGridB.iID = bGridA.iID - 1 NO-ERROR.
    IF NOT AVAILABLE bGridB THEN FIND LAST bGridB.
    RUN createLine(bGridA.iCol, bGridA.iRow, bGridB.iCol, bGridB.iRow).
  
    // Next
    FIND bGridB WHERE bGridB.cVal = "R" AND bGridB.iID = bGridA.iID + 1 NO-ERROR.
    IF NOT AVAILABLE bGridB THEN FIND FIRST bGridB.
    RUN createLine(bGridA.iCol, bGridA.iRow, bGridB.iCol, bGridB.iRow).
  END.

END PROCEDURE. 


PROCEDURE createLine:
  DEFINE INPUT PARAMETER piCol-A AS INTEGER   NO-UNDO.
  DEFINE INPUT PARAMETER piRow-A AS INTEGER   NO-UNDO.
  DEFINE INPUT PARAMETER piCol-B AS INTEGER   NO-UNDO.
  DEFINE INPUT PARAMETER piRow-B AS INTEGER   NO-UNDO.

  DEFINE BUFFER bGrid FOR ttGrid.
  DEFINE VARIABLE i AS INTEGER NO-UNDO.

  // MESSAGE piCol-A piRow-A piCol-B piRow-B VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.

  // Top line
  FOR EACH bGrid 
    WHERE bGrid.cVal = "o"
      AND bGrid.iCol > MIN(piCol-A,piCol-B)
      AND bGrid.iCol < MAX(piCol-A,piCol-B)
      AND bGrid.iRow = piRow-A:

    bGrid.cVal = "G" .
  END.

  // Bottom line
  FOR EACH bGrid 
    WHERE bGrid.cVal = "o"
      AND bGrid.iCol > MIN(piCol-A,piCol-B)
      AND bGrid.iCol < MAX(piCol-A,piCol-B)
      AND bGrid.iRow = piRow-B:

    bGrid.cVal = "G" .
  END.

  // Left
  FOR EACH bGrid 
    WHERE bGrid.cVal = "o"
      AND bGrid.iRow > MIN(piRow-A,piRow-B)
      AND bGrid.iRow < MAX(piRow-A,piRow-B)
      AND bGrid.iCol = piCol-A:

    bGrid.cVal = "G" .
  END.

  // Right
  FOR EACH bGrid 
    WHERE bGrid.cVal = "o"
      AND bGrid.iRow > MIN(piRow-A,piRow-B)
      AND bGrid.iRow < MAX(piRow-A,piRow-B)
      AND bGrid.iCol = piCol-B:

    bGrid.cVal = "G" .
  END.

END PROCEDURE. 

