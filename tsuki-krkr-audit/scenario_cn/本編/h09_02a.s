@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"华丽的猜拳","9月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG12a","花之宮瑞穂乛嶗彫楬ルナ乛柳ヶ瀬湊乛ユルシュール乛山吹八千代乛名波七愛乛サーシャ乛悪懞北斗"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,file:bg/BG12a



















































^music01,file:BGM10





　第二天的学校，又重新恢复了第一学期时的活力。大家都在缓冲期里养精蓄锐好了。





^sentence,fade:rule:500:僽儔僀儞僪_墶
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:僽儔僀儞僪_墶
^bg01,file:bg/BG13a












亾v_y010012
亂女学生A亃
「露娜大人，好久不见。您暑假过得如何？这是红叶的水产」





亾v_y020011
亂女学生B亃
「你啊，是不是股价已经跌到最低了？露娜大人可带不了老花镜哦」





亾v_y010013
亂女学生A亃
「唔……你、你不也是，听说你投资失败名声狼藉呢」





亾v_y030004
亂女学生C亃
「如今不论在哪里，海外战略都陷于苦战了呢，要是日元升值的状况稍微缓解的话就好了」





　学生们吵闹着，互相谈论彼此的家庭状况。最近由于不景气，市场也充满着停滞感。





亾v_lun0905
亂樱小路露娜亃
「我倒是想说，你们并不是在烦恼自己的经营状况，为什么说得像自个家一样」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:01





亾v_min0884
亂柳之濑凑亃
「我不太了解社会上的事情啊，就算问了也没人告诉我」
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:01,x:$left





亾v_ufj0530
亂尤希尔亃
「被家庭过于束缚也不是好事，自己做自己的，父母做父母的，比较好的吧」
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:01,x:$right





亾v_miz0522
亂花之宫瑞穗亃
「是啊……我要是说出关于经营的事情，父亲大人会高兴得不得了吧」
^chara01,x:500,time:300
^chara02,x:200,time:300
^chara03,x:1100,time:300
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:0_,file5:01,x:800





亾v_hok0147
亂杉村北斗亃
「有些事情，只有保持适当的距离才能看得清。好比我抛弃了对花之宫一族的憧憬，在异国他乡重新审视自己那样」
^chara01,show:false
^chara02,show:false
^chara03,show:false
^chara04,show:false
^chara05,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:04





亾v_sbj0083
亂萨莎亃
「对。那么，要是一直待在日本的话，或许就成为淑女了呢」
^chara05,x:$c_right,time:1000
^chara06,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:05,x:$c_left





亾v_hok0148
亂杉村北斗亃
「你什么意思……？你那么看不惯我这幅模样吗，从开始就不停侮辱我」
^chara05,file5:01





亾v_sbj0084
亂萨莎亃
「虽说是为了让瑞穗大小姐克服男性恐惧症，但知道了女性身份后反而没什么意义了吧？」
^chara06,file5:03





亾v_hok0149
亂杉村北斗亃
「我的行为举止像个男人，和你不同」





亾v_sbj0085
亂萨莎亃
「我只是实事求是地表现出自己的生活方式，和你这种只会摆架子的人不同哦」
^chara06,file5:01







^se01,file:SE145





亾v_ufj0531
亂尤希尔亃
「为什么都这么血气方刚的呢，我们的仆从们」
^effect,file:effect/effect01,motion:僼儔僢僔儏
^face,file:ユルシュール/UFJ_F_0_0_01





　尤希尔大人虽然注意到这种斗气的情况很多，不过却没有意识到这两人从根本上就以不同的立场对立着。
^chara05,show:false
^chara06,show:false
^se01,$stop





亾v_lun0906
亂樱小路露娜亃
「美学什么的相互碰撞了吧，这两人有着相反的属性呢」
^chara01,file4:2_,file5:00,show:true





亾v_nan0136
亂名波七爱亃
「那样的话……我和小仓小姐就是相反的，阴和阳……只要你在场，我就无法感受到阳光」
^chara07,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:02,x:1100




亾v_asa1767
亂小仓朝日亃
「才、才没那回事哦？七爱小姐比我更有存在感的」
^face,file:朝日/ASA_F_1_0_05
^chara07,motion:傇傞傇傞塱媣,file5:08





亾v_nan0137
亂名波七爱亃
「你只是随口敷衍我吧……虽然我是这么想的，不过你要是真心的话我就放你一马」
^chara07,motion:0,file5:03





亾v_min0885
亂柳之濑凑亃
「朝日也好七爱也罢，都还有别的优点，所以没必要决定谁向阳向阴之类的」
^chara01,file5:01
^chara02,file4:2_,file5:03,show:true





亾v_min0886
亂柳之濑凑亃
「像我这样的和大家比起来就是个过于普通的人了，所以我才不怎么去比较哦？哈——好想有个突出点的个性啊」
^chara02,file5:09





　凑的这种举止在我看来才是个性,拥有着时时刻刻精神充沛，照亮周围的才能。





亾v_miz0523
亂花之宫瑞穗亃
「我想成为像凑那样活泼的女孩子呢」
^chara04,file4:1_,file5:00,show:true





亾v_min0887
亂柳之濑凑亃
「诶？像朝日那样，稳重的感觉不是更好？」
^chara02,file5:07





　有些微妙的讽刺意味，不过也没办法……如今的我和本来的我比起来，确实稳重多了。





亾v_miz0524
亂花之宫瑞穗亃
「能够想说什么就说什么，我觉很了不起啊，比如和代理校长生气之类的」
^chara04,file4:0_





亾v_min0888
亂柳之濑凑亃
「那、那是……真是的，这都是几个月前的事情了啊。亏你还记着呢，瑞穗」
^chara02,file4:0_,file5:03





　说出佩服的话后，凑的表情变得严肃起来，好像这是笑着说出来的事情





亾v_min0889
亂柳之濑凑亃
「我本以为不会在那里生气」
^chara02,file5:01





亾v_lun0907
亂樱小路露娜亃
「哦……事实上，你不会和那个让人讨厌的男人有什么关系吧？」
^chara01,file4:0_,file5:02





　听到露娜大人的话之后，凑微微朝我瞥了一眼，那个时候是为了我才生气的吧……凑她。
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file4:2_,file5:11





亾v_min0890
亂柳之濑凑亃
「代理校长他……虽然把自己的弟弟说得一文不值。但是我知道，他的弟弟并不是那么卑鄙的人」
^chara02,file5:03





亾v_min0891
亂柳之濑凑亃
「所以……怒上心头。不、不过我和那人也没什么关系，也没见过几面……」
^chara02,file4:0_,file5:12





亾v_miz0525
亂花之宫瑞穗亃
「…………」
^chara04,file5:01





　就算是撒谎，凑也要庇护我的心情让我很高兴。不过瑞穗对于素不相识的男人完全没有兴趣吧。
^chara01,file4:2_,file5:01





亾v_miz0526
亂花之宫瑞穗亃
「居然让凑那么生气……那位弟弟，一定是个好人呢」
^chara04,file4:1_




亾v_asa1768
亂小仓朝日亃
「（诶……！？）」
^face,file:朝日/ASA_F_1_0_16





　不经意差点发出声音，还好抑制住了，因为我没想到瑞穗会这么回答。
^chara01,file5:03
^chara02,file5:07





亾v_hok0150
亂杉村北斗亃
「大、大小姐……？」
^chara05,file5:07,show:true,x:1100,time:0
^chara07,show:false





　在走廊和萨莎小姐争斗的北斗小姐，反应异常地回到了我们这边。看到这一幕，瑞穗红着脸笑了。





亾v_miz0527
亂花之宫瑞穗亃
「不是那么值得大惊小怪的事情……看看凑的表情不就知道了吗」
^chara04,file5:12





亾v_miz0528
亂花之宫瑞穗亃
「既然是朋友所信任的人，我也……不。虽然不能无条件地信任……毕竟作为男人，我也会止不住害怕」





亾v_lun0908
亂樱小路露娜亃
「是啊，过度警戒，才会让男人得意忘形，像我对待那个让人讨厌的男人一样就行了」
^chara01,file5:00
^chara02,file5:00





亾v_miz0529
亂花之宫瑞穗亃
「嗯。下次绝对不会因为被瞪眼就说不出话来……我决定了」
^chara04,file4:0_,file5:00





亾v_hok0151
亂杉村北斗亃
「大小姐……您又更坚强了呢……」
^chara05,file5:08





　北斗小姐感慨颇深地说完话后，瑞穗像是安慰似的把手搭在了她的肩上。
^chara04,file4:2_,file5:04





亾v_miz0530
亂花之宫瑞穗亃
「差不多要开始上课了，后面的回头再说吧」
^chara04,file4:0_,file5:00





亾v_hok0152
亂杉村北斗亃
「哈……让您见笑了」
^chara05,motion:桴偔,file5:00






^se01,file:SE301





　像瑞穗说的那样，预备铃响起，大家都回到了座位上。接着，八千代小姐在走廊里的脚步声越来越近。
^chara01,show:false
^chara02,show:false
^chara04,show:false
^chara05,show:false





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^music01,file:none







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG13a
^music01,file:BGM13
^se01,$stop





　第二学期的课程便从全班评价暑假作业要求制作的服装开始了。





　虽然也有自己无法介绍服装因而交给女仆的学生，但精品也不少，大家都是喜欢服装才进来的呢。





　或者说……看着各式各样的服装也很有趣呢。服装能够突显每人的个性，也能一目了然女仆和大小姐谁更主动。





亾v_y010014
亂女学生A亃
「果然要从这三位的作品中选出来呢，不过我猜是露娜大人」





亾v_y020012
亂女学生B亃
「花之宫同学的和服真不错……我也想在读书的这段时间里，获得和服设计的资格呢」





　课题要求制作的服装里，只有瑞穗一人做了和服。虽谈不上创新，但在缝制上无可挑剔，而且也是考虑了胸部较大的人后制作的。





　这果然也是所谓的传统革新……能够做到这个基础，光是凭着迄今从未有过的尝试这一点就无法扣分。





亾v_y030005
亂女学生C亃
「尤希尔大人的……只有拥有尤希尔大人的身材才能穿得上呢」





亾v_ufj0532
亂尤希尔亃
「那当然了的说，是由我试穿的嘛。虽然变得有些俗气了」
^chara03,file5:04,show:true,x:$c_right,time:0





亾v_lun0909
亂樱小路露娜亃
「现在去里约热内卢也为时不晚，你就穿着称心的衣服去参加狂欢吧」
^chara01,file5:09,show:true,x:$c_left,time:0





亾v_ufj0533
亂尤希尔亃
「我才不要的说，拉丁美洲的里约可是非常炎热的。我也是以无论何时都保持清爽的lady为目标哦」
^chara03,file4:1_,file5:00





　不过，自己一边试穿一边完成的作品真是非常适合呢……光是身材好，穿什么都适合，这真是犯规啊。
^chara01,show:false
^chara03,show:false





亾v_y010015
亂女学生A亃
「柳之濑同学的设计很清纯呢，让人一眼就能看出来对礼服的了解知之甚少」





亾v_y020013
亂女学生B亃
「搭配的装饰品……倒是挺好看。那个胸针是在哪里买来的？」





　凑制作的礼服上，胸口那块别着一块由宝蓝色宝石制成的胸针……有些画龙点睛的意味。





亾v_yat0216
亂山吹八千代亃
「从台座开始都是手工制作的呢，这是……很擅长工艺品制作呢，柳之濑同学」
^chara05,file0:山吹八千代/,file1:YAT_,file3:1_,show:true,x:$c_right





亾v_min0892
亂柳之濑凑亃
「啊哈哈……嘛，那个石头只是掉在那边，我就捡起来了呢」
^chara02,file5:03,show:true,x:$c_left,time:0
^chara05,time:0





亾v_y030006
亂女学生C亃
「嘛……呵呵，果然出身不好的话，就算是石头也找不到什么好材料呢」





亾v_yat0217
亂山吹八千代亃
「这是很漂亮的蓝色托帕石呢……真让我吃了一惊，居然能使用这么顶尖的材料（注：价值最高的托帕石是红色、雪梨酒色、褐色，其次是蓝色）」
^chara02,file5:00
^chara05,file5:04





亾v_y030007
亂女学生C亃
「托、托帕石……为什么那种东西会……你不是在乱说吧？」





亾v_min0893
亂柳之濑凑亃
「在河里玩的时候偶然发现的，拿到熟人的店里打磨了下便拿来用了」
^chara02,file5:04





亾v_y030008
亂女学生C亃
「唔……唔。居然能找到宝石，你可真是住在一个有趣的地方呢……」





　被还以颜色的可美子同学，一脸委屈地后退一步。虽然蓝色托帕石不是多么贵重的宝石，但是很漂亮。











亾v_yat0218
亂山吹八千代亃
「虽然礼服很简单，不过没有比较显眼的错误。成富同学的礼服，把珠针落在上面了吧（注：珠针一般用来临时固定布料）」
^chara05,file5:02





亾v_y030009
亂女学生C亃
「啊……我应该取下来了呀。抱歉，是我看漏了」





　八千代小姐……也有这么严肃的时候啊。要是有珠针落在上面的话，早发现就好了。
^chara05,file5:00





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara02,show:false
^chara05,show:false
^music01,file:none







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG12a
^music01,file:BGM12






^se01,file:SE301





　文化祭的演出节目，如同我们之前说的那样，决定是化装咖啡店了。





　大家轮流着坐柜台。于是要决定化装的内容了……





^sentence,fade:rule:500:僪僢僩_墶
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:僪僢僩_墶
^bg01,file:bg/BG13a
^se01,$stop





　八千代小姐在黑板上写下了同学们的意见。看着排列在上面的词语，露娜大人表达了她的感想。





亾v_lun0910
亂樱小路露娜亃
「什么啊这些……猫耳女仆，猫耳护士？除了猫耳之外就没点别的想法了吗」
^chara01,file5:03,show:true,x:500,time:0





　似乎露娜大人自己也说过，猫耳女仆是最强的装扮……太好了，尤希尔大人没听到。





亾v_y010016
亂女学生A亃
「哎呀，这么可爱很不错啊」





亾v_y020014
亂女学生B亃
「说到文化祭，就是猫耳发箍啊」





亾v_y030010
亂女学生C亃
「那个，是不是和游乐园弄混了……不、不，我没有发言权呢」
^chara01,file5:01





　可美子同学被露娜大人看了一眼之后惊恐万分。因为刚才被凑回以颜色了，所以甘拜下风。
^chara01,file4:0_





亾v_lun0911
亂樱小路露娜亃
「别那么害怕，我可不是什么猛兽。就算我这么说也没人在听啊……」
^chara01,file5:08





亾v_ufj0534
亂尤希尔亃
「就像露娜说的那样，猫耳是祭典的老规矩的呢，就像万圣节的南瓜那样」
^chara03,file4:1_,file5:02,show:true,x:1100,time:0





亾v_min0894
亂柳之濑凑亃
「有对耳朵的确很可爱哦。对我来说，虽然和我完全不相称，但却有萌系没有的让人『哇——』的感觉」
^chara02,file5:03,show:true,x:200,time:0





　我倒是觉得绝对适合……戴着有肉球的手套，要是连尾巴都有的话那就完美了啊。什么啊，把朋友想象成什么样了……





亾v_miz0531
亂花之宫瑞穗亃
「猫耳护士装的朝日……新的宣传语就定为『到打针的时间咯喵』吧」
^chara04,file4:1_,file5:19,show:true




亾v_asa1769
亂小仓朝日亃
「打、打针……」
^chara01,file4:2_,file5:09
^chara03,file4:0_,file5:00
^face,file:朝日/ASA_F_1_0_05





　为什么光是在打针前加个『お』，就让原本坐立不安感觉的词汇变样了呢，日语真是不可思议。





亾v_yat0219
亂山吹八千代亃
「关于其它种类的化装还有别的意见吗？没有的话，我们就进入角色分配了」
^face,file:山吹八千代/YAT_F_1_0_01





亾v_lun0912
亂樱小路露娜亃
「当然不包括我，我可不适合猫耳」
^chara01,file5:00
^chara02,file5:00
^chara04,file5:00





亾v_ufj0535
亂尤希尔亃
「只要你还是班级的一员就没办法逃走。哦呵呵呵，报复的机会就这么顺其自然地降临了，这是多么愉悦啊」
^chara03,file5:04





亾v_lun0913
亂樱小路露娜亃
「啊，火大。要是那么爽的话就摆出高潮的表情吧，我允许了」
^chara01,motion:傉傞傉傞,file5:08





亾v_ufj0536
亂尤希尔亃
「高潮的表情……？那是什么的说。萨莎，请你代我试试」
^chara03,file5:01





亾v_sbj0086
亂萨莎亃
「不愧是大小姐，能做出如此罪孽深重的指令。虽然不太拿手但由美丽的我表演的高潮的表情，请你们尽情欣赏吧」
^face,file:サーシャ/SBJ_F_0_0_05





亾v_min0895
亂柳之濑凑亃
「呜啊，怎么了？七爱，为什么要捂住我的眼睛？」
^bg02,file:effect/僼儔僢僔儏
^chara01,file5:01
^chara02,file5:07
^chara04,file5:07
^se01,file:SE127





亾v_nan0138
亂名波七爱亃
「这世上有很多不需要看到的东西」
^face,file:名波七愛/NAN_F_0_0_04





亾v_lun0914
亂樱小路露娜亃
「[rb,ahe,高潮]……亂亃说的是高潮吗？还是法语？」
^bg02,file:none
^chara01,file4:0_,file5:03
^se01,$fadeout,file:none




亾v_asa1770
亂小仓朝日亃
「露娜大人……打心底地事不关己呢」
^face,file:朝日/ASA_F_1_0_05











亾v_lun0915
亂樱小路露娜亃
「啊啊？什么啊，你也想摆高潮的表情啊。真是不守规矩的女仆啊，不是一两句话能够形容的」
^chara01,file5:05
^chara03,file4:1_




亾v_asa1771
亂小仓朝日亃
「我我我没有说那种话！」
^effect,motion:怳摦
^face,file:朝日/ASA_F_1_0_17
^se01,file:SE135





　在露娜大人的身后，萨莎小姐早就摆出了被和谐的表情。在同学中也是毁誉参半啊。
^se01,$fadeout,file:none





亾v_hok0153
亂杉村北斗亃
「虽然……我现在很想把他扔出窗外，并且让他自由落体。不过先放她一马」
^face,file:北斗/HOK_F_0_0_01





亾v_miz0532
亂花之宫瑞穗亃
「呵呵……北斗终于冷静下来呢。好趋势哦」
^chara01,file5:01
^chara02,file5:03
^chara04,file5:04





　瑞穗好像只看到萨莎小姐在背景里做些什么……太好了，依她的个性我可无法获胜。






^message,show:false
^se01,file:SE_攺庤2夞





亾v_yat0220
亂山吹八千代亃
「大家肃静。要是现在不把详细内容定下来，那就放学后留下来吧」
^chara01,file5:00
^chara02,file5:00
^face,file:山吹八千代/YAT_F_1_0_08
^chara04,file5:00





亾v_sbj0087
亂萨莎亃
「Oui，我已经向您展示了美丽的东西」
^face,file:サーシャ/SBJ_F_0_0_05
^se01,$fadeout,file:none





　八千代小姐说完后，大小姐们都静了下来，萨莎小姐也解除了高潮脸。这切换的速度……





亾v_yat0221
亂山吹八千代亃
「那么，以组为单位来轮班吧。参加菲利展的小组就按现在的阵容，没问题吧？」
^face,file:山吹八千代/YAT_F_1_0_01





　全班都给出了肯定的回答。我们也聚成一组，开始讨论起来。





亾v_lun0916
亂樱小路露娜亃
「我也没办法做料理，所以厨房就算了」
^chara01,file5:01





亾v_min0896
亂柳之濑凑亃
「等等，也就是说……留在厨房里做料理的那个人，不需要化装？」
^chara02,file5:07





亾v_ufj0537
亂尤希尔亃
「我坚决服从组织的安排，真觉得怎样都行」
^chara03,file5:00





亾v_miz0533
亂花之宫瑞穗亃
「我来做料理，朝日来接待客人好了，只能如此了」
^chara04,file5:08




亾v_asa1772
亂小仓朝日亃
「不、不……那个，我还是别太抛头露面……」
^face,file:朝日/ASA_F_1_0_21





亾v_miz0534
亂花之宫瑞穗亃
「是吗？那么，就用公平的方法决定吧」
^chara04,file5:01





亾v_lun0917
亂樱小路露娜亃
「朝日做常规服务生挺好的，不过在厨房也很优秀啊。我就是要让你们知道我家的女仆有多么优秀」
^chara01,file5:02
^chara02,file5:00





亾v_min0897
亂柳之濑凑亃
「那就用猜拳来决定吧，这就不会惹是生非了，而且对提出这个想法的我也很有优势」
^chara02,file5:04





亾v_nan0139
亂名波七爱亃
「大小姐其实很强的……实力达到就连玩野球拳也从来没有脱过一件（注：野球拳是一种在三味线跟太鼓的伴奏下边跳边唱的猜拳游戏，之后在综艺节目的宣传下演变成脱衣猜拳的代名词。）」
^face,file:名波七愛/NAN_F_0_0_01




亾v_asa1773
亂小仓朝日亃
「啊、啊哈哈……你们两人在做什么啊」
^face,file:朝日/ASA_F_0_0_05





亾v_sbj0088
亂萨莎亃
「居然问我们在做什么……不，差点就说出不够美的话了」
^face,file:サーシャ/SBJ_F_0_0_05





亾v_min0898
亂柳之濑凑亃
「说起来，野球拳什么的也不知道规则啊，七爱突然之间蹦出这个词吓我一跳」
^chara02,file5:03





亾v_nan0140
亂名波七爱亃
「啊啊……大小姐，不要说出来。幼稚得让我不好意思啊」
^face,file:名波七愛/NAN_F_0_0_12





亾v_lun0918
亂樱小路露娜亃
「野球拳就留到下次让朝日和北斗来玩吧，那猜拳就可以了。开始咯」
^chara01,file5:08





亾v_miz0535
亂花之宫瑞穗亃
「等着哦朝日，我绝对赢给你看。虽然我没玩过猜拳，但规则还是知道的」
^chara04,file5:15





亾v_ufj0538
亂尤希尔亃
「猜拳吗？日本的规则不一样吗？在我们那可是有4种手势哦」
^chara03,file5:07





亾v_min0899
亂柳之濑凑亃
「诶，4种？啊，那是把万能包括在内了吧，功能相当于石头剪子布加在一起呢」
^chara02,file4:2_,file5:07





亾v_sbj0089
亂萨莎亃
「多么令人恐惧……如此无敌的手法，我只能说太适合我们大小姐了」
^chara01,file5:07
^face,file:サーシャ/SBJ_F_0_0_07





亾v_ufj0539
亂尤希尔亃
「要是大家都出的一样，那就算平局的吧，那么」
^chara03,file5:06





亾v_min0900
亂柳之濑凑亃
「说得也是呢。啊哈哈，抱歉呢，像小孩子一样的思维」
^chara02,file4:0_,file5:13





亾v_lun0919
亂樱小路露娜亃
「是不是有什么必胜的手段吗，没有吗，怎样才能平局呢？」
^chara01,file5:05
^chara02,file5:00
^chara04,file4:0_,file5:01





亾v_hok0154
亂杉村北斗亃
「猜拳需要的是灵光一闪的运气。胜者是神所选择的」
^face,file:北斗/HOK_F_0_0_01





亾v_min0901
亂柳之濑凑亃
「人太多就没办法定胜负了，所以两人一组先进行淘汰赛吧，输了的人就继续比」
^chara02,file5:00





　凑画起淘汰赛的表格……正好8个人。输了的人就向上走，最上面写着『猫耳（心）』的字样。
^chara01,file5:01
^chara02,file4:2_
^chara03,file5:01
^chara04,file4:2_,file5:05





^message,show:false
^chara01,show:false
^chara02,show:false
^chara03,show:false
^chara04,show:false
^music01,file:none







^sentence,fade:anime:1000:傾僯儊乕僔儑儞/僔儍僢僞乕拫_廲:$00
^bg01,file:bg/BG13a
^music01,file:BGM23





　接着，一共经过了6场比赛，站在优胜者（COS）决赛的舞台上的是……





亾v_miz0536
亂花之宫瑞穗亃
「露娜，你能等等吗？为什么你会在那里出拳头啊，我还在后悔呢」
^chara04,file4:1_,file5:06,show:true,x:$c_right,time:0





亾v_lun0920
亂樱小路露娜亃
「我明白了，我听你的，所以这局就算我赢」
^chara01,file5:03,show:true,x:$c_left,time:0





　感觉露娜大人被逼得很无语，大家都不经意地笑了。
^chara01,file5:15





亾v_lun0921
亂樱小路露娜亃
「现在你们就尽管笑吧……之后让你们再也笑不出来」
^chara01,file4:2_,file5:08





　当然，我被锐利的眼光扫射得体无完肤……虽然在这种状态下有些失礼，但真是一副可爱的小狗模样。
^effect,motion:僼儔僢僔儏
^se01,file:SE125





亾v_hok0155
亂杉村北斗亃
「瑞穗大人……我已经，只能祝您好运了」
^face,file:北斗/HOK_F_0_0_08





亾v_miz0537
亂花之宫瑞穗亃
「没关系，这样才公平……让朝日代替我来猜拳什么的，我完全没想过」
^chara04,file4:2_,file5:05
^se01,$fadeout,file:none





亾v_lun0922
亂樱小路露娜亃
「那要是可以的话，首先来当我的替身。话说我刚才决定了，就算输也要来当我的替罪羊」
^chara01,file4:0_,file5:09





亾v_yat0222
亂山吹八千代亃
「露娜大人，那可不行。要问为什么的话，我也完全不在意露娜大人可爱的装扮呢」
^face,file:山吹八千代/YAT_F_1_0_00





亾v_lun0923
亂樱小路露娜亃
「我明白了……既然你都说到这个份上了，那我就凭实力获胜。瑞穗，我会出剪子哦」
^chara01,file4:0_,file5:05





　这是……心理战吗。说是出剪子的话搞不好会出拳头，要是看穿这点出布的话就会输。
^chara04,file4:1_,file5:07
^music01,file:none
^se01,file:SE828,loop:true





　或者不出拳头，直接出剪子的话就能赢了，不过那隐藏着的……呃，这样的话不论出什么都只有33%的胜算啊。





亾v_miz0538
亂花之宫瑞穗亃
「我知道了，露娜，我相信你」
^chara04,file5:01
^music01,file:BGM20
^se01,$fadeout,file:none





亾v_min0902
亂柳之濑凑亃
「诶诶，这展开有点不妙啊……？」
^chara01,file4:2_,file5:09
^face,file:柳ヶ瀬湊/MIN_F_1_0_03





亾v_ufj0540
亂尤希尔亃
「看不懂啊，按照露娜的想法，或许第一次真的会出剪子」
^face,file:ユルシュール/UFJ_F_1_0_01
^chara04,file5:05





亾v_sbj0090
亂萨莎亃
「Oui，果然这只有神才能知道呢」
^face,file:サーシャ/SBJ_F_0_0_05





亾v_hok0156
亂杉村北斗亃
「虽然我讨厌和你保持相同的观点，不过这是真理，所以没办法了」
^face,file:北斗/HOK_F_0_0_01





　作为观众的我们，为了缓解紧张感在相互聊天，所以受到了教室里所有人的注目。这已经完全变成了樱小路和花之宫的一大决战。





亾v_miz0539
亂花之宫瑞穗亃
「那么，开始吧，我既不逃也不躲」
^chara04,file5:00





亾v_lun0924
亂樱小路露娜亃
「真的吗？要是我的输了的话，肯定会逃走并藏起来呢……真勇敢啊」
^chara01,file4:0_,file5:07





亾v_miz0540
亂花之宫瑞穗亃
「我、我可不会输……要是想到自己输了，比赛的时候就无法获胜了」
^chara04,motion:傉傞傉傞,file5:16





　这话说得没错……不过现在不是该感叹的时候。
^chara01,file5:01
^chara04,file5:15





亾v_lun0925
亂樱小路露娜亃
「那么我要上咯……我提醒你一句，这可是一次定输赢哦。石头、剪子……」
^chara01,file5:05





亾v_miz0541
亂花之宫瑞穗亃
「——布！」
^chara01,motion:嬃偒
^chara04,motion:嬃偒,file5:05





　虽说是猜拳，但这变成了生死攸关的比赛，两人一开始出的都是布。





亾v_lun0926
亂樱小路露娜亃
「唔……有一手嘛，瑞穗，比起相信你会老老实实出拳头的我还要厉害……」
^chara01,file5:06
^chara04,file5:03





亾v_miz0542
亂花之宫瑞穗亃
「我也成长了不少哦……唔，再来，一次！」
^chara04,file5:05





　从现在开始连心理战都算不上了，两人展开了壮烈的对战……接着。
^chara01,motion:嬃偒
^chara04,motion:嬃偒





^sentence,wait:click:1000
^message,show:false
^effect,motion:廲梙傟
^se01,file:SE105





^effect,motion:def
^se01,$fadeout





^sentence,wait:click:1000
^effect,motion:廲梙傟
^se02,file:SE105





^effect,motion:def
^se02,$fadeout





亾v_miz0543
亂花之宫瑞穗亃
「啊……！」
^chara01,file5:07
^chara04,motion:傉傞傉傞,file5:07
^music01,$fadeout_long,file:none





亾v_lun0927
亂樱小路露娜亃
「赢……」
^chara01,file5:07





　露娜大人出了布，瑞穗出了拳便停住了。想不到瑞穗在全部的比赛中都输在了拳头上。
^music01,file:BGM13,vol:100





亾v_lun0928
亂樱小路露娜亃
「赢了……吗。朝日，我没输吧？」
^chara01,file4:2_,file5:03
^chara04,motion:棊偪崬傒,file4:0_,file5:08




亾v_asa1774
亂小仓朝日亃
「是、是的……以我所知的猜拳规则来看……」
^face,file:朝日/ASA_F_1_0_01





　露娜大人肯定地回答了某个哲学的问题后，就哈啊啊地叹起了气……如此放松的露娜大人很少见，看来是相当讨厌Cosplay啊。






^se01,file:SE202





亾v_ufj0541
亂尤希尔亃
「恭喜你，瑞穗。接下来得决定做什么Cosplay了」
^chara03,file4:0_,file5:04,show:true,x:1100,pri:560
^chara04,x:800,time:300





亾v_min0903
亂柳之濑凑亃
「尤希尔，现在就让她一个人静静吧。瑞穗都燃烧殆尽了」
^chara01,x:500,time:300
^chara02,file5:03,show:true
^se01,$stop





亾v_miz0544
亂花之宫瑞穗亃
「明明想让朝日穿上的……为什么我……越来越没脸见父亲大人了……」
^chara01,file5:00





亾v_hok0157
亂杉村北斗亃
「没问题，我会一字不提像个石像般沉默不语的，不问不说」
^face,file:北斗/HOK_F_0_0_01





　没有不看，就是因为不能不看吧……北斗小姐，我想闭上眼睛也能侍奉左右吧。





亾v_nan0141
亂名波七爱亃
「不过Cosplay，就算露陷了也没什么大不了的吧」
^face,file:名波七愛/NAN_F_0_0_03





亾v_min0904
亂柳之濑凑亃
「瑞穗家里不会允许的啊，换成我的父亲只会正常地吃一惊而已」





亾v_lun0929
亂樱小路露娜亃
「本来，本家的人就够烦了……不用Cos什么的真是太好了，这下真的放心了」
^chara01,file4:0_,file5:06





亾v_yat0223
亂山吹八千代亃
「要是打扮得可爱点的话，也很难有态度软化这种期待呢……虽然我满心欢喜地想帮你保密」
^face,file:山吹八千代/YAT_F_1_0_00





　就算八千代小姐说些玩笑话，露娜大人也不为所动，应该是安心到连那点力气都不剩了吧
^chara01,file4:2_,file5:10





亾v_miz0545
亂花之宫瑞穗亃
「哈……我冷静下来了。总之朝日，帮我做衣服的话，你总得先试穿下吧？」
^chara01,file4:0_,file5:00
^chara02,file5:00
^chara04,motion:忋偪傚偄,file5:03




亾v_asa1775
亂小仓朝日亃
「诶诶……那、那个……既然是瑞穗大人您的要求，我不会不满足」
^chara03,file5:00
^face,file:朝日/ASA_F_1_0_15





亾v_miz0546
亂花之宫瑞穗亃
「是啊……对不起，我还不够干脆呢。我明白了，我服从决定」
^chara04,file4:2_,file5:13





　八千代小姐接受了瑞穗的承诺，在黑板上写起了角色分担。在右侧并排着『猫耳女仆』『护士』『旗袍』这几个单词。
^se01,file:SE_崟斅偵彂偒崬傓





^message,show:false







^sentence,fade:cut,wait:click:2000
^bg04,$base_bg,pri:900,file:motion/僔儍僢僞乕廲,rep0:bg/EC01
^se01,file:none





^sentence,fade:catch
^bg04,file:none
^bg01,file:none
^effect,clear:def
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^music01,file:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
