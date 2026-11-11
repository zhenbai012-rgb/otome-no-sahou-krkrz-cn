@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"寒冷（心中）","4月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","嶗彫楬ルナ／柳ヶ瀬湊／名波七愛"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then






^include,allset	





^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲:$4,wait:click:300:0,pri:990,bgcolor:$000000,autowait:true
^bg01,file:bg/BG13a,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^bg02,clear:def,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:100,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^bg03,clear:def,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:700,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^bg04,clear:def,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^effect,clear:def,file:effect/effect01,motion:def,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^chara01,clear:def,base:motion/motion01,motion:def,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:01,file6:none,show:true,hide:false,id:none,x:390,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:560,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara02,clear:def,base:motion/motion01,motion:def,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:03,file6:none,show:true,hide:false,id:none,x:890,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:200,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,clear:def,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:390,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:200,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara04,clear:def,base:motion/motion01,motion:def,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:06,file6:none,show:true,hide:false,id:none,x:1140,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:530,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:300,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara05,clear:def,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:140,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:520,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:300,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara06,clear:def,base:motion/motion01,motion:def,file0:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:510,addpri:0,align:center:bottom,time:100,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:300,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara07,clear:def,base:motion/motion01,motion:def,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:01,file6:none,show:false,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:500,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,clear:def,file:BGM12,loop:infinity,vol:100,pan:50,time:1000,delay:0,seek:0,voltype:bgm
^se01,clear:def,file:none,loop:false,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se
^se02,clear:def,file:none,loop:false,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se





\end





\cal,AVG_SceneOnSkip=0




















































％v_asa0515
【小仓朝日】
「明白了。就请凑大人允许我同行，一起去店里看看吧」
^chara07,file5:00





％v_lun0403
【樱小路露娜】
「嗯，就这样吧。拜托你了」
^chara01,file5:00





　露娜大人回到座位，准备开始画服装设计图。从八千代小姐保持沉默的样子来看，即使本人不去，交给女仆的话似乎也没关系。
^chara01,file0:none
^se01,file:SE309





^sentence,wait:click:200
^chara02,x:640,time:200





％v_min0342
【柳之濑凑】
「好，出发吧！我的好友朝日！」
^chara02,motion:桴偔,file2:M_,file5:04




％v_asa0516
【小仓朝日】
「是。拜托您多多指教了」
^chara07,file5:06
^se01,file:none





^sentence,fade:cut
^chara04,file5:02





％v_nan0037
【名波七爱】
「七爱不想被拜托」
^chara04,x:890,time:300





％v_min0343
【柳之濑凑】
「喂喂，七爱！你也差不多该与朝日好好相处了！」
^chara02,file2:S_,file4:2_,file5:05





^sentence,fade:cut
^chara02,file5:03





^sentence,wait:click:350
^chara02,x:390,time:300





％v_nan0038
【名波七爱】
「大小姐……即使是现在这样，七爱其实也已经在心中想要尽力与她友好相处了……对，就像是犬与猿般的友好程度（注：日语中“犬猿之交”形容势同水火，不共戴天）」
^chara04,file5:03




％v_asa0517
【小仓朝日】
「嗯，犬猿之交么。但以我们的情况来看，七爱小姐具有压倒性的强大，应该说是像眼镜蛇与獴（食蛇兽）吧」
^chara07,file5:13





％v_min0344
【柳之濑凑】
「啊，有趣。朝日，刚刚那个好好笑好有趣」
^chara02,file5:04




％v_asa0518
【小仓朝日】
「啊、啊哈」
^chara04,file5:05
^chara07,file5:08





　凑称赞了我，能博得她一笑，我心里稍稍有点高兴。








^music01,clear:def






％v_nan0039
【名波七爱】
「哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼哼」
^message,fontsize:9:9
^chara04,file5:08





　哇啊啊啊啊，旁边的名波小姐在嘴里不停嘟囔着什么。
^message,fontsize:24:24
^music01,file:BGM23





％v_min0345
【柳之濑凑】
「诶，刚那个好有趣的哦。那么七爱也说点什么有趣的来听听吧」
^chara02,file4:0_





％v_nan0040
【名波七爱】
「非常抱歉，说有趣的话，这个我最不擅长了……请原谅不能逗您一笑的七爱……七爱是个派不上用场的无聊女人……」
^chara04,file5:06





^sentence,fade:cut
^chara02,file4:2_,file5:03
^se01,file:SE104





^sentence,wait:click:100
^chara02,x:490,time:100





^sentence,wait:click:200
^chara02,x:390,time:200





^sentence,wait:click:100
^chara02,x:440,time:100





^sentence,wait:click:100
^chara02,x:390,time:100





^sentence,wait:click:100
^chara02,x:440,time:100





％v_min0346
【柳之濑凑】
「不、不，对不起，我不是这个意思哦！没关系没关系，我非常喜欢七爱的！不用勉强去说什么有趣的话也没事的哦！」
^chara02,x:390,time:100





　凑对名波小姐很温柔……应该是很宠她。
^se01,file:none





％v_nan0041
【名波七爱】
「哈啊……被凑大小姐说『喜欢』了……那至少也要努力说出比那边的小仓小姐更有趣的东西……『眼镜蛇与獴』」
^chara04,file5:07




％v_asa0519
【小仓朝日】
「对不起！我说的不好，请让我更正！」
^chara07,file5:10





％v_nan0042
【名波七爱】
「『眼镜蛇与獴』嗯嗯嗯？很有趣哦？啊哈哈！」
^chara04,file5:08




％v_asa0520
【小仓朝日】
「呜呜呜呜……！」
^chara07,file5:32





　明明只是想说得有趣一点，但现在让人害羞到想哭，太过分了名波小姐。





％v_min0347
【柳之濑凑】
「顺带问一句，獴是什么目什么科？」
^chara02,file4:0_,file5:00





％v_nan0043
【名波七爱】
「什么目什么科？」
^chara04,file5:02




％v_asa0521
【小仓朝日】
「猫，猫目獴科」
^chara07,file5:00





％v_min0348
【柳之濑凑】
「那么朝日是什么目什么科？」
^chara02,file4:2_,file5:01





　在一不小心被套话的情况下，出乎意料的难题出现了。





％v_nan0044
【名波七爱】
「什么目什么科？」
^chara04,file5:04





　名波小姐用一副嘲笑着目光所见的一切的表情如此问道。呜呜，凑是个大笨蛋，太过分了。












％v_asa0522
【小仓朝日】
「水，水金地火目（木），土天冥科（海）（注：这是个涉及太阳系原九大行星的谐音冷笑话）」
^message,fontsize:18:18
^chara07,file5:08






^message,fontsize:24:24





^sentence,fade:cut
^chara04,file2:M_,file5:07





％v_nan0045
【名波七爱】
「诶？诶！？什么？什么什么！？」
^chara04,motion:傇傞傇傞塱媣,speed:200





^chara04,motion:0





％v_nan0046
【名波七爱】
「七爱没听清楚！再说一遍！」
^chara04,file2:L_




％v_asa0523
【小仓朝日】
「对不起起起起！」
^message,fontsize:29:29
^effect,motion:怳摦宲懕,value1:10,value2:0,value3:30
^chara07,file5:32





　明明平常声音很小的，只有在这个时候，名波小姐的追问声若洪钟。
^message,fontsize:24:24
^effect,motion:def





　但即使道歉也不被接受，我只能再说一遍这个梗，凑则一直在笑着。
^chara02,file4:0_,file5:04
^chara04,file2:S_,file5:00





　而且仔细看的话，就连在讲台上的八千代小姐也在偷偷笑着。真是谢谢捧场了。





^message,show:false
^music01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞ー廲,rep0:bg/EC01






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none
^chara02,file0:none
^chara04,file0:none
^chara07,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
