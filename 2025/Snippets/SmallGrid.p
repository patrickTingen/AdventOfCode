/* SmallGrid.p
*/
DEFINE TEMP-TABLE ttGrid NO-UNDO
  FIELD iID  AS INTEGER
  FIELD iCol AS INTEGER 
  FIELD iRow AS INTEGER 
  FIELD cVal AS CHARACTER
  INDEX idxPrim iCol iRow
  INDEX idxVal cVal iCol iRow
  INDEX idxID iID. 
  
DEFINE VARIABLE giMaxID   AS INTEGER NO-UNDO.
DEFINE VARIABLE giNumCols AS INTEGER NO-UNDO INITIAL ?.
DEFINE VARIABLE giNumRows AS INTEGER NO-UNDO INITIAL ?.
  
FUNCTION setPos RETURNS LOGICAL
  ( piCol AS INTEGER
  , piRow AS INTEGER
  , pcVal AS CHARACTER
  ):    
  DEFINE BUFFER bGrid FOR ttGrid.

  FIND bGrid WHERE bGrid.iCol = piCol AND bGrid.iRow = piRow NO-ERROR.
  IF NOT AVAILABLE bGrid THEN 
  DO:
    giMaxID = giMaxID + 1.

    CREATE bGrid.
    ASSIGN 
      bGrid.iID  = giMaxID
      bGrid.iCol = piCol
      bGrid.iRow = piRow
      bGrid.cVal = pcVal.
           
    /* Might need to adjust dimensions */
    IF giNumCols = ? OR piCol > giNumCols THEN giNumCols = piCol.
    IF giNumRows = ? OR piRow > giNumRows THEN giNumRows = piRow.             
  END.

  bGrid.cVal = pcVal.
  RETURN TRUE.
END FUNCTION. // setPos


FUNCTION pos RETURNS CHARACTER
  ( piCol AS INTEGER
  , piRow AS INTEGER
  ):    
  DEFINE BUFFER bGrid FOR ttGrid.

  FIND bGrid WHERE bGrid.iCol = piCol AND bGrid.iRow = piRow NO-ERROR.
  RETURN (IF NOT AVAILABLE bGrid THEN "?" ELSE bGrid.cVal). 
  
END FUNCTION. // pos 


FUNCTION loadGrid RETURNS LOGICAL 
  ( pcFile AS CHARACTER 
  ): 
  DEFINE VARIABLE cData  AS LONGCHAR  NO-UNDO.
  DEFINE VARIABLE iCol   AS INTEGER   NO-UNDO.
  DEFINE VARIABLE iRow   AS INTEGER   NO-UNDO.
  DEFINE VARIABLE cVal   AS CHARACTER NO-UNDO.
  DEFINE VARIABLE iStart AS INTEGER   NO-UNDO.
  DEFINE BUFFER bGrid FOR ttGrid.

  /* Read data and strip nasty characters */
  COPY-LOB FILE pcFile TO cData.
  cData = TRIM(REPLACE(cData,'~r',''),'~n').

  /* Max dimensions of playing field */
  giNumCols = LENGTH(ENTRY(1,cData,'~n')).
  giNumRows = NUM-ENTRIES(cData,'~n').

  DO iRow = 1 TO giNumRows:
    DO iCol = 1 TO giNumCols:
      cVal = SUBSTRING(ENTRY(iRow, cData, '~n'), iCol, 1).
      setPos(iCol, iRow, cVal).
    END.
  END.
END FUNCTION. /* loadGrid */


FUNCTION getPartialGrid RETURNS CHARACTER
  ( piFromX AS INTEGER
  , piFromY AS INTEGER
  , piToX   AS INTEGER
  , piToY   AS INTEGER
  ): 
  DEFINE VARIABLE iCol  AS INTEGER  NO-UNDO.
  DEFINE VARIABLE iRow  AS INTEGER  NO-UNDO.
  DEFINE VARIABLE cGrid AS LONGCHAR NO-UNDO.

  DO iRow = MIN(piFromY,piToY) TO MAX(piFromY,piToY):
    DO iCol = MIN(piFromX,piToX) TO MAX(piFromX,piToX):
      cGrid = cGrid + pos(iCol,iRow).
    END.
    cGrid = cGrid + "~n".
  END.

  RETURN STRING(cGrid).
END FUNCTION. /* getPartialGrid */


FUNCTION getGrid RETURNS CHARACTER
  ( ): 
  RETURN getPartialGrid(1, 1, giNumCols, giNumRows).
END FUNCTION. /* getGrid */


FUNCTION countAround RETURNS INTEGER
  ( piCol AS INTEGER
  , piRow AS INTEGER
  , pcVal AS CHARACTER
  ):    
  DEFINE VARIABLE iCol   AS INTEGER NO-UNDO.
  DEFINE VARIABLE iRow   AS INTEGER NO-UNDO.
  DEFINE VARIABLE iCount AS INTEGER NO-UNDO.

  DO iRow = (piRow - 1) TO (piRow + 1):
    DO iCol = (piCol - 1) TO (piCol + 1):
      IF iRow = piRow AND iCol = piCol THEN NEXT.
      IF pos(iCol,iRow) = pcVal THEN iCount = iCount + 1.
    END.
  END.

  RETURN iCount.

END FUNCTION. // countAround 

// loadGrid("test.txt").
//
// MESSAGE getGrid() VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.
