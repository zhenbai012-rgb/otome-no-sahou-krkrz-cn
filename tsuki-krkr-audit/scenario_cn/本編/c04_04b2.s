@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"贵安，Rosa·Foetida（今野绪雪《圣母在上》中的黄蔷薇大人）","4月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\cal,AVG_SceneOnSkip=0
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end






\cal,AVG_SceneOnSkip=1





\end






\if,AVG_SceneOnSkip==1,\then





^include,allset







^bg01,file:bg/BG13a,motion:0,show:true,x:640,y:360,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:0,addpri:0,align:center:center,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0
^chara02,base:motion/motion01,motion:def,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:0_,file5:01,file6:none,show:true,hide:false,id:none,x:640,y:740,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:550,addpri:0,align:center:bottom,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,extfile:none,extmotion:def,extax:0,extay:0,extaz:0
^music01,file:BGM23,loop:true,vol:100,pan:50,time:800,voltype:bgm
^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲:$4,wait:click:300,pri:990,bgcolor:$000000,autowait:true











\end





\cal,AVG_SceneOnSkip=0





















































　但如果露娜大人想画萨莎小姐的话，代替她也是我的重要工作不是吗。





　嗯，对。按照露娜大人的想法去做更重要，今天我就担任尤希尔大人的模特吧。





　而且与尤希尔大人说话应该也会很开心。




％v_asa0710
【小仓朝日】
「尤希尔大人，露娜大人好像很中意萨莎小姐的样子，那么就由我来担任您的模特可以吗？」
^face,file:朝日/ASA_F_0_0_00





％v_ufj0297
【尤希尔】
「哎呀，刚才那说法很好的哦，听上去，就像是在对露娜发出挑战一样哦」
^chara02,file5:04




％v_asa0711
【小仓朝日】
「诶」
^face,file:朝日/ASA_F_0_0_16





　被扣了一顶大帽子。当然我是没有那种想法的，但尤希尔大人就像是摘花少女般微笑着。





％v_ufj0298
【尤希尔】
「朝日想说的是『比起我』露娜好像更中意萨莎的样子，所以『我这边也自己去服侍更适合自己的主人了』的吧？」
^chara02,file4:1_,file5:09




％v_asa0712
【小仓朝日】
「不不不不不是的！」
^effect,motion:墶梙傟,mulcolor:$FFFFFF,speed:200
^face,file:朝日/ASA_F_0_0_15
^se01,file:SE134





^sentence,fade:cut
^chara02,file5:04





^sentence,wait:click:200
^chara02,motion:桴偔,speed:200





％v_ufj0299
【尤希尔】
「讽刺的话先放一边，你是觉得比起樱小路家，我家更好服侍的吧？很好，哦呵呵呵！」
^chara02,motion:桴偔,speed:200





　她还真是说出不得了的话来了啊。我不停地摇头。




％v_asa0713
【小仓朝日】
「这这这这么说的话，请容我辞去模特的工作」
^effect,motion:怳摦宲懕,value1:10,value2:0,value3:30
^face,file:朝日/ASA_F_0_0_04





％v_ufj0300
【尤希尔】
「那么我的模特又由谁来担任呢。既然你提出了，我可不允许你自己辞去。而且，我对正向露娜摇尾乞怜的萨莎非常不满」
^effect,motion:def
^chara02,file5:05





％v_ufj0301
【尤希尔】
「为了抑制这份愤怒，你也对我摇尾乞怜吧」




％v_asa0714
【小仓朝日】
「做不到。我是露娜大人的女仆」
^face,file:朝日/ASA_F_0_0_12





％v_ufj0302
【尤希尔】
「但是，至少在这段时间里，你是被露娜抛弃了对吧？由于单调所以厌烦了，这可是露娜说的吧，还是说你能讨得她的欢心吗？」
^chara02,file5:00




％v_asa0715
【小仓朝日】
「唔，这……」
^face,file:朝日/ASA_F_0_0_13





％v_ufj0303
【尤希尔】
「那就由我来收留失去住处的流浪犬吧。你就老老实实让我饲养吧」
^chara02,file4:0_,file5:04




％v_asa0716
【小仓朝日】
「露娜大人……」
^face,file:朝日/ASA_F_0_0_04





％v_lun0456
【樱小路露娜】
「嗯？」
^face,file:ルナ/LUN_F_0_2_01





　正在给萨莎小姐发出姿势指令的露娜大人回过头来，脸上的表情有些认真的样子。





％v_lun0457
【樱小路露娜】
「啊，抱歉。难道说，刚才你跟我说了什么吗。完全没听到，能再说一次吗」
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:01,x:390





^sentence,fade:cut
^chara02,file4:1_





^sentence,wait:click:50
^chara02,x:765,ay:50,time:100





％v_ufj0304
【尤希尔】
「我在说朝日担任我的模特这件事，跟露娜没关系的说」
^chara02,x:890,ay:0,time:200





％v_lun0458
【樱小路露娜】
「有关系。我的女仆一副寂寞的表情，你刚都说了些什么」
^chara03,file5:05





％v_ufj0305
【尤希尔】
「是你自己没有听我们说话的错的说」
^chara02,file4:0_,file5:00
^face,file:ユルシュール/UFJ_F_0_0_00





　明明正在对话途中，突然尤希尔大人背对着露娜大人，从包里取出什么东西对准了我。
^chara02,file0:none






^music01,file:none
^se01,file:SE142




％v_asa0717
【小仓朝日】
「诶……哇！」
^effect,motion:墶梙傟
^face,file:朝日/ASA_F_0_0_17





　被喷了什么东西。由于太过突然，以至于我花了一点时间才理解发生了什么事。那时香味已经顺着鼻孔直达脑中。
^chara03,file4:0_,file5:07





　虽然是第一次闻到的香味，不过与烂大街的那种完全不同，一下就能感觉到其中的典雅品味。这是玫瑰香水……？





％v_ufj0306
【尤希尔】
「知道我的老家日内瓦被称呼为『香水之都』吧？」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:00
^music01,file:BGM03




％v_asa0718
【小仓朝日】
「香水吗……啊，是，知道」
^face,file:朝日/ASA_F_0_0_01





　在日内瓦，应该有哥哥大人管理的贸易公司的分店，里面经营的商品中就有香水。





％v_ufj0307
【尤希尔】
「说到拥有历史的香水之城，就先要说法国东南部的格拉斯。从经济、交通、文化方面，其中心地正向日内瓦转移」
^chara02,file4:0_





％v_ufj0308
【尤希尔】
「当然在日内瓦建有宅邸的我们让梅尔家，对香水也非常重视的说。我们几个兄弟姐妹，自出生之后就会被给予独有的香水」
^chara02,file5:04
^se01,file:none




％v_asa0719
【小仓朝日】
「独有的香水……哇啊，这很棒呢」
^face,file:朝日/ASA_F_0_0_07





％v_ufj0309
【尤希尔】
「哦呵呵呵，很好。我的香水是高贵的玫瑰，是在让梅尔家的玫瑰园里，专门为我培育出来的品种，委托给历史悠久的品牌厂商制作而成的哦」
^chara02,file4:1_





％v_ufj0310
【尤希尔】
「我想你也已经注意到了，现在喷在朝日身上的就是我独有的香水的哦。也就是说，我赐予了你我的香味」
^chara02,file5:00




％v_asa0720
【小仓朝日】
「尤希尔大人的香味？」
^face,file:朝日/ASA_F_0_0_16





　把脸凑近手腕。身体上被喷上的这香味，至少一天之内是不会消失的吧。





％v_ufj0311
【尤希尔】
「朝日，如果你也是生活在贵族社会的人的话，应该很清楚自己的身体散发着我的香味，意味着什么吧？」
^chara02,file4:0_





％v_lun0459
【樱小路露娜】
「唔」
^chara03,file5:08




％v_asa0721
【小仓朝日】
「那、那个……露娜大人，非常抱歉」
^face,file:朝日/ASA_F_0_0_04





　如尤希尔大人所言，只要我的立场仍是佣人，现在闻到我身上香味的人，不管是谁，都会认为我不是露娜大人的女仆而是尤希尔大人的女仆。





^sentence,fade:cut
^chara02,file4:1_,file5:04





^sentence,wait:click:200
^chara02,motion:桴偔,speed:200





％v_ufj0312
【尤希尔】
「哦呵呵呵呵！虽然说只有一天，我把露娜的女仆变成了自己的东西了！心情大好的说啊！」
^chara02,motion:桴偔,speed:200





％v_lun0460
【樱小路露娜】
「尤希，我很讨厌自己的东西被别人抢走」
^chara03,file4:2_





％v_ufj0313
【尤希尔】
「哎呀，这种事大家不都一样吗？还是说，有那种自己的东西被别人拿走还会很高兴的人的说吗？真是如同圣人一般的人啊，真想见一见的说」
^chara02,file5:02





％v_lun0461
【樱小路露娜】
「把朝日还我」
^chara03,file5:05





％v_ufj0314
【尤希尔】
「啊啊……终于盼到了露娜说这种话的日子。『我拒绝』，哦呵呵呵！」
^chara02,file5:09





％v_lun0462
【樱小路露娜】
「唔唔，我被那愉快的模特所迷惑，让这种有着愉快笑法的女人抢走了自家的女仆……作为主人这是一辈子的过错。抱歉了朝日」
^chara03,file4:0_,file5:06
^se01,file:SE315










％v_asa0722
【小仓朝日】
「没有这回事！露娜大人，请不要为了我而道歉。就算身体被摆布，也并不代表连内心也染上了玫瑰的香味。到了明天，我一定会回到露娜大人的身边」
^face,file:朝日/ASA_F_0_0_10





％v_lun0463
【樱小路露娜】
「服侍这种搞笑系的瑞士人，想必很屈辱吧。让你有了不好的回忆真抱歉……我是个没用的主人」
^chara03,file5:08





^chara02,motion:傇傞傇傞塱媣,file5:04
^se01,file:none





％v_ufj0315
【尤希尔】
「哦呵呵呵！随你们怎么的说。即使这样也无法动摇我得到了朝日的这个事实。啊心情舒畅！终于让露娜说出鱼粉了哇！」





^chara02,motion:0





％v_lun0464
【樱小路露娜】
「如果这么说就能还回朝日的话，虽然很不甘心但也没办法……鱼，鱼粉――」
^chara03,file4:2_,file5:05





^chara03,file2:M_




％v_asa0723
【小仓朝日】
「露娜大人，不可以！您作为樱小路家的千金，不能为了我这种人说出鱼粉这种词！我所侍奉的露娜大人，绝不会让他人看到其软弱之处！」
^chara03,motion:傉傞傉傞,speed:300
^face,file:朝日/ASA_F_0_0_10
^se01,file:SE108





％v_ufj0316
【尤希尔】
「你说了我也没打算还你哦。那么，朝日，就由你来担任我的模特哦。还有露娜，直到这次课题结束，下周开始朝日还继续借我哦。哦呵呵呵」
^chara02,file4:0_




％v_asa0724
【小仓朝日】
「露娜大人……非常抱歉」
^face,file:朝日/ASA_F_0_0_04





％v_lun0465
【樱小路露娜】
「可恶！」
^chara03,motion:僕儍儞僾傾僂僩
^se01,file:SE314





^chara02,file2:M_





　我在尤希尔大人的手段下，无法反抗地成为了让梅尔家的一员。如果是在恋人面前被抢走的新娘的话，也许她能明白我现在的心情。
^chara02,x:640,time:300
^chara03,file0:none





　不想看到露娜大人那种表情……只是，但是……能因为我的事而感到不甘心，谢谢您露娜大人。





　请原谅我曾一度怀疑过您的爱仆之心。所以，这一定是老天爷给予我这没用的佣人的天罚。





　不对，我不是佣人！我现在的意识完全就是女仆！在恋人面前被抢走的新娘，那是谁？
^effect,motion:墶梙傟
^se01,file:SE811




％v_asa0725
【小仓朝日】
「话说回来尤希尔大人，上课时间已经过去不少了，差不多该开始画了，您觉得如何」
^face,file:朝日/ASA_F_0_0_00





％v_ufj0317
【尤希尔】
「哎呀是这样吗，现在不是玩的时候呢」
^chara02,file5:02





％v_miz0151
【花之宫瑞穗】
「那个，听说只要让朝日染上自己的香味就能得到她，我要把白梅香……诶，结束了？」
^face,file:花之宮瑞穂/MIZ_F_0_2_04





　没赶上机会的瑞穗大人一脸不甘心的表情。还有露娜大人好像相当后悔，咬牙切齿地盯着尤希尔大人。
^se01,file:none





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara02,show:false







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG13a
^chara02,file2:S_,file5:00,show:true











％v_ufj0318
【尤希尔】
「那么，就给你看看受过瑞士精英教育的我的素描」
^message,show:false




％v_asa0726
【小仓朝日】
「是。请多指教」
^face,file:朝日/ASA_F_0_0_00





　尤希尔大人与露娜大人不同，不会要求我摆出太过分的姿势。





　与露娜大人相同，尤希尔大人也是有天分的人，所以绘画也有相当的实力吧。稍微有点期待呢。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:02,show:false,x:440
^chara02,show:false







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG13a
^chara01,show:true
^chara02,show:true











％v_lun0466
【樱小路露娜】
「画得真差」





％v_ufj0319
【尤希尔】
「你很吵的说」
^chara02,file4:1_,file5:06





　不知为何，露娜大人放着自己的素描不顾，多次前来偷看尤希尔大人的素描簿。




％v_asa0727
【小仓朝日】
「怎么会，不可能会画的很差……呜哇」
^face,file:朝日/ASA_F_0_0_08





％v_ufj0320
【尤希尔】
「最后的悲鸣是怎么回事的说？」
^chara02,file5:05





　老实说，很微妙。明明是个能够把服装设计图画得很漂亮的人，要怎样才能画出这种无视人体平衡的微妙素描啊。这画风甚至可以作为新种类，拥有研究价值了。





％v_ufj0321
【尤希尔】
「朝日，为什么保持沉默的说？老实说出对我素描的感觉」




％v_asa0728
【小仓朝日】
「感觉不是挺好的吗」
^face,file:朝日/ASA_F_0_0_06





％v_ufj0322
【尤希尔】
「这种暧昧不清的回答是怎么回事！」
^chara01,file5:00
^chara02,file4:0_





　托尤希尔大人的福，我知道了描绘脑海中从零开始创造东西的能力，与描绘所看到的、写实绘画的能力是不同种类的东西。





^sentence,fade:cut
^chara01,file5:09





％v_lun0467
【樱小路露娜】
「哼，就凭这种程度还真敢说受过瑞士精英教育什么的啊？果然尤希没资格当朝日的主人，现在立刻把我家的女仆还给我」
^chara01,x:390,time:300





％v_ufj0323
【尤希尔】
「啊，无关人士能保持安静吗？我现在在和朝日说话的说」
^chara02,file5:09





％v_ufj0324
【尤希尔】
「那么朝日。既然你那么说了，我也有我的想法」
^chara01,file5:07
^chara02,file5:01




％v_asa0729
【小仓朝日】
「我只是夸奖了一下尤希尔大人的画，其它什么都没说」
^chara01,file4:0_,file5:06
^face,file:朝日/ASA_F_0_0_00





％v_ufj0325
【尤希尔】
「吵死了的说，你的眼神明显在说我画得很微妙。既然你都说到这种程度了，那么作为参考范本，朝日你画给我看看」
^chara01,file0:none
^chara02,file4:1_,file5:05




％v_asa0730
【小仓朝日】
「不管是这种程度还是那种程度，我真的什么都没说」
^face,file:朝日/ASA_F_0_0_04





％v_ufj0326
【尤希尔】
「闭嘴。我命令你画，你二话不说地画就好了的说。我来做模特什么的，这种机会可不多哦，哦呵呵呵！」
^chara02,file4:0_





　好像不管说什么都没用了。尤希尔大人决定在我眼前摆出身体弯曲的姿势，依她本人的话来说，好像是以维纳斯为蓝本来进行想象之后决定的姿势。
^chara02,file4:1_,file5:04
^se01,file:SE102





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara02,show:false







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG13a
^chara02,file2:M_,file4:0_,show:true
^se01,file:none











％v_ufj0327
【尤希尔】
「画得不错的说」





　在课程结束前5分钟，看了我的素描的尤希尔大人，一副心满意足的表情点着头。





％v_ufj0328
【尤希尔】
「让萨莎画的话，连镜子都不看就径直画起自己来了，太无趣的说。朝日素描的能力很高呢，我很中意哦」
^chara02,file4:1_,file5:00





％v_lun0468
【樱小路露娜】
「我看看……嗯，画得挺不错的嘛」
^chara01,file0:ルナ/,file1:LUN_,file2:M_,file3:0_,file4:2_,file5:02





^sentence,fade:cut
^chara02,file5:04





^sentence,wait:click:200
^chara02,motion:桴偔,speed:200





％v_ufj0329
【尤希尔】
「对吧？我那高贵的气质也表现得淋漓尽致哇，哦呵呵呵！」
^chara02,motion:桴偔,speed:200





　虽然并不擅长从零去创造某样东西，但绘画练习在过去经常做，素描也已经习以为常了。也就是说，我与尤希尔大人正好完全相反。





　这只是技术并不是创造，所以不是我所追求的能力。但是，现在能博得尤希尔大人的喜爱，真是太好了。





^sentence,fade:cut
^chara02,file5:01





％v_ufj0330
【尤希尔】
「朝日。女仆的话，不提交素描作业也是可以的吧？这个我收下也没关系的吧？」
^chara02,x:890,time:300




％v_asa0731
【小仓朝日】
「啊，是……如果尤希尔大人希望的话」
^face,file:朝日/ASA_F_0_0_00





％v_ufj0331
【尤希尔】
「嗯，我很中意。这段时间我会把它装饰在房间里的」
^chara02,file5:00





　能够得到如此的喜爱，我不由得也很开心呢。尤希尔大人的笑容非常天真烂漫。





^sentence,fade:cut
^chara02,file5:14





^sentence,wait:click:200
^chara02,x:1140,time:200,alpha:$00





^sentence,wait:click:200
^chara02,x:890,time:200,alpha:$FF





^sentence,wait:click:200
^chara02,x:690,time:200,alpha:$00





^chara02,x:890,time:200,alpha:$FF





％v_ufj0332
【尤希尔】
「好高兴的说，好高兴的说——」





　只不过是副素描就如此地开心……但是，因为她本身就非常漂亮，那像孩子一样开心笑着的表情就如同天使一般。





^sentence,fade:cut
^chara01,file5:09





^sentence,wait:click:100
^chara01,x:640,time:100





％v_lun0469
【樱小路露娜】
「是吗，就那么开心吗，让我来帮你添上胡子」
^chara01,motion:桴偔,x:640,speed:200





^sentence,fade:cut
^chara02,file4:0_,file5:05





％v_ufj0333
【尤希尔】
「你都做了些什么的说啊！」
^chara02,motion:傉傞傉傞,speed:200
^se01,file:SE810





　我画的天使被添上了胡子。被添上了海苔般的一小撮胡子，变得像男爵一样了。





％v_ufj0334
【尤希尔】
「啊啊……难得朝日给我画的……」
^chara02,file5:06




％v_asa0732
【小仓朝日】
「没、没关系，尤希尔大人。下周我为您重画一幅」
^face,file:朝日/ASA_F_0_0_08





^sentence,fade:cut
^chara01,file5:02





^sentence,wait:click:50
^chara01,x:515,ay:50,time:100





％v_lun0470
【樱小路露娜】
「这是抢夺我家女仆的惩罚。朝日，赶紧去冲个澡，把身上的香味洗掉」
^chara01,x:390,ay:0,time:200





　露娜大人不允许他人对自己的仆从出手。
^se01,file:none





　果然比起「我」来，「樱小路家的佣人」更重要。哪一天能以「朝日」的身份被重视就好了呢。





　不……想法完全变成佣人了。这可不行啊……
^music01,file:none
^se01,file:SE146





^message,show:false







^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞ー廲,rep0:bg/EC01
^se01,file:none






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none
^chara02,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
