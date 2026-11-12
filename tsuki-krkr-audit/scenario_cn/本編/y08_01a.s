@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"青春就是问自己存在意义的季节","8月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG18a","柳ヶ瀬湊"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset




































































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲,wait:click:2000
^bg01,file:bg/寧愗傝懼傢傝夋柺_08寧





^sentence,fade:cut,wait:click:1500





^sentence,fade:overlap:800
^bg01,file:bg/BG_wh







^bg01,file:bg/BG12a,x:$centerx,y:600




　八月到了。
^se02,file:SE765




　为了十二月的展会，大家一起做衣服，这件事已经成为暑假的日常了。
^music01,file:BGM10





　虽然离完成还相当遥远，但至今为止一切都按部就班地进行着……不，比预定的进展得更顺利一些。





　当初的想法随着时间的流逝渐渐成形，我们的士气开始显而易见地高涨起来。




　只是理所当然，也会有挫折和苦恼。
^se02,$fadeout_long





^sentence,fade:rule:350:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh,y:$centery




^sentence,fade:rule:350:wipe_09:$00
^bg01,file:bg/BG18a
^bg04,file:effect/廤拞慄1
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:L_,file3:1_,file4:0_,file5:05,pri:700
^face,show:true
^music01,file:BGM02
^se01,file:SE027







％v_min6082
【柳之濑凑】
「啊————真是————！」
^message,fontsize:36:36



　比如说今天爆发了的是凑。
^message,fontsize:24:24
^bg04,file:none





％v_min6083
【柳之濑凑】
「好想消失」
^chara02,file2:M_,file5:06
^se01,file:SE826





　然后就失落了。










％v_asa4242
【小仓朝日】
「怎么了吗，凑大小姐？」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:2_,file5:01,x:$left
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:01,x:$right
^face,file:朝日/ASA_F_1_0_04





％v_min6084
【柳之濑凑】
「什么事都没有」
^chara02,file4:1_,file5:09





　回答的语气让人觉得是发生了什么事。





％v_min6085
【柳之濑凑】
「倒不如说，对一事无成的自己有点失望」
^chara02,motion:棊偪崬傒,file5:08





％v_min6086
【柳之濑凑】
「应该说，对于随波逐流的自己很失望」
^chara02,motion:0,file2:S_





　凑斜着身子继续做着她的作业。





％v_lun6445
【樱小路露娜】
「还真是相当抽象的愚蠢啊」
^face,file:ルナ/LUN_F_1_2_01





　平时动手不动口的露娜大人，似乎是刚好做完了一个段落，用参加茶会一样的语气加入了谈话。





％v_lun6446
【樱小路露娜】
「我就听听看。论点明确点，来，重新说一遍」
^face,file:ルナ/LUN_F_1_0_09





％v_min6087
【柳之濑凑】
「诶？」
^chara02,motion:0,file4:0_,file5:07,move:linear





　这样就防止了凑「写作业时不要私下交流」的反驳，大家的视线集中了过来，凑突然开不了口了。





％v_min6088
【柳之濑凑】
「不、那个，倒并不是什么值得重复一遍的有意义的话题」
^chara02,file2:S_,file5:13





　为什么是敬語。





％v_min6089
【柳之濑凑】
「只是，那个，大家都好厉害……的」
^chara02,file4:2_,file5:03





％v_ufj6412
【尤希尔】
「嗯，虽然我也早知道我很厉害。怎么了的说，现在还说这个」
^chara03,file5:00





％v_lun6447
【樱小路露娜】
「这次是抽象的嫉妒吗？」
^face,file:ルナ/LUN_F_1_2_01






％v_min6090
【柳之濑凑】
「不是啊。说起来，咱甚至连可以去嫉妒的相扑场都站不上去」
^chara02,file4:1_,file5:09





　为什么用不正宗的方言。





％v_miz6020
【花之宫瑞穗】
「聊相扑吗？」
^chara01,file5:02







％v_min6091
【柳之濑凑】
「不是嘎苏！不是嘎苏！（注：相扑比赛时的换气发音）」
^effect,file:effect/effect01,motion:怳摦
^chara01,file4:2_,file5:07,ax:-100,time:500,move:linear,speed:50
^chara02,ax:-200,time:500,move:linear,speed:50
^se01,file:SE007,loop:4




％v_miz6021
【花之宫瑞穗】
「疼、疼……不要敲我的肩啊」
^chara01,motion:傉傞傉傞,file4:2_,file5:09
^chara07,x:$left




　但凑确实是在闷闷不乐。一般会推十下的张手（一种相扑技），却只推了四下。
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none


　虽然如此，她也没想和我们说有什么烦恼。
^file4:1_,file5:09
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:2_,file5:00,show:false,x:$left,ax:0
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:1_,file5:09,show:false,ax:0





　为了转换心情，我停止写作业站了起来。
^se01,file:SE632




％v_asa4243
【小仓朝日】
「大家，我去重新泡茶」
^face,file:朝日/ASA_F_1_0_07
^se01,file:SE207





　今天，名波小姐、北斗小姐和萨莎小姐因为各自的原因都不在。这里的女仆只有一个人，我得代替她们照顾其他人。





％v_min6092
【柳之濑凑】
「朝日，没事的，我来就行」
^chara02,file4:0_,file5:00,show:true,time:500




％v_asa4244
【小仓朝日】
「诶？」
^face,file:朝日/ASA_F_1_0_01



　凑边说着意外的话边冲了过来，结果，我们同时抓住了门把手而差点撞在一起。
^chara02,file2:M_,file5:04
^se01,file:SE221



％v_min6093
【柳之濑凑】
「呀啊」
^message,fontsize:24:36
^chara02,motion:嬃偒,file5:17
^se01,file:SE134



％v_asa4245
【小仓朝日】
「哇啊」
^effect,motion:傄傚偙
^face,file:朝日/ASA_F_1_0_33




　两个人像弹起来一样把手从门把上放开了，而且我还发出了原本的声音。
^message,fontsize:24:24
^chara02,file2:S_,file4:1_,file5:12
^se01,file:SE207





％v_lun6448
【樱小路露娜】
「只是手碰到了而已，别大惊小怪的，情窦初开的男女吗」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:2_,file5:08,show:true,x:$left




％v_asa4246
【小仓朝日】
「不、不是的，只是因为撞到了，所以吓了一跳」
^face,file:朝日/ASA_F_1_0_19





　大概。





％v_ufj6413
【尤希尔】
「比起这件事，朝日的悲鸣就像男士一样，作为侍奉良家的孩子可是不犰狳的行为的哦（注：原文是アルマジロ，犰狳，本来应该是あるまじき，合适）」
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:05




^effect,file:effect/effect01,motion:廲徴寕
^chara02,motion:忋偪傚偄,file5:07,speed:100
^se01,file:SE135






　尤希尔大人虽然对日语的常用语句还很生疏，洞察力却非常出色。



％v_asa4247
【小仓朝日】
「怎、怎么会，这这，如果这么说真的是太穿山甲了」
^effect,motion:僒僀儞怳摦
^face,file:朝日/ASA_F_1_0_17





　我因为混乱已经在胡说八道了。





％v_lun6449
【樱小路露娜】
「嗯……这么说来，朝日有时确实会奇妙地发出男子汉般的声音啊」
^chara01,file4:0_





　啊呀啊呀！
^chara02,file4:2_,file5:09
^se01,file:SE135,loop:2



％v_asa4248
【小仓朝日】
「不、不，没有这种事情的啦，吼吼吼」
^effect,motion:僒僀儞怳摦
^face,file:朝日/ASA_F_1_0_17





％v_min6094
【柳之濑凑】
「啊，这大概是我的原因」
^chara02,motion:傉傞傉傞,file4:2_,file5:09





　混乱中的我表现得像某个瑞士女人，此时知道我本来面目的青梅竹马来救场了。





％v_min6095
【柳之濑凑】
「朝日经常陪我去卡拉OK练习」
^chara02,file5:02





％v_min6096
【柳之濑凑】
「男生部分的和声也力求真实啊，嘿嘿，你快给我唱出来啊，像这样斯巴达地挥舞着鞭子」
^chara02,file5:04



％v_asa4249
【小仓朝日】
「对、对！就是这样！凑大小姐非常感谢！非常感谢！」
^effect,motion:廲梙傟
^face,file:朝日/ASA_F_1_0_07
^se01,file:SE155





　对于凑的机智，我情不自禁向她道谢。





％v_lun6450
【樱小路露娜】
「你为什么被鞭笞还要道谢呢」
^chara01,file4:2_





％v_ufj6414
【尤希尔】
「而且还相当恶心地感谢……难道很喜欢鞭子吗……」
^chara03,file4:0_,file5:03





　虽然在其它方面产生了疑惑，但至少最大的危机已经过去了。





％v_miz6022
【花之宫瑞穗】
「凑耍赖皮，这么开心地唱卡拉OK，我也想加入」
^face,file:花之宮瑞穂/MIZ_F_1_2_03




％v_min6097
【柳之濑凑】
「可以吗，我们的假声部可是相当有难度的哦。不是玩玩而已，里面都是以问鼎全国为目标的猛者啊」
^chara02,motion:忋偪傚偄,file5:08
^se01,file:SE206











％v_miz6023
【花之宫瑞穗】
「嗯，从今天开始，毎晚都会加油练习假声的歌声。あめんぼ．あかいな．あいうえお——！（注：あめんぼの歌，学习日语假名时的歌，类似于英文字母歌）」
^chara03,file4:0_
^face,file:花之宮瑞穂/MIZ_F_1_2_05



　红白假声歌会战终于开始了，而对我的怀疑也就此烟消云散了。
^se01,file:SE165
^se02,file:SE204A





　多亏了凑。凑，谢谢你。




％v_ufj6415
【尤希尔】
「喂，你们！怎么发出这么野蛮的声音，对于良家的孩子而言真是穿山甲的行为的说啊」
^chara03,motion:忋偪傚偄,file5:05
^se02,$fadeout





　啊，尤希尔大人又一次说错了日语。





　又是露娜大人骗她教错她的吧，真是喜欢恶作剧的、让人困扰的主人。





％v_lun6451
【樱小路露娜】
「然后呢，凑。结果你牢骚些什么呢」
^chara01,file5:01





％v_min6098
【柳之濑凑】
「诶？啊——」
^chara02,file4:0_,file5:07





　「诶，我刚才发牢骚了？啊，发牢骚了」，凑大概是这样的表情。





％v_min6099
【柳之濑凑】
「呀，我觉得在这个班里，自己是最不需要的孩子」
^chara01,file0:none
^chara02,file5:03
^chara03,file0:none





　简单直白的自虐。





％v_min6100
【柳之濑凑】
「中心当然是露娜，朝日、瑞穗和尤希尔也是，不都是缺一不可的成员吗？」
^chara02,file5:00





％v_ufj6416
【尤希尔】
「嗯，说得没错。作为中心的我不必多说，朝日、瑞穗和露娜，都是缺一不可的人的说啊」
^face,file:ユルシュール/UFJ_F_1_1_00





％v_min6101
【柳之濑凑】
「与此相比，凑小姐就如同味噌一样」
^chara02,file5:03





　凑总是被分配到简单的部分。默默重复着单调的作业，可能有些烦躁了。




％v_asa4250
【小仓朝日】
「没这回事，凑大小姐也是队伍里重要的一员」
^face,file:朝日/ASA_F_1_0_09





　我毫不掩饰地告诉她，大家也都点头同意。
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:0_,file5:00
^chara02,file0:ルナ/,file1:LUN_,file4:2_,file5:00
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:00





％v_miz6024
【花之宫瑞穗】
「就是啊。我们觉得，有凑在真是帮了大忙啊」
^chara01,file4:2_,file5:04





％v_min6102
【柳之濑凑】
「帮了……大忙，我？」
^face,file:柳ヶ瀬湊/MIN_F_1_1_02





　凑开始怀疑起来。





％v_min6103
【柳之濑凑】
「比如？具体点的」
^face,file:柳ヶ瀬湊/MIN_F_1_1_05



％v_miz6025
【花之宫瑞穗】
「具、具体点说的话……」
^chara01,file5:07
^chara02,file5:01
^chara03,file4:1_,file5:01




　瑞穗大人的眼神飘忽不定。
^chara01,file4:1_,file5:02
^music01,vol:1,time:1000










％v_miz6026
【花之宫瑞穗】
「……各种各样的」
^message,fontsize:16:16
^chara01,file5:06
^se01,file:SE1010




　就是说不出具体点的来。
^message,fontsize:24:24
^music01,vol:100,time:1000





％v_lun6452
【樱小路露娜】
「我还以为你要说什么呢……别着急，凑」
^chara02,file4:0_,file5:01






　这时来救场的是队伍核心的露娜大人。



％v_lun6453
【樱小路露娜】
「不要鲁莽，从一开始我就对你的战斗力完全不抱希望」
^chara02,file2:M_,file5:00
^music01,vol:1,time:1000
^se01,file:SE224,vol:200








％v_min6104
【柳之濑凑】
「THE·SHOCK！」
^message,fontsize:30:50
^bg01,imgfilter:nega
^chara01,imgfilter:nega
^chara02,imgfilter:nega
^chara03,imgfilter:nega
^face,file:柳ヶ瀬湊/MIN_F_1_1_07
^se01,file:SE137

　露娜大人传达善意的方式笨拙得让人惊讶（而且居然还是一副义正言辞的表情）。
^message,fontsize:24:24
^bg01,imgfilter:none
^chara01,imgfilter:none
^chara02,file2:S_,file3:1_,file4:2_,imgfilter:none
^chara03,imgfilter:none
^music01,vol:100


％v_ufj6417
【尤希尔】
「凑，你的存在真的帮了大忙的」
^chara03,file2:M_,file4:0_,file5:00
^se01,file:SE224,vol:200





　啊啊，终于连尤希尔大人都看不下去来安慰了。




％v_ufj6418
【尤希尔】
「像今天这种萨莎他们不在的日子，你就显得更宝贵了。你工作很勤奋啊。泡咖啡，倒茶，出去买东西什么的」
^chara03,file4:0_,file5:04
^music01,vol:1,time:1000





％v_min6105
【柳之濑凑】
「结婚了就不工作的临时OL（女白领）吗！」
^face,file:柳ヶ瀬湊/MIN_F_1_2_05










　唰，西洋贵族的姑娘，被纸扇狠狠地拍了下后脑勺。
^effect,motion:フラッシュ,speed:100
^chara03,file2:S_,file5:06
^se01,file:SE107





％v_min6106
【柳之濑凑】
「你们啊，就不能用更好的安慰方式吗！来，下一个！」
^chara04,motion:僕儍儞僾僀儞,file0:柳ヶ瀬湊/,file1:MIN_,file2:M_,file3:1_,file4:0_,file5:05,pri:1000
^music01,vol:100





　这之后我们以「有凑在真好的100个理由」为议题的会议暂时休会了。

^message,show:false





^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー拫_廲
^bg01,file:bg/BG01c
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^music01,file:none





　当天晚上。
^se02,file:SE769





　做衣服和女仆的工作都结束后，我一个人悠闲地呆在房间。
^music01,file:BGM11





^sentence,fade:rule:350:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh






　做着入浴前的准备，凑在烦恼些什么，就这样想起了白天的事情。
^sentence,fade:rule:350:wipe_09:$00
^bg01,file:bg/BG07c





^se01,file:SE227
^se02,$fadeout_long





　有人敲门。








^bg01,file:bg/BG06c
^chara02,file0:サーシャ/,file1:SBJ_,file2:S_,file3:1_,file4:0_,file5:00





　是出差（自称）归来的萨莎小姐。
^se01,file:SE234





％v_sbj6020
【萨莎】
「呀，小狗狗，抱歉在这个美丽的夜晚打扰你，感谢你今天照顾公主」
^chara02,file5:05





　特意来道谢，还真是相当有礼貌的人。




％v_asa4251
【小仓朝日】
「不不，我只是做了份很愉快的工作而已」
^face,file:朝日/ASA_F_5_0_00





％v_sbj6021
【萨莎】
「虽然说不上算是谢礼，这是这次旅行的美（纪）念品。还请你收下」
^chara02,file5:00




％v_asa4252
【小仓朝日】
「诶，这怎么好意思！不用您这么费心」
^face,file:朝日/ASA_F_5_0_15





％v_sbj6022
【萨莎】
「没事，别客气。真的只是一份薄礼。那么晚安啦，在梦中等着你」
^chara02,file5:04




　眨眼送出飞吻的他？她？离开了。
^chara02,file0:none
^se02,file:SE_キラキラ






^sentence,fade:rule:350:wipe_02:$00
^message,show:false
^bg01,file:bg/BG_wh






　回到房间后，打开收到的纸袋，里面是古老而漂亮的观光地特产·三角旌旗。
^sentence,fade:rule:350:wipe_02:$00
^bg01,file:bg/BG07c
^se01,file:SE628




　图案的内容，是以娴雅的寺庙作为背景，萨莎小姐用艳丽的半裸状态摆出母豹子的姿势。
^se01,file:SE826
^se02,file:SE1010,delay:1000





　回想那句「只是薄礼」，不禁要把「真的啊」这句说出口，人的价值观真是多种多样啊。





　话说回来，这到底是哪里的土特产啊。关键的地名，被裸体的萨莎小姐盖住了，看不到啊……






^se01,file:SE227





　然后又是敲门声。





　我把装旌旗的纸袋放了回去，打开门。

^sentence,fade:rule:350:wipe_08:$00
^message,show:false
^bg01,file:bg/BG_wh











^sentence,fade:rule:350:wipe_08:$00
^bg01,file:bg/BG06c
^chara02,file0:北斗/,file1:HOK_,file2:S_,file3:1_,file4:0_,file5:00
^se01,file:SE234






％v_hok6011
【杉村北斗】
「深夜造访，失礼了」





　这次是北斗小姐。





％v_hok6012
【杉村北斗】
「留下小仓小姐一人，让你今天照顾大家的主人，在此深表歉意」
^chara02,file5:04





　她边说边低下了头。




％v_asa4253
【小仓朝日】
「不不，我只是做了份很愉快的工作而已」
^face,file:朝日/ASA_F_5_0_06





％v_hok6013
【杉村北斗】
「即便如此」
^chara02,file5:01




％v_asa4254
【小仓朝日】
「诶？」
^face,file:朝日/ASA_F_5_0_07





％v_hok6014
【杉村北斗】
「顺便问一句，一直清秀可爱的瑞穗大小姐，今晚看着北欧系死亡金属的死亡PV，热忱地做着死亡歌声的发声练习死（试）音的死（事），你知不知道死（是）怎么回事呢」
^chara02,file5:05
^se01,file:SE148





　知道，我死（是）知道的。





　但是北斗小姐的手里握着大型战斧，我担心樱公馆会出现类似死亡CD里的抽象艺术的血染之惨剧，脑袋呼啦呼啦地左右摇摆。
^se01,file:SE125




％v_asa4255
【小仓朝日】
「不知道，我死（是）不知道的」
^face,file:朝日/ASA_F_5_0_17





％v_hok6015
【杉村北斗】
「死（是）这样吗，那就晚安。愿精灵的庇护与你同死（在）」
^chara02,file5:03





　然后说必须要给罪人以血的制裁，这样碎碎念叨着死死的北斗小姐死（离）去了。
^chara02,file0:none





　那如同拖着尸体般的不祥战斧的背影，我目送了好久。





　发出沉重的呼噜呼噜的低音，就如同不祥的雷鸣。






^sentence,fade:rule:300:wipe_02:$00
^message,show:false
^bg01,file:bg/BG_wh






　回到椅子上，因自己还活着而向着大地之神感恩的时候，又有人敲门了。
^sentence,fade:rule:300:wipe_02:$00
^bg01,file:bg/BG07c





　萨莎小姐，北斗小姐，下一个来的应该是她了。
^se01,file:SE227





　三个人平时可以说是自由、奔放、自顾自……的生活态度，不愧是职业的。对工作上只不过是后辈的我，也会来答礼。





　这些，都让我非常敬佩。


^sentence,fade:rule:350:wipe_08:$00
^message,show:false
^bg01,file:bg/BG_wh
^face,file:none
^se01,file:SE235


％v_asa4256
【小仓朝日】
「好的好的，请稍等一下，名波小姐」
^sentence,fade:rule:350:wipe_08:$00
^bg01,file:bg/BG06c
^face,file:朝日/ASA_F_5_0_05





















％v_min6107
【柳之濑凑】
「但是，是柳之濑凑小姐！」
^chara02,motion:僕儍儞僾僀儞,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:04
^music01,file:BGM02
^se01,file:SE814




％v_asa4257
【小仓朝日】
「咦？什么嘛，是凑啊」
^face,file:朝日/ASA_F_5_0_01




　选错了该说的话，结果凑的脸立马拉了下来。
^chara02,file4:1_,file5:05
^se01,file:SE148,vol:200





％v_min6108
【柳之濑凑】
「『什么嘛是凑啊』！？」
^chara02,file2:M_,file4:0_



％v_asa4258
【小仓朝日】
「啊！不！不……是这样的，凑大小姐。我本来以为来的是名波小姐……」
^effect,motion:墶徴寕
^face,file:朝日/ASA_F_5_0_15





％v_min6109
【柳之濑凑】
「深、深更半夜……在房间等七爱……？」
^chara02,file4:2_,file5:08





　脸色更不好看了。



％v_asa4259
【小仓朝日】
「啊哇哇哇哇」
^effect,motion:怳摦宲懕
^face,file:朝日/ASA_F_5_0_17




　我被她拽到房间里要求说明「什么嘛是凑啊」的来龙去脉。
^effect,motion:def
^chara02,file0:none





^message,show:false





^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー栭_廲
^bg01,file:bg/BG07c
^music01,file:BGM11,time:2000






％v_min6110
【柳之濑凑】
「果然萨莎小姐和北斗小姐也来过了吗」
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:1_,file5:04





　说明之后嫌疑一下子就洗清了，大概是因为作为证物而拿出的三角旌旗的效果。





％v_min6111
【柳之濑凑】
「一样一样。我也是作为七爱的代理来的」
^chara02,file4:2_




％v_asa4260
【小仓朝日】
「代理？」
^face,file:朝日/ASA_F_5_0_01





％v_min6112
【柳之濑凑】
「嗯，替那个孩子带句话，『今天一天，主人多亏你照顾了』」
^chara02,file5:00




％v_asa4261
【小仓朝日】
「啊，原来如此。那么就转告名波小姐，我只是做了份很愉快的工作而已」
^face,file:朝日/ASA_F_5_0_07





　为什么当事人不来呢……嗯，这不用问的吧。











％v_min6113
【柳之濑凑】
「啊啊？！不是哦？！七爱并不讨厌『朝日』啊？！」
^chara02,motion:傉傞傉傞,file5:09




％v_asa4262
【小仓朝日】
「这、这样吗」
^face,file:朝日/ASA_F_5_0_05




　这就是世间所谓的「温柔的谎言」吧。
^se02,file:se02_04




％v_min6114
【柳之濑凑】
「大概是七爱为我而特别考虑过了吧」
^chara02,file4:1_,file5:00
^se02,$fadeout




％v_asa4263
【小仓朝日】
「怎么回事？」
^face,file:朝日/ASA_F_5_0_01





％v_min6115
【柳之濑凑】
「就是说，那个，算是给我借口……让我能来小游的房间……」
^chara02,file5:12





　凑低下头说着含糊不清的话，揉捏着萨莎小姐的三角旌旗。




％v_asa4264
【小仓朝日】
「啊，如果你要，这个就给你吧」
^face,file:朝日/ASA_F_5_0_07





％v_min6116
【柳之濑凑】
「不要」
^chara02,file4:0_,file5:04





　只有这句，抬起头说得简单明了。





　我啊哈哈地笑了，她也噗嗤笑了，真是温馨的一瞬间。





　然后归于寂静。
^chara02,file0:none





％v_min6117
【柳之濑凑】
「嗯。就只有这件事」
^face,file:柳ヶ瀬湊/MIN_F_5_1_04





　凑坐着，像要把背反过来一样伸了个懒腰。





「那就回去吧」或者「那就说些别的吧」都能说出来，但因暧昧的姿势而停下来的一瞬间。





　我已经看出她希望怎么样了。




　我站了起来。
^se01,file:布～すれる音




％v_asa4265
【小仓朝日】
「稍等一下，我去倒茶」
^face,file:朝日/ASA_F_5_0_00





％v_min6118
【柳之濑凑】
「哇，谢了——」
^face,file:柳ヶ瀬湊/MIN_F_5_0_08





　凑以尾骨为支点，身体慢慢朝后倒去……的时候突然停止。





％v_min6119
【柳之濑凑】
「不对！反了！小游坐着，这种事情一般是女孩子的工作才对」
^chara02,motion:僕儍儞僾僀儞,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:05
^se01,file:SE207




％v_asa4266
【小仓朝日】
「诶——？这种想法，已经落后于时代了吧？现在是男女平等的世界啊」
^face,file:朝日/ASA_F_5_0_04





％v_min6120
【柳之濑凑】
「虽然可能如此，现在不是讨论这一类思想啊，要展现自己微不足道的女人味，恋爱中的少女的愿望而已」
^chara02,file4:2_





　听到她毫不害羞地说出「恋爱中的」这样的话，我感到自己脸上血在集中。




％v_asa4267
【小仓朝日】
「不，没事！本来倒茶就是我的兴趣」
^face,file:朝日/ASA_F_5_0_28





　不想让她看见自己通红的脸，我奔跑着逃向了厨房。






^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara02,file0:none
^chara03,file0:none






　于是，就用红茶当深夜的招待吧。
^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG07c





％v_min6121
【柳之濑凑】
「……啊」
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:0_,file5:07





　尝了一两口后，凑放下杯子停了下来。




％v_min6122
【柳之濑凑】
「和之前泡的不一样」
^chara02,file4:2_




％v_asa4268
【小仓朝日】
「你能分辨得出？」
^face,file:朝日/ASA_F_5_0_00





　虽然不是为了听感想而泡的，但被留意到了还是很高兴。





　泡茶是兴趣，刚想脱口而出，又觉得不能信口开河。





％v_min6123
【柳之濑凑】
「怎么说呢，就是，香味……」
^chara02,file4:1_,file5:02





　哧哧，凑闻了闻热气。
^chara02,file5:00





％v_min6124
【柳之濑凑】
「……嗯，就是说不清楚」
^chara02,file5:04





　表达香味的词汇，如果不是一开始就有意去掌握，是无法轻易能脱口而出的。




％v_asa4269
【小仓朝日】
「像是那种从果园吹过的、轻柔的大地香气？」
^face,file:朝日/ASA_F_5_0_00





％v_min6125
【柳之濑凑】
「哦——是这样！小游，好厉害」
^chara02,file4:0_





　茶道老师汉密尔顿说过的形容词而已。





％v_min6126
【柳之濑凑】
「和之前的茶叶不一样？」
^chara02,file5:00










％v_asa4270
【小仓朝日】
「[rb,农场,Farm]不一样，基本上是同一种。让人觉得不同，是因为泡的方法的缘故」
^face,file:朝日/ASA_F_5_0_00




％v_asa4271
【小仓朝日】
「控制了泡茶的水温和时间，以及容易出香味的方法。不过因为快要入睡了，所以把味道控制得比较淡」
^face,file:朝日/ASA_F_5_0_00





％v_min6127
【柳之濑凑】
「哈——……好厉害，好专业啊……」
^chara02,file4:0_,file5:07




％v_asa4272
【小仓朝日】
「完全没这回事。我只是照着专业人士的配方，按照说明来实践而已」
^face,file:朝日/ASA_F_5_0_05





　换做专业的，应该需要更高的手感和经验，以及根据素材、环境而做出的细微调整吧。





％v_min6128
【柳之濑凑】
「不不，这种事情能简单说出口就很了不起了，这是重点」
^chara02,file4:1_,file5:04




％v_asa4273
【小仓朝日】
「没这回事了。我啊，已经全部都学会调理的基础了，在这方面比别人有些优势而已」
^face,file:朝日/ASA_F_5_0_05





％v_min6129
【柳之濑凑】
「嗯，所以啊，就是这点啊」
^chara02,file4:2_,file5:02





　她伸出左手，在我的面前双手合掌。这动作是什么意思呢。





％v_min6130
【柳之濑凑】
「哈啊——」
^chara02,file4:1_,file5:00





　然后，手腕无力地垂了下来。





％v_min6131
【柳之濑凑】
「以前，爬树和抓鱼都是我更在行一点的」
^chara02,file5:04




％v_asa4274
【小仓朝日】
「哇啊，好怀念！对对，踢罐子，躲避球还有Wing·Quest，凑都是最强的啊」
^face,file:朝日/ASA_F_5_0_08





％v_min6132
【柳之濑凑】
「啊哈哈……那也算，其实作为小孩也有拼命的时候的」
^chara02,file4:0_,file5:03





％v_min6133
【柳之濑凑】
「嘛，是都市的学校吧？从田间来的转校生，大概也是会成为大家希望的角色的吧」
^chara02,file4:2_,file5:02




％v_asa4275
【小仓朝日】
「这样吗……但是很帅啊」
^face,file:朝日/ASA_F_5_0_07





　对了。是她让到日本之前一直都是笼中鸟的我，第一次感受到了和大家嬉戏奔跑的快乐。





　我对外界一无所知，而让我明白各种事情的就是凑。





　所以。





％v_min6134
【柳之濑凑】
「总有种弟弟的身高超过自己的姐姐的感受啊。小游不知不觉已经成为比我更加优秀的孩子了，真是」
^chara02,file4:1_,file5:05





　所以，当那值得依赖的青梅竹马说出这话的时候，我着实吃了一惊。




％v_asa4276
【小仓朝日】
「你刚说什么？」
^face,file:朝日/ASA_F_5_0_01





　不禁用认真的表情问了下，因为完全不懂她的意思。





％v_min6135
【柳之濑凑】
「因为啊」
^chara02,file5:09





　凑玩笑般地撅起嘴唇。





％v_min6136
【柳之濑凑】
「不是让人感到疏远了吗」
^chara02,file5:02





％v_min6137
【柳之濑凑】
「当然小游以前就很优秀了，不过比起现在，还算是稍微能够触碰的那种距离啊」
^chara02,file5:03





　再一次手掌前伸，啪啦地打开，然后放了下来。





％v_min6138
【柳之濑凑】
「白天的我，根本没派上什么用」
^chara02,file4:0_,file5:06




％v_asa4277
【小仓朝日】
「我说啊，根本没这回事的」
^face,file:朝日/ASA_F_5_0_04





　回想起白天沙龙的那次杂谈。





　才刚开始学习服装的凑，对更早就开始学习（原文「一日の长」，出典以吾一日长乎尔，毋吾以也）的我们有自卑感也是没有办法的。





　但是。




％v_asa4278
【小仓朝日】
「我这边才是，一直都是凑在帮忙」
^face,file:朝日/ASA_F_5_0_00





％v_min6139
【柳之濑凑】
「诶？」
^chara02,file4:1_,file5:04





　她诧异地苦笑着，把杯子送到嘴边。




％v_asa4279
【小仓朝日】
「没错。今天也是，我的秘密就要暴露给露娜大人和尤希尔大人的时候，马上来帮忙的是凑啊」
^face,file:朝日/ASA_F_5_0_04




％v_asa4280
【小仓朝日】
「不只是今天，和今天相似的情况也发生过好多次，每次都是靠凑的帮助」
^face,file:朝日/ASA_F_5_0_06





％v_min6140
【柳之濑凑】
「有这回事？」
^chara02,file5:02





　啧啧，喝水发出啜吸的声音虽然不合礼仪，但我觉得这是她掩饰害羞的方式。





％v_min6141
【柳之濑凑】
「但是，这种事情，只是因为我刚好知道小游的事情而已啊」
^chara02,file4:2_,file5:00




％v_asa4281
【小仓朝日】
「嗯。是凑太好了」
^face,file:朝日/ASA_F_5_0_07




％v_asa4282
【小仓朝日】
「凑一直都值得信赖并在我身边，而且有什么情况就马上来帮忙。这种安心感，一直都在支持着我啊」
^face,file:朝日/ASA_F_5_0_06




％v_asa4283
【小仓朝日】
「所以我非常感激。不要离开我身边，我会为难的」
^face,file:朝日/ASA_F_5_0_09





　我正面看着她合上了嘴巴。





％v_min6142
【柳之濑凑】
「…………」
^chara02,file4:0_,file5:17





　一瞬间，她呆若木鸡。











％v_min6143
【柳之濑凑】
「……哦，哦哦」
^chara02,file4:1_,file5:12





　但是脸马上就变红了，很小声地回答了下。





％v_min6144
【柳之濑凑】
「知、知道了。我会帮你的，尽管来吧」
^chara02,file4:0_





　说着这话的时候眼睛却不敢对上，我注意到了凑慌张的神情。冷静想想，我刚才说了些相当难为情的话。




％v_asa4284
【小仓朝日】
「那、那个……」
^face,file:朝日/ASA_F_5_0_19




％v_asa4285
【小仓朝日】
「就是这样……我觉得凑是不可或缺的……」
^face,file:朝日/ASA_F_5_0_20





％v_min6145
【柳之濑凑】
「行啊行啊！爬树抓鱼全都找我帮忙吧！啊哈哈哈！」
^chara02,file5:13





　我们为了掩盖脸上的红晕，朝着相反的墙壁说起话来。
^chara02,file0:none





　因为──





「对我来说，凑是不可或缺的」





　——想要出声，内心那股无法言喻的感觉却在隐隐作祟。





　这种甜甜的羞涩感是什么呢。





　曼彻斯特的所有老师都没教过我。





^sentence,fade:rule:300:wipe_10:$00
^bg01,file:bg/BG_wh






^sentence,fade:rule:300:wipe_10:$00
^bg01,file:bg/BG01c





　在喝完第一杯红茶的这段时间里都流淌着怪异的寂静。





　在倒第二杯的时候，我们一边聊童年的冒险经历一边大笑着。





　这天晚上的我，不是别人，而是大藏游星。




^sentence,fade:cut
^message,show:false
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC02
^music01,file:none






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
