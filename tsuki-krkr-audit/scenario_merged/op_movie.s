@@@AVG\header.s
@@MAIN







^checkpoint,1
^savescene,"オープニングムービー","日付不定"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG01a",""
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end












\wait,1000


\scp,llog	\?k
\if,ResultInt[0]==0\then
	\sub,@@!Avg2_MovieExcute,"Avg\AvgSystem_MovieObject_Custom.s","OP","強制"
\else
	\sub,@@!Avg2_MovieExcute,"Avg\AvgSystem_MovieObject_Custom.s","OP"
\end





\clk,1000






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
