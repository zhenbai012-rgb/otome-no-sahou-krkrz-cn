@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"新的主从关系","10月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG12f","柳ヶ瀬湊／嶗彫楬ルナ／ユルシュール／花之宮瑞穂／山吹八千代／名波七愛／サーシャ／悪懞北斗"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset





























































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG12f,y:600





^music01,file:BGM11





　凑回家之后过了几天。
^message,show:true





　龙造寺小姐和圆城寺小姐的身影，从学校消失了。





^sentence,fade:rule:500:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh,y:$centery






^sentence,fade:rule:500:wipe_09:$00
^bg01,file:bg/BG13a





％v_y086001
【老师】
「作为12月举行的展会中的一个理由，有学习高级服装店的服装制作的部分」
^message,show:true





％v_y086002
【老师】
「将来创立品牌后，店铺主要用于展示，然后接受个人委托定制服装。应该会有选择这种工作方式的人」





％v_y086003
【老师】
「为了能够适合任何人的身材，一起考虑需要使用的技术吧」





％v_y086004
【老师】
「比如说身材特征，你们能想到些什么内容呢？没错，有肩幅和骨盆的个人差……」





　如果是普通的服装学校，这应该是后期才会学的专攻内容……因为已经打好了基础，主要是应用类的课程。





　在经验者众多的这所学校里，凑比其他人努力一倍……但是。





　如果我对自己的行为再多一些考虑的话，凑就能在这里了。她的努力，就不用会成无用功了……种种思考，全萦绕在脑海中。







^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh





　虽然露娜大小姐说要给予龙造寺以适当的报复，凑摇头拒绝了。
^sentence,fade:rule:500:wipe_14:$00
^message,show:true
^bg01,file:bg/BG13a





　……但是龙造寺她们自己从学校主动退学了。因为对自己所作所为的良心的谴责，以及害怕露娜大人她们。





　凑没有憎恨任何人……如果这样的她都不能回来上学，这就太不合理了。







^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:wipe_01:$00
^message,show:true
^bg01,file:bg/BG01l





　当我完成一天的课程回到公馆的时候，我很不科学地感觉到了『一件事』。





　凑回来了……我知道她就在公馆里。这半年，我已经非常熟悉这所公馆了。







^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh





％v_lun6510
【樱小路露娜】
「……七爱？」
^sentence,fade:rule:500:wipe_01:$00
^message,show:true
^bg01,file:bg/BG03b
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:07,x:$c_left
^chara02,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:01,x:$c_right





％v_nan6113
【名波七爱】
「……欢迎回来，露娜大小姐」





　名波小姐点了下头，然后又抬了起来……她的脸上，多多少少露出了点疲倦的神色。
^chara01,file4:2_,file5:01
^chara02,file5:04





％v_nan6114
【名波七爱】
「为了报告状況，我希望能够占用一下你们的时间。大小姐，在房间里……」





％v_lun6511
【樱小路露娜】
「哦……知道了。我可以去见她吗？」
^chara01,file5:02





％v_nan6115
【名波七爱】
「可以……」





　名波小姐给我们让出了路，似乎即使看见我也没有说什么的力气了。
^chara01,file0:none
^chara02,file0:none




％v_asa4462
【小仓朝日】
「那、那个……虽然这话可能太不负责任，还请打起精神啊」
^face,file:朝日/ASA_F_0_0_01





％v_nan6116
【名波七爱】
「……如果你觉得可能是自己不负责任，那就是善意。我接受」
^face,file:名波七愛/NAN_F_0_0_00





　名波小姐回到了一直以来的状态，我和露娜大人一起走上了凑所在的二楼。







^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh





％v_lun6512
【樱小路露娜】
「一开始还是你一个人去问她吧……这样，凑也更容易说出口一些的」
^sentence,fade:rule:500:wipe_01:$00
^message,show:true
^bg01,file:bg/BG06b
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:01




％v_asa4463
【小仓朝日】
「我明白了」
^face,file:朝日/ASA_F_0_0_00





％v_lun6513
【樱小路露娜】
「……我这么说可能不太好，但你要打起精神啊」
^chara03,file4:0_






^chara03,file0:none
^se01,file:SE245





　露娜说完就走进了自己的房间。我致敬目送主人离开后，走向了凑的房间。






^music01,file:none
^se01,file:SE227




％v_asa4464
【小仓朝日】
「凑大小姐，是我……朝日」
^face,file:朝日/ASA_F_0_0_00





％v_min6351
【柳之濑凑】
「……朝日？进来吧」
^face,file:柳ヶ瀬湊/MIN_F_2_0_06





　果然比平常更加无精打采……感到胸口痛楚的同时，我握住了门把手。
^se01,$fadeout








^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^music01,file:BGM32
^se01,file:SE245





　凑在我走进来的时候也没有任何反应，她用头枕在一只膝盖坐在床上……不过我走近的时候，脚还是放回了地面。
^sentence,fade:rule:500:wipe_01:$00
^message,show:true
^bg01,file:bg/BG09b





　额前长长的头发，将她的表情盖住隐藏了起来……这样一看，我大概能够猜到发生了什么。





％v_min6352
【柳之濑凑】
「……仅仅想确认下父母是否平安无事」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:06
^se01,$fadeout





％v_min6353
【柳之濑凑】
「我家公司的周围，人山人海……还钱啊、明天怎么办才好啊，都是这种怒吼的声音……」
^chara03,file5:05





％v_min6354
【柳之濑凑】
「……我和七爱一起只能干瞪眼。爸爸他们到底在哪里……都不知道……」
^chara03,file4:2_,file5:06




％v_asa4465
【小仓朝日】
「……然后，就只能回来了吗」
^face,file:朝日/ASA_F_0_0_04





　凑点了一下头……这时候，她的脸颊流下了两行眼泪，扑啦扑啦地滴落下来。





％v_min6355
【柳之濑凑】
「爸爸妈妈……一直都是很操心我的。而我在这么关键的时候，什么都做不了……」
^chara03,file5:06





％v_min6356
【柳之濑凑】
「本以为能做些什么的……但这只是妄想。我，什么都……！」
^chara03,file4:1_




％v_asa4466
【小仓朝日】
「……没关系。没关系的，凑……所以，不要哭啊」
^face,file:朝日/ASA_F_0_0_04





　我用手帕拭去凑眼角上的泪珠，即使这样也不能让她停止哭泣，泪水依然流个不停。
^chara03,file2:M_





　……凑是非常温柔善良的孩子，不能让她这样的孩子流下悲伤的眼泪。





　何况我……喜欢她。即使她不在时，也一直希望成为她的力量。




％v_asa4467
【小仓朝日】
「……我去找我家里人帮忙吧。我父母也是颇有钱财的……一定能帮上柳之濑运输的」
^face,file:朝日/ASA_F_0_0_09





％v_min6357
【柳之濑凑】
「小游……」




％v_asa4468
【小仓朝日】
「虽然必须要说服哥哥大人……借的也是一定要还的。但是这些，只要我为大藏家生活下去，也应该是能解決的」
^face,file:朝日/ASA_F_0_0_01





％v_min6358
【柳之濑凑】
「……不行，小游。这绝对……不能让你去做」
^chara03,file4:2_





％v_min6359
【柳之濑凑】
「为大藏的……小游的老家而生活，这意味着小游你要丢弃自己的梦想啊？」




％v_asa4469
【小仓朝日】
「……没别的办法了。无论如何，我都想帮助凑啊」
^face,file:朝日/ASA_F_0_0_09





　我把手放在凑的两肩诉说道……但是凑低下头，拼命地摇着，连发带都在摆动。
^chara03,motion:傉傞傉傞





％v_min6360
【柳之濑凑】
「让公司重新恢复需要相当一大笔钱啊……？债权人也是会带着鬼一般的表情来回收的，我和七爱两个人太害怕，根本不敢靠近」
^chara03,file4:0_,file5:06





％v_min6361
【柳之濑凑】
「……我是不会让小游有这种麻烦的，被你的哥哥盯上的话，一定不得好死的」





％v_min6362
【柳之濑凑】
「如果这样的话……我会对遇见小游这件事本身后悔万分的。如果没有和我相见，小游会更加幸福的」
^chara03,file4:1_





　听到凑的这番话，我深切地认识到……自己本来是想表现得像个大人，但实际上却像个孩子。





　她考虑到未来……把我的幸福也考虑在内了，而我的考虑实在是有些……




％v_asa4470
【小仓朝日】
「……抱歉，是我太肤浅了。在这时候才想要借助家里的力量，确实是太过于任性了」
^face,file:朝日/ASA_F_0_0_12





％v_min6363
【柳之濑凑】
「……嗯，但小游的心意我很高兴。这个就足够了」
^chara03,file5:14





　凑说完，露出了坚强的笑容……即便在笑，哭红的眼睛也表明这只是在勉强忍耐而已。
^chara03,file4:0_,file5:10





^sentence,fade:rule:300:wipe_08:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara03,file0:none





　……再想想别的办法吧。这样下去，凑……继续上学以及继续留在东京都很困难了。
^sentence,fade:rule:300:wipe_08:$00
^message,show:true
^bg01,file:bg/BG01l





　首先应该商量的人，是露娜大人，她是这间公馆的主人。







^bg01,file:bg/BG01m
^music01,file:none





　我等凑冷静下来以后，把她带到了露娜大人的房间。





　不知何时，夜幕已经降临。





^message,show:false







^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー栭_廲:$00
^bg01,file:bg/BG08c





　向露娜大人说明了从凑那里听来的情况……债权人都拥挤在家里，无法与双亲联络。
^message,show:true
^music01,file:BGM30





％v_lun6514
【樱小路露娜】
「……我说一下，凑双亲的事情不用担心。樱小路这边已经给安排好了，消息已经掌握了」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:2_,file5:01
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:1_,file5:03





％v_lun6515
【樱小路露娜】
「不是因为借钱而逃跑这种情况。连锁投资的人都心急火燎地聚过来了，是想追究经营责任吧」





％v_lun6516
【樱小路露娜】
「但是……这次的事情太过特殊，凑的父亲没有过错」
^chara01,file4:0_,file5:08





％v_lun6517
【樱小路露娜】
「但已经不存在资金到位恢复运营的现实性了。柳之濑运输已经事先向全体从业人员发出了解雇通告……倒闭破产已经是计划之中的事了」





％v_lun6518
【樱小路露娜】
「业绩急速恶化中做出这样的判断，需要有相当程度的觉悟，因此打击也很大吧……」
^chara02,file4:0_,file5:06





％v_lun6519
【樱小路露娜】
「我相信你的父亲一定不是这么软弱的人，凑就是生命活力的聚集体啊」
^chara01,file5:00





％v_min6364
【柳之濑凑】
「……谢谢你，露娜。帮我调查了这么多我父亲和母亲的事情」
^chara02,file5:00





％v_lun6520
【樱小路露娜】
「虽然不能告诉你具体地方，他们在亲戚家附近的城市宾馆里滞留着，也担心着凑你的情况」





％v_lun6521
【樱小路露娜】
「……虽然要见面还需要等一段时间。凑你就一边学习，一边等着好了」





％v_min6365
【柳之濑凑】
「……不。家里大难临头，只有我和以前一样过日子是不行的啊」
^chara02,file4:1_,file5:03





　凑说这话的时候，露娜大人睁大了眼睛……她刚说的话的意思，聪明的她立刻就领悟了。
^chara01,file4:2_,file5:01





％v_min6366
【柳之濑凑】
「我打算去养家糊口」
^chara02,file5:05





％v_lun6522
【樱小路露娜】
「我是不能轻易认同你现在突然就工作的，你觉得我会让你干这种事情吗？」
^chara01,file5:05





％v_min6367
【柳之濑凑】
「但是，只能这样了……还好，东京应该是有不少工作的地方的」
^chara02,file4:0_





％v_min6368
【柳之濑凑】
「离开这个家之前还是会暂住这里，在这里的生活回礼就请等一会儿，我会努力工作……」





％v_lun6523
【樱小路露娜】
「……哈。这番话说得真让人无力啊……突然就这么见外，把至今的关系完全否定了呀」
^chara01,file4:0_,file5:06





％v_min6369
【柳之濑凑】
「我已经不是社长千金了。虽然本来觉得身份啊关系啊之类的都没什么，但果然还是要有啊。在这么多欺凌下，我毕竟是学到了一些」
^chara02,file5:06





％v_min6370
【柳之濑凑】
「还是孩子的时候，发生了什么我立刻就能挽救……这也是没有办法啊」




％v_asa4471
【小仓朝日】
「……不会束手无策的……」
^chara01,file4:2_,file5:05
^face,file:朝日/ASA_F_0_0_09





　我如果更早发现……不能说这种话。露娜大人，还不知道我的身份……





　虽然不认为这种情况下还得继续隐瞒。就在我犹豫的时候，露娜大人开了口。





％v_lun6524
【樱小路露娜】
「柳之濑运输，过于依赖大的交易对象，与小的交易对象变疏远了也是一部分的原因」
^chara01,file5:05





％v_lun6525
【樱小路露娜】
「另外补充一下，凑的家父似乎也是有他的考虑的。他说一切都还没结束」





％v_lun6526
【樱小路露娜】
「所以，还没有到我们之前判断的那种程度。但要随时做好那种情况的准备」
^chara01,file5:01





％v_min6371
【柳之濑凑】
「……爸爸……」
^chara02,file4:1_,file5:03





　虽然还没有见到女儿一面……凑的父亲依然在努力着。听到这个，凑的眼睛稍微有了点光。





％v_lun6527
【樱小路露娜】
「你不是说过东京有许多可以工作的地方嘛……其中一个就在我家，你不否定吧？」
^chara01,file5:00




％v_asa4472
【小仓朝日】
「露娜大人……刚才，你说什么？」
^chara02,file4:0_,file5:07
^face,file:朝日/ASA_F_0_0_01





　这个公馆，也是可以工作的……也就是说……





％v_lun6528
【樱小路露娜】
「凑，我让你在我的公馆里工作。这样，你就没有出去的必要了」
^chara01,file4:0_,file5:00





％v_lun6529
【樱小路露娜】
「这不是同情，也会让女仆前辈们严厉地指导你工作。朝日在这半年里也积累了不少经验，应该也有很多能教给凑的事情吧」
^chara01,file4:2_,file5:12





％v_lun6530
【樱小路露娜】
「如果担心毕业前的生活费，我会给你投资。这是让你平安毕业，成为我的职员的预付费用」
^chara01,file5:00





　露娜大人铿锵地道出的救凑的方案……如此值得信赖的身影，让我不由得感觉自己会再一次喜欢自己的女主人。





　虽说喜欢，也并不是那种喜欢就是……我喜欢的是她那连男人的我也会憧憬的坚毅身姿。露娜大人，你果然不是一般人。
^chara02,file5:06





％v_min6372
【柳之濑凑】
「……不行啊，虽说是朋友，但我办不到。我不是为了利用而交友的」
^chara02,file5:05





％v_min6373
【柳之濑凑】
「在我做好必要的准备以后，就从公馆搬出去……不这样不行，不合情理」
^chara01,file5:05
^music01,file:none












　凑的话音未落，露娜大人就行动了。小巧的身子靠近了比自己个子更高的凑，抓住了她的衣领。
^effect,file:effect/effect01,motion:墶徴寕
^chara01,file4:2_,file5:05,x:600,time:220
^chara02,file5:16
^se01,file:SE217




％v_asa4473
【小仓朝日】
「露娜大人……！」
^face,file:朝日/ASA_F_0_0_15





％v_lun6531
【樱小路露娜】
「别任性了。我说了，雇佣在路边快要迷路且能干活的人，给我说谢谢！」





％v_lun6532
【樱小路露娜】
「当然只要在这所公馆工作，就得尊敬我，致以雇主般的敬意。无礼的态度是绝不允许的」
^chara02,file5:17
^music01,file:BGM12





％v_lun6533
【樱小路露娜】
「我很赞赏一起制作衣服的才能，所以在我手下干活吧」
^chara01,file4:0_,file5:15
^se01,$fadeout





％v_lun6534
【樱小路露娜】
「没钱时依赖着友人也要干活，然后用自己赚的钱让父母恢复过来」
^chara01,file5:05





　凑完全被露娜大人的气势所压倒了……她轻轻地将自己的手盖在了握住自己衣襟的露娜大人的手上。
^chara02,file5:10





％v_min6374
【柳之濑凑】
「……我不想任性。但我这不想任性大概就是一种任性……露娜，谢谢你」
^chara02,file4:2_,file5:06





　说出感谢的话后，凑露出了微笑。露娜大人像是畏缩了一般，害羞地放开了手。
^chara01,file4:2_,file5:12,x:$c_left,time:500
^chara02,file4:1_,file5:04





％v_lun6535
【樱小路露娜】
「你知道就好，知道就好……那个啊，只要我的眼珠子还是黑的，就绝不会让我的友人打什么奇怪的工」
^chara01,file5:12,x:$c_left,time:600





％v_min6375
【柳之濑凑】
「诶，难道我这么没有信誉吗？便当店啊，咖啡店啊，我是打算做这些女孩子也能做的工作而已啊」
^chara02,file4:0_,file5:13





％v_lun6536
【樱小路露娜】
「……哼，反正我就是不阳光。脑子里最先浮现的尽是些高效率的赚钱方式」
^chara01,file5:05





％v_min6376
【柳之濑凑】
「嗯，这确实很像露娜。而且我喜欢和别人聊天，这一类型还算可以」
^chara02,file4:0_,file5:00





％v_min6377
【柳之濑凑】
「但是真的很遗憾，我只和父亲还有亲梅竹马的男孩子说过话，和别的男人从没说过话。有没有只需要接待女孩子的工作呢」
^chara02,file5:03





％v_lun6537
【樱小路露娜】
「女仆咖啡店不就行了吗？那个，女客人也称呼为主人的吧」
^chara01,file5:04





％v_min6378
【柳之濑凑】
「不愧是露娜，知识渊博。如果这里的工作不够，能给我介绍些打工的工作吗？」
^chara02,motion:忋偪傚偄,file5:04





％v_lun6538
【樱小路露娜】
「看来已经完全振作起来了，很好啊……听好，不要说什么从我家里出去。即使你瞒着我们走了，我可会派出100个捕快把你找到的」
^chara01,file5:00






^se01,file:SE227





　露娜大人的确能说到做到……因此，我们露出了久违的笑容，然后听到了优雅的敲门声。





％v_lun6539
【樱小路露娜】
「谁？」
^chara01,file4:2_,file5:01
^chara02,file5:07





％v_nan6117
【名波七爱】
「……是七爱。我可以进来吗」
^face,file:名波七愛/NAN_F_0_0_00
^se01,$fadeout





％v_lun6540
【樱小路露娜】
「啊啊，没关系。正好，我刚好要说一下你的安排」






^se01,file:SE245











　名波小姐毕恭毕敬地走进房间……然后看到我们这里温馨的气氛，似乎有些意外。
^chara01,x:$center,time:300
^chara02,x:$right,time:300
^chara03,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:03,x:$left





％v_lun6541
【樱小路露娜】
「和你的主人商量了一下之后的话题。结果就是，凑一边上学，一边在我家工作」
^chara01,file4:0_
^chara02,file5:00





％v_nan6118
【名波七爱】
「那，我……」
^chara03,file5:06





％v_lun6542
【樱小路露娜】
「你从今天开始就是我家的佣人了。如果继续给凑当佣人，工资也会被拖欠着的……你的报酬，我来给」
^chara01,file4:0_,file5:09
^se01,$fadeout





％v_min6379
【柳之濑凑】
「我和七爱现在就是同事了，从现在开始一起努力吧」
^chara02,file4:1_,file5:04





％v_nan6119
【名波七爱】
「啊啊，凑大人……」

　名波小姐抱紧凑。只有这次凑接受了她，轻拂着哭泣的名波小姐的背。
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none









％v_min6380
【柳之濑凑】
「好好……对不起，让你担心了。但是，已经没关系了」
^chara04,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:02,x:600
^chara05,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:1_,file5:04,x:800





％v_min6381
【柳之濑凑】
「虽然许多人对我说了难听的话……但却有比这温柔100倍的挚友在。我知道，你们都在我身边支持着我」
^chara05,file4:0_,file5:14





％v_lun6543
【樱小路露娜】
「我、我这不是什么温柔体贴，是要你以劳动作为代价啊……」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:2_,file5:13
^face,file:ルナ/LUN_F_0_2_15
^chara04,file0:none
^chara05,file0:none





　看着如此害羞的露娜大人，我再次觉得……她确实是有着无与伦比的善良而值得尊敬的人物。
^chara01,file5:12





％v_min6382
【柳之濑凑】
「露娜……不，露娜大小姐。我什么事都愿意干，请指使我吧」
^face,file:柳ヶ瀬湊/MIN_F_2_0_05





％v_lun6544
【樱小路露娜】
「啊啊，我听到了。也得对大家说明一下现在的情况了」
^chara01,file4:0_,file5:09





^message,show:false







^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー栭_廲
^bg01,file:bg/BG31c
^chara01,file0:none
^music01,file:none





　其他女仆已经准备好晚餐了。大家都在场的情况下，凑开始讲述了自己的事情。
^sentence,fade:rule:500:wipe_14
^message,show:true
^music01,file:BGM14





％v_min6383
【柳之濑凑】
「我家的公司……柳之濑运输，破产了。虽然我父亲打算重建，但毕竟不是一朝一夕的事情」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:1_,file5:03





％v_min6384
【柳之濑凑】
「所以我……在露娜这里开始打工了。我打算一边工作，一边上课」
^chara01,file4:0_,file5:00





％v_yat6027
【山吹八千代】
「……我明白了。学校的学费已经支付过一年的了，上学应该是完全没有问题的」
^chara01,file0:山吹八千代/,file1:YAT_,file3:0_





％v_lun6545
【樱小路露娜】
「这之后，我打算由我来支付她的学费。毕业后在我创立的公司就职工作」
^chara01,file0:ルナ/,file1:LUN_,file3:2_
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:2_,file4:1_,file5:01
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:2_,file4:0_,file5:00





％v_ufj6449
【尤希尔】
「你这是挖走优秀的人才……既然这样，我想要朝日的说」
^chara02,file4:0_,file5:00





％v_miz6044
【花之宫瑞穗】
「我也是……这么说大概有些没有读出气氛。我也看上了朝日……」
^chara03,file4:2_,file5:08





％v_hok6018
【杉村北斗】
「状況总是在变化的。柳之濑运输也一定会有迎来春风的一天的」
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none
^chara04,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:00,x:$c_left
^chara05,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:00,x:$c_right





％v_sbj6045
【萨莎】
「没错，柳之濑运输不是曾经快速成长的企业吗？凑大小姐的父亲应该有相当不错的经营手腕的」
^chara04,file5:04





　凑似乎是对萨莎小姐的话表示感谢般低下头后，用奇妙的表情环视了大家。





％v_min6385
【柳之濑凑】
「为了用仆人的身份划清界限，今后请用对应的方式对待我。叫我的时候，不需要加上『大小姐』」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:00
^chara04,file0:none
^chara05,file0:none





％v_miz6045
【花之宫瑞穗】
「……话虽如此，但对我们而言是没区别的。北斗，要好好尊重凑的心意」
^face,file:花之宮瑞穂/MIZ_F_2_0_00





％v_hok6019
【杉村北斗】
「这还是让人有些紧张……凑，这叫法」
^face,file:北斗/HOK_F_0_0_02





％v_lun6546
【樱小路露娜】
「干脆就叫凑同不就好了」
^chara01,file5:03
^face,file:ルナ/LUN_F_2_0_03





％v_min6386
【柳之濑凑】
「怎么叫都可以。总之，请将我明确定义为露娜的仆从」
^chara01,file4:1_,file5:04





％v_yat6028
【山吹八千代】
「明确……呢。明白了，凑。我尊重你的想法」
^face,file:山吹八千代/YAT_F_0_0_04





％v_lun6547
【樱小路露娜】
「……老家东山再起后会为无礼道歉的。在此之前，还请多多包涵」
^face,file:ルナ/LUN_F_2_2_01





％v_min6387
【柳之濑凑】
「现在还冒冒失失没有注意到这么多事情啊。嗯……露娜大小姐」
^chara01,file4:0_,file5:10





％v_lun6548
【樱小路露娜】
「呃……总、总觉得被凑这么叫浑身发痒。叫普通点，普通点」
^chara01,file0:ルナ/,file1:LUN_,file4:0_,file5:12





％v_min6388
【柳之濑凑】
「遵命……说说而已。知道了，露娜」
^face,file:柳ヶ瀬湊/MIN_F_2_2_04





　凑略有些恶作剧地说着……太好了，凑和大小姐们的关系没有太大的变化。





％v_lun6549
【樱小路露娜】
「总之，我决定改变一下房间的安排。虽然原封不动也可以，但必须给其他的女仆一个交代」
^chara01,file5:01





％v_lun6550
【樱小路露娜】
「七爱和别的女仆住一个房间。朝日和凑，从今天开始两人住一起」
^music01,file:none





　露娜大人说得太快，一瞬间我还没有理解她说的意思……整整迟了5秒钟。




％v_asa4474
【小仓朝日】
「诶诶诶诶！」
^effect,motion:墶徴寕
^face,file:朝日/ASA_F_5_0_33
^music01,file:BGM23
^se01,file:SE027





％v_min6389
【柳之濑凑】
「诶诶诶诶！」
^chara01,motion:嬃偒,file0:柳ヶ瀬湊/,file1:MIN_,file4:1_,file5:17





　我和凑两人同时发出惊叹。重新安排房间也是可以理解，为啥要安排到一起……完全摸不着头脑。
^se01,$fadeout_long





％v_lun6551
【樱小路露娜】
「不管怎么说，凑都还很生疏。你们俩最近看上去关系还不错，朝日你多帮帮她」
^face,file:ルナ/LUN_F_2_0_00




％v_asa4475
【小仓朝日】
「遵、遵命……」
^face,file:朝日/ASA_F_5_0_19





％v_nan6120
【名波七爱】
「那、那个……露娜大人，凑大小姐……不，凑和我在同一个房间不可以吗？」
^chara01,file0:none
^chara04,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:0_,file5:00
^chara05,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:06





％v_lun6552
【樱小路露娜】
「如果和七爱同一个房间，凑的贞操就危险了」
^chara04,file5:01





％v_nan6121
【名波七爱】
「呃……想想我平时的行动的确不能否定。不愧是露娜大人，我的新主人……」
^chara05,motion:傉傞傉傞,file5:05





　名波小姐小声嘟囔着，似乎是对露娜说的事情完全服从了。





％v_miz6046
【花之宫瑞穗】
「真好……如果我也在樱公馆工作，就能和朝日住一个房间了。好羡慕凑」
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file4:2_,file5:03
^chara05,file0:北斗/,file1:HOK_,file5:00





％v_hok6020
【杉村北斗】
「非常抱歉，这点是我作为随从不得不阻止的」
^chara05,file5:06





％v_sbj6046
【萨莎】
「搞好关系啊，你们两个，不要吵架哦」
^chara04,file0:サーシャ/,file1:SBJ_,file3:0_,file4:0_,file5:00
^chara05,file0:ユルシュール/,file1:UFJ_,file3:2_,file5:00





％v_ufj6450
【尤希尔】
「就是这两个人才不得不让人感觉有些奇怪……嘛，没关系吧」
^chara05,file4:1_,file5:05





　尤希尔大小姐的直觉，实际上真的是说中了……我和凑已经是互相接过吻的关系了。
^chara04,file0:none
^chara05,file0:none





　往凑的方向看去，她羞涩地笑着……一点都不反感。说实话，我也不是高兴得一点半点。
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:13,x:$center,time:0







^message,show:false
^chara04,file0:none
^music01,file:none






^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー栭_廲
^bg01,file:bg/BG07c
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:12
^chara05,file0:none





　今天入浴之后，凑早就到了我房间，打算一起睡觉。
^message,show:true
^music01,file:BGM11





　原本就是大床，所以没问题……只是这样好吗，我如此想到。










％v_asa4476
【小仓朝日】
「还是对露娜大人说明一下吧……」
^face,file:朝日/ASA_F_4_0_05





％v_min6390
【柳之濑凑】
「刚才，本来就已经是给她们添麻烦了，性别暴露的话不是很糟糕吗？」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:1_,file5:03




％v_asa4477
【小仓朝日】
「说得对……」
^face,file:朝日/ASA_F_4_0_04





％v_min6391
【柳之濑凑】
「而且我只要和小游一个房间也完全……很高兴。虽然换衣服的时候会很麻烦……」
^chara01,file4:1_,file5:14





％v_min6392
【柳之濑凑】
「……如果给小游看的话也已经没关系吧。还是说，对我的裸体没什么兴趣？」
^chara01,file5:12




％v_asa4478
【小仓朝日】
「……没、没这回事。虽然这么说……只因为这个，也不应该是可以看的吧」
^face,file:朝日/ASA_F_4_0_19





　本来二人独处就有这方面的意思……两个人的时候，非常想触碰她的身体。
^se01,file:SE159,loop:true





　我以为我是没有那种冲动的……面对凑，本来也并不该特别意识到她是异性。





　现在完全不同了……太过怜爱凑，要抑制这种感情太过困难，始终在纠结着。




％v_asa4479
【小仓朝日】
「……今天先睡觉吧。发生了太多事，你应该累了吧」
^face,file:朝日/ASA_F_4_0_20
^se01,$fadeout





％v_min6393
【柳之濑凑】
「嗯、嗯……了解。灯，我关了哦」
^chara01,file4:2_,file5:10





　凑站起来把灯关了。然后在我之后上了床……一起睡觉的事实，也终于切实地体会到了。
^bg01,file:bg/BG07d
^chara01,file0:none
^music01,file:none
^se01,file:SE610





％v_min6394
【柳之濑凑】
「扑通扑通跳啊………」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:L_,file3:5_,file4:2_,file5:11




％v_asa4480
【小仓朝日】
「我也是……」
^face,file:朝日/ASA_F_4_0_20





　凑就在旁边闭着眼睛想睡觉，但察觉到我的视线就马上睁开了眼睛。
^se01,$fadeout





％v_min6395
【柳之濑凑】
「……小游，刚才对不起。你说好会帮我的，我还说太勉强了」
^chara01,file5:06




％v_asa4481
【小仓朝日】
「不……没事。我太过依赖家里的力量了」
^face,file:朝日/ASA_F_4_0_00





　这也不算是用自己的力量去救凑……结果，如果没有借助露娜大人的力量的话，就什么都办不到了。





％v_min6396
【柳之濑凑】
「真的，我太高兴了。我真的觉得，喜欢上小游真的太好了」
^chara01,file5:14





％v_min6397
【柳之濑凑】
「……虽然现在是这种可爱的样子。我喜欢的人，果然是个帅气的人啊」
^chara01,file4:0_,file5:10





　说到这个地步的……一定只有她。因为她对我抱有如此的好感，我开始珍惜她，最终察觉到自己也喜欢她。





　……想触摸她的心情。我确实是渴求着她……但现在还没到时候。





^sentence,fade:rule:500:wipe_08:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none






^sentence,fade:rule:500:wipe_08:$00
^bg01,file:ev/MIN12A
^music01,file:BGM42





％v_min6398
【柳之濑凑】
「嗯……」
^message,show:true





　睡在一起，也就是一直保持能接吻的距离。我慢慢盖住凑的唇，暂时只感觉到她的存在。





％v_min6399
【柳之濑凑】
「……想接吻的想法，暴露了？」




％v_asa4482
【小仓朝日】
「……不。是因为我想这样……原来凑也是这么想啊，我很高兴」





％v_min6400
【柳之濑凑】
「那，这次我主动怎么样？」




％v_asa4483
【小仓朝日】
「嗯……嗯。嗯……」





％v_min6401
【柳之濑凑】
「嗯……嗯。小游，喜欢你……谢谢你……」





　听着凑说的话，胸口发热……小鸟啄食般的接吻，让我更加地爱她。





　从今以后也能一直在一起，现在想两个人确认这样的幸福。













^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,$base_bg,pri:900,file:motion/僔儍僢僞ー廲,rep0:bg/EC02






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
