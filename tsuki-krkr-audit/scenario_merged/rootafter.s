

















@@@AVG2\header.s
















@@MAIN
















\cal,_RouteFile = "Scenario\RootAfter.s"
\cal,_SelectFile = "Scenario\selectAfter.s"

















\if,#Afteropen==1\then
	\jmp,@@!RouteSelect
\end
















@@AS_00
\jmp,@@TOP,"Scenario\アフター\AS_00.s"
@@AS_00_end
\cal,#Afteropen=1

















@@!RouteSelect
\sub,@@!Avg_Free		
\sub,@@!SubTop,"Script\RouteSelect\main.s"
\case,ResultBtnStr[0]
	\ans,"MIZ"	\jmp,@@After_miz
	\ans,"LUN"	\jmp,@@After_lun
	\ans,"UFJ"	\jmp,@@After_you
	\ans,"MIN"	\jmp,@@After_min
	\ans,"APR"	\jmp,@@GoApril
\end

































@@After_miz
















\svar,int,#SystemVoiceEnable_MIZ
\if,mizclearflag==0\then
	\cal,#SystemVoice="瑞穂"
	\cal,#InterfaceDesign="瑞穂"
\end
















@@HAAS01
\jmp,@@TOP,"Scenario\アフター\HAAS01.s"
@@HAAS01_end
















@@HAAS02
\jmp,@@TOP,"Scenario\アフター\HAAS02.s"
@@HAAS02_end
















@@HAAS03
\jmp,@@TOP,"Scenario\アフター\HAAS03.s"
@@HAAS03_end
















@@HAAS04
\jmp,@@TOP,"Scenario\アフター\HAAS04.s"
@@HAAS04_end
















@@HAAS05
\jmp,@@TOP,"Scenario\アフター\HAAS05.s"
@@HAAS05_end
















@@HAAS06
\jmp,@@TOP,"Scenario\アフター\HAAS06.s"
@@HAAS06_end

















\sub,@@TOP,"Scenario\AfterED_Movie.s","瑞穂ＡＦ"
















@@HAAS06_end_skip
















\cal,SPOpenflag=1
















\cal,#AfterClear=1


















@@@AVG2\footer.s
\scp,sys	\r
















@@After_lun
















\svar,int,#SystemVoiceEnable_LUN
\if,lunclearflag==0\then
	\cal,#SystemVoice="ルナ"
	\cal,#InterfaceDesign="ルナ"
\end

































@@L31_01A
\jmp,@@TOP,"Scenario\アフター\L31_01A.s"
@@L31_01A_end
















@@L31_02A
\jmp,@@TOP,"Scenario\アフター\L31_02A.s"
@@L31_02A_end
















@@L31_02B
\jmp,@@TOP,"Scenario\アフター\L31_02B.s"
@@L31_02B_end
















@@L31_02C
\jmp,@@TOP,"Scenario\アフター\L31_02C.s"
@@L31_02C_end
















@@L31_02D
\jmp,@@TOP,"Scenario\アフター\L31_02D.s"
@@L31_02D_end
















@@L31_02E0
\jmp,@@TOP,"Scenario\アフター\L31_02E0.s"
@@L31_02E0_end
















@@L31_02E0_sel1_0
@@L31_02E2_sel1_0
@@L31_02E3_sel1_0
@@L31_02E4_sel1_0
@@L31_02E1
\jmp,@@TOP,"Scenario\アフター\L31_02E1.s"

















@@L31_02E0_sel1_1
















@@L31_02E2
\jmp,@@TOP,"Scenario\アフター\L31_02E2.s"
@@L31_02E2_end
















@@L31_02E2_sel1_1
















@@L31_02E3
\jmp,@@TOP,"Scenario\アフター\L31_02E3.s"
@@L31_02E3_end
















@@L31_02E3_sel1_1
















@@L31_02E4
\jmp,@@TOP,"Scenario\アフター\L31_02E4.s"
@@L31_02E4_end
















@@L31_02E4_sel1_1
















@@L31_02E5
\jmp,@@TOP,"Scenario\アフター\L31_02E5.s"
@@L31_02E5_end
















@@L31_02E6
\jmp,@@TOP,"Scenario\アフター\L31_02E6.s"
@@L31_02E6_end
















@@L31_02E1_end
















@@L31_03A
\jmp,@@TOP,"Scenario\アフター\L31_03A.s"
@@L31_03A_end
















@@L31_04A
\jmp,@@TOP,"Scenario\アフター\L31_04A.s"
@@L31_04A_end
















@@L31_04B
\jmp,@@TOP,"Scenario\アフター\L31_04B.s"
@@L31_04B_end
















@@L31_04C0
\jmp,@@TOP,"Scenario\アフター\L31_04C0.s"
@@L31_04C0_end
















@@L31_04C0_sel1_0
















@@L31_04C1
\jmp,@@TOP,"Scenario\アフター\L31_04C1.s"

















@@L31_04C0_sel1_1
















@@L31_04C2
\jmp,@@TOP,"Scenario\アフター\L31_04C2.s"
@@L31_04C2_end
















@@L31_04C2_Branch1_1
















@@L31_04C3
\jmp,@@TOP,"Scenario\アフター\L31_04C3.s"
@@L31_04C3_end
















@@L31_04C4
\jmp,@@TOP,"Scenario\アフター\L31_04C4.s"
@@L31_04C4_end
















@@L31_04C2_Branch1_0
@@L31_04C1_end
















@@L32_01A
\jmp,@@TOP,"Scenario\アフター\L32_01A.s"
@@L32_01A_end
















@@L32_01B
\jmp,@@TOP,"Scenario\アフター\L32_01B.s"
@@L32_01B_end
















@@L32_01C0
\jmp,@@TOP,"Scenario\アフター\L32_01C0.s"
@@L32_01C0_end
















@@L32_01C0_Branch1_1
















@@L32_01C1
\jmp,@@TOP,"Scenario\アフター\L32_01C1.s"
















@@L32_01C0_Branch1_0
















@@L32_01C2
\jmp,@@TOP,"Scenario\アフター\L32_01C2.s"
@@L32_01C2_end
















@@L32_01C3
\jmp,@@TOP,"Scenario\アフター\L32_01C3.s"
@@L32_01C3_end
















@@L32_01C1_end
















@@L33_01A
\jmp,@@TOP,"Scenario\アフター\L33_01A.s"
@@L33_01A_end
















@@L33_01B
\jmp,@@TOP,"Scenario\アフター\L33_01B.s"
@@L33_01B_end
















@@L33_01C
\jmp,@@TOP,"Scenario\アフター\L33_01C.s"
@@L33_01C_end
















@@L33_02A
\jmp,@@TOP,"Scenario\アフター\L33_02A.s"
@@L33_02A_end
















@@L33_02B0
\jmp,@@TOP,"Scenario\アフター\L33_02B0.s"
@@L33_02B0_end
















@@L33_02B0_Branch1_0
















@@L33_02B1
\jmp,@@TOP,"Scenario\アフター\L33_02B1.s"

















@@L33_02B0_Branch1_1
















@@L33_02B2
\jmp,@@TOP,"Scenario\アフター\L33_02B2.s"
@@L33_02B2_end
@@L33_02B1_end
















@@L33_02C0
\jmp,@@TOP,"Scenario\アフター\L33_02C0.s"
@@L33_02C0_end
















@@L33_02C0_Branch1_0
















@@L33_02C1
\jmp,@@TOP,"Scenario\アフター\L33_02C1.s"

















@@L33_02C1_end
\sub,@@TOP,"Scenario\AfterED_Movie.s","ルナＡＦ３７"
\jmp,@@L33_02C1_end_skip

















@@L33_02C0_Branch1_1
















@@L33_02C2
\jmp,@@TOP,"Scenario\アフター\L33_02C2.s"
















@@L33_02C2_end
\sub,@@TOP,"Scenario\AfterED_Movie.s","ルナＡＦ"
\jmp,@@L33_02C2_end_skip

















@@L33_02C1_end_skip
@@L33_02C2_end_skip

















\cal,#AfterClear=1
\cal,SPOpenflag=1



















@@@AVG2\footer.s
\scp,sys	\r


































@@After_you
















\svar,int,#SystemVoiceEnable_UFJ
\if,yurclearflag==0\then
	\cal,#SystemVoice="ユルシュール"
	\cal,#InterfaceDesign="ユルシュール"
\end
















@@U31_01A
\jmp,@@TOP,"Scenario\アフター\U31_01A.s"
@@U31_01A_end
















@@U31_02A
\jmp,@@TOP,"Scenario\アフター\U31_02A.s"
@@U31_02A_end
















@@U31_02B
\jmp,@@TOP,"Scenario\アフター\U31_02B.s"
@@U31_02B_end
















@@U32_01A
\jmp,@@TOP,"Scenario\アフター\U32_01A.s"
@@U32_01A_end
















@@U32_01B
\jmp,@@TOP,"Scenario\アフター\U32_01B.s"
@@U32_01B_end
















@@U32_01C
\jmp,@@TOP,"Scenario\アフター\U32_01C.s"
@@U32_01C_end
















@@U32_02A
\jmp,@@TOP,"Scenario\アフター\U32_02A.s"
@@U32_02A_end
















@@U32_02B
\jmp,@@TOP,"Scenario\アフター\U32_02B.s"
@@U32_02B_end
















@@U32_02C
\jmp,@@TOP,"Scenario\アフター\U32_02C.s"
@@U32_02C_end
















@@U32_02D
\jmp,@@TOP,"Scenario\アフター\U32_02D.s"
@@U32_02D_end
















@@U32_02E
\jmp,@@TOP,"Scenario\アフター\U32_02E.s"
@@U32_02E_end
















@@U32_03A
\jmp,@@TOP,"Scenario\アフター\U32_03A.s"
@@U32_03A_end
















@@U32_04A
\jmp,@@TOP,"Scenario\アフター\U32_04A.s"
@@U32_04A_end


















\sub,@@TOP,"Scenario\AfterED_Movie.s","ユルシュールＡＦ"

















@@U32_04A_end_skip

















\cal,#AfterClear=1
\cal,SPOpenflag=1



















@@@AVG2\footer.s
\scp,sys	\r
















@@After_min

















\svar,int,#SystemVoiceEnable_MIN
\if,minclearflag==0\then
	\cal,#SystemVoice="湊"
	\cal,#InterfaceDesign="湊"
\end
















@@YAAS01
\jmp,@@TOP,"Scenario\アフター\YAAS01.s"
@@YAAS01_end
















@@YAAS02
\jmp,@@TOP,"Scenario\アフター\YAAS02.s"
@@YAAS02_end
















@@YAAS03
\jmp,@@TOP,"Scenario\アフター\YAAS03.s"
@@YAAS03_end
















@@YAAS04
\jmp,@@TOP,"Scenario\アフター\YAAS04.s"
@@YAAS04_end
















@@YAAS05
\jmp,@@TOP,"Scenario\アフター\YAAS05.s"
@@YAAS05_end
















@@YAAS06
\jmp,@@TOP,"Scenario\アフター\YAAS06.s"
@@YAAS06_end
















@@YAAS07
\jmp,@@TOP,"Scenario\アフター\YAAS07.s"
@@YAAS07_end


















\sub,@@TOP,"Scenario\AfterED_Movie.s","湊ＡＦ"

















@@YAAS07_end_skip

































\cal,#AfterClear=1
















\cal,SPOpenflag=1



















@@@AVG2\footer.s
\scp,sys	\r


































@@GoApril

















@@@AVG2\footer.s
\jmp,@@Top,"Script\AprilTitle\main.s"
