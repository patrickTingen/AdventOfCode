/* AoC 2026 day 02b 
 */ 
DEFINE VARIABLE gcWaypoints AS CHARACTER NO-UNDO INITIAL "roygbv".

FUNCTION getDistance RETURNS INTEGER (pcProgram AS CHARACTER):

  DEFINE VARIABLE iPosition  AS INTEGER   NO-UNDO INITIAL 1.
  DEFINE VARIABLE i          AS INTEGER   NO-UNDO.
  DEFINE VARIABLE cInstr     AS CHARACTER NO-UNDO.
  DEFINE VARIABLE iNewPos    AS INTEGER   NO-UNDO.
  DEFINE VARIABLE iDistance  AS INTEGER   NO-UNDO.

  DO i = 1 TO LENGTH(pcProgram):
 
    cInstr  = SUBSTRING(pcProgram,i,1).
    iNewPos = INDEX(gcWaypoints + gcWaypoints,cInstr,iPosition + 1).
    iDistance = iDistance + (iNewPos - iPosition).
 
    iPosition = iNewPos. 
    IF iPosition > 6 THEN iPosition = iPosition - 6.
 
  END.

  RETURN iDistance.
END FUNCTION. 


FUNCTION rearrange RETURNS CHARACTER (pcProgram AS CHARACTER):

  DEFINE VARIABLE i         AS INTEGER   NO-UNDO.
  DEFINE VARIABLE cBest     AS CHARACTER NO-UNDO.
  DEFINE VARIABLE iBest     AS INTEGER   NO-UNDO.
  DEFINE VARIABLE cProg     AS CHARACTER NO-UNDO.
  DEFINE VARIABLE iPosition AS INTEGER   NO-UNDO INITIAL 1.
  DEFINE VARIABLE cCurrent  AS CHARACTER NO-UNDO INITIAL "r".

  REPEAT:

    // Where are we in the sequence of waypoints
    iPosition = INDEX(gcWaypoints,cCurrent).

    // What would be the best jump and is it available?
    DO i = 6 TO 1 BY -1: 
      cBest = SUBSTRING(gcWaypoints + gcWaypoints,iPosition + i,1).
      iBest = INDEX(pcProgram,cBest).
      IF iBest > 0 THEN LEAVE. 
    END.

    cProg = cProg + cBest. 
    SUBSTRING(pcProgram,iBest,1) = ''.

    IF pcProgram = '' THEN LEAVE. 
  END.

  RETURN cProg.
END FUNCTION. 


MESSAGE getDistance( rearrange("ogogbrrrbgovgrorgbvvgrrgvbbgggrrgvorrvorvvgoggrbbovgrgvobgboooovbvrgoogvbbvgrrrrbovoorgbovrbvvrbvrorbboovbgrggogrbovbgvrrrrobvovvrvgrvvgbgbggggvbgvbrggoorbvrbvrvgrvoggvbggorbbgroborvrovrvvorvrgogvorgobgggoogggvggrorvbgrvrorgggbvvgbrvbbgoorbvrovvorrorboboooggooovvorborggbboobrroobvbbvvorgggrogrorgovbvbvvroborbrboororbvrgoborvgovorrgvvvgororrbrovbbrvvrbrgoggvvrvvbrbrggrrgvvobggrggvgrororoggbvrbororvgvvovvvvvrrrgvovbvrgbgrggvovogbvgvgrbrorbgogrorrgvbggbgrvgbrgggobggrggrrrgvbobvvrgobgvgobbgrgrrbvbovrorbbvbobvvoboogovvgrobbborovogbggobvrvvgrvogooorrbvrgrorrbvgbgvvbrbrrrrvgvbbovvrbborrrbgrgovrggrvovrvrggvoovboovbvvrbvgrgggovvogrborrvogogbooggvrbbrrovgvgrgogrgbbrvrrrovgvobbvrorrgrvrrovvrvvogbgbgvbroovogobgvrgoggggrbrgrbovobvvgvgborvovbvbbbvoroboobgogorrrbvrvgrvgrvvgvogvogvrgvvgrrorvogvgvgrggrrggvrvvvrvggrrborgrogoroorgrborbooggbrvoorobbvboogrvrvbvobogobbvvgorrvgvvogboroovrbogrvovroggbrbbooroovggvvgroorvgrgboogogorobrggvbgvbvoorbbrvrbvrvgvgrbgvbbovbgvggbrogvgbgbrbovorgvggggrgvvvvrrvroovgvvoogorrgoovoroorrrboogvrobvggorvogrggogoovorvvbbvgrvgrbbrovoororrvvbobvgbvgoogogorbbobgvbbb") ) // 6511
  VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.
