@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"细剑VS战斧","4月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂／山吹八千代／名波七愛／サーシャ／悪懞北斗"
\if,ResultBtnInt[0]==1\then
	\scp,sys	\lk,0
	\sub,@@!Avg_Create
	^include,allset
	\cal,AVG_SceneOnSkip=1
	\jmp,@@SecneBack
\end
\end





^include,allset

















































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG13a
^chara01,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:02






^music01,file:BGM50











％v_yat0111
【山吹八千代】
「今天先从灯笼袖开始，首先从袖子的侧面往下走0.5～1cm，接着从中心线每隔1～1.5cm取点，然后从那儿开始再一次以同样的间隔取点」






^chara01,file5:01





％v_yat0112
【山吹八千代】
「接下来决定衣褶部分，这个开口的位置会因你设计的袖口大小而改变，其大小是到袖头曲线的四分之三，其位置把袖端中心线分割成三等份……」











　八千代小姐，明明应该是第一次担任讲师，但却讲的有模有样。
^chara01,file0:none





　菲利亚女子学院在入学考试的阶段，就会判断考生是否拥有服装设计的基础知识。因此，之前我接受家庭教师指导时三个月才学到的知识点，在学校里不到一个月便迅速地讲完了。





　通过普通考试入学的人们都事先学过一些，而我也学过一些基础，所以跟得上。与其说是在学习新东西，更像是温故而知新的感觉。





　虽说是自学，但露娜大人不愧是八千代小姐亲传，对上课的速度节奏毫不在意。有问题的是其他的大小姐们。





　既有无法跟上课程，因而一边让女仆教导一边上着课的学生，也有一个星期就早早放弃，把所有课业都交给女仆去做的学生。





　这种事之前就在某种程度上预料到了，所以并没什么大不了的，我在意的是与我们同住的两人。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:02,show:false,x:140,time:0







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG13a
^chara01,show:true
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:01,x:1140
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:06,x:465
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:01,x:815











％v_min0327
【柳之濑凑】
「呜，呜，好难……上课的进度太快啦……」
^message,show:false











％v_miz0135
【花之宫瑞穗】
「没想到进度会如此之快。和在日式裁剪上所学的课程完全不同呢……单单纸样的种类就这么丰富，别说要复习每天所学了，光是预习明天的内容就让人竭尽全力了」
^chara04,file4:1_,file5:03











％v_lun0383
【樱小路露娜】
「快不也很好嘛。不是去等待落后者的步伐，而是去配合先行者的做法，我并不讨厌」
^chara01,file5:00





　虽然这正是哥哥大人的做法，但似乎与露娜大人的性格也很合得来，明明是按我学习时数倍的速度在进行着。











％v_lun0384
【樱小路露娜】
「话虽如此，我也不想上这么多纸样和缝纫之类的课程。我倒是希望这些课的进度能翻倍，从而再增加些服装设计图绘制的课程」
^chara01,file5:01





^sentence,fade:cut
^chara03,file4:2_,file5:05





^sentence,wait:click:300
^chara03,ay:250,time:300





％v_min0328
【柳之濑凑】
「不要啊啊啊啊……要死了……」
^chara03,motion:傇傞傇傞塱媣,ay:500,time:300





％v_lun0385
【樱小路露娜】
「不会死，把所有注意力集中到课程上吧。凑的脑袋并不笨，记住老师说的话，拼命盯着黑板上的文字就能跟上，干脆别眨眼也别呼吸了」
^chara01,file5:05





^chara03,motion:0





^sentence,fade:cut
^chara03,file5:06





％v_min0329
【柳之濑凑】
「下次努力看看……试着屏住呼吸」
^chara03,ay:0,time:300





％v_lun0386
【樱小路露娜】
「开玩笑的，抱歉了。就是说要以那样的气势去面对课程」
^chara01,file4:0_,file5:01





％v_min0330
【柳之濑凑】
「但实际上哦？上课时的露娜和尤希，真是集中得让人觉得『是不是完全没眨过眼啊？』。而且一句话也不说」
^chara03,file4:0_





　这点我也很意外，当然，我从没觉得她们是那种一边讲话一边听课的不认真的学生，但因为两人都是一旦开口就停不下来的类型，所以那沉默不语专心学习的身姿总让人觉得有点恐怖。





　不，不可以说是恐怖。这是学生应有的正确样子。





％v_ufj0257
【尤希尔】
「因为露娜不会向你提任何问题，朝日很轻松的说。嘛，当然，本小姐也不会赶不上课程进度呢」
^chara02,file5:00











％v_sbj0026
【萨莎】
「小姐，句尾变成了出云腔了哦」
^chara01,file4:2_,file5:02
^chara03,file5:02
^chara05,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:05,show:false





％v_sbj0027
【萨莎】
「我也没什么可以教大小姐的，好无聊。上课的内容也都是些曾经学过的」
^chara05,file5:00




％v_asa0502
【小仓朝日】
「啊，萨莎小姐也有学习服装制作的经验啊。我也是」
^chara05,file0:none
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:06,show:false





^sentence,fade:cut
^chara03,file5:03





^sentence,wait:click:200
^chara03,x:640,time:200





^sentence,wait:click:50
^chara03,pri:580,time:0





^sentence,wait:click:200
^chara03,x:465,time:200





％v_min0331
【柳之濑凑】
「真的吗？朝日，教我。露娜你自己能行，那么可以把朝日借我用一下吗？」
^chara01,file5:01
^chara03,file2:M_





　凑顺势把手挽了过来，打开了记下刚才讲课内容的笔记本。
^effect,motion:墶徴寕
^se01,file:SE207





％v_min0332
【柳之濑凑】
「好了。我会奉上以土豆为原料制成的棒状点心的，所以就请你用通俗易懂的语言教教我吧？」
^chara03,file5:00
^chara04,file5:04





％v_ufj0258
【尤希尔】
「什么东西的说？日本的点心的说？」
^chara02,file2:M_,file5:07





％v_miz0136
【花之宫瑞穗】
「这是什么呢？」
^chara04,file2:M_,file5:07
^se01,file:none





％v_min0333
【柳之濑凑】
「尤希是瑞士人就算了，瑞穗一直生活在日本居然也不知道啊……」
^chara03,file4:2_,file5:07





　啊，不知什么时候称呼不加「同学」了。





^sentence,fade:cut
^chara03,file5:04





％v_min0334
【柳之濑凑】
「一般在便利店都有的卖哦？好，请品尝吧」
^chara03,x:540,time:200





^sentence,fade:rule:50:wipe_18
^bg02,file:bg/BG_wh
^chara01,file0:none
^chara02,show:false
^chara03,file0:none
^chara04,show:false
^se01,file:SE813






^sentence,fade:rule:50:wipe_18
^bg02,file:bg/BG_bl





％v_hok0024
【杉村北斗】
「Pow！」
^message,fontsize:29:29
^bg02,file:none
^chara02,show:true,x:890,time:100
^chara04,motion:傉傞傉傞,show:true,x:390,time:100,speed:300
^chara06,motion:桴偔,file0:北斗/,file1:HOK_,file2:M_,file3:0_,file4:0_,file5:03,x:140,speed:200





％v_ufj0259
【尤希尔】
「哎呀，虽然又咸又辣但很好吃的说。只是稍稍有点硬的说」
^message,fontsize:24:24
^chara02,file5:00





　凑递出的土豆制点心，被北斗小姐用手一下挡住了，没有送到瑞穗大人那里。尤希尔大人一边用萨莎小姐递过来的纸巾包住，一边咯吱咯吱地吃着。
^se01,file:none





％v_hok0025
【杉村北斗】
「柳之濑大小姐，不好意思。之前跟负责公馆饮食的小仓小姐也说过，不能让含有糖精等食品添加剂的东西被瑞穗大小姐摄入吸收」
^chara06,file5:01





％v_ufj0260
【尤希尔】
「很好吃的说」
^chara02,file5:02





　尤希尔大人咯吱咯吱地吃着，一个人吃光了盘子里一半的量。
^chara02,motion:傉傞傉傞,speed:300





％v_miz0137
【花之宫瑞穗】
「莫非这个就是名为F记炸薯条的东西吗？（注：此处为M记，即麦当劳的恶搞）」
^chara04,file4:2_,file5:04




％v_asa0503
【小仓朝日】
「很遗憾，恐怕不是」
^chara07,file5:03





％v_miz0138
【花之宫瑞穗】
「我也想尝一尝」
^chara04,file5:03





^sentence,wait:click:200
^chara06,x:190,time:200





％v_hok0026
【杉村北斗】
「不可以，小姐。在小姐的饮食上，我杉村北斗被施以严令，必须进行彻底管理」
^chara04,file2:S_
^chara06,file2:S_





％v_hok0027
【杉村北斗】
「在我骑着野牛驰骋在大草原的时候，部族的人们只吃大自然赐予的恩惠。即便是住在同一个国家，他们与爱吃热狗的移民们从身体构成上都是不同的」
^chara06,file5:04





％v_ufj0261
【尤希尔】
「是这样的吗？但是瑞穗身上的肉比我要多啊。这时候，形容对方体型的日语是什么来着……」
^chara02,file2:S_,file5:03





％v_ufj0262
【尤希尔】
「[rb,胖子,肥猪]？」
^chara02,file5:02
^music01,clear:def,file:none






^sentence,fade:cut,wait:click:1000
^bg01,imgfilter:nega
^chara02,imgfilter:nega
^chara04,file5:07,imgfilter:nega
^chara06,file5:09,imgfilter:nega
^se01,file:SE149





　呜哇，好可怕！总是威风凛凛的北斗小姐，表情居然崩坏到这种地步，还是第一次见到。
^bg01,imgfilter:none
^chara02,imgfilter:none
^chara04,imgfilter:none
^chara06,imgfilter:none





^sentence,fade:cut
^chara06,file5:05





％v_hok0028
【杉村北斗】
「让，让梅尔伯爵家的大小姐，你刚才说什……？你说瑞穗大小姐是……胖、胖、胖子……！？」
^chara06,motion:傇傞傇傞塱媣,speed:300
^music01,file:BGM20





^chara06,motion:0





％v_ufj0263
【尤希尔】
「是啊，是[rb,胖子,肥猪]的说。瑞穗比我更[rb,肥,胖]的说啊。啊，形容比自己身材更火爆的人的日语，是[rb,胖子,肥猪]没错的吧？如何的说？[rb,瑞穗,肥猪]是胖子的说？」
^chara02,file5:09





％v_min0335
【柳之濑凑】
「呜哇，外国人真厉害……那个呢，在日本这个词被认为是侮辱人的话，不能这么用哦。话说比尤希更苗条的人也没多少啊……胸部明明那么大，腰围是多少来着？」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:03,show:false
^face,file:柳ヶ瀬湊/MIN_F_0_0_03
^se01,file:none






^chara03,file0:none





％v_ufj0264
【尤希尔】
「54的说」
^chara02,file5:01





　听到那声音，应该已经知道了尤希尔大人尺寸的同班同学们也回过头来了。露娜大人大概是很痛恨这种体型的话题，她正眺望着窗外的麻雀并向它们问道「在天空翱翔的你们，会去抬头仰视太阳吗？」。
^se01,file:SE311
^se02,file:SE312





^sentence,fade:cut
^chara02,file5:00





　夸耀着奇迹般的三围尺寸的瑞士贵族，正在嘎吱嘎吱嘎吱嘎吱地吃着土豆制成的点心，只剩下两根了。
^chara02,motion:桴偔,speed:200





％v_ufj0265
【尤希尔】
「说来，昨天称了一下体重，又轻了……感觉胸部好像要变小了，有点害怕的说。话说这个点心没有了的吗？我好像还能再吃下一箱的说」
^chara02,file5:03





％v_miz0139
【花之宫瑞穗】
「唔，嗯……我也想吃啊，但因为北斗说不可以……真是可惜」
^chara04,file5:03
^se01,file:none
^se02,file:none





％v_ufj0266
【尤希尔】
「会变胖的，所以还是不要吃比较好的说。再这么吃下去就肥……好悬的说。好像还有一个跟它发音很像的词语……披萨？对，瑞穗就会变得披萨的说」
^chara02,file5:02





^sentence,fade:cut,wait:click:500
^bg01,imgfilter:nega
^chara02,imgfilter:nega
^chara04,imgfilter:nega
^chara06,file5:09,imgfilter:nega
^se01,file:SE149





^sentence,wait:click:100
^bg01,imgfilter:none
^chara02,imgfilter:none
^chara04,imgfilter:none
^chara06,imgfilter:none





^sentence,wait:click:300
^chara06,motion:傇傞傇傞塱媣,speed:300





％v_hok0029
【杉村北斗】
「这比说谎更令人觉得屈辱！」
^chara06,scalex:0,scaley:600,time:200,addcolor:$00ff00
^se02,file:SE804





％v_min0336
【柳之濑凑】
「哎呀？披萨不让人觉得尤希老家的才是正宗的吗？例如，不是有玛格丽特披萨什么的吗？」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:07
^chara06,show:false,scalex:100,scaley:100,time:0,addcolor:$000000





％v_ufj0267
【尤希尔】
「啊啊，你是指pizza的说啊。为什么它会和变胖联系在一起的说？我在瑞士的时候也吃过pizza但没变胖哦？更何况，比起我，瑞穗更胖哦？」
^chara02,file5:00
^chara03,file0:none






^sentence,fade:cut
^chara06,show:true





^sentence,wait:click:150
^chara06,x:640,ay:150,rotz:40,time:100





^sentence,wait:click:150
^chara06,x:140,ay:150,rotz:630,time:100





^sentence,wait:click:150
^chara06,x:940,ay:150,rotz:200,time:100





％v_hok0030
【杉村北斗】
「啊哇哇哇哇！啊哇哇哇哇！」
^chara06,x:740,ay:0,rotz:320,time:100





　跳起来了跳起来了！北斗小姐开始跳起来了！
^se01,file:SE811
^se02,file:none





　平常能在斗嘴中战胜尤希尔大人从而阻止她的露娜大人，一旦说到对自己不利的话题便会视而不见地避开其视线。拜托了，不要放任不管，赶快阻止她吧！
^chara06,motion:0,file0:none,show:false,rotz:0





％v_miz0140
【花之宫瑞穗】
「从刚才开始，都在尽量让自己不要太过在意……但是尤希？当着别人面说他人胖什么的太过分了。就算自己再怎么苗条，也请道歉」
^chara04,file5:05





％v_ufj0268
【尤希尔】
「但这是事实的说啊，再瘦点会比较好哦。哦呵呵呵呵，虽然我有自知之明，但再次被人说苗条，心里还是挺舒畅的」
^chara02,file5:04





^sentence,fade:cut
^chara02,file5:00





　在世人眼里，已经可以归为「太瘦」这一类的瑞穗大人，被可以归为「苗条得奇怪」的尤希尔大人摸了一下腹部。
^chara02,x:640,time:200
^se01,file:SE103





％v_miz0141
【花之宫瑞穗】
「哎呀」
^chara04,motion:嬃偒,file5:19





％v_ufj0269
【尤希尔】
「这附近的肉再少点会比较好哦。哦呵呵」
^chara02,file5:04





^sentence,fade:rule:200:廤拞
^bg02,file:bg/BG_wh
^chara02,file0:none
^chara04,file0:none





^effect,motion:フラッシュ揰柵







^effect,motion:フラッシュ揰柵,mulcolor:$FFFF00
^se01,file:SE744





^sentence,fade:rule:100:wipe_18
^bg02,file:bg/BG30a,imgfilter:nega





％v_hok0031
【杉村北斗】
「战斧式――导——弹！！！」
^message,fontsize:32:32
^chara06,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:09





^sentence,fade:rule:100:廤拞_拞墰
^message,fontsize:24:24
^bg02,file:bg/BG_wh,time:100,imgfilter:none
^chara06,file0:none
^se02,file:SE065








^sentence,fade:rule:100:廤拞_拞墰
^bg02,file:bg/BG_bl
^chara03,file0:サーシャ/,file1:SBJ_,file2:M_,file3:0_,file4:0_,file5:05,show:false,pri:555





％v_sbj0028
【萨莎】
「呀啊」
^sentence,fade:rule:100:旽宍
^bg02,file:none
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:00,x:1140
^chara03,file0:サーシャ/,file1:SBJ_,file2:M_,file3:0_,file4:0_,file5:05,show:true,x:890
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:2_,file5:07,x:190
^chara05,motion:傇傞傇傞塱媣,file0:北斗/,file1:HOK_,file2:M_,file3:0_,file4:0_,file5:09,show:true,x:390,pri:560,addcolor:$99ff80,speed:300
^chara06,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:08,show:true,x:40
^se01,file:SE067





　不知从哪里冒出来的北斗小姐的斧头……还是战斧式导弹？被萨莎小姐细长的剑给架开了。那是西洋剑……细剑。
^chara05,motion:0





％v_sbj0029
【萨莎】
「北斗？对各位小姐的直接攻击，在事前商定中已经被禁止了哟？攻击时要全冲着各自的随从来。换我趁你不在的间隙盯上瑞穗小姐的话，你也会觉得头疼吧？」
^chara06,x:480,ay:60,time:300
^music01,file:BGM22
^se02,file:none





％v_sbj0030
【萨莎】
「我说你啊，如果削到了尤希尔大小姐1mm的头发的话，要如何负责？把你那位大小姐的发型，变成和你以前的部落同伴一样的发型也行吗？」
^chara03,file5:01








^sentence,fade:cut
^chara05,addcolor:$000000





％v_hok0032
【杉村北斗】
「吾等不会说谎。吾等乃荣耀高贵的部族，敢于侮辱吾等的人，吾等赐予其草原之神的愤怒――呜呜啦啦啊啊啊！」
^face,file:北斗/HOK_F_0_0_09
^chara05,motion:傇傞傇傞塱媣,speed:300
^chara06,x:570,ay:110





^chara05,motion:0
^music01,file:none





^sentence,fade:rule:300:廤拞_拞墰
^bg02,file:bg/BG_wh
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^chara05,file0:none
^chara06,file0:none,x:640,ay:0





^sentence,fade:rule:300:廤拞_拞墰
^bg02,file:ev/ZZZ06A
^music01,file:BGM21





^sentence,wait:click:200
^bg02,x:160,y:720,scalex:200,scaley:200,time:200





％v_sbj0031
【萨莎】
「啊哈哈哈哈，与北斗对战不是久违了嘛？看招，1·2·3！1·2·3！」
^bg02,x:640,y:360,scalex:100,scaley:100,time:200
^se01,file:SE049,loop:true,vol:200






^sentence,wait:click:200
^effect,motion:フラッシュ揰柵,mulcolor:$FFFFFF





^sentence,wait:click:200
^bg02,x:1280,scalex:200,scaley:200,time:200





％v_hok0033
【杉村北斗】
「俯冲·战斧·粉碎机！呜啦！呜啦啦！呜啦，呜啦，呜啦啦啦啦！」
^bg02,x:640,scalex:100,scaley:100





^effect,motion:フラッシュ揰柵





％v_sbj0032
【萨莎】
「哇哦！哇哦！啊哈！」
^message,fontsize:36:36
^effect,motion:怳摦宲懕






^sentence,fade:rule:300:wipe_12:$00
^message,fontsize:24:24
^effect,motion:def
^bg02,file:none
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:05,x:640
^music01,file:none
^se01,file:none











％v_lun0387
【樱小路露娜】
「你们，要打给我去学校外面打。再这么继续在教室里折腾的话，包括尤希和瑞穗，把你们四个一起赶出樱公馆」
^chara03,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:06,show:false,x:1040,pri:540,time:0
^chara05,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:06,show:false,x:240,pri:520
^music01,file:BGM50






^chara03,show:true
^chara05,show:true
^se01,file:SE307





　即使已解放了本能的两人，也无法反抗身为绝对强者的露娜大人。于是老老实实走出教室，向学校外走去。
^chara03,file0:none
^chara05,file0:none







^se01,file:SE307
^se02,file:SE301





　之后由于马上就开始上课了，所以两人又慌慌张张回来了。
^chara03,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:08
^chara05,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:07





^message,show:false







^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー拫_廲
^chara01,file0:none
^chara03,file0:none
^chara05,file0:none
^chara06,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:00,show:true,x:640
^music01,clear:def,file:none
^se02,file:none
^se01,file:none






^music01,file:BGM12





％v_yat0113
【山吹八千代】
「从今天开始，市场调查的课程将在实体店进行。请大家以截止上周为止的笔记为基础，打听出今年流行的线条和颜色并记录下来」





％v_yat0114
【山吹八千代】
「当然了，任务完成之后，不许一直在校外乱转。如果被发现在进行与课程无关的游玩，将会影响到你们自身的成绩，请你们意识到，你们是穿着本校的制服外出活动的」
^chara06,file5:01





％v_yat0115
【山吹八千代】
「还有问题吗？」
^chara06,file5:02





％v_miz0142
【花之宫瑞穗】
「有需要优先去的店铺，或者需要关注的特定项目什么的吗？」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:00,show:false





％v_yat0116
【山吹八千代】
「因为今天是第一次，所以自由行动。如果注意到什么的话，就先记录下来吧。当然，要从店里出来后再填写记录。还有，别忘记回教室后留出时间整理笔记」
^chara01,file0:none,show:true
^chara06,file5:04





％v_yat0117
【山吹八千代】
「那么开始行动吧」
^chara06,file5:00











　虽然由于八千代小姐还在教室里，没人敢毫无顾忌地喧闹起来，不过大家好像都很期待在授课中的外出实践。已经有学生开始组成小组，为外出做准备了。
^chara06,file0:none





　那样的话，我们也组成一个小组……是由4位大小姐与其女仆们一起行动的感觉吗？
^chara02,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:02,show:false,x:890,time:0
^chara03,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:05,show:false,x:390,time:0
^chara04,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:06,show:false,x:1140,time:0
^chara05,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:2_,file5:03,show:false,x:140,time:0






^chara02,show:true
^chara03,show:true
^chara04,show:true
^chara05,show:true





％v_sbj0033
【萨莎】
「哼！我拒绝与这粗暴女一起走！」





％v_hok0034
【杉村北斗】
「是这边才是对此敬谢不敏，况且我与你的美感一点都不合。在吾之部落中，没有这种男扮女装的胆小鬼」
^chara03,motion:桴偔,speed:200





^sentence,fade:cut
^chara02,file5:08





^sentence,wait:click:100
^chara02,motion:桴偔,speed:300
^se01,file:SE108





％v_sbj0034
【萨莎】
「你才是，还不是一副男人的装扮！」
^chara02,motion:桴偔,speed:200





％v_hok0035
【杉村北斗】
「这是为了尽量帮助瑞穗小姐克服厌男症，哪怕是一点点也好，才无可奈何地穿上的男装的。别把我与为了自己的目的而改变性别的你混为一谈」
^chara03,file5:02





％v_ufj0270
【尤希尔】
「啊……看样子需要强制和好的说哦」
^chara04,file5:03
^se01,file:none





％v_miz0143
【花之宫瑞穗】
「是啊……假如我们两人友好相处的话，那两人也就必须和好了吧」
^chara05,file4:0_,file5:00





％v_ufj0271
【尤希尔】
「所以，请让我们四人分头行动吧，也不能在大家前面再这么争吵下去。哈，自家的女仆会居然会做出这种事，真是惭愧的说，抱歉啊女流氓」
^chara04,file4:0_,file5:00





％v_miz0144
【花之宫瑞穗】
「北斗也是，虽说是为了我，但不能老动不动就生气哦」
^chara04,file4:1_,file5:06
^chara05,file4:2_,file5:05






^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^chara05,file0:none





　本想着八人一起行动，但好像另外两组人因为休息时的旧怨还残留着。为了保持平衡，就变成了四人外出了。
^se01,file:SE305











　这么说来，包括我还剩下四人。
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:2_,file5:01,x:390
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:1_,file5:01,x:890
^chara04,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:02,x:1140





％v_lun0388
【樱小路露娜】
「没有比这课程更没意义的时间了」
^chara01,file5:08





　露娜大人一副不爽的样子。
^se01,file:none





％v_lun0389
【樱小路露娜】
「在这高度发展的信息社会，居然还要用脚去店里转来转去？真是笨得要死。现在是昭和时代吗，只是浪费时间而已」
^chara01,file4:0_




％v_asa0504
【小仓朝日】
「露娜大人，因为还要交笔记，所以请务必理解一下。而且这是特别课程，一旦取不到学分，成绩也有可能会……」
^chara07,file5:01





％v_lun0390
【樱小路露娜】
「我、绝对、不去」
^chara01,file4:2_





　因为闹别扭而别过脸去，就好像还能听到「哼」的拟声效果一般，真是明显易懂啊。
^chara01,file5:02





　但是没办法，今天阳光灿烂，万里无云。即使拿着遮阳伞走路，说不定也会伤到露娜大人的肌肤。





％v_lun0391
【樱小路露娜】
「朝日你就连同我的那份一起调查来吧，不如说，养兵千日用兵一时，这时就需要朝日了。我就在教室里画服装设计图，这个课程就完全交给你了」
^chara01,file4:0_,file5:01





％v_min0337
【柳之濑凑】
「嗯？露娜就一个人留下？这样的话朝日一起留下也没事的，我的笔记之后会借你抄的」
^chara02,file4:0_,file5:00





％v_min0338
【柳之濑凑】
「只是去店里转转不就行了吗？迄今为止，又是纸样又是缝纫的，对这些完全搞不懂的我，也能和大家一样搞定这个的，交给我吧交给我吧」
^chara02,file5:04





　凑一边做着「拔除吧清净吧」那种参拜神社的动作一边靠近。也不能让露娜大人孤零零一人在这儿，还是就这样暂且接受对方的好意会比较……
^chara04,file5:01
^se01,file:SE023A,loop:2





％v_lun0392
【樱小路露娜】
「不用在意我哦？画服装设计图时我喜欢一个人」
^chara01,file4:2_





　刚想呆在主人的身边，就被露娜大人果断拒绝了。嗯，可是，留下露娜大人一个人真的好吗……





％v_min0339
【柳之濑凑】
「我如果留在教室的话，七爱和朝日不就要两人相处了吗？这样双方都会困扰的吧？」
^chara02,file5:03





％v_nan0035
【名波七爱】
「感觉会直接刺过去……」
^chara04,file5:06
^se01,file:none





　与名波小姐一起去的话，被她单方面讨厌的时间真难熬啊。再说我也不想被捅……是留在露娜身边，还是和凑一起走呢？





@@SecneBack
^message,show:true





^select,和露娜在一起,请求和凑同行
^selectset1
^selectjmp



























^include,fileend






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
