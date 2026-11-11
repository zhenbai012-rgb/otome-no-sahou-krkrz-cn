@@@AVG2\header.s




@@MAIN
















\cal,_RouteFile = "Scenario\RootApril.s"
\cal,_SelectFile = "Scenario\selectApril.s"

































\vexs,AEON0000Skip
\if,ResultInt[0]==0\then
	\jmp,@@TOP,"Scenario\エイプリル\AEON0000.s"
\else
	\del,AEON0000Skip
\end

















@@AEON0000_end

































@@AEON0600
\jmp,@@TOP,"Scenario\エイプリル\AEON0600.s"
@@AEON0600_end
















@@AEON0700
\jmp,@@TOP,"Scenario\エイプリル\AEON0700.s"
@@AEON0700_end
















@@AEON0800
\jmp,@@TOP,"Scenario\エイプリル\AEON0800.s"
@@AEON0800_end
















@@AEON1200
\jmp,@@TOP,"Scenario\エイプリル\AEON1200.s"
@@AEON1200_end
















@@AEON1600
\jmp,@@TOP,"Scenario\エイプリル\AEON1600.s"
@@AEON1600_end
















@@AEON2000
\jmp,@@TOP,"Scenario\エイプリル\AEON2000.s"
@@AEON2000_end
















@@AEON2100
\jmp,@@TOP,"Scenario\エイプリル\AEON2100.s"
@@AEON2100_end
















@@AEON2200
\jmp,@@TOP,"Scenario\エイプリル\AEON2200.s"
@@AEON2200_end


































\scp,sys	\r
