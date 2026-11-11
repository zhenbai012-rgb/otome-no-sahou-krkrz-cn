@@@!avg\AvgSystem.s












@@SceneReplayBegin
	\scp,sys	\lk,_lkSave+_lkLoad
	\scp,log	\i
\ret






@@SceneReplayEnd
	\sub,@@!SceneReplaySoundMute
	\scp,log	\i
	\scp,eff	\c
\ret





@@!SceneReplaySoundMute
	\var,int,i
	\for,i=0,i<15,i++
		\scp,snd[i]	\v,0,250
	\end
\ret
