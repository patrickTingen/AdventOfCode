/* Advent of Code 2025 Day 10 - Part 1 in Progress 4GL */
/* Vereenvoudigd, geen uitgebreide foutafhandeling */

DEFINE VARIABLE cLine       AS CHARACTER   NO-UNDO.
DEFINE VARIABLE iTotalMin   AS INTEGER     NO-UNDO INITIAL 0.

FUNCTION binXor RETURNS INTEGER
  ( INPUT a AS INTEGER,
    INPUT b AS INTEGER ):

  DEFINE VARIABLE res AS INTEGER NO-UNDO INITIAL 0.
  DEFINE VARIABLE i   AS INTEGER NO-UNDO.

  DO i = 1 TO 32:
    /* precies één van de twee bits is 1 */
    IF GET-BITS(a, i, 1) + GET-BITS(b, i, 1) = 1 THEN
      PUT-BITS(res, i, 1) = 1.
  END.

  RETURN res.
END FUNCTION.

/* Hulp: trim spaties en CR/LF */
FUNCTION fTrimAll RETURNS CHARACTER (INPUT c AS CHARACTER):
  RETURN TRIM(REPLACE(REPLACE(c, CHR(10), ""), CHR(13), "")).
END FUNCTION.

/* Zet patroon tussen [ ] om in bitmask (rechts = laagste bit) */
FUNCTION fParsePattern RETURNS INTEGER (INPUT cLine AS CHARACTER):
  DEFINE VARIABLE iStart  AS INTEGER NO-UNDO.
  DEFINE VARIABLE iEnd    AS INTEGER NO-UNDO.
  DEFINE VARIABLE cPat    AS CHARACTER NO-UNDO.
  DEFINE VARIABLE i       AS INTEGER NO-UNDO.
  DEFINE VARIABLE iMask   AS INTEGER NO-UNDO.

  ASSIGN
    iStart = INDEX(cLine, "[")
    iEnd   = INDEX(cLine, "]").

  IF iStart = 0 OR iEnd = 0 OR iEnd <= iStart THEN
    RETURN ?.

  ASSIGN
    cPat  = SUBSTRING(cLine, iStart + 1, iEnd - iStart - 1)
    iMask = 0.

  DO i = 1 TO LENGTH(cPat):
    IF SUBSTRING(cPat, i, 1) = "#" THEN
      iMask = iMask + exp(2, LENGTH(cPat) - i).
  END.

  RETURN iMask.
END FUNCTION.

/* Parse alle knoppen (tusschen ( ) ) in een ARRAY van integer masks.
   Geeft aantal knoppen terug. */
FUNCTION fParseButtons RETURNS INTEGER
  (INPUT cLine AS CHARACTER,
   OUTPUT aiBtnMask AS INTEGER EXTENT 16):

  DEFINE VARIABLE iPos    AS INTEGER NO-UNDO.
  DEFINE VARIABLE iOpen   AS INTEGER NO-UNDO.
  DEFINE VARIABLE iClose  AS INTEGER NO-UNDO.
  DEFINE VARIABLE cInner  AS CHARACTER NO-UNDO.
  DEFINE VARIABLE iBtnCnt AS INTEGER NO-UNDO INITIAL 0.
  DEFINE VARIABLE cTok    AS CHARACTER NO-UNDO.
  DEFINE VARIABLE iTok    AS INTEGER NO-UNDO.
  DEFINE VARIABLE i       AS INTEGER NO-UNDO.

  ASSIGN
    iPos    = 1
    iBtnCnt = 0.

  DO WHILE TRUE:
    ASSIGN
      iOpen  = INDEX(cLine, "(", iPos)
      iClose = INDEX(cLine, ")", iPos).

    IF iOpen = 0 OR iClose = 0 THEN LEAVE.
    IF iClose <= iOpen THEN LEAVE.

    ASSIGN
      cInner  = TRIM(SUBSTRING(cLine, iOpen + 1, iClose - iOpen - 1))
      iPos    = iClose + 1
      iBtnCnt = iBtnCnt + 1
      aiBtnMask[iBtnCnt] = 0.

    /* cInner bevat bijvoorbeeld: "0,3,4" */
    DO i = 1 TO NUM-ENTRIES(cInner, ","):
      ASSIGN cTok = TRIM(ENTRY(i, cInner, ",":U)).
      IF cTok <> "" THEN DO:
        iTok = INTEGER(cTok).
        /* Lamp index 0 is hoogste bit; mappen we gewoon rechtstreeks:
           knop-masker heeft bit (9 - iTok) bijvoorbeeld, als je max 10 lampen hebt.
           Om het simpel te houden, neem aan dat indices 0..9 zijn
           en gebruik 2 ** (9 - iTok). */
        aiBtnMask[iBtnCnt] = aiBtnMask[iBtnCnt] + exp(2, (9 - iTok)).
      END.
    END.
  END.

  RETURN iBtnCnt.
END FUNCTION.

/* Popcount van een integer (aantal bits op 1) */
FUNCTION fPopCount RETURNS INTEGER (INPUT iVal AS INTEGER):
  DEFINE VARIABLE cnt AS INTEGER NO-UNDO.
  DEFINE VARIABLE v   AS INTEGER NO-UNDO.

  ASSIGN
    cnt = 0
    v   = iVal.

  DO WHILE v <> 0:
    IF (v MOD 2) = 1 THEN cnt = cnt + 1.
    v = v / 2.
  END.

  RETURN cnt.
END FUNCTION.

/* Bereken minimum aantal knoppen (subset brute force) */
FUNCTION fMinPresses RETURNS INTEGER
  (INPUT iTarget  AS INTEGER,
   INPUT aiBtnMask AS INTEGER EXTENT,
   INPUT iBtnCnt  AS INTEGER):

  DEFINE VARIABLE maxState AS INTEGER NO-UNDO.
  DEFINE VARIABLE state    AS INTEGER NO-UNDO.
  DEFINE VARIABLE i        AS INTEGER NO-UNDO.
  DEFINE VARIABLE curMask  AS INTEGER NO-UNDO.
  DEFINE VARIABLE best     AS INTEGER NO-UNDO INITIAL ?.

  IF iBtnCnt = 0 THEN DO:
    IF iTarget = 0 THEN RETURN 0.
    RETURN ?.
  END.

  /* maxState = 2^iBtnCnt - 1 */
  ASSIGN maxState = exp(2, iBtnCnt) - 1.

  DO state = 0 TO maxState:
    ASSIGN curMask = 0.

    DO i = 1 TO iBtnCnt:
      IF (state / (exp(2,(i - 1)))) MOD 2 = 1 THEN
        curMask = binXor(curMask, aiBtnMask[i]).
    END.

    IF curMask = iTarget THEN DO:
      IF best = ? OR fPopCount(state) < best THEN
        best = fPopCount(state).
    END.
  END.

  RETURN best.
END FUNCTION.

/* MAIN */
DEFINE VARIABLE iTarget     AS INTEGER   NO-UNDO.
DEFINE VARIABLE iBtnCnt     AS INTEGER   NO-UNDO.
DEFINE VARIABLE aiBtnMask   AS INTEGER   EXTENT 16 NO-UNDO.
DEFINE VARIABLE iMinPresses AS INTEGER   NO-UNDO.

INPUT FROM "test.txt".
REPEAT:
  IMPORT UNFORMATTED cLine NO-ERROR.
  IF ERROR-STATUS:ERROR OR cLine = "" THEN LEAVE.

  cLine = fTrimAll(cLine).

  /* Sla lege/comment regels over */
  IF cLine = "" THEN NEXT.

  /* Patroon en knoppen parsen */
  ASSIGN
    iTarget = fParsePattern(cLine)
    iBtnCnt = fParseButtons(cLine, OUTPUT aiBtnMask).

  IF iTarget = ? OR iBtnCnt = 0 THEN NEXT.

  ASSIGN
    iMinPresses = fMinPresses(iTarget, aiBtnMask, iBtnCnt)
    iTotalMin   = iTotalMin + (IF iMinPresses = ? THEN 0 ELSE iMinPresses).
END.

/* Resultaat */
MESSAGE "Totaal minimum aantal drukken:" iTotalMin
  VIEW-AS ALERT-BOX INFO.
