@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"ある犯罪の物語","１２月下旬"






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
^bg04,file:ev/LUN11B,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^effect,file:effect/effect01,motion:def,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^music01,file:BGM01,loop:true,vol:100,pan:50,time:800,voltype:bgm





\end





\cal,AVG_SceneOnSkip=0












































































　……まあ、でも。ルナも今は昔ほどやんちゃしないし、そこまでひどいことにはならないだろう。
^face,show:false





　そうだよ。今はこんなに優しいし、ちょっとからかわれる程度かも。




％v_yuu0818
【大蔵遊星】
「じゃあやっぱり主じゅ……」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:4_,file4:0_,file5:00,show:false






％v_lun4787
【桜小路ルナ】
「そうだ今の内にパソコンを起動させておいてくれ。ある画像を参考にしたいんだ」
^bg04,file:ev/LUN11A






^effect,motion:振動
^se01,file:SE809





　ロクでもない画像の予感がする！
^message,fontsize:32:32




％v_yuu0819
【大蔵遊星】
「え、画像ってなに？　それは僕が見てもいいの？」
^message,fontsize:24:24











％v_lun4788
【桜小路ルナ】
「なにを言っている、健全なお子様には見せられない。君は黙って私の言うことに従うんだ。主従関係を選んだ場合はな」
^bg04,file:ev/LUN11C
^se01,file:none





　す、すごくいやらしい顔で笑ってる。





　これはもう一度だけ考え直した方がよさそうだ。どうしよう……。





@@SecneBack
^message,show:true





^select,ごめんなさい普通がいい,大変なことになるけど主従がいい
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
