@@@AVG\header.s
@@MAIN







^checkpoint,0

\scp,sys	\n2,0,"明朗的家族计划"
\scp,sys	\n2,1,"12月下旬"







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
^bg04,file:effect/僼儔僢僔儏H2,show:false
^chara01,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:560,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara02,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara04,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:530,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^face,show:false
^chara05,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:520,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara06,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:510,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara07,base:motion/motion01,motion:def,file0:朝日/,file1:ASA_,file2:S_,file3:4_,file4:0_,file5:05,file6:none,show:false,hide:true,id:none,x:1100,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:500,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM42,loop:true,vol:100,pan:50,time:800,voltype:bgm





^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲





\end





\cal,AVG_SceneOnSkip=0



















































^savefilter,1





　直起身子膝盖用力，接着我开始摆动腰部……一直纹丝不动的床，也开始有些摇晃。





亾v_miz0889
亂花之宫瑞穗亃
「呼啊、啊啊……唔……嗯、唔唔……哈啊啊……」





　要是过于激烈的话，我就变得不像『朝日』了……所以我，保持着最后的理智而动作。





　在我激烈的动作中，慢慢地抑制着……然而这样，瑞穗里面的变得热了起来，完全感受不到抗拒。




亾v_asa2158
亂小仓朝日亃
「瑞穗……唔、我要……去……去了……唔」
^face,file:none





亾v_miz0890
亂花之宫瑞穗亃
「哈啊、啊啊……来吧……朝日……呼啊、啊啊……唔唔……唔唔……唔唔唔……」





　发出的声音太响了，瑞穗像是想起来什么似的抑制着自己的声音……但好像那样更容易有感觉，蜜穴内一阵阵收缩，包裹着我的肉棒。





　重复几次后……伴随着略带疼痛的收缩，有些发热的东西从身体里涌了上来。




亾v_asa2159
亂小仓朝日亃
「……唔……唔唔、要去了……唔！」
^face,file:none





　直到最后我都没有用力摇摆腰部，而是用手托着瑞穗雪白的屁股，把肉棒向着阴道内的最深处插了进去……接着。








^sentence,fade:cut
^message,show:false






^bg04,file:none






^sentence,fade:cut
^bg04,file:effect/僼儔僢僔儏H,show:true
^bg03,file:ev/MIZ16D




亾v_asa2160
亂小仓朝日亃
「嗯嗯……唔、呼啊……！」
^face,file:none





　在感觉到射精的征兆时，我抽出了就要迸发的肉棒。接着，为了不让瑞穗的屁股滑落，用肉棒抵着。





^sentence,fade:cut
^bg04,file:none






^sentence,fade:cut
^bg04,file:effect/僼儔僢僔儏H2





亾v_miz0891
亂花之宫瑞穗亃
「哈啊……啊、嗯嗯……唔唔唔……」





　精液喷射出来，落在瑞穗雪白的屁股上。每当有精液落下，瑞穗就会颤抖着身体发出叹气一样的声音。





　……看着那圆滑的屁股，非常具有诱惑性。不过张开的蜜穴口那传来的红筋触感，让我立刻恢复了理智。




亾v_asa2161
亂小仓朝日亃
「瑞穗……谢谢你，很舒服哦……」
^face,file:none





亾v_miz0892
亂花之宫瑞穗亃
「……我……到最后也，很舒服……」





　瑞穗好不容易才避免倒在床上，一边站稳身子，一边回应我……





　若是像她说的那样，下回就能让她更舒服了……我想那样。只有我一个人这么舒服，太不公平了。













^savefilter,0






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞乕廲,show:false,pri:900,rep0:bg/EC01






^include,僔儍僢僞乕僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞乕僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
