@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"比较苗条的那位","4月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13f","嶗彫楬ルナ乛ユルシュール乛花之宮瑞穂乛山吹八千代"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then






^include,allset





^format,vol:100,pan:50,log:stack,trans:mute
^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,$base_bg,file:bg/BG13f,show:true,x:640,y:360,align:center:center,time:0
^effect,file:effect/effect01,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0,rep0:none,rep1:none,rep2:none,rep3:none,value0:none,value1:none,value2:none,value3:none,value4:none,value5:none,value6:none,value7:none
^chara02,base:motion/motion01,motion:def,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:01,file6:none,show:true,hide:false,id:none,x:890,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:200,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^chara03,base:motion/motion01,motion:def,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:2_,file5:03,file6:none,show:true,hide:false,id:none,x:390,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:540,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM50,loop:true,vol:100,pan:50,time:800,delay:0,seek:0,voltype:bgm
^se01,file:none,loop:2,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se
^se02,file:none,loop:false,vol:100,pan:50,time:0,delay:0,seek:0,voltype:se





\end





\cal,AVG_SceneOnSkip=0




















































亾v_asa0435
亂小仓朝日亃
「因为是代替萨莎小姐，所以我觉得按道理还是应该帮尤希尔大人量……」
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:00,show:false





亾v_miz0117
亂花之宫瑞穗亃
「是吗？朝日真是个认真的人啊」
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:2_,file5:04





亾v_ufj0186
亂尤希尔亃
「嘛，我是能理解你想侍奉我的心情的说，即使从贵族的眼光来看，朝日也是非常优秀的女仆的哦」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:00





亾v_lun0374
亂樱小路露娜亃
「朝日，在给尤希量脖围的时候用卷尺用力一绞……呀！八八八八千代！？我自己会脱，别给我做多余的事！」
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:09,show:false





　露娜大人正因为被八千代小姐扯住了吊带袜而挣扎着。虽说不管怎么样都要脱掉，但自己脱和八千代小姐来脱，意义上似乎有很大的区别。












亾v_ufj0187
亂尤希尔亃
「哦呵呵呵呵，露娜还是一如既往的平板身材的说。那么朝日，就拜托你了哦」
^chara02,file5:04





　好奇怪的日语，而且脱得还真干脆。萨莎小姐貌似是个自恋的人，说不定不只是他一个人如此，而是主仆都是相似的人呢。
^chara02,file0:none
^se01,file:SE207





^message,show:false
^music01,file:none






^sentence,fade:rule:800:wipe_08:$00
^bg03,file:ev/UFJ02A
^chara03,file0:none
^chara04,file0:none
^chara07,file0:none





　不过，她的身材确实也配得上这份自信。
^message,show:true
^music01,file:BGM03
^se01,file:none





　而且，排除露娜大人自身的特殊情况，尤希尔大人肌肤的雪白程度果然与日本人有着天壤之别。我对着那雪白得近乎透明的肤色看入迷了。





亾v_ufj0188
亂尤希尔亃
「朝日，很不错哦」




亾v_asa0436
亂小仓朝日亃
「诶？」











亾v_ufj0189
亂尤希尔亃
「之前就觉得，朝日虽为佣人但仪表端庄，那沉稳的样子跟萨莎和北斗不是一个类型的……对，让人觉得就好像是贵族一样的游刃有余的说」






^se01,file:SE159A





　呜，事实上确实不是佣人。





　但是，明明我自己觉得与其他女仆之间没那么大区别啊。在尤希尔大人眼里就能看出区别了么……必须要小心注意了。
^se01,file:none





亾v_ufj0190a
亂尤希尔亃
「今天朝日的眼神很不错，平民看贵族的眼神必须得是这样才行」





亾v_ufj0190b
亂尤希尔亃
「能尊敬我是件好事，哦呵呵呵呵」





　被她看成是尊敬的表情了啊。是因为我对尤希尔大人的肌肤看入迷了么？不过这个人，确实有着能把自信的话说出口的资本。





　虽然过去在素描练习时曾见过裸体模特，但与那不同，有种既不是艺术也不是性感的特殊的女性魅力……嗯？





亾v_ufj0191
亂尤希尔亃
「很好，朝日的态度我很中意」





亾v_ufj0192
亂尤希尔亃
「如果是你的话，我随时都会雇佣你。受够了露娜要离开樱小路家时，尽管到瑞士来投靠我家的说吧」





　因为是有着相应立场的人，所以哪怕只是对肌肤看入迷了，也会有种类似她所说的「贵族的品格」一样的东西也说不定。
^effect,motion:墶徴寕





亾v_ufj0193
亂尤希尔亃
「朝日？从刚才开始就没反应，你在听我说话吗？比起那个，胸口有点紧……勒的太紧了，有些疼」





　这时，自己的艺术细胞突然灵光一闪。感觉那卷尺如细绳一般，深深陷入眼前美丽肌肤的样子有种独特的美感。
^effect,motion:墶梙傟






^message,show:false
^bg03,file:ev/UFJ02B,time:300





亾v_ufj0194
亂尤希尔亃
「啊，疼疼疼疼疼！等，那个！很疼的说！？」
^message,show:true
^effect,motion:怳摦宲懕,value1:10,value2:0,value3:30
^se01,file:SE124,loop:true





亾v_ufj0195
亂尤希尔亃
「怎么回事，好疼的说，好难受的说！等下，手上力量轻一点……疼疼疼疼疼」




亾v_asa0437
亂小仓朝日亃
「哈。啊……非非非非常抱歉！呃，那个，是88」
^effect,motion:def
^se01,file:none





　现在不是在他人的肌肤上发现新艺术的时候。我瞬间装出了一副为了量尺寸而只能那么做的样子。





　话说回来，在喊疼的时候也是日语啊……看来说日语的习惯已经完全深入骨髓了呢。





亾v_ufj0196
亂尤希尔亃
「咕，为了让我放松大意，先让我看到敬爱的眼神……之后再在测量时勒紧卷尺来折磨我，果然是露娜的佣人的说的说啊！」





　啊，生气时「的说」的数量也会增加啊……





亾v_ufj0197
亂尤希尔亃
「反正，那88的数字也是假的吧。其实是89……不，就到90以上也不奇怪啊。为了在露娜面前炫耀，在瑞士的时候我可是每天都喝瑞士褐牛的牛奶哦」




亾v_asa0438
亂小仓朝日亃
「不，是隔着内衣量出来的88」





亾v_ufj0198
亂尤希尔亃
「给我把闭嘴！」
^message,fontsize:29:29
^se01,file:SE108




亾v_asa0439
亂小仓朝日亃
「尤希尔大人，用法不对。『闭嘴』、『把嘴闭上』、『闭上嘴』这样的组合才对」
^message,fontsize:24:24





亾v_ufj0199
亂尤希尔亃
「不要闭嘴！」
^message,fontsize:29:29
^se01,file:SE108





　难道说，她日语学错的理由，不止是露娜大人的错吗？
^message,fontsize:24:24











亾v_ufj0200
亂尤希尔亃
「我说89，朝日就老老实实地把我所说的数字记在尺寸表上就好了的说，白明了不？」





亾v_yat0109
亂山吹八千代亃
「不明白。请写上正确的数字」
^se01,file:none





亾v_ufj0201
亂尤希尔亃
「的说」






^sentence,fade:rule:500:wipe_09:$00
^message,show:false
^bg01,file:bg/BG13f
^bg03,file:none





　因为刚好被八千代小姐当场抓住，我得以在尺寸表上填上准确的数字。腰围的数字也让她不能接受，于是我就被以「在数字上添油加醋」的理由责怪了。
^message,show:false











亾v_ufj0202
亂尤希尔亃
「真是的，所以说露娜的女仆太卑鄙了的说。就算你这么做，那个女人的数字也不会涨上去哦」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:05











亾v_lun0375
亂樱小路露娜亃
「一个人的价值并不是以胸部的大小来决定的吧。要靠这种程度的东西来保持自尊，真亏你能恬不知耻地说出来呀。你就尽情地沉溺在那肤浅的满足感中吧」
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:01,x:$c_left





亾v_ufj0203
亂尤希尔亃
「嗯，很满足的说啊。其它方面先不说，在数字这种决定性的指标上赢露娜真是心情大好的说啊。你也没办法像平时那样强词夺理了吧？」
^chara02,file5:00





亾v_lun0376
亂樱小路露娜亃
「所以，我是说，我一点都没有觉得不甘心啊」
^chara03,file5:08





亾v_ufj0204
亂尤希尔亃
「就算是自我满足也无所谓啦。哦呵呵呵呵！」
^chara02,file5:04











亾v_lun0377
亂樱小路露娜亃
「…………」
^chara03,file4:2_,file5:05





亾v_lun0378
亂樱小路露娜亃
「让我看看，你都说到那地步了，那就把尺寸表让我看看，一决胜负吧。如果我赢了，就不准再在我面前提胸部大小」
^chara03,file5:01





「刚提到「一决胜负」，几个同学就神色怪异地打量比较起露娜大人和尤希尔大人的身体。
^chara02,file5:07





亾v_ufj0205
亂尤希尔亃
「呃……那个，你到底有什么把握，敢凭你那贫瘠的胸部主动挑起数字上的对决的说……」
^chara02,file5:03










亾v_asa0440
亂小仓朝日亃
「露娜大人，数字是绝对性的东西，请不要逃避现实。这不就像是拿台东区与瑞士的国土面积相比一样吗（注：台东区是日本东京都内特别区之一，为东京各特别区中面积最小者）」
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:04





亾v_lun0379
亂樱小路露娜亃
「谁是台东区啊。至少给我说是23区呀你这笨蛋，你的主人是谁啊。够了，给我安静一会，这是命令。喂尤希，这是我的尺寸表，你的也拿来（注：东京23区是日本东京都底下，市中心地区的23个特别区之合称）」
^chara03,file5:08





^sentence,wait:click:300
^chara03,x:540,time:300





亾v_ufj0206
亂尤希尔亃
「倒、倒是没问题啦，不过真的好吗的说？不手下留情也行吗的说？那个，我的数字打五折也没问题的哦？」
^chara02,file4:0_





^sentence,fade:cut
^chara03,file4:0_





亾v_lun0380
亂樱小路露娜亃
「开什么玩笑，笨蛋，不要用一副认真的表情说出来。明明同岁，胸围却只有一半，我到底有多么不健康啊。既然你这么说了，尤希的身材想必是很了不得的数字吧！88、54、80……还真是很了不得啊」
^chara03,x:$c_left,time:300





　听到露娜大人的声音，所有学生都目瞪口呆，那完全是超出规格外的数字。





亾v_ufj0207
亂尤希尔亃
「那么我要读露娜的尺寸表了哦。172、49、174……」
^chara02,file5:01





亾v_ufj0208
亂尤希尔亃
「干嘛那么自然地加了一位数字的说……」
^chara02,file5:06





亾v_lun0381
亂樱小路露娜亃
「你那眼神是什么意思，难道你想说是八千代把虚假的数字写上去了吗。毕竟是身为教师的人，不可能会做出这样的事吧。还是说，尤希你自己亲眼确认过我的数字吗？」
^chara03,file4:2_





亾v_yat0110
亂山吹八千代亃
「樱小路同学……不，露娜大人，不可以耍赖」
^chara06,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:03,show:false





　到最后，露娜大人的尺寸表又重新写了一份。虽然因为尤希尔大人说过「数字打五折也可以」，因而露娜大人据此坚持认为自己没有输，不过您确实是输了啊，露娜大人。
^chara02,file4:1_
^chara03,file5:05





^message,show:false
^music01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞乕廲,rep0:bg/EC01






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none
^chara02,file0:none
^chara03,file0:none
^chara06,file0:none
^chara07,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
