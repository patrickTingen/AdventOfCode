/* AoC 2026 day 03b 
 */ 
DEFINE TEMP-TABLE ttGrid NO-UNDO
  FIELD iCol AS INTEGER 
  FIELD iRow AS INTEGER
  INDEX iPrim iCol iRow.
  
DEFINE VARIABLE iRow     AS INTEGER   NO-UNDO.
DEFINE VARIABLE iCol     AS INTEGER   NO-UNDO.
DEFINE VARIABLE iRowDiff AS INTEGER   NO-UNDO.
DEFINE VARIABLE iColDiff AS INTEGER   NO-UNDO.
DEFINE VARIABLE iSquares AS INTEGER   NO-UNDO.
DEFINE VARIABLE cData AS LONGCHAR  NO-UNDO.

DEFINE BUFFER bGrid-1 FOR ttGrid. 
DEFINE BUFFER bGrid-2 FOR ttGrid. 

/* Read data and strip nasty characters */
COPY-LOB FILE "data.txt" TO cData.
cData = TRIM(REPLACE(cData,'~r',''),'~n').

// Create tt of trees
DO iRow = 1 TO NUM-ENTRIES(cData,'~n'):
  DO iCol = 1 TO LENGTH(ENTRY(iRow,cData,'~n')):
    IF SUBSTRING(ENTRY(iRow, cData, '~n'), iCol, 1) = "#" THEN 
    DO:
      CREATE ttGrid.
      ASSIGN ttGrid.iCol = iCol ttGrid.iRow = iRow.
    END.
  END.
END.

FOR EACH bGrid-1, EACH bGrid-2 WHERE ROWID(bGrid-2) <> ROWID(bGrid-1):

  iColDiff = (bGrid-2.iCol - bGrid-1.iCol).
  iRowDiff = (bGrid-2.iRow - bGrid-1.iRow).

  IF    CAN-FIND(ttGrid WHERE ttGrid.iCol = bGrid-1.iCol - iRowDiff AND ttGrid.iRow = bGrid-1.iRow + iColDiff)
    AND CAN-FIND(ttGrid WHERE ttGrid.iCol = bGrid-2.iCol - iRowDiff AND ttGrid.iRow = bGrid-2.iRow + iColDiff) THEN iSquares = iSquares + 1.

END. 

MESSAGE iSquares / 4 // 1281 in ~6 sec
  VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.


