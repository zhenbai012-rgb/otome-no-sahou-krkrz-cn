@@@AVG\header.s
@@MAIN














@@C04_02C0_sel1_0
\cal,yurflag++
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@C04_02C0_sel1_1
\cal,mizflag++
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret














@@C04_03A0_sel1_0
\cal,lunflag++
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@C04_03A0_sel1_1
\cal,minflag++
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret















@@C04_04B0_sel1_0
\cal,lunflag++
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@C04_04B0_sel1_1
\cal,yurflag++
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret










@@C04_05A_sel1_0
\cal,minflag++
\cal,mizflag++
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@C04_05A_sel1_1
\cal,lunflag++
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret
















@@C05_02D0_sel1_0
\cal,minflag++
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@C05_02D0_sel1_1
\cal,yurflag++
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret























@@C06_02A0_sel1_0
\cal,mizflag++
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@C06_02A0_sel1_1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret















@@C07_01A0_Branch1
	\if,lunflag < 3,\then 
		\sub,@@!Avg_SetRouteParam,self,0,"Route"
		\jmp,@@!BranchReturn,self
	\end
	
	\sub,@@!Avg_SetRouteParam,self,1
	\jmp,@@!BranchReturn,self
\ret
























@@C07_01A0_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@C07_01A0_sel1_1
\cal,RouteName="ルナ"
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret


































@@L12_04D0_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@L12_04D0_sel1_1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret




























@@L12_04D2_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@L12_04D2_sel1_1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret



























@@L12_04D3_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@L12_04D3_sel1_1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret

















@@L12_04D4_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@L12_04D4_sel1_1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





























@@L12_04D5_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@L12_04D5_sel1_1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret













@@H12_02C_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@H12_02C_sel1_1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret














@@H12_03A_sel1_0
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret





@@H12_03A_sel1_1
\sub,@@!Avg_SetRouteParam,self,"Route"
\jmp,@@!SelectReturn,self
\ret












@@RouteBunki
	\var,str,golabel
	\if,RouteName=="ルナ"\then
		\cal,golabel="@@GoLunRoute"
		\jmp,golabel,_RouteFile
	\end
	





	\if,(yurflag <= 1)&&(mizflag <= 1)&&(minflag <= 1),\then 
		\cal,golabel="@@GoBadEnd"
		\jmp,golabel,_RouteFile
	\end
		
	
	\if,(mizflag >= yurflag)&(mizflag >= minflag),\then 
		\cal,golabel="@@GomizRoute"
		\jmp,golabel,_RouteFile
	\end
	
	\if,(yurflag >= mizflag)&(yurflag >= minflag),\then 
		\cal,golabel="@@GoYouRoute"
		\jmp,golabel,_RouteFile
	\end
	





	\cal,golabel="@@GominRoute"
	\jmp,golabel,_RouteFile	
	
\ret
