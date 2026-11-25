
*MAIN
[eval exp='global.QChapter.enter("avg")']

*L31_02E0_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L31_02E0_sel1_1
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L31_02E2_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L31_02E2_sel1_1
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L31_02E3_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L31_02E3_sel1_1
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L31_02E4_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L31_02E4_sel1_1
[eval exp='Q.After_Flag[0] = 1']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L31_04C0_sel1_0
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L31_04C0_sel1_1
[qlie tag="syssub" name="Avg_SetRouteParam"]
[return]
[return]

*L31_04C2_Branch1
[if exp='Q.After_Flag[0] == 1']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[qlie tag="sysjmp" name="BranchReturn"]
[endif]
[qlie tag="syssub" name="Avg_SetRouteParam"]
[qlie tag="sysjmp" name="BranchReturn"]
[return]

*L32_01C0_Branch1
[if exp='Q.After_Flag[0] == 1']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[qlie tag="sysjmp" name="BranchReturn"]
[endif]
[qlie tag="syssub" name="Avg_SetRouteParam"]
[qlie tag="sysjmp" name="BranchReturn"]
[return]

*L33_02B0_Branch1
[if exp='Q.After_Flag[0] == 1']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[qlie tag="sysjmp" name="BranchReturn"]
[endif]
[qlie tag="syssub" name="Avg_SetRouteParam"]
[qlie tag="sysjmp" name="BranchReturn"]
[return]

*L33_02C0_Branch1
[if exp='Q.After_Flag[0] == 1']
[qlie tag="syssub" name="Avg_SetRouteParam"]
[qlie tag="sysjmp" name="BranchReturn"]
[endif]
[qlie tag="syssub" name="Avg_SetRouteParam"]
[qlie tag="sysjmp" name="BranchReturn"]
[return]
