@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"决定集会  ～明天开始放暑假～","7月中旬"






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
	\jmp,@@SecneBack
\end











\end











^include,allset






































































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG13a
^chara01,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:00






％v_yat3016
【山吹八千代】
「从明天开始放差不多六个星期的暑假」
^music01,file:BGM50




　欢快的尖叫声沸腾了起来。
^se01,file:黄色い歓声～きゃーきゃー





　期末班会。班主任宣布暑假开始，平日里彬彬有礼的大小姐们在今天也情不自禁地兴奋了起来。




％v_yat3017
【山吹八千代】
「好了，安静一下！」
^chara01,file5:05
^se01,file:none





％v_yat3018
【山吹八千代】
「真是的……区区小事就没了耐心，真担心之后的漫漫炎夏啊。大家听好了，要适当自我约束，不要玩过头了」
^chara01,file5:08











％v_ufj3145
【尤希尔】
「Riche？Hameo？（注：约束与玩过头，尤希尔没听懂）」
^chara02,$faceonly_on,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:03,show:false





　从未听过的日语啊，尤希尔大人边想边皱了下眉头。





％v_ufj3146
【尤希尔】
「萨莎，这句话是什么意思的说」
^chara02,file5:01





％v_sbj3003
【萨莎】
「这样啊，简单说就是禁止不纯洁的异性交往」
^chara03,$faceonly_on,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:00,show:false





　还真是言简意赅。





％v_sbj3004
【萨莎】
「夏季，是一个能让少女向着女人改变的魔性季节，不要输给诱惑啊」
^chara03,file5:05





　然后说到兴头上了，越说越来劲。





％v_sbj3005
【萨莎】
「也就是说山吹老师在今年的夏天也会和往年一样，一个人寂寞地被派去教育那些粘糊糊的男生和那些不检点的女生，这还真是值得尊敬啊」
^chara03,file5:04





　这已经是诽谤中伤了，走到这一步的话。





％v_yat3019
【山吹八千代】
「不好意思，那边的仆从，请注意一下你的悄悄话」
^chara01,file5:05





％v_sbj3006
【萨莎】
「哎呀失礼了。我本来打算要控制好美（音）量的，但是因为声音过于悦耳没控制住，所以没想到干扰了班会的顺利进行。今后，我会注意的。美（Be）·silence……」
^chara03,file5:06





　萨莎小姐的表情凝固着，就好像化妆品海报般一脸倦气地紧闭双唇。眉宇之间却透出强烈的存在感。明明沉默着却又好像在诉说着什么。





％v_yat3020
【山吹八千代】
「哦，关于暑假中的课题，我想去向各个授课老师打听一下」
^chara01,file5:00





　但是八千代小姐并没有因为那个引人注目且无精打采的雕像而变得心神不定，她则是漠不关心地继续开会。





　在那期间，虽然作品『美（Be）·silence』每数十秒就从『无言，妖艳』演变到了『什么都不能说，夏天』，但即使如此八千代小姐还是稳如泰山，尽职尽责地把班会开了下去。





％v_yat3021
【山吹八千代】
「综上所述——以上就是暑假中的返校日，还有什么问题吗。好的，柳之濑同学」
^chara01,file5:01





％v_min3075
【柳之濑凑】
「老师——您没有男朋友是真的吗」
^chara04,$faceonly_on,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:08,show:false




％v_yat3022
【山吹八千代】
「好的，看来没什么特别的问题。那么假期结束后，关于下学期的校内活动由我来做一个简单的说明」
^chara01,file5:04





　八千代小姐始终冷静如初地把班会认真开了下去。





　凑好像在催促着周围的学生都去举手，我听到了「山吹老师行使了沉默权啊」这种声若蚊蝇般的报告结果。





％v_yat3023
【山吹八千代】
「首先值得重点讲述的是我校两大活动之一，9月份举办的文化祭……」
^chara01,file5:02






^chara01,show:false




　她拿着粉笔面向黑板，身后的学生们突然吵闹起来。
^se01,file:SE317C,loop:5





　说的是「明明山吹老师那么漂亮」「但是好像对男人眼界很高」「晚上很神经质的样子」「爱抚的顺序不对就会开始说大道理」「要冷场的话，就没下一次了」「单次消费型商品」。











　即使教室内低声细语的同情的揣测飞来飞去，八千代小姐还是顽强地视而不见听而不闻继续在黑板上写字。





％v_nan3005
【名波七爱】
「正是这种情况，让她选择了孤独，背对世界活着才有了这样的人生」
^chara05,$faceonly_on,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:02,show:false





　名波小姐解释道。





％v_hok3005
【杉村北斗】
「独堪风雨而后乃强。我向选择了孤高的她那崇高的灵魂献上敬意」
^chara06,$faceonly_on,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:08,show:false





　北斗小姐向风之精灵献上了祈祷。





％v_sbj3007
【萨莎】
「实际是自己明明在独自就寝的夜晚非常寂寞，但绝不会在小孩子面前流泪，那份坚强。哎哎，这确实也是一种美啊……」
^chara03,file5:05











　被感动的萨莎小姐给了那个坚强且虚幻的姿态一个名字，曰『在背后哭泣着的女人的美学』。





　连头都没有回的八千代小姐被学生们赠与了雷鸣般的掌声。
^se01,file:SE_ショー_大拍手01





　还说了「山吹老师不要认输」「人生也需要独身的时间」「现在正是坦诚面对自己的季节」「早晚会和命中注定的人邂逅的」「没有必要如此焦虑」「适婚期什么没啥可怕的」「女人三十一枝花」。





　尽管从大家那获得了激励，但八千代小姐仍然没有回头。






^se01,file:none






％v_yat3024
【山吹八千代】
「我还没过二十岁」
^chara01,file5:01,show:true






　订正，似乎只有这个是不能忽略的。
^chara01,show:false





％v_lun3202
【樱小路露娜】
「话说，事不关己高高挂起的你们有恋人吗？」
^chara02,$faceonly_off,file0:ルナ/,file1:LUN_,show:true





　教室里一瞬间鸦雀无声了。
^se01,file:SE1010





　大家装着若无其事的样子看着例行活动的单子。作品名为『调合』。那一刻，我忘不了一瞬间从讲台上投给露娜大人的感激的眼神。
^chara02,show:false





％v_yat3025
【山吹八千代】
「然后两大活动的另一个是这个──」
^chara01,file5:02,show:true






　八千代小姐也若无其事般，大大地在黑板写上了活动名称。





％v_yat3026
【山吹八千代】
「──菲利亚·圣诞节·时装展」
^chara01,file5:00





　教室里的反应，有人叹气，有人感慨，还有说不来的、很微妙的呼吸节奏。
^se01,file:none





　比起期待，更多的是不安；比起兴奋，更多的是紧张。其中听到有人说「又这」「又那」，说话直白且无精打采。





　但是，我却非常期待。





　这是我当初从入学开始就被告知过的，学校最大的例行活动，为了发表学生们的作品而举办的舞台活动。





　当然作为一个参观者是很期待的，不过，如果符合大会规定的话。身为仆从的我也想以帮助在籍学生（露娜大小姐）的形式参加展览会。





　这不光是一件值得高兴的事，也可能会发生很多麻烦，不过总觉得在最后我一定会说「啊啊真是快乐啊！」这种话。





　所以我觉得好浪费啊，为什么大家没有更多的期待。





^chara01,file0:none






％v_min3076
【柳之濑凑】
「菲利亚·圣诞节·时装展，这是啥」
^chara04,$faceonly_off,show:true,x:$center




　最初就搞不清楚的孩子好像也有，大概是数量稀少的少数派。
^chara05,$faceonly_off,file0:ユルシュール/,file1:UFJ_,file3:1_,file4:1_,show:false,x:$right,pri:545





％v_ufj3147
【尤希尔】
「凑，你连这种事都不知道吗？开学典礼那天你都听了什么」
^chara05,show:true




％v_min3077
【柳之濑凑】
「诶？不，我知道啊？我想起来了啊？那个吧、那个，圣诞节的……聚会之类的……？啊、嗯，是这样吧，是这种感觉吧」
^chara04,file5:03
^chara06,$faceonly_off,file0:花之宮瑞穂/,file1:MIZ_,file3:1_,file4:2_,file5:00,show:false,x:$left,pri:535,time:0




　凑一边多次窥视我和瑞穗大人的反应，一边轻率地继续假装自己知道。
^chara06,show:true





％v_min3078
【柳之濑凑】
「然后？客人之类呢？会来……吧！没错没错，会蜂拥而至吧！」
^chara04,file4:1_,file5:02





％v_min3079
【柳之濑凑】
「然后？音乐之类的，也？会放吧？嗯我知道了，会放吧。没错，会锵锵地放吧」
^chara04,file5:00





　观众的声援，劲爆的音乐，四射的舞台灯光，自己完成的礼服在舞台之上沐浴着灯光登场。





　这就是常说的时装展览会，对于将来以专业向为目标的学生们来说，这也是对遥远梦想的预先演习。




％v_min3080
【柳之濑凑】
「然后？点蜡烛吗？蛋糕也有吗？啊，这个没有？对了，不是蛋糕是火鸡吧？」
^chara04,file4:0_,file5:04
^chara06,file5:03





％v_min3081
【柳之濑凑】
「诶，也没有火鸡吗？啊，是吗。真是寂寞的圣诞节啊。嗯，那么……诶，什么？之后圣诞节还有什么？吃些什么？」
^chara04,file4:1_,file5:02




％v_asa1342
【小仓朝日】
「什么也不吃……凑大小姐……」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:0_,file5:04,show:false





　因为并不是那样的活动。



　没能拯救她，我和瑞穗对于各自的无力以及凑的食欲旺盛而感到无语，无语的主要原因是后者。
^chara04,file4:0_,file5:08
^chara06,file4:0_,file5:06





％v_ufj3148
【尤希尔】
「凑，火鸡什么的对于平民来说过于奢侈了吧？日本人就要像日本人那样，即使是在疲倦期也会吃纳豆就可以了的说，哦呵呵呵！」
^chara05,file5:09





％v_min3082
【柳之濑凑】
「哈哈哈哈！今天尤希也是精力旺盛啊！」
^chara04,file5:04





　尤希尔大人的挑衅和往常一样太过夸张，完全没什么效果。







^se01,file:SE519,loop:true





　作为没有效果的替代，不知不觉听到了从哪里传来的锵锵不绝的点点金属声。





　顺着声音寻去，兴奋过头的名波小姐正在把无数的钉子钉进金发双马尾的稻草人身体里，我看到了不该看到的事。
^se01,file:none






％v_min3083
【柳之濑凑】
「喂喂，虽然被尤希说是疲倦期，不过疲倦期饭团和疲倦期茶泡饭哪一个比较适合圣诞节啊」
^chara04,file4:1_,file5:02




％v_asa1343
【小仓朝日】
「唔嗯——因为芥末疲倦期很和风，所以基本上不是很合圣诞节吧」
^chara07,file5:00





％v_miz3144
【花之宫瑞穗】
「但是洋气一点的话不就没有问题了吗？疲倦期面之类的」
^chara06,file5:04





　话说到现在还没有人去吐槽疲倦期啊。




％v_asa1344
【小仓朝日】
「那么在法式面包里塞满芥末疲倦期和人造黄油，变成法式疲倦期之类的怎么样。制作方法易于上手而且意外地美味可口」
^chara07,file5:06





％v_min3084
【柳之濑凑】
「是那样啊。这真是有法～式感觉啊」
^chara04,file4:0_,file5:00





％v_miz3145
【花之宫瑞穗】
「凑，感想混杂……」
^chara06,file4:2_,file5:03





　没错，凑大小姐从小时候开始就常常混杂感想。








^chara05,file4:0_
^se01,file:SE519,loop:true





％v_ufj3149
【尤希尔】
「等、等等……那个，比起那个，这个教室的空调是不是好过头了……我突然感觉到了令人不快的寒气……」





















％v_nan3006
【名波七爱】
「哦呵呵，哦呵呵，吵死了，你是猫头鹰吗，满口惹人烦的话语。想要调戏别人，你用的是几万世纪前的手段啊，现在连乳臭婴儿都不用这些了。老老实实低下头说请和我一起玩吧，不过我拒绝，可恶的家伙」
^message,fontsize:2:2
^chara02,file0:名波七愛/,file1:NAN_,file3:0_,file5:08

％v_ufj3150
【尤希尔】
「好、好冷……就像是雄伟的阿尔卑斯山的冬天的说，好冷好冷……啊啊，要是这个时候我可爱的莫特卡雷（名字谐音前男友的那只狗）叼着葡萄酒赶到我这的话，身体就会马上温和起来」
^message,fontsize:24:24
^chara05,file4:1_,file5:06
^se01,file:none

　在聚集了妙龄少女的教室里一鸣惊人。「让前男友来温暖？」「嘛，何等的胆大妄为」「不愧是欧美人思想真开放」「不是吧，看那家伙的样子没想到是个出乎意料的婊子啊」「下半身也一定松～松的」。
^se02,file:黄色い歓声～きゃーきゃー





％v_ufj3151
【尤希尔】
「在、在说什么！太没礼貌了，不要随心所欲就散布谣言，莫特卡雷只是只可爱的狗的说」
^chara05,file4:0_,file5:05




　气氛更加强烈了。「前男友只是狗！？」「是听话的性奴隶吧」「让男人屈服以获取扭曲的快感啊」「不是吧，看那家伙的样子想不到还是个抖S」「下半身也一定松～松的」。
^se02,file:黄色い歓声～きゃーきゃー

^sentence,fade:cut
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:05,x:$right,time:0,addcolor:$e00030

^sentence,wait:click:300
^chara01,scalex:300,scaley:300,time:300,alpha:$00,mulcolor:$ff,addcolor:$ff0000
^chara05,motion:桴偔
^se01,file:SE027
^se02,file:none

％v_ufj3152
【尤希尔】
「火大！从刚才开始是哪位的说啊！愚弄有着强大自尊心的让梅尔伯爵家的女儿·尤希尔之名的无礼者！萨莎，立刻给我找到并抓住她！」
^chara01,file0:none,x:640,scalex:100,scaley:100,mulcolor:$FFFFFF,addcolor:$000000
^chara05,file5:15

％v_ufj3153
【尤希尔】
「萨莎！？萨莎你在干什么！」
^chara05,file4:1_,file5:05




％v_sbj3008
【萨莎】
「『不是吧，看那家伙的样子没想到是个肉便器』『下半身的确很松～』……呃？哎呀，大小姐，您叫我？」





％v_ufj3154
【尤希尔】
「是你吗喂！」
^chara05,file4:0_






^effect,motion:フラッシュ揰柵2
^se01,file:SE107





　似乎尤希尔大人时常也会从综艺节目中记住新的日语。



　课外活动终于迎来了混沌的全盛期。
^chara04,file0:none
^chara05,file0:none
^chara06,file0:none





％v_asa1345
【小仓朝日】
「看来各位的心思已经完全融入到暑假里了」
^chara07,file5:01
^se01,file:none




％v_miz3146
【花之宫瑞穗】
「嗯，今天和平常不同，脱线的有很多啊」
^face,file:花之宮瑞穂/MIZ_F_1_0_04





％v_lun3203
【樱小路露娜】
「脱线的只有你们而已，干线可没有停，还在继续前进哟」
^face,file:ルナ/LUN_F_1_0_01







％v_yat3027
【山吹八千代】
「呃，然后关于后年3月的毕业典礼……」
^chara01,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:02,alpha:$FF






^se01,file:SE811





　说是没有停下继续前进，其实列车已经闯到终点站的月台了。



％v_miz3147
【花之宫瑞穗】
「我该怎么办，不知从何时起看朝日就萌生出了尊敬的感情」
^chara01,file0:none
^face,file:花之宮瑞穂/MIZ_F_1_2_03




％v_asa1346
【小仓朝日】
「真是可惜。关于菲利展，我想早点做好心理准备」
^chara07,file5:04



％v_min3085
【柳之濑凑】
「好，大家都去道歉，然后回到原来的话题吧」
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:1_,file5:05
^chara05,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:05
^chara06,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:2_,file5:05





％v_min3086
【柳之濑凑】
「老师对不起！我们！」
^chara04,file4:0_
^music01,file:BGM14
^se01,file:none











【瑞穗＋尤希尔＠全班学生】
「我们！」




％v_miz3148
【花之宫瑞穗】
「我们！」
^chara06,file4:0_




％v_ufj3155
【尤希尔】
「我们！」
^chara05,file4:0_




％v_min3087
【柳之濑凑】
「说实话我压根就没在听！」
^chara04,file4:2_





【瑞穗＋尤希尔＠全班学生】
「没在听！」




％v_miz3149
【花之宫瑞穗】
「没在听！」
^chara06,file4:2_




％v_ufj3156
【尤希尔】
「没在听！」
^chara05,file4:1_




％v_min3088
【柳之濑凑】
「好高兴！暑假！」
^chara04,file4:0_,file5:04





【瑞穗＋尤希尔＠全班学生】
「暑假！」





％v_miz3150
【花之宫瑞穗】
「暑假！」
^chara06,file5:04




％v_ufj3157
【尤希尔】
「暑假！」
^chara05,file5:04




％v_min3089
【柳之濑凑】
「真好吃！疲倦期！」
^chara04,file4:1_





【瑞穗＋尤希尔＠全班学生】
「法式面包出乎意料得好吃！」





％v_miz3151
【花之宫瑞穗】
「法式面包出乎意料得好吃！」
^chara06,file5:00




％v_ufj3158
【尤希尔】
「法式面包出乎意料得好吃！」
^chara05,file5:00






％v_sbj3009
【萨莎】
「不要害怕！适婚期！」





【瑞穗＋尤希尔＠全班学生】
「因为工作就是恋人！」





％v_miz3152
【花之宫瑞穗】
「因为工作就是恋人！」
^chara06,file5:05




％v_ufj3159
【尤希尔】
「因为工作就是恋人！」
^chara05,file5:05





％v_yat3028
【山吹八千代】
「嗯，那么开始发毕业证书。相泽同学──」
^face,file:山吹八千代/YAT_F_1_0_02




％v_min3090
【柳之濑凑】
「等等……老师对不起……！」
^chara04,file5:08
^music01,file:BGM50
^se01,file:SE146


％v_lun3204
【樱小路露娜】
「山吹老师，不好意思，能不能稍微回到刚才的话题。关于菲利展，我也想再理一下思路」
^face,file:ルナ/LUN_F_1_0_01
^chara04,show:false
^chara05,show:false
^chara06,show:false





％v_yat3029
【山吹八千代】
「是吗。那么没办法，既然认真听讲的樱小路同学都那么说了」
^face,file:山吹八千代/YAT_F_1_0_01





　八千代小姐发出了像事先配合好的那种夸张的叹息。







％v_ufj3160
【尤希尔】
「萨莎。因为今天的你稍微兴奋过头了，所以暂时去走廊那边和北斗玩吧」
^chara05,file5:00




％v_miz3153
【花之宫瑞穗】
「是啊。北斗，可以拜托你吗」
^chara02,file0:北斗/,file1:HOK_,file5:04,x:$c_right,time:0
^chara06,file4:0_,file5:00






％v_hok3006
【杉村北斗】
「当然没问题。只要是瑞穗大人的命令，我甚至可以让那个人的灵魂回归大地」
^chara02,show:true
^chara03,$faceonly_off,show:false,x:$c_left,time:0






％v_sbj3010
【萨莎】
「呵，灵魂会被压倒性的美妙绝技送回大地的是你那边。哈哈哈！那么，来吧！可爱的小娃娃！」
^chara03,show:true




^chara02,file0:none
^chara03,file0:none
^se01,file:SE049
^se02,file:SE303





　关系很好的两人今天也朝气十足地跑向外面。




％v_min3091
【柳之濑凑】
「七爱，拜托你去看着她们！」
^chara02,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:02,show:false,x:1270,time:0
^chara04,file5:05










％v_nan3007
【名波七爱】
「我马上就去。七爱是大小姐的千里眼。七爱会代替您那美丽眼眶中的两颗宝石，看清他们正在腐败的身体」
^message,fontsize:18:18
^chara02,show:true



　名波小姐一边嘟囔一边走了出去。
^message,fontsize:24:24
^chara02,x:1600,time:100
^se01,file:none
^se02,file:SE303




　然后八千代小姐重新开起了班会。
^chara01,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:02,show:true
^chara02,file0:none,x:640,time:0
^music01,file:none




％v_yat3030
【山吹八千代】
「菲利亚·圣诞节·时装展。通称『FCC』，还被称为『菲利展』，或者简单说就是『展览会』」
^chara01,file5:01
^music01,file:BGM12




％v_yat3031
【山吹八千代】
「把大家在课堂上完成的作品以展览会的形式对外公开的活动」
^chara01,file5:00




％v_lun3205
【樱小路露娜】
「嗯……」
^face,file:ルナ/LUN_F_1_2_05



％v_asa1347
【小仓朝日】
「？」
^chara07,file5:01




　露娜大人突然皱了下眉头。怎么说。虽然很在意，不过话说到一半就被打断，我会不好意思，之后再去问问吧。
^se02,file:none





％v_yat3032
【山吹八千代】
「关于举办日期，因为现在还在协调中，我想正如命名那样，应该是在圣诞节前后举行」
^chara01,file5:01





　距离现在还有五个月。虽然很高兴，不过这个数字说长也长说短也短。





％v_yat3033
【山吹八千代】
「会场里除了一般客人外，预计也能见到很多所谓的新闻记者和业内人士之类」
^chara01,file5:02





　举个例子，八千代小姐以销量一流的杂志『QUATZE·DE·ROCHE』开头，罗列了许多优秀的杂志和设计师。





　我们被告知这些之后都惊呆了。





％v_miz3154
【花之宫瑞穗】
「真是大吃一惊。虽然听说是很大型的活动，但是居然如此引人注目」
^chara06,file5:07




％v_min3092
【柳之濑凑】
「诶？我以为这只是艺术发表会的豪华版？」
^chara04,file4:0_,file5:07





％v_miz3155
【花之宫瑞穗】
「嗯，嗯」
^chara06,file5:03





　会同意这个，只是因为瑞穗是不会说NO的大和抚子。





％v_min3093
【柳之濑凑】
「怎怎、怎么办……在那么多高人面前，像我们这样的菜鸟一边上课看着教科书一边制作的衣服，完全不够格啊……」
^chara04,file4:1_,file5:09





％v_yat3034
【山吹八千代】
「柳之濑同学真是一无所知啊。并不是发表学生每个人的作品，而是发表每四人为一小组制作的作品」
^chara01,file5:09





％v_min3094
【柳之濑凑】
「啊，是吗。话说之前好像确实有以小组为单位的课」
^chara04,file4:0_,file5:07





％v_min3095
【柳之濑凑】
「哈，太好了。这样的话就是组内分担职务，然后去做各自擅长的部分了。嗯，这样说不定不管哪个组都能够做出赏心悦目的作品」
^chara04,file5:04





％v_ufj3161
【尤希尔】
「哈，没必要那么担心」
^chara05,file5:00





％v_ufj3162
【尤希尔】
「反正享誉全球的人是来看『那个J·P·史丹利化的时装展』而聚集于此的；也就是说，对于登上讲台的外行学生的游戏作品，根本连看都不想看」
^chara05,file4:0_,file5:09





％v_yat3035
【山吹八千代】
「这个，诶诶，的确……不能完全否定」
^chara01,file5:03





　我再一次意识到让的才能在这个世界拥有如此强大的吸引力。





％v_yat3036
【山吹八千代】
「但是」
^chara01,file5:01






％v_lun3206
【樱小路露娜】
「但是」
^face,file:ルナ/LUN_F_1_0_01




　在八千代小姐回话的时候，露娜大人也说出了同样的话。
^chara01,file5:07




　这正是我想说的，从双眼中发出了恶作剧般的光芒。
^chara01,file0:none





％v_lun3207
【樱小路露娜】
「但是，正因如此，你们不想让那些长着骆驼眼睛般的家伙们看到我们的才能后，瞬间醒悟吗？」
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:00





　教室里一瞬间静了下来。





　但是我马上点了点头。




％v_asa1348
【小仓朝日】
「太棒了」
^chara07,file5:07




　我不是学生，只是服侍学生的人，但是想做些允许范围内的后援工作。
^chara05,x:1140,time:0





％v_ufj3163
【尤希尔】
「哼」
^chara05,file4:1_,file5:00,show:true
^se01,file:SE309




　先是尤希尔大人毅然地站了起来。
^chara02,file4:2_,file5:02





％v_ufj3164
【尤希尔】
「被你抢先一步说出来了啊，我也是那么想的说」
^chara05,file5:09




　接着，瑞穗大人举起了小小的手。
^chara06,x:140,time:0






％v_miz3156
【花之宫瑞穗】
「嗯……嗯，正好我也那么想……这样可能也不错……」
^chara06,file4:2_,file5:00,show:true



　接着凑露了出来。
^chara02,file4:0_
^chara04,x:815,time:0





％v_min3096
【柳之濑凑】
「好像很有意思，让我也加入吧」
^chara04,file4:1_,file5:00,show:true
^se01,file:SE309

^chara02,file4:2_


　最后我也说了。
^chara02,x:465,time:300






％v_asa1349
【小仓朝日】
「太棒了。各位，请务必让我也帮忙」
^chara07,file5:06





　露娜大人的嘴角扬起了满意的微笑。
^se01,file:none




％v_lun3208
【樱小路露娜】
「看来决定好了，现在决定要奋起直追的人，放学后到沙龙集合」
^chara02,file5:00



　八千代小姐露出了慈母般的微笑注视着我们。
^chara04,file4:0_
^chara05,file5:04
^chara06,file5:04





％v_yat3037
【山吹八千代】
「嗯，嗯……出色的上进心，老师很高兴。如果有什么我能做到的事，一定要说出来啊」
^face,file:山吹八千代/YAT_F_1_0_00





％v_min3097
【柳之濑凑】
「啊，那么我有一个不明白的地方」
^chara04,file5:07





％v_yat3038
【山吹八千代】
「什么？你想问什么都可以」
^face,file:山吹八千代/YAT_F_1_0_04





％v_min3098
【柳之濑凑】
「老师你真的没有男朋友吗？」
^chara04,file4:0_,file5:08





％v_yat3039
【山吹八千代】
「萤——火——虫的——」
^face,file:山吹八千代/YAT_F_1_0_04





　漫漫暑假开始之前，在这个好日子里，私立菲利亚女子学院的柳之濑凑同学的毕业典礼被悄悄地举办了。












^message,show:false
^music01,file:none


^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー拫_廲
^bg01,file:bg/BG18a
^chara02,file0:none
^chara04,x:640,time:0
^chara05,file0:none
^chara06,file0:none





％v_min3099
【柳之濑凑】
「嘛，我回来了」
^music01,file:BGM13





　放学后。





　凑被带到特别指导室里，很晚才来到沙龙。




　像在哪里被脱了一层皮似的，感觉在那里的是和一个小时前完全不同的柳之濑凑。
^chara06,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:1_,file5:02,show:false,x:$right,time:0





％v_miz3157
【花之宫瑞穗】
「怎、怎么了？」
^chara06,show:true





％v_min3100
【柳之濑凑】
「嗯，山吹老师是大人」
^chara04,file4:1_,file5:00





　对于大家含糊不清的疑问，凑淡淡地解答道。




％v_min3101
【柳之濑凑】
「话说各位，你们知道恋和爱有什么不同吗？那个啊，知道喜欢的人所有的事是恋，知道所有的事并不断原谅这些就是爱。呵呵」
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:2_,file5:02,show:false,x:$left,time:0
^chara04,file4:0_,file5:09




　虽然凑的脸在笑，但是眼睛没有笑。
^chara02,show:true




％v_miz3158
【花之宫瑞穗】
「朝日，怎么办。凑发出了让人觉得她好像有丰富恋爱经验的气味」
^chara06,file4:0_,file5:03




％v_asa1350
【小仓朝日】
「即、即使您问我怎么办……」
^chara07,file5:04





　在这空白的一个小时内，凑究竟受到了何等严厉的教育指导。





％v_min3102
【柳之濑凑】
「哟，朝日。为什么人类这种动物会一个个地给繁殖本能赋予恋爱这样赞美过剩的名称。这难道也是因为吃下了智慧的果实，从而懂得了羞痴之心而带来的无法挣脱的十字架吗？」
^chara04,file5:01




％v_asa1351
【小仓朝日】
「露娜大人，怎么办，凑大小姐发出了富有自我启发的气味」
^chara07,file5:02





％v_lun3209
【樱小路露娜】
「给她热血少年漫画，大概一个小时状况就会减轻」
^chara02,file5:01




％v_asa1352
【小仓朝日】
「请、请用，凑大人。『网球玉子』的最新一期（注：恶搞日本漫画《网球王子》）」
^chara07,file5:01






％v_miz3159
【花之宫瑞穗】
「啊，不行！那个现在很危险，会让她在错误的方面觉醒」
^chara06,file5:07




％v_asa1353
【小仓朝日】
「是那样吗？那么『里子的篮球』呢？（注：恶搞日本漫画《黑子的篮球》）」
^chara07,file5:02





％v_miz3160
【花之宫瑞穗】
「很糟糕，现在不是最佳时机」
^chara06,file4:1_,file5:06




％v_asa1354
【小仓朝日】
「好难啊。那么『范马牙』怎么样（注：恶搞日本漫画《范马刃牙》）」
^chara07,file5:04





％v_miz3161
【花之宫瑞穗】
「那个没有问题」
^chara06,file5:04




％v_asa1355
【小仓朝日】
「太好了，这种处理方法看来可以……那么，凑大小姐，到这边慢慢地来吃阅读药吧」
^chara07,file5:08




％v_ufj3165
【尤希尔】
「那么在这期间，我们继续商谈吧」
^face,file:ユルシュール/UFJ_F_1_0_00

^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/bg_wh
^chara02,show:false,x:140,time:0
^chara04,show:false,x:465,time:0
^chara05,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:01,show:false,x:1140,time:0
^chara06,show:false,x:815,time:0
^music01,file:none




^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG18a
^chara02,file5:02,show:true
^chara04,file5:04,show:true
^chara05,file5:02,show:true
^chara06,file5:02,show:true





％v_min3103
【柳之濑凑】
「呀，螳螂真强啊」





　过了一会儿，凑像是摆脱了中邪般恢复了平时的笑容。
^music01,file:BGM13



％v_asa1356
【小仓朝日】
「啊，欢迎回来，凑大小姐，现在感觉如何？」
^chara07,file5:07





％v_min3104
【柳之濑凑】
「嗯？没事啊？出乎意外的Mantis」
^chara04,file5:00




　Mantis［英］螳螂。
^se01,file:SE064





　嗯，虽然不是很清楚，不过这才是健康的凑。





％v_min3105
【柳之濑凑】
「关于时装展讨论得怎么样了」
^chara04,file5:04






％v_lun3210
【樱小路露娜】
「啊啊，大致的提纲都已经成形了，顺序回头再说吧」
^chara02,file5:00,show:true





％v_lun3211
【樱小路露娜】
「如果按八千代说的，菲利展是把学生在课堂上制作的作品进行发表……首先这里我就很看不惯」
^chara02,file5:01




　在八千代小姐对时装展进行说明的时候，露娜大人不高兴地皱了眉头是因为这个。
^se01,file:none





％v_min3106
【柳之濑凑】
「为什么？」
^chara04,file5:07





％v_lun3212
【樱小路露娜】
「这是当然的吧。上课是上课。那是专门给人高效地磨练技术，培育感性，积累知识和经验的场所。要我说的话，从性质上来说，从那衍生出来的作品不会跳出习作的范畴」
^chara02,file5:02





％v_min3107
【柳之濑凑】
「嗯嗯，是吗」
^chara04,file4:2_,file5:04





　这么说着，凑带着笑脸转向了我。











％v_min3108
【柳之濑凑】
「为什么？」
^chara04,file4:0_,file5:08




％v_asa1357
【小仓朝日】
「那个，我想大概露娜大人不是想做『练习作品』而是想做『作品』」
^chara07,file5:00





％v_lun3213
【樱小路露娜】
「…………」
^chara02,file5:01





　没有反驳，看来我的推测没有错。






％v_ufj3166
【尤希尔】
「哼，不愧是我的对手。果然我们都是天才，英雄所见略同的说」
^chara05,file5:09





％v_min3109
【柳之濑凑】
「尤希也是？」
^chara04,file5:07





％v_ufj3167
【尤希尔】
「是啊。学校给出的课题，怎么说好呢，让人一点劲都提不起来……」
^chara05,file5:02





％v_ufj3168
【尤希尔】
「教室的大多数人，虽然说了『那么干吧！』之类的话，但现在还没有人闪现出天才的灵感哦」
^chara05,file5:06





％v_min3110
【柳之濑凑】
「瑞穗呢？」
^chara04,file5:02





％v_miz3162
【花之宫瑞穗】
「学校的课程从几点到几点规定得很清楚，会有按照自己的速度进行工作的时候吧?」
^chara06,file5:00





％v_miz3163
【花之宫瑞穗】
「比如状态特别好的时候，即是长时间工作也精力充沛，这样就想继续干下去。反过来不在状态时，那天脑子都会转不过来，在学校上课时只会机械般地动着手」
^chara06,file5:02




％v_min3111
【柳之濑凑】
「原来如此，能干的人有能干的烦恼啊」
^chara04,file5:07





％v_min3112
【柳之濑凑】
「我是不能干的孩子，意思是，如果我只是单纯地听课的话，是追不上你们的，因此我会和大家一起加油的」
^chara04,file5:03





％v_lun3214
【樱小路露娜】
「说得不错。正因为你是这样的人，所以我从以前开始就很欣赏你」
^chara02,file5:00





　我也认同，凑从以前开始就是一个非常努力的人。





％v_min3113
【柳之濑凑】
「朝日你怎么样」
^chara04,file4:2_,file5:07




％v_asa1358
【小仓朝日】
「…………」




％v_asa1359
【小仓朝日】
「诶……？」
^chara07,file5:01




％v_min3114
【柳之濑凑】
「诶什么，所以啊，就是那种只要上课我就能满足，不用参加菲利展之类的意思。朝日的意见呢？」
^chara04,file5:01




％v_asa1360
【小仓朝日】
「啊，失礼了真是抱歉。我和大家也是一样的想法」
^chara07,file5:00




％v_asa1361
【小仓朝日】
「原本我就不是正式的班员，发表意见感觉有点太狂妄了……」
^chara07,file5:03





％v_lun3215
【樱小路露娜】
「朝日，不要再说这些无用的话了，八千代也那样说了吧」
^chara02,file4:0_





　课外活动的最后露娜大人帮我确认了一下，大会规定里似乎有那样的条款。





　关于特别学生（甲）和专属佣人（乙），如果希望得到帮助是可以的，根据本规定并没有限定范围。





％v_lun3216
【樱小路露娜】
「也就是说因为我们四人都拥有女仆，所以樱小路组可以理解为有全体八名成员」
^chara02,file5:01


％v_ufj3169
【尤希尔】
「是的啊。让梅尔组可以理解为有全体八名成员啊」
^chara01,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:03,show:false,x:1520,time:0
^chara03,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:03,show:false,x:2320,time:0
^chara05,file4:0_,file5:04
^chara07,$faceonly_off,file0:名波七愛/,file1:NAN_,file3:0_,file5:02,x:1920,time:0


^bg02,file:bg/BG18a,x:1920,time:0
^chara01,show:true
^chara02,file5:07
^chara03,show:true
^chara04,file5:07
^chara05,file5:07
^chara06,file5:07
^chara07,show:true
^music01,file:none
^se01,file:SE118

^sentence,wait:click:300
^bg01,x:-640,time:300
^bg02,x:640,time:300
^chara01,x:240,time:300
^chara02,x:-640,time:300
^chara03,x:1040,time:300
^chara04,x:-640,time:300
^chara05,x:-640,time:300
^chara06,x:-640,time:300
^chara07,x:640,time:300

％v_sbj3011
【萨莎】
「说话内容让我美（听）到了！」
^bg04,file:effect/廤拞慄1,show:true
^music01,file:BGM20

％v_nan3008
【名波七爱】
「嘭嘭」




％v_min3115
【柳之濑凑】
「什、什么！怎么可能，你们是──」
^chara04,file5:05










％v_min3116
【柳之濑凑】
「传说的柳之濑组黑暗三枪手！」
^chara04,file4:0_





％v_ufj3170
【尤希尔】
「怎、怎么可能……那就是那个传说的让梅尔组黑暗三枪手……」
^bg04,file:none
^chara05,file4:1_,file5:05
^se01,file:none





％v_hok3007
【杉村北斗】
「瑞穗大人，让您久等了真是对不起。花之宫组帝国游击队前来拜访」
^chara03,file5:00





％v_ufj3171
【尤希尔】
「请随意。我很看好你们啊，让梅尔组帝国游击队」
^chara05,file5:00




％v_asa1362
【小仓朝日】
「那个，那么承蒙好意，请让我发表一下见解，姑且先统一一下队伍名比较好……」
^face,file:朝日/ASA_F_1_0_04










％v_ufj3172
【尤希尔】
「是的啊，大家彼此都放下仇恨，按朝日所说的，把队名统一成让梅尔组吧」
^chara05,file5:06




％v_lun3217
【樱小路露娜】
「嘛，名字说白了只是个识别符号罢了。说实话什么都可以，但是只有让梅尔组不行」
^chara02,file4:2_,file5:02




％v_ufj3173
【尤希尔】
「火大！我其实也是，除了樱小路组以外什么名字都可以接受的说！」
^chara05,file4:0_,file5:05
^se01,file:SE027




％v_miz3164
【花之宫瑞穗】
「那个，为了公平起见，让我们四个以外的人来决定如何」
^chara06,file4:0_,file5:00





％v_min3117
【柳之濑凑】
「啊，这个主意很不错。那么朝日你决定吧」
^chara04,file4:2_,file5:04


％v_asa1363
【小仓朝日】
「呃……我！？为什么？」
^face,file:朝日/ASA_F_1_0_15
^chara04,file5:01
^se01,file:none

^sentence,wait:click:300
^bg02,x:1920,time:300
^bg01,x:640,time:300
^chara01,x:1520,time:300
^chara02,x:140,time:300
^chara03,x:2320,time:300
^chara04,x:465,time:300
^chara05,x:1140,time:300
^chara06,x:815,time:300
^chara07,x:1920,time:300

％v_min3118
【柳之濑凑】
「呀，不知道为什么，感觉你应该是最圆滑的，你没有这样的感觉吗？」

％v_ufj3174
【尤希尔】
「哈？是这样吗？朝日、七爱、北斗、萨莎……哎呀，朝日的确是最正经的说」
^bg02,file:none,x:640,time:0
^chara01,show:false
^chara03,show:false
^chara05,file5:03
^chara07,show:false

％v_sbj3012
【萨莎】
「哈哈哈！真是败了，居然被那个可恶的小鬼这样说我」
^chara03,file0:none,x:640,time:0
^face,file:サーシャ/SBJ_F_0_0_04
^chara07,file0:none,x:640,time:0

％v_miz3165
【花之宫瑞穗】
「怎么样，朝日？决定用哪个组？」
^chara01,file0:none,x:640,time:0
^chara06,file5:04



％v_asa1364
【小仓朝日】
「不，怎么会，即使您那么问我！我也很为难的，没法做决定！」
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:0_,file5:15





％v_min3119
【柳之濑凑】
「没关系的，如果是朝日的决定，不会有人有意见的」
^chara04,file5:04




％v_miz3166
【花之宫瑞穗】
「没错哦？虽说大家喜欢朝日的程度不及我，不过我还是很喜欢朝日的，虽说大家喜欢朝日的程度不及我」
^chara06,file4:1_,file5:00





％v_min3120
【柳之濑凑】
「这孩子为什么要说两次？」
^chara04,file5:02





％v_ufj3175
【尤希尔】
「并、并不是说我很喜欢朝日！只是，嘛，因为是做事干净利索的女仆？所以多少会有些好评，多少会有些好评」
^chara05,file4:1_,file5:08





％v_min3121
【柳之濑凑】
「这算什么，流行语吗？」
^chara04,file5:04





％v_lun3218
【樱小路露娜】
「真是的，你们这些家伙全是朝日脑残粉吗」
^chara02,file4:0_,file5:06





％v_lun3219
【樱小路露娜】
「啊啊，是啊，这样好了，直接叫朝日班不就行了吗」
^chara02,file5:00




％v_asa1365
【小仓朝日】
「啊哈哈……露娜大小姐，那样的玩笑……」
^chara07,file5:08

^sentence,fade:cut
^chara06,file4:0_,file5:04


％v_miz3167
【花之宫瑞穗】
「嗯嗯，这个主意很不错！我赞成！我赞成！」
^chara06,motion:桴偔,speed:200



％v_asa1366
【小仓朝日】
「诶？」
^chara07,file5:00

^sentence,fade:cut
^chara04,file4:0_,file5:05


％v_min3122
【柳之濑凑】
「我、我也赞成！我也赞成！」
^chara04,motion:桴偔,speed:200



％v_asa1367
【小仓朝日】
「诶诶？」
^effect,motion:墶徴寕
^chara07,file5:16





％v_ufj3176
【尤希尔】
「嘛，这个折衷的办法还不坏啊，这个折衷的办法还不坏啊」
^chara05,file5:00

％v_asa1368
【小仓朝日】
「诶诶诶诶诶诶诶！？」
^message,fontsize:29:29
^effect,motion:怳摦宲懕
^chara07,file5:15

^effect,motion:def

　我们的队名就这样定下来了。
^message,fontsize:24:24
^chara02,file0:none
^chara04,file0:none
^chara05,file0:none
^chara06,file0:none


　队名为『朝日班』，在面向外国人的报刊上注册了『Rising Sun』这个名字。



％v_asa1369
【小仓朝日】
「呜呜呜……只是个女仆却当看板什么的，感觉压力好大……」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:04
^chara07,file5:14





％v_lun3220
【樱小路露娜】
「你作为谋求和平的首领最合适不过了，虽然对不起你，但还是拜托了」
^chara01,show:true



％v_asa1370
【小仓朝日】
「是……承蒙您赐我这来之不易的荣誉，我会努力忍耐的……」
^chara07,file5:12





　不知道为什么，我感觉到了名波小姐的蔑视，这里还是忍耐一下吧。
^music01,file:none








％v_lun3221
【樱小路露娜】
「好，那么作为今天的总结，现在开始发表演讲」
^chara01,file5:00





％v_lun3222
【樱小路露娜】
「我们朝日班，为了能在即将到来的12月菲利亚·圣诞节·时装展中获得享誉世界的顶级设计师们的赏识，要集合大家的力量制作最上等的礼服」
^chara01,file5:01
^music01,file:BGM00





％v_lun3223
【樱小路露娜】
「为此，我们不能像其他学生那样满足于普通的教学课程。我们应充分利用节假日和放学后时间，制作出让那些被人称为一流的家伙另眼相看的最上等礼服」
^chara01,file4:2_





％v_lun3224
【樱小路露娜】
「我们有缘能组成一个团体。我们不会因为彼此不熟悉而放任，时而刻薄的言语相讥是源于我们的互不妥协，让我们为制作出那空前绝后的礼服而一起努力吧！」
^chara01,file5:00




％v_lun3225
【樱小路露娜】
「可以了，开门见山直说吧，还有什么问题吗」
^chara01,file5:01
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:02,show:false,x:890,time:0





％v_ufj3177
【尤希尔】
「为什么露娜要理所当然地来主持啊，这就是最大的疑问，不过今天就算了的说」
^chara02,show:true

^sentence,wait:click:50
^chara01,x:515,ay:50,time:100

^sentence,wait:click:200
^chara01,x:390,ay:0,time:200

％v_ufj3178
【尤希尔】
「我想问的只有一个，那就是队内的职务划分的说」
^chara02,file5:01



　有点小小的紧张。





　尤希尔大人想要确认的是制作衣服的主要内容，也就是由谁来担当设计师这一点吧。





　不管哪一部分都很重要，这点是不会变的。但意料之中的是，设计师是大家的梦想，大家都曾憧憬成为设计师。











　并非毛遂自荐，当然，应该是在学校里深受好评的露娜大人来做设计。





　如果本人在这里亲自竞选，又有Quartz奖审查一次通过的实际成果，尤希尔大人也无法作出现实性的反驳。





　但是露娜大人这样说了。





％v_lun3226
【樱小路露娜】
「用民主选举怎么样」
^chara01,file5:00





％v_lun3227
【樱小路露娜】
「在菲利展为了让模特穿上自己的设计，大家都试着画画实际的服装设计图吧」
^chara01,file5:01





％v_lun3228
【樱小路露娜】
「虽然不会限制只出一个点子，不过太多就麻烦了……对了，一个人设计三个点子吧」
^chara01,file5:02





％v_lun3229
【樱小路露娜】
「一个星期后带着三张设计图来集合，由全体成员来进行审查。最后大概会用多数表决的方式进行，目前还想不到其他更恰当的选拔办法，如何？」
^chara01,file5:01





％v_ufj3179
【尤希尔】
「这个倒是无所谓。要点就是只要能设计出让全体成员叫好的作品就可以了吧？」
^chara02,file5:00




％v_lun3230
【樱小路露娜】
「就是如此」
^chara01,file5:00





　没有比这个更简单的解决方法了。





　正因如此才能立竿见影，黑白分明。





　一点也不含糊。





　愿赌服输，毫无借口可言。





　这样的话我就──





％v_lun3231
【樱小路露娜】
「朝日。你当然也会参加这场设计比赛吧？」
^chara01,file4:0_




％v_asa1371
【小仓朝日】
「…………」
^chara07,file5:01





　我无意识地顿了一下。




％v_asa1372
【小仓朝日】
「可以让我参加吗……」
^chara07,file5:09





％v_lun3232
【樱小路露娜】
「当然，为了不留下遗憾，尽力而为吧」
^chara01,file5:04





　沉重的话语。与从容不同，那个微笑拥有绝对王者的威严。





　那个微笑，温柔而严厉。




％v_asa1373
【小仓朝日】
「真是非常感谢」
^chara07,file5:00





％v_lun3233
【樱小路露娜】
「为了不留下遗憾」
^chara01,file4:2_,file5:00




％v_min3123
【柳之濑凑】
「为什么大家都要说两次？」
^face,file:柳ヶ瀬湊/MIN_F_1_0_08






^message,show:false
^music01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC01






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2





@@SecneBack





\jmp,@@RouteBunki,_SelectFile






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
