@@@AVG\header.s
@@MAIN




































@@L31_02E0_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret
















@@L31_02E0_sel1_1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





































@@L31_02E2_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret
















@@L31_02E2_sel1_1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret




































@@L31_02E3_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret
















@@L31_02E3_sel1_1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret




































@@L31_02E4_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret
















@@L31_02E4_sel1_1
\cal,After_Flag[0]=1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





































@@L31_04C0_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret
















@@L31_04C0_sel1_1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret






















































@@L31_04C2_Branch1
	\if,After_Flag[0] == 1,\then 
		\sub,@@!Avg_SetRouteParam,self,1,"Route"
		\jmp,@@!BranchReturn,self
	\end
	
	\sub,@@!Avg_SetRouteParam,self,0,"Route"
	\jmp,@@!BranchReturn,self
\ret






































@@L32_01C0_Branch1
	\if,After_Flag[0] == 1,\then 
		\sub,@@!Avg_SetRouteParam,self,1,"Route"
		\jmp,@@!BranchReturn,self
	\end
	
	\sub,@@!Avg_SetRouteParam,self,0,"Route"
	\jmp,@@!BranchReturn,self
\ret





































@@L33_02B0_Branch1
	\if,After_Flag[0] == 1,\then 
		\sub,@@!Avg_SetRouteParam,self,1,"Route"
		\jmp,@@!BranchReturn,self
	\end
	
	\sub,@@!Avg_SetRouteParam,self,0,"Route"
	\jmp,@@!BranchReturn,self
\ret





































@@L33_02C0_Branch1
	\if,After_Flag[0] == 1,\then 
		\sub,@@!Avg_SetRouteParam,self,1,"Route"
		\jmp,@@!BranchReturn,self
	\end
	
	\sub,@@!Avg_SetRouteParam,self,0,"Route"
	\jmp,@@!BranchReturn,self
\ret
