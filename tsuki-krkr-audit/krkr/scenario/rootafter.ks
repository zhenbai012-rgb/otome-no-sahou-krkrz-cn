
*MAIN
[eval exp='global.QChapter.enter("avg2")']
[eval exp='Q._RouteFile = "Scenario\RootAfter.s"']
[eval exp='Q._SelectFile = "Scenario\selectAfter.s"']
[if exp='Q.Afteropen==1']
[qlie tag="sysjmp" name="RouteSelect"]
[endif]

*AS_00
[jump target="*MAIN" storage="scenario/アフター/as_00.ks"]

*AS_00_end
[eval exp='Q.Afteropen = 1']

*!RouteSelect
[eval exp='global.QChapter.leave("avg2")']
[qlie tag="syssub" name="SubTop"]
[qop name="case" arg="ResultBtnStr[0]"]
[eval exp='Q.ResultStr[0] = "MIZ"	\jmp']
[eval exp='Q.ResultStr[0] = "LUN"	\jmp']
[eval exp='Q.ResultStr[0] = "UFJ"	\jmp']
[eval exp='Q.ResultStr[0] = "MIN"	\jmp']
[eval exp='Q.ResultStr[0] = "APR"	\jmp']

*After_miz
[eval exp='Q.declare(Q, "l", "int", "#SystemVoiceEnable_MIZ")']
[if exp='Q.mizclearflag==0']
[eval exp='Q.SystemVoice = "悙曚"']
[eval exp='Q.InterfaceDesign = "悙曚"']
[endif]

*HAAS01
[jump target="*MAIN" storage="scenario/アフター/haas01.ks"]

*HAAS01_end

*HAAS02
[jump target="*MAIN" storage="scenario/アフター/haas02.ks"]

*HAAS02_end

*HAAS03
[jump target="*MAIN" storage="scenario/アフター/haas03.ks"]

*HAAS03_end

*HAAS04
[jump target="*MAIN" storage="scenario/アフター/haas04.ks"]

*HAAS04_end

*HAAS05
[jump target="*MAIN" storage="scenario/アフター/haas05.ks"]

*HAAS05_end

*HAAS06
[jump target="*MAIN" storage="scenario/アフター/haas06.ks"]

*HAAS06_end
[call target="*MAIN" storage="scenario/aftered_movie.ks"]

*HAAS06_end_skip
[eval exp='Q.SPOpenflag = 1']
[eval exp='Q.AfterClear = 1']
[eval exp='global.QChapter.leave("avg2")']
[eval exp='Q.copy(Q, "sys", "\\r")']

*After_lun
[eval exp='Q.declare(Q, "l", "int", "#SystemVoiceEnable_LUN")']
[if exp='Q.lunclearflag==0']
[eval exp='Q.SystemVoice = "ルナ"']
[eval exp='Q.InterfaceDesign = "ルナ"']
[endif]

*L31_01A
[jump target="*MAIN" storage="scenario/アフター/l31_01a.ks"]

*L31_01A_end

*L31_02A
[jump target="*MAIN" storage="scenario/アフター/l31_02a.ks"]

*L31_02A_end

*L31_02B
[jump target="*MAIN" storage="scenario/アフター/l31_02b.ks"]

*L31_02B_end

*L31_02C
[jump target="*MAIN" storage="scenario/アフター/l31_02c.ks"]

*L31_02C_end

*L31_02D
[jump target="*MAIN" storage="scenario/アフター/l31_02d.ks"]

*L31_02D_end

*L31_02E0
[jump target="*MAIN" storage="scenario/アフター/l31_02e0.ks"]

*L31_02E0_end

*L31_02E0_sel1_0

*L31_02E2_sel1_0

*L31_02E3_sel1_0

*L31_02E4_sel1_0

*L31_02E1
[jump target="*MAIN" storage="scenario/アフター/l31_02e1.ks"]

*L31_02E0_sel1_1

*L31_02E2
[jump target="*MAIN" storage="scenario/アフター/l31_02e2.ks"]

*L31_02E2_end

*L31_02E2_sel1_1

*L31_02E3
[jump target="*MAIN" storage="scenario/アフター/l31_02e3.ks"]

*L31_02E3_end

*L31_02E3_sel1_1

*L31_02E4
[jump target="*MAIN" storage="scenario/アフター/l31_02e4.ks"]

*L31_02E4_end

*L31_02E4_sel1_1

*L31_02E5
[jump target="*MAIN" storage="scenario/アフター/l31_02e5.ks"]

*L31_02E5_end

*L31_02E6
[jump target="*MAIN" storage="scenario/アフター/l31_02e6.ks"]

*L31_02E6_end

*L31_02E1_end

*L31_03A
[jump target="*MAIN" storage="scenario/アフター/l31_03a.ks"]

*L31_03A_end

*L31_04A
[jump target="*MAIN" storage="scenario/アフター/l31_04a.ks"]

*L31_04A_end

*L31_04B
[jump target="*MAIN" storage="scenario/アフター/l31_04b.ks"]

*L31_04B_end

*L31_04C0
[jump target="*MAIN" storage="scenario/アフター/l31_04c0.ks"]

*L31_04C0_end

*L31_04C0_sel1_0

*L31_04C1
[jump target="*MAIN" storage="scenario/アフター/l31_04c1.ks"]

*L31_04C0_sel1_1

*L31_04C2
[jump target="*MAIN" storage="scenario/アフター/l31_04c2.ks"]

*L31_04C2_end

*L31_04C2_Branch1_1

*L31_04C3
[jump target="*MAIN" storage="scenario/アフター/l31_04c3.ks"]

*L31_04C3_end

*L31_04C4
[jump target="*MAIN" storage="scenario/アフター/l31_04c4.ks"]

*L31_04C4_end

*L31_04C2_Branch1_0

*L31_04C1_end

*L32_01A
[jump target="*MAIN" storage="scenario/アフター/l32_01a.ks"]

*L32_01A_end

*L32_01B
[jump target="*MAIN" storage="scenario/アフター/l32_01b.ks"]

*L32_01B_end

*L32_01C0
[jump target="*MAIN" storage="scenario/アフター/l32_01c0.ks"]

*L32_01C0_end

*L32_01C0_Branch1_1

*L32_01C1
[jump target="*MAIN" storage="scenario/アフター/l32_01c1.ks"]

*L32_01C0_Branch1_0

*L32_01C2
[jump target="*MAIN" storage="scenario/アフター/l32_01c2.ks"]

*L32_01C2_end

*L32_01C3
[jump target="*MAIN" storage="scenario/アフター/l32_01c3.ks"]

*L32_01C3_end

*L32_01C1_end

*L33_01A
[jump target="*MAIN" storage="scenario/アフター/l33_01a.ks"]

*L33_01A_end

*L33_01B
[jump target="*MAIN" storage="scenario/アフター/l33_01b.ks"]

*L33_01B_end

*L33_01C
[jump target="*MAIN" storage="scenario/アフター/l33_01c.ks"]

*L33_01C_end

*L33_02A
[jump target="*MAIN" storage="scenario/アフター/l33_02a.ks"]

*L33_02A_end

*L33_02B0
[jump target="*MAIN" storage="scenario/アフター/l33_02b0.ks"]

*L33_02B0_end

*L33_02B0_Branch1_0

*L33_02B1
[jump target="*MAIN" storage="scenario/アフター/l33_02b1.ks"]

*L33_02B0_Branch1_1

*L33_02B2
[jump target="*MAIN" storage="scenario/アフター/l33_02b2.ks"]

*L33_02B2_end

*L33_02B1_end

*L33_02C0
[jump target="*MAIN" storage="scenario/アフター/l33_02c0.ks"]

*L33_02C0_end

*L33_02C0_Branch1_0

*L33_02C1
[jump target="*MAIN" storage="scenario/アフター/l33_02c1.ks"]

*L33_02C1_end
[call target="*MAIN" storage="scenario/aftered_movie.ks"]
[jump target="*L33_02C1_end_skip"]

*L33_02C0_Branch1_1

*L33_02C2
[jump target="*MAIN" storage="scenario/アフター/l33_02c2.ks"]

*L33_02C2_end
[call target="*MAIN" storage="scenario/aftered_movie.ks"]
[jump target="*L33_02C2_end_skip"]

*L33_02C1_end_skip

*L33_02C2_end_skip
[eval exp='Q.AfterClear = 1']
[eval exp='Q.SPOpenflag = 1']
[eval exp='global.QChapter.leave("avg2")']
[eval exp='Q.copy(Q, "sys", "\\r")']

*After_you
[eval exp='Q.declare(Q, "l", "int", "#SystemVoiceEnable_UFJ")']
[if exp='Q.yurclearflag==0']
[eval exp='Q.SystemVoice = "ユルシュール"']
[eval exp='Q.InterfaceDesign = "ユルシュール"']
[endif]

*U31_01A
[jump target="*MAIN" storage="scenario/アフター/u31_01a.ks"]

*U31_01A_end

*U31_02A
[jump target="*MAIN" storage="scenario/アフター/u31_02a.ks"]

*U31_02A_end

*U31_02B
[jump target="*MAIN" storage="scenario/アフター/u31_02b.ks"]

*U31_02B_end

*U32_01A
[jump target="*MAIN" storage="scenario/アフター/u32_01a.ks"]

*U32_01A_end

*U32_01B
[jump target="*MAIN" storage="scenario/アフター/u32_01b.ks"]

*U32_01B_end

*U32_01C
[jump target="*MAIN" storage="scenario/アフター/u32_01c.ks"]

*U32_01C_end

*U32_02A
[jump target="*MAIN" storage="scenario/アフター/u32_02a.ks"]

*U32_02A_end

*U32_02B
[jump target="*MAIN" storage="scenario/アフター/u32_02b.ks"]

*U32_02B_end

*U32_02C
[jump target="*MAIN" storage="scenario/アフター/u32_02c.ks"]

*U32_02C_end

*U32_02D
[jump target="*MAIN" storage="scenario/アフター/u32_02d.ks"]

*U32_02D_end

*U32_02E
[jump target="*MAIN" storage="scenario/アフター/u32_02e.ks"]

*U32_02E_end

*U32_03A
[jump target="*MAIN" storage="scenario/アフター/u32_03a.ks"]

*U32_03A_end

*U32_04A
[jump target="*MAIN" storage="scenario/アフター/u32_04a.ks"]

*U32_04A_end
[call target="*MAIN" storage="scenario/aftered_movie.ks"]

*U32_04A_end_skip
[eval exp='Q.AfterClear = 1']
[eval exp='Q.SPOpenflag = 1']
[eval exp='global.QChapter.leave("avg2")']
[eval exp='Q.copy(Q, "sys", "\\r")']

*After_min
[eval exp='Q.declare(Q, "l", "int", "#SystemVoiceEnable_MIN")']
[if exp='Q.minclearflag==0']
[eval exp='Q.SystemVoice = "柀"']
[eval exp='Q.InterfaceDesign = "柀"']
[endif]

*YAAS01
[jump target="*MAIN" storage="scenario/アフター/yaas01.ks"]

*YAAS01_end

*YAAS02
[jump target="*MAIN" storage="scenario/アフター/yaas02.ks"]

*YAAS02_end

*YAAS03
[jump target="*MAIN" storage="scenario/アフター/yaas03.ks"]

*YAAS03_end

*YAAS04
[jump target="*MAIN" storage="scenario/アフター/yaas04.ks"]

*YAAS04_end

*YAAS05
[jump target="*MAIN" storage="scenario/アフター/yaas05.ks"]

*YAAS05_end

*YAAS06
[jump target="*MAIN" storage="scenario/アフター/yaas06.ks"]

*YAAS06_end

*YAAS07
[jump target="*MAIN" storage="scenario/アフター/yaas07.ks"]

*YAAS07_end
[call target="*MAIN" storage="scenario/aftered_movie.ks"]

*YAAS07_end_skip
[eval exp='Q.AfterClear = 1']
[eval exp='Q.SPOpenflag = 1']
[eval exp='global.QChapter.leave("avg2")']
[eval exp='Q.copy(Q, "sys", "\\r")']

*GoApril
[eval exp='global.QChapter.leave("avg2")']
[jump target="*MAIN" storage="scenario/AprilTitle/main.ks"]
