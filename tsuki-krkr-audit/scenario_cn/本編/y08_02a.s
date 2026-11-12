@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"父亲病危 速归","8月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG12a","柳ヶ瀬湊／嶗彫楬ルナ／ユルシュール／サーシャ／名波七愛"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset






































































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG12a,y:600





　八月中旬，终于到了酷暑难耐的时候。
^se01,file:SE765





　大部分同学正在国内外的避暑圣地享受着优雅的假期。





　我们──通称「朝日班」，为了菲利展，每天都在樱公馆和学校里集合。





^sentence,fade:rule:500:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh,y:$centery






^sentence,fade:rule:500:wipe_09:$00
^message,show:true
^bg01,file:bg/BG18a
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:06,x:$c_right
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:2_,file5:01,x:$c_left
^music01,file:BGM50
^se01,file:none,vol:0,time:2000






％v_ufj6419
【尤希尔】
「啊啊真是，太夸张了，这个国家太闷热了。真怀念阿尔卑斯山的凉风的说啊」





　沙龙里的空调运转良好，因此温度应该刚刚好，但尤希尔大人似乎还不够满意。




％v_asa4286
【小仓朝日】
「是不是稍微再降低一下室内温度会比较好？」
^face,file:朝日/ASA_F_1_0_04





　虽说是真心话，但我不希望因此让露娜大人的身体受到伤害。





　偷偷看了眼主人的样子，结果和她的视线撞上了。





％v_lun6454
【樱小路露娜】
「这里并不是我的房间，不用管我，你决定就好」
^chara03,file4:0_





％v_lun6455
【樱小路露娜】
「……话虽如此，还是别管她了，朝日。这个女人只是想抱怨而已。温度调下去之后肯定又会说太冷了的」
^chara03,file5:05





％v_ufj6420
【尤希尔】
「你、你说什么！也就是想说，我尤希尔是油嘴滑舌的才女吗！？」
^chara01,file5:05





％v_lun6456
【樱小路露娜】
「没说没说啦」
^chara03,file5:03




％v_asa4287
【小仓朝日】
「尤希尔大人总是往好的方向生气呢」
^face,file:朝日/ASA_F_1_0_05





％v_sbj6023
【萨莎】
「不只是个天然呆？」
^chara01,file0:none
^chara02,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:03
^chara03,file0:none





　萨莎小姐歪着头苦笑着。





％v_sbj6024
【萨莎】
「正如露娜大小姐所说，我家的公主只是因为有点无聊，所以想和谁说说话而已」
^chara02,file5:05




％v_sbj6025
【萨莎】
「如果瑞穗大人或者凑大人在的话，可能聊天会更加平和一些」
^chara02,file5:00




％v_asa4288
【小仓朝日】
「当对方是露娜大人时，就变得话中带刺了」
^face,file:朝日/ASA_F_1_0_05




　实际上关系还不错，我和萨莎小姐暗地里偷笑着。
^chara02,file5:04





％v_sbj6026
【萨莎】
「瑞穗大小姐和北斗回老家探亲了，这种感觉暂时还会持续下去的吧」
^chara02,file5:00




％v_asa4289
【小仓朝日】
「是啊」
^face,file:朝日/ASA_F_1_0_04





　「班上的各位都在努力，我却在袖手旁观」，瑞穗大人觉得很过意不去，但她有花之宫的公务在身，没有办法。




％v_asa4290
【小仓朝日】
「尤希尔大人，真的不用回一次国吗？」
^face,file:朝日/ASA_F_1_0_00





　我可没有对那个家执着到患思乡病的程度，估计回答大致如此。





％v_sbj6027
【萨莎】
「我也服侍大小姐很长时间了，还是能区分大小姐是真心还是逞强的。这孩子现在是开心得不得了啊」
^chara02,file5:05




％v_asa4291
【小仓朝日】
「对樱公馆的生活吗？」
^face,file:朝日/ASA_F_1_0_01





％v_sbj6028
【萨莎】
「虽然这也是一个方面，不过比起这个，另一个则是服装的学习啊。我家主人看上去那个样子，实际可勤奋了」
^chara02,file5:03





　看上去是那个样子……这种说法，从贵族的仆从口中说出，确实有些没礼貌，但也是萨莎小姐为主人而自豪的体现吧。





　这样的主从关系也不错，我这么认为。





％v_sbj6029
【萨莎】
「咦？话说回来，瑞穗大小姐去了京都……凑大小姐呢？」
^chara02,file5:07




％v_asa4292
【小仓朝日】
「啊，这么说来，好慢啊」
^face,file:朝日/ASA_F_1_0_01





　萨莎小姐来之前，凑拿着调成振动状态的手机出去了。





％v_sbj6030
【萨莎】
「呵呵？是不是跟个男的在一直通话聊天啊？」
^chara02,file5:03



％v_asa4293
【小仓朝日】
「诶？怎么可能」
^face,file:朝日/ASA_F_0_0_15
^se01,file:SE134





　不知怎的，萨莎小姐的玩笑话令我无法释怀。





％v_sbj6031
【萨莎】
「没必要这么惊讶吧。那个孩子有喜欢的男人啊，一直通话也很正常啊」
^chara02,file5:07



％v_asa4294
【小仓朝日】
「诶诶」
^effect,motion:縦衝撃
^face,file:朝日/ASA_F_1_0_17





　不知怎么的，焦燥感向我袭来。




％v_asa4295
【小仓朝日】
「是，是谁啊，在和谁一直通话……」
^face,file:朝日/ASA_F_1_0_12





％v_sbj6032
【萨莎】
「凑大人思念的人，叫大苍还是游行？」
^chara02,file5:09




％v_asa4296
【小仓朝日】
「啊、啊啊……这样啊……」
^face,file:朝日/ASA_F_1_0_16





　就是我。





　不知怎么，我突然安下心来了。





％v_sbj6033
【萨莎】
「呼嗯——」
^chara02,file5:03







　萨莎小姐微笑地看着我的表情不断变化着。



　凑回来时，是在不久之后。
^chara01,file0:none
^chara02,file0:none







^music01,file:BGM02
^se01,file:SE233





％v_min6146
【柳之濑凑】
「呀——各位，长时间离席还真是歉抱歉抱！」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:04,x:$c_left
^chara02,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:06,x:$c_right





　说着老掉牙的流行词汇登场了。





％v_nan6038
【名波七爱】
「失礼了」
^chara02,file5:02





　名波小姐在三步远的后方微微低着头。





％v_ufj6421
【尤希尔】
「凑，好慢的说啊。因为你，我被露娜骂成是油嘴滑舌的才女了」
^face,file:ユルシュール/UFJ_F_1_0_05





％v_min6147
【柳之濑凑】
「歉抱歉抱！但这是在夸奖你哦！」
^chara01,file4:2_





％v_nan6039
【名波七爱】
「大小姐，关于刚才那件事情……」
^chara02,file5:03





％v_min6148
【柳之濑凑】
「好，继续做作业吧！打起精神来——！虽然我只是个打杂的！」
^chara01,motion:嬃偒,file4:2_,file5:04





　凑比平时还要格外的精神，那份精神反而显得苍白无力。





　是不是发生了什么事了呢，我这么想到。





％v_lun6457
【樱小路露娜】
「那么凑，不好意思，现在就有件事情──」
^face,file:ルナ/LUN_F_1_0_01





　露娜大人从纸堆中抽出了一张服装设计图。





％v_lun6458
【樱小路露娜】
「──把这个拿去给办公室的八千代看看，问问她有什么感想」
^face,file:ルナ/LUN_F_1_0_00





％v_nan6040
【名波七爱】
「恕我直言，露娜大人，这种杂事不需要劳烦凑大小姐。还请让七爱我来吧」
^chara02,file5:03





％v_lun6459
【樱小路露娜】
「不，就拜托凑。从八千代那直接听取评价，对于菲利亚的学生而言也是一次难得学习的机会」
^face,file:ルナ/LUN_F_1_0_00





％v_min6149
【柳之濑凑】
「OK——有什么快件就交给柳之濑运输吧！飞咯～！」
^chara01,file4:0_






^chara01,file0:none
^music01,file:none,time:2000
^se01,file:SE112





　凑说着老掉牙的话飞奔出了走廊。





　果然有些不太自然。





％v_lun6460
【樱小路露娜】
「那么」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:01





　这么觉得的似乎不只我一个。
^music01,file:BGM01





％v_lun6461
【樱小路露娜】
「七爱，有什么话想说就尽管说吧」
^chara01,file4:2_





％v_nan6041
【名波七爱】
「是，可是……」
^chara02,file5:06





％v_lun6462
【樱小路露娜】
「被凑封口了？」





％v_nan6042
【名波七爱】
「不，没有明确要求过」





％v_lun6463
【樱小路露娜】
「我不是那种会随意践踏他人尊严的闲人，总觉得你和凑似乎有什么难言之隐，让我很不爽。我无法集中精神啊」
^chara01,file5:05





　一如既往地用这种无礼的口吻询问着，善良的露娜大人。





％v_ufj6422
【尤希尔】
「说出来吧，七爱。我们是一起吃过蟋蟀的伙伴的说啊（注：本来应该是说抓蟋蟀，指一起长大的伙伴）」
^chara01,file0:サーシャ/,file1:SBJ_,file3:0_,file4:0_,file5:00
^chara02,file0:ユルシュール/,file1:UFJ_,file3:1_,file4:1_,file5:05





％v_sbj6034
【萨莎】
「如果说有什么的话，是打给凑大小姐的电话吧。谁打过来的？」
^chara01,file5:01





　名波小姐知道大家都在担心，略带犹豫地开了口。





％v_nan6043
【名波七爱】
「是柳之濑的夫人」
^chara01,file0:none
^chara02,file0:none
^chara03,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:03,x:$center





　柳之濑夫人，也就是凑的母亲了吧。





　曾与家主一起来过大藏家，和我也有一面之缘。两人从不装腔作势，是一对豁达开朗的夫妻。




％v_asa4297
【小仓朝日】
「然后呢，具体什么事情……」
^face,file:朝日/ASA_F_1_0_01





％v_nan6044
【名波七爱】
「丈夫似乎因为疲劳过度而倒下了」
^chara03,file5:06




％v_asa4298
【小仓朝日】
「呃」
^face,file:朝日/ASA_F_1_0_15





^sentence,fade:rule:500:wipe_07:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara03,file0:none





　名波小姐详细说明了事情的经过。
^sentence,fade:rule:500:wipe_07:$00
^bg01,file:bg/BG12a,y:720





　幸运的是没造成什么严重的后果，现在正躺在病床上接受入院检查。





　但是柳之濑运输的业绩萎靡不振，加上心力交瘁，看上去瘦了不少。





　最近经常说起女儿独自一人去大城市的话题。





^sentence,fade:rule:500:wipe_06:$00
^message,show:false
^bg01,file:bg/BG_wh,y:$centery





％v_sbj6035
【萨莎】
「该说是不幸中的万幸吧。现在是暑假，回家给他看看我精神的样子吧」
^sentence,fade:rule:500:wipe_06:$00
^bg01,file:bg/BG18a,y:$centery
^chara03,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:01





　萨莎罕见地说了些认真的建议，如同慈母一般。这个人将来应该会成为个好母亲（父亲？）的吧。





％v_nan6045
【名波七爱】
「但是大小姐在电话里说，暑假忙着准备展会，所以无法去探望」
^chara03,file0:名波七愛/,file1:NAN_,file5:02




％v_asa4299
【小仓朝日】
「这样啊」
^face,file:朝日/ASA_F_1_0_09





　确实，大家都曾发誓要竭尽全力。





％v_lun6464
【樱小路露娜】
「哼，明明是小孩子，装什么大人啊。凑回来的时候给她发出返乡探亲的劝告，怎么样？」
^face,file:ルナ/LUN_F_1_0_05





　露娜大人征求着班员们的许可，当然谁都没有异议。





％v_nan6046
【名波七爱】
「非常感谢，但其实事情不止这样……」
^chara03,file0:名波七愛/,file1:NAN_,file3:0_





　突然名波小姐朝向了我。





％v_nan6047
【名波七爱】
「小仓小姐，我有事相求」
^chara03,file5:05

％v_asa4300
【小仓朝日】
「诶？诶？我？」
^face,file:朝日/ASA_F_1_0_16








　单方面被称呼为怨敌数个月，这还是头一次见到对我的态度如此奇怪的名波小姐。不管是什么样的请求，我都答应了吧。





％v_nan6048
【名波七爱】
「我想和据说是你的亲戚的那个，大藏游星……先生取得联络」




％v_asa4301
【小仓朝日】
「不可能」
^face,file:朝日/ASA_F_1_0_09





　只有这个请求是不能答应的。





　虽然在思考前就回答了，为什么这时候突然会出现这个名字呢。





　正当我决定向她问询理由的时候，凑很有气势地打开了门。







^music01,file:BGM02
^se01,file:SE234





％v_min6150
【柳之濑凑】
「我回来了——！」
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:00,x:$c_right
^chara03,x:$c_left





％v_lun6465
【樱小路露娜】
「滚回去」
^face,file:ルナ/LUN_F_1_2_05











％v_min6151
【柳之濑凑】
「为什么！？」
^chara02,file4:1_,file5:07
^music01,file:none,time:0
^se01,file:SE137





　返乡探亲的劝告说得太过简短，变成了耍人般的话语了。




％v_asa4302
【小仓朝日】
「凑大小姐，还请你马上返乡探亲吧」
^face,file:朝日/ASA_F_1_0_09





％v_min6152
【柳之濑凑】
「诶？」
^chara02,file4:0_





％v_nan6049
【名波七爱】
「真是非常抱歉，实际上，刚才向大家报告了您父亲的情况」
^chara03,file5:06
^music01,file:BGM11





％v_min6153
【柳之濑凑】
「七爱……！」
^chara02,file5:05





％v_lun6466
【樱小路露娜】
「啊啊，不要怪她。七爱只是不能违抗我的命令罢了」
^face,file:ルナ/LUN_F_1_0_08











％v_nan6050
【名波七爱】
「不，这个[rb,过失,还请]让我用命偿还」
^chara03,file5:04





　名波小姐坐在地板上等待着介错（注：指在日本切腹仪式中为切腹自杀者斩首）
^chara03,motion:棊偪崬傒,file5:05





％v_ufj6423
【尤希尔】
「比起这件事情，凑！」
^chara02,file0:ユルシュール/,file1:UFJ_
^chara03,file0:サーシャ/,file1:SBJ_,file5:00





　用「那种事啊」这说法把眼前的情况无视掉了。





％v_ufj6424
【尤希尔】
「你已经误会大发了，有本天才尤希尔带领的优秀我班，仅仅一两个人缺席几天，根本不会有什么影响的」
^chara02,file4:1_





％v_sbj6036
【萨莎】
「对啊，凑大小姐。你不在的期间，我家的尤希尔大人会马不停蹄般作业的」
^chara03,file5:04





％v_ufj6425
【尤希尔】
「呃」
^chara02,file4:1_,file5:07





％v_sbj6037
【萨莎】
「呃」
^chara03,file5:07




％v_asa4303
【小仓朝日】
「这，应该是我会马不停蹄般地作业吧（注：因为是粗俗形容，只能做谦辞，萨莎用来说别人一般是不可以的）」
^face,file:朝日/ASA_F_1_0_05





％v_lun6467
【樱小路露娜】
「明白了吗，凑。明白了的话我就再说一次。回去」
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file4:1_,file5:03
^chara03,file0:ルナ/,file1:LUN_,file3:1_,file4:2_,file5:05





％v_min6154
【柳之濑凑】
「啊哈哈，谢谢大家了」
^chara02,file4:0_





％v_min6155
【柳之濑凑】
「但是，没关系的。他说只是入院检查而已。以团结作为卖点的朝日班，不能总是放我一个人的假啊」
^chara02,file5:04





％v_lun6468
【樱小路露娜】
「不只凑，瑞穗也返乡探亲了」
^chara03,file5:01





％v_lun6469
【樱小路露娜】
「啊啊，对啊。你拒绝返乡探亲，是把已经返乡探亲的瑞穗当成恶人了吗」
^chara03,file5:00





％v_min6156
【柳之濑凑】
「瑞、瑞穗是没办法啊，有正经事要去办的吧」
^chara02,file4:1_,file5:03





％v_lun6470
【樱小路露娜】
「如果这么说的话，你这个也是正经事」
^chara03,file5:01





％v_min6157
【柳之濑凑】
「啊，是吗」
^chara02,file5:01





％v_min6158
【柳之濑凑】
「……不不不、不对啊。瑞穗家是遵循从前的传统和当地的习俗什么的规定的啊」
^chara02,file4:0_,file5:03





％v_min6159
【柳之濑凑】
「但是，我的父亲，说白了只是想和女儿见一面而已啊」




％v_asa4304
【小仓朝日】
「凑大小姐」
^face,file:朝日/ASA_F_1_0_09




％v_asa4305
【小仓朝日】
「有想要见你的亲人在，是件非常幸福的事情。在还能尽孝的时候，请尽可能多为他们做点事吧」
^face,file:朝日/ASA_F_1_0_09





　我发自内心地说道。





％v_min6160
【柳之濑凑】
「嗯……是啊……」
^chara02,file5:06





％v_lun6470a
【樱小路露娜】
「如果还磨磨蹭蹭怕麻烦不想走的话，我可要把『凑在这根本没什么用』之类的无情的话说出口了。你想把我都变成恶人吗」
^chara03,file5:05
^face,file:ルナ/LUN_F_1_2_05





％v_min6162
【柳之濑凑】
「…………」





　凑沉默了一会，终于用清晰的声音开口了。





％v_min6163
【柳之濑凑】
「大家，非常感谢。但是露娜，我还有一个不情之请」
^chara02,file4:1_,file5:00





％v_lun6471
【樱小路露娜】
「怎么了」
^chara03,file5:01





％v_min6164
【柳之濑凑】
「朝日借给我。我父亲想要见这个孩子一面」
^chara02,file5:01




％v_asa4306
【小仓朝日】
「诶？」
^face,file:朝日/ASA_F_1_0_16





　事出突然，我着实吃了一惊。





　但是比起我来，眼睛瞪得更大的是名波小姐。





％v_nan6051
【名波七爱】
「大小姐？那个，这是……」
^face,file:名波七愛/NAN_F_0_0_03





％v_min6165
【柳之濑凑】
「我等下说明」
^chara02,file5:02





％v_nan6052
【名波七爱】
「是、是……」
^face,file:名波七愛/NAN_F_0_0_02





　但是被主人制止后，后退三步回到了原来的位置。
^chara02,file0:none
^chara03,file0:none





　我给凑以眼神示意，到底怎么回事？





　她也看着我，就是这回事。





％v_lun6472
【樱小路露娜】
「朝日吗……嗯——……」
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:01





　露娜大人长舒了一口气。





％v_lun6473
【樱小路露娜】
「版型师被带走确实伤脑筋，但这也是特殊情况吧」
^chara04,file4:2_,file5:02





％v_ufj6426
【尤希尔】
「没错的说啊。回来的时候，朝日得好好马不停蹄地干活来补偿啊」
^face,file:ユルシュール/UFJ_F_1_1_05





％v_lun6474
【樱小路露娜】
「……是啊。朝日，接下来就看你的决定了」
^chara04,file5:01




％v_asa4307
【小仓朝日】
「不，我是服侍露娜大人的随从……」
^face,file:朝日/ASA_F_1_0_01











％v_lun6475
【樱小路露娜】
「休假不在其中。别把责任推卸给他人，按自己的意思来选择」
^chara04,file4:0_




％v_asa4308
【小仓朝日】
「是，是」
^face,file:朝日/ASA_F_1_0_09





　露娜大人好像没什么兴趣。





　但是这数月来一起生活，就算她不动声色，我还是能窥视出一点的。





　所以我明白。她是希望我留下来的。






^sentence,fade:rule:500:wipe_11:$00
^bg01,file:bg/BG_bl
^chara04,file0:none





　我闭上眼睛做了一次深呼吸。





　她说了「选择」。





　露娜大人，还是凑。





　我扪心自问，最初浮现在脑海中的是──






^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:00,alpha:$80





　──凑。






^sentence,fade:rule:500:wipe_10:$00
^bg01,file:bg/BG18a
^chara04,file0:none




％v_asa4309
【小仓朝日】
「露娜大人，非常抱歉。请给我两天假。」
^face,file:朝日/ASA_F_1_0_09





　我宣布了选择的结果。




％v_asa4310
【小仓朝日】
「我决定跟随凑大小姐」
^face,file:朝日/ASA_F_1_0_09





％v_lun6476
【樱小路露娜】
「……了解了」
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:2_,file5:00,alpha:$FF





　夹杂着苦笑的应答只有这一句。





　到底为什么会笑。没有选择露娜大人的我，应该是不可能知道理由的。





^message,show:false






^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー拫_廲
^bg01,file:bg/BG12a,y:600
^chara04,file0:none
^music01,file:none






　然后过了一段时间。





　凑说要去洗手间，所以离席了，我稍等片刻后就追去找她了。





^sentence,fade:rule:350:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh,y:$centery







^sentence,fade:rule:350:wipe_09:$00
^bg01,file:bg/BG14a
^music01,file:BGM11






％v_min6166
【柳之濑凑】
「果然来了」
^face,file:柳ヶ瀬湊/MIN_F_1_1_04





　她在转角处的墙后等着我。
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:1_,file5:04





　大概她也是有话想对我说的吧。





％v_min6167
【柳之濑凑】
「总之，谢谢你。小游如果能来，父亲也会很高兴的」
^chara04,file4:2_,file5:00





％v_min6168
【柳之濑凑】
「虽然最高兴的是我，当然这么说太不负责任了」
^chara04,file5:02




％v_asa4311
【小仓朝日】
「嗯……谁知道呢……」
^face,file:朝日/ASA_F_1_0_02





　说实话，我也有些高兴。





　不久之前听了凑的故乡的话题，我就觉得总有一天要一起去的。




％v_asa4312
【小仓朝日】
「叔叔真的没事吗？」
^face,file:朝日/ASA_F_1_0_01





％v_min6169
【柳之濑凑】
「嗯，当然没事。虽然心力交瘁是事实，但已经决定要缩小公司的规模，所以恢复过来了，每天在医院要求加餐呢」
^chara04,file5:00




％v_asa4313
【小仓朝日】
「这样啊，我放心了……」
^face,file:朝日/ASA_F_0_0_06





％v_min6170
【柳之濑凑】
「但是，小游说要我去尽孝，所以我决定还是让他见自己可爱的女儿一面」
^chara04,file5:04





　凑露出白色的牙齿笑了。
^chara04,file4:0_





　这笑容真的很可爱，让人充满活力。





％v_min6171
【柳之濑凑】
「但是那个人，本来不是想见我，而是想见小游的吧，应该」
^chara04,file4:2_,file5:03




％v_asa4314
【小仓朝日】
「啊哈哈……然后呢，关于这件事」
^face,file:朝日/ASA_F_1_0_07





　我在听了凑的玩笑后，问了我一直在意的事情。




％v_asa4315
【小仓朝日】
「为什么叔叔这么想见我呢，仅仅小时候见了几面而已吧？」
^face,file:朝日/ASA_F_1_0_01





％v_min6172
【柳之濑凑】
「这个么……嗯，嘛，见面了你就知道了。直接问他吧」
^chara04,file5:02




％v_asa4316
【小仓朝日】
「诶？知道了」
^face,file:朝日/ASA_F_1_0_01





　想了下，是个非常开朗健谈的大叔。只是想和我愉快地聊些过去的事情而已吧。





　但是问题就在这里。




％v_asa4317
【小仓朝日】
「那个，虽然问得有些多余……我是作为大藏游星到凑的老家去的吧？」
^face,file:朝日/ASA_F_1_0_01





　当然。凑的家族想见到的是过去见过的难忘的男孩子，不是小仓朝日这个连名字都不知道的女子。





％v_min6173
【柳之濑凑】
「嗯……」
^chara04,file4:1_





　理所当然，凑的回答依然含糊不清。她也知道这是会有问题的。





　我追问道。




％v_asa4318
【小仓朝日】
「和名波小姐一起返乡探亲吗？」
^face,file:朝日/ASA_F_1_0_01





％v_min6174
【柳之濑凑】
「嗯……如果可以的话……」
^chara04,file5:01





　我要作为大藏游星和凑的家里人见面。





　但是在名波小姐的面前就不能成为小仓朝日了。





　这是难题啊。





％v_min6175
【柳之濑凑】
「这次的事情，最为我操心的就是那个孩子，即使没有这样，她也一直在我身边的，现在这时候把她排除在外，有些……」
^chara04,file5:00





％v_min6176
【柳之濑凑】
「而且，总觉得……不知道怎么说才好……如果没有谁陪着，真的就成了和喜欢的男孩子两个人去旅行了……」
^chara04,file5:12




％v_asa4319
【小仓朝日】
「诶、那个、嗯、是吗，大概是吧」
^face,file:朝日/ASA_F_1_0_20





　最近有些奇怪。





　之前也有这种感觉，被凑说喜欢了后身体会发热。





　我也觉得没错，如果变成种情形，那才是对凑的父亲的不尊重。




％v_asa4320
【小仓朝日】
「差不多是时候了」
^face,file:朝日/ASA_F_1_0_03





％v_min6177
【柳之濑凑】
「诶？」
^chara04,file4:2_,file5:07




％v_asa4321
【小仓朝日】
「对名波小姐，大概是时候该把我的秘密向她说明了」
^face,file:朝日/ASA_F_1_0_09





　对于我的意见，凑张着嘴却不说话。




％v_asa4322
【小仓朝日】
「不管怎么样都会被怀疑的啊。叔叔明明是要见大藏游星的，凑却带小仓朝日去……从名波小姐的角度来看，光这点就已经不可理喻了」
^face,file:朝日/ASA_F_1_0_09





％v_min6178
【柳之濑凑】
「这是，虽然如此……但是」
^chara04,file5:03




％v_asa4323
【小仓朝日】
「与其出现意外状况而暴露，不如我们这边向她摊牌才好吧」
^face,file:朝日/ASA_F_1_0_01





　骗了她这么久，现在再去说诚意什么的已经为时已晚了。





　但是，正因如此。




％v_asa4324
【小仓朝日】
「我从今往后，也想和凑在一起。所以也要诚恳对待和凑在一起的名波小姐啊」
^face,file:朝日/ASA_F_1_0_09





％v_min6179
【柳之濑凑】
「这、这样啊……谢谢……」
^chara04,file5:17





　凑退缩了一下。
^chara04,file5:12





％v_min6180
【柳之濑凑】
「嗯……你这么说，我也很高兴……」
^chara04,file4:1_,file5:14











％v_ufj6427
【尤希尔】
「你们在干什么，在这种地方」
^face,file:ユルシュール/UFJ_F_1_1_03




％v_asa4325
【小仓朝日】
「哇啊啊啊啊！」
^message,fontsize:30:30
^face,file:朝日/ASA_F_1_0_17
^chara04,file5:17
^se01,file:SE134





　由于突然有人乱入，秘密会议就此中断了。
^message,fontsize:24:24
^chara04,file0:none





　但是，我觉得向前迈出了小小的一步。





　然后和尤希尔大人一起，三个人走向洗手间的途中，我和凑一直相视而笑。





　怎么回事呢，总感觉好高兴啊。





％v_ufj6428
【尤希尔】
「朝日，嘻嘻哈哈地要去哪儿，那边可是男厕所的哦」
^chara05,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:07,x:$center




％v_asa4326
【小仓朝日】
「呀啊啊啊啊！」
^face,file:朝日/ASA_F_1_0_33





　至少这悲鸣够像女人的。





^message,show:false







^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー拫_廲
^bg01,file:bg/BG01c
^chara05,file0:none






　回到樱公馆，大家用完晚餐后。





　回到房间前，我趁大家没看到时，偷偷给凑使了个眼色。白天的话题，继续吗？





　她似乎正等着这个，马上点了头。嗯，行——！





　所以当夜幕降临公馆时，我前去拜访凑的房间。
^bg01,file:bg/BG01d






^sentence,fade:rule:350:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_bl
^se01,file:SE227





％v_asa4327
【小仓朝日】
「我是小仓。凑大小姐，如果在的话……」
^sentence,fade:rule:350:wipe_09:$00
^bg01,file:bg/BG06d
^face,file:朝日/ASA_F_5_0_00





％v_nan6053
【讨厌的声音】
「诶诶诶诶诶诶诶诶！？」
^message,fontsize:36:36
^music01,file:none





　这一瞬间，门里面迸发出了不同寻常的悲鸣。
^message,fontsize:24:24




％v_asa4328
【小仓朝日】
「凑！？」
^face,file:朝日/ASA_F_5_0_10
^music01,file:BGM33





　曾经的血液开始沸腾──脑海中响起了曾当过佣兵的伊万诺夫老师的GO的喊声。
^effect,file:effect/effect01,motion:僪僋儞
^bg04,file:effect/ノイズa
^se01,file:SE828A






^effect,file:effect/effect01,motion:横衝撃
^se02,file:SE233





　我用右脚踹开门，迈出左脚踏了进去。
^sentence,fade:rule:250:wipe_13:$00
^bg01,file:bg/BG_wh







^sentence,fade:rule:250:wipe_13:$00
^bg01,file:bg/BG09c




％v_asa4329
【小仓朝日】
「凑！没事吧──」
^face,file:朝日/ASA_F_5_0_10




％v_asa4330
【小仓朝日】
「──嗯？」
^bg04,file:none
^chara01,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:08,x:$c_right
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:07,x:$c_left
^face,file:朝日/ASA_F_5_0_16
^music01,file:none





　咦……？





　冲进去看到的，是两个女孩子一片祥和地在举行茶会。





％v_min6181
【柳之濑凑】
「吓、吓了我一跳……怎么了，这么突然」
^chara02,file4:2_
^music01,file:BGM22




％v_asa4331
【小仓朝日】
「啊，不……我以为出了什么紧急情况，就不由自主……因为有很响的尖叫声传来」
^face,file:朝日/ASA_F_5_0_05





％v_min6182
【柳之濑凑】
「啊啊，那是七爱。我只不过说了一点，就吓了她一跳」
^chara02,file5:00




％v_asa4332
【小仓朝日】
「诶，什么话题呢？」
^face,file:朝日/ASA_F_5_0_05





　装模作样地用着敬語，我在名波小姐面前慢慢坐了下来。





　她的表情像鬼片中的生物那样一动不动，凑替她作了回答。





％v_min6183
【柳之濑凑】
「白天的话题」
^chara02,file4:0_,file5:00




％v_asa4333
【小仓朝日】
「白天？那是……」
^face,file:朝日/ASA_F_5_0_00





　让名波小姐受到如此沉重打击的话题。





　嘀嗒嘀嗒嘀嗒，不禁冷汗直流。




％v_asa4334
【小仓朝日】
「呃，难道是……」
^face,file:朝日/ASA_F_5_0_05





％v_min6184
【柳之濑凑】
「啊哈哈，七爱太擅长诱导问话了——……我也是白天和小游聊得太过高兴了，不由得把提示说得太明显了。歉抱歉抱」
^chara02,file4:0_,file5:03




％v_asa4335
【小仓朝日】
「诶，诶诶诶诶！？」
^face,file:朝日/ASA_F_5_0_15





　嘎吱──
^effect,file:effect/effect01,motion:縦衝撃
^chara01,file2:L_
^chara02,file5:07
^music01,file:none
^se01,file:SE117





　──我被面色恐怖的名波小姐抓住了脖子。




％v_asa4336
【小仓朝日】
「咿！」
^face,file:朝日/ASA_F_5_0_17
^music01,file:BGM31





　充满杀意的眼神里冒出凶光，脑袋里的伊万诺夫老师也在颤抖。





％v_nan6054
【名波七爱】
「大藏游星……」




％v_asa4337
【小仓朝日】
「啊……不，那个……」
^face,file:朝日/ASA_F_5_0_05





　不禁想答应，但还是犹豫了。





％v_nan6055
【名波七爱】
「夺走大小姐的心，真正的怨敌……其名曰大藏游星！！！……」





％v_nan6056
【名波七爱】
「就是你这混蛋啊啊啊啊！」
^message,fontsize:30:30
^effect,file:effect/effect01,motion:振動継続
^chara01,file5:09
^chara02,file5:03
^music01,file:BGM21
^se01,file:SE027




％v_asa4338
【小仓朝日】
「呀啊啊啊啊啊！！」
^effect,file:none
^face,file:朝日/ASA_F_5_0_35





　努力装出女孩子的样子。
^message,fontsize:24:24





　头皮，其实是假发被「啪」地取了下来，于是变声就成了无用功。
^se01,file:SE215




％v_asa4339
【小仓朝日】
「啊哇哇哇哇」
^face,file:大蔵遊星/ASA_F_5_1_17





％v_nan6057
【名波七爱】
「你……有什么遗言吗……」
^chara01,file5:08




％v_asa4340
【小仓朝日】
「嗯，那个……」
^face,file:大蔵遊星/ASA_F_5_1_17





　我用变得清爽，很符合夏季的脑袋拼命地思考着。





　但是什么都想不到。




％v_asa4341
【小仓朝日】
「歉抱歉抱」
^face,file:大蔵遊星/ASA_F_5_1_06




％v_nan6058
【名波七爱】
「呀啊啊啊啊啊啊啊啊──！！」
^message,fontsize:36:36
^effect,file:effect/effect01,motion:振動継続
^bg01,file:bg/BG09c
^chara01,file5:09
^chara02,file5:08
^music01,file:none





　被暴打了。
^message,fontsize:24:24
^bg01,file:bg/BG_bl
^effect,file:none
^chara01,file0:none
^chara02,file0:none
^se01,file:SE010,loop:true




^sentence,fade:cut
^message,show:false
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC02
^se01,$fadeout_long






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
