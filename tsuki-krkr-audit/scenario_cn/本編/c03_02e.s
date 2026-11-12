@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"大家和凑！","3月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG04c","嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂／名波七愛／サーシャ"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end





^include,allset

















































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG04c
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:M_,file3:2_,file4:0_,file5:04













^music01,file:BGM02
^se01,file:SE1009





％v_min0126
【柳之濑凑】
「那么，再自我介绍一次！」
^sentence,wait:click:100





％v_min0127
【柳之濑凑】
「我是来自滋贺县的柳之濑凑！因为我父亲和露娜的父亲之间有过来往，所以我和露娜就成为了朋友！擅长的事情是搬东西！因为我家是开运输公司的！这里是笑点！」
^chara01,file2:L_
^se01,file:SE1009





％v_min0128
【柳之濑凑】
「希望进入服装设计界的原因是受了喜欢的人的影响！虽然开始学习服装设计仅仅一年左右，但是已经时髦到能用法语说出夹克衫这个词了！不过还不明白到底什么才算是针织衫！」
^chara01,file5:05
^se01,file:SE1009





％v_miz0062
【花之宫瑞穗】
「凑小姐好久不见了呢。父亲过生日的时候，非常感谢凑小姐与您的父亲一同莅临寒舍。」
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:2_,file4:1_,file5:04,show:false,x:890





^sentence,fade:cut
^chara01,file4:2_,file5:04
^chara04,file5:00





^sentence,wait:click:100
^chara01,x:440,ay:50,time:100





^sentence,wait:click:300
^chara01,x:240,ay:0,time:200





％v_miz0063
【花之宫瑞穗】
「那时只能和您打个招呼，并没有多少交谈，不过缘分还真是奇妙的东西啊，这以后的三年，我们又变成住在同一个屋檐下、去同一所学校上学的关系了。希望能与您好好相处」
^chara04,show:true





％v_min0129
【柳之濑凑】
「啊！那一次啊！非常感谢您邀请我们！顺便一提，我没办法像花之宫小姐一样那么流利地说出彬彬有礼的话来，如果偶尔有失礼的发言，能请您多见谅吗！」
^chara01,file2:S_,file5:05





％v_miz0064
【花之宫瑞穗】
「嗯嗯，当然了。而且，而且跟露娜比起来，大部分的事都算不上是失礼了」
^chara04,file4:0_,file5:04





％v_lun0232
【樱小路露娜】
「你的这个发言才更失礼吧。我只是不用敬语，而且面对瑞穗就会使用比较撒娇的语气。就算想要表现得大方、温柔，应该也是说不出口的」
^chara01,file5:04
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:2_,file4:0_,file5:00,x:1140
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:0_,file5:01





％v_lun0233
【樱小路露娜】
「我只会对对我无礼的女人，也就是这边的瑞士人说失礼的话。啊啊凑，给你介绍一下吧。这边的金发女是尤希尔，尤希尔·会炸毛·很快就投降」
^chara03,file4:2_,file5:02
^se01,file:none











％v_sbj0011
【萨莎】
「露娜大人？在替别人做自我介绍的时候，随便乱改我主人的名字让人有些为难呢。我的主人的名字是，尤希尔·很快就出手·拳打脚踢（注：后面两个词和尤希尔的名字结尾都是ル）」
^chara07,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:05,show:false





^sentence,fade:cut
^chara02,file5:05





％v_ufj0117
【尤希尔】
「是让梅尔的说啊！」
^chara02,motion:嬃偒,speed:200
^face,file:ユルシュール/UFJ_F_2_0_05






^effect,file:effect/effect01,motion:フラッシュ,speed:300
^se01,file:SE106





％v_sbj0012
【萨莎】
「一拳就揍飞！（注：这个词和让梅尔的结尾都是ル）」
^effect,file:effect/effect01,motion:怳摦,value0:300,value1:50,value2:50
^chara07,file5:19





％v_ufj0118
【尤希尔】
「我是欧洲名门让梅尔伯爵家的三女儿，尤希尔·弗洛·让梅尔的说。来自闻名天下的国际都市日内瓦」
^chara02,file5:00
^chara04,file5:02
^chara07,file0:none





^sentence,fade:cut
^chara01,file4:0_,file5:04





％v_min0130
【柳之濑凑】
「哇，日内瓦的话就是瑞士人了？在欧洲也是非常有名的地方呢。那里有很多联合国的机关之类的机构吧？而且还是伯爵家！好厉害！就像小说里的人物一样啊！」
^chara01,motion:桴偔,time:100
^se01,file:none











％v_ufj0119
【尤希尔】
「我喜欢你，好像能和凑小姐相处得很愉快的说呢。从今以后就要同住一个屋檐下了，您就算称呼我为尤希也没关系哦」
^chara02,file4:1_,file5:10





％v_lun0234
【樱小路露娜】
「明明刚才都还对凑抱有警惕心的，只是被称赞了一下态度就180度大转弯，尤希还真是单细胞得可爱啊。虽然看着挺好玩，我就不特意纠正了」
^chara03,file4:0_,file5:08





％v_lun0235
【樱小路露娜】
「不过凑好像产生了各种误会，就订正一下吧。首先很重要的是，瑞士并不承认贵族制度，而且瑞穗本家以前的爵位要比尤希更高」
^chara03,file5:02





％v_lun0236
【樱小路露娜】
「顺便一提，瑞士虽然建国于1291年，但实际上把瑞士联邦成立的1848年作为国家成立的时间也是可以的。也就是说这个国家并没有多么深厚的历史」
^chara01,file5:00
^chara03,file5:00





^sentence,fade:cut
^chara02,file5:05
^chara04,file5:04





％v_ufj0120
【尤希尔】
「已经忍不了了！萨莎，现在就去准备西红柿，我要把它砸在露娜脸上，让她看起来血流满面！」
^chara02,motion:桴偔,time:200





％v_min0131
【柳之濑凑】
「哎呀，不过我并不是很明白历史背景之类的东西啦，总觉得尤希一眼看上去就有贵族的气息，会认为她生来就是贵族也很自然啊！和我不一样，是真正的大小姐呢！」
^chara01,file5:04





^sentence,fade:cut
^chara02,file5:04





^sentence,wait:click:300
^chara02,motion:桴偔,time:200





％v_ufj0121
【尤希尔】
「心情实在是太好了！哦——呵呵呵！」
^chara02,motion:桴偔,time:200





％v_lun0237
【樱小路露娜】
「尤希，你这种单纯和笑法实在太有趣了，那么同学介绍就结束了，虽然我想接下来就轮到介绍各自的佣人了……」
^chara03,file5:03





％v_min0132
【柳之濑凑】
「嗯？拜托了，请继续」
^chara01,file5:00





％v_lun0238
【樱小路露娜】
「不，跟着我的女仆啊……朝日。从刚才开始就一直沉默，你在听我们说话吗」
^chara03,file5:08




％v_asa0315
【小仓朝日】
「是！？诶，那个、当当、当当然在听了？是什么事呢」
^chara02,file5:01
^face,file:朝日/ASA_F_5_0_15
^chara04,file5:00
^chara06,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:15,show:false
^se01,file:SE134






^sentence,fade:cut
^chara01,file2:L_,file4:2_,file5:04





％v_min0133
【柳之濑凑】
「不是完全没在听嘛！」
^effect,file:effect/effect01,motion:墶梙傟
^music01,file:none
^se01,file:SE107











　凑的吐槽虽然帮了大忙，不过露娜小姐却皱起眉头盯着我。
^chara01,file2:M_,file5:00
^chara03,file4:2_,file5:05
^music01,file:BGM10





　顺便，真的非常抱歉，之前我完全没有在听。大概从凑的自我介绍开始，就只有声音进入了耳朵，内容完全没留在脑袋里。





　因为凑她……中午见面时，虽然设法平安无事地结束了对话，明明还在思考着必须要在开学之前找到对策，结果没想到凑竟然是露娜小姐的熟人。





　该怎么办啊，我没有自信不露出马脚。如果大意地和她聊天的话，说不定我的真实身份就要暴露了。





％v_lun0239
【樱小路露娜】
「朝日。如果你只是一言不发还另当别论，从你坐到这里开始，为什么一直低着头啊」
^chara03,file5:08
^chara04,file5:01
^se01,file:none




％v_asa0316
【小仓朝日】
「我觉得直接看着客人的脸可能会很失礼」
^face,file:朝日/ASA_F_5_0_05
^chara06,file3:5_





％v_lun0240
【樱小路露娜】
「和尤希还有瑞穗相处的时候就很普通啊」
^chara03,file4:0_,file5:01





％v_min0134
【柳之濑凑】
「话说，看着我的脸完全没关系啊。因为我和朝日，在来到这个家之前就已经很要好了。是朋友啦朋友！」
^chara01,file4:0_,file5:04





％v_miz0065
【花之宫瑞穗】
「呵呵呵，我也是来到这个家之前就和她亲近起来了呢」
^chara04,file5:04





％v_lun0241
【樱小路露娜】
「虽然我觉得之前认识的话，就算不介绍也可以，不过实在不明白你为什么要用这种态度面对凑。如果之前就认识了，反倒应该更谈得来才对吧。朝日，你那种阴暗的态度要适可而止啊」
^chara03,file5:08




％v_asa0317
【小仓朝日】
「真、真是非常抱歉」
^face,file:朝日/ASA_F_5_0_04
^chara06,file5:04





　我很理解露娜大人说的话，但是没办法啊，因为和凑……和小时候共同生活了一年的人，在共同生活三年的期间，怎么可能不暴露真实身份啊。
^chara01,file5:00





　凑说过自己的目标是「变得有女孩味」，我还是她的初恋……而且，现在也还是她喜欢的对象。要是知道这个对象不仅是有点像女孩子，甚至还男扮女装，她会怎么想呢。





　啊啊啊，要露馅了要露馅了。露馅之后她会对我失望的，会讨厌我的。然后当然就不能再呆在这个家里了，我已经不知道该怎么办才好了啊。
^se01,file:SE157,loop:true





％v_min0135
【柳之濑凑】
「啊，话说露娜不知道吗？朝日的身体状况一直不好呢。和我见面的时候，好像也是贫血发作，曾经晕倒了一次哦」
^chara01,file5:02
^se01,file:none





％v_lun0242
【樱小路露娜】
「嗯，是这样吗。因为上午还很精神就没注意到。今天气温也比较高，可能也去了人多的地方，所以身体就不舒服了吗？」
^chara03,file5:07
^chara04,file4:1_,file5:07





　露娜大人的声音变温柔了，这个声音和她真实的声音很接近吧。不过因为我脸色不好并不是因为健康方面的理由，所以感觉像是在欺骗她一样，感觉非常有愧。





　但是现在为了隐瞒我是男人这件事……非常抱歉，我说谎了。




％v_asa0318
【小仓朝日】
「真是非常抱歉。因为听说有客人要来，又不能放弃自己的职责，所以就没告诉您」
^face,file:朝日/ASA_F_5_0_13
^chara06,file5:13





％v_lun0243
【樱小路露娜】
「是吗，不好意思让你勉强了。在强烈的阳光下步行的辛苦，我也很清楚的，抱歉呢」
^chara03,file5:06





　露娜大人实在太温柔了……所以我更加心疼了。非常抱歉对您说了谎，明天我会做一顿丰盛的饭菜作为补偿的。
^se01,file:SE124





％v_min0136
【柳之濑凑】
「朝日」
^chara01,file2:L_,file4:2_,file5:01
^se01,file:none






^chara01,file2:L_,time:300




％v_asa0319
【小仓朝日】
「啊」
^face,file:朝日/ASA_F_5_0_16
^chara06,file5:16
^se01,file:SE131





　正感谢露娜大人的时候，不知不觉凑已经凑到了离我很近的地方，正盯着我的脸看。






^se01,file:SE134





　诶，做什么……离我太近的话好像就要被拆穿真实身份了，很可怕啊？
^se01,file:none





％v_min0137
【柳之濑凑】
「眼神看起来还是很清醒的。不过，都晕倒一次了，不好好说出来的话不行哦？这是和姐姐的约定！」
^chara01,file5:00
^se01,file:SE108





　好像凑也很担心我的身体，这个青梅竹马还是一如既往地温柔啊。





^sentence,fade:cut
^chara04,file5:05





^sentence,wait:click:300
^chara03,motion:傉傞傉傞,time:200
^chara04,x:790,time:200
^se01,file:SE103





^sentence,fade:cut
^chara03,file5:07
^chara04,file4:2_





^sentence,wait:click:300
^chara02,motion:傉傞傉傞,time:200
^chara03,x:465,time:200
^chara04,x:990,pri:545,time:200
^se01,file:SE103





^sentence,fade:cut
^chara02,file5:07
^chara04,file4:0_,file5:04





^sentence,wait:click:200
^chara02,x:1240,time:200
^chara04,x:815,pri:555,time:200






^chara04,file2:L_





　然后为什么连瑞穗大人都凑到旁边来了啊。虽然好像是因为和我的亲密度很高，于是产生了与凑对抗的意识，不过我还是不明白为什么她会这么喜欢我。





　我是她在东京认识的第一个朋友，这应该是一件了不起的大事吧，不过高兴之余心情却很复杂，因为我是男人啊。











％v_lun0244
【樱小路露娜】
「已经向凑介绍过了，朝日你可以回房间了。而且明天也不要勉强自己，要把早上的身体状况报告给八千代。这是命令，懂了吗？」
^chara03,file5:01




％v_asa0320
【小仓朝日】
「是。我知道了」
^chara01,file2:S_,x:140
^face,file:朝日/ASA_F_5_0_03
^chara04,file2:S_,file5:01
^chara06,file5:03





^sentence,fade:cut
^chara02,file5:01





　露娜大人平时虽然很严厉，不过本质却非常温柔。就算这只是「不良少年在雨天紧紧抱住流浪狗看起来也很温柔法则」的作用，如果是露娜大人的话，我被骗了也无所谓。
^chara02,x:1140,time:300
^se01,file:none





^sentence,fade:cut
^chara01,file5:07





％v_min0138
【柳之濑凑】
「啊，稍等一下」
^effect,file:effect/effect01,motion:墶徴寕
^se01,file:SE108





　不过在我站起来要回房间的时候，凑拉住了我衣服的下摆。





％v_min0139
【柳之濑凑】
「在朝日回房间之前，我想介绍一下我家的女仆。考虑到你的身体状况，会很快结束的」
^chara01,file5:04





　啊，这么说来。从刚才开始，在凑的旁边就有一位安静的女仆小姐侍候着。难得的介绍机会却因为我的身体原因计划被打乱了，我对她也稍微有些歉意。
^chara01,file0:none













^sentence,fade:cut
^chara01,file0:名波七愛/,file1:NAN_,file2:S_,file3:1_,file4:0_,file5:08,show:false,x:15,time:0





％v_nan0001
【名波七爱＠凑的女仆】
「别挑在我家大小姐要来的这天身体不舒服啊，保持身体健康也是你的工作吧。托你的福，我这不是也必须把之前想好的问候语缩短了吗。啊——真是的，麻烦死了。去死吧。死在狗屋里」
^message,fontsize:2:2
^chara01,file0:名波七愛/,file1:NAN_,file2:S_,file3:1_,file4:0_,file5:08,show:true,x:15
^music01,file:BGM22





　诶？
^message,fontsize:24:24
^se01,file:SE134





　刚才的是什么……虽然声音很小，但听起来好像是对我的批评啊……




％v_asa0321
【小仓朝日】
「那、那个。还没和您打过招呼。我是服侍露娜大人的小仓朝日。请多关照」
^face,file:朝日/ASA_F_5_0_06
^chara06,file5:06





^sentence,fade:cut
^chara01,file5:02





％v_nan0002
【名波七爱＠凑的女仆】
「小仓朝日……？呃，小仓朝日就是，和凑大小姐亲近过头的……」
^message,fontsize:19:19
^chara01,x:90,time:100




％v_asa0322
【小仓朝日】
「对……啊？」
^message,fontsize:24:24
^chara02,file5:02
^chara03,file5:02
^face,file:朝日/ASA_F_5_0_07
^chara04,file4:1_,file5:02
^chara06,file5:07





％v_nan0003
【名波七爱＠凑的女仆】
「趁我在酒店做准备的期间，竟然瞄准凑大人独自一人的机会，想要取而代之吗……因为她回来之后就一直念叨着『朝日』这个名字，感觉太糟糕了……连明天早上的朝日都变得讨厌了……」
^message,fontsize:19:19
^chara01,file5:04







^message,fontsize:24:24





％v_min0140
【柳之濑凑】
「七、七爱？虽然听得不是很清楚，不过不要说失礼的话啊？如果你对朝日说失礼的话，我就生气了哦！」
^chara01,file5:01
^chara03,file5:04
^chara05,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:1_,file5:03,show:false,x:290
^se01,file:none





％v_nan0004
【名波七爱】
「…………」
^chara01,file5:03





　虽然我能听得见，不过她似乎为了让凑听不见而调整了音量和脸的朝向……





％v_min0141
【柳之濑凑】
「不好意思各位。这孩子一直都很认真地照顾着我，不过声音有点小，还有嘴巴比较坏，算是白璧微瑕啦。啊哈、啊哈哈——」
^chara05,file4:0_,show:true





^sentence,fade:cut
^chara06,file5:08




％v_asa0323
【小仓朝日】
「不，我不在意的」
^chara02,x:1140,time:300
^chara03,x:640,time:300
^face,file:朝日/ASA_F_5_0_08
^chara04,x:890,time:300
^chara05,x:390,time:300





％v_nan0005
【名波七爱＠七爱】
「七爱也不想被你在意」
^message,fontsize:19:19
^chara01,file5:02






^se01,file:SE811




％v_asa0324
【小仓朝日】
「诶诶！？」
^message,fontsize:24:24
^chara06,file5:15











【七爱】
「…………」
^chara01,file5:03





　这、这人怎么回事啊？为什么这么讨厌我啊？还是说憎恶？我被憎恨了！？





^sentence,fade:cut
^chara01,file5:06





％v_nan0006
【名波七爱】
「各位，初次见面。我是柳之濑家的女仆名波七爱……这次由于我因阑尾炎而住院，延误了大小姐的行程，打乱了大家的预定，非常抱歉……」
^chara01,x:140,time:300





％v_nan0007
【名波七爱】
「本来，因为我的原因打乱了凑大小姐的预定实在是罪该万死，不过一想这以后的三年里，我还担负着要照顾凑大小姐的使命，我就注意到自己还有必须要做的事情……『我想，还是要活下去』」
^chara01,file5:02











％v_nan0008
【名波七爱】
「我的兴趣是猎取人头，武器是板斧，喜欢做的事是远距离暗杀……最喜欢的是三岛……三岛由纪夫」
^chara01,file5:06





　啊……刚才那句「我想，还是要活下去」，就是出自三岛由纪夫的「金阁寺」那篇文章啊。











^sentence,fade:cut
^chara01,file5:05





％v_nan0009
【名波七爱】
「讨厌的东西是大藏游星。只有那个男人，七爱绝不原谅……然后从今天开始也讨厌小仓朝日了」
^message,fontsize:19:19
^chara01,x:15,time:100










　被讨厌了！
^message,fontsize:24:24
^chara05,file4:1_
^chara07,file0:emotions/,file1:？,x:240,y:640,rotz:90
^se01,file:SE812





^sentence,fade:cut
^chara01,file5:03
^chara07,file0:none




％v_nan0010
【名波七爱】
「七爱不会死的，直到杀了那家伙……请多指教」
^message,fontsize:19:19
^chara01,x:140,time:100



％v_asa0325
【小仓朝日】
「为为、为什么游星少爷和我会被七爱小姐讨厌到这种程度呢，完全不能理解啊」
^message,fontsize:24:24
^face,file:朝日/ASA_F_5_0_04
^chara06,file5:04





％v_nan0011
【名波七爱】
「七爱绝不原谅会伤害凑大小姐的人……七爱喜欢大小姐。因为我是只为了大小姐才活着的……所以绝不原谅那个大小姐一直把名字挂在嘴边的大藏游星……还有今天，一直听大小姐念叨小仓朝日这个名字」
^chara01,file5:00




％v_asa0326
【小仓朝日】
「凑大人，请您救救我……」
^face,file:朝日/ASA_F_5_0_14
^chara06,file5:14
^se01,file:SE826





^sentence,fade:cut
^chara05,file4:0_,file5:05





％v_min0142
【柳之濑凑】
「喂，七爱！你要是对朝日做了什么的话我就生气了哦！」
^chara05,motion:桴偔,time:100





^sentence,fade:cut
^chara03,file5:09





^sentence,wait:click:200
^chara03,x:490,time:200





^sentence,fade:cut
^chara03,pri:560





％v_lun0245
【樱小路露娜】
「不，七爱，我原谅你。你想做什么就做什么吧，我还想看到更多朝日困扰的表情」
^chara03,x:640,time:200











　露娜大人好过分！
^chara05,file4:2_,file5:03
^se01,file:SE809





％v_nan0012
【名波七爱】
「露娜大人，非常感谢您，我绝不会忘记您的恩情的……我已经决定了，绝不违抗露娜大人。每天需要舔您的靴子几次呢」
^chara01,file5:07











　而且完全掌握了不能违抗拥有绝对权力的人这个要点啊！
^se01,file:SE810
^message,fontsize:24:24





％v_lun0246
【樱小路露娜】
「你可以随便给朝日添乱的……不过，今天朝日身体不太舒服所以就不要出手了。这样吧，要是想给她找麻烦的话还是等到开学之后吧。不过就算那时也不许你伤害她的身体。还有你不用舔我的鞋」
^chara03,file5:02





％v_nan0013
【名波七爱】
「我知道了。我会和遵从凑大小姐的命令一样，服从露娜大人的话的……」
^chara01,file5:01





^sentence,fade:cut
^chara02,file5:04





^sentence,wait:click:200
^chara02,x:1290,time:200





^sentence,fade:cut
^chara02,pri:557





％v_ufj0122
【尤希尔】
「哦呵呵呵！那么也请你服从我说的话吧！」
^chara02,x:1140





％v_nan0014
【名波七爱】
「你很吵啊瑞士人，把全身的血都拿去献血吧」
^chara01,file5:04






^sentence,fade:cut
^chara02,file5:07





％v_ufj0123
【尤希尔】
「的说！？」
^message,fontsize:29:29
^chara02,motion:傉傞傉傞,time:100
^se01,file:SE811





　啊啊……名波小姐是按照露娜大人≧湊≧瑞穗大人＞＞＞尤希尔大人这样划分等级的。
^message,fontsize:24:24
^chara02,file5:06











％v_lun0247
【樱小路露娜】
「那么七爱，不好意思，麻烦你送朝日回房间」
^chara03,file5:09




％v_asa0327
【小仓朝日】
「露娜大人！？饶了我吧，我会被杀的！」
^face,file:朝日/ASA_F_5_0_15
^chara06,file5:15
^se01,file:SE812





％v_nan0015
【名波七爱】
「没关系，因为还不能出手……我会遵守休战的命令的。虽然心情很不好，不过为了大小姐……」
^chara01,file5:00
^chara04,file4:0_,file5:01
^chara05,file5:01





％v_nan0016
【名波七爱】
「来，扶住我的肩吧。没关系，不要害怕……暂时还不会做什么的……『暂时』『暂时』『暂时』」
^chara01,file2:L_,file5:02,x:30




％v_asa0328
【小仓朝日】
「露、露娜大人，露娜大人啊啊啊啊！」
^effect,file:effect/effect01,motion:廲梙傟
^chara01,file0:none
^face,file:朝日/ASA_F_5_0_10
^se02,file:SE221
^se01,file:SE020





　不过露娜大人只是露出恍惚的表情看着我悲痛欲绝的脸，并没有向我伸出援手。消沉。
^chara01,file0:名波七愛/,file1:NAN_,file2:L_,file3:1_,file4:0_,file5:01,show:false,x:640
^chara03,file5:04





^message,show:false







^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー栭_廲
^bg01,file:bg/BG06c
^chara01,file0:名波七愛/,file1:NAN_,file2:L_,file3:1_,file4:0_,file5:01,show:true
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^chara05,file0:none
^music01,file:none
^se01,file:none
^se02,file:none










％v_asa0329
【小仓朝日】
「那个，可以的话我也想和七爱小姐交个朋友……」
^message,show:true
^face,file:朝日/ASA_F_5_0_05
^chara06,file5:05
^music01,file:BGM11













％v_nan0017
【名波七爱】
「吵死了，别和我说话，母猪，反正横竖是个被男人插入就会唔唔地叫出声来的贱女人。如果敢把凑大小姐介绍给坏男人的话就宰了你。不能光宰了你，还要碎尸万段，把你剁成碎末」
^message,fontsize:2:2
^chara01,file5:08





　虽然声音很小，但是这次因为离得很近，就能很清楚地听见她在说什么……呜呜，我不会变成贱女人的。因为我是男人。
^message,fontsize:24:24





％v_nan0018
【名波七爱】
「房间在哪里？」
^chara01,file5:02




％v_asa0330
【小仓朝日】
「一楼的南侧……不好意思，在最远的地方」
^face,file:朝日/ASA_F_5_0_13
^chara06,file5:13





％v_nan0019
【名波七爱】
「啊啊好重……不过我也不是喜欢才做的。只是因为被吩咐了才无奈为之而已……但是感觉还不错，再道个歉来听听……」
^chara01,file5:06,show:true





^sentence,fade:rule:300:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^se01,file:SE234







^sentence,fade:rule:300:wipe_01:$00
^bg01,file:bg/BG07c











％v_asa0331
【小仓朝日】
「噗！」
^message,show:false
^effect,file:effect/effect01,motion:廲梙傟
^se02,file:SE208





％v_nan0020
【名波七爱】
「嗯……本来还以为会发出更可爱的声音的，比想象中没品啊。像这样不故意装出可爱女孩的样子，倒是不讨厌」
^chara01,file2:S_,file5:03,show:true





　歪打正着。平时一直都想要小心掩饰的男声，在名波小姐这里好像反倒给了她好印象。





　就从这里攻略试试看好了。与其一直这样继续沉默着被她讨厌，多少还是努力让自己的印象分从负数变成零吧。




％v_asa0332
【小仓朝日】
「那、那个」
^face,file:朝日/ASA_F_5_0_08
^chara06,file5:08
^se01,file:none





％v_nan0021
【名波七爱】
「啊，忘记说了，你要是敢碰凑大小姐一根指头的话，我的心有多痛，就会欺负你多少次……对了，为了让你更容易理解我的心痛，就按照同样的力度、同样的时间，用力揪住你的胸部好了……」
^chara01,file5:02




％v_asa0333
【小仓朝日】
「在明显不是故意的情况下请您原谅我」
^face,file:朝日/ASA_F_5_0_14
^chara06,file5:14





％v_nan0022
【名波七爱】
「不是恋爱的情况下？嗯……如果其中没有爱的话就原谅你吧……（注：“恋爱”和“故意”发音相近）」
^chara01,file5:04





　向名波小姐恳求原谅之后，她朝我投来轻蔑的目光，就这样离开了房间。我被她扔在床上，目睹了这一切。
^chara01,file0:none
^se01,file:SE235
^se02,file:none




％v_asa0334
【小仓朝日】
「呃……」
^face,file:朝日/ASA_F_5_0_03
^chara06,file5:03





　好累啊。





　啊啊，不过。虽然名波小姐的性格让我有些惊讶，不过她之所以会对我产生误解，其中应该也是有我做得不好的原因吧。





　而且如果和她变成敌对关系的话，凑说不定会伤心的。就算被人憎恨着监视着，吵起来也只会让我自己吃亏，所以还是不要和她产生争执比较好。





　对，现在的话，包括名波小姐在内都还没有看穿我的性别，而且还有里想奈为我做援护，白天应该一直掩藏得很好吧。





　对，还不要紧。凑所知道的我还是小时候那副样子，还有堂兄妹的设定加持，她肯定完全不会把我当作大藏游星的。
^se01,file:none





　对，不会把我当成男人的……





　我为什么会对这种事感到高兴啊……作为男人，反倒应该对自己完全没被怀疑这一点进行反省才对……不，如果去想这种事的话说不定真的就要露馅了，还是把这种想法封印起来吧。





　从今以后，必须要为了让自己看起来更像女孩子而加倍努力了。





　呼。到毕业都要以女性的身份度过，三年后要恢复原本性别生活的那一天到来的时候……我能好好做出男孩子应有的举止吗，有点担心啊。





　而且恢复性别之后，还能和露娜大人还有凑像现在一样亲密地交谈吗……
^sentence,fade:rule:300:wipe_10
^bg02,file:bg/BG_bl
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:2_,file5:01,x:390
^chara05,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:1_,file5:01,x:890





　虽然才过了不到一个月，露娜大人也好，许久未见的凑也好，都是些对我很温柔，让我很开心的人。这种温暖，是我在迄今以来的生活中从未体验过的东西。





　我说不定已经开始喜欢现在的生活了。
^sentence,fade:rule:300:wipe_09
^bg02,file:none
^chara02,file0:none
^chara05,file0:none




％v_asa0335
【小仓朝日】
「喜欢……」
^face,file:朝日/ASA_F_5_0_01
^chara06,file5:01
^se01,file:SE134





　想起了喜、喜欢这个单词。这么说起来凑是喜欢我的。





　但是必须要把这一点忘掉。现在就算恢复男性的身份，从感情上也无法对凑作出回应，她本人应该也还不想让我知道这件事。







^se01,file:SE227





％v_min0143
【柳之濑凑】
「朝日——」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:00,show:false






^se02,file:SE134





　哇啊啊啊啊！
^effect,file:effect/effect01,motion:墶梙傟





　正在考虑凑的事情时本人就过来了，心脏猛地一颤。




％v_asa0336
【小仓朝日】
「是，有什么事吗……门开着」
^face,file:朝日/ASA_F_5_0_05
^chara06,file5:05







^se01,file:SE245





％v_min0144
【柳之濑凑】
「真的？那么我就打扰啦——」
^chara01,file5:04,show:true





　凑一如既往笑容满面地走进房间，不过脸上的表情却稍微混杂了一些担心的神色。
^se02,file:none





％v_min0145
【柳之濑凑】
「不好意思，我家的女仆好像说了一些很过分的话。因为她的声音一直都很小，所以听不太清楚……不过她其实不是个坏人哦。请原谅她」
^chara01,file4:2_,file5:03





　确实如此，她一定是在担心凑所以才会有那样的言行吧。





％v_min0146
【柳之濑凑】
「哎呀，脸色变好了！是因为躺了一会吗？身体看上去比起刚才舒服多了呢」
^chara01,file5:04




％v_asa0337
【小仓朝日】
「诶？啊，是、是这样的。嗯，舒服多了」
^face,file:朝日/ASA_F_5_0_16
^chara06,file5:16






^se01,file:none





　凑坐到床边，看着我露出了笑容，脸离我意外地近。
^chara01,file2:M_,file4:2_





％v_min0147
【柳之濑凑】
「喂，朝日」
^chara01,file5:00




％v_asa0338
【小仓朝日】
「是」
^face,file:朝日/ASA_F_5_0_01
^chara06,file5:01





％v_min0148
【柳之濑凑】
「和朝日说话的时候，时不时就会觉得像是在和以前的小游说话一样呢」
^chara01,file5:04





　嗯，因为就是本人啊，答案正确。





％v_min0149
【柳之濑凑】
「我总是把他折腾得团团转……啊，不是指物理上那种啦。嗯，无论是说任性话的时候也好，对他做蠢事的时候也好，小游总会露出有些困扰的表情笑笑，不过还是会陪着我……」
^chara01,file5:02





％v_min0150a
【柳之濑凑】
「虽然以为他一直都是跟在我身后，在我打破花瓶的时候，都是他拉着我的手两个人一起去道歉的，有时他也会让我看到令人惊讶的男子汉一面呢」
^chara01,file5:00





　男子汉……是这样吗。虽然我没办法——想起来。





％v_min0151
【柳之濑凑】
「虽然被人说『可爱』的时候会很不爽，不过其实我自己的内心深处还是有想要『让男孩子把我当做女孩子对待』的想法吧」
^chara01,file5:04
^chara03,file0:大蔵りそな/,file1:RES_,file2:S_,file3:0_,file4:0_,file5:01,show:false,x:$c_right





^sentence,fade:anime:300:傾僯儊ー僔儑儞/3DTile
^bg02,file:bg/BG28a,imgfilter:mono
^chara01,show:false
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:10,x:$c_left,imgfilter:mono
^chara03,file0:大蔵りそな/,file1:RES_,file2:S_,file3:0_,file4:0_,file5:01,show:true,x:$c_right,imgfilter:mono





　可爱……这么说起来，白天在咖啡厅聊天的时候，她好像提到了我当时确实这么说过。我自己嘛，那个，虽然很不好意思，已经记不太清楚那时所说的话了。





％v_min0152
【柳之濑凑】
「虽然那时我一边叫着『才不可爱呢！』一边敲了小游的脑袋，不过下一次绝对不会再做那种事了。我想要回答小游『谢谢你，我就是为了小游才努力这么做的』」
^sentence,fade:anime:300:傾僯儊ー僔儑儞/3DTile
^bg02,file:none
^chara01,file5:00,show:true
^chara02,file0:none
^chara03,file0:none





％v_min0153
【柳之濑凑】
「为了这个目的，就必须要让自己看起来能让小游再对我说一次『很可爱』了呢……啊哈哈，别看我这样，我也是努力过的呢。我想变成能让小游自然地感觉很可爱的女孩子」
^chara01,file4:0_




％v_asa0339
【小仓朝日】
「我想这应该没问题。现在的凑大人的话，一定没问题」
^face,file:朝日/ASA_F_5_0_00
^chara06,file5:00





　因为刚见面还没认出凑的时候，我对她的印象就是「有女孩味而且很可爱」了。





％v_min0154
【柳之濑凑】
「啊哈，谢谢你。总觉得被依稀有些像小游的朝日这么说了之后，就涌出自信了呢」
^chara01,file5:03





^sentence,fade:cut
^chara01,file4:1_





％v_min0155
【柳之濑凑】
「哎呀不好意思！明明是因为担心你的身体才来的，结果说的都是我自己的恋爱故事。因为朝日是小游的表妹，所以听到这些事也很困扰吧」
^chara01,motion:桴偔,speed:200




％v_asa0340
【小仓朝日】
「没有这种事啊。如果觉得我可以的话，什么时候都可以过来聊——」
^face,file:朝日/ASA_F_5_0_06
^chara06,file5:06





　诶，她过来聊天真的好吗？毕竟她没发现我是谁，应该不能对我本人谈对我的心意吧？





　不过在我得出答案之前，凑脸上已经露出了仿佛绽放的鲜花一般明媚的笑容。





％v_min0156
【柳之濑凑】
「谢谢你！那就恭敬不如从命，我以后也会时常过来玩的，要好好相处哦！」
^chara01,file4:0_,file5:04





　而且多接触的话，被拆穿性别的概率也会变高……虽然意识到了这些，不过为时已晚。至少留个「如果手头没有工作的话再来陪您」这种程度的余地就好了。




％v_asa0341
【小仓朝日】
「好、好的。这三年里请多关照了。我会作为樱小路家的女仆全心全意服侍您的」
^face,file:朝日/ASA_F_5_0_08
^chara06,file5:08





％v_min0157
【柳之濑凑】
「又来了，不要这样啊！不过如果说你在意周围人的眼光的话，偶尔我们就两个人单独去哪里玩吧！两人独处的话就跟小姐和佣人什么的没关系啦！」
^chara01,file5:03





　凑嚯地站了起来。她好像并不是来聊天，而只是因为担心我的身体，才过来看看情况的。
^chara01,file2:S_,file5:00





％v_min0158
【柳之濑凑】
「那么我就回大家那里了，朝日不可以睡得太晚哦？」
^chara01,file4:2_




％v_asa0342
【小仓朝日】
「好的，晚安」
^face,file:朝日/ASA_F_5_0_06
^chara06,file5:06





％v_min0159
【柳之濑凑】
「嗯，晚安」
^chara01,file5:04





　最后，凑隔着被子轻轻地拍了下我的身体。






^chara01,file0:none





　凑真是温柔啊……她那种单纯一点都没变，我以前也很喜欢凑的这种性格。
^chara04,file0:名波七愛/,file1:NAN_,file2:S_,file3:1_,file4:0_,file5:08,show:false,x:1600,time:100





　虽然还对她隐瞒着性别，不过应该也能成为好朋友吧……嗯？门开了一个小缝？
^chara04,file0:名波七愛/,file1:NAN_,file2:S_,file3:1_,file4:0_,file5:08,show:true,time:100








^music01,file:none





％v_nan0023
【名波七爱】
「我应该说过不准碰大小姐了吧，为什么突然无视别人说的话啊，那个笨蛋，你是虫子吗？因为是虫子所以才会无视别人的话吗？这样的话还真是个让人作呕的笑话啊，直接把你当成虫子干掉好了。（注：“虫子”和“无视”发音接近，所以是个谐音笑话）」
^message,fontsize:4:4
^chara04,x:1300,time:100











％v_nan0024
【名波七爱】
「你这家伙明明比我过去见过的女人都更可爱，不知为什么在某些地方又缺少女人味，就是这一点引诱了大小姐吗，这样一想七爱就好嫉妒好恨好害怕啊」





％v_nan0025
【名波七爱】
「『那是一边梦想着完美，一边不知休止地继续被下一种美、未知的美所唆使、诱惑』。因为好像和恋爱没有关系，所以这次先饶了你，不过没有下次了，七爱不会再原谅你了，下一次绝不原谅绝不原谅绝不原谅……」











％v_nan0026
【名波七爱】
「『探了探口袋，就摸到了小刀和用手帕包起来的○○○○○瓶』。七爱随时都能给你咔嚓一下。去死吧现充，我从出生开始就一直嫉恨着那种命中注定幸福的人。就是你啊啊啊啊啊——！呜哇啊——！」
^message,fontsize:7:7







^message,fontsize:24:24
^chara04,x:1600,time:100





　虽然门最后关上了，不过这之后也能听到充满恨意的声音从外面传来。非常对不起，请原谅我，我在门前无数次无数次地道歉着。
^se01,file:SE246





^message,show:false






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞ー廲,rep0:bg/EC02
^face,file:none
^se01,file:none






^sentence,fade:catch
^bg04,file:none,rep0:none
^bg01,file:none
^chara04,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
