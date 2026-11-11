@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"同一屋檐下","12月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG01k","花之宮瑞穂／嶗彫楬ルナ／ユルシュール／柳ヶ瀬湊／サーシャ／名波七愛／悪懞北斗"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset


















































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲,wait:click:2000
^bg01,file:bg/寧愗傝懼傢傝夋柺_12寧





^sentence,fade:cut,wait:click:1500





^sentence,fade:overlap:800
^bg01,file:bg/BG_wh






^bg01,file:bg/BG01k





^music01,file:BGM32





　第二天一早，我时隔好久之后，和其他女仆一起早起，加入了准备早餐的队伍。





^bg01,file:bg/BG_wh






^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG31a





　接着坐在露娜大人的身旁辅佐用餐。在等待的时候，瑞穗出现在餐厅里。
^sentence,fade:rule:500:wipe_01:$00
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:03





％v_miz0687
【花之宫瑞穗】
「早上好……各位」





％v_min1011
【柳之濑凑】
「嗯，早上好……瑞穗，今天起朝日也一起……」
^chara02,$faceonly_on,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:00,show:false





　瑞穗微微向这边看了一眼。现在的我无法读懂深藏在那双眼睛里的感情……
^chara01,file5:01





％v_miz0688
【花之宫瑞穗】
「……好久不见。看起来气色不错，太好了」
^chara01,file4:2_,file5:02





　瑞穗并没有看向我，只是面带微笑地说完了话。那副无力的样子让北斗小姐露出了拼命隐藏着的痛苦。





％v_miz0689
【花之宫瑞穗】
「比起那个……昨天的事情很抱歉，突然之间就回房了……其实也没多大事啦」
^chara01,file5:03





％v_lun1114
【樱小路露娜】
「真是的，距离菲利展开始已经没多少时间了，不要勉强自己」
^chara03,$faceonly_on,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:01,show:false





％v_min1012
【柳之濑凑】
「说、说的是啊……瑞穗还要让朝日来穿吧？露娜和尤希尔那边，还差一点就完成了」





　凑大胆地提了下另外一边的事情。虽然瑞穗略有反应，但却没有立刻回答。
^chara01,file5:06





％v_lun1115
【樱小路露娜】
「……今后朝日也要作为小组的一员一起行动。我这边，瑞穗那边，都会协助」
^chara01,file4:1_
^chara03,file5:00





％v_ufj0628
【尤希尔】
「是的啊。不认真下令的话，朝日也满足……不对，那个……」
^chara04,$faceonly_on,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:0_,file5:03,show:false





　尤希尔大人绞尽脑汁，为了说得不像是在斥责瑞穗……瑞穗也感受到了那份温柔。





％v_miz0690
【花之宫瑞穗】
「……符合小仓小姐的……体型，继续制作的话，没问题的」
^chara01,file4:2_





　那称呼让我的心揪紧了些……但是，我不会那么轻易被打败。





％v_lun1116
【樱小路露娜】
「也就是……信任朝日的本事啊。我明白了，不多说了」
^chara03,file5:01





％v_min1013
【柳之濑凑】
「瑞穗，之后来[rb,检查,check]下我负责的部分吧。精神稍微好点再来也行哦」





％v_ufj0629
【尤希尔】
「……那个……那那、那个，虽然现在才道歉。瑞穗，抱歉向你说了些失礼的话」
^chara04,file5:06





％v_ufj0630
【尤希尔】
「多吃点饭……那个，才有益身体的说。吃着朝日做的料理，露出一副心满意足的样子，很有魅力哦」
^chara04,file5:09











％v_miz0691
【花之宫瑞穗】
「…………」
^chara01,file4:0_,file5:03





　瑞穗看着面前准备的日式早餐，那是我准备的……希望她多少能吃点。





％v_min1014
【柳之濑凑】
「不、不能不吃饭哦……瑞穗。因为那是朝日为了你才努力……」
^chara02,file4:1_,file5:03





％v_lun1117
【樱小路露娜】
「……凑」
^chara03,file5:02





　露娜大人让凑不要再说了。是的……无法强迫她做到心意相通。






^sentence,fade:rule:300:僽儔僀儞僪_拞廲
^bg01,file:bg/BG_bl
^chara01,show:false
^music01,file:none





　即便如此，我也不安地闭上了眼睛。若是再次被拒绝的话，我……











％v_ufj0631
【尤希尔】
「瑞穗……」
^chara04,file5:07





％v_hok0245
【杉村北斗】
「大小姐……」
^chara05,$faceonly_on,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:05,show:false






^bg01,file:bg/BG31a
^chara01,file4:0_,file5:01,show:true





　听见两人吃惊的声音……我睁开了双眼，接着，瑞穗吃饭的样子映入眼帘。





％v_miz0692
【花之宫瑞穗】
「……真好吃」





％v_hok0246
【杉村北斗】
「……唔……」
^chara05,file5:08
^music01,file:BGM12





　激动不已的北斗小姐捂住了脸，双肩不停地颤抖。在座的各位都露出了安心的微笑。





％v_miz0693
【花之宫瑞穗】
「大家都怎么了……？再不快点吃的话，可是会迟到的哦」
^chara01,file5:00





％v_ufj0632
【尤希尔】
「不要说得事不关己的说啊……你以为是谁才把大家惹哭的啊」
^chara04,file5:13





％v_lun1118
【樱小路露娜】
「真是的……什么性格嘛。今后也要老老实实地吃饭，要是生活在我这里结果变瘦了，那就麻烦了」
^chara03,file5:00





％v_miz0694
【花之宫瑞穗】
「诶诶……对不起，已经没事了」
^chara01,file5:04





　虽然看起来还有些虚弱，但这是瑞穗到这里以来最自然的微笑了。即使她没有向这边看过一眼，但我已经很欣慰了。







^sentence,fade:anime:300:傾僯儊ー僔儑儞/僋儕僢僩:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^music01,file:none






^sentence,fade:anime:300:傾僯儊ー僔儑儞/僋儕僢僩:$00
^bg01,file:bg/BG12g





　学院里菲利展的准备工作正有条不紊地进行着，正式比赛使用的大厅里也开始了彩排。





^message,show:false
^bg01,file:bg/BG_wh







^bg01,file:bg/BG13b
^music01,file:BGM11





　除了我们之外的小组，也在继续做着剩下的作业，但是露娜大人却不在别人的面前展示自己的服装。





％v_lun1119
【樱小路露娜】
「……瑞穗晕倒的事情，由学校向她本家报告了，恐怕是代理校长的指使吧」
^chara03,$faceonly_off,file5:01,show:true,x:$c_left
^chara04,$faceonly_off,file5:01,show:true,x:$c_right





％v_ufj0633
【尤希尔】
「难不成老师所说的放学后不要留下来……是指干涉学生生活的事情吗，这做得有些过火了的说吧」
^chara04,file5:05





％v_nan0182
【名波七爱】
「这所学校的体制就是如此，没有办法……对于出生于名门望族的人来说，只能遵从本家的意愿」
^chara02,$faceonly_off,show:true,x:$c_left
^chara03,show:false
^chara04,show:false
^chara05,$faceonly_off,file0:名波七愛/,file1:NAN_,file5:01,show:true,x:$c_right





％v_min1015
【柳之濑凑】
「嗯，还可以这样么……露娜的事情也是，真是那啥，不愿意让自家女儿轻松自在啊」





％v_sbj0126
【萨莎】
「出了自家女儿晕倒这种事情，也难怪一下子变成过度保护的模式，估计要过很久才能平静下来呢」
^chara02,show:false
^chara05,show:false
^chara06,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:01





　今天的萨沙小姐给人纯爷们的感觉……难道一认真起来的话，就会这样吗。





％v_lun1120
【樱小路露娜】
「从一开始就是这样，不过这也不能称得上是公平的比赛……朝日，你怎么样？」
^chara02,file4:0_,file5:01,show:true,x:$left
^chara03,file5:08,show:true,x:$center
^chara04,file5:01,show:true,x:$right
^chara06,show:false





　露娜大人让我不要逞强，若是坦白自己现在的心情的话……




％v_asa1986
【小仓朝日】
「……没问题的。我是一直都看着瑞穗设计这件衣服的」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:00,show:false




％v_asa1987
【小仓朝日】
「她想要做些什么，以什么为目标……我一边在思考这些一边在制作」
^chara07,file5:09





％v_min1016
【柳之濑凑】
「嗯……原来朝日这么了解瑞穗啊……要是这么说的话未免太孩子气了。我知道了，加油吧朝日！」
^chara02,file5:03





％v_ufj0634
【尤希尔】
「露娜这边的缝制工作也完成了，如果可以的话，我随时都可以给你帮忙」
^chara02,motion:桴偔,file5:00
^chara04,file5:00





％v_lun1121
【樱小路露娜】
「所以你就做好觉悟吧，我不是说过得脱层皮吗。要有想帮助我家女仆的心意才能行得通吧」
^chara03,file5:06





％v_ufj0635
【尤希尔】
「晒伤脱皮我才不愿意的说呢，我雪白的肌肤是那种瑞士宝石般的感觉哦」
^chara04,file4:1_,file5:04





％v_sbj0127
【萨莎】
「……果然这就是恋爱啊。是不是设计师不恋爱，就画不出好设计呢」
^chara02,show:false
^chara03,show:false
^chara04,show:false
^chara05,show:true
^chara06,file5:05,show:true,x:$c_left





％v_nan0183
【名波七爱】
「作家也一样，只有经历过惊天动地般恋爱的人，才能打动他人的心」
^chara05,file5:03





％v_ufj0636
【尤希尔】
「惊天动地的恋爱……我、我可没乱想哦。瑞穗、朝日和我……不可能有那种事」
^chara03,show:true,x:$c_left
^chara04,file4:1_,file5:18,show:true,x:$c_right
^chara05,show:false
^chara06,show:false





％v_lun1122
【樱小路露娜】
「啊，再扯下去就越来越麻烦了。差不多要回去了，尤希还得试穿，就陪我一起吧」
^chara03,file5:08





％v_ufj0637
【尤希尔】
「呵呵……可以吗？我会偷学你的技术，再超过你哦」
^chara04,file4:0_,file5:00





％v_lun1123
【樱小路露娜】
「啊啊，那不挺好的么。不那样做的话，再有个一百年你也赢不过我啊」
^chara03,file5:09





　露娜大人她们开始做回家的准备，没有再理我。回去之后，再继续作业吧。
^chara03,show:false
^chara04,show:false





％v_min1017
【柳之濑凑】
「尤希只知道强调对朝日的好感度……可恶，回头让我抱一下」
^chara02,file4:1_,file5:13,show:true,x:$center




％v_asa1988
【小仓朝日】
「凑、凑……大小姐。拥抱什么的可不行」
^chara07,file5:05





％v_min1018
【柳之濑凑】
「啊，越来越生气了。我决定了，友情也好怎样都好，我都要抱你。要是你认为尤希比我还喜欢你的话，那就麻烦了」
^chara02,motion:傉傞傉傞,file4:2_,file5:05
^se01,file:SE138





　凑的斗志越来越高涨，我也从正面接受那份友情了……哎，感觉我的肚量向着奇怪的方向扩大了。





％v_min1019
【柳之濑凑】
「喂，干嘛笑眯眯的。要犹豫的话我就从后面抱咯？」
^chara02,file5:08
^se01,$fadeout,file:none




％v_asa1989
【小仓朝日】
「啊，别别别……不过要抱的时候记得说一声啊，我怕会吓倒」





％v_min1020
【柳之濑凑】
「嗯、嗯……说完再抱。那什么啊，我呢……知道自己在做些不干脆的事情……」
^chara02,file4:1_,file5:13





　……正因如此，我才想要好好珍惜凑的这份心意，不想用一两句话敷衍对她的补偿。
^chara02,file5:18




％v_asa1990
【小仓朝日】
「我，把凑看得很重要，这件事从未变过」
^chara07,file5:00





％v_min1021
【柳之濑凑】
「……哈啊。就算被『朝日』甩了也没有感觉啊？糊里糊涂的」
^chara02,file4:0_,file5:03





％v_min1022
【柳之濑凑】
「不过……谢谢你，别在意我的心情。你倒不如获得幸福，让我好好地嫉妒一番吧」
^chara02,file5:00





　凑说完笑了笑，便赶在我前面走出了教室。望着她的背影，从脸颊流下来的泪水，还残留着夕阳的光辉。
^chara02,show:false







^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^music01,file:none






^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG07c





　……深夜两点左右，诸事不顺啊，反复试验，结果都到了这个时间。






^message,show:false
^bg04,file:bg/BG_bl,alpha:$80





　眼皮越来越沉重。就稍微休息会……到此为止，我……







^sentence,fade:rule:500:僽儔僀儞僪_抂廲
^bg01,file:bg/BG07c
^bg04,show:false





^effect,motion:廲徴寕




％v_asa1991
【小仓朝日】
「……哈」
^chara07,file3:4_,file5:15





　意识很容易离我而去……今天看样子只能先睡觉了，以前明明怎样通宵都没关系的。





　……以前和里想奈一起玩[rb,网游,online game]的时候，经常会玩到清晨，和那时候相比真是充实了许多啊。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_bl







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG04d





　去了下洗手间，然后再回房间。结果刚打算穿过漆黑的客厅时……




％v_asa1992
【小仓朝日】
「……嗯？」
^chara07,file5:01






^se01,file:SE710





　能够听到有人上楼的脚步声。虽然有些蹑手蹑脚，但还是能够听得出一些。





　……唔，糟了。我的房间没锁门……瑞穗大人的衣服就放在里面……！
^music01,file:BGM33







^sentence,fade:rule:500:wipe_02:$00
^message,show:false
^bg01,file:bg/BG_bl





　急忙赶回房间，我的脑海里浮现出了之前在教室里被谁盯着的一幕。





　难道说，不惜潜入公馆里要盗走设计吗……不，不能说没这种可能。







^message,show:false
^bg01,file:bg/BG07c
^effect,motion:怳摦
^se01,file:SE231




％v_asa1993
【小仓朝日】
「……呼，啊啊、太好了……」
^chara07,file5:03
^music01,file:none





　跑回房间，一眼先看到桌上的衣服。太好了，安然无恙……




％v_asa1994
【小仓朝日】
「……诶？」
^chara07,file5:01





　在衣服旁边有张折起来的纸条，那是从设计本上撕下的。






^se01,file:SE681





　拿起它打开之后……连我自己都吃了一惊，眼泪啪嗒啪嗒滴了下来。





　为了不弄花纸上的画，我赶紧用袖子擦掉了泪滴。即使如此，眼泪一时半会也停不下来。




％v_asa1995
【小仓朝日】
「……瑞穗……」
^chara07,file5:12
^music01,file:BGM14





　那张纸片上，写着瑞穗对我毫无头绪那几处的指示。





　……为什么她会来这里，她知道自己设计的难点……很在意那些地方。





　明明身体那么虚弱，还等到这种时候……为了等待给我这张纸的机会。





　看到今早瑞穗的模样，我觉得不能就此放弃。从被讨厌的地方重新来过，就相当于回到了起跑线。





　但是……不是这样的。她还是我所认识的那个瑞穗……还是那个一脸温柔笑容的她，原来一切都未曾改变。




％v_asa1996
【小仓朝日】
「啊啊……我完全不行。不过……」
^chara07,file5:29





　我为觉得有人来盗取设计图的自己感到羞耻。可是刚才的脚步声……并不是瑞穗，硬要说的话像是北斗小姐。





　……她也在看着我，还在我的身上下了赌注，即便没有一丝言语，我也感受到了这点。




％v_asa1997
【小仓朝日】
「……好了」
^chara07,file5:09





　擦干眼泪后，我再次开始工作起来。疲倦都被赶跑了……看着瑞穗的提示，身体像是重新获得自由的鱼儿一般充满能量。






^sentence,fade:rule:500:wipe_07:$00
^message,show:false
^bg01,file:bg/BG30h





　看向窗外，那是冬天的夜空……距离菲利展开始，已经没有时间多少了。
^sentence,fade:rule:500:wipe_07:$00





　……我没有办法穿上这件衣服，该如何解决这个问题，我还没找到答案。





　即使如此，我也不能止步不前。我不是一个人……还有大家，而瑞穗也在我的身旁。我终于明白了这一点。














^sentence,fade:cut
^bg03,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC01






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg03,show:true






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
