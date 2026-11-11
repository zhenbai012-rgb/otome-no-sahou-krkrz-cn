@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"温暖（心中）","4月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","嶗彫楬ルナ乛柳ヶ瀬湊乛名波七愛"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end







\if,AVG_SceneOnSkip==1,\then


^include,allset


^bg01,file:bg/BG13a,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^bg02,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^bg03,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:700,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^bg04,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^effect,file:effect/effect01,motion:def,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^chara01,base:motion/motion01,motion:def,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:01,file6:none,show:true,hide:false,id:none,x:390,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:560,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara02,base:motion/motion01,motion:def,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:03,file6:none,show:true,hide:false,id:none,x:890,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:200,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:390,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:200,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara04,base:motion/motion01,motion:def,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:06,file6:none,show:true,hide:false,id:none,x:1140,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:530,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:300,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara05,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:140,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:520,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:300,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara06,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:510,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:300,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara07,base:motion/motion01,motion:def,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:01,file6:none,show:false,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:500,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM12,loop:infinity,vol:100,pan:50,time:1000,delay:0,seek:0,voltype:bgm
^se01,file:none,loop:false,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se
^se02,file:none,loop:false,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se
^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲:$4,wait:click:300,pri:990,bgcolor:$000000,autowait:true





\end





\cal,AVG_SceneOnSkip=0




















































亾v_asa0505
亂小仓朝日亃
「凑大人。我决定留在教室」
^chara07,file5:00







^effect,motion:墶徴寕
^se01,file:SE813





亾v_lun0393
亂樱小路露娜亃
「笨蛋」
^chara01,file2:L_,file5:05




亾v_asa0506
亂小仓朝日亃
「好疼」
^chara07,file5:17







^effect,motion:墶徴寕
^se01,file:SE813





亾v_lun0394
亂樱小路露娜亃
「不准」
^chara01,file5:08
^chara02,file5:07
^chara04,file5:07




亾v_asa0507
亂小仓朝日亃
「啊」
^chara07,file5:12







^effect,motion:墶徴寕
^se01,file:SE813





亾v_lun0395
亂樱小路露娜亃
「这么说」
^chara01,file4:0_




亾v_asa0508
亂小仓朝日亃
「呀！」
^chara07,file5:14





　露娜大人的食指弹了一下我的鼻子，我差点忘了要发出女性的悲鸣声，幸好在中途改了过来。





亾v_lun0396
亂樱小路露娜亃
「朝日，你的主人是谁。而那主人，又是怎么对你说的」
^chara01,file2:S_,file4:2_,file5:05
^chara04,file5:02




亾v_asa0509
亂小仓朝日亃
「真是非常抱歉。但是为防露娜大人身边万一发生什么事，所以不想离开您的身边」
^chara07,file5:04
^se01,file:none





亾v_lun0397
亂樱小路露娜亃
「我是小孩子吗。行了，我命令你，与凑和七爱两人一起进行市场调查。你就把自己想象成我，代我完成原创报告吧」
^chara01,file4:0_,file5:01




亾v_asa0510
亂小仓朝日亃
「谨遵吩咐」
^chara07,file5:03





　露娜大人都说到这个地步了，那就没办法了。我把学习用具和笔记放入包内，做好外出的准备。
^chara02,file5:00





亾v_lun0398
亂樱小路露娜亃
「抱歉了，凑，拜托你了」
^chara01,file5:00





亾v_min0340
亂柳之濑凑亃
「嗯，朝日的话完全没关系。对吧，七爱」
^chara02,file4:2_,file5:04











亾v_nan0036
亂名波七爱亃
「…………」
^chara04,file5:08





亾v_min0341
亂柳之濑凑亃
「那么出发吧！」
^message,fontsize:29:29
^chara02,file2:M_,file4:0_
^se01,file:SE108






^message,fontsize:24:24





　与其说凑是在寻求回复，更像是在叮嘱名波小姐。叮嘱过后，她率先走向走廊。
^chara02,file0:none
^chara04,file0:none





^sentence,fade:cut
^chara01,file4:2_





^sentence,wait:click:50
^chara01,x:515,ay:50,time:100





亾v_lun0399
亂樱小路露娜亃
「啊……对了朝日。有件事忘记说了」
^chara01,x:640,ay:0,time:200




亾v_asa0511
亂小仓朝日亃
「是」
^chara07,file5:00





　不知是否只有侍奉大小姐的我听见了，凑和名波都没有回头，而是笔直走向走廊。




亾v_asa0512
亂小仓朝日亃
「什么事，露娜大人」
^chara07,file5:06





亾v_lun0400
亂樱小路露娜亃
「虽然戳着你的鼻子说了刻薄的话，但朝日的关心我还是很开心的」
^chara01,file5:01





亾v_lun0401
亂樱小路露娜亃
「比起守护，更多的是因为不想留我独自一人，所以才打算留下来的吧？但是有八千代在，我也并不会觉得寂寞不安」
^chara01,file4:0_,file5:00




亾v_asa0513
亂小仓朝日亃
「啊……是」
^chara07,file5:01





亾v_lun0402
亂樱小路露娜亃
「我是没法到外面去的，所以拜托你了」
^chara01,file4:2_,file5:01




亾v_asa0514
亂小仓朝日亃
「是、是的。为了回应您的期待，我会努力的。谢谢您，温柔的露娜大人」
^chara01,file0:none
^chara07,file5:08











　露娜大人真的很温柔……在最后还给予了我安慰。
^chara07,file0:none





　为了露娜大人，我想要完成一份能够让她认可的报告。想为露娜大人鞠躬尽瘁，我心中这么想道。





　一边反省一边走向走廊，途中回头看了一眼，露娜大人已经坐在自己的座位上，开始独自画起了服装设计图。
^se01,file:SE305





^message,show:false
^music01,file:none
^se01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞乕廲,rep0:bg/EC01






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
