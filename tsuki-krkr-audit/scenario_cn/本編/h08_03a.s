@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"友情不变","8月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG01a","嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／サーシャ／名波七愛／山吹八千代"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG01a



















































^music01,file:BGM10





　盂兰盆节的返乡期到来后，公馆里又添了几分平静。





　专职的女仆们基本上都请假了，只有八千代小姐和几名女仆留了下来。





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG04a





　露娜大人大部分时间都在房间里集中做作业，我每天也有更多的自由支配时间了。





　我在画草图的素描本上，画起了脑海中的雏形……嗯，真有趣啊。





％v_yat0189
【山吹八千代】
「小仓小姐，暑假作业做得怎么样了？」
^chara01,file0:山吹八千代/,file1:YAT_,file2:S_,file3:0_,file4:0_,file5:01




％v_asa1660
【小仓朝日】
「嗯，基本上都做完了。现在画的服装的设计图只不过是业余爱好而已」
^face,file:朝日/ASA_F_5_0_00





　八千代小姐伸手拿过我的素描本，一页页地翻看着。





％v_yat0190
【山吹八千代】
「让的设计对你影响很大呢，小仓小姐」
^chara01,file5:04





　让……我尊敬的设计师，让·皮埃尔·史丹利。虽然在他所创办的学校里就学，但已经很久没有听过这个名字了。




％v_asa1661
【小仓朝日】
「果然能看出来啊，我也是因为憧憬他的设计，才开始学习……」
^face,file:朝日/ASA_F_5_0_05





％v_yat0191
【山吹八千代】
「看来你连他的顶级品牌的最新作也看过了啊，能感觉到你下了一番功夫」
^chara01,file5:00




％v_asa1662
【小仓朝日】
「我觉得不管做什么事，从临摹开始比较好，因为我没有什么才能」
^face,file:朝日/ASA_F_5_0_05





％v_yat0192
【山吹八千代】
「比起从头开始绘图，不如尝试去理解构造和意图，将其变成自己的东西 ，这才能对学习有所帮助」
^chara01,file5:04





％v_yat0193
【山吹八千代】
「我和瑞穗大人都是善于自我挑战的人，露娜大人和尤希尔大人则比较倾向于从头开始」





　以老师的角度，来变换对于不同类型学生的教导方式吗……好厉害的洞察力。





％v_yat0194
【山吹八千代】
「以刚刚起步的凑大人来说，悟性很快，但即便如此，进度还是很吃力」
^chara01,file5:00




％v_asa1663
【小仓朝日】
「是啊……但是，我想她也正在努力中，这样说是不是有些失礼呢」
^face,file:朝日/ASA_F_5_0_00





　八千代小姐闭口不言，只是对我微笑。要是她和我的心情一样，那就不会把凑丢在一边独自学习。





％v_yat0195
【山吹八千代】
「那么……对草图的评价，可以说出来吗？我可是很严格的哦」
^chara01,file5:02




％v_asa1664
【小仓朝日】
「嗯……还请手下留情」
^face,file:朝日/ASA_F_5_0_14





％v_yat0196
【山吹八千代】
「小仓小姐一直都在努力工作，我就温柔一点吧，那么第一张……」
^chara01,file5:00





　我递给八千代小姐的设计图，被仔细看了一遍。这些都是照自己兴趣画的图，所以质量也不低。





　和里想奈一起制作的服装我也考虑过，不过拿来给她看会被说些什么呢……之后把图送过去看看吧。






^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー拫_墶
^message,show:false
^bg01,file:bg/BG01a
^chara01,show:false











　每天都过着快乐的时光，大小姐们回来的日子到了。凑和尤希尔大人先来一步，谈论起特产的事来。





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG04a





％v_min0836
【柳之濑凑】
「哈，光是长途跋涉就累死了，虽说就在附近，但也很远啊」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file3:3_,file5:01,show:true,x:$c_left





％v_ufj0494
【尤希尔】
「嫌电车麻烦的话，坐喷气式飞机就行了」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:0_,file5:01,x:$c_right





％v_nan0121
【名波七爱】
「坐电车很好，可以和大小姐长时间待在一起，高速大巴的话就更好了」
^face,file:名波七愛/NAN_F_0_0_17





％v_min0837
【柳之濑凑】
「虽然长途跋涉挺有趣的，不过本家还是让人不自在啊，朝日你呢？」
^chara01,file5:03




％v_asa1665
【小仓朝日】
「我也回了几天家」
^face,file:朝日/ASA_F_5_0_00





％v_lun0850
【樱小路露娜】
「朝日很快就回来了，从几天前开始在接受八千代的单独辅导」
^chara01,x:$center,time:300
^chara02,x:$right,time:300
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:0_,file5:00,x:$left





％v_min0838
【柳之濑凑】
「单独……喂朝日，你试着直视我的眼睛试试？」
^chara01,file5:05




％v_asa1666
【小仓朝日】
「诶……为、为什么？」
^face,file:朝日/ASA_F_5_0_16





　听到凑说这种话，我只好和她正面对视。还是一如既往的一双美丽的眼睛啊……
^chara01,file4:1_,file5:15





％v_min0839
【柳之濑凑】
「很好……看来没做什么下流的事情。你和瑞穗关系好的话，以后就不要这么八面玲珑了」
^chara01,file5:02





％v_nan0122
【名波七爱】
「居然当着我的面和大小姐对视……可恶。现在的我的脸一定因为羡慕嫉妒恨而扭曲着」
^face,file:名波七愛/NAN_F_0_0_18











％v_sbj0061
【萨莎】
「女生之间的对视……也非常美丽呢。如今我内心产生的感情，该称之为『萌』吧」
^face,file:サーシャ/SBJ_F_0_0_05





％v_lun0851
【樱小路露娜】
「也能说是百合情结呢。对吧，百合希尔」
^chara01,file4:0_,file5:03
^chara03,file4:2_,file5:09





％v_ufj0495
【尤希尔】
「若是信口开河，还请就此打住。说起来百合是什么，不是一种花的名字吗？」
^chara02,file4:1_,file5:02





％v_nan0123
【名波七爱】
「七海不能说，这绝对不能事不关己」
^face,file:名波七愛/NAN_F_0_0_01





％v_min0840
【柳之濑凑】
「尤希带来的特产巧克力真好吃。啊啊，但是好像会变胖啊……不过还是再吃一个吧」
^chara01,motion:忋偪傚偄,file5:08





　凑明显在充耳不闻，名波小姐则露出可爱的表情暗自惋惜。





％v_lun0852
【樱小路露娜】
「所谓的百合，好像是蔷薇的反义词哦，刚才用手机查了下」
^chara03,file5:00





％v_sbj0062
【萨莎】
「蔷薇和我才是最相衬的……不，我没什么深意」
^chara01,file5:03
^face,file:サーシャ/SBJ_F_0_0_05





％v_ufj0496
【尤希尔】
「萨莎也明白这其中的含义的啊，只有我一个人不知道，真是不爽的说」
^chara02,file5:05





％v_ufj0497
【尤希尔】
「朝日，能告诉我吗，百合究竟是什么的暗喻的说？暗喻这个词是最近才学会的，就试着用了」




％v_asa1667
【小仓朝日】
「那、那那个……那个，指的是女性之间的恋爱关系。似乎男性之间会用蔷薇来表示」
^face,file:朝日/ASA_F_5_0_20





％v_ufj0498
【尤希尔】
「什么啊，说的就是瑞穗和朝日啊，那就趁热打铁……」
^chara02,file5:04





％v_min0841
【柳之濑凑】
「尤、尤希，就算心里这么想，也不能说得这么直白吧。大家要是当真了怎么办」
^chara01,file5:15





％v_lun0853
【樱小路露娜】
「这关系到瑞穗的名声问题，所以我提前说一声，她相当讨厌男人哦」
^chara03,file5:01




％v_asa1668
【小仓朝日】
「露娜大人，您这完全不算救场啊……」
^face,file:朝日/ASA_F_5_0_05





％v_nan0124
【名波七爱】
「并不是讨厌男人就会喜欢女人，只是碰巧喜欢的人是女性而已」
^chara02,file5:03
^face,file:名波七愛/NAN_F_0_0_05





％v_sbj0063
【萨莎】
「Oui。不管什么时代，爱就是诚心诚意，是值得付出一切去努力得到的东西」
^face,file:サーシャ/SBJ_F_0_0_05





％v_lun0854
【樱小路露娜】
「前段时间瑞穗和朝日一起睡觉了，摸着我的胸部说什么太大的问题，我还纳闷是怎么回事呢」
^chara03,file5:00







^chara01,file4:1_





　居然在这个时候捅娄子……而且露娜已经注意到了。即使如此也什么都没说，这就是她的温柔之处吧。
^effect,file:effect/effect01,motion:廲徴寕
^se01,file:SE135





％v_min0842
【柳之濑凑】
「朝日，能来下我的房间吗？正好有个想尝试一下的床技」
^chara01,file5:09




％v_asa1669
【小仓朝日】
「诶……请、请等等凑大人，这有很重要的理由才……」
^chara01,file5:15
^face,file:朝日/ASA_F_5_0_15
^se01,$stop





％v_min0843
【柳之濑凑】
「理由什么的无——所谓。总之呢，朝日得有段时间才能从我房间里出来」
^chara01,file5:02




％v_asa1670
【小仓朝日】
「怎、怎么能……七、七爱小姐」
^face,file:朝日/ASA_F_5_0_17

　我期待着名波小姐不会让我和凑单独待在一起……但是名波小姐一脸平静。









％v_nan0125
【名波七爱】
「大小姐……加油，七爱在这里恭候您凯旋」
^face,file:名波七愛/NAN_F_0_0_10





％v_min0844
【柳之濑凑】
「嗯，谢谢。走吧朝日」
^chara01,file2:M_,file5:00




％v_asa1671
【小仓朝日】
「请……请温柔点」
^chara03,file5:01
^face,file:朝日/ASA_F_5_0_14





％v_min0845
【柳之濑凑】
「你在说什么啊，我一直都很温柔哦？特别是对待女生的时候」
^chara01,file5:04





　也就是说，不可能对身为男生的我温柔了。惩罚，能手下留情点就好了……





％v_lun0855
【樱小路露娜】
「啊啊对了，忘记说了。今天的晚餐，是什么来着，那个超级辣的料理就拜托了啊，我吃上瘾了」
^chara01,file2:S_,file4:0_,file5:00
^chara03,file4:0_,file5:00





％v_ufj0499
【尤希尔】
「太辣的我可不吃，我的舌头和露娜不一样，很纤细的啊」
^chara02,file4:0_





％v_sbj0064
【萨莎】
「因为尤希尔大人是个光凭松露的香味，就能从很远的地方分辨出料理的美食家啊」
^face,file:サーシャ/SBJ_F_0_0_00





％v_lun0856
【樱小路露娜】
「我想到了些过分的话……不过就算是我也开不了口啊，比如说松露猪什么的」
^chara03,file4:0_,file5:03





％v_ufj0500
【尤希尔】
「唔呀啊啊啊——！我说萨莎，那是不是和美食家有点差别！？」
^effect,motion:怳摦
^chara02,motion:嬃偒,file4:0_,file5:05





％v_sbj0065
【萨莎】
「非常抱歉，尤希尔大人是可以分辨出松茸和杏鲍菇的……」
^face,file:サーシャ/SBJ_F_0_0_05




％v_asa1672
【小仓朝日】
「虽然味道有些相像，不过完全不是同一层次的……」
^chara01,file5:03
^face,file:朝日/ASA_F_5_0_05





％v_ufj0501
【尤希尔】
「要是不说点除了蘑菇之外的事情，总有一天我会把你丢在日本哦」





％v_sbj0066
【萨莎】
「能够分辨出酱鹅肝和鮟鱇鱼的肝脏，鱼子酱和鲱鱼子……怎么样呢」
^face,file:サーシャ/SBJ_F_0_0_00





％v_ufj0502
【尤希尔】
「嗯，不过算了的说。重点是，我的舌头可是很敏感的说」
^chara02,file5:08





　露娜大人看着一脸满足的尤希尔大人，面朝后方耸了耸肩。萨莎小姐也看到了吧……或许她是个天然呆吧。
^chara03,file4:2_,file5:09





％v_min0846
【柳之濑凑】
「虽然我都吃过，但价格那么贵，就觉得没那么好吃了。朝日的料理比那些美味多了」
^chara01,file4:1_




％v_asa1673
【小仓朝日】
「我、我的荣幸……不过凑大人……」
^chara01,file5:04
^chara02,file4:1_,file5:01
^chara03,file4:0_,file5:00
^face,file:朝日/ASA_F_5_0_04





％v_min0847
【柳之濑凑】
「啊，这个和那个是两码事。朝日来我的房间已经板上钉钉了」
^chara01,file4:0_





％v_lun0857
【樱小路露娜】
「凑有时候对朝日有些偏激呢……别把我的女仆玩得不能用了啊」
^chara03,file5:08





％v_nan0126
【名波七爱】
「我也想……被大小姐单方面地当成磨练技术的对象啊。小仓朝日……真让人嫉妒」
^chara01,file4:2_,file5:18,show:true,x:$c_right
^chara02,file0:none
^chara03,file0:none
^chara04,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:14,x:$c_left





　咬着手绢，一脸不甘心的名波小姐目送我们离开，凑拉着我的手，把我带到了房间。
^chara01,file2:M_





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none,show:false,x:$center
^chara04,file0:none
^music01,file:none







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG09a





　可是凑并没有动手，看来是想和我一对一地把话说清楚。
^music01,file:BGM12





％v_min0848
【柳之濑凑】
「我说啊，瑞穗可不知道小游是个男生，而利用这机会和她一起睡觉……」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:M_,file3:3_,file4:2_,file5:13,show:true,x:$center





％v_min0849
【柳之濑凑】
「没有做什么H的事情吗……？都是女生所以没关系唔嘿嘿之类的」




％v_asa1674
【小仓朝日】
「才、才没做。没做没做」
^face,file:朝日/ASA_F_5_0_17





％v_min0850
【柳之濑凑】
「我们不在的这段时间里，有没有做其它的事？比如说……约、约会之类的」
^chara01,file4:1_,file5:15





　两人一起去泳池……这算是约会吗。先不管怎么定义了，现在的凑绝对……





％v_min0851
【柳之濑凑】
「都是女生所以不算约会什么的，这种借口就免了。好了，给我说清楚」




％v_asa1675
【小仓朝日】
「一起去了泳池……说是身为偶像，要习惯别人围观的样子」
^face,file:朝日/ASA_F_5_0_05




％v_asa1676
【小仓朝日】
「首先要从两个人开始习惯，为了能够站在菲利展的舞台上……」
^face,file:朝日/ASA_F_5_0_00





％v_min0852
【柳之濑凑】
「难不成……瑞穗穿着那件泳衣？就和小游两个人？」
^chara01,file5:07




％v_asa1677
【小仓朝日】
「我……我想起来还有件急事，抱歉了凑！」
^face,file:朝日/ASA_F_5_0_17







^message,show:false
^effect,motion:廲梙傟
^se01,file:SE_懗傪偮偐傓、怳傝暐偆





　什么啊，要是能这么简单就逃跑，我就不会这么辛苦了。手腕被凑抓住了，我只好一言不发被迫坐在床上。
^chara01,file2:M_,file4:0_,file5:06
^se01,file:none,vol:0,time:2000





％v_min0853
【柳之濑凑】
「我呢……也明白自己在乱发脾气。不过喜欢的人和其她女生在一起，怎么都想不开啊」





％v_min0854
【柳之濑凑】
「一起睡觉这种事情，我本以为这只是我和里想奈的特权……结果都被赶上了」




％v_asa1678
【小仓朝日】
「对不起……凑」
^face,file:朝日/ASA_F_5_0_13





％v_min0855
【柳之濑凑】
「别跟我说对不起。我知道听你说了之后会伤心，果然如此，真弱呢，我——」
^chara01,file5:05





％v_min0856
【柳之濑凑】
「再说，瑞穗以为小游是女生……因为这一点就醋意大发，太任性了」
^chara01,file5:06
^music01,file:none





　凑坐在我身边，一直低着头，不过并没有持续多久。





％v_min0857
【柳之濑凑】
「我也对不起你呢……自己就火了。嗯，说点别的吧」
^music01,file:BGM14




％v_asa1679
【小仓朝日】
「凑……」
^face,file:朝日/ASA_F_5_0_04





％v_min0858
【柳之濑凑】
「我老家呢，是个很棒的乡下哦。你看，我拍了照片给你瞧瞧，农田啊农田啊」
^chara01,file5:00





　凑给我看的手机画面里，映出一副美丽的乡村景色。




％v_asa1680
【小仓朝日】
「真漂亮呢，这边是无法相比的，好自然……这条河，好像可以去戏水呢」
^face,file:朝日/ASA_F_5_0_07











％v_min0859
【柳之濑凑】
「虽然……其实都是在那边听说的」
^chara01,file4:2_,file5:03




％v_asa1681
【小仓朝日】
「诶……凑，你说了什么吗？」
^face,file:朝日/ASA_F_5_0_16





％v_min0860
【柳之濑凑】
「呃，我什么都没说啊。这之后得开始做暑假作业了，仅此一句哦」
^chara01,motion:桴偔,file5:04





％v_min0861
【柳之濑凑】
「要不等瑞穗回来之后，让大家都来帮忙吧。要是一个人做的话，挺费劲的」
^chara01,file4:0_





　微微吐舌微笑着的凑，真想握住那张笑脸……但是，在这关键时刻，却无法动弹。
^chara01,file4:1_,file5:14





　看着凑一边切换照片一边解说的侧脸，我想着。
^chara01,file5:00





　若是，再一次回到刚来这里的时候……或许，我会喜欢上她。





^message,show:false








^sentence,fade:cut,wait:click:2000
^message,show:false
^bg04,$base_bg,pri:900,file:motion/僔儍僢僞ー廲,rep0:bg/EC01
^chara01,file0:none
^se01,vol:0,time:2000





^sentence,fade:catch
^bg01,file:none
^bg04,file:none
^effect,clear:def
^music01,file:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
