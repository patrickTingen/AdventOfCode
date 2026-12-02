/* AoC 2026 day 02a 
 */ 
DEFINE VARIABLE cProgram   AS CHARACTER NO-UNDO.
DEFINE VARIABLE cWaypoints AS CHARACTER NO-UNDO.
DEFINE VARIABLE iPosition  AS INTEGER   NO-UNDO.
DEFINE VARIABLE i          AS INTEGER   NO-UNDO.
DEFINE VARIABLE cInstr     AS CHARACTER NO-UNDO.
DEFINE VARIABLE iNewPos    AS INTEGER   NO-UNDO.
DEFINE VARIABLE iDistance  AS INTEGER   NO-UNDO.

cWaypoints = "roygbv" + "roygbv".
cProgram   = "ogogbrrrbgovgrorgbvvgrrgvbbgggrrgvorrvorvvgoggrbbovgrgvobgboooovbvrgoogvbbvgrrrrbovoorgbovrbvvrbvrorbboovbgrggogrbovbgvrrrrobvovvrvgrvvgbgbggggvbgvbrggoorbvrbvrvgrvoggvbggorbbgroborvrovrvvorvrgogvorgobgggoogggvggrorvbgrvrorgggbvvgbrvbbgoorbvrovvorrorboboooggooovvorborggbboobrroobvbbvvorgggrogrorgovbvbvvroborbrboororbvrgoborvgovorrgvvvgororrbrovbbrvvrbrgoggvvrvvbrbrggrrgvvobggrggvgrororoggbvrbororvgvvovvvvvrrrgvovbvrgbgrggvovogbvgvgrbrorbgogrorrgvbggbgrvgbrgggobggrggrrrgvbobvvrgobgvgobbgrgrrbvbovrorbbvbobvvoboogovvgrobbborovogbggobvrvvgrvogooorrbvrgrorrbvgbgvvbrbrrrrvgvbbovvrbborrrbgrgovrggrvovrvrggvoovboovbvvrbvgrgggovvogrborrvogogbooggvrbbrrovgvgrgogrgbbrvrrrovgvobbvrorrgrvrrovvrvvogbgbgvbroovogobgvrgoggggrbrgrbovobvvgvgborvovbvbbbvoroboobgogorrrbvrvgrvgrvvgvogvogvrgvvgrrorvogvgvgrggrrggvrvvvrvggrrborgrogoroorgrborbooggbrvoorobbvboogrvrvbvobogobbvvgorrvgvvogboroovrbogrvovroggbrbbooroovggvvgroorvgrgboogogorobrggvbgvbvoorbbrvrbvrvgvgrbgvbbovbgvggbrogvgbgbrbovorgvggggrgvvvvrrvroovgvvoogorrgoovoroorrrboogvrobvggorvogrggogoovorvvbbvgrvgrbbrovoororrvvbobvgbvgoogogorbbobgvbbb".
iPosition  = 1.

DO i = 1 TO LENGTH(cProgram):

  cInstr  = SUBSTRING(cProgram,i,1).
  iNewPos = INDEX(cWaypoints,cInstr,iPosition + 1).

  iDistance = iDistance + (iNewPos - iPosition).

  iPosition = iNewPos. 
  IF iPosition > 6 THEN iPosition = iPosition - 6.

END.

MESSAGE iDistance // 3958
  VIEW-AS ALERT-BOX INFORMATION BUTTONS OK.
