
*MAIN
[eval exp='global.QChapter.enter("avg")']

*C04_02C0_sel1_0
[eval exp='Q.yurflag++']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C04_02C0_sel1_1
[eval exp='Q.mizflag++']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C04_03A0_sel1_0
[eval exp='Q.lunflag++']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C04_03A0_sel1_1
[eval exp='Q.minflag++']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C04_04B0_sel1_0
[eval exp='Q.lunflag++']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C04_04B0_sel1_1
[eval exp='Q.yurflag++']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C04_05A_sel1_0
[eval exp='Q.minflag++']
[eval exp='Q.mizflag++']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C04_05A_sel1_1
[eval exp='Q.lunflag++']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C05_02D0_sel1_0
[eval exp='Q.minflag++']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C05_02D0_sel1_1
[eval exp='Q.yurflag++']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C06_02A0_sel1_0
[eval exp='Q.mizflag++']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C06_02A0_sel1_1
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C07_01A0_Branch1
[if exp='Q.lunflag < 3']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[qlie tag="sysjmp" name="BranchReturn"]
[endif]
[qlie tag="syssub" name="Avg_SetRouteParam"]
[qlie tag="sysjmp" name="BranchReturn"]
[return]

*C07_01A0_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*C07_01A0_sel1_1
[eval exp='Q.RouteName = "ルナ"']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L12_04D0_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L12_04D0_sel1_1
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L12_04D2_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L12_04D2_sel1_1
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L12_04D3_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L12_04D3_sel1_1
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L12_04D4_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L12_04D4_sel1_1
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L12_04D5_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L12_04D5_sel1_1
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*H12_02C_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*H12_02C_sel1_1
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*H12_03A_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*H12_03A_sel1_1
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*RouteBunki
[eval exp='Q.declare(Q, "l", "str", "golabel")']
[if exp='Q.RouteName=="ルナ"']
[eval exp='Q.golabel = "@@GoLunRoute"']
[qlie tag="jmp" raw="golabel,_RouteFile"]
[endif]
[if exp='(Q.yurflag <= 1)&&(Q.mizflag <= 1)&&(Q.minflag <= 1)']
[eval exp='Q.golabel = "@@GoBadEnd"']
[qlie tag="jmp" raw="golabel,_RouteFile"]
[endif]
[if exp='(Q.mizflag >= Q.yurflag)&&(Q.mizflag >= Q.minflag)']
[eval exp='Q.golabel = "@@GomizRoute"']
[qlie tag="jmp" raw="golabel,_RouteFile"]
[endif]
[if exp='(Q.yurflag >= Q.mizflag)&&(Q.yurflag >= Q.minflag)']
[eval exp='Q.golabel = "@@GoYouRoute"']
[qlie tag="jmp" raw="golabel,_RouteFile"]
[endif]
[eval exp='Q.golabel = "@@GominRoute"']
[qlie tag="jmp" raw="golabel,_RouteFile"]
[return]
