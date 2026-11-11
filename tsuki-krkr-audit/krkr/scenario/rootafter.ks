; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[if exp="Q.Afteropen==1"]
[qlie tag="sysjmp" name="RouteSelect"]
[endif]

*AS_00
[jump target="*MAIN" storage="scenario/アフター/AS_00.ks"]

*AS_00_end
[eval exp="1"]

*!RouteSelect
[qlie tag="syssub" name="Avg_Free"]
[qlie tag="syssub" name="SubTop"]
[qop name="case" arg="ResultBtnStr[0]"]
[eval exp='Q.ResultStr[0] = "MIZ"	\\jmp']
[eval exp='Q.ResultStr[0] = "LUN"	\\jmp']
[eval exp='Q.ResultStr[0] = "UFJ"	\\jmp']
[eval exp='Q.ResultStr[0] = "MIN"	\\jmp']
[eval exp='Q.ResultStr[0] = "APR"	\\jmp']

*After_miz
[eval exp='Q.declare(Q, "l", "int", "#SystemVoiceEnable_MIZ")']
[if exp="Q.mizclearflag==0"]
[eval exp='"瑞穂"']
[eval exp='"瑞穂"']
[endif]

*HAAS01
[jump target="*MAIN" storage="scenario/アフター/HAAS01.ks"]

*HAAS01_end

*HAAS02
[jump target="*MAIN" storage="scenario/アフター/HAAS02.ks"]

*HAAS02_end

*HAAS03
[jump target="*MAIN" storage="scenario/アフター/HAAS03.ks"]

*HAAS03_end

*HAAS04
[jump target="*MAIN" storage="scenario/アフター/HAAS04.ks"]

*HAAS04_end

*HAAS05
[jump target="*MAIN" storage="scenario/アフター/HAAS05.ks"]

*HAAS05_end

*HAAS06
[jump target="*MAIN" storage="scenario/アフター/HAAS06.ks"]

*HAAS06_end
[call target="*MAIN" storage="scenario/AfterED_Movie.ks"]

*HAAS06_end_skip
[eval exp="1"]
[eval exp="1"]
; engine include skipped: AVG2/footer.s
[eval exp='Q.copy(Q, "sys", "\\r")']

*After_lun
[eval exp='Q.declare(Q, "l", "int", "#SystemVoiceEnable_LUN")']
[if exp="Q.lunclearflag==0"]
[eval exp='"ルナ"']
[eval exp='"ルナ"']
[endif]

*L31_01A
[jump target="*MAIN" storage="scenario/アフター/L31_01A.ks"]

*L31_01A_end

*L31_02A
[jump target="*MAIN" storage="scenario/アフター/L31_02A.ks"]

*L31_02A_end

*L31_02B
[jump target="*MAIN" storage="scenario/アフター/L31_02B.ks"]

*L31_02B_end

*L31_02C
[jump target="*MAIN" storage="scenario/アフター/L31_02C.ks"]

*L31_02C_end

*L31_02D
[jump target="*MAIN" storage="scenario/アフター/L31_02D.ks"]

*L31_02D_end

*L31_02E0
[jump target="*MAIN" storage="scenario/アフター/L31_02E0.ks"]

*L31_02E0_end

*L31_02E0_sel1_0

*L31_02E2_sel1_0

*L31_02E3_sel1_0

*L31_02E4_sel1_0

*L31_02E1
[jump target="*MAIN" storage="scenario/アフター/L31_02E1.ks"]

*L31_02E0_sel1_1

*L31_02E2
[jump target="*MAIN" storage="scenario/アフター/L31_02E2.ks"]

*L31_02E2_end

*L31_02E2_sel1_1

*L31_02E3
[jump target="*MAIN" storage="scenario/アフター/L31_02E3.ks"]

*L31_02E3_end

*L31_02E3_sel1_1

*L31_02E4
[jump target="*MAIN" storage="scenario/アフター/L31_02E4.ks"]

*L31_02E4_end

*L31_02E4_sel1_1

*L31_02E5
[jump target="*MAIN" storage="scenario/アフター/L31_02E5.ks"]

*L31_02E5_end

*L31_02E6
[jump target="*MAIN" storage="scenario/アフター/L31_02E6.ks"]

*L31_02E6_end

*L31_02E1_end

*L31_03A
[jump target="*MAIN" storage="scenario/アフター/L31_03A.ks"]

*L31_03A_end

*L31_04A
[jump target="*MAIN" storage="scenario/アフター/L31_04A.ks"]

*L31_04A_end

*L31_04B
[jump target="*MAIN" storage="scenario/アフター/L31_04B.ks"]

*L31_04B_end

*L31_04C0
[jump target="*MAIN" storage="scenario/アフター/L31_04C0.ks"]

*L31_04C0_end

*L31_04C0_sel1_0

*L31_04C1
[jump target="*MAIN" storage="scenario/アフター/L31_04C1.ks"]

*L31_04C0_sel1_1

*L31_04C2
[jump target="*MAIN" storage="scenario/アフター/L31_04C2.ks"]

*L31_04C2_end

*L31_04C2_Branch1_1

*L31_04C3
[jump target="*MAIN" storage="scenario/アフター/L31_04C3.ks"]

*L31_04C3_end

*L31_04C4
[jump target="*MAIN" storage="scenario/アフター/L31_04C4.ks"]

*L31_04C4_end

*L31_04C2_Branch1_0

*L31_04C1_end

*L32_01A
[jump target="*MAIN" storage="scenario/アフター/L32_01A.ks"]

*L32_01A_end

*L32_01B
[jump target="*MAIN" storage="scenario/アフター/L32_01B.ks"]

*L32_01B_end

*L32_01C0
[jump target="*MAIN" storage="scenario/アフター/L32_01C0.ks"]

*L32_01C0_end

*L32_01C0_Branch1_1

*L32_01C1
[jump target="*MAIN" storage="scenario/アフター/L32_01C1.ks"]

*L32_01C0_Branch1_0

*L32_01C2
[jump target="*MAIN" storage="scenario/アフター/L32_01C2.ks"]

*L32_01C2_end

*L32_01C3
[jump target="*MAIN" storage="scenario/アフター/L32_01C3.ks"]

*L32_01C3_end

*L32_01C1_end

*L33_01A
[jump target="*MAIN" storage="scenario/アフター/L33_01A.ks"]

*L33_01A_end

*L33_01B
[jump target="*MAIN" storage="scenario/アフター/L33_01B.ks"]

*L33_01B_end

*L33_01C
[jump target="*MAIN" storage="scenario/アフター/L33_01C.ks"]

*L33_01C_end

*L33_02A
[jump target="*MAIN" storage="scenario/アフター/L33_02A.ks"]

*L33_02A_end

*L33_02B0
[jump target="*MAIN" storage="scenario/アフター/L33_02B0.ks"]

*L33_02B0_end

*L33_02B0_Branch1_0

*L33_02B1
[jump target="*MAIN" storage="scenario/アフター/L33_02B1.ks"]

*L33_02B0_Branch1_1

*L33_02B2
[jump target="*MAIN" storage="scenario/アフター/L33_02B2.ks"]

*L33_02B2_end

*L33_02B1_end

*L33_02C0
[jump target="*MAIN" storage="scenario/アフター/L33_02C0.ks"]

*L33_02C0_end

*L33_02C0_Branch1_0

*L33_02C1
[jump target="*MAIN" storage="scenario/アフター/L33_02C1.ks"]

*L33_02C1_end
[call target="*MAIN" storage="scenario/AfterED_Movie.ks"]
[jump target="*L33_02C1_end_skip"]

*L33_02C0_Branch1_1

*L33_02C2
[jump target="*MAIN" storage="scenario/アフター/L33_02C2.ks"]

*L33_02C2_end
[call target="*MAIN" storage="scenario/AfterED_Movie.ks"]
[jump target="*L33_02C2_end_skip"]

*L33_02C1_end_skip

*L33_02C2_end_skip
[eval exp="1"]
[eval exp="1"]
; engine include skipped: AVG2/footer.s
[eval exp='Q.copy(Q, "sys", "\\r")']

*After_you
[eval exp='Q.declare(Q, "l", "int", "#SystemVoiceEnable_UFJ")']
[if exp="Q.yurclearflag==0"]
[eval exp='"ユルシュール"']
[eval exp='"ユルシュール"']
[endif]

*U31_01A
[jump target="*MAIN" storage="scenario/アフター/U31_01A.ks"]

*U31_01A_end

*U31_02A
[jump target="*MAIN" storage="scenario/アフター/U31_02A.ks"]

*U31_02A_end

*U31_02B
[jump target="*MAIN" storage="scenario/アフター/U31_02B.ks"]

*U31_02B_end

*U32_01A
[jump target="*MAIN" storage="scenario/アフター/U32_01A.ks"]

*U32_01A_end

*U32_01B
[jump target="*MAIN" storage="scenario/アフター/U32_01B.ks"]

*U32_01B_end

*U32_01C
[jump target="*MAIN" storage="scenario/アフター/U32_01C.ks"]

*U32_01C_end

*U32_02A
[jump target="*MAIN" storage="scenario/アフター/U32_02A.ks"]

*U32_02A_end

*U32_02B
[jump target="*MAIN" storage="scenario/アフター/U32_02B.ks"]

*U32_02B_end

*U32_02C
[jump target="*MAIN" storage="scenario/アフター/U32_02C.ks"]

*U32_02C_end

*U32_02D
[jump target="*MAIN" storage="scenario/アフター/U32_02D.ks"]

*U32_02D_end

*U32_02E
[jump target="*MAIN" storage="scenario/アフター/U32_02E.ks"]

*U32_02E_end

*U32_03A
[jump target="*MAIN" storage="scenario/アフター/U32_03A.ks"]

*U32_03A_end

*U32_04A
[jump target="*MAIN" storage="scenario/アフター/U32_04A.ks"]

*U32_04A_end
[call target="*MAIN" storage="scenario/AfterED_Movie.ks"]

*U32_04A_end_skip
[eval exp="1"]
[eval exp="1"]
; engine include skipped: AVG2/footer.s
[eval exp='Q.copy(Q, "sys", "\\r")']

*After_min
[eval exp='Q.declare(Q, "l", "int", "#SystemVoiceEnable_MIN")']
[if exp="Q.minclearflag==0"]
[eval exp='"湊"']
[eval exp='"湊"']
[endif]

*YAAS01
[jump target="*MAIN" storage="scenario/アフター/YAAS01.ks"]

*YAAS01_end

*YAAS02
[jump target="*MAIN" storage="scenario/アフター/YAAS02.ks"]

*YAAS02_end

*YAAS03
[jump target="*MAIN" storage="scenario/アフター/YAAS03.ks"]

*YAAS03_end

*YAAS04
[jump target="*MAIN" storage="scenario/アフター/YAAS04.ks"]

*YAAS04_end

*YAAS05
[jump target="*MAIN" storage="scenario/アフター/YAAS05.ks"]

*YAAS05_end

*YAAS06
[jump target="*MAIN" storage="scenario/アフター/YAAS06.ks"]

*YAAS06_end

*YAAS07
[jump target="*MAIN" storage="scenario/アフター/YAAS07.ks"]

*YAAS07_end
[call target="*MAIN" storage="scenario/AfterED_Movie.ks"]

*YAAS07_end_skip
[eval exp="1"]
[eval exp="1"]
; engine include skipped: AVG2/footer.s
[eval exp='Q.copy(Q, "sys", "\\r")']

*GoApril
; engine include skipped: AVG2/footer.s
[jump target="*MAIN" storage="scenario/AprilTitle/main.ks"]
