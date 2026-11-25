
*!GameValueInit
[qop name="vexs" arg="#AfterClear"]
[if exp='Q.ResultInt[0]==0']
[eval exp='Q.declare(Q, "l", "int", "#Game_ClearFlag[16],yurclearflag,mizclearflag,minclearflag,lunclearflag,badendflag,SPOpenflag,#AfterClear,#AfterOpen")']
[endif]
[qop name="vexs" arg="After_Flag"]
[if exp='Q.ResultInt[0]==0']
[eval exp='Q.declare(Q, "g", "int", "Game_RouteFlag[16],yurflag,mizflag,minflag,lunflag,After_Flag[16]")']
[eval exp='Q.declare(Q, "g", "str", "RouteName")']
[endif]
[eval exp='Q.declare(Q, "g", "str", "_HomeFile,_HomeLabel,_RouteFile,_SelectFile,Avg_SelectCurLabel,Avg_BranchCurLabel")']
[eval exp='Q.declare(Q, "g", "int", "AVG_SceneOnSkip")']
[eval exp='Q.AVG_SceneOnSkip = 0']
[eval exp='Q._RouteFile = "Scenario\Root.s"']
[eval exp='Q._SelectFile = "Scenario\select.s"']
[return]

*!GameValueReset
[qlie tag="syssub" name="GameValueInit"]
[qop name="init" arg="Game_RouteFlag,After_Flag"]
[return]
