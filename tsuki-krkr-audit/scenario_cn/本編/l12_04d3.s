@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"罪恶史（法国作家维克多·雨果同名作品）","12月下旬"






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






^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG07c,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg04,file:ev/LUN11B,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^effect,file:effect/effect01,motion:def,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^music01,file:BGM01,loop:true,vol:100,pan:50,time:800,voltype:bgm





\end





\cal,AVG_SceneOnSkip=0












































































　……嘛，不过，露娜也没有以前那么顽皮了，我应该不会变得那么悲惨吧。
^face,show:false





　是啊，她现在如此温柔，也许最多只是会被她揶揄而已。




％v_yuu0818
【大藏游星】
「那么果然还是主从……」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:4_,file4:0_,file5:00,show:false






％v_lun4787
【樱小路露娜】
「对了，现在给我把电脑启动起来，我有一些图片想要参考」
^bg04,file:ev/LUN11A






^effect,motion:怳摦
^se01,file:SE809





　我预感那一定是不好的图片！
^message,fontsize:32:32




％v_yuu0819
【大藏游星】
「诶，什么图片？我可以看吗？」
^message,fontsize:24:24











％v_lun4788
【樱小路露娜】
「你在说什么呢，好孩子当然不能看了。在选择了主从关系的情况下，你只要默默地服从我说的话就好」
^bg04,file:ev/LUN11C
^se01,file:none





　非、非常下流的微笑。





　这个似乎应该再重新考虑一遍比较好，怎么办……





@@SecneBack
^message,show:true





^select,抱歉还是普通关系比较好,虽然很抱歉还是主从关系好
^selectset1
^selectjmp




























^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC01






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
