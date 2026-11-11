@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"第二学期开学第一天的少女们","9月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG12a","花之宮瑞穂／嶗彫楬ルナ／ユルシュール／柳ヶ瀬湊／山吹八千代／サーシャ／名波七愛／悪懞北斗"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲,wait:click:2000
^bg01,file:bg/寧愗傝懼傢傝夋柺_09寧
^bg04,file:none
^effect,clear:def
^music01,file:none





^sentence,fade:cut,wait:click:1500






^bg01,file:bg/BG_wh













































^bg01,file:bg/BG12a
^effect,$base_effrect
^music01,file:BGM12





　暑假结束后，按理说从今天开始我们每天都要在学校里学习……
^bg01,file:bg/BG12a,x:$centerx,y:0,time:5000





　早上去学校，那里一副死气沉沉的样子，接送学生的车辆也变少了。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh,x:$centerx,y:$centery,time:0







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG13a,x:$centerx,y:$centery





　待在教室里的大小姐的人数，实际上也在减少，也有只剩女仆来代替主人上学的情况。





　即使看到班上的人数在减少，八千代小姐也不为所动，她没有打开点名册，而是对我们说。





％v_yat0198
【山吹八千代】
「由于各个家庭的原因，暑假延长一天，从明天开始点名」
^chara01,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:00





　这种事情在某些程度上来说还是可以接受的……不过看到八千代小姐的表情后，心中百味杂陈。





^sentence,fade:rule:500:wipe_14
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false







^sentence,fade:rule:500:wipe_14
^bg01,file:bg/BG13a





　早上的班会结束后，到了休息时间，大家聚在一起开始聊天。





％v_lun0866
【樱小路露娜】
「情报在班里传得真开。没想到那校长居然允许这种散漫的事情发生」
^chara01,file0:ルナ/,file1:LUN_,file5:01,show:true,x:$right





％v_min0867
【柳之濑凑】
「老是去想着报复很累的呢。虽然刚放完假很没精神直打瞌睡，但精神上怎么也无法真的睡着」
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:03,x:$center





％v_nan0128
【名波七爱】
「为了大藏游星……也不得不支持他，真不甘心」
^chara03,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:05,x:$left





％v_min0868
【柳之濑凑】
「你、你说什么啊七爱……真是的，为什么总是要纠结这一点呢」
^chara02,file4:1_,file5:13





　不要突然提到我的名字啊……凑也一脸的尴尬。




％v_asa1713
【小仓朝日】
「说、说起来……今天公认还在放暑假，也就是说课程从明天开始吧」
^face,file:朝日/ASA_F_1_0_05





％v_miz0460
【花之宫瑞穗】
「作业做出来的都是大东西，所以这样反而还好些,不然教室里就放不下了」
^chara01,x:$center,time:300
^chara02,file4:0_,file5:00,x:$left,time:300
^chara03,show:false
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:1_,file5:00,x:$right





％v_ufj0509
【尤希尔】
「是的啊，要是所有人都把作业要求的礼服带来，盒子都得摆到门外了」
^chara01,x:500,time:300
^chara02,x:200,time:300
^chara04,x:800
^chara05,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:06,x:1100,pri:560





％v_min0869
【柳之濑凑】
「光是做一件就超——麻烦啦，想把鱼尾裙弄漂亮点很麻烦呢」
^chara02,file5:03





％v_lun0867
【樱小路露娜】
「要是穿一般的内衣，不会显得很好看的，为此做了专用的新内衣吗？」
^chara01,file5:00





％v_min0870
【柳之濑凑】
「诶……还、还有专用的？在礼服方面我是个新手，完全搞不懂……」
^chara02,file4:2_,file5:09





％v_ufj0510
【尤希尔】
「会穿无吊带紧身搭和紧身短裤的哦。与和服一样，礼服也有专用的内衣」
^chara05,file5:01





％v_nan0129
【名波七爱】
「一定很适合大小姐……」
^face,file:名波七愛/NAN_F_0_0_07





％v_min0871
【柳之濑凑】
「朝日……干什么盯着我看。难不成在脑补我穿礼服的样子？」
^chara02,file4:1_,file5:15




％v_asa1714
【小仓朝日】
「是、是的……我想一定很适合」
^face,file:朝日/ASA_F_1_0_18





％v_nan0130
【名波七爱】
「适合是当然的，适合到光是想象都得收费的程度」
^face,file:名波七愛/NAN_F_0_0_05





％v_lun0868
【樱小路露娜】
「这所学校频繁举办派对的体制让人厌烦啊，要是没这事就好了」
^chara01,file5:01





％v_miz0461
【花之宫瑞穗】
「以代理校长的教育方针而言，举办那种很难活动吧」
^chara04,file5:01





　我想象着大小姐们一起参加派对的场景，只能用光彩夺目来形容吧……要是她们穿着礼服聚在一起的话。
^chara01,show:false
^chara02,show:false
^chara04,show:false
^chara05,show:false






^se01,file:SE305





　就在快要结束休息时，八千代小姐回来了，不过手中并没有拿着书。





％v_yat0199
【山吹八千代】
「由于今天出席的人太少，所以改自习了。带着作业要求制作的礼服的人，现在可以拿出来了」
^chara06,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:00
^se01,$stop





％v_yat0200
【山吹八千代】
「不过，今天还可以再修改下。我也在场，所以有问题可以来问我」





　八千代小姐说完后，便坐在讲台前的椅子上。少数同学交出了作业，互相说着贵安便回去了……仅此而已啊。





　等到只剩下我们时，露娜大人便离开座位向八千代小姐走去。





％v_lun0869
【樱小路露娜】
「我希望能听到您个人的建议，可以吗？山吹老师」
^chara01,file4:2_,show:true,x:$c_left,time:0
^chara06,x:$c_right,time:300





％v_yat0201
【山吹八千代】
「嗯，我很荣幸。把大家的礼服都让我看看吧，让我来告诉你们得分的诀窍」
^chara06,motion:桴偔,file5:04





　如此近距离目睹露娜大人和八千代小姐之间的信任……真的很让我羡慕。





％v_nan0131
【名波七爱】
「山吹老师比平时看起来更漂亮了……能给凑大小姐评高分吧」
^face,file:名波七愛/NAN_F_0_0_00





％v_sbj0068
【萨莎】
「尤希尔大人即使不加分，也制作了无比华丽的作品哦。那么，请欣赏」
^face,file:サーシャ/SBJ_F_0_0_05





　萨莎小姐从服装盒中拿出了尤希尔大人制作的服装。不过在展开衣服的瞬间，大家的表情都石化了。





％v_ufj0511
【尤希尔】
「既然露娜说了，要以减少布料来比较谁的更加雅致，于是我就制作了这件，没想到还给环保还做出了贡献呢」
^chara01,file4:0_,file5:00,x:$left,time:300
^chara05,file4:0_,file5:04,show:true,x:$center
^chara06,x:$right,time:300





％v_min0872
【柳之濑凑】
「呃……这是啥，带子？」
^face,file:柳ヶ瀬湊/MIN_F_1_0_03





％v_miz0462
【花之宫瑞穗】
「这到底该怎么穿呀……」
^chara01,file4:2_,file5:09
^face,file:花之宮瑞穂/MIZ_F_1_1_06





　凑和瑞穗大人完全一头雾水。估计这是穿在身上能够维持遮住隐私部位最低限度的设计吧。





　露娜大人早就转过身子颤抖着肩膀，尤希尔大人还真是直率呢……（褒义上）





％v_lun0870
【樱小路露娜】
「呵、呵……做得好啊，尤希尔。即使是我，也没办法把布料减少成这样啊……呵呵」
^chara01,file4:0_,file5:03





％v_ufj0512
【尤希尔】
「你总算认输了呢。以我的才能可是要在全世界大展拳脚的，怎么可能总当你的手下败将。哦呵呵呵呵呵！」
^chara05,file4:1_





％v_miz0463
【花之宫瑞穗】
「山吹老师，这件礼服的评价……可以当成是创新之举吗？」
^face,file:花之宮瑞穂/MIZ_F_1_1_03





％v_yat0202
【山吹八千代】
「虽然被樱小路同学欺骗了这件事也在考虑范围之内，不过还是不行，要是这样提交的话可不及格呢」
^chara06,file5:03
^music01,vol:50,time:1000







^message,show:false





％v_ufj0513
【尤希尔】
「的说——————！？」
^effect,file:effect/effect01,motion:僼儔僢僔儏揰柵
^chara05,file5:17
^music01,vol:100,time:1000
^se01,file:SE150





％v_sbj0069
【萨莎】
「呜……这明明是最能够体现出小姐身材的设计，真遗憾呢」
^face,file:サーシャ/SBJ_F_0_0_06





％v_yat0203
【山吹八千代】
「倒不如说提交这件衣服时，一看就知道是无法试穿的啊。穿上这种衣服的话，胸部的四分之三都能看见啊」
^chara06,file5:08
^se01,$stop







^se01,file:SE150





％v_ufj0514
【尤希尔】
「的说————！？」
^effect,file:effect/effect01,motion:廲徴寕
^chara05,file5:05





％v_min0873
【柳之濑凑】
「呀，幸好没穿这个，要是交上去的话，搞不好会被带到里约的狂欢节，跳桑巴呢」
^face,file:柳ヶ瀬湊/MIN_F_1_0_03
^se01,$stop





％v_hok0142
【杉村北斗】
「恕我冒昧，我也认为这和祭典的服装很相似」
^face,file:北斗/HOK_F_0_0_06





％v_sbj0070
【萨莎】
「山吹老师……能够让美丽的我穿上，借此给小姐一个合格吗」
^face,file:サーシャ/SBJ_F_0_0_06





％v_nan0132
【名波七爱】
「吃你的酱鹅肝去吧披萨」
^face,file:名波七愛/NAN_F_0_0_05







^message,show:false
^effect,file:effect/effect01,motion:僼儔僢僔儏揰柵
^se01,file:SE150





％v_sbj0071
【萨莎】
「[rb,Merci,谢谢]·[rb,Balk,碍事]！」
^face,file:サーシャ/SBJ_F_0_0_08





　萨莎小姐受到责骂后当场崩溃了，不知为何咬着蔷薇，看着也不知道到底有没有被伤到。
^se01,$stop





％v_lun0871
【樱小路露娜】
「为什么要说『谢谢』呢？你真的是法国人吗」
^chara01,file5:01




％v_asa1715
【小仓朝日】
「这是受到惊吓后无意识间条件反射说出的话」
^face,file:朝日/ASA_F_1_0_00





％v_miz0464
【花之宫瑞穗】
「呵呵……朝日这么说我就能够接受了」
^face,file:花之宮瑞穂/MIZ_F_1_0_04





％v_min0874
【柳之濑凑】
「好了那边两个，不要卿卿我我了。瑞穗也不要完全肯定朝日的话，信一半就够了」
^chara01,x:500,time:300
^chara02,file2:M_,file4:2_,file5:08,show:true,pri:570
^chara05,x:800,time:300
^chara06,x:1100,time:300





　凑强行插入我们两人中间，要求拉开我和瑞穗大人之间的距离，瑞穗大人笑着照办了。





％v_yat0204
【山吹八千代】
「幸好你今天给我看了。距离提交期限，还有22个小时」
^chara06,file5:00





％v_ufj0515
【尤希尔】
「什、什么的说……你是让我在一天之内弄完的说？」
^chara05,file5:06





％v_lun0872
【樱小路露娜】
「是的啊，太好了尤希，只有今天才会把我家自豪的朝日借你哦。去吧，让他们看看你拿手的立体剪裁吧」
^chara01,file5:09
^chara02,file2:S_,file4:0_,file5:01





％v_ufj0516
【尤希尔】
「火大——！虽然我很感谢你，但你那说话的语气我可看不惯的啊！再者，说到底都是你的错吧！」
^chara05,file5:05





％v_lun0873
【樱小路露娜】
「关于礼服专用内衣的知识你都能给凑指出来，居然还不觉得自己的礼服奇怪，你才不对劲吧」





％v_yat0205
【山吹八千代】
「樱小路同学，追根溯源还是因为你才做出来的这种礼服，嘴下留情哦」
^chara06,file5:08





％v_lun0874
【樱小路露娜】
「唔……是么。尤希，那么我就给你个足够重新提交的提示吧，降低暴露程度」
^chara01,file5:02





％v_ufj0517
【尤希尔】
「虽然这不是我的本意，但居然被你耍得晕头转向的呢……如此匆忙，能得到满意的评价的吗？」
^chara05,file5:06





％v_yat0206
【山吹八千代】
「嗯嗯，我想没问题，就让我们在这基础上整改吧」
^chara06,file5:00





　八千代小姐给尤希尔大人作出指示，由尤希尔大人自己修改，露娜大人则一言不发地在一旁看着修改方法。





％v_min0875
【柳之濑凑】
「真好啊，我也想重做……老师，接下来能看看我的吗？」
^chara02,file5:03





％v_miz0465
【花之宫瑞穗】
「我也想让您看看我的，有些不太合适的地方……」
^face,file:花之宮瑞穂/MIZ_F_1_2_04





％v_lun0875
【樱小路露娜】
「能帮我指出来的话，我自己修改就行了……可以吗？」
^chara01,file5:01





　露娜大人模仿着大家的语气说了敬语，八千代小姐发现这点后，有些恶作剧般地微笑着。





％v_yat0207
【山吹八千代】
「不，只要有时间的话我会从后面手把手花时间教你」
^chara06,file5:04











％v_lun0876
【樱小路露娜】
「这么明显地袒护我没关系吗……？」
^chara01,file5:12





　听到露娜大人这番可爱的反驳，大家都笑了。八千代小姐真的最喜欢露娜大人啊……
^chara02,file5:04
^chara05,file5:04





％v_lun0877
【樱小路露娜】
「朝日……你为什么那么高兴？」
^chara01,file5:15




％v_asa1716
【小仓朝日】
「没，我只是觉得能够学到的东西太多，不想错过一丝一毫而已」
^face,file:朝日/ASA_F_1_0_01





％v_ufj0518
【尤希尔】
「说得好，朝日。就是这股劲头，向那目中无人的女人露出你反抗的利齿来」





％v_lun0878
【樱小路露娜】
「喂朝日，把这女人绑起来带去更衣室，再把那边的桑巴舞衣给她穿上」
^chara01,file4:2_,file5:05





％v_sbj0072
【萨莎】
「之前是我的失误，你觉得这次你也可以避开我吗？把她放下，朝日。索性让我抓奶抓个够」
^face,file:サーシャ/SBJ_F_0_0_01





％v_hok0143
【杉村北斗】
「不要让大小姐听到如此猥琐的词。果然我有和你干上一架的必要」
^effect,file:effect/僼儔僢僔儏
^face,file:北斗/HOK_F_0_0_01
^se01,file:SE145












％v_miz0466
【花之宫瑞穗】
「……？刚才那番话里，有什么不好的词语吗。朝日，你知道吗？」
^face,file:花之宮瑞穂/MIZ_F_1_0_03
^se01,$stop





　估计是指『抓奶』这个词吧，让我说出来实在有点丢人，所以还是不要提为好。





　今天也会是忙碌的一天呢……我也努力搭把手吧。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^chara02,show:false
^chara05,show:false
^chara06,show:false







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG18b





　用了点学校库房里的布料，尤希尔大人的礼服终于也成型了。





％v_ufj0519
【尤希尔】
「让朝日帮忙剪裁，速度真的快了不少呢……我本来还觉得一天之内不可能完成的」
^chara05,show:true,x:$c_right,time:0




％v_asa1717
【小仓朝日】
「不，我只是做了些微不足道的事情，多亏了大家游刃有余般的技术」
^face,file:朝日/ASA_F_1_0_07





％v_sbj0073
【萨莎】
「就算没有你的技术，最后肯定也会变成小姐想象的那样，真是太棒了」
^chara06,file0:サーシャ/,file1:SBJ_,file3:0_,show:true,x:$c_left,time:0





％v_ufj0520
【尤希尔】
「凑的胸饰也很棒呢。[rb,Meric,感谢]·[rb,Vielmal,非常]」
^chara05,motion:桴偔,file4:0_





％v_min0876
【柳之濑凑】
「不用，我也要向你道谢呢。我做了两个，正为提交哪个而伤脑筋呢。说起来Vielmal是什么意思？」
^chara02,file2:S_,file5:00,show:true,x:$center,pri:500,time:0
^chara05,x:$right,time:300
^chara06,show:false





％v_lun0879
【樱小路露娜】
「表达最真挚的谢意时说的话吗」
^chara01,file5:01,show:true,x:$left,pri:580,time:0





％v_ufj0521
【尤希尔】
「瑞穗，也给你添麻烦了。露娜只是站在现场而已，所以我就不对你道谢了……」
^chara05,file5:00





％v_lun0880
【樱小路露娜】
「是嘛是嘛。我也没打算帮什么忙，这样正好」
^chara01,file5:00





　其实露娜大人的意见已经被反映在了设计上……尤希尔大人自己很清楚，所以向我使了个眼色。





％v_miz0467
【花之宫瑞穗】
「能赶上真是太好了，毕竟不能把那件礼服交上去呢」
^chara01,x:200
^chara02,x:500
^chara04,file4:0_,file5:04,show:true
^chara05,x:1100,time:300





　瑞穗大人将我裁好的布段，细心地缝在尤希尔大人的礼服上。这样一来，无论参加哪里的派对都不会害羞了。





％v_yat0208
【山吹八千代】
「虽然原本的那件衣服也有很高的艺术性，不过裸露部分太多就过于性感了，尤希尔大人的身材也很好」
^face,file:山吹八千代/YAT_F_1_0_00





％v_lun0881
【樱小路露娜】
「女性设计师也有想要挑战的设计呢，我就对尤希的尝试做些评价吧」





％v_ufj0522
【尤希尔】
「你闭嘴，究竟想羞辱我到什么时候才肯罢休的说，我的脸还发烫的呢」
^chara05,file5:15





　尤希尔大人虽然嘴上这么说，不过由于一起做衣服，大家团结合作，各自分工明确的局面很不错。
^chara05,file4:1_,file5:16





％v_min0877
【柳之濑凑】
「那个，老师。我换个话题，这个月有文化祭吧」
^chara02,file4:0_,file5:07





％v_yat0209
【山吹八千代】
「是的。由于这是第一次举办，老师们也没决定要干什么」
^face,file:山吹八千代/YAT_F_1_0_01
^chara05,file4:0_,file5:00





％v_yat0210
【山吹八千代】
「大家一起制作服装然后举办演出，我想还是自由点好」
^face,file:山吹八千代/YAT_F_1_0_00





％v_lun0882
【樱小路露娜】
「尤希，让我来交你日本的文化祭中最受欢迎的变装」
^chara01,file5:09
^chara04,file5:00





％v_ufj0523
【尤希尔】
「最受欢迎那倒是再好不过了，你说出来听听啊」
^chara05,file5:01





　尤希尔大人的这种直率，是值得赞赏的美德……不过这样说得露娜大人好像是坏人一样。





％v_lun0883
【樱小路露娜】
「虽然比较老套，但最强的变装还是猫耳女仆，在每句话的末尾加上『尼呀』才是定式啊」





％v_ufj0524
【尤希尔】
「很不幸，在我们国家，猫咪的叫声都是喵喵的说。说起来猫耳女仆究竟是什么的说」
^chara02,file5:03
^chara04,file4:1_,file5:07
^chara05,file5:03





％v_miz0468
【花之宫瑞穗】
「只有真正的偶像才能穿的服装呢。对了，比如像朝日这样」
^chara04,file5:10







^se01,file:SE135




％v_asa1718
【小仓朝日】
「诶……不、不，我完全不适合」
^effect,file:effect/effect01,motion:廲徴寕
^face,file:朝日/ASA_F_1_0_05





　在这里的任何一位女生都很适合吧，不过我只有这个绝对不行……虽然只带着猫耳的发箍就能实现。
^se01,$stop





％v_sbj0074
【萨莎】
「务必让我……虽然很想这么说，不过出乎意料地很适合七爱嘛」
^effect,motion:def
^face,file:サーシャ/SBJ_F_0_0_05





％v_nan0133
【名波七爱】
「…………」
^face,file:名波七愛/NAN_F_0_0_03





　名波小姐嘴唇翕动，好像在说什么。我也不害臊地把耳朵凑了过去。





％v_nan0134
【名波七爱】
「你是知道大小姐特别喜欢猫才这么说的吧，而且还是很久之前和我一起走过的路啊……可恶可恶可恶可恶……」
^effect,motion:怳摦宲懕
^face,file:名波七愛/NAN_F_0_0_08
^se01,file:SE148,loop:true





　名波小姐咯吱咯吱咬着手帕瞪着萨莎小姐，可萨莎小姐却一副事不关己的样子，对着镜子摆弄刘海。





％v_min0878
【柳之濑凑】
「很、很可爱呢，猫耳女仆。那个，化装咖啡店如何，文化祭的演出节目」
^effect,motion:def
^chara02,file5:13
^se01,$fadeout_long,file:none,vol:0





％v_hok0144
【杉村北斗】
「好久没有拿出来了呢，我从当地带回来的民族服装」
^chara02,file5:00
^face,file:北斗/HOK_F_0_0_03
^chara04,file5:00





％v_sbj0075
【萨莎】
「我也很久没秀一秀了呢，白皙美人的真正姿态……」
^face,file:サーシャ/SBJ_F_0_0_05





％v_ufj0525
【尤希尔】
「要是穿着击剑服走来走去的话，只会被警卫带走吧」
^chara05,file5:01





％v_sbj0076
【萨莎】
「Oui，我明白了，那么我就在小姐璀璨舞台的阴影处默默守护着您」
^chara01,file5:01
^chara02,file5:03
^face,file:サーシャ/SBJ_F_0_0_00
^chara04,file5:07





％v_yat0211
【山吹八千代】
「是啊，大家都化装的话就不容易认出来了」
^face,file:山吹八千代/YAT_F_1_0_01





％v_lun0884
【樱小路露娜】
「什么啊，无聊。我还想着让朝日穿着搞笑的行头让我乐一乐呢」
^chara01,file5:02




％v_asa1719
【小仓朝日】
「恕我直言……露娜大人也得化装哦？」
^face,file:朝日/ASA_F_1_0_05





％v_lun0885
【樱小路露娜】
「唔……是吗，这一点我倒是没想到。那么把规则改成自愿化装吧」
^chara01,file4:0_





％v_ufj0526
【尤希尔】
「哎呀，我觉得和你也挺配的哦？猫耳女仆，真的太好了的说，在文化祭中穿上的话真是再合适不过了」
^chara05,file5:08





％v_lun0886
【樱小路露娜】
「那、那种打扮怎么能让我家女仆看到啊，当然是好好地享受一番啊！」
^chara01,file5:05
^chara02,file5:00
^chara04,file5:00





％v_miz0469
【花之宫瑞穗】
「朝日希望露娜能够打扮得可爱呢……虽然我也不好意思，不过能和我讨论下吗」
^chara04,file5:13




％v_asa1720
【小仓朝日】
「不、不，那种事情……我只是觉得大小姐们都很适合呢」
^face,file:朝日/ASA_F_1_0_34





％v_min0879
【柳之濑凑】
「诶，大家啊。那就是说朝日也想让大小姐穿上女仆装咯」
^chara01,file5:01
^chara02,file5:07





％v_sbj0077
【萨莎】
「不可以哦朝日，沉浸在那种不道德的妄想里，你对主人的忠臣就那点程度吗？」
^face,file:サーシャ/SBJ_F_0_0_05





％v_hok0145
【杉村北斗】
「怎么看你都是极端不道德的那个……」
^face,file:北斗/HOK_F_0_0_01





％v_sbj0078
【萨莎】
「我希望朝日能够保持那份纯真哦，我已经是走上歪路的人了」
^face,file:サーシャ/SBJ_F_0_0_00





　被善于女装的萨莎小姐这么一说，倒有了些另类的意思啊……是我想多了吗。
^chara02,file5:00
^chara04,file5:00





％v_lun0887
【樱小路露娜】
「你们这些人别给我跑题了，我才不会在文化祭上穿女仆装的，这一点我给你们说明白了」





％v_yat0212
【山吹八千代】
「我觉得大家穿着便装来上学也不错，毕竟设计师能够凭着自己的便装品味表现出自己的志向」
^face,file:山吹八千代/YAT_F_1_0_04





％v_min0880
【柳之濑凑】
「那样的话，我果然还是喜欢舒适的感觉。大家要是穿得雍容华贵会怎么样呢」
^chara02,file4:1_,file5:03





％v_ufj0527
【尤希尔】
「把礼服留到最适合的场面，这才是所谓的淑女的哦」
^chara05,file5:04





％v_min0881
【柳之濑凑】
「尤希尔说得像大小姐似的……啊，本来就是大小姐啊。啊哈哈」
^chara02,file4:0_





％v_lun0888
【樱小路露娜】
「不过，我觉得再考虑一种方案怎么样呢。虽然我对文化祭本身无所谓，但其他学生就不同了」
^chara01,file4:2_,file5:01





％v_yat0213
【山吹八千代】
「说得也是。果然，化装什么的才是老规矩吧」
^face,file:山吹八千代/YAT_F_1_0_02
^chara05,file5:00





％v_min0882
【柳之濑凑】
「所以说，毫无争议的化装咖啡店怎么样？另外，轮流更换柜台的话，Cosplay的时间也就能减少了」
^chara02,file5:00





％v_nan0135
【名波七爱】
「让大小姐制服play……这种难得的机会居然让我碰到。这就是仆从的善报吗」
^face,file:名波七愛/NAN_F_0_0_17





％v_sbj0079
【萨莎】
「你，才是我们当中最欲求不满的人吧……我有点佩服你啊」
^face,file:サーシャ/SBJ_F_0_0_03





　名波小姐并没有否定，只是捂住透红的脸颊发出色色的喘息。凑也一脸苦笑地想着她这是什么反应。
^chara02,file5:03





％v_miz0470
【花之宫瑞穗】
「呵呵……化装咖啡店，挺不错的。这样的话，似乎就能找到让朝日打扮得可爱点的借口了」
^chara04,file5:04




％v_asa1721
【小仓朝日】
「是、是……不过，我一直都是女仆的装扮」
^face,file:朝日/ASA_F_1_0_05





％v_miz0471
【花之宫瑞穗】
「哈……难、难道说准备就以这副模样当作化装？不行，那是制服哦」
^chara02,file5:00
^chara04,motion:嬃偒,file4:0_,file5:05





　瑞穗大人似乎很想看我cosplay的样子……虽然我还是想尽可能地回避这种状况。





％v_yat0214
【山吹八千代】
「虽然仆人们也是学生，也会参加。但硬要说的话，我更想的是让家长们看到大小姐们盛装的一面」
^face,file:山吹八千代/YAT_F_1_0_03
^chara04,file5:00





％v_sbj0080
【萨莎】
「也就是说，也就是说我们是旁观者吧。Oui，这样也不赖哦」
^face,file:サーシャ/SBJ_F_0_0_00





％v_hok0146
【杉村北斗】
「你也不要因为警戒家长而做出奇怪的举动比较好」
^face,file:北斗/HOK_F_0_0_01





％v_sbj0081
【萨莎】
「你也别发出怪声，注意别做出给花之宫的名声抹黑的举动」
^face,file:サーシャ/SBJ_F_0_0_05







^message,show:false
^bg02,file:effect/僼儔僢僔儏
^se01,file:SE145





　家长吗……我的话，那只有里想奈了，要是给她招待卷她会来吗。
^bg02,file:none





　另外我和大家都已经习惯了这两人的争吵，虽然并不是打是亲骂是爱的意思。
^se01,$stop





％v_min0883
【柳之濑凑】
「那么文化祭的演出，就展出由瑞穗掌管的和风咖啡厅怎么样？」
^chara02,file5:04
^chara04,file5:00





％v_lun0889
【樱小路露娜】
「一定要办的话，还是更加害羞的装扮才好，随机抽选服装怎么样？」
^chara01,file5:09





％v_ufj0528
【尤希尔】
「桑巴舞服装就免了啊，穿得太露就太傻了」
^chara05,file5:02





％v_sbj0082
【萨莎】
「大小姐……不，什么都不说吗」
^chara02,file5:03
^face,file:サーシャ/SBJ_F_0_0_07
^chara04,file4:1_,file5:13





％v_ufj0529
【尤希尔】
「什么的说，那件礼服袖子不通的话就不算分了的说。光是穿在身上而已」
^chara05,file5:05





％v_lun0890
【樱小路露娜】
「光是那样，就已经够暴露的了……不过算了，差不多太阳也要下山了」





％v_yat0215
【山吹八千代】
「是啊，回公馆吧。服务员，麻烦打扫下」
^chara02,file5:00
^face,file:山吹八千代/YAT_F_1_0_09
^chara04,file5:00
^chara05,file4:1_,file5:01





　负责沙龙的服务员小姐走了过来，开始收拾桌子。各位大小姐也离开座位，同各自的女仆一起退了出去。
^chara02,file0:none
^chara04,file0:none
^chara05,file0:none





％v_lun0891
【樱小路露娜】
「父母参加的活动吗……真是的，都已经不是小孩子了啊」
^chara01,file5:02,x:$center,time:800




％v_asa1722
【小仓朝日】
「每个人都不一样……露娜大人」
^face,file:朝日/ASA_F_1_0_04




％v_asa1723
【小仓朝日】
「而、而且……露娜大人，还有我陪着你。我是露娜大人的……」
^face,file:朝日/ASA_F_1_0_01





％v_lun0892
【樱小路露娜】
「你？你又不是我的家长，只是女仆而已……算了」
^chara01,file5:01





％v_lun0893
【樱小路露娜】
「是啊，每个人都不一样啊。一开始我就没有要比较的打算，别在意」
^chara01,file5:00





　露娜大人说完，把手搭在我的肩上……稍微扬了扬头，满脸通红。
^chara01,file2:M_,file4:0_,file5:17





％v_lun0894
【樱小路露娜】
「虽然看着一直都很小……什么嘛，你的才更大呢」
^chara01,file4:2_,file5:02




％v_asa1724
【小仓朝日】
「露娜大人的肚量更大……啊疼」
^face,file:朝日/ASA_F_1_0_07





　本以为自己说了句好话，结果还是惹怒了露娜大人，被手指弹了下额头。
^effect,motion:廲梙傟
^chara01,motion:桴偔,file4:0_,file5:05
^se01,file:SE_傄偙傄偙僴儞儅ー





％v_lun0895
【樱小路露娜】
「肚量大是当然的。不然怎么能雇人，还让别人在家里住下啊」
^chara01,file4:2_,file5:02
^se01,file:none





　挺起胸膛说话的露娜大人……不错，很精神。
^chara01,file0:none





　露娜大人拨了拨头发往前走去。我稍微跟在后面，紧跟其后。





^message,show:false







^sentence,fade:cut,wait:click:2000
^message,show:false
^bg04,$base_bg,pri:900,file:motion/僔儍僢僞ー廲,rep0:bg/EC02





^sentence,fade:catch
^bg01,file:none
^bg04,file:none
^effect,clear:def
^music01,file:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
