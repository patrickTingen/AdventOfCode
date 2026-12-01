/* AoC 2025 day 10a 
 */ 
DEFINE TEMP-TABLE ttData
  FIELD cDiagram AS CHARACTER
  FIELD cInitial AS CHARACTER 
  FIELD cButtons AS CHARACTER FORMAT 'x(60)'.

FUNCTION toBin RETURNS CHARACTER(piValue AS INT64):
  RETURN System.Convert:ToString(piValue,2).
END FUNCTION. 

FUNCTION toInt RETURNS INT64(pcValue AS CHARACTER):
  RETURN System.Convert:ToInt64(pcValue,2).
END FUNCTION. 
  
DEFINE VARIABLE cLine AS CHARACTER NO-UNDO.  
DEFINE VARIABLE i     AS INTEGER   NO-UNDO.
DEFINE VARIABLE j     AS INTEGER   NO-UNDO.

INPUT FROM "test.txt".
REPEAT:
  IMPORT UNFORMATTED cLine.

  // [.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}

  CREATE ttData.
  ASSIGN ttData.cDiagram = TRIM(ENTRY(1,cLine,' '),"[]")
         ttData.cInitial = FILL(".", LENGTH(ttData.cDiagram)).
        
  // Buttons
  ttData.cButtons = TRIM(ENTRY(2,cLine,"]")).
  ttData.cButtons = TRIM(ENTRY(1,ttData.cButtons,"~{")).
  ttData.cButtons = REPLACE(ttData.cButtons,"(","").
  ttData.cButtons = REPLACE(ttData.cButtons,")","").
END.
INPUT CLOSE. 


FUNCTION push-it RETURNS INTEGER
  ( pcPattern AS CHARACTER
  , pcTarget  AS CHARACTER
  , pcButtons AS CHARACTER 
  ):
  
  DEFINE VARIABLE i       AS INTEGER   NO-UNDO.
  DEFINE VARIABLE j       AS INTEGER   NO-UNDO.
  DEFINE VARIABLE cButton AS CHARACTER NO-UNDO.
  DEFINE VARIABLE iCount  AS INTEGER   NO-UNDO.
  DEFINE VARIABLE iBitNr  AS INTEGER   NO-UNDO.
  
  IF pcPattern = pcTarget THEN RETURN 1.

  // Check all buttons
  DO i = 1 TO NUM-ENTRIES(pcButtons,' '):
  
    // Push first button
    cButton = ENTRY(i,pcButtons,' ').
    DO j = 1 TO NUM-ENTRIES(cButton):

      iBitNr = INTEGER(ENTRY(j,cButton)) + 1.

      // flip bits in the pattern
      IF SUBSTRING(pcPattern,iBitNr,1) = "." 
        THEN SUBSTRING(pcPattern,iBitNr,1) = "#" .
        ELSE SUBSTRING(pcPattern,iBitNr,1) = "." .
    END.
    
    iCount = iCount + push-it( pcPattern
                             , pcTarget
                             , TRIM(SUBSTRING(pcButtons,INDEX(pcButtons," ") + 1))
                             ).
  END.
  
  RETURN iCount.  
  
END FUNCTION. 

CURRENT-WINDOW:WIDTH = 250.
FIND FIRST ttData.

MESSAGE VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.

  push-it(ttData.cInitial, ttData.cDiagram, ttData.cButtons)

  
  
  
  
  
  
  
