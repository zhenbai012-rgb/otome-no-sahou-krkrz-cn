@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"死刑囚最後の日","１２月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07c","桜小路ルナ"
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






^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG07c,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg04,file:ev/LUN11C,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^effect,file:effect/effect01,motion:def,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^music01,file:BGM01,loop:true,vol:100,pan:50,time:800,voltype:bgm





\end





\cal,AVG_SceneOnSkip=0












































































　うん。もうある程度覚悟は決めよう。ひどいことされるつもりでいこう。
^face,show:false




^chara07,$faceonly_on,file0:大蔵遊星/,file1:ASA_,file2:S_,file3:4_,file4:1_,file5:00,show:false
％v_yuu0820
【大蔵遊星】
「うんじゃあ、やっぱり主じゅ……」






％v_lun4789
【桜小路ルナ】
「さてこれでようやく朝日との初体験だ。もちろん君は初めてを奪われる覚悟はできているな？」






^effect,motion:振動,value1:30,value2:30
^se01,file:SE810





　死刑宣告わーい！
^message,fontsize:29:29





　どど、どうしよう？　いまはっきりと死刑宣告されたけど？　男としてありえないことを言われたけど？
^message,fontsize:24:24





　しかもはっきり「朝日」って言ったけど、それでも僕は？
^se01,file:none





@@SecneBack
^message,show:true





^select,まだ引きかえせるから普通がいい,絶対に後悔しないから主従がいい
^selectset1
^selectjmp




























^sentence,fade:cut
^bg04,$base_bg,file:motion/シャッター縦,show:false,pri:900,rep0:bg/EC01






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
