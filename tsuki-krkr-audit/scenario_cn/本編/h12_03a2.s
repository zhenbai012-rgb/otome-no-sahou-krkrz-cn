@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"念久终深睡，所思入梦频（小野小町《古今和歌集》十二卷，恋歌，）","12月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG01k","花之宮瑞穂／悪懞北斗"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end






@@REPLAY1
\scp,sys	\?sr
\if,ResultStr[0]!=""\then
\cal,AVG_SceneOnSkip=1
\end





\if,AVG_SceneOnSkip==1,\then





^include,allset






^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG01k,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg02,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg03,file:none,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:700,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^bg04,file:bg/BG_bl,motion:0,show:false,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:800,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^effect,file:effect/effect01,motion:def,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^chara01,base:motion/motion01,motion:def,file0:花之宮瑞穂/,file1:MIZ_,file2:M_,file3:0_,file4:1_,file5:10,file6:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:560,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara02,base:motion/motion01,motion:def,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:00,file6:none,show:false,hide:false,id:none,x:490,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,base:motion/motion01,motion:def,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:0_,file5:00,file6:none,show:false,hide:false,id:none,x:240,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara04,base:motion/motion01,motion:def,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:00,file6:none,show:false,hide:false,id:none,x:1040,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:530,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara05,base:motion/motion01,motion:def,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:00,file6:none,show:false,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:520,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara06,base:motion/motion01,motion:def,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:08,file6:none,show:false,hide:false,id:none,x:240,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:510,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara07,base:motion/motion01,motion:def,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:00,file6:none,show:false,hide:true,id:none,x:1100,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:500,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM41,loop:true,vol:100,pan:50,time:800,voltype:bgm
^se01,file:none,loop:true,vol:200,pan:50,time:800,voltype:se
^se02,file:none,loop:true,vol:200,pan:50,time:800,voltype:se





\end





\cal,AVG_SceneOnSkip=0




























































^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:00,show:false





％v_asa2273
【小仓朝日】
「瑞穗，你能先回房间等着吗？我会尽量早点去的」





％v_miz3536
【花之宫瑞穗】
「嗯，知道了……啊」
^chara01,file5:17





　瑞穗一副像是想到了什么似的样子，而且还不知为何脸红了。




％v_asa2274
【小仓朝日】
「怎么了？瑞穗……脸红了哦？」
^chara07,file5:04





％v_miz3537
【花之宫瑞穗】
「没，没什么……没什么啦。因为难得，什么都没想哦」
^chara01,motion:傉傞傉傞,file5:13




％v_asa2275
【小仓朝日】
「难得……？」
^chara07,file5:01





％v_miz3538
【花之宫瑞穗】
「还有时间的，朝日你也赶紧快去露娜那里吧。那么，稍后见」
^chara01,file4:0_,file5:10





　瑞穗迈着轻快的步伐先回房间了……到底怎么了。之后去了她房间就知道了吧。
^chara01,show:false





^sentence,fade:rule:300:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^music01,file:none







^sentence,fade:rule:300:wipe_14:$00
^bg01,file:bg/BG07a
^music01,file:BGM11





　因为露娜大人要休息到傍晚，所以我先回了一次房间。






^chara02,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:01





　在途中遇到了北斗小姐，让她一起到了我的房间。然后，对她说了我想和瑞穗度过两人世界之后……





％v_hok3079
【杉村北斗】
「哈哈哈……是嘛，房间里的约会啊。那么，我也不能不解风情了」
^chara02,file5:04




％v_asa2276
【小仓朝日】
「谢谢你，北斗小姐」
^chara07,file5:00





％v_hok3080
【杉村北斗】
「……虽然我觉得光天化日之下不会做那种事。但还是请多加小心，对大家说一下不要接近瑞穗大小姐的房间为好吧」
^chara02,file5:15




％v_asa2277
【小仓朝日】
「诶……那，那个……我觉得不会那样。才刚开始交往的嘛」
^chara07,file5:35





　和花之宫的大小姐在结婚前……什么的，会让父母担心的。不如说，我会被瑞穗的父亲砍死也不奇怪……毕竟是有历史的名门啊。





％v_hok3081
【杉村北斗】
「……怎么说呢，主人还是那个……有复杂的心情，盼望着之类的，无法言喻的心情」
^chara02,file5:16




％v_asa2278
【小仓朝日】
「诶……是，是什么事呢？」
^chara07,file5:34





％v_hok3082
【杉村北斗】
「那个……就是期待着流淌着大藏家血统的孩子出生。当然，最重要的是尊重双方的意见」
^chara02,file5:10




％v_asa2279
【小仓朝日】
「那，那个再怎么说也太早……不，不是，不是不想负责任」
^chara07,file5:23





％v_hok3083
【杉村北斗】
「……责任？难，难道……朝日已经和瑞穗……」
^chara02,file5:15





　啊……说，说出口了。考虑到北斗小姐的立场，这是绝对不能说的事……





　不会就这样被枪贯穿吧……应该不会。北斗小姐突然露出了笑容。
^chara02,file5:10





％v_hok3084
【杉村北斗】
「第一遇到的时候还是少女的瑞穗大小姐……已经，成为大人了啊……啊」
^chara02,file5:16





％v_hok3085
【杉村北斗】
「……我完全没有说这种痛切之语的立场。这样的我不要说成为大人了，根本不会有人要我的吧」
^chara02,file5:10




％v_asa2280
【小仓朝日】
「没有那回事哦，我觉得北斗小姐很有魅力」
^chara07,file5:00





　就算是男装，也会有虽然没看到北斗小姐的本质但仍投来目光的人吧……
^chara02,file5:17





　但是北斗小姐为什么向我投来了热情的视线……这，这是……怎么一回事啊
^chara02,file5:18





％v_hok3086
【杉村北斗】
「……第一次接触到你，还打算改进男装技巧的。但是不知道什么时候，被逆转了啊」
^chara02,file5:13




％v_asa2281
【小仓朝日】
「诶……是，是吗。但没办法的啊，我是……」
^chara07,file5:16





　是男的……就算我一开始认为北斗小姐是美男子，但那只是从男性的视角看的。





％v_hok3087
【杉村北斗】
「啊，被摆了一道。你是完美的女性，之后也会这样下去的吧……我似乎已经没必要再穿男装了」
^chara02,file5:00




％v_asa2282
【小仓朝日】
「那个……也许是那样吧。但是，我觉得自然的北斗小姐就最好」
^chara07,file5:00





％v_hok3088
【杉村北斗】
「……自然……是吗。和大自然一起生存，我感觉自己忘了那样的心情」
^chara02,file5:07





％v_hok3089
【杉村北斗】
「我这之后也会努力不让自己的风格崩坏的。也为了和你构筑永久的友谊」
^chara02,file5:04




％v_asa2283
【小仓朝日】
「……我能和北斗小姐一直在一起吗？」
^chara07,file5:04





　虽说我是佣人，但能不能一直在身边……那不是确定的是。北斗小姐没有立刻回答，而是一副陷入思考的样子。
^chara02,file5:02





％v_hok3090
【杉村北斗】
「……比起工作，这已经是生存方式一样的事了。为花之宫家服务，在瑞穗大人身边」
^chara02,file5:03





％v_hok3091
【杉村北斗】
「所以，我应该能和朝日一直在一起的。就如字面意思，永远拜托你了」
^chara02,file5:04





　北斗小姐伸出了右手。我也毫无犹豫地伸出了手对此回应。
^chara02,file2:M_





％v_hok3092
【杉村北斗】
「……那个……虽然我觉得房间里不会听到其他房间的声音。但是不自重的话，被大家知道了就没有好借口了」
^chara02,file5:18




％v_asa2284
【小仓朝日】
「知，知道了……」
^chara07,file5:23





　这一次我无法简单否定北斗小姐的话……我想起来了，我是绝对不能对她说谎的





^sentence,fade:rule:300:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara02,show:false
^music01,file:none







^sentence,fade:rule:300:wipe_14:$00
^bg01,file:bg/BG06a





　做沏茶的准备，把罐子和茶具放在托盘上来到了二楼。





　虽然北斗小姐那样介意，但只是去一下房间应该不会变成那种气氛的吧……





　瑞穗像是那种一本正经说天还亮着不能做那种事的人……而且我自己也不敢做这么大胆的事……





　……瑞穗太可爱了，不知道会发生什么。因为第一次的事情，一瞬间就会回想起来。











　我站在瑞穗的房间前，轻轻地敲了门。虽然这时候一只手托着托盘，但这是一种成为女仆后掌握的技巧。
^se01,file:SE227




％v_asa2285
【小仓朝日】
「瑞穗大小姐，是我。能进去吗」
^chara07,file3:5_,file5:00





^se01,file:none





％v_miz3539
【花之宫瑞穗】
「等等……嗯，这就好了。朝日，进来吧」
^chara01,file2:S_,file3:2_,file5:00
^face,show:false





^message,show:false
^bg01,file:bg/BG_wh








^bg01,file:bg/BG11c
^se01,file:SE245





　得到许可之后我就打开门进去了……然后，没看到瑞穗的身影。




％v_asa2286
【小仓朝日】
「瑞穗……？你去哪里了」
^face,show:true





％v_miz3540
【花之宫瑞穗】
「……朝日，和我做个约定。这之后无论你看到什么，都不许吃惊得把托盘摔了」
^chara01,file5:01
^face,show:false





　声音从右边的东西背后传来……尤其这个，瑞穗没有想要认真躲藏的意思，已经看得到衣服的一边了。那衣服……难道是。





　我想起了展览会那天的事……主持人说『花之宫同学将在后天以个人的名义举办时装秀』。




％v_asa2287
【小仓朝日】
「……没事的，我做好心理准备了。出来吧，瑞穗」
^face,file:朝日/ASA_F_5_0_18,show:true





％v_miz3541
【花之宫瑞穗】
「好……我来了。好好看哦，朝日」
^chara01,file5:10
^face,show:false





　瑞穗稍微留了些距离……走到了我的面前。那是展览会那天只在远处看到的，穿着那身衣服的样子。






^message,show:false
^face,show:true
^music01,file:BGM14





^chara01,file3:6_,show:true,time:1500





^sentence,wait:click:1500





　瑞穗静静地走到了我面前后，转了一圈让我饱看了她的全身。
^chara01,motion:忋偪傚偄,file5:14





％v_miz3542
【花之宫瑞穗】
「……在等候室换好后没能给朝日看。所以想着哪天给你看来着」




％v_asa2288
【小仓朝日】
「……谢谢。在这么近的距离看……果然很合适你啊，瑞穗」
^chara07,file5:07





％v_miz3543
【花之宫瑞穗】
「穿着自己做的衣服真是好害羞啊……但这是朝日和大家为我做的衣服」
^chara01,file5:10





　瑞穗这么说着，露出了害羞的笑容。对着她看呆了的我也用微笑回应。





％v_miz3544
【花之宫瑞穗】
「穿着这个，现在感到了骄傲。被很多人看着，就很自豪……能说这是我们的衣服了呢」
^chara01,file5:10




％v_asa2289
【小仓朝日】
「嗯……我们大家都这么想。以后也继续一起做漂亮的衣服吧」
^chara07,file5:00





％v_miz3545
【花之宫瑞穗】
「现在说可能有点那个，但我的衣服有点奇怪吧。朝日本来是要做适合露娜的衣服的吧」
^chara01,file5:11




％v_asa2290
【小仓朝日】
「……我现在也无法忘记看到露娜大人的设计图时的震惊。但那不是唯一的」
^chara07,file5:07




％v_asa2291
【小仓朝日】
「如同星光璀璨的夜空一般。有很多有才能的人，焕发着各自的光辉」
^chara07,file5:00





％v_miz3546
【花之宫瑞穗】
「……我在你心里，比露娜更闪耀吗？」
^chara01,file5:13





　很少对别人显露出对抗心理的瑞穗，这一次用了毫不退让的表情询问道。





　我已经不再迷茫了。她的身影就如同展览会那天像要把全世界的光辉全部吸收一样，照亮着我的心。




％v_asa2292
【小仓朝日】
「月亮也好，花也好，都会同样一成不变地闪耀着。瑞随对我来说是唯一的花……」




％v_asa2293
【小仓朝日】
「……最可爱的、最想亲近的。这感觉我会永久铭记」
^chara07,file5:00





％v_miz3547
【花之宫瑞穗】
「朝日……」
^chara01,file5:10






^chara01,file2:L_





　她呼唤着我的名字。爱情像水一样从我的心中涌出……然后，无法停止。






^chara01,show:false











％v_miz3548
【花之宫瑞穗】
「……嗯……」
^chara01,file5:14





　……变成北斗小姐担心的那样了。我带着少许的害羞，对瑞穗来了个告白之吻。





^message,show:false
^bg01,file:bg/BG_wh
^music01,file:none







^bg01,file:bg/BG11c





^music01,file:BGM41








％v_miz3549
【花之宫瑞穗】
「啾……不行，朝日。再来……嗯。嗯……啾。啊……」
^chara01,file5:16





　瑞穗好像喜欢接吻，一直不让我离开……但这也让我高兴，我们交缠着嘴唇和舌头，直到她满足为止。





％v_miz3550
【花之宫瑞穗】
「啾……啾……呼……」
^chara01,file5:10





　嘴唇和嘴唇之间有了透明的线。两个人都亲到光泽四溢了……舔吸过多了。





％v_miz3551
【花之宫瑞穗】
「……朝日，可以摸哦。反正衣服是要拿去洗的」
^chara01,show:true




％v_asa2294
【小仓朝日】
「嗯，嗯……今天真积极啊，瑞穗」





％v_miz3552
【花之宫瑞穗】
「……知道了？我这个打扮，是想让朝日觉得我可爱」
^chara01,file5:14




％v_asa2295
【小仓朝日】
「……是这样啊。既然这样，我也……哇……」
^chara07,file5:06





　我伸出手，试着按在衣服上提起瑞穗的胸……就算隔着衣服也知道胸部很饱满





　……与其说这么做会更兴奋……还伴随着其它的东西。因为记得直接触摸的感觉，期待之情逐渐高涨。





％v_miz3553
【花之宫瑞穗】
「嗯……朝日，今天想怎么做？」
^chara01,file5:10




％v_asa2296
【小仓朝日】
「……是，是啊。嗯……我也不习惯这种事……不怎么知道做法」
^chara07,file5:29





％v_miz3554
【花之宫瑞穗】
「……虽然你这么说着……嗯……刚才起就摸着我的胸。喜欢胸部？」
^chara01,file5:13




％v_asa2297
【小仓朝日】
「啊……不，不好意思。我也是男人啊……喜欢巨乳」
^chara07,file5:23





％v_miz3555
【花之宫瑞穗】
「朝日是……喜欢露娜那样的，我一直这么以为。因为胸部衬垫不会很大」
^chara01,file5:11




％v_asa2298
【小仓朝日】
「太大了的话，稍微歪一点就会露出来。因为不露点是女装的前提」
^chara07,file5:18





％v_miz3556
【花之宫瑞穗】
「……到了浴室都没发现，是我太迟钝了吗？但是，那个时候凑也……」
^chara01,file5:13




％v_asa2299
【小仓朝日】
「嗯，嗯……是那之后的事，凑发现我的时候」





％v_miz3557
【花之宫瑞穗】
「是吗……虽然有点复杂，但原谅你了。事到如今虽然我没问题，但是被凑看到了还是会害羞的吧……」
^chara01,file5:10





　这个用俗话说就是胜利宣言吧……不过，瑞穗不是那种人啊。





　……即使我的手离开了瑞穗的胸部，但还沉浸在那余韵中……巨乳就是正义（确认）




％v_asa2300
【小仓朝日】
「啊……」
^chara07,file5:33





％v_miz3558
【花之宫瑞穗】
「……？怎么了，朝日。果然还是对胸有意思？」
^chara01,file5:11





　还只是第二次……这么说过分了吧。但是，既然被问了希望怎么做……





　……那样做就会舒服吗？虽然有这样的疑问。我抱着男人的好奇心，对瑞穗说了不行也没事的请求。




％v_asa2301
【小仓朝日】
「那，那个……能不能用胸部来做呢」
^chara07,file5:22





％v_miz3559
【花之宫瑞穗】
「……胸？用胸做？怎么做好呢？」
^chara01,file5:17





　那个嘛……我也不好意思说出口啊。





　用巨乳夹着来做……好像是蓬帕杜夫人首创的技术，但没想到我也会有享受如此待遇的一天（注：蓬帕杜夫人，法国皇帝路易十五的著名情妇、社交名媛）。




％v_asa2302
【小仓朝日】
「那个……瑞穗用你的胸部把我的那个夹着……然后就那样摩擦。用胸代替手和嘴……」
^chara07,file5:23





％v_miz3560
【花之宫瑞穗】
「啊，朝日……你的脑袋不合适吗？突然说出这种话什么的……」
^chara01,file5:16







^se01,file:SE137





　挨骂了……确实，我会被当做怪人也不奇怪。啊啊，惭愧得都想跪下磕头赔罪了。





％v_miz3561
【花之宫瑞穗】
「……想要……用胸来做吧。虽然不知道能不能做好，但那样就行？」
^chara01,file5:13




％v_asa2303
【小仓朝日】
「嗯，嗯。能不能拜托你呢……我觉得不会不舒服的」
^chara07,file5:24





％v_miz3562
【花之宫瑞穗】
「是，是啊……用手触摸也感觉很舒服的吧……用胸触碰的话，就是那个的延伸吧」
^chara01,file5:10





％v_miz3563
【花之宫瑞穗】
「……虽然难得穿上，但还是得脱下啊。这么丢人的样子真不好意思」
^chara01,file5:13




％v_asa2304
【小仓朝日】
「……」
^chara01,show:false
^chara07,file5:35





　瑞穗一边害羞着一边脱下了漂亮的衣服，露出了健康而妖艳的身体……那一瞬间，我不由得屏住了呼吸。





％v_miz3564
【花之宫瑞穗】
「……朝日，能铺上被子吗？应该会比直接在榻榻米上做好些吧」




％v_asa2305
【小仓朝日】
「啊……好，好的。了解了」





％v_miz3565
【花之宫瑞穗】
「自己这么说的，竟然会那么紧张……呼呼，朝日真可爱」
^chara01,file5:14





　比起这个，瑞穗的肌肤映入眼帘，我都抬不起头了。【】要是她的话，真想成为妻管严啊……不是物理上的意义。












　铺好被子，解开在那上面……阻碍着男性部分的拘束，之后把那个给瑞穗看。





％v_miz3566
【花之宫瑞穗】
「……再看一次真觉得不可思议啊，朝日竟然有这样的东西」
^chara01,file5:13





　白天的光从窗外照射进来，在这之中仔细一看的话，总觉得正在过着多么糜烂的生活……不过，开弓没有回头箭。





％v_miz3567
【花之宫瑞穗】
「啊……变大了。把这个夹住就好了吧……」
^chara01,file5:10




％v_asa2306
【小仓朝日】
「嗯，嗯……啊，果然，这个有点……」
^chara07,file5:23





^message,show:false
^bg03,file:bg/BG_wh,show:true
^face,show:false






^bg03,file:ev/MIZ19A
^savefilter,1





　第二次让瑞穗做这种事，真是不知所措……刚想说这个。瑞穗用巨乳夹住了勃起了一半的肉棒。




％v_asa2307
【小仓朝日】
「哇……好，好厉害……」





　我的东西，被瑞穗的乳沟紧紧地包裹着……毫无间隙。





％v_miz3568
【花之宫瑞穗】
「啊，朝日才是……好热啊。脉搏跳动好像也很激烈，没事吧？」




％v_asa2308
【小仓朝日】
「嗯，嗯……没事。只是这么做就很舒服……啊……」





　快感在肉棒中快速游走，从前端渗出了透明的液体。实在太害羞了，脸都热了。





％v_miz3569
【花之宫瑞穗】
「像上次那样湿了……你很舒服，这是毫无疑问的吧。只要夹着就好？」




％v_asa2309
【小仓朝日】
「那，那个……夹着，再试试动动看吧。一点点就好……唔……啊……」





　请求之后，瑞穗的胸夹着我的东西，开始慢慢地前后动起身体。





　稍微有点冷又有弹性的乳房，摩擦着火热的肉棒……像要麻痹般的快感在扩散，我不由得小声喘息起来。





％v_miz3570
【花之宫瑞穗】
「……啊，拔出来了。老老实实待着别跑啊……稍微用力点可以吗？」




％v_asa2310
【小仓朝日】
「啊，再用点力就会去了……呼……！」





　已经回到腹部这边的我的东西，被瑞穗不想让它逃走般用力地夹住了……柔软的肉不断挤压玩弄着肉棒。





％v_miz3571
【花之宫瑞穗】
「嗯……这样就不会出去了吧。朝日，舒服吗……？」





　就算前段流下了液体，瑞穗也毫不介意地夹着我的肉棒慢慢动着。不是前后动，而是用手支撑着乳房上下摩擦。




％v_asa2311
【小仓朝日】
「……太爽了。谢谢，瑞穗」





％v_miz3572
【花之宫瑞穗】
「嗯，我做得不太好……嗯……对不起，朝日……」





　虽然确实是有点焦急的爱抚，还好没有立即高潮就结束了……被滑溜溜地玩弄了的话，才是秒杀。





　瑞穗那细致又饱满的乳房，温柔地包裹着我的东西。加强压迫后，包皮被剥开露出了前段敏感的地方，慢慢摩擦着。





％v_miz3573
【花之宫瑞穗】
「稍微有点不顺滑的感觉……为了不让朝日疼，弄湿了更好吧」




％v_asa2312
【小仓朝日】
「没事的，我……啊……」





　瑞穗好像有点害羞地向我的肉棒上滴下了唾液。然后唾液和前列腺液混在一起，正好把我的东西弄湿增加了润滑度。






^bg03,file:ev/MIZ19B





％v_miz3574
【花之宫瑞穗】
「……舔一下的话，会不会更好呢。朝日你讨厌吗？」





　瑞穗害羞地问着，我点头回答道。只要是瑞穗做的，无论什么都不讨厌。





　……而且，滴下唾液实在是太H了……这种事说不出口。瑞穗开心地笑着，再次开始用乳房摩擦我的东西。





％v_miz3575
【花之宫瑞穗】
「嗯……好，好下流的声音……可以吗，这样的……」





　我的东西咕啾咕啾在瑞穗的乳沟间出没。龟头露出来，不断被乳沟吞噬着。





　……原来这么厉害啊，用胸部来做。认为这只是一种爱抚，我真是太天真了……这是比想象的更淫靡的行为啊。





％v_miz3576
【花之宫瑞穗】
「……怎么了？发着呆……不怎么舒服吗？」




％v_asa2313
【小仓朝日】
「嗯，嗯……不是啦。好舒服……都觉得在做梦了」





％v_miz3577
【花之宫瑞穗】
「是吗……太好了。啊……真的又开始湿了……」





　我的前端下流地开了口，流出液体。瑞穗每次动，快感就游走着，快忍不住了……





　湿润的乳房和肉棒摩擦着的声音，就算想忍耐理性也逐渐崩坏了。我紧抓着被子，在高潮前痛苦忍耐着。





^sentence,fade:cut
^bg04,file:none,show:true






^sentence,fade:cut
^bg04,file:effect/フラッシュH2




％v_asa2314
【小仓朝日】
「库……啊……啊……差不多……可能，不行了……」





％v_miz3578
【花之宫瑞穗】
「快要去了……？最后用嘴接住比较好吧……之前都飞溅出去了」





^sentence,fade:cut
^bg04,file:none






^sentence,fade:cut
^bg04,file:effect/フラッシュH2




％v_asa2315
【小仓朝日】
「唔……库……别，别说……太下流的话……啊……」





　肉棒哔库哔库地震颤着，我的神经中枢忍耐着快感，向输精管中注入了热流。在高潮前忍耐着，透明的液体再次流了下来。





　……虽然是前列腺液，但也有射一次左右的量了。我的身体……变成这样了啊。




％v_asa2316
【小仓朝日】
「哈，哈……瑞穗……」






^bg03,file:ev/MIZ19C





　我满怀爱意地叫出为我的快乐而奉献着的她的名字。瑞穗听到后用让人融化般的热切视线看着我。





％v_miz3579
【花之宫瑞穗】
「……能看到这种样子的朝日，只有我……是吧……」




％v_asa2317
【小仓朝日】
「唔，嗯……是不能给别人看的……唔……啊……」





　瑞穗看着我的脸，动着膝盖，用乳沟上下摩擦起我的肉棒。习惯之后，开始加快了摩擦速度。




％v_asa2318
【小仓朝日】
「唔……唔……瑞，瑞穗……稍微慢点……库……！」





^sentence,fade:cut
^bg04,file:none






^sentence,fade:cut
^bg04,file:effect/フラッシュH2





％v_miz3580
【花之宫瑞穗】
「……什么时候出来都可以哦。这次，我会用嘴巴接住的」




％v_asa2319
【小仓朝日】
「那，那种事……不行啊……对身体，不好……」





％v_miz3581
【花之宫瑞穗】
「是那样吗……？这是朝日的身体做的东西，应该不会不好……嗯……」





　一直让她为我做，可能忘记了……她樱桃色的乳头已经立起，看上去想要我的爱抚。





％v_miz3582
【花之宫瑞穗】
「啊……不，不行……在我做的时候摸的话，会分心的……嗯……」




％v_asa2320
【小仓朝日】
「一下一下硬起来了……瑞穗也很兴奋啊」





　用指尖捏着乳头慢慢玩弄后，瑞穗停止了爱抚……不仅如此，身体像是要跳起来一样。





％v_miz3583
【花之宫瑞穗】
「呼……真，真是的……恶作剧的孩子……」





　瑞穗责骂般说着，忍耐着我的爱抚，像要反抗一样还以颜色。




％v_asa2321
【小仓朝日】
「唔……库……去……去了，瑞穗……」





％v_miz3584
【花之宫瑞穗】
「嗯……朝日，最后……一期……用手贴着我的胸……」





　我照瑞穗说的，触摸着她的两个乳房，像要夹紧我的东西般靠紧着。





％v_miz3585
【花之宫瑞穗】
「对……就这么动……我没事的，随你喜欢地用力……嗯……嗯……」





　随你喜欢就好……既然这样。我肆无忌惮地揉着瑞穗的胸，断断续续地靠紧着。





％v_miz3586
【花之宫瑞穗】
「嗯……啊……库……随时都可以去……不要介意……」





　瑞穗的每一言每一句，都让阻止射精的大坝崩塌。我在最后稍稍动了腰，开始自己追求快乐般动着。




％v_asa2322
【小仓朝日】
「唔……啊……去，去了……！」







^message,show:false






^bg04,file:bg/BG_wh






^sentence,fade:cut
^bg04,file:effect/フラッシュH
^bg03,file:ev/MIZ19D





　我放开揉着胸部的手，后仰着达到了高潮。一下子喷出的精液，像间歇泉一样喷射着。





％v_miz3587
【花之宫瑞穗】
「啊……」





　……虽然她说要用嘴巴接住，但是没来得及。乳白的液体射了好多次，从脸到胸都被染上了。




％v_asa2323
【小仓朝日】
「……哈……对，对不起……又弄脏了……」





％v_miz3588
【花之宫瑞穗】
「呼……还在出来……」





^sentence,fade:cut
^bg04,file:none






^sentence,fade:cut
^bg04,file:effect/フラッシュH2





　我的东西仍被瑞穗的胸夹着，一动一动震颤着迸出精液……这样，第一次的射精就结束了。





％v_miz3589
【花之宫瑞穗】
「……不用介意哦。因为很好地出来了，忍耐对身体不好」




％v_asa2324
【小仓朝日】
「嗯……谢谢。瑞穗真温柔啊……」





％v_miz3590
【花之宫瑞穗】
「……这一份，之后你对我温柔的话就好……嗯。好像进到眼睛里了……」






^bg04,file:bg/BG_wh
^bg03,file:bg/BG_bl
^music01,file:none





　瑞穗弄干净身上的精液，这次我让她躺在了被子上。
^bg04,show:false





　看到瑞穗整理好了衣服的样子……舞台上魅惑着众人的偶像，现在就在我面前全裸着。





％v_miz3591
【花之宫瑞穗】
「朝日……应该没事了，进来吧……」





　我让她掀起了裙子张开了脚。用指尖试着确认了一下，已经湿到不需要爱抚的地步了。





　我的东西已经重新硬了起来，啪啪地膨胀着……改变方向都很困难。





％v_miz3592
【花之宫瑞穗】
「啊……唔，嗯……那里……就这样……」





　把肉棒贴到裂缝之后，瑞穗指明了正确的地方。我用手撑着她的大腿内侧，准备好了插入的姿势。




％v_asa2325
【小仓朝日】
「去了哦……瑞穗」





^bg03,file:bg/BG_wh,show:true






^bg03,file:ev/MIZ20A
^music01,file:BGM42





％v_miz3593
【花之宫瑞穗】
「哈……唔……来吧……来吧……朝日……」





　之前没能从正面顺畅进去……这次顺利地进去了。我的东西撑开瑞穗湿润的里面，一下子就埋没在深处。




％v_asa2326
【小仓朝日】
「……夹，夹得好紧……还是老样子……库……」





％v_miz3594
【花之宫瑞穗】
「哈，哈……对不起，没能放松……库……唔嗯……」





　瑞穗的屁股碰到了我的腰，我们俩深深地结合在一起。从肉棒的深处到中部为止都被紧紧夹着，麻痹般的快感扩散开来。





％v_miz3595
【花之宫瑞穗】
「……动吧……今天没事的……不疼……啊，啊……」




％v_asa2327
【小仓朝日】
「我会慢慢动的……不可以逞强哦……库……」





　动腰的时候，柔软的内壁不留情地夹上来……瑞穗的里面已经很湿润了，虽然夹得很紧，但没感到疼痛。





　我把力气用到膝盖上，开始慢慢地前后抽动。每一次都有湿润的粘膜摩擦，发出啾啾的水声。




％v_asa2328
【小仓朝日】
「库……唔……啊……哈，不行……太舒服了……」





％v_miz3596
【花之宫瑞穗】
「呼啊……库，唔……我也……我也……脑子变得奇怪了……啊……！」





　虽然刚才我被说脑子是不是变得奇怪了……但现在瑞穗也有同样的感觉。





　我为了让她变得更舒服，保持肉棒在深处慢慢地动着腰，寻找着她的敏感处。






^bg03,file:ev/MIZ20B





％v_miz3597
【花之宫瑞穗】
「啊……啊……嗯……朝日……」




％v_asa2329
【小仓朝日】
「嗯……怎么了？瑞穗……」





　瑞穗好像要说什么，我暂时停止了腰的动作。这样交缠在一起，瑞穗的里面也有时会一下子收紧。





％v_miz3598
【花之宫瑞穗】
「……那个……顶着的地方，撞击吧……很舒服……」





　好像是插入着动着腰的时候，阴蒂被摩擦着很舒服。




％v_asa2330
【小仓朝日】
「这个，是阴蒂那里吧……比插到里面更舒服吗？」





％v_miz3599
【花之宫瑞穗】
「……差不多……朝日的那个，也舒服」




％v_asa2331
【小仓朝日】
「……是，是吗……嗯，知道了。那么，一起来吧」





　我直起身子，开始慢慢抽动。然后把手伸向结合部的阴蒂，用大拇指剥开皮开始玩弄。





％v_miz3600
【花之宫瑞穗】
「呼……啊，啊……啊……库，嗯……哈……啊……！」




％v_asa2332
【小仓朝日】
「发出很多声音了呢……而且。里面也很舒服吧」





　瑞穗对阴核的刺激有了反应，括约肌一下收紧了。我感受这那样的舒适，继续往她的深处插着肉棒。





　深处已经很湿润，爱液和水泡从结合部那里一起渗出。我用手指沾着那些并舔着，再次向阴蒂进攻。





％v_miz3601
【花之宫瑞穗】
「啊……啊……啊……呼……啊，啊……库……」





　瑞穗的身体每突起动一下，巨大的乳房就留下残像般摇动着。我把手贴住乳房让它不摇晃，开始发出巨响般地动着。





％v_miz3602
【花之宫瑞穗】
「哈，啊……去了……快去了……朝日……」




％v_asa2333
【小仓朝日】
「嗯……可以哦，别忍着……我还可以的……」





　我用两手交互揉着瑞穗的乳房，用食指玩着乳头，不断地动着……因为觉得停下来的话，她的性感就会沉静下来





％v_miz3603
【花之宫瑞穗】
「库……唔……更多……靠更紧点……用力地……」




％v_asa2334
【小仓朝日】
「……这样也没事吗？」





　回应着瑞穗的要求，我用力地动着，使劲地揉着乳房，往上提着乳头，让她的身体跳起来般激烈地动着。





％v_miz3604
【花之宫瑞穗】
「啊，啊……唔……库，哈……啊……！」





^sentence,fade:cut
^bg04,file:none,show:true






^sentence,fade:cut
^bg04,file:effect/フラッシュH2





　瑞穗发出了悲鸣般的声音，身体逐渐弓起来了。同时向我的肉棒袭来了又长又强的夹紧感，我停下了动作抬起了头。





％v_miz3605
【花之宫瑞穗】
「哈，哈……啊……啊……」





　让她的身体稍微震颤后，夹紧感舒缓了……我亲吻着她脸上的头发，直起身子收腰。





　拔出一半肉棒后，爱液流了出来，甚至流到了我的屁股那里……就像小便一样湿润了。




％v_asa2335
【小仓朝日】
「……去了啊，瑞穗」





％v_miz3606
【花之宫瑞穗】
「……没，没事的……朝日你还没去吧……」





　已经被她弄去了一次，能说出这种话的瑞穗真是意志坚定啊。





　要是不动等着的话，夹紧的方式又会变回去……配合着瑞穗的呼吸，一点一点变紧。





％v_miz3607
【花之宫瑞穗】
「……再一次……来吧。这一次我会忍耐到朝日高潮的」




％v_asa2336
【小仓朝日】
「嗯……我会慢慢来的」





　我用力撑起瑞穗的大腿，把手放在她的腰上，再次动了起来。






^bg03,file:ev/MIZ20C





％v_miz3608
【花之宫瑞穗】
「啊……啊……库……嗯，嗯……啊……啊……」





　我知道瑞穗已经快要去了，她正在忍耐着……每次插入到深处，都会一下夹紧，让我很高兴。





　好像难以分开一样，一直紧紧交缠着，吸紧着……让人感到能插入到这里真是不可思议般，非常舒服。





％v_miz3609
【花之宫瑞穗】
「呼，哈……啊……舒服……好舒服……朝日……」




％v_asa2337
【小仓朝日】
「库……啊……好舒服……[rb,我,僕]也好舒服，瑞穗……」





　不小心说了[rb,我,僕]，不过瑞穗好像没听到……好像意识已经开始朦胧了.





　……即便如此，这么想的我是不是太残酷了，必须让她更舒服。





％v_miz3610
【花之宫瑞穗】
「啊……不行……那里……又要去了……库，嗯……啊……啊……！」




％v_asa2338
【小仓朝日】
「这次一起高潮吧，瑞穗。再让我看一次你可爱的样子……」





％v_miz3611
【花之宫瑞穗】
「嗯……不，不行……朝日……直到朝日你去为止，我……啊……！」





　我抓着瑞穗的大腿动着腰，一只手开始玩弄起瑞穗的阴蒂……一下子摘着，不让她受伤般用湿润的手指摩擦着。




％v_asa2339
【小仓朝日】
「库……啊……去了……我也要去了，瑞穗……」





％v_miz3612
【花之宫瑞穗】
「来吧……来吧，朝日……我，已经……已经……不行……啊……哈……啊啊啊啊……！」





^sentence,fade:cut
^bg04,file:none






^sentence,fade:cut
^bg04,file:effect/フラッシュH2
　瑞穗发出哭泣般的声音，第二次高潮了。比第一次更激烈，更长。




％v_asa2340
【小仓朝日】
「唔……啊……！」







^message,show:false






^bg04,file:bg/BG_wh





　瑞穗去了之后，我一门心思动着腰，想要追上一样朝着高潮而去……然后。






^message,show:false





^sentence,fade:cut
^bg04,file:effect/フラッシュH
^bg03,file:ev/MIZ20D




％v_asa2341
【小仓朝日】
「库……啊啊啊啊……」





　我和瑞穗深深地交缠着，第二次射精了。朝着她高潮时不断夹紧着的里面，射出大量的精液。





　脉搏的跳动咚咚地持续着……我所有的情欲充满了爱着的人。





％v_miz3613
【花之宫瑞穗】
「啊……啊……射出了好多……」




％v_asa2342
【小仓朝日】
「……哈，哈……库……」
^bg04,file:none






^sentence,fade:cut
^bg04,file:effect/フラッシュH2





　最初的剧烈跳动后，小波的还在持续着。大量的精液通过了输精管，里面有钝感的疼痛……





％v_miz3614
【花之宫瑞穗】
「……朝日……我喜欢你……」




％v_asa2343
【小仓朝日】
「……我也喜欢瑞穗哦……这之后也是……」





　我和瑞穗互相凝视了一会儿……没有意识到交缠在一起的性器，只是自然地想那么做。






^bg03,file:bg/BG_wh
^savefilter,0





　……然后，觉得这样直起身体都会有距离感……我突然向前倒下，注意着不让她的胸部感到苦闷，压着她亲吻着。






























^include,fileend






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
