@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"骨感和丰满","8月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG01a","花之宮瑞穂／嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／悪懞北斗／名波七愛／サーシャ"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲,wait:click:2000
^bg01,file:bg/寧愗傝懼傢傝夋柺_08寧
^bg04,file:none
^effect,clear:def
^music01,file:none





^sentence,fade:cut,wait:click:1500






^bg01,file:bg/BG_wh







































^bg01,file:bg/BG01a






^music01,file:BGM12





　进入8月后，凑要回老家。我们走出公馆来到门前，一起目送她离开。





％v_min0828
【柳之濑凑】
「柳之濑凑，出发了！过了盂兰盆节就会回来的」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:3_,file4:0_,file5:04,x:$c_left
^chara02,file0:名波七愛/,file1:NAN_,file2:S_,file3:1_,file4:0_,file5:00,show:true,x:$c_right





％v_nan0118
【名波七爱】
「小仓小姐，公馆的维护工作，等我回来之后的那段时间就交给我做吧」

　名波小姐好像非常期待与凑一起的长途旅行，看起来心情很好……看见这么愉快的名波小姐，我也安下心来了。








％v_asa1539
【小仓朝日】
「请别在意这些，我喜欢工作」
^face,file:朝日/ASA_F_5_0_06





％v_sbj0056
【萨莎】
「从踏进这座公馆开始，我们就已经是同伴了哟。请不要说那么见外的话，mademoiselle（小姐）」
^chara01,file0:none
^chara02,show:true,x:$center
^chara06,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:00,x:$right
^chara07,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:00,x:$left





％v_hok0068
【杉村北斗】
「就是，我们是互帮互助的部落……tribe，彼此都如同兄弟一般哦」
^chara06,file5:03





％v_nan0119
【名波七爱】
「就算你了说那么多让人害羞的话，这也太过于热情了」
^chara02,file5:04





％v_min0829
【柳之濑凑】
「算了算了，有这么多朋友不是挺好的嘛。七爱多说些心里话也没关系哦？」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:3_,file4:0_,file5:04,show:false





％v_nan0120
【名波七爱】
「我心扉的钥匙，是凑大小姐专用的」
^chara02,file5:01





　话虽如此，但名波小姐也并非面无表情。萨莎小姐和北斗小姐也笑了。
^chara02,file5:00





％v_ufj0483
【尤希尔】
「凑老家的特产是什么？安土城的摆设吗？（注：安土城位于滋贺县内）」
^chara02,file0:none
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:0_,file5:00
^chara06,file0:none
^chara07,file0:none





％v_sbj0057
【萨莎】
「大小姐，听说还有一种叫琵琶湖鲶的怪鱼。身长2米，比拿破仑鱼还要……（注：1.琵琶湖鲶：位于滋贺县内的琵琶湖的特产。2.拿破仑鱼：因头部呈三角学形，酷似拿破仑戴的三角学帽而得名）」
^chara07,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:01,show:false





％v_min0830
【柳之濑凑】
「没你说的那么大，它们都很老实，很少浮出水面，不然像它那样乱爬的话，也游不到竹生岛嘛（注：竹生岛，琵琶湖北部的一个岛屿）」
^chara01,file5:03,show:true,x:$c_left
^chara03,x:$c_right,time:300





　不能游过去，凑的话给人这种感觉。野生的就是好啊。





％v_ufj0484
【尤希尔】
「一瞬间在脑海里浮现出了有着巨型鱼类的秘境画面，可惜不是那样啊，空欢喜一场的说」
^chara03,file5:02





　不真正去一次就不明白那儿的好处……虽然一直想要去一次乡下，但总是没有机会。





％v_min0831
【柳之濑凑】
「我去买些茶会用的点心，和给尤希的安土城的摆设」
^chara01,file4:2_,file5:00





％v_ufj0485
【尤希尔】
「谢谢你啦，我喜欢日本的城堡的说」
^chara03,file5:04





％v_miz0346
【花之宫瑞穗】
「离这里不远的地方，有座名为小河原城的美丽城堡，要一起去看看吗？」
^chara01,x:$center,time:300
^chara03,x:$right,time:300
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:0_,file5:00,x:$left





％v_ufj0486
【尤希尔】
「好主意……虽然我很想这么的说。不过露娜不是在努力地画设计图吗？我也不能输给她呢」
^chara03,file4:1_,file5:01





％v_sbj0058
【萨莎】
「虽说不用在菲利展上展出，不过需要学习的东西还有很多呢」
^chara07,file5:05





％v_min0832
【柳之濑凑】
「在春假里一口气搞定嘛，就是有这种甜头，我才能提起干劲」
^chara01,file4:0_,file5:04





％v_ufj0487
【尤希尔】
「不论何事都要严加管束，放慢节奏也很重要的呢。嗯，像束腰一样」
^chara03,file5:00




％v_asa1540
【小仓朝日】
「尤希尔大人是穿着束腰才有这种身材吗？」
^face,file:朝日/ASA_F_5_0_16





％v_ufj0488
【尤希尔】
「没哦？我就算不做什么，腰围也会自动缩小」
^chara03,file4:0_






^message,show:false
^chara04,motion:桴偔,file4:2_,file5:05
^se01,file:SE138





％v_miz0347
【花之宫瑞穗】
「尤希……那是对我的嘲笑吗？虽然我觉得不是那种事，但以防万一还是先问问」
^chara04,file5:06





％v_ufj0489
【尤希尔】
「我可没那么想……不过瑞穗，这个夏天你的腰围还是减掉2公分比较好的哦」
^chara03,file5:02
^se01,file:none





％v_sbj0059
【萨莎】
「小姐，您的话语犹如银色小刀一般犀利，还是请收回刀鞘里为好」
^chara01,show:false
^chara03,show:false
^chara04,file5:03,show:false
^chara06,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:05,x:$c_right
^chara07,file5:01,show:true





％v_hok0069
【杉村北斗】
「呜啦啦啦啦啦！」
^effect,motion:怳摦宲懕
^chara06,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:09,show:true
^se01,file:SE114





　发出凶猛威吓声的北斗小姐，牵制着萨莎小姐，看来两人势均力敌呢。





％v_min0833
【柳之濑凑】
「啊哈哈……丢下尤希和瑞穗离开，总有些不放心呢」
^effect,motion:def
^chara01,file4:0_,file5:03,show:true
^chara03,show:true
^chara04,file4:1_,show:true
^chara06,show:false
^chara07,show:false
^se01,file:none,vol:0,time:2000





％v_miz0348
【花之宫瑞穗】
「只要腰围减掉2公分就行了吧……？我明白了，你的挑战我就收下了」
^chara04,file4:2_,file5:05





％v_ufj0490
【尤希尔】
「不过就算减掉2公分，也远远不及我的尺寸啦，哦呵呵呵呵！」
^chara03,file5:04





％v_min0834
【柳之濑凑】
「既然连朝日也说瑞穗的身材不错，保持现状不也挺好的吗？」
^chara01,file5:00





％v_miz0349
【花之宫瑞穗】
「是、是吗……？朝日，那么……好害羞啊……」
^chara04,file5:12




％v_asa1541
【小仓朝日】
「啊……对、对不起。虽说是我的想法比较单纯，但是在瑞穗大小姐不在场的情况下说出那种话……」
^face,file:朝日/ASA_F_5_0_23





％v_ufj0491
【尤希尔】
「怎么回事，这场闹剧。明明是要送凑出行，把主角摆在一边想做什么的说？」
^chara03,file5:05





％v_sbj0060
【萨莎】
「差不多该出发了。凑大小姐，七爱，请上车」
^chara07,file5:00





％v_min0835
【柳之濑凑】
「嗯，谢谢。那就再见了，大家要和睦相处等着我回来啊。尤希，不能和露娜或着瑞穗吵架哦」
^chara01,file4:2_





％v_ufj0492
【尤希尔】
「不用担心，我本来就不喜欢争来争去。萨莎，别失礼数啊」
^chara03,file4:1_,file5:00






^se01,file:SE401





　萨莎小姐护送凑和名波小姐坐上车的后座之后，自己坐上了驾驶座。
^chara01,file0:none
^chara03,x:$c_right,time:300
^chara04,x:$c_left,time:300
^se01,file:none






^chara03,file4:0_
^chara04,file4:0_,file5:00
^se01,file:SE402





　她对我眨了眨眼睛后，加速离开了。





　光这样看，非常帅气啊。虽然我也不好说别人的事情，不过这个世上真是有各式各样的人啊。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara03,file0:none
^chara04,file0:none
^music01,file:none
^se01,file:none







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG08a
^music01,file:BGM01





　没有出来送行的露娜大人，坐在桌边读书，就连我进来也没抬过头。





％v_lun0796
【樱小路露娜】
「没有凑她们在……房子里也变安静了呢」
^chara05,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:0_,file5:00




％v_asa1542
【小仓朝日】
「只有两周而已，不久就会热闹起来的」
^face,file:朝日/ASA_F_5_0_00





　听完我说的话，露娜大人微微抬起了头。脸上的表情和平时一样刚强。





％v_lun0797
【樱小路露娜】
「说的也是。要想联系的话随时都能联系上，我打声招呼也会立刻飞过来吧」
^chara05,file5:02




％v_asa1543
【小仓朝日】
「露娜大人……您是怎么了？」
^face,file:朝日/ASA_F_5_0_01





　凑和瑞穗大人，需要回本家才要利用这个假期离开……可是对于露娜大人来说，这里就是她所有的家。





％v_lun0798
【樱小路露娜】
「想要见见父母……并非如此，虽然被吩咐过了，要去露个面」
^chara05,file5:01





％v_lun0799
【樱小路露娜】
「当着八千代的面，盂兰盆节还是回去比较好吧。可是，就算回去了也没事可干」
^chara05,file5:02





％v_lun0800
【樱小路露娜】
「那还不如一边盯紧市场，一边考虑新的设计来得有趣」
^chara05,file4:2_,file5:01





％v_lun0801
【樱小路露娜】
「所以，你无需在意我。有需要的时候我会叫你，除此之外的时间你自由活动也没关系」
^chara05,file5:04




％v_asa1544
【小仓朝日】
「我……要陪在露娜大人身边」
^face,file:朝日/ASA_F_5_0_00





％v_lun0802
【樱小路露娜】
「你这么说是你的自由。不过我说了，只有在需要的时候」
^chara05,file5:00





　露娜大人再次埋头阅读。不过，她的视线并没有追随着文字，而是朝着这边窥探。





％v_lun0803
【樱小路露娜】
「算、算了……什么，那个，我很高兴你能有这份心，不过给予休息也是雇主的义务」
^chara05,file4:0_,file5:12




％v_asa1545
【小仓朝日】
「谢谢您，露娜大人」
^face,file:朝日/ASA_F_5_0_00





％v_lun0804
【樱小路露娜】
「你也抓紧闲暇时间，适当地休息下吧。这期间无论你做什么，都不需要对我感到内疚」
^chara05,file5:00





％v_lun0805
【樱小路露娜】
「上午你还是帮助大家解决作业吧……之后就随你喜欢的来吧」
^chara05,file5:02




％v_asa1546
【小仓朝日】
「我明白了」
^face,file:朝日/ASA_F_5_0_07





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara05,file0:none
^music01,file:none







^sentence,fade:rule:300:wipe_14:$00
^bg01,file:bg/BG30a





　上午，我和大小姐们一同解决暑假作业，和优秀的两人在一起，进展也很快。
^music01,file:BGM13





^message,show:false
^bg01,file:bg/BG_wh






^bg01,file:bg/BG04a





％v_lun0806
【樱小路露娜】
「呜哈……啊啊，抱歉，午后就有些困了」
^chara05,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:0_,file5:06





　午餐后，露娜大人喝了半杯左右的红茶，就一脸困意地揉了揉眼睛。





％v_ufj0493
【尤希尔】
「我也回房间休息吧……哈啊」
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:0_,file5:06,show:false





　掩着哈欠，尤希大人用手帕压了压眼角的泪水，回了自己房间。





％v_miz0350
【花之宫瑞穗】
「露娜和尤希要午睡？那我能带着朝日出门，傍晚再回来吗？」
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:0_,file5:02
^chara05,x:$c_right,time:300





％v_lun0807
【樱小路露娜】
「说得这么急……啊啊，带她出门这件事情本身没问题」
^chara05,file5:01





％v_lun0808
【樱小路露娜】
「不过休息的女仆太多了，人一少就会……」
^chara05,file5:02





％v_hok0070
【杉村北斗】
「我就留在公馆里吧。只要我的双眼一日不瞎，这里就是圣域」
^chara06,file5:03





％v_lun0809
【樱小路露娜】
「嗯，那就拜托了。瑞穗就交给朝日她吧，身为大藏家的女仆，防身术还是学过的吧？」
^chara05,file5:00





％v_miz0351
【花之宫瑞穗】
「不，由我来保护朝日。花之宫家的人都以文武双修为信条」
^chara04,file5:00





　我小的时候，就被教了各种防身术。一旦遇到危险，身体会条件反射般做出反应的。





％v_lun0810
【樱小路露娜】
「那么，你们要去哪里？这一点我还得问问吧」
^chara05,file5:02





％v_miz0352
【花之宫瑞穗】
「我想和朝日一起去游泳池。为了站在菲利展的舞台上，所以需要不同的思想准备」
^chara04,file4:2_,file5:04





％v_lun0811
【樱小路露娜】
「哦……那我可以理解，不过在泳池里能做怎样的思想准备」
^chara05,file4:2_,file5:01





　露娜一副愉悦的样子问道。瞅到一边的我时，她便露出了小恶魔的模样。





％v_miz0353
【花之宫瑞穗】
「因为偶像必须要习惯旁人的视线，所以首先，要习惯女生之间的视线」
^chara04,file5:00





％v_lun0812
【樱小路露娜】
「嗯，那的确很有必要。不过，我觉得要是让朝日完全舍弃了羞耻心的话，那就没意思了」
^chara05,file5:00





％v_lun0813
【樱小路露娜】
「要是习惯到毫无廉耻地穿着H的泳装，对男人们眉来眼去的话也很不妙啊」
^chara05,file4:0_




％v_asa1547
【小仓朝日】
「说说说、说什么呢大小姐！？」
^effect,motion:怳摦
^face,file:朝日/ASA_F_5_0_35
^se01,file:SE136





％v_miz0354
【花之宫瑞穗】
「并不是要舍弃羞耻心哦，而是希望能习惯表现自己……因为朝日很优雅」
^chara04,file5:02
^se01,file:none,vol:0,time:2000





　瑞穗大人要说那些吗……明明自己就是现实中优雅的大和抚子。





％v_lun0814
【樱小路露娜】
「也是呢，战战兢兢的模特容易被玩坏的。以我最低限度的气量来看，比基尼是可以的。但别用贝壳啊，容易让别人发笑」
^chara05,file5:01




％v_asa1548
【小仓朝日】
「那个……您在期待着吗？露娜大人」
^face,file:朝日/ASA_F_5_0_05





％v_lun0815
【樱小路露娜】
「那还用说，反正是别人的事情。主人闲下来时，给主人找乐子也是女仆的职责嘛，好好干啊」
^chara05,file4:2_,file5:09





％v_miz0355
【花之宫瑞穗】
「虽然我也很害羞，但和朝日在一起我会加油的，齐心协力以偶像为目标吧」
^chara04,file4:0_,file5:10




％v_asa1549
【小仓朝日】
「我明白了……」
^face,file:朝日/ASA_F_5_0_14





　垂头丧气的我接受了瑞穗大人的外出邀请，露娜大人也正在兴头上，我实在是无计可施。





％v_lun0816
【樱小路露娜】
「可以的话拍些照片回来，我想看看」
^chara05,file4:0_,file5:00





％v_hok0071
【杉村北斗】
「大小姐身穿泳装的照片……是该阻止呢，还是该为大小姐结交了如此的朋友而感到高兴呢……唔哇哇哇哇！」
^chara04,x:$center,time:300
^chara05,x:$right,time:300
^chara06,file5:05,show:true,x:$left





％v_miz0356
【花之宫瑞穗】
「真是的……不要一兴奋就唱战歌啊」
^effect,motion:怳摦宲懕
^chara04,file5:03
^chara06,file5:19





％v_hok0072
【杉村北斗】
「真是非常抱歉，身体已经被部落的本能浸染了」
^effect,motion:def
^chara06,motion:桴偔,file5:06





％v_lun0817
【樱小路露娜】
「什么嘛，原来不会因为穿了男装而变得看到女性身体就会害羞啊？本来以为会是有趣的点子，真扫兴」
^chara05,file5:01











％v_hok0073
【杉村北斗】
「在说起害羞的感情问题之前，目睹主人肌肤可是自戳双目的重罪。你这个罪人就给我在暗黑世界的底层徘徊爬行吧」
^chara06,file5:05





％v_miz0357
【花之宫瑞穗】
「不要说得那么恐怖嘛，自己伤害自己是绝对不行的。这是身为主人的要求」
^chara04,file4:2_





％v_hok0074
【杉村北斗】
「啊……我如此身份却能得到您的关怀，我那脆弱的心脏就好像美国毒蜥般悸动着」
^chara06,motion:嬃偒,file5:11
^se01,file:SE134





％v_lun0818
【樱小路露娜】
「像你这样的人物为什么会侍奉花之宫呢，真是不可思议啊……太过自由了吧」
^chara05,file5:02
^se01,file:none





％v_hok0075
【杉村北斗】
「我家是世代侍奉花之宫家的一族。在侍奉花之宫之前，很多人都会踏上修行的旅途」
^chara04,file4:1_,file5:00
^chara06,file5:03





％v_hok0076
【杉村北斗】
「我那受人敬爱的堂姐，是位臂力过人、在西班牙当了斗牛士后就回国的女性 」
^chara06,file5:00





　形容女性臂力过人，我简直孤陋寡闻无法想象啊。是指肌肉发达吗……如果是这样还蛮帅的呢。





％v_miz0358
【花之宫瑞穗】
「说起来，那是侍奉本家的……阿尔罕布拉小姐吧？（注：指的是Navel作品《世界征服彼女》里的阿尔门朵拉，本名杉村近卫，花之宫亚子的女仆）」
^chara04,file4:0_,file5:00





％v_hok0077
【杉村北斗】
「非常接近了，不过还是有些区别的，虽然不需要特意修正」
^chara06,file5:06





％v_lun0819
【樱小路露娜】
「大概也不是什么日本人的名字吧……行动代号吗，身为名家倒是很有新意呢。我也给朝日取个什么名吧」
^chara05,file5:01





％v_miz0359
【花之宫瑞穗】
「如果取个有点偶像味道的名字的话，『浓朝（kokuasa）』怎么样呢」
^chara04,file5:02
^chara06,file5:00





％v_hok0078
【杉村北斗】
「嗯，给人一种浓郁度（koku）很低（asa）的咖喱的感觉，好名字……大、大小姐，请不要用那种眼神看着我，我犯病起来会变得很想从公馆屋顶跳下去的」
^chara04,file5:01
^chara06,file5:00





　虽然瑞穗大人像平常一样微笑着，不过对北斗小姐身上那微妙的变化我还是明白一些的……并且时不时打心底里感到害怕着。
^chara04,file4:1_
^chara06,file5:06





％v_lun0820
【樱小路露娜】
「绰号的话……狐仙（kokkurisan）或者早餐面包（asapan）也很不错吧？」
^chara05,file5:02





％v_miz0360
【花之宫瑞穗】
「不愧是露娜，能想出来这么可爱的绰号。早餐面包，我觉得这印象不错啊」
^chara04,file5:04





　狐仙才是我的自信之作啊，露娜大人一脸复杂的表情。早餐面包让人感觉像是播音员。
^chara06,file5:00





％v_miz0361
【花之宫瑞穗】
「不过……还是朝日原来的名字最可爱呢，我都想为给你取名的父母表示感谢呢」
^chara04,file4:0_




％v_asa1550
【小仓朝日】
「谢、谢谢……」
^face,file:朝日/ASA_F_5_0_23





　虽然这并不是父母给我起的名字，不过能够得到瑞穗大人的中意我很高兴。不知道对大藏游星这个名字怎么看呢……这种事不能去想。





％v_miz0362
【花之宫瑞穗】
「露娜被人叫过绰号吗？」
^chara04,file4:2_,file5:01





％v_lun0821
【樱小路露娜】
「啊啊，在网上被熟人……我说，自己说出来很不好意思啊」
^chara05,file5:01




％v_asa1551
【小仓朝日】
「露娜酱，吧」
^face,file:朝日/ASA_F_5_0_06
^chara05,file5:11





％v_lun0822
【樱小路露娜】
「什……喂、喂朝日！居然敢羞辱主人了，我会报复你的！」
^chara05,motion:嬃偒,file5:13





％v_miz0363
【花之宫瑞穗】
「露娜酱……非常可爱呢，不知能否和取这名字的人聊聊天呢」
^chara04,file5:04





％v_lun0823
【樱小路露娜】
「啊，她也是朝日认识的人，想聊的话什么时候都可以」
^chara05,file4:2_,file5:05





％v_miz0364
【花之宫瑞穗】
「朝日，下次能介绍给我认识下吗？从本家回来之后也行」
^chara04,file4:0_,file5:00




％v_asa1552
【小仓朝日】
「好、好的……我知道了。既然瑞穗都这么说了，那务必和里想奈大人一起……」
^face,file:朝日/ASA_F_5_0_00





　露娜大人没有放过那一句，啪地挑了眉毛盯着我。
^chara05,file5:08





％v_lun0824
【樱小路露娜】
「哦哦……什么时候亲密到互相直呼名字的程度了啊？」
^chara05,file5:05





％v_miz0365
【花之宫瑞穗】
「这是我的请求，请随便叫吧。长久以来的愿望，终于在前天实现了」
^chara04,file5:04





％v_lun0825
【樱小路露娜】
「不要一有机会就接近我家的女仆……费洛蒙过多吗？（注：费洛蒙：一种由动物体分泌出来且具有挥发性的化学物质，它可使同种动物在不同个体之间，透过嗅觉的作用而传递讯息，产生行为或生理上的变化）」
^chara05,file4:0_,file5:06





％v_hok0079
【杉村北斗】
「从朝日身上总是散发着无法抹去的优雅。你其实有着高贵的身份却勉强做着女仆的工作。虽然这些都是我个人的妄想而已」
^chara06,file5:03







^effect,motion:怳摦
^se01,file:SE135




％v_asa1553
【小仓朝日】
「那、那种事情……我只是区区一名侍奉大藏家的女仆而已」
^face,file:朝日/ASA_F_5_0_20





　占卜的结果挺准的，北斗小姐的直觉不能忽视啊……一瞬间我以为暴露了，很准确的妄想啊。
^se01,file:none





％v_lun0826
【樱小路露娜】
「不过费洛蒙过多才有意思，就随你们便吧，不是以偶像为目标吗？」
^chara05,file4:2_,file5:09




％v_asa1554
【小仓朝日】
「瑞穗大人并没有以那方面的偶像为目标……」
^face,file:朝日/ASA_F_5_0_05





％v_miz0366
【花之宫瑞穗】
「就以这之后……要在泳池教会朝日的事情来看，我也无法否定存在那一方面，有写真偶像的这种说法」
^chara04,file5:00





％v_hok0080
【杉村北斗】
「修行结束回来的朝日，要是释放出更多的费洛蒙的话……我该怎么办才好呢」
^chara06,file5:12





％v_lun0827
【樱小路露娜】
「那个时候就给我坠入爱河吧」
^chara05,file5:00





％v_miz0367
【花之宫瑞穗】
「对啊，偶像就是要让粉丝们坠入爱河」
^chara04,file5:04





％v_hok0081
【杉村北斗】
「我是花之宫家的管家，被别人家的人迷得神魂颠倒这种事情……不，但是……」
^chara06,file5:11





％v_lun0828
【樱小路露娜】
「我看你在很认真地烦恼这件事，是我的错觉吗……？朝日，别诱惑别人家的管家太过头啊」
^chara05,file4:2_,file5:08





％v_miz0368
【花之宫瑞穗】
「北斗是女性，所以我无须担心……不过你的心情我可以理解。我也曾经看着朝日而心里小鹿乱撞过」
^chara04,file4:2_,file5:03
^chara06,file5:00





％v_lun0829
【樱小路露娜】
「瑞穗……你对朝日的感情是友情吗？你要是出柜也没关系哦 」
^chara05,file4:0_,file5:01





％v_miz0369
【花之宫瑞穗】
「你、你在说些什么啊……露娜真是的，即使对方是同性也会觉得漂亮啊，看入迷这种事情也是存在的吧？」
^chara04,file4:1_,file5:13
^chara06,file5:07





％v_lun0830
【樱小路露娜】
「我也没说没有吧，也许你会觉得我自我意识过剩，不过想比我还漂亮的话，难度很大哦」
^chara05,file4:2_,file5:02





％v_miz0370
【花之宫瑞穗】
「那也没错啊……但、但是，朝日也有朝日的魅力哦」
^chara04,file5:01





％v_lun0831
【樱小路露娜】
「除了我之外，我也要说说瑞穗你的外貌，你那胸部真的是超规了吧，穿着和服也很难受吧」
^chara05,file4:0_





％v_hok0082
【杉村北斗】
「您这么侮辱大小姐的身材可以吗？露娜大人，我一直认为您和尤希尔大人不是一伙的……」
^chara06,file5:05





　北斗小姐刚摆出一副印第安战斧的架势，就被瑞穗大人抬起的手制止了。
^chara04,file5:03
^chara06,file5:07





％v_lun0832
【樱小路露娜】
「长着瑞穗这样的胸部，要是以穿着泳装的姿态被灌输偶像的心得什么的话，我才会更加不愉快吧」
^chara05,file4:2_,file5:08





％v_miz0371
【花之宫瑞穗】
「朝、朝日……我并不是想那样啊，我一直憧憬身材修长的偶像」
^chara04,file4:2_,file5:13
^chara06,file5:00




％v_asa1555
【小仓朝日】
「不、不。我觉得，瑞穗大人的身材就很好……啊」
^face,file:朝日/ASA_F_5_0_18





％v_lun0833
【樱小路露娜】
「你也觉得巨乳比较好吗……叛徒。背着我做让胸部变大的体操也好，用葛根也好，怎么试都可以」
^chara05,file4:0_,file5:05





％v_hok0083
【杉村北斗】
「胸部这种东西也没什么难的嘛，违反我的意愿就嘭嘭地鼓起来了，很麻烦的」
^chara06,file5:06







^message,show:false
^effect,motion:墶梙傟
^chara05,file4:2_,file5:06
^se01,file:SE138





％v_lun0834
【樱小路露娜】
「仆从和主人穿一条裤子，如果不想真的惹我生气的话，就不要再说下去了」
^chara05,file5:05





％v_miz0372
【花之宫瑞穗】
「北斗绑着裹胸布嘛，真担心会不会变型……」
^chara04,file4:1_,file5:06
^se01,file:none





％v_hok0084
【杉村北斗】
「哈……我的情况，只有这样才能安心」
^chara06,file5:01





　北斗小姐是为了治好瑞穗大人的男性恐惧才女扮男装的啊。但是，瑞穗大人知道我的性别之后，我觉得就没什么意义了。





　这种事情北斗小姐也应该明白吧……眼下的状况，她是怎么考虑的呢。





％v_hok0085
【杉村北斗】
「那么……虽然还有些恋恋不舍，但谈话的时间就到此为止吧。朝日，大小姐就请拜托你照顾了」
^chara04,file4:0_,file5:00
^chara05,file4:0_,file5:01
^chara06,file5:03





％v_lun0835
【樱小路露娜】
「慢慢地挖掘全新的魅力吧，我家这位高傲的战士会保护你的」
^chara05,file4:2_,file5:09





％v_hok0086
【杉村北斗】
「请交给我吧。我的黑鹰格斗术不管是对空还是对地都是无敌的，啊哇哇哇哇！」
^chara06,file5:01





％v_miz0373
【花之宫瑞穗】
「可以的话，正常点就好了」
^chara04,file4:1_,file5:00
^chara06,file5:09





％v_hok0087
【杉村北斗】
「明白了」
^chara06,file5:13





　蓄势待发的北斗小姐一瞬间老实了下来。看到这一幕的露娜大人，捂着嘴笑了。





^message,show:false







^sentence,fade:cut,wait:click:2000
^bg04,$base_bg,pri:900,file:motion/僔儍僢僞ー廲,rep0:bg/EC01
^chara04,file0:none
^chara05,file0:none
^chara06,file0:none
^se01,vol:0,time:2000





^sentence,fade:catch
^bg01,file:none
^bg04,file:none
^effect,clear:def
^music01,file:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
