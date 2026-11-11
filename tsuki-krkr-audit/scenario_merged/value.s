



















@@!GameValueInit
	
	
	
	\vexs,#AfterClear	
	\if,ResultInt[0]==0\then
		\svar,int,#Game_ClearFlag[16],yurclearflag,mizclearflag,minclearflag,lunclearflag,badendflag,SPOpenflag,#AfterClear,#AfterOpen
	\end
	
	
	
	
	\vexs,After_Flag
	\if,ResultInt[0]==0\then
		\gvar,int,Game_RouteFlag[16],yurflag,mizflag,minflag,lunflag,After_Flag[16]
		\gvar,str,RouteName
	\end
	
















	


		\gvar,str,_HomeFile,_HomeLabel,_RouteFile,_SelectFile,Avg_SelectCurLabel,Avg_BranchCurLabel
		\gvar,int,AVG_SceneOnSkip

	\cal,AVG_SceneOnSkip=0
	
	\cal,_RouteFile = "Scenario\Root.s"
	\cal,_SelectFile = "Scenario\select.s"
	
	
	
	
	
\ret


















@@!GameValueReset
	
	\sub,@@!GameValueInit
	
	\init,Game_RouteFlag,After_Flag
\ret
















