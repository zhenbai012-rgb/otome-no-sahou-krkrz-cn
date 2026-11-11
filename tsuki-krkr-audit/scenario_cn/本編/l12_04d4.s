@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"一个死囚的末日（法国作家维克多·雨果同名作品）","12月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07c","嶗彫楬ルナ"
\if,ResultBtnInt[0]==1\then
	\scp,sys	\lk,0
	\sub,@@!Avg_Create
	^include,allset
	\cal,AVG_SceneOnSkip=1
	\jmp,@@SecneBack
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then





^include,allset






^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,file:bg/BG07c,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg04,file:ev/LUN11C,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^effect,file:effect/effect01,motion:def,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^music01,file:BGM01,loop:true,vol:100,pan:50,time:800,voltype:bgm





\end





\cal,AVG_SceneOnSkip=0












































































　嗯，事已至此，那就做好某种程度的思想准备吧，就算会被残酷地对待也要进行下去。
^face,show:false




^chara07,$faceonly_on,file0:大蔵遊星/,file1:ASA_,file2:S_,file3:4_,file4:1_,file5:00,show:false
亾v_yuu0820
亂大藏游星亃
「嗯，那么，果然还是主从……」






亾v_lun4789
亂樱小路露娜亃
「这样终于可以开始我和朝日的初体验了。你当然也已经做好被夺走第一次的觉悟了吧？」






^effect,motion:怳摦,value1:30,value2:30
^se01,file:SE810





　这是死刑宣告啊！
^message,fontsize:29:29





　怎怎、怎么办？刚刚收到了明确的死刑宣告？被说了绝不可能会发生在男性的事情？
^message,fontsize:24:24





　而且她明确地说了「朝日」，那么，我该坚持吗？
^se01,file:none





@@SecneBack
^message,show:true





^select,还可以回头所以还是普通关系,绝对不会后悔所以主从关系
^selectset1
^selectjmp




























^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞乕廲,show:false,pri:900,rep0:bg/EC01






^include,僔儍僢僞乕僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞乕僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
