@@@AVG\header.s
@@MAIN







^checkpoint,0

\scp,sys	\n2,0,"ルナ様がっかり僕ぐったり"
\scp,sys	\n2,1,"１２月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07c","桜小路ルナ"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then





^include,allset






^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
^bg01,file:bg/BG07c,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg02,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg03,file:ev/LUN19D,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:700,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg04,file:effect/フラッシュH,motion:0,show:false,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^effect,file:effect/effect01,motion:縦衝撃,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^chara01,base:motion/motion01,motion:def,file0:ルナ/,file1:LUN_,file2:L_,file3:0_,file4:0_,file5:18,file6:none,show:false,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:560,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara02,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara04,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:530,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^face,show:false
^chara05,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:520,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara06,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:510,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara07,base:motion/motion01,motion:def,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:21,file6:none,show:false,hide:true,id:none,x:1100,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:500,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM42,loop:true,vol:100,pan:50,time:800,voltype:bgm
^se02,file:none,loop:true,vol:200,pan:50,time:800,voltype:se





\end





\cal,AVG_SceneOnSkip=0





































































^savefilter,1





　うん。ここまでで充分だ。後は彼女の為すままに身を任せよう。





％v_lun6335
【桜小路ルナ】
「ほらほら。出していいぞ、ほらほらほら」





　わしわしと擦られる。こんな格好で……それも好きなひとに見られてるのに。





　今は何が辛いかと言えば、ルナ様の顔も見られないし、手を握ることもできない。ただされるがままになってるだけだ。




％v_asa3470
【小倉朝日】
「ルナ様……ううっ、私は……」





％v_lun6336
【桜小路ルナ】
「ん？　どうした？」




％v_asa3471
【小倉朝日】
「ルナ様のことが、好き、です」





【桜小路ルナ】
「…………」
^bg03,file:ev/LUN19C





％v_lun6337
【桜小路ルナ】
「いやだから、この状況で私の胸をきゅんとさせることを言われても。こんなことしかしてやれない」
^bg03,file:ev/LUN19D





　また先端を舐められる感触がする。胸が切なくなっているいまの状態だと、体がやけに敏感な反応をする。





％v_lun6338
【桜小路ルナ】
「れろっ、ん、れろっ……ちゅう……ん？」




％v_asa3472
【小倉朝日】
「な、なんでしょう？」





％v_lun6339
【桜小路ルナ】
「そういえばさっきからこれ、ずっとぷるぷるしてる」




％v_asa3473
【小倉朝日】
「え……どういうことで……」





％v_lun6340
【桜小路ルナ】
「こんなのはどうだ……うぁむ」





　ルナ様が咥えたのは、僕の先端と指が刺さっている間にあるものだった。





　敏感に縮まったそれを口の中へ丸ごと咥えられ、硬直するほどの快感が全身を襲った。




％v_asa3474
【小倉朝日】
「ふああああああっ……あ、あひぅっ……ふあっ！」





％v_lun6341
【桜小路ルナ】
「んむ……んむ、んむ、ぷはっ……」





％v_lun6342
【桜小路ルナ】
「おお……指の締めつけがすごい。よほど気持ちよかったんだな」





　とても答えられない。だって言葉にするまでもなく、身体が反応してしまっているから。





％v_lun6343
【桜小路ルナ】
「じゃあここを口でして、こっちは手で……それで今日はいいな？」




％v_asa3475
【小倉朝日】
「ふあっ……は、はいっ……」





　ルナ様の口が再び僕の身体の膨らみを丸呑みにし、手はわしわしと最後の上下運動を繰りかえした。





％v_lun6344
【桜小路ルナ】
「んむ、んちゅ、んむにゅっ……んむぅ、れろっ、れられられら……んむにゅっ……」




％v_asa3476
【小倉朝日】
「はッ……はあっ、はっ、はっ……あ、ああッ、あっ……」





％v_lun6345
【桜小路ルナ】
「んむちゅっ、むちゅ、んむっ……ちゅべろっ、んちゅ、ちゅう……れろ、れろぉ……れろっ」





％v_lun6346
【桜小路ルナ】
「んちゅうっ、ちゅちゅばっ、れろれろっ……んむ、ちゅっ、んっ、ちゅぶっ！」




％v_asa3477
【小倉朝日】
「ふああっ、あ、あっ……ルナ、さま、またっ……私、もうっ」





　わしわしと擦られる手の動きは快感を限界まで搾りだし、僕の先端に急速な射精感をもたらした。







^effect,motion:フラッシュ点滅2




％v_asa3478
【小倉朝日】
「あ、ひぅっ、ふあ、あっ、やっ――！」





^message,show:false
^effect,motion:フラッシュ点滅2







^effect,motion:フラッシュ点滅2




％v_asa3479
【小倉朝日】
「あっ、ふあ、あ、ああっ……ふあああああっ！」
^bg03,file:ev/LUN19E





　乳牛のように搾りだされた僕の精液は、ぼたぼたとベッドの上へ垂れおちていった。





％v_lun6347
【桜小路ルナ】
「よーしよしよし」





　しかも扱いまで牛そのものだった。





％v_lun6348
【桜小路ルナ】
「いっぱい気持ちいい思いをしたな？　それじゃあそろそろメインディッシュの朝日の初体験を……」




％v_asa3480
【小倉朝日】
「う、うう……」





　応えたい。応えてあげたい。





　その為にここまでしてきたのに。ここで倒れたら、ここまでの行為が何の意味もなかったことになる。











^message,show:false





^sentence,fade:rule:300:wipe_09:$00,wait:click:300
^bg01,file:bg/BG07c
^bg03,file:none






^effect,motion:縦揺れ
^face,show:true
^se01,file:SE018




％v_asa3481
【小倉朝日】
「でも無理です……ごめんなさい」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:32,show:false






^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:07





％v_lun6349
【桜小路ルナ】
「はっ？」





％v_lun6350
【桜小路ルナ】
「なんだそれ……あ、朝日！？　それでは私の初体験はどうなる！　ちょ、なっ……朝日ーっ！？」
^chara01,file5:05





　だってルナ様がやり過ぎるから……。
^se01,file:none





　ルナ様に何度も揺り動かされたけど、もう体はぴくりとも動かなかった。申し訳ありません、お厳しいルナ様。





^savefilter,0












^message,show:false
^music01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/シャッター縦,show:false,pri:900,rep0:bg/EC02






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
