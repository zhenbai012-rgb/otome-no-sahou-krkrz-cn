@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"各自的才能","7月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG12a","柳ヶ瀬湊／嶗彫楬ルナ／ユルシュール／花之宮瑞穂／山吹八千代／名波七愛／サーシャ／悪懞北斗"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset




































































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG12a,y:0





　然后，终于到了大家展示设计的日子。
^music01,file:BGM10





　集合时，我、露娜大人和八千代小姐一起赶到学校里……因为事先决定好了在教室里展示。







^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh,y:$centery





　大小姐们乘着各自的车，在入口处等待着。大家都拿着各自的公文包，神色紧张。
^sentence,fade:rule:500:wipe_01:$00
^message,show:true
^bg01,file:bg/BG14a





％v_ufj6391
【尤希尔】
「暑假的学校，气氛有点特别的说啊，周围静悄悄的」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:00,x:$center
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:00,x:$left
^chara03,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:00,x:$right





％v_yat6006
【山吹八千代】
「除了有事的人和警卫员之外，其他人都不会来。二层以上可以说完全没有人」
^chara03,file5:02





　暑假时，没有老师带队，学校是禁止入内的，因此八千代小姐才与我们一起来了。





％v_lun6420
【樱小路露娜】
「……八千代，不需要偏袒我，公正评判吧」
^chara01,file5:01





％v_yat6007
【山吹八千代】
「不，还是请大家决定自己的设计吧。从老师那里得到指示并不是这次的主旨」
^chara03,file5:01





％v_yat6008
【山吹八千代】
「我想撇除那些主观判断，抱着期待的心情来看待你们的作品。因为各位都会成为和我同时代的新锐设计师」
^chara03,file5:00





％v_nan6026
【名波七爱】
「……我也是同一个时代的，但杉村小姐和变态女仆呢？」
^chara01,file0:名波七愛/,file1:NAN_,file3:0_,x:$center
^chara02,file0:サーシャ/,file1:SBJ_,file3:0_,x:$left
^chara03,file0:北斗/,file1:HOK_,file3:0_,x:$right





％v_sbj6011
【萨莎】
「这时候故意把女仆长排除在外，让我感到了生存的本能。我认为年长的女性才更美丽啊」
^chara02,file5:02
^face,file:サーシャ/SBJ_F_0_0_02





％v_yat6009
【山吹八千代】
「萨莎小姐，你刚才说什么女性来着？我听得不是很清楚，能再说一遍吗」
^face,file:山吹八千代/YAT_F_1_0_04





％v_sbj6012
【萨莎】
「Mademoiselle（法语，单身女性，相当英语的Miss）八千代……您真美丽。活下去吧，以上」
^chara02,file5:05
^face,file:サーシャ/SBJ_F_0_0_05











％v_yat6010
【山吹八千代】
「感觉完全不一样，还是算了吧。太过阿谀奉承，不是什么让人愉快的事情哦」
^chara01,file0:ルナ/,file1:LUN_,file3:1_,file4:2_,file5:02,x:$center
^chara02,file0:ユルシュール/,file1:UFJ_,file3:1_,file5:01,x:$left
^chara03,file0:山吹八千代/,file1:YAT_,file3:1_,file5:09,x:$right





　八千代小姐调转语气，温柔地告诫着萨莎小姐。年龄的话题，完全不需要太过在意的吧。
^chara01,file5:09
^chara02,file5:08





％v_lun6421
【樱小路露娜】
「已经到了对四舍五入特别敏感的年龄啊……当然，我们还差得远」
^chara01,file4:0_,file5:00





％v_min6063
【柳之濑凑】
「长大了也要是朋友哦！呃，是不是太早了」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file5:04
^face,file:柳ヶ瀬湊/MIN_F_1_2_04





％v_ufj6392
【尤希尔】
「朋友……朋友吗。嘛，从广义来说，大概露娜和我也是这种关系吧」
^chara02,file5:02





％v_miz6004
【花之宫瑞穗】
「即使不用这么委婉地表述，我们不是朋友又是什么呢。特别是我和朝日是挚友啊」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file5:04,x:$c_left
^chara02,file0:北斗/,file1:HOK_,file3:0_,file5:00,x:$c_right
^chara03,file0:none





％v_hok6003
【杉村北斗】
「缔结起友情的4名大小姐，现在正在设计的地平线上搏斗着……啊啊……唔咯咯咯咯！」
^chara02,file5:09





％v_nan6027
【名波七爱】
「……在宽敞的地方，叫声好响，好难为情」
^chara01,file4:2_,file5:09
^face,file:名波七愛/NAN_F_0_0_12





％v_hok6004
【杉村北斗】
「……嗯哼。失礼了，那么就让我们开始吧」
^chara02,motion:傉傞傉傞,file5:15





　听到自己的回声后，北斗小姐满脸通红地跟在瑞穗身后。她那勇猛的『唔咯咯咯……』的声音，依然萦绕在耳边。
^chara01,file4:1_,file5:03







^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none
^face,file:none
^music01,file:none
^se02,file:虫・セミ02（複数）





　暑假里，安静的教室内……虽然这感觉不会持续很久，但总有让人怀念的味道。
^sentence,fade:rule:500:wipe_01:$00
^message,show:true
^bg01,file:bg/BG13a
^music01,file:BGM50





％v_lun6422
【樱小路露娜】
「哇……好热。是谁说要在教室开会的。空调调到20度，风速调到最大」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:2_,file5:05,x:200
^chara02,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:1_,file5:03,x:1100
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:03,x:500
^chara04,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:06,x:800





％v_ufj6393
【尤希尔】
「这个建筑周围没有高楼大厦，日光直射得很厉害的说……就像烤箱一样的说」






^se01,file:SE857
^se02,$fadeout_long





％v_nan6028
【名波七爱】
「……已经调到最低了。风还是温的」
^face,file:名波七愛/NAN_F_0_0_04





％v_min6064
【柳之濑凑】
「东京沙漠果然名副其实啊。如果是我老家那样的乡下，是没有这么热的。树木很多，水也很清澈冰凉」
^se01,$fadeout




％v_asa4230
【小仓朝日】
「那真的好想看一次啊。无论是公馆还是庭院，说到都市中的自然也就……」
^face,file:朝日/ASA_F_1_0_06





％v_miz6005
【花之宫瑞穗】
「凑，盂兰盆节回家吗？到那时，朝日也一起回去吧……这主意怎么样」
^chara02,file5:00





％v_min6065
【柳之濑凑】
「诶……瑞、瑞穗，怎会看穿我在想的……不，不对不对。不行，朝日是露娜的女仆啊」
^chara01,file5:01
^chara03,motion:嬃偒,file4:1_,file5:17
^chara04,file5:07





％v_lun6423
【樱小路露娜】
「不，盂兰盆节是不会强制留在家里的，劝诱的话请以后再说……来，都展示下你们的作品吧」
^chara01,file5:02





　露娜说完后，表情各异的大小姐们把画好的设计图拿了出来，然后一张张地摆放在桌子上。
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^se01,file:SE661





　一共有9张，要轮流鉴赏每张设计图。凑很紧张，看上去非常不安。
^se01,$fadeout





％v_yat6011
【山吹八千代】
「……各位，我明白大家是下了很大的功夫才得以完成这个作品的」
^chara01,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:00,x:200
^chara02,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:04,x:1100
^chara03,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:00,x:500
^chara04,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:00,x:800





％v_sbj6013
【萨莎】
「Oui。每一个线条，都能感受到超凡脱俗的少女们的情感」
^chara03,file5:04





％v_nan6029
【名波七爱】
「虽然和你用相似的表述让我略感微妙，但我也持同样的意见。其中凑大小姐的画好极了」
^chara01,file5:07





％v_hok6005
【杉村北斗】
「嗯……我们分别给大小姐们投票，尊重大小姐们各自的意见，然后做出决定吧」
^chara04,file5:04





％v_miz6006
【花之宫瑞穗】
「现在还是客观公正地评判更好……我知道了。还是一个一个看吧」
^chara01,file0:ルナ/,file1:LUN_,file3:1_,file4:2_,file5:01,x:200
^chara02,file0:花之宮瑞穂/,file1:MIZ_,file3:1_,file4:1_,file5:00,x:1100
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file3:1_,file5:00,x:500
^chara04,file0:ユルシュール/,file1:UFJ_,file3:1_,file5:00,x:800





％v_min6066
【柳之濑凑】
「诶……不用不用，这样的话，我的图就会被别人盯着看……呜呜好难为情……」
^chara03,file5:13





％v_ufj6394
【尤希尔】
「不用这么害怕的说。我们给别人看画的时候也是有些紧张的」
^chara04,file5:08





％v_lun6424
【樱小路露娜】
「说的是啊……这种紧张感并不是经历几次就可以习惯的东西，因为这与所花的时间，所感受到的辛苦，还有评判人员都是没有关系的」
^chara01,file5:00





％v_min6067
【柳之濑凑】
「这样的啊……大家，我还以为是逐渐习惯才克服的呢。原来不止我一个人啊」
^chara03,file5:07
^chara04,file5:01





　凑这么一说，大小姐们面面相觑，露出了羞涩的笑容。
^chara01,file4:0_
^chara02,file4:0_
^chara04,file5:09





％v_miz6007
【花之宫瑞穗】
「给别人看设计，就像给别人看自己脑袋里面的东西一样。但是，即使很难为情，也是有想要给别人看的心情」
^chara01,file5:01
^chara02,file4:1_
^chara04,file5:00





％v_ufj6395
【尤希尔】
「为了能够品尝到别人欣赏时的愉悦，所以在学习设计上也要努力的说」
^chara04,file5:04





％v_lun6425
【樱小路露娜】
「既然尤希尔的性癖暴露了，我们就赶紧开始评价吧……先从我开始」
^chara01,file5:00,x:$center
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none





％v_miz6008
【花之宫瑞穗】
「不愧是露娜啊。除了独创性外，还意识到了现在流行的最前端」
^face,file:花之宮瑞穂/MIZ_F_1_0_04





％v_ufj6396
【尤希尔】
「……不愧是我的对手的说啊。没有什么偷懒的地方……刚才想找一些粗糙的地方，却怎么也找不到啊」
^face,file:ユルシュール/UFJ_F_1_1_03





％v_lun6426
【樱小路露娜】
「最后从三张减到一张的时候，牺牲了不少自己想要的要素……我不喜欢太过杂乱」
^chara01,file4:2_,file5:01





　露娜大人很少谈论设计的嗜好，机会难得。我赶紧在大家看不到的地方偷偷记录着。





％v_lun6427
【樱小路露娜】
「下一个是瑞穗吗。说实话……这个我还是相当喜欢的，当然也有我自己做不到这种意思在里面」
^chara01,file5:04





％v_miz6009
【花之宫瑞穗】
「和服要素也是露娜涉及到的部分吗。我很高兴，在不同的地方也能得到好评」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file4:0_





％v_ufj6397
【尤希尔】
「我也想做和服试试的……这改得好可爱的呢。瑞穗喜欢偶像服装的说吗？」
^face,file:ユルシュール/UFJ_F_1_0_00





％v_min6068
【柳之濑凑】
「这，这是……瑞穗作为我们小组的模特，难道不是给自己穿的吗」
^face,file:柳ヶ瀬湊/MIN_F_1_0_07





％v_miz6010
【花之宫瑞穗】
「如果我的服装被选上了……那时，就会请朝日来穿。这是设计者的特权」
^chara01,file4:1_,file5:18




％v_asa4231
【小仓朝日】
「我、我吗……？这种和风的设计，我觉得瑞穗大小姐才是最合适的啊」
^face,file:朝日/ASA_F_1_0_15





％v_miz6011
【花之宫瑞穗】
「适合我，那也一定适合朝日。因为，发色也同样是黑色的啊」
^chara01,file5:10





％v_min6069
【柳之濑凑】
「啊，这么说确实不得不承认，黒发太匹配和服系了」
^face,file:柳ヶ瀬湊/MIN_F_1_2_07





　凑附和着瑞穗大小姐的意见……如果这么可爱的东西穿着得体了，我一辈子都不能像男人一样抬起头了。
^chara01,file5:19





％v_lun6428
【樱小路露娜】
「我家的女仆要不要穿先放一边，下一件，来看看尤希的吧」
^chara01,file5:00
^face,file:ルナ/LUN_F_1_0_00





％v_ufj6398
【尤希尔】
「……话说，在露娜之后看我的，这安排真是讽刺的说啊」
^chara01,file0:ユルシュール/,file1:UFJ_,file5:03





　尤希尔大小姐的设计和露娜大人的是同一系统的。确实是很符合她轻柔而优雅的设计……但是，稍微有点太古板。





％v_lun6429
【樱小路露娜】
「和我的想法很接近啊，总觉得能够想像出这个设计的由来。」
^face,file:ルナ/LUN_F_1_0_09





％v_ufj6399
【尤希尔】
「哼……说什么的呢，你这居高临下的态度」
^chara01,file4:0_,file5:05





％v_lun6430
【樱小路露娜】
「……嘛，让我说的话，我也画过类似的图，给你看也可以」
^face,file:ルナ/LUN_F_1_2_00





％v_ufj6400
【尤希尔】
「这，怎么会……我决定好的设计，还以为是好不容易才想得到的……失算了的说」
^chara01,file4:1_,file5:08





％v_sbj6014
【萨莎】
「不是因为嗜好相近，所以画的图也相似吧。只是意外朝着同一方向而已吧」
^face,file:サーシャ/SBJ_F_0_0_03




％v_asa4232
【小仓朝日】
「我觉得也是……意识到现在的样式的话，总是会相似的。剩下的只有细节部分的处理会不同而已」
^face,file:朝日/ASA_F_0_0_00





％v_lun6431
【樱小路露娜】
「对，这里加入褶子会更好一点啊」
^face,file:ルナ/LUN_F_1_0_00





％v_ufj6401
【尤希尔】
「现在再加点也没办法了……给我记住，下次可得取走你的胗肝（砂肝を抜いて）」
^chara01,file5:15





％v_min6070
【柳之濑凑】
「不，这应该是说肝胆（ドギモ）吧。一般人是不会说胗肝（スナギモ）的（注：ドギモを抜いて，意思是让人惊讶得似乎没了内脏）」
^face,file:柳ヶ瀬湊/MIN_F_1_0_03





％v_lun6432
【樱小路露娜】
「尤希如果这么做也没什么奇怪的，石头什么捡起来就吃啊」
^face,file:ルナ/LUN_F_1_2_09





％v_ufj6402
【尤希尔】
「你说得信誓旦旦的，如果让人这么想还真不是什么好事……才不会捡起石头就吃啊。你说什么的呢」
^chara01,file4:0_,file5:03





％v_yat6012
【山吹八千代】
「大小姐们说着胗肝一类的话，真是超现实的光景」
^chara01,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file5:01,x:200
^chara02,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:09,x:1100
^chara03,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:00,x:500
^chara04,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:00,x:800





％v_nan6030
【名波七爱】
「这种日子也会有的。无论是谁，都有可能说胗肝的话题」





％v_hok6006
【杉村北斗】
「没错，维持我们生活的这些东西，全都是神赐予我们的恩泽。不得不感谢」
^chara04,file5:04





％v_sbj6015
【萨莎】
「跑题得也太离谱了……那么，大小姐的设计很美吗？」
^chara03,file5:05





％v_lun6433
【樱小路露娜】
「如果说美不美，那当然是美的了。朝日你怎么看」
^face,file:ルナ/LUN_F_1_0_02




％v_asa4233
【小仓朝日】
「我觉得是个不错的设计啊……但是，我还是推崇露娜大人的设计。虽说有一直在旁边看着的感情在内」
^face,file:朝日/ASA_F_1_0_00





％v_ufj6403
【尤希尔】
「哼，既然如此，那就应该早点让朝日在真正意义上没落呢」
^chara01,file0:ユルシュール/,file1:UFJ_,file2:M_,file3:1_,file5:05,x:$center
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none





％v_nan6031
【名波七爱】
「……审议的结果，这不是『笼络』，七爱如此推测道」
^face,file:名波七愛/NAN_F_0_0_01





％v_ufj6404
【尤希尔】
「对、对了的说，七爱小姐，做我的翻译怎么样？」
^chara01,motion:桴偔,file5:04





％v_nan6032
【名波七爱】
「好像会头疼，还会减寿……因为压力」
^face,file:名波七愛/NAN_F_0_0_02





％v_sbj6016
【萨莎】
「七爱，你那应该是夏季倦怠症吧？明明才刚吃过鳗鱼的，真的是像看起来一样柔弱呢」
^face,file:サーシャ/SBJ_F_0_0_00





％v_nan6033
【名波七爱】
「……无力吐槽了。看大小姐的设计吧，贱民们」
^face,file:名波七愛/NAN_F_0_0_05





％v_min6071
【柳之濑凑】
「呀啊啊，什么都没干居然还被背叛了！本想就这么默不作声地蒙混过去啊……」
^chara01,motion:傉傞傉傞,file0:柳ヶ瀬湊/,file1:MIN_,file4:1_,file5:07





％v_lun6434
【樱小路露娜】
「真是容易害羞的人啊……朝日，从上到下像舔舐一样视奸她。我许可了」
^face,file:ルナ/LUN_F_1_2_09




％v_asa4234
【小仓朝日】
「许、许可了也不会用这种下流的看法的！」
^effect,motion:横揺れ
^face,file:朝日/ASA_F_1_0_35
^se01,file:SE136





　明明是服装设计图的话题，凑却用手护着自己的身体……啊啊，身为男生的我感到非常抱歉。





％v_ufj6405
【尤希尔】
「凑的设计……原来如此。本以为凑是有很男孩子气的，没想到是淑女风格的说啊」
^face,file:ユルシュール/UFJ_F_1_0_01
^se01,$fadeout





％v_min6072
【柳之濑凑】
「啊，嗯……我、我喜欢这种的。参考了其他学校的girls collection……」
^chara01,file4:0_,file5:03





％v_lun6435
【樱小路露娜】
「基本是写实风格的，设计上也考虑到了制作因素。不过凑，稍微冒险一下也可以哦」
^face,file:ルナ/LUN_F_1_0_00





％v_miz6012
【花之宫瑞穗】
「对啊，我们是一个团队。就算是复杂的服装设计，也不要担心什么，尽管展示出来吧，也许有人就有实现这种设计的技术呢」
^face,file:花之宮瑞穂/MIZ_F_1_0_04





％v_min6073
【柳之濑凑】
「嗯，这样啊。啊，我可没有考虑复杂东西的头脑啊。哈，学得还不够」
^chara01,file5:06





％v_sbj6017
【萨莎】
「我对这个装饰品，以及袖口的设计给予好评。细节部分的品味很出众啊」
^face,file:サーシャ/SBJ_F_0_0_04





％v_nan6034
【名波七爱】
「……即使你这么说，我也不会改变对变态女仆的评价的，谢谢。你就是像我的友人一样的人」
^chara01,file5:00
^face,file:名波七愛/NAN_F_0_0_00





％v_hok6007
【杉村北斗】
「那么，我也说几句……这个装饰品的石头，是根据什么印象来做的？感觉像星星一样闪闪发光」
^face,file:北斗/HOK_F_0_0_00





％v_min6074
【柳之濑凑】
「我喜欢收集石头。在河边玩耍的时候，经常捡一些漂亮的石头……我觉得其中的一个可以用来做饰针」
^chara01,file4:2_,file5:00





％v_yat6013
【山吹八千代】
「是天然石啊。过去曾有过用石头做成[rb,皇冠头饰,tiara]来作为奖赏的，真是有趣的尝试」
^face,file:山吹八千代/YAT_F_1_0_04




％v_asa4235
【小仓朝日】
「我也这么觉得，就像凑大小姐的眼睛一样闪闪发光……光看着就让人激动」
^face,file:朝日/ASA_F_0_0_07





　我不假思索就说出了滔滔不绝的赞美之辞。结果凑目瞪口呆，用一副难以置信的表情看着我。
^chara01,file4:0_,file5:17





％v_min6075
【柳之濑凑】
「我、我可是根本赢不了的哦？虽然很大很闪亮，但完全不出众，根本就没有什么气质」
^chara01,motion:嬃偒,file4:1_,file5:17




％v_asa4236
【小仓朝日】
「不、不……宝石就像大小姐的眼睛一样闪闪发光，我是这么想的。还是换个比方吧」
^face,file:朝日/ASA_F_1_0_19





％v_nan6035
【名波七爱】
「禁止自然而然地勾引大小姐。虽然都是女生，但在我眼前绝不允许」
^chara01,file5:11
^face,file:名波七愛/NAN_F_0_0_05





％v_ufj6406
【尤希尔】
「司空见惯了，『眼睛闪闪发光好美啊』这种勾引的台词。朝日在某些方面很像王子呢」
^face,file:ユルシュール/UFJ_F_1_0_08







^effect,file:effect/effect01,motion:振動
^se01,file:SE135





　这、这样啊……眼睛漂亮这种话，也是勾引的一种。凑之所以紧张也有这方面原因吧。





　不能总是这么迟钝，把不自觉这种话作为借口，用来动摇凑的心的行为是不被允许的。
^effect,file:none
^chara01,file5:12
^se01,file:none





％v_hok6008
【杉村北斗】
「哈哈哈哈……尤希尔大小姐，小仓小姐是女的啊，王子什么的不是太过分了吗」
^chara01,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:04





％v_sbj6018
【萨莎】
「但是被朝日小姐勾引的话，无知大小姐会被引诱到禁断的花园里的吧」
^face,file:サーシャ/SBJ_F_0_0_03





％v_lun6436
【樱小路露娜】
「喂，别擅自把别人的女仆拉到奇怪的地方去……别跑题了，赶紧评价凑的设计」
^face,file:ルナ/LUN_F_1_2_05





％v_miz6013
【花之宫瑞穗】
「虽然学了很多，但还是要有特性，要给人能留下深刻的印象这种感觉」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file3:1_,file4:1_,file5:01,x:$c_right
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:01,x:$c_left





％v_ufj6407
【尤希尔】
「这衣服拿出来，第一眼看上去也仅仅是做得不错而已，可以穿着走在街上也算可以」





％v_min6076
【柳之濑凑】
「哈……果然如此啊。特点啊，有几次想加上去但都按部就班了，总是这样」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:M_,file3:1_,file5:03,x:$center
^chara02,file0:none





％v_yat6014
【山吹八千代】
「这样也能算是一个人的适应性了。从各方面而言，我和柳之濑小姐的想法很相近」
^face,file:山吹八千代/YAT_F_1_0_00





　八千代小姐以老师的身份，把凑当做学生而没用敬语，接着气氛就紧张了起来
^chara01,file4:0_,file5:00





％v_yat6015
【山吹八千代】
「但是在菲利展上展示的服装，必须要给予观众强烈的刺激，无法一鸣惊人的菲利展就太没意思了」
^face,file:山吹八千代/YAT_F_1_0_03





％v_min6077
【柳之濑凑】
「原来如此……我明白了。我不足的地方，就是新颖性咯」
^chara01,file5:03





％v_lun6437
【樱小路露娜】
「开始就让人惊讶吸引眼球，然后仔细看了魅醉其中。如果达到这种程度就和完美相差不远了」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file5:00,x:$left
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:01,x:$right
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:00,x:$center





％v_ufj6408
【尤希尔】
「如果是这样……果然。虽、虽然不服气……怎么说好呢，露、露娜的……」
^chara02,file5:06





％v_miz6014
【花之宫瑞穗】
「嗯……果然露娜很厉害。这样输给你，我也没什么可后悔的」
^chara01,file5:04





　女仆们也都尊重大小姐们的意见……名波小姐也是，现在也不会说什么了。
^chara01,file0:名波七愛/,file1:NAN_,file3:0_,file5:01,x:200
^chara02,file0:サーシャ/,file1:SBJ_,file3:0_,file4:0_,file5:00,x:500
^chara03,file0:山吹八千代/,file1:YAT_,x:800
^chara04,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:00,x:1050





％v_lun6438
【樱小路露娜】
「感谢大家能给我这样的评价。我们这组就用我的设计参加菲利展，这样可以吗？」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:00,x:$center
^chara02,file0:none,show:true
^chara03,file0:none,show:true
^chara04,file0:none





％v_min6078
【柳之濑凑】
「嗯，露娜的是最好的了。不知为何，我释怀了，在这么明显的差距下」
^face,file:柳ヶ瀬湊/MIN_F_1_0_04





％v_ufj6409
【尤希尔】
「……又……输了的说吗？我……」
^chara01,file0:ユルシュール/,file1:UFJ_,file5:06





％v_miz6015
【花之宫瑞穗】
「尤希的设计我也很喜欢，所以不要这么失落」
^face,file:花之宮瑞穂/MIZ_F_1_1_00




％v_asa4237
【小仓朝日】
「我也喜欢，让人感受到了高原之风，爽朗而豪华的设计啊」
^face,file:朝日/ASA_F_1_0_07





％v_ufj6410
【尤希尔】
「呼、哼……不需要来安慰我，我不是那么脆弱的人。但是……」
^chara01,file4:1_,file5:05





％v_ufj6411
【尤希尔】
「……谢谢」
^chara01,file5:13





　尤希尔大人说完这句话后，便收拾好自己的图走出了房间。
^chara01,file0:none
^se01,file:SE622





％v_sbj6019
【萨莎】
「尤希尔大小姐……对不起，我们先回去了」
^face,file:サーシャ/SBJ_F_0_0_01





　萨莎小姐紧随尤希尔大人其后，大家不知道该不该阻止她们。
^chara01,file0:none
^se01,$fadeout





％v_yat6016
【山吹八千代】
「尤希尔应该也是经历了不少竞争的，不会是因为这种事就一蹶不振的人」
^chara01,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:00,x:$center





　从这个意义上来说，所有人都参加了菲利展，哥哥认为在竞争中获胜，是生存下去必不可少的手段。





％v_lun6439
【樱小路露娜】
「我也不能输给你，竞争多少次都没关系，一决胜负的机会并不只有一次」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file3:1_,x:$right
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:2_,file5:00,x:$left
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:00,x:$center





％v_min6079
【柳之濑凑】
「我想也是。我下次一定会更加努力的，虽然能够跟上就已经很困难了」
^chara02,file5:04





％v_miz6016
【花之宫瑞穗】
「一起努力吧。这次虽然是做露娜的设计，但是我们能学到的东西也会很多的」
^chara01,file5:04




％v_asa4238
【小仓朝日】
「也、也请您……允许我全力以赴地帮助您」
^face,file:朝日/ASA_F_1_0_18





％v_lun6440
【樱小路露娜】
「嗯，我期待你的表现。话说回来瑞穗，作为模特有个问题，你能不能把胸变小点」
^chara03,file4:2_,file5:02





％v_miz6017
【花之宫瑞穗】
「即使你这么说……怎么办才好呢。朝日，要把胸变小点该怎么办？」
^chara01,file4:1_,file5:13
^chara02,file5:00





％v_hok6009
【杉村北斗】
「那就用裹胸布……不、不能让大小姐被勒得太难受了。唔，怎么办才好」
^face,file:北斗/HOK_F_0_0_05





％v_lun6441
【樱小路露娜】
「朝日这样小就刚刚好……我可不想把我的设计变成爆乳装」
^chara01,file5:12
^chara03,file5:01





％v_miz6018
【花之宫瑞穗】
「爆，爆乳装什么的，露娜你就不能用点文明的词么？不觉得害臊吗？」
^chara01,motion:嬃偒,file4:0_,file5:15
^chara02,file4:0_,file5:17





％v_lun6442
【樱小路露娜】
「但是，别的还能用什么来形容……都是你胸太大的错。吃什么才变成这样的」
^chara03,file4:0_,file5:08





％v_miz6019
【花之宫瑞穗】
「不是食物的原因，我觉得是遗传。母亲大人也很大，穿正装（和服）的时候很麻烦」
^chara01,file4:1_,file5:06
^chara02,file5:01





％v_lun6443
【樱小路露娜】
「如果遗传决定胸大的话，我又怎么说呢……嘛，虽然说我不是很在乎」
^chara02,file5:03





％v_yat6017
【山吹八千代】
「樱小路同学……不，露娜大人现在的样子是最可爱的了。光看见你就能迷倒我了」
^face,file:山吹八千代/YAT_F_1_0_04




％v_asa4239
【小仓朝日】
「是，我也这么认为……」
^chara01,file5:00
^face,file:朝日/ASA_F_1_0_07





％v_min6080
【柳之濑凑】
「果然你就是这样自然而然地勾引人的啊……朝日，禁止一个一个地夸奖别人」
^chara01,file5:05
^chara02,file4:0_,file5:05
^chara03,file5:07





％v_nan6036
【名波七爱】
「这正是我想说的，小仓小姐危险」
^chara01,file0:名波七愛/,file1:NAN_,file3:0_,file4:0_,x:$center
^chara02,file0:none
^chara03,file0:none
^face,file:名波七愛/NAN_F_0_0_05




％v_asa4240
【小仓朝日】
「没、没这回事哦？我真的只是纯粹直抒胸臆而已……名波小姐也是，身材相当好啊」
^face,file:朝日/ASA_F_0_0_15





％v_nan6037
【名波七爱】
「……连、连大小姐都满足不了你，还对我下手。没有节操的处女，这不是自相矛盾吗」
^chara01,motion:傉傞傉傞,file5:14





％v_hok6010
【杉村北斗】
「……为啥我感觉听起来很刺耳……我和小仓小姐，有什么相似点吗？」
^face,file:北斗/HOK_F_0_0_06





　大概确实如此吧……她是女扮男装，我是男扮女装，仅此不同而已。





％v_lun6444
【樱小路露娜】
「既然决定好设计了，差不多该回去了吧。回去吃饭，然后再继续商量吧」
^chara01,file0:ルナ/,file1:LUN_,file3:1_,file5:01




％v_asa4241
【小仓朝日】
「是啊，那个时候尤希尔大小姐也应该冷静下来了」
^face,file:朝日/ASA_F_1_0_00





％v_min6081
【柳之濑凑】
「如果她失落了就鼓励下她。因为是尤希，说不定已经看开了」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file4:0_,file5:04





　虽然确实受到点打击……但如果是尤希尔大人的话，下次见到她时应该是若无其事的样子。
^chara01,file0:none





　……还是说，只是我不知道而已，她也有纤细敏感的一面吗。在我考虑这些的时候，露娜大人把自己的设计列入了『决定』里。






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC02






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2







@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
