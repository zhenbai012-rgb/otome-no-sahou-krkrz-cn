@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"好想没告诉你（椎名轻穗漫画《好想告诉你》）","4月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07c","柳ヶ瀬湊"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\cal,ResultStr[0]=ResultStr[0] + "_skip" 
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG07c
































































　回到房间我便转身躺倒在床上。
^music01,file:BGM00





　洗了个澡，肉体上的疲劳是消除了……但是精神上的疲劳却一点也没消除。虽然凑不是故意的，但我因为一心要遮掩性别，结果更加疲惫不堪了。





　以后，这种事也会经常发生么。虽说是自己选择的道路，但还真是遍布荆棘啊。





　而且，因为必须经常留意性别的问题，以至于最重要的画服装设计图的体力都不够了。本来那边才是更需努力的。





　露娜大人和尤希尔大人每天都在坚持画画。我今天要怎么办……已经精疲力尽，很想倒头就睡啊。





　比那两位更没才能的我，可以用很忙、很累为借口，让自己休息吗。





　画吧……就算一张也行。





　榨取剩余的体力，猛地站起身走向桌子。伸展一下腰背，挺起平板的胸口打起精神来。





　嗯？平板？
^music01,file:none
^se01,file:SE134




％v_yuu0229
【大藏游星】
「啊啊啊啊啊！」
^message,fontsize:29:29
^effect,motion:怳摦,value0:300,value1:30,value2:-30
^face,file:大蔵遊星/ASA_F_4_1_15
^music01,file:BGM23





　胸罩忘在更衣室了！
^message,fontsize:24:24
^se02,file:SE811





　当然平常在房间里时是脱掉的，胸罩本身被人发现也没什么问题。只是，那个胸罩里，填充着可以把我平板的胸部变成C罩杯大小的胸垫。
^se01,file:none





　如果只是被当成因为好面子而戴丰胸胸罩倒是无所谓――嗯，虽然有点害羞。但里面填充得过多才是问题所在。会引起别人怀疑的因素，就算只有一点，也想要尽可能地去消除。





　作为仆人的好处就在于平时要洗的衣物，自己的这一份一直都是分开晾干的。不得不交给他人洗时，就自己先拿回要洗的衣物，之后再悄悄地洗掉。
^se02,file:none





　而且作为新人的另一个好处，就是我是最后一个入浴的人。所以平时不会有被发现的危险，但今天在我之后应该是凑在使用更衣室。





　自那之后过了一个小时。以凑的性格，如果被发现的话我觉得她会到我这里来跟我说……但是，她也有可能出于对我体型上的怜悯，并不直接来找我，而是直接把胸罩放在洗衣架上。
^se01,file:SE134A,loop:true





　总、总之必须去拿回来――要出房间的话，就必须穿上替换的胸罩。










％v_yuu0230
【大藏游星】
「…………」
^face,file:大蔵遊星/ASA_F_4_1_12
^se01,file:SE137





　终于开始自然而然地考虑起……「要穿胸罩」这种事了。身为男性的我的思路越来越奇怪了……





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^se01,file:none







^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG23c





　没有……
^message,show:false
^se01,file:SE826





　我的胸罩……啊不对，朝日用的胸罩从更衣室里消失，而出现在了放置需要洗的衣物的架子上。





　被凑发现了……使用胸垫……啊，那个就算被发现了也无所谓。只是我的胸部是飞机场的事被发现了……





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh







^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG06d





　再怎么说也不能忽视，所以决定去一趟凑的房间。要感谢她帮自己把要洗的衣物拿了出去，同时拜托她帮我保守秘密。
^message,show:false
^se01,file:none





　凑看上去口风很紧，我想她不会带着好玩的想法向露娜大人打小报告的。





　这绝对不能被露娜大人发现，她有很在意自己体型的情结，被当成伙伴的话，总觉得在日常对话中会被欺负。而且这样的话，我的真实性别也会更容易被周围的人发现。





　想好要说的话，来到了凑的房间。好，要上了。






^music01,file:none
^se01,file:SE227




％v_asa0565
【小仓朝日】
「凑大人，深夜来访非常抱歉。我是朝日……」
^face,file:朝日/ASA_F_5_0_04





　没有回应，难道已经睡了。






^se01,file:SE227




％v_asa0566
【小仓朝日】
「凑大人，我是朝日……我有些话想和您说……」
^face,file:朝日/ASA_F_5_0_01





　果然没人，不知道屋子里有没有动静。虽然不抱什么希望，不过姑且耳朵贴着门听听看。






^se01,file:SE746,vol:50





　哎呀？房间里怎么会有风的声音？





　这么说来，确实印象今天的风很大。但这样的话，开着窗户睡觉就更奇怪了。隔着门都能听到的话，房间里应该相当吵，令人无法入睡才对。





　咔嗒，试着转动一下把手。门没锁。
^se02,file:SE235






^se01,file:SE227




％v_asa0567
【小仓朝日】
「凑大人……您在吗？我失礼了……」
^face,file:朝日/ASA_F_5_0_02







^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG09f
^se01,file:SE234





　凑的房间里谁都不在，电灯没有关，连窗户也打大开着没人管。
^music01,file:BGM13





　呃……这是什么情况。就算是去厕所，也没理由这么一直开着窗户。就算凑那淘气少女的血液在沸腾，我相信她也不会去攀爬公馆的墙壁吧。





　这么说来，有东西在打开窗户时掉下去了……吗？





　一边怀着歉意擅自进入房间，一边试着走近就这么开着的窗户，大声向外喊道。




％v_asa0568
【小仓朝日】
「凑、凑大人！您在吗？」
^face,file:朝日/ASA_F_5_0_10
^se01,file:none
^se02,file:none





％v_min0432
【柳之濑凑】
「哎呀，朝日？」
^face,file:柳ヶ瀬湊/MIN_F_5_0_07





　有回应了……在外面做什么啊，难道想去便利店吗？





　但情况却不是我所想象的那么天真。
^music01,file:none






^sentence,fade:rule:500:wipe_08:$00
^message,show:false
^bg02,file:ev/MIN03C
^music01,file:BGM02





％v_min0433
【柳之濑凑】
「怎么了？来我房间有什么事吗？」
^message,show:true





　…………





　为什么应该身在外面的凑，会处在与我视线平行的位置上呢。




％v_asa0569
【小仓朝日】
「因为有话想说，所以便来凑大人的房间拜访，但是没人回答……」





^message,show:false





％v_min0434
【柳之濑凑】
「啊，这样啊。抱歉，因为我在爬树」
^message,show:true
^bg02,file:ev/MIN03A




％v_asa0570
【小仓朝日】
「爬树……那个，都这个时间了您在做什么啊，凑大人……」





％v_min0435
【柳之濑凑】
「嗯。跟朝日在浴室分开之后，一直到现在都在写信，然后觉得有点累了，就想放松休息一下」





％v_min0436
【柳之濑凑】
「于是就打开了窗户，可没想到风比想象中的要大。信被吹走了，挂在了这颗树上，又没有能够着的棍子，于是想直接来拿算了」




％v_asa0571
【小仓朝日】
「不行，很危险的，凑大人，请现在马上下来」





％v_min0437
【柳之濑凑】
「没事没事，我从很久以前开始就很擅长爬树。家里也是搞运输的，拿东西小菜一碟」




％v_asa0572
【小仓朝日】
「凑大人的攀爬能力与家里是做什么的毫无关系。总之请先下来，晚上爬树是很危险的，明天早上吩咐我们去做就行」





％v_min0438
【柳之濑凑】
「不、不，唯独这件事不行。因为交给别人去做绝对不放心，所以我才出手的，要是到了明早还下雨的话就不得了了」
^bg02,file:ev/MIN03C




％v_asa0573
【小仓朝日】
「不行啊，凑大人万一有个什么闪失的话。拜托了，请下来」





％v_min0439
【柳之濑凑】
「都说不可以啦。因为是朝日，所以我可以告诉你，这是我写给小游的信哦」




％v_asa0574
【小仓朝日】
「诶？」





％v_min0440
【柳之濑凑】
「迄今为止我都忍着不写信，可刚才听了朝日说的话之后，就有很多话想跟小游说……朝日好像现在也在给小游写信，所以想着让你一起帮我寄出去就好了」
^bg02,file:ev/MIN03A





％v_min0441
【柳之濑凑】
「那是将我现在的心情，如实写下来的信。所以不想失去它，但同时又很害羞，不能被别人看到。还差一点就能够到了，请别阻止我，拜托了」




％v_asa0575
【小仓朝日】
「拜托什么的……明、明白了。总之我现在就去您那儿。所以请暂且先下来一下」






^sentence,fade:rule:300:wipe_01:$00
^message,show:false
^bg01,file:bg/BG06d
^bg02,file:none
^se01,file:SE235A
^se02,file:SE220





　不等凑的回答，我立刻飞奔出房间。虽然多次拜托她赶紧下来，但正因为是她，所以我很清楚她是绝对不会下来的。总之必须先赶到那边去。
^message,show:false





^sentence,fade:rule:300:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh





　为了尊重凑的意愿，不被其他人注意到，所以不能弄得太大声，于是到玄关的门为止我只能蹑手蹑脚地跑着。
^sentence,fade:rule:300:wipe_01:$00
^message,show:false
^bg01,file:bg/BG03d







^sentence,fade:rule:300:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh




％v_asa0576
【小仓朝日】
「凑大人！」
^sentence,fade:rule:300:wipe_01:$00
^message,show:false
^bg01,file:bg/BG02d
^se01,file:none
^se02,file:none





　我已经做好凑不下来的觉悟了，但我仍然觉得，只要我低头恳求，肯定会有办法，但是我的想法还是太天真了。





　站在树底下，比从窗户距离凑的位置更远了。要注意不能吵醒其他住客所以没法太大声，而且还有凑一个劲向上看，根本看不到我的恶劣条件在。





　现在能做的，最多也就是尽可能地祈祷凑平安无事，如果发生意外的话就自己当肉垫吧。





　那棵树的高度比二层楼低一点，所以假设是5米……如果凑的体重不足50KG，接住凑要承受的冲击力约为500KG。撞到地面的话会骨折，最糟糕的情况下会酿成大惨剧。






^sentence,fade:rule:300:wipe_07:$00
^message,show:false
^bg01,file:bg/BG_wh





％v_min0442
【柳之濑凑】
「唔、唔……还差一点点……」
^sentence,fade:rule:300:wipe_07:$00
^message,show:true
^bg02,file:ev/MIN03B
^effect,motion:廲梙傟
^se01,file:SE022,loop:2





　而且她还放开了一只手死命向前伸着！拜托了不要做危险的举动！
^se02,file:SE814





％v_min0443
【柳之濑凑】
「嗨！呀！嘿咻！还差一点……就差，那么一点点而已！」
^effect,motion:墶梙傟
^se01,file:SE023,loop:2




％v_asa0577
【小仓朝日】
「凑大人，求您了快住手――」
^se02,file:none











％v_min0444
【柳之濑凑】
「啊！」
^bg02,file:ev/MIN03C
^effect,motion:墶梙傟
^se01,file:SE134





　凑的手指轻轻一碰，一张信纸飘向空中。风吹之后，一度飞向高处，然后缓缓地、缓缓地落了下来。





　那就像是要亲自送给我似的，落到了我的手边。




％v_asa0578
【小仓朝日】
「啊……凑的信？是这个吗？」
^se01,file:none





％v_min0445
【柳之濑凑】
「朝日，接得好！我现在就下来！」
^bg02,file:ev/MIN03A





　从头上飘来了令人安心的声音。也许是被她爽朗的声音所欺骗了，也许我也大意了，这导致了我明显的失策。




％v_asa0579
【小仓朝日】
「寄给我的信……」
^se01,file:SE622





　以为自己的声音不会被听见，信又恰好落到我的手上，想知道凑想对我说了些什么的好奇心也在蠢蠢欲动。





　这些因素加在一起，使我的目光转向了接住的信纸。





　开头的第一句映入眼帘。「好想再次见到你，小游」……





％v_min0446
【柳之濑凑】
「啊！」
^message,fontsize:36:36
^bg02,file:ev/MIN03C,time:100





　头上传来明显焦急不安的凑的声音，她手脚迅速移动，慌慌张张地想尽快从树上下来。
^message,fontsize:24:24
^se01,file:none




％v_asa0580
【小仓朝日】
「诶？」





％v_min0447
【柳之濑凑】
「朝日，不可以看！至少也要先让我确认一遍里面的内容再――」











　凑一边说话，手一边不停挥舞着。头向下张望的她，看错了下一根要抓住的树枝的距离，身体顿时失去了平衡。
^effect,motion:廲梙傟
^se02,file:SE021






^effect,motion:怳摦
^music01,file:none
^se01,file:SE625





％v_min0448
【柳之濑凑】
「啊」





　注意到她手松开的瞬间，我跑向了她会摔下来的地方。双脚站稳张开双臂，准备接受凑掉落下来的冲击。
^music01,file:BGM33
^se02,file:SE706A,vol:300





％v_min0449
【柳之濑凑】
「啊、啊啊！？呀啊啊啊啊啊啊啊――」
^effect,motion:怳摦宲懕,value1:10,value2:-10,value3:30










％v_asa0581
【小仓朝日】
「凑！」
^se01,file:SE017





％v_min0450
【柳之濑凑】
「诶――？」








^sentence,fade:rule:300:廤拞_拞墰
^message,show:false
^bg02,file:none
^effect,motion:def
^se01,file:none
^se02,file:none





^sentence,fade:rule:100:wipe_06
^bg01,file:bg/BG30c





^sentence,fade:rule:100:wipe_06:$00
^bg01,file:bg/BG_wh





^sentence,fade:rule:100:wipe_06
^bg01,file:bg/BG30c





^sentence,fade:rule:100:wipe_06
^effect,motion:怳摦,value0:500,value1:50,value2:-50,value3:30
^bg01,file:bg/BG_wh
^se01,file:SE020





　不知是因为做好了准备，还是因为我正好在凑松手的位置的正下方，随着一阵给两腕肌肉带来撕裂般痛楚的冲击力——我成功接住了她。
^sentence,fade:rule:100:wipe_06
^message,show:false
^bg01,file:bg/BG30c






^music01,file:none
^se01,file:none





　但是，接住的同时我也已无法站立。用手抱着凑的我，屁股着地滚了一下，重重地撞到了下半身。
^effect,motion:廲梙傟
^se02,file:SE018





^sentence,fade:rule:800:wipe_06:$00
^message,show:false
^bg01,file:bg/BG_wh




％v_asa0582
【小仓朝日】
「疼，啧……」
^sentence,fade:rule:800:wipe_06:$00
^message,show:true
^bg02,file:ev/MIN04A





　虽然很疼，但却无法用手去揉。因为不能把支撑着凑的手拿开。
^se02,file:none





　对了，凑！虽说是接住了，但后背和腰部应该承受了相当一部分的冲击，而且她双目紧闭。




％v_asa0583
【小仓朝日】
「凑！凑！」
^effect,motion:桴偒２
^music01,file:BGM30





　为了不让身体摇晃，我用力抱着她。该不会是死……这是不可能的，但无法判断她承受了多少冲击力。




％v_asa0584
【小仓朝日】
「凑！振作点！听得到吗！？」
^effect,motion:桴偒





％v_min0451
【柳之濑凑】
「…………」





　传出了一丝微弱的声音，把嘴贴近她的耳边，拼命呼喊着。




％v_asa0585
【小仓朝日】
「快张开眼……[rb,我,僕]就在你身边……」




％v_asa0586
【小仓朝日】
「直到你醒来为止，我一直会陪在你身边的……拜托了，一定要平安无事啊！」





％v_min0452
【柳之濑凑】
「唔……嗯」





　虽然如同呻吟一般，但我清楚地听到她发出了声音。





　说不定过一会儿意识就能恢复了。向自己那麻痹感还没有消退的双臂中，注入了能够控制的所有力量。




％v_asa0587
【小仓朝日】
「振作点凑！直到你醒来[rb,我,僕]都在你身边！等[rb,我,僕]的身体能动了，马上就抱你去治疗……」
^effect,motion:桴偒





％v_min0453
【柳之濑凑】
「嗯……那……那，声音……」




％v_asa0588
【小仓朝日】
「啊……」




％v_asa0589
【小仓朝日】
「太、太好了！恢复意识了！凑，没事吧？身体有哪里不舒服吗？」






^message,show:false
^bg02,file:ev/MIN04B
^music01,file:none





％v_min0454
【柳之濑凑】
「哪里不舒……小游？」
^message,show:true




％v_asa0590
【小仓朝日】
「诶？」
^se01,file:SE134





　看着那微微张开的双眼，一瞬间头脑冷静了下来。刚才凑……是怎么称呼我的？





％v_min0455
【柳之濑凑】
「小游……」
^music01,file:BGM40




％v_asa0591
【小仓朝日】
「不、不是的，我是朝日。凑大人，请振作点，这里是樱公馆」





％v_min0456
【柳之濑凑】
「嗯，公馆……这点我知道。但在我眼前的是……小游？」
^se01,file:none




％v_asa0592
【小仓朝日】
「不是，我是朝日。是凑大人误会了」





％v_min0457
【柳之濑凑】
「但是刚才，小游呼唤了我……」





^sentence,fade:anime:300:傾僯儊ー僔儑儞/MoveblackBB2,wait:click:500
^bg03,file:ev/MIN02A,imgfilter:sepia
^effect,motion:怳摦宲懕,value1:10,value2:-10





^sentence,fade:anime:300:傾僯儊ー僔儑儞/MoveblackTB2
^bg03,file:none
^effect,motion:def





％v_min0458
【柳之濑凑】
「想起来了……跟那个时候，一样的声音，对我说着一样的话……与我小时候从树上掉下来时一样呼唤着让我『张开眼』……『直到你醒来为止，我会一直陪在你身边』……」





　哎呀，这……莫非，是很不妙的情况吗。
^music01,file:none
^se01,file:SE134A,loop:true





　一身冷汗。在盯着我看的凑的面前，我拼命地摇着头。




％v_asa0593
【小仓朝日】
「凑大人，这是你失去意识所造成的，肯定是刚做梦了」
^se01,file:none





％v_min0459
【柳之濑凑】
「嗯，但在途中确实听到了……呼唤着我的小游的声音……不可能会忘记啊。因为那是，一直，都想听到的声音啊」
^music01,file:BGM33






^sentence,wait:click:500
^message,show:false
^bg02,file:ev/MIN04C





％v_min0460
【柳之濑凑】
「不是朝日的声音，是小游的声音！虽然跟朝日平时的声音很相似，但完全不一样……那是打心底在为我担心的真实声线！」
^message,show:true




％v_asa0594
【小仓朝日】
「不是……不是的」





　一瞬间，脑海中冒出让凑睡过去，自己为了去叫救护车而从这里离开的想法。但重重坐下的下半身仍然麻痹着，明明都这个节骨眼了，却连站都站不起来。





％v_min0461
【柳之濑凑】
「渐渐地……从树上掉下来的记忆浮现出来了。一直到眼睛睁开之前为止，朝日一直都称呼自己为『[rb,我,僕]』」




％v_asa0595
【小仓朝日】
「啊啊啊，那个那个，我以前一直憧憬着男孩子，偶尔会有第一人称用『[rb,我,僕]』的这个癖好」





％v_min0462
【柳之濑凑】
「那种事迄今为止都没听说过哦？还有称呼我时叫我『凑』！呼唤我的时候也是，我的手从树上松开的瞬间也是！」
^effect,motion:廲梙傟




％v_asa0596
【小仓朝日】
「那是因为！情况万分危急，没多想就直呼姓名了！那个！」
^se02,file:SE134





％v_min0463
【柳之濑凑】
「还有还有，我有姐妹这件事……我不记得我说过我只有姐妹！还有在更衣室看到的胸罩！那简直就像是为了让平板的胸口也能穿上一样，在里面塞满了胸垫！」




％v_asa0597
【小仓朝日】
「那、那个是因为，我是飞机场，羞于见人！所以想蒙混过去！真羞愧啊，啊哈，啊哈哈！」






^se01,file:SE021





％v_min0464
【柳之濑凑】
「那么现在在这里让我摸一下」










％v_asa0598
【小仓朝日】
「不行」
^effect,motion:墶徴寕
^se02,file:SE001





　因为凑的手突然间伸出来想来触摸我的胸，所以在她即将触碰到的时候，被我啪地挥开了。





　这时，我由于下半身用不上力，身体的姿势很不稳，凑也一只手松开没有抓紧我，结果就这样抱着她失去了平衡。
^se01,file:none
^se02,file:none





％v_min0465
【柳之濑凑】
「哇，呜哇哇！？」
^effect,motion:怳摦,value0:200,value1:30,value2:-30











　那只松开的手为了支撑自己的身体，想要抓住什么，结果一把抓住了附近的某样东西，具体来说就是我的假发。





^sentence,wait:click:500
^message,show:false
^bg02,file:ev/MIN04D





　虽然假发相应地也加强固定过，但要抗衡一个人的体重是不可能的，结果它悲剧地向边上滑开了。
^message,show:true
^music01,file:none
^se02,file:SE215






^se01,file:SE134A,loop:true




％v_yuu0231
【大藏游星】
「啊……」
^music01,file:BGM14





％v_min0466
【柳之濑凑】
「啊……」






^effect,motion:怳摦宲懕,value1:2,value2:-2,value3:10
^se02,file:none




％v_yuu0232
【大藏游星】
「啊啊啊啊……」





％v_min0467
【柳之濑凑】
「啊啊啊啊啊啊啊啊！」
^effect,motion:怳摦宲懕,value1:6,value2:-6,value3:20








^se01,file:none




％v_yuu0233
【大藏游星】
「啊啊啊啊啊啊啊啊啊啊啊啊啊！！」
^message,fontsize:27:27
^effect,motion:怳摦宲懕,value1:10,value2:-10,value3:30





％v_min0468
【柳之濑凑】
「啊啊啊啊啊啊啊啊啊啊啊啊啊啊啊啊啊――！！！！」
^message,fontsize:30:30





^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー栭_墶
^message,show:false,fontsize:24:24
^effect,motion:def
^bg02,file:none
^bg01,file:none
^music01,file:none






^include,allclear






^bg01,file:bg/BG_bl

















^include,fileend






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
