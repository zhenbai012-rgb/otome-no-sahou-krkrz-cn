@@@AVG\header.s
@@MAIN







^checkpoint,0

\scp,sys	\n2,0,"明るい家族計画"
\scp,sys	\n2,1,"１２月下旬"







\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07d","花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then





^include,allset






^bg01,file:bg/BG07d,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg02,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg03,file:ev/MIZ16C,pri:700
^bg04,file:effect/フラッシュH2,show:false
^chara01,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:560,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara02,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara04,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:530,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^face,show:false
^chara05,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:520,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara06,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:510,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara07,base:motion/motion01,motion:def,file0:朝日/,file1:ASA_,file2:S_,file3:4_,file4:0_,file5:05,file6:none,show:false,hide:true,id:none,x:1100,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:500,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM42,loop:true,vol:100,pan:50,time:800,voltype:bgm





^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦





\end





\cal,AVG_SceneOnSkip=0



















































^savefilter,1





　身体を起こして膝に力を入れ、僕は次第に腰の動きを速め始める……今までビクともしなかったベッドが、小さく軋み始めるくらいに。





％v_miz0889
【花之宮瑞穂】
「ふぁっ、あぁっ……くぅ……んっ、んぅっ……はぁぁっ……」





　あまり激しくしすぎるのは、『朝日』らしくない……だから僕は、最後のタガを外さずに動く。





　早く動いては、ゆっくりに抑えて……そうするうちに、瑞穂の中のぬるみが増して、全く抵抗を感じなくなっていた。




％v_asa2158
【小倉朝日】
「瑞穂……っ、もう……いく……いくよ……っ」
^face,file:none





％v_miz0890
【花之宮瑞穂】
「はぁっ、あぁ……きて……朝日……ふぁっ、あぁ……くぅっ……うっ……うぅっ……」





　高い声が出そうになって、瑞穂は思い出したように抑え始める……けれどその方が感じるみたいで、膣内が断続的にぎゅうっと僕のものを締め始める。





　その中で数度動くと……痛いくらいの締め付けの中で、身体の芯から熱いものがせり上がってくる。




％v_asa2159
【小倉朝日】
「……く……うぅっ、いく……っ！」
^face,file:none





　最後まで僕は腰を振り立てることはせず、瑞穂の白いお尻に優しく手を添えたまま、頂きに向かって膣奥まで肉棒を突き入れ……そして。








^sentence,fade:cut
^message,show:false






^bg04,file:none






^sentence,fade:cut
^bg04,file:effect/フラッシュH,show:true
^bg03,file:ev/MIZ16D




％v_asa2160
【小倉朝日】
「んんっ……く、ふぁっ……！」
^face,file:none





　射精の前兆を感じたところで、僕はぐっと堪えて肉棒を引きぬく。そして、瑞穂のお尻に滑らせるように肉棒を押し当てた。





^sentence,fade:cut
^bg04,file:none






^sentence,fade:cut
^bg04,file:effect/フラッシュH2





％v_miz0891
【花之宮瑞穂】
「はぁっ……あっ、んんっ……くぅぅっ……」





　精液が迸り出て、瑞穂の白いお尻にかかる。そのたびに、瑞穂はため息のような声を出して身体を震わせる。





　……ふるふると動くお尻を見ていると、ものすごく誘惑される。けれど開いた膣口から赤い筋が伝って、僕はすぐに我に返った。




％v_asa2161
【小倉朝日】
「瑞穂……ありがとう、気持ちよかったよ……」
^face,file:none





％v_miz0892
【花之宮瑞穂】
「……私も……最後のほうは、気持ちよかった……」





　瑞穂は辛うじてベッドに倒れこまないように踏みとどまりながら、僕の言葉に答えてくれる……。





　彼女の言うとおりなら、次はもっと気持ちよくしてあげられる……そうしたい。僕だけがこんなに気持ち良くても、釣り合いが取れていないから。













^savefilter,0






^sentence,fade:cut
^bg04,$base_bg,file:motion/シャッター縦,show:false,pri:900,rep0:bg/EC01






^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,シャッターエンド2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
