@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"秋日的樱公馆","10月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG01k","花之宮瑞穂／嶗彫楬ルナ／ユルシュール／柳ヶ瀬湊／山吹八千代／サーシャ／名波七愛／悪懞北斗"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset



















































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/寧愗傝懼傢傝夋柺_10寧





^sentence,wait:click:1000





^bg01,file:bg/BG_wh,time:800





^bg01,file:bg/BG01k





^music01,file:BGM10
^se01,file:SE768











　文化祭结束的一周后。学校的整理工作也完成了，我们也回到学校继续上课。





^message,show:false
^bg01,file:bg/BG_wh






^bg01,file:bg/BG31a
^se01,$fadeout,file:none





　早餐席间，正往嘴里送着我做的蛋包饭的八千代小姐，突然停下用餐的手说道。





％v_yat0232
【山吹八千代】
「虽然不该在这种情况下提问……大家，参加菲利展的进度怎么样了？」
^chara01,file0:山吹八千代/,file1:YAT_,file2:S_,file3:0_,file4:0_,file5:00
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:00,show:false





％v_lun1004
【樱小路露娜】
「啊啊，还没告诉八千代呢。我们组已经分成了两部分了」
^chara01,show:false
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:09,x:480,y:740
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:00,x:780,y:740
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:00,x:$right
^chara05,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:0_,file5:00,x:$left





％v_miz0623
【花之宫瑞穗】
「我和露娜两个同时制作服装，最后选出用哪边的服装」





％v_yat0233
【山吹八千代】
「是吗。并不是内讧啊，有竞争是好事呢」





％v_yat0234
【山吹八千代】
「露娜大人和瑞穗大人，都表现出了能让大家认可的实力。既然的确要以小组为单位参加的话，我就不再干预了」
^chara01,file5:04





％v_min0937
【柳之濑凑】
「啊啊，太好了……还以为会被骂呢。八千代小姐的眉毛在抖动呢」
^chara04,file5:03











％v_ufj0571
【尤希尔】
「在这家里什么都可以不听却唯独要听一个人，这个人不是露娜而是八千代。我对她也很诚惶诚恐的呢」
^chara05,file5:08




％v_asa1870
【小仓朝日】
「虽然意思差不多……不过这种情况下应该用『毕恭毕敬』吧，估计」
^chara07,file5:05





％v_miz0624
【花之宫瑞穗】
「是，就是那个。我也觉得有些不对劲，并不是说你说错了……」
^chara03,file5:03





％v_ufj0572
【尤希尔】
「说起来诚惶诚恐是什么意思的说？虽然是我自己说出口的」
^chara05,file5:01











％v_nan0159
【名波七爱】
「看来是把毕恭毕敬和诚惶诚恐弄混了。这是错误的用法」
^chara01,file0:サーシャ/,file1:SBJ_,file5:00,show:true,x:$c_right
^chara02,show:false
^chara03,show:false
^chara04,show:false
^chara05,show:false
^chara06,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:01,x:$c_left





％v_min0938
【柳之濑凑】
「七爱很擅长文科呢，是个文学少女。注意到的时候总是在看书呢」
^chara04,file5:00





％v_sbj0107
【萨莎】
「书这种东西，是为了把强烈感情表达在文字上而存在的。所以只有内心隐藏着某种强烈感情的人，才会看名为书的东西。你要不要试着作首诗？」





％v_nan0160
【名波七爱】
「变态女仆要是把迄今为止的人生都写出来的话，那肯定能写出一部小说。应该你写」
^chara06,file0:名波七愛/,file1:NAN_,file3:0_,file5:04





％v_sbj0108
【萨莎】
「我？我的人生，绝对不是多么有趣的事情哦。只是说出美丽的次数比较多而已」
^chara01,file5:03





％v_hok0178
【杉村北斗】
「我的话，说出『不说谎』的次数比较多。还有就是……Pow！」
^chara01,show:false
^chara06,file0:北斗/,file1:HOK_,file5:01,x:$center





％v_miz0625
【花之宫瑞穗】
「北斗，不能在吃饭时突然那么大声哦」
^chara06,file5:09





％v_hok0179
【杉村北斗】
「真、真是非常抱歉……不小心就兴奋起来了。啊啊，我真是个没用的战士……」
^chara06,motion:傉傞傉傞,file5:16





　Pow！就这么没了的话，也有些不习惯呢……不管怎么说，只有耳朵已经适应了。





％v_lun1005
【樱小路露娜】
「尤希，从今以后变成在句末加上『希尔』的角色怎么样，卖蠢很受欢迎哦」
^chara02,show:true
^chara03,file5:00,show:true
^chara04,show:true
^chara05,show:true
^chara06,show:false





　那样会成为吉祥物吧……话说，要是说出这种话的话，绝对会在现在的局面上火上浇油啊。
^chara03,file4:1_,file5:07
^chara04,file5:03,pri:600





％v_ufj0573
【尤希尔】
「在女校里受欢迎是闹怎样的说……算了，因为那种事情，『阁下』也不知道能不能受欢迎呢」
^chara05,file5:03





％v_min0939
【柳之濑凑】
「那种事情只能在二次元实现哦。就算让我戴上猫耳也只是个笑话而已呢」
^chara03,file5:00
^chara04,file5:03





％v_lun1006
【樱小路露娜】
「不，我觉得很适合哦。在句末加上个『喵』试试」
^chara02,file5:03





％v_min0940
【柳之濑凑】
「诶、等等、会什么变成这种必须我来做的展开了……？露娜也真是好奇心重呢」
^chara04,file4:1_,file5:12
^chara05,file5:00





　凑也不像是在开玩笑的样子，看了看大家便清了清嗓子。接着……
^chara04,file5:10





％v_min0941
【柳之濑凑】
「『欢迎光临喵！』之类的？」
^chara04,motion:嬃偒,file4:0_,file5:14





^sentence,wait:click:1000
^se01,file:SE_猫の鳴き声01





　为什么会设定成不知道哪个地方的店员啊……那个暂且不提，刚才的……
^chara02,file4:2_,file5:07
^chara03,file5:04
^chara05,file5:07





％v_nan0161
【名波七爱】
「可爱得我心肝直颤……太危险了」
^chara06,file0:名波七愛/,file1:NAN_,file5:17
^se01,$fadeout_long,file:none





％v_sbj0109
【萨莎】
「呵呵……年轻可爱的女生，光是这一点很不错了，让人觉得水灵灵的」
^chara01,file5:04
^chara02,file5:02
^chara03,file5:00
^chara04,file5:00
^chara05,file5:00





　大家都觉得不错。凑要是有那个意向的话，能成为萌妹子吧。萌妹子是什么来着。
^chara02,file5:09











％v_miz0626
【花之宫瑞穗】
「大部分都是『欢迎光临喵啊』……吧？」
^chara03,file4:1_,file5:01













％v_asa1871
【小仓朝日】
「瑞穗大人，你说什么？」
^face,file:朝日/ASA_F_5_0_16





％v_miz0627
【花之宫瑞穗】
「喵……没、没什么。刚才弄错了，只是对『喵』想多了」
^chara02,file5:01
^chara03,motion:傉傞傉傞,file4:0_,file5:13





％v_ufj0574
【尤希尔】
「所以不是说了嘛，在我的国家里的叫声都是喵喵的说，能不能好好听别人说话啊？」
^chara04,file5:03
^chara05,file5:03





％v_yat0235
【山吹八千代】
「大小姐们一直都在讨论这种事情吗？小仓小姐」
^chara01,file0:山吹八千代/,file1:YAT_,file3:0_,file5:07,show:true,x:$center
^chara02,show:false
^chara03,show:false
^chara04,show:false
^chara05,show:false




％v_asa1872
【小仓朝日】
「是、是的……」





　果然会挨骂吧……大小姐做这种不得体面的事情啊，虽然从相遇之后一直都是这副模样。





％v_yat0236
【山吹八千代】
「我觉得露娜大人很适合猫耳呢，下次我去买一个吧」
^chara01,file5:14





　八千代小姐面带笑颜地说道。是啊……八千代小姐，最喜欢捉弄露娜大人了。
^bg02,file:effect/フラッシュ
^se01,file:SE132





％v_lun1008
【樱小路露娜】
「八、八千代！我还以为你要说什么……唔」
^bg02,file:none,motion:0
^chara01,show:false
^chara02,file5:15,show:true
^chara03,file5:00,show:true
^chara04,file5:00,show:true
^chara05,file5:00,show:true





％v_ufj0575
【尤希尔】
「傲气的露娜在句末加上『喵』的模样……挺不错的呢。不愧是女仆长，好品味的说」
^chara05,file5:08
^se01,$fadeout,file:none





％v_yat0237
【山吹八千代】
「承蒙夸奖。露娜大人，尾巴如何呢？肉掌的手套……」





％v_lun1009
【樱小路露娜】
「谁谁谁、谁要戴啊混蛋！不，就算让我戴我也会全力强压给朝日的！」
^chara02,motion:傉傞傉傞




％v_asa1873
【小仓朝日】
「不、不用……露娜大人比我要更合适。是吧，瑞穗」





％v_miz0628
【花之宫瑞穗】
「也就是说，我的服装不怎么适合呢……不、不。即使看在我们的友情上，我也还是站在朝日那一边」
^chara03,file4:2_,file5:05





　虽然我觉得露娜戴着非常适合，不过要是如此称赞的话，大概会被露娜大人丢白眼吧……这里就先忍耐下吧。





％v_min0942
【柳之濑凑】
「那我也趁热打铁吧。我想看看露娜大人不错的一面」
^chara04,file5:04





％v_lun1010
【樱小路露娜】
「喂喂别捣乱！我绝对不会打扮成那样的！」
^chara02,motion:嬃偒,file4:2_





　看着双眼含泪做出威吓架势的露娜大人，八千代小姐满脸幸福的样子……这个人，不愧是樱公馆的幕后Boss。
^chara01,show:true
^chara02,show:false
^chara03,show:false
^chara04,show:false
^chara05,show:false





^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none
^music01,file:none







^bg01,file:bg/BG12f







^se01,file:SE301





^sentence,wait:click:1000
^message,show:false
^bg01,file:bg/BG_wh






^bg01,file:bg/BG13a





　进入10月后，店铺经营·管理的课程开始了。大家逐渐都想开店一试，学习起来也非常认真。
^music01,file:BGM12
^se01,$fadeout,file:none




％v_asa1874
【小仓朝日】
「凑大小姐很擅长跟数字打交道啊，手指按计算器的速度快得都看不清了呢」
^chara04,file4:0_,file5:00,show:true,x:$center
^chara07,file3:0_,file5:00





％v_min0943
【柳之濑凑】
「收支计算这类，我很拿手哦，以前还想过当公司职员呢」





　家业变大后，她也有了全新的梦想。若不是这样，我也不能和凑再会吧。





％v_ufj0576
【尤希尔】
「这就是所谓的因材施教的说吧……我的话，就不怎么擅长这种加减乘除的计算」
^chara03,file4:0_,file5:00,show:true,x:$c_right
^chara04,show:false
^chara05,file5:06,show:true,x:$c_left





％v_miz0629
【花之宫瑞穗】
「看来是呢……不过，不循序渐进地培养一下自己的理财能力的话，也不能一直靠父亲大人们吧」
^chara03,file5:03





％v_lun1011
【樱小路露娜】
「任何东西都有原价。把它从销售额中扣掉，剩下的就是利润，很简单的道理」
^chara02,file4:0_,file5:01,show:true,x:$center
^chara03,show:false
^chara05,show:false





　列出原价和利润是个巨大的工程……可以理解尤希尔的心情。





　实际经营起来会更加复杂，像尤希尔大人所说的分担也是必不可少的。虽然也有能够同时担任经理和生产商的人。





％v_min0944
【柳之濑凑】
「露娜已经在搞经营了，这种事情比什么都要拿手吧」





％v_lun1012
【樱小路露娜】
「虽说也需要计算数字，但在不断变化的业内，最终还是讲究感觉和商业头脑」
^chara02,file5:09





％v_lun1013
【樱小路露娜】
「和股票差不多。股票是在低价买入，高价卖出，道理是一样的」
^chara02,file5:01





　为了实现投机炒作，这不失为一种手段。需要基础资金，没有计谋的话只不过是赌博而已。
^chara02,show:false





　以前也学过炒股，虽然电脑屏幕上的资产看着增多了，不过收盘的时候全都被套走了。





％v_lun1014
【樱小路露娜】
「不过比起成功炒股……想让品牌扬名一百年更困难，那就是所谓的青史留名啊」
^chara02,file5:00,show:true,x:480,y:740
^chara03,file5:00,show:true,x:780,y:740
^chara04,show:true,x:$right
^chara05,file5:01,show:true,x:$left





％v_min0945
【柳之濑凑】
「露娜的目标很高啊，都已经走向世界了，实际上，也确实能在世界上大展手脚」
^chara04,file5:07





％v_ufj0577
【尤希尔】
「毕竟露娜的脑子转得很快的呢……比我差点，比电脑快点吧」
^chara05,file5:08





％v_lun1015
【樱小路露娜】
「的确如此。或者说跟你相比的话，相当于尼安德特人和新人的区别呢（注：尼安德特人是现代欧洲人祖先的近亲）」
^chara02,file4:2_,file5:09





％v_ufj0578
【尤希尔】
「姆呀啊啊啊！我完全没有进化吗！？」
^chara05,file5:05





　根据网络上看到的内容，这世界上存在着『退化』。按下B键的话……话说，那是在说游戏啊。





％v_miz0630
【花之宫瑞穗】
「或许和露娜在学习上竞争也很恐怖……因为，不拿100分就没办法取胜嘛」
^chara03,file4:1_,file5:03





％v_min0946
【柳之濑凑】
「那是什么话啊，站在高处持续斗争的神一般的发言……啊啊，我果然是地上的凡人」
^chara02,file5:01
^chara04,file5:03
^chara05,file5:01





％v_nan0162
【名波七爱】
「没关系，对我来说天上地下唯凑大小姐独尊」
^chara06,file5:00





％v_sbj0110
【萨莎】
「这种话我可不会当耳边风……虽然我很想这么说。不过您对于您主人的这般敬意，是我不应该插足的领域」
^chara01,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:05,show:false





　不久之前，每当我像个仆从一样思考的时候便会自责……不过到了如今，那种想法已经完全消失了。




％v_asa1875
【小仓朝日】
「是的，我也很尊敬露娜大人」





％v_miz0631
【花之宫瑞穗】
「我作为挚友，很尊敬朝日」
^chara03,file5:00





％v_ufj0579
【尤希尔】
「那就当作大家转来转去都尊敬我的说吧。啊啊，露娜除外」
^chara05,file5:04





％v_nan0163
【名波七爱】
「诶……？」
^chara02,file4:0_,file5:02
^chara03,file5:07
^chara04,file5:07
^chara06,file5:04





％v_lun1016
【樱小路露娜】
「呵呵……确实让我大吃一惊啊，尤希，这就叫做晴天霹雳吧」
^chara02,file5:09
^chara03,file5:03
^chara04,file5:03
^chara05,file5:07





％v_ufj0580
【尤希尔】
「为什么就不去尊敬我的说！明明我的举止就像我的血统一般高贵！」
^chara05,motion:嬃偒,file5:05





％v_sbj0111
【萨莎】
「这没辙，我们在这个国家是外国人。当初沙勿略来到日本的时候，据说也渡过了很长一段艰苦的日子（注：圣方济·沙勿略是西班牙籍天主教传教士，也是耶稣会创始人之一，首先将天主教信仰传播到亚洲的马六甲和日本）」





　也就是得到了负面评价呢……不过与其说高贵，尤希尔大人倒很平易近人。
^chara03,file5:00
^chara04,file5:00




％v_asa1876
【小仓朝日】
「我可是很尊敬你哟，尤希尔大小姐。还有，是『不肯尊敬』」
^chara07,file5:05





％v_ufj0581
【尤希尔】
「唔……在这种时候纠正错误，我的立场不就更不利了的说嘛。是我想多了吗？」
^chara05,motion:傉傞傉傞,file5:13





％v_lun1017
【樱小路露娜】
「啊啊，想多了。都来日本半年了，没人会觉得那副模样前景堪忧，诸如此类的想法」
^chara02,file5:03





％v_ufj0582
【尤希尔】
「是、是的吗……那就好的说」
^chara05,file4:1_,file5:10





％v_hok0180
【杉村北斗】
「是的，露娜大小姐不会说谎的。我身为大小姐的朋友，也不会做那样的事情」
^chara01,file0:北斗/,file1:HOK_,file3:0_,file5:00





％v_miz0632
【花之宫瑞穗】
「北斗……你这样真是让我良心不安。尤希，放心吧。你的行为举止非常高贵哦」
^chara03,file4:1_,file5:03
^chara04,file5:02





％v_min0947
【柳之濑凑】
「诶……我可没想过哦。我才没有觉得自己有一头金发就会显得高贵，我才不会有这种不端正的想法」
^chara04,file4:1_,file5:07





％v_nan0164
【名波七爱】
「大小姐可说是辛德瑞拉哦。你们说，我是不是特别会说话啊（注：辛德瑞拉是童话故事『灰姑娘』中灰姑娘的名字）」
^chara06,file5:07





％v_min0948
【柳之濑凑】
「我的玻璃鞋……大概没人会捡吧（瞥）」
^chara04,file5:09





　无意间被凑用很惨的目光瞥了一眼……玻璃鞋，也就是把我比作王子了吧。
^chara04,motion:忋偪傚偄,file5:15





％v_lun1018
【樱小路露娜】
「我也有同感啊……首先得看能不能成为设计师，不过若是当上了，光是工作一辈子都做不完吧」
^chara02,file5:06





％v_ufj0583
【尤希尔】
「既然露娜那么说，那我也是的啊。比起恋爱或是其它事，还是战胜露娜比较有趣的说」
^chara05,file4:0_,file5:00





％v_sbj0112
【萨莎】
「大小姐……萨莎已经做好准备了。无论本家提起多少次，相亲这种事情一定会断然拒绝掉」
^chara01,file0:サーシャ/,file1:SBJ_,file5:05





％v_hok0181
【杉村北斗】
「家家都有本难念的经呢。瑞穗大人也是，总是会有各种求婚……嘛，只要有我在，这种不情愿的结婚，我是绝对不会让它发生的」
^chara01,file0:北斗/,file1:HOK_,file3:0_





％v_min0949
【柳之濑凑】
「哇啊……全世界的大小姐都想听的一句话啊，这真是管家的榜样呢，北斗小姐」
^chara04,file4:0_,file5:07





％v_nan0165
【名波七爱】
「女管家……光想想也觉得这职业是稀有动物」
^chara06,file5:01





％v_miz0633
【花之宫瑞穗】
「要是能像露娜那样自立的话，凭自己的意识决定一切……我也想尽快凭自己的力量独立呢」
^chara03,file4:0_,file5:00





％v_ufj0584
【尤希尔】
「是的啊。虽然我喜欢日本，想在这里永久地住下去……要是毕业后的去处没有着落的话，我就只能回瑞士了」
^chara05,file5:02





　听到这些时我不禁想到，若是没有菲利亚女子学院存在的话，我们如今又身在何方呢……
^chara02,show:false
^chara03,show:false
^chara04,show:false
^chara05,show:false





　……事到如今，我已无法想象。我大概会跟着哥哥大人，完成作为哥哥大人的棋子所应有的任务。





　不管是我还是里想奈，现在还有权利去自由地选择自己想做的事情去做……但是，不可能永远这样。





　如果我们不能决定自己的未来，不能再留这里的话。到那时，我们也就只有回到哥哥大人那里。







^message,show:false
^bg01,file:bg/BG_bl
^music01,file:none







^bg01,file:bg/BG13a
^se01,file:SE673





　大小姐们上课时，我在教室里，一边看着露娜大人和瑞穗大人绘制着参加菲利展的设计图，一边在笔记本上写下数据。





　无论是谁都拥有才能，都能追逐自己的梦想……在她们身边光是看看，力量便涌了出来。我，能够找到自己的归宿吗。





％v_hok0182
【杉村北斗】
「哎呀……朝日。不去休息吗？」
^chara01,file5:01,show:true
^music01,file:BGM11
^se01,file:none




％v_asa1877
【小仓朝日】
「啊……是。在思考一些事情……」
^chara07,file5:00





　北斗小姐一言不发地走了过来，坐在我的旁边。清爽的男性打扮，就连身为男生的我也觉得非常帅气。





％v_hok0183
【杉村北斗】
「之前，你的样子有些奇怪。在想什么呢？」




％v_asa1878
【小仓朝日】
「我又在想，光是有很多时间，这样就行了吗。我隐隐约约地觉得，这样的我才是没有全力投入到设计之中」
^chara07,file5:04





％v_hok0184
【杉村北斗】
「那是……必须去烦恼的事情吗？」
^chara01,file5:00




％v_asa1879
【小仓朝日】
「诶……？」
^chara07,file5:01





　我没想到北斗小姐会这样说，我一直认为她是个非常克己的人。





％v_hok0185
【杉村北斗】
「就像尤希尔大人说的那样，人得其位嘛。要是每个人都做同样的事情，世界就无法运转了」
^chara01,file5:03





％v_hok0186
【杉村北斗】
「性格也是。既然存在像校长那样特殊的人，那么以和为贵……体现这一点的人，也是必须要有的哦」
^chara01,file5:00





％v_hok0187
【杉村北斗】
「比起勉强自己呢，自然而然地保持自我是最好的」
^chara01,file5:04




％v_asa1880
【小仓朝日】
「北斗小姐是个乐观的人呢……我也想变得这么稳重」
^chara07,file5:00





％v_hok0188
【杉村北斗】
「你觉得我稳重，或许是因为我见过各种各样的人。在部落学得到的知识，一点一滴汇集起来，让我渡过了在日本生活的十年」
^chara01,file5:00





％v_hok0189
【杉村北斗】
「我也想让你看一看那雄伟的景象。会感受到自己所烦恼的事情，相比之下显得有多么渺小」
^chara01,file5:04





　又一次……变成了被安慰的气氛。一旦知道了她身为女性，心情就变得不可思议起来。





％v_hok0190
【杉村北斗】
「和瑞穗大人制作的服装怎样了……？最近都没听你怎么说」
^chara01,file5:00




％v_asa1881
【小仓朝日】
「文化祭期间先暂停了，不过我想也差不多要继续了」





％v_hok0191
【杉村北斗】
「你的话，肯定不会只在某一边帮忙吧……会全力帮助两边的服装制作嘛」
^chara01,file5:02




％v_asa1882
【小仓朝日】
「是。不知道时间是否够用，之后就从比较难的模型部分开始」





％v_hok0192
【杉村北斗】
「诶……真厉害呢。这是让露娜大人的设计立体化的东西吗」
^chara01,file5:07




％v_asa1883
【小仓朝日】
「是的。我想能少缝几针让它成型，所以正在考虑怎么样减少布料来剪裁」
^chara07,file5:04





％v_hok0193
【杉村北斗】
「原来如此……唔」
^chara01,file5:01
^music01,file:none




％v_asa1884
【小仓朝日】
「……北斗小姐？」
^chara07,file5:01





　北斗小姐的表情忽然变得认真起来，她深呼一口气后……











％v_hok0194
【杉村北斗】
「何人，报上名来！」
^effect,motion:怳摦





　突然之间，北斗小姐大声喝道。接着，从走廊那边传来了奔跑声。





％v_hok0195
【杉村北斗】
「怎么了……藏在那边观察这边情况的家伙，觉得不用解释吗」
^chara01,file5:01
^music01,file:BGM22




％v_asa1885
【小仓朝日】
「观察情况……但是，为什么要观察我们……？」
^chara07,file5:04





％v_hok0196
【杉村北斗】
「想一想的话有好几个理由……不过没想到，那个男人会做到这种地步……」
^chara01,file5:02




％v_asa1886
【小仓朝日】
「那个男人？」
^chara07,file5:01





％v_hok0197
【杉村北斗】
「……不，说出没有证据的事情还为时尚早。朝日，你要小心翼翼地处理服装数据啊」
^chara01,file5:01





　是啊……露娜大人一次性获得Quartz奖的事情，在学校内也非常有名。她的设计，价值非常高。




％v_asa1887
【小仓朝日】
「谢谢你，北斗小姐。这之后我会注意的，绝对不会让数据泄露」
^chara07,file5:00





％v_hok0198
【杉村北斗】
「纸样数据的处理也得注意呢，去拜托下存入金库吧」





　北斗小姐把那一点内容记在记事本上后，突然站在我的身后。
^chara01,show:false




％v_asa1888
【小仓朝日】
「那个……为什么要站在我的后面？」
^chara07,file5:04





％v_hok0199
【杉村北斗】
「不能让作业中的朝日受到来自背后的袭击。只要我站在你的后面，无论怎样的小偷都不会得逞的」
^chara01,file5:00





　虽然感觉到背后有视线总是无法平静下来……不过也不能拒绝北斗小姐的好意吧，我只好继续作业了。





％v_hok0200
【杉村北斗】
「……有时候看到朝日，经常会搞不明白，自己真的是不是男人之类的」
^chara01,file5:12




％v_asa1889
【小仓朝日】
「诶……什什、什么意思呢……？」
^chara07,file5:15





　回过头便看到北斗小姐的脸红了……在看着我的背后吗。
^chara01,file5:18,show:true





％v_hok0201
【杉村北斗】
「没……别在意。就当做玩笑话吧」
^chara01,file5:12





％v_hok0202
【杉村北斗】
「是我奇怪呢，还是你比较特别呢……不管怎样，这些话真够无聊的」
^chara01,file5:13





　北斗小姐像是在揣测着自己的感情。果然在浴室里撞见之后，她似乎发生了某些变化……





^sentence,fade:rule:300:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^music01,file:none







^bg01,file:bg/BG12f






^sentence,wait:click:1000
^se01,file:SE301






^sentence,fade:rule:500:僽儔僀儞僪_墶
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:僽儔僀儞僪_墶
^bg01,file:bg/BG13a





　虽然发生了些让人在意的事情，不过今天的课程也顺利结束了。
^music01,file:BGM12





　大家都回去了，而我们留了下来继续完成菲利展的服装制作作业。恍然才发现都到10月了，差不多得完成作品了。
^se01,$fadeout,file:none





　我把几块布料放在桌上，露娜大人则一块一块地确认着质感，瑞穗也一样在选着布料。





％v_lun1019
【樱小路露娜】
「……光泽度稍微再高些的比较好，颜色搭配就这边的……」
^chara02,file5:08,show:true,x:$center




％v_asa1890
【小仓朝日】
「那么，我就让这两家发货吧」
^chara07,file5:01





％v_lun1020
【樱小路露娜】
「可以吗？这么迟才选择布料，制作上不会出现障碍吗」
^chara02,file4:2_,file5:01





　照我设想的话，进度是最优先的……但是，我认可露娜大人的一切想法。受制于进度的话，她就无法伸展艺术的翅膀。





　……并不是因为听到了笼中鸟才想到的。我作为露娜大人的仆从，想要在制作她的服装的时候按照她的想法来。




％v_asa1891
【小仓朝日】
「在试做阶段的话，我会用其它布料来做。真正要用的布料我会100%准备好的」
^chara07,file5:00





％v_lun1021
【樱小路露娜】
「……是吗。我明白了，能够赶得上的话就发货吧」
^chara02,file5:00





％v_miz0634
【花之宫瑞穗】
「我的就……朝日，你觉得这个和这个哪个比较好？」
^chara02,show:false
^chara03,show:true,x:$center





　瑞穗毫无顾忌地询问着我的意见……我的意见能够成为参考吗，直到不久前我还总是这么想。




％v_asa1892
【小仓朝日】
「我觉得……这边的布料更有意思些。还是彻底地做出全新的服装比较好」
^chara07,file5:01





％v_miz0635
【花之宫瑞穗】
「是啊……我也是这么想的哦。真高兴呢，能够和朝日有同样的感觉」
^chara03,motion:桴偔,file4:1_,file5:04





％v_ufj0585
【尤希尔】
「朝日裁好的话，就由我来缝制的吧……总觉得有些紧张呢。嘛，在我手上是不会散开的」
^chara03,show:false
^chara04,file4:0_,show:true,x:$c_right
^chara05,file4:1_,file5:19,show:true,x:$c_left





　在缝制技术上，并不是谁比较突出就比较好。虽然凑还没有学会用缝纫机，但领会得很快。





％v_min0950
【柳之濑凑】
「露娜和瑞穗绘制的装饰品，还有一点儿就能完成了哦。露娜的已经做好了，不过瑞穗的也会在做出来之后给你看呢」
^chara04,file5:04





％v_lun1022
【樱小路露娜】
「啊啊，那就拜托了。只有我一个人灵感源源不断，作为竞争来说就有些不公平了呢」
^chara02,show:true,x:$c_left
^chara03,show:true,x:$c_right
^chara04,show:false
^chara05,show:false





％v_miz0636
【花之宫瑞穗】
「谢谢，露娜。给对手放水，你果然真是个纯洁的人呢」





％v_lun1023
【樱小路露娜】
「我也是在评价凑的技术。虽然有些说大话的样子，不过以这个小组的情况，怎样都会赢的……我觉得阵容已经足够了」
^chara02,file4:0_





％v_ufj0586
【尤希尔】
「所、所以说别额外给我施压好吗？光是要缝制你的服装，这么滑我都快抓狂了的说」
^chara02,show:false
^chara03,show:false
^chara04,show:true
^chara05,file5:18,show:true





％v_min0951
【柳之濑凑】
「尤希不是那样的人吧。好好干，让露娜大吃一惊吧？」
^chara04,file5:00





　凑为了缓和气氛，用捎带挑逗的口吻说道。尤希尔大人松开卷头发的手指笑道。





％v_ufj0587
【尤希尔】
「既然这么说的话，那就不能有一丝一毫的失误呢」
^chara05,file5:00





％v_ufj0588
【尤希尔】
「给我记好了，露娜。你的命运正被我掌握在手中哦……这之后要称呼我尤希尔大人」
^chara05,file4:0_,file5:08





％v_lun1024
【樱小路露娜】
「不要。那么让你的女仆来缝制吧」





％v_sbj0113
【萨莎】
「Oui。既然是您点名，那么就让您见识见识我的技术吧」
^chara01,file0:サーシャ/,file1:SBJ_,file5:03,show:true
^chara04,show:false
^chara05,show:false





％v_ufj0589
【尤希尔】
「你是知道萨莎的技术高明才点她的吗……不愧是露娜，好可怕的人的说」
^chara05,file5:07





％v_hok0203
【杉村北斗】
「我为了辅助大小姐也学习了很多呢。我也有染色的经验，若是有想要的颜色便让我来染吧」
^chara01,file0:北斗/,file1:HOK_,file3:0_





％v_ufj0590
【尤希尔】
「够、够了的说……我是最不被小组所需要的，这种结论我可不会认同的」
^chara01,show:false
^chara02,show:true,x:480,y:740
^chara03,file5:00,show:true,x:780,y:740
^chara04,show:true,x:$right
^chara05,motion:傉傞傉傞,file5:05,show:true,x:$left





％v_min0952
【柳之濑凑】
「我也有些不中用，差点也是不需要的人了。太好了，所拥有的就是兴趣呢」
^chara04,file5:03





　凑的装饰品，如果可以的话我也想要一件。不是作为兴趣，而是作为工作。





％v_min0953
【柳之濑凑】
「啊，对了。朝日的针插，要我做一个新的给你吗？」
^chara04,file5:00
^chara05,file5:00




％v_asa1893
【小仓朝日】
「可以吗？」





％v_min0954
【柳之濑凑】
「毕竟是朝日的魅力所在嘛。总是缝补主人的衣服之类的」
^chara04,file5:04





％v_lun1025
【樱小路露娜】
「什么嘛，你有那种打算啊？那个，不可能帮我补衣服吧……啊」
^chara02,file5:08





　露娜大人的袖口露出了线头……真会挑时候。尤希尔颤抖着肩膀笑了。
^chara03,file5:07
^chara04,file5:00
^chara05,file5:04





％v_ufj0591
【尤希尔】
「之后让朝日帮你补补的说。真好啊，主人和仆从的关系那么好」
^chara05,file5:08





％v_lun1026
【樱小路露娜】
「最近和瑞穗的关系比较好啊，所以你们差不多有一腿了吧」
^chara02,file5:03





％v_miz0637
【花之宫瑞穗】
「才、才没……我们之间可是清白的交往啊。对吧朝日」
^chara03,motion:傉傞傉傞,file5:13





％v_hok0204
【杉村北斗】
「……一听到大小姐说出交往这种词，我就会条件反射地想说『有没有和异性进行不纯洁交往的坏孩子在家里啊』」
^chara01,file5:15,show:true,x:$c_left
^chara02,show:false
^chara03,show:false
^chara04,show:false
^chara05,show:false
^chara06,file0:サーシャ/,file1:SBJ_,show:true,x:$c_right





％v_sbj0114
【萨莎】
「这是日本的生剥鬼的台词吧。穿民族服饰什么的，并不是很适合你」
^chara01,file5:19
^chara06,file5:04





％v_hok0205
【杉村北斗】
「要是我打扮成生剥鬼的话，一定先去你那。与其说你是个坏孩子，倒不如说你就是邪恶的化身」
^chara01,file5:03





％v_sbj0115
【萨莎】
「美丽是罪吗……？若是那样，那我就没有理由被制裁」
^chara06,file5:03







^effect,motion:フラッシュ揰柵
^chara01,file5:09
^chara06,file5:04
^se01,file:SE145





　无论说什么都会变成这样啊……虽然我想这两人总能够和解的，不过或许她俩就是宿命中的劲敌。














^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,$base_bg,pri:900,file:motion/僔儍僢僞ー廲,rep0:bg/EC01






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
