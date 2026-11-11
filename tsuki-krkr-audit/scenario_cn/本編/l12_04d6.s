@@@AVG\header.s
@@MAIN







^checkpoint,0

\scp,sys	\n2,0,"露娜大人失望而我很累"
\scp,sys	\n2,1,"12月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07c","嶗彫楬ルナ"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then





^include,allset






^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,file:bg/BG07c,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg02,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg03,file:ev/LUN19D,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:700,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg04,file:effect/僼儔僢僔儏H,motion:0,show:false,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^effect,file:effect/effect01,motion:廲徴寕,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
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





　嗯，到此为止已经足矣，之后就如她所愿把身体交给她吧。





亾v_lun6335
亂樱小路露娜亃
「好啦好啦，可以射了哦，来吧来吧来吧」





　还在被她的手哇唏哇唏地摩擦着。这种下流的姿态……被喜欢的人注视着。





　现在最痛苦的是，看不到露娜大人的脸，也无法握住她的手，只是单方面地被她玩弄而已。




亾v_asa3470
亂小仓朝日亃
「露娜大人……呜呜，我……」





亾v_lun6336
亂樱小路露娜亃
「嗯？怎么啦？」




亾v_asa3471
亂小仓朝日亃
「我、喜欢、露娜大人」





亂樱小路露娜亃
「…………」
^bg03,file:ev/LUN19C





亾v_lun6337
亂樱小路露娜亃
「我都说了，这种状况下不用再说让我心神荡漾的话，我所能做的事情仅此而已」
^bg03,file:ev/LUN19D





　再次感觉到前端被她舔了。在现在心情难受的状态下，身体却不由自主地做出敏感的反应。





亾v_lun6338
亂樱小路露娜亃
「嘞咯，嗯，嘞咯……啾……嗯？」




亾v_asa3472
亂小仓朝日亃
「怎、怎么了？」





亾v_lun6339
亂樱小路露娜亃
「说起来从刚才开始，这里一直在噗噜噗噜地跳动」




亾v_asa3473
亂小仓朝日亃
「诶……怎么回事……」





亾v_lun6340
亂樱小路露娜亃
「这样如何……啊嗯姆」





　露娜大人咬住的是我的前端和指头插入点之间的某个东西。





　敏感地收缩了的那个东西，被她完全含进口中，能让人硬直的巨大快感袭遍全身。




亾v_asa3474
亂小仓朝日亃
「啊——……啊，啊嘿……啊！」





亾v_lun6341
亂樱小路露娜亃
「嗯姆……嗯姆，嗯姆，噗哈……」





亾v_lun6342
亂樱小路露娜亃
「哦哦……指头的压迫好厉害啊，感觉相当爽吧」





　特别难以回答。因为根本不用说话，身体已经做出反应了。





亾v_lun6343
亂樱小路露娜亃
「那么这里用嘴，这边用手……今天就这样吧？」




亾v_asa3475
亂小仓朝日亃
「啊……好、好的……」





　露娜大人再次用嘴把我身体的膨胀完全吞进去，手上依然重复着最后的上下运动。





亾v_lun6344
亂樱小路露娜亃
「嗯姆，嗯啾，嗯姆纽……嗯姆，嘞咯，嘞啦嘞啦嘞啦……嗯姆纽……」




亾v_asa3476
亂小仓朝日亃
「哈……哈，哈，哈……啊，啊，啊……」





亾v_lun6345
亂樱小路露娜亃
「嗯姆啾，姆啾，嗯姆……啾呸咯，嗯啾，啾……嘞咯，嘞咯……嘞咯」





亾v_lun6346
亂樱小路露娜亃
「嗯啾，啾啾叭，嘞咯嘞咯……嗯姆，啾，嗯，啾噗！」




亾v_asa3477
亂小仓朝日亃
「弗啊，啊，啊……露娜、大人……我、又、已经」





　手指的摩擦运动最大限度地榨出了快感，给我的前端带来了急速的射精感。







^effect,motion:僼儔僢僔儏揰柵2




亾v_asa3478
亂小仓朝日亃
「啊，嘿，啊，啊，呀――！」





^message,show:false
^effect,motion:僼儔僢僔儏揰柵2







^effect,motion:僼儔僢僔儏揰柵2




亾v_asa3479
亂小仓朝日亃
「啊，啊，啊，啊……啊——！」
^bg03,file:ev/LUN19E





　我的精液像奶牛一样被榨出来，滴答滴答地垂落到床上。





亾v_lun6347
亂樱小路露娜亃
「好、好、好」





　而且连待遇也和牛一样了。





亾v_lun6348
亂樱小路露娜亃
「享受了很多快感吧？接下来差不多该上主菜了，朝日的初体验……」




亾v_asa3480
亂小仓朝日亃
「呜、呜呜……」





　我想回应。我想回应她的期待。





　正是为了这个目的而做到这一步的，在这里倒下的话，此前的行为就变得毫无意义了。











^message,show:false





^sentence,fade:rule:300:wipe_09:$00,wait:click:300
^bg01,file:bg/BG07c
^bg03,file:none






^effect,motion:廲梙傟
^face,show:true
^se01,file:SE018




亾v_asa3481
亂小仓朝日亃
「但是不行……对不起」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:32,show:false






^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:07





亾v_lun6349
亂樱小路露娜亃
「哈？」





亾v_lun6350
亂樱小路露娜亃
「怎么能这样……朝、朝日！？轮到我的初体验呢！等等……朝日！？」
^chara01,file5:05





　都怪露娜大人玩得太过了……
^se01,file:none





　即使被露娜大人反复摇摆，身体已经再也动弹不得了。真是非常抱歉，严厉的露娜大人。





^savefilter,0












^message,show:false
^music01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞乕廲,show:false,pri:900,rep0:bg/EC02






^include,僔儍僢僞乕僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞乕僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
