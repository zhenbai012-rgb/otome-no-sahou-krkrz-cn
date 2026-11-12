@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"你好！今晚多多指教！（《我们没有翅膀》中的台词）","5月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG03a","嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂／名波七愛／サーシャ／悪懞北斗／僊儍儖抝"
\if,ResultBtnInt[0]==1\then
	
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end






\cal,AVG_SceneOnSkip=1





\end






\if,AVG_SceneOnSkip==1,\then





^include,allset








^include,fileend_nF
^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲,wait:click:1500





\else





^sentence,fade:overlap:1200
^include,dayend_nF





\end






\cal,AVG_SceneOnSkip=0






















































^include,allset





^bg01,file:bg/寧愗傝懼傢傝夋柺_05寧





^sentence,fade:cut,wait:click:1500





^bg01,file:bg/BG_wh,time:800
^chara02,file0:none,x:315
^chara03,file0:none,x:1040
^chara04,file0:none,x:860





^bg01,file:bg/BG03a
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:0_,file5:00
^chara02,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:00,x:315
^chara03,file0:サーシャ/,file1:SBJ_,file2:S_,file3:1_,file4:0_,file5:04,x:1040
^chara04,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:02,x:860





^music01,file:BGM10










％v_asa0744
【小仓朝日】
「那么我去去就回，各位大小姐的服侍工作就请交给在下吧」
^face,file:朝日/ASA_F_2_0_00





％v_lun0485
【樱小路露娜】
「替我好好接待吧。嘛，普普通通地玩个痛快就好了」





％v_sbj0042
【萨莎】
「我家的大小姐就拜托你了。嘛，如果发生什么事的话叫我一声，我会立刻赶来的」
^chara03,file5:03














％v_nan0074
【名波七爱】
「你这臭女人，把我抛在一边与凑大小姐一起外出，你想被我干掉吗。最近与大小姐的关系特别好，差不多也该让你知道七爱动真格是什么样子了，臭婊子。如果想从我身边夺走大小姐的话，七爱绝对不会饶过你」
^message,fontsize:6:6
^chara04,file5:08





％v_lun0486
【樱小路露娜】
「七爱，提出外出时把佣人减少到最低限度，让她们自己好好玩的提案的人是我，这是出于能让大家可以无拘无束地玩的考虑。看样子你有意见啊。没关系，说出来听听」
^message,fontsize:24:24
^chara01,file5:01





％v_nan0075
【名波七爱】
「没有任何意见……今天就由七爱来照料露娜大人的起居。可以照顾露娜大人的起居，是七爱三生有幸……要转几圈之后再叫声『汪』呢？」
^chara04,file5:17





％v_lun0487
【樱小路露娜】
「好，看来七爱也会微笑着目送你们，一路顺风」
^chara01,file5:00




％v_asa0745
【小仓朝日】
「是，我会尽我所能让大家玩得开心」
^face,file:朝日/ASA_F_2_0_06





％v_lun0488
【樱小路露娜】
「使命感不要那么强啦。机会难得，朝日也开心地玩就好了」
^chara01,file5:04




％v_asa0746
【小仓朝日】
「是，谢谢您的关心，露娜大人」
^face,file:朝日/ASA_F_2_0_07





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^chara02,show:false
^chara03,show:false
^chara04,show:false
^se01,file:SE238







^chara01,file0:ユルシュール/,file1:UFJ_,file4:1_,file5:01,x:$right
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file3:2_,file4:2_,file5:03,x:$left,time:0
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file3:2_,file5:00,x:$center,time:0






^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG01a
^chara01,show:true
^chara02,show:true
^chara03,show:true




％v_asa0747
【小仓朝日】
「七爱小姐，到最后都一直盯着我……」
^face,file:朝日/ASA_F_2_0_04





％v_min0616
【柳之濑凑】
「一、一直以来都很抱歉啦，之后我会好好说教七爱的」
^chara02,file5:09





　虽然总是这么说，但因为凑对名波小姐很温柔，我想她肯定是严厉不起来的。必须由我自己主动跟名波小姐再搞好些关系才行。
^se01,file:none





　虽然一直受到名波小姐的怨念光波的照射，但露娜大人却用笑容一直目送着我们离开。





　果然照着露娜大人所说的去做是正确的，自己的心意不知道该如何传达，与其让它在某个角落扭曲还不如这样做，反而能使大家都相处和谐。





　接下去就是尽情享受这一天了。紧握今天的计划表，离开了露娜大人所在的樱公馆。





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^chara02,show:false
^chara03,show:false
^music01,file:none













^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG25a
^chara01,file4:0_,file5:00,show:true
^chara02,file5:00,show:true
^chara03,file5:04,show:true,pri:580
^music01,file:BGM12





％v_miz0162
【花之宫瑞穗】
「今天好开心，能毫无顾虑地和朋友一起外出游玩什么的」





　离开公馆10分钟，走在最前头的居然是瑞穗大人。





　我本以为会是凑一马当先，尤希尔大人也不甘示弱地冲在前列，而瑞穗大人会跟在稍后一步的位置。虽然想象中是那样的光景，但现实中走在前面，不时回头一笑的瑞穗大人，果然也是符合她实际年龄的年轻女孩子啊。





％v_miz0163
【花之宫瑞穗】
「有个地方之前就想去看一次，我非常期待能去那个店购物的」
^chara03,file4:1_




％v_asa0748
【小仓朝日】
「是。请容我陪您一起去」
^face,file:朝日/ASA_F_2_0_00





％v_miz0164
【花之宫瑞穗】
「啊……那里是，无论如何都想一个人去的地方。虽然希望总有一天也能和朝日一起去，但今天……能不能让我单独行动？」
^chara03,file5:03




％v_asa0749
【小仓朝日】
「不可以，我不能让瑞穗大人和其他的大小姐离开自己的视野范围」
^face,file:朝日/ASA_F_2_0_01





％v_miz0165
【花之宫瑞穗】
「但是，无论如何都想一个人去……啊，对了朝日，还记得吗？这里不就是我们初次相遇的地方吗？」
^chara03,file4:0_





％v_ufj0345
【尤希尔】
「哎呀，是这样的吗？」
^chara01,file5:02





％v_min0617
【柳之濑凑】
「啊，这我也想听。是以什么样的形式相遇的？」
^chara02,file5:04





　购物的话题被岔开了。感觉像是很难说出口的事，瑞穗大人究竟想去什么样的店呢？





　为了不让瑞穗大人单独行动，必须要时刻睁大眼睛关注她才行啊。





％v_min0618
【柳之濑凑】
「那个，二位最初相遇时是什么感觉？」
^chara02,file5:00




％v_asa0750
【小仓朝日】
「是。一开始是我在这里，那个……被男人给叫住」
^face,file:朝日/ASA_F_2_0_02





^sentence,fade:cut
^chara02,file5:07





％v_min0619
【柳之濑凑】
「诶，搭讪！？」
^chara02,motion:傉傞傉傞,speed:200




％v_asa0751
【小仓朝日】
「不不不是的，被叫住说是想拍一张用在杂志上的快照。虽然我拒绝了，但那个时候身体不舒服，头晕乎乎的。于是被刚巧从这里经过的瑞穗大人救了」
^face,file:朝日/ASA_F_2_0_15





％v_miz0166
【花之宫瑞穗】
「虽说是救，但我只是搭了下话而已，赶走搭讪的人的是北斗。但是那个时候能鼓起勇气真是太好了，能够交到这么棒的朋友」
^chara03,file2:M_,file5:00





　手被紧紧握住。能够与她建立起这么深厚的关系，那天，被人搭讪说不定是件好事呢。




％v_asa0752
【小仓朝日】
「能够得到瑞穗大人的帮助，真的帮大忙了」
^face,file:朝日/ASA_F_2_0_06





％v_miz0167
【花之宫瑞穗】
「没关系的。被男性叫住很可怕吧？单单是想象一下，孤身一人的朝日，有多么害怕……」
^chara03,file4:2_





　实际上，我并不是害怕被男性搭讪，而是害怕自己男扮女装这件事会被发现。说实话现在也很害怕。





％v_miz0168
【花之宫瑞穗】
「瞄准如此单纯的女孩子孤身一人时搭讪的坏人，不能原谅。果然男人都很可怕。那帮人马上就会说谎，我不想看到受骗后留下痛苦回忆的女性再增加了」
^chara03,file5:05





　呜呜。对不起，我也在性别上造假了，瑞穗大人所说的也未必全是错的。











％v_min0620
【柳之濑凑】
「…………」
^chara02,file5:08





　知道我是男人的凑的视线刺得我好痛……是啊，因为骗了她，所以这个时候应该意识到自己的罪恶才对。





％v_min0621
【柳之濑凑】
「瑞穗，这样走路感觉不太方便啊，把手放开会比较好也说不定哦？」
^chara02,file4:0_,file5:03





％v_miz0169
【花之宫瑞穗】
「啊，是啊。对不起朝日，一想到我们两人的相遇就高兴得不得了」
^chara01,file4:1_,file5:01
^chara03,file4:0_,file5:07




％v_asa0753
【小仓朝日】
「不，我并不介意」
^face,file:朝日/ASA_F_2_0_00





^sentence,fade:cut
^chara02,file4:2_





％v_min0622
【柳之濑凑】
「你还是介意点吧，这附近可没有同为女性却手牵手走路的人吧。这里不是樱公馆，这么亲热很不好的！」
^chara02,motion:桴偔,speed:200





　哎呀？凑并不是因为我骗了瑞穗大人而瞪着我？





　是对我这么轻佻地握着瑞穗大人的手的指责吧。但是，这也不是我主动的，而是瑞穗大人握上来的，所以请原谅我。





％v_miz0170a
【花之宫瑞穗】
「这么说起来，确实是没有同为女性却牵手走路的，但这也不是什么奇怪的事吧？」
^effect,motion:横衝撃
^chara03,file5:00





　这次瑞穗大人两只手都紧紧握上来了，凑皱起了眉头。
^chara02,file5:08





　难道说……是因为对我怀有好意，所以不希望别人和我黏得那么紧么。





　今后要注意不要有过多的肌肤接触，至少在凑的面前是这样。





％v_min0623
【柳之濑凑】
「呜，明明跟北斗就没这么亲热」
^chara02,file5:03





％v_miz0171
【花之宫瑞穗】
「说起来这是为什么呢？触摸朝日的时候，比起对北斗和露娜做同样的事时，胸口感到有些热呢」
^chara03,file4:1_,file5:02





％v_min0624
【柳之濑凑】
「我先确认下，瑞穗的性取向是正常的吧？不会变成百合吧？」
^chara02,file4:0_





％v_miz0172
【花之宫瑞穗】
「对别人的话是没有问题的，如果是对朝日的话我也希望自己是没有问题的」
^chara03,file5:04





^sentence,fade:cut
^chara02,file5:05





　对于瑞穗暧昧不清的回答，凑表现出了一副愕然的表情。
^chara02,motion:傉傞傉傞,speed:200





％v_ufj0346
【尤希尔】
「瑞士是认可与同性同居，以及结婚的权利的哦。虽然我没这个打算，但瑞穗如果说要与朝日厮守终身的话，我不会有偏见的」
^chara01,file5:00





％v_miz0173
【花之宫瑞穗】
「尤希，这真棒呢。我认为没有偏见的世界非常美丽」
^chara03,file4:0_





％v_ufj0347
【尤希尔】
「嘛，如果恋爱的话，我觉得还是跟男性比较好。再怎么说不擅长与男性接触，这样做也是更符合自然规律的呢」
^chara01,file5:01





^sentence,fade:cut
^chara03,file5:09





　瑞穗大人以平时难以想象的速度飞快地摇着头，究竟是什么把她逼到这种程度了呢。
^chara03,motion:傇傞傇傞塱媣,speed:300





　凑在烦恼着该如何应对，还是趁机转移到尤希尔大人的话题上吧。
^chara03,motion:0




％v_asa0754
【小仓朝日】
「尤希尔大人有过像这样的恋爱经验吗？」
^face,file:朝日/ASA_F_2_0_06





％v_ufj0348
【尤希尔】
「哎呀，我的吗？说起来话就长了哦」
^chara01,file5:04





^sentence,fade:cut
^chara02,file5:04





％v_min0625
【柳之濑凑】
「啊，这个我想听！我对尤希的恋爱史很有兴趣！」
^chara02,motion:桴偔





　凑也靠了过来。比起继续讨论关于百合的话题，她也觉得这个更容易应对吧。
^chara03,file5:01






^chara01,file2:M_,file5:09
^chara02,file4:2_,file5:00
^chara03,file2:S_,file4:2_,pri:530





％v_ufj0349
【尤希尔】
「哦呵呵呵呵，真没办法呢。就让我来告诉你们在瑞士时的我，拥有多么丰富的恋爱史吧！」
^chara01,x:640,time:300
^chara02,x:140,time:300
^chara03,x:390,time:300





　不愧是欧洲女性，尤希尔大人已经不是小孩子了，这样的气氛不断传了过来。





％v_ufj0350
【尤希尔】
「实际上，我在4岁的时候，就已经受到了职业足球选手诺里阿罗·康斯坦迪尼的热烈追求的说哦」
^chara01,file5:00





^sentence,fade:cut
^chara02,file5:05
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file3:2_,file4:2_,file5:05,show:true,x:140,pri:600,time:0,addcolor:$e00030
^se01,file:SE027





^sentence,wait:click:300
^chara04,scalex:300,scaley:300,time:300,alpha:$00,mulcolor:$ff,addcolor:$ff0000





％v_min0626
【柳之濑凑】
「OUTTTTTTTT！」
^message,fontsize:36:36
^chara04,file0:none





　凑竖起大拇指用力捅了过来。
^message,fontsize:24:24





％v_ufj0351
【尤希尔】
「哎呀，这有什么好奇怪的说？还有，我在7岁的时候也被演员佩多拉奇·腓力安沃表白了哦。那场面可是非常激情热烈」
^chara01,file5:02





^sentence,fade:cut
^chara02,file4:0_
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:05,x:140,scalex:100,scaley:100,time:0,alpha:$FF,mulcolor:$FFFFFF





^sentence,wait:click:300
^chara02,motion:桴偔,speed:200
^chara04,scalex:300,scaley:300,time:300,alpha:$00,mulcolor:$ff
^se01,file:SE028





^sentence,fade:cut
^chara04,scalex:100,scaley:100,time:0,alpha:$FF,mulcolor:$FFFFFF





^sentence,wait:click:300
^chara02,motion:桴偔
^chara04,scalex:300,scaley:300,time:300,alpha:$00,mulcolor:$ff
^se01,file:SE028





％v_min0627
【柳之濑凑】
「OOT！OUT！OUT！」
^chara04,file0:none

％v_asa0755
【小仓朝日】
「把这称之为恋童癖也不过分呢。很容易想象到小时候的尤希尔大人，应该是非常可爱吧」
^face,file:朝日/ASA_F_2_0_04








％v_ufj0352
【尤希尔】
「哦呵呵呵呵呵，在当地我可是被称呼为天使的哦。但说的是啊，现在想想的话，小时候向我搭讪的人，都是一群危险的人呢」
^chara01,file5:04





　太好了……尤希尔大人能够平安无事，真是太好了。
^se01,file:none





^sentence,fade:cut
^chara01,file5:06





％v_ufj0353
【尤希尔】
「原来如此，到12岁为止向我告白的28个男性，大家都是恋童癖的说」
^chara01,x:$right,time:300
^chara02,x:$left,time:300
^chara03,x:$center,time:300








^sentence,fade:cut
^chara02,file5:07





％v_min0628
【柳之濑凑】
「好多！」
^message,fontsize:36:36
^chara02,motion:傉傞傉傞,speed:200
^se01,file:SE814




％v_asa0756
【小仓朝日】
「人数居然这么多……真是深受欢迎呢，尤希尔大人」
^message,fontsize:24:24
^face,file:朝日/ASA_F_2_0_05





％v_miz0174
【花之宫瑞穗】
「果然男人最差劲了」
^chara03,file5:05





^sentence,fade:cut
^chara01,file5:04





^sentence,wait:click:200
^chara01,motion:桴偔,speed:200





％v_ufj0354
【尤希尔】
「哦呵呵呵呵，由于我太可爱了，这也是没有办法的事不是吗？嘛，虽然除此之外还被同年级的学生告白过……」
^chara01,motion:桴偔,speed:200




％v_asa0757
【小仓朝日】
「您拒绝了吗？」
^face,file:朝日/ASA_F_2_0_01





％v_ufj0355
【尤希尔】
「嗯，我对自己的伴侣最大的要求就是对服饰的品味要合得来的说。只要满足这点，多少有些缺点我也是可以睁一只眼闭一只眼的。这应该说是，要有『感觉』的说吗？」
^chara01,file5:00
^se01,file:none





^sentence,fade:cut
^chara02,file5:04





^sentence,wait:click:300
^chara02,motion:桴偔





％v_min0629
【柳之濑凑】
「啊，我知道我知道！感觉这个人就是自己命中注定的那个人，与自己心中的恋爱对象完全符合，眼中已容不下其他人对吧！」
^chara02,motion:桴偔











％v_min0630
【柳之濑凑】
「我……是这么认为的」
^chara02,file4:2_,file5:13
^chara03,file5:02





　在那个对象面前觉得害羞了吗。果然不应该在凑的面前谈恋爱话题啊。





％v_ufj0356
【尤希尔】
「这么说来，凑有喜欢的人了呀。有照片吗？是个什么样的人的说？」
^chara01,file4:0_,file5:04





　是个正在男扮女装的人。





^sentence,fade:cut
^chara02,file5:19
^se01,file:SE221





^sentence,wait:click:300
^chara02,x:440,time:200





％v_min0631
【柳之濑凑】
「我，我的恋爱怎么都好啦！比起这个，我们在讨论尤希的恋爱史，对吧！？」
^chara02,x:640,time:200





％v_ufj0357
【尤希尔】
「哎呀，我的已经说完了哦。那么，凑单相思的那位，你是因为什么原因喜欢上他的呢？是长相吗？告白过吗？」
^chara01,file4:1_,file5:00





　有，被表白了，极其热情。
^chara03,file0:none,x:390





％v_ufj0358
【尤希尔】
「请务必详细地说给我们听一听的说」





^sentence,fade:cut
^chara02,file5:15
^se01,file:SE104





^sentence,wait:click:100
^chara02,x:740,time:100





^sentence,wait:click:100
^chara02,x:640,time:100





^sentence,wait:click:100
^chara02,x:690,time:100





^sentence,wait:click:100
^chara02,x:640,time:100





^sentence,wait:click:100
^chara02,x:690,time:100





％v_min0632
【柳之濑凑】
「明白了！结束恋爱话题！下次再提恋爱话题的坏孩子就由姐姐我来打倒！对了，这么说起来，瑞穗说过有家店想去来着？差不多也该出发去那边了吧？」
^chara02,x:640,time:100





^sentence,fade:cut
^chara02,file4:0_,file5:07





％v_min0633
【柳之濑凑】
「哎呀？瑞穗不在了？」
^chara02,x:$left,time:300




％v_asa0758
【小仓朝日】
「诶？」
^chara01,file5:07
^face,file:朝日/ASA_F_2_0_15
^se01,file:SE134





　哎呀……真的。明明感觉刚才还在一起讨论话题呢，一不留神就不见了。





　如果迷路了那可就事关重大了，慌慌张张环顾四周，可是一个人都没有。




％v_asa0759
【小仓朝日】
「守护大家是我的职责，如果瑞穗大人有个万一的话……特别是被男性搭讪的话，说不定吓得两腿都发软了」
^face,file:朝日/ASA_F_2_0_01




％v_asa0760
【小仓朝日】
「要赶快联系……啊，有短信？」
^face,file:朝日/ASA_F_2_0_16





　在我的手机上，表示收到短信的灯在不停闪烁着。试着打开一看，上面写着「对不起，有个店无论如何都想去一次，30分钟后在原宿的车站前汇合」。
^se01,file:none





　瑞穗大人说过，有个想要单独去的店，是去那里了吗……像她这种最不愿意打乱与人和睦相处气氛的人，都会选择偷偷自己跑过去，想必她真的是非常想去那里吧。





　虽然由自己来说有点那啥，连让她那么依恋的我都不告诉的话，想必是非常保密的事吧。不去深究，默默地与她在那儿汇合会比较好吧。




％v_asa0761
【小仓朝日】
「瑞穗大人好像有件事怎么都抽不开身，之后会与我们汇合。我们一边逛着路上的商店，一边慢慢走向车站去吧」
^face,file:朝日/ASA_F_2_0_00





％v_ufj0359
【尤希尔】
「瑞穗一个人先走了吗？真少见的说，是家里的事么。行啊，那走吧」
^chara02,file5:00





　貌似尤希尔大人也没有头绪。瑞穗大人到底去了什么店呢？





「因为曾说过「之后想与我一起去」，所以非常期待她告诉我的那一天。





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none
^chara02,show:false
^music01,file:none







^chara02,x:640,time:0






^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG24a
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:02,show:true
^music01,file:BGM51




％v_asa0762
【小仓朝日】
「差不多快到约定的时间了」
^message,show:false
^face,file:朝日/ASA_F_2_0_02





　慢慢来到了目的地，自收到短消息后刚好30分钟。还以为她会提前到，结果到了时间仍不见瑞穗大人的身影。




％v_asa0763
【小仓朝日】
「该不会真的是被男性搭讪而在困扰着吧……」
^face,file:朝日/ASA_F_2_0_04





％v_min0634
【柳之濑凑】
「朝日，太过担心了。就算是瑞穗，至少也会向周围的人求助吧？嘛，在意的话试着发个短信会比较好……嗯？」
^chara02,file5:03




％v_asa0764
【小仓朝日】
「怎么了？」
^face,file:朝日/ASA_F_2_0_01





％v_min0635
【柳之濑凑】
「连尤希都不见了……」
^chara02,file4:1_,file5:01






^effect,motion:横揺れ
^se01,file:SE134




％v_asa0765
【小仓朝日】
「诶诶诶诶！？」
^message,fontsize:29:29
^face,file:朝日/ASA_F_2_0_15





　明明还在为瑞穗大人下落不明而困扰着，这次连尤希尔大人也不见了？她对当地又不熟，非常担心啊。
^message,fontsize:24:24





　也许偶然间看到了熟悉的瑞士人……什么的，我想往好的方面去想。发短信的对象又多了一个，而且要抓紧时间啊。
^se01,file:none





％v_min0636
【柳之濑凑】
「啊，但是这样就只有我们两人了呢」
^chara02,file5:12




％v_asa0766
【小仓朝日】
「诶？」
^face,file:朝日/ASA_F_2_0_16





^sentence,fade:cut
^chara02,file4:0_,file5:13





％v_min0637
【柳之濑凑】
「啊！不不不不是什么奇怪的意思哦？那个，我只是觉得跟我在一起的话，小游就不用装女孩子的声音，也能稍微放松点啦」
^chara02,motion:傉傞傉傞




％v_asa0767
【小仓朝日】
「啊……嗯，那个」
^face,file:朝日/ASA_F_2_0_00





　虽然周围有人，但都是陌生人，不会故意来听我们之间的对话吧。




％v_asa0768
【小仓朝日】
「是啊，和凑两个人的话感觉会轻松些呢」
^face,file:朝日/ASA_F_2_0_06





％v_min0638
【柳之濑凑】
「诶」
^chara02,file5:07




％v_asa0769
【小仓朝日】
「虽然是这副打扮，但不用去在意太多，能安心下来真好啊」
^face,file:朝日/ASA_F_2_0_08





　在别的大小姐面前不能做出有失体统的举止，但在凑的面前伸个懒腰也是可以的。试着使劲伸展了下手臂，出乎意料地觉得心情舒畅。




％v_asa0770
【小仓朝日】
「谢谢你，凑」
^face,file:朝日/ASA_F_2_0_06





^sentence,fade:cut
^chara02,file5:13





％v_min0639
【柳之濑凑】
「啊，不，又不是什么值得道谢的事啊？我，也是偶然知道的哦？但、但是，是这样啊，单独两个人会比较轻松自在啊。啊哈、啊哈哈哈……」
^chara02,motion:傉傞傉傞





％v_min0640
【柳之濑凑】
「嗯，那两位在购物的话，稍微分头行动一会儿也可以吧。不，就是那个哦？小游也说了感觉会轻松些，那偶尔放松一下会比较好吧？对吧？」
^chara02,file5:19











％v_ufj0360
【尤希尔】
「朝日，能问你点事的说吗？」
^sentence,fade:cut
^chara01,file0:ユルシュール/,file1:UFJ_,file2:M_,file3:2_,file4:0_,file5:01,x:$c_right,time:0
^face,file:ユルシュール/UFJ_F_2_0_00





^sentence,fade:cut
^chara02,file5:05





^sentence,wait:click:100
^chara02,ay:200,rotz:45,time:100





％v_min0641
【柳之濑凑】
「放松时间好短！」
^chara02,ay:250,rotz:-90,time:100





^sentence,wait:click:200
^effect,motion:縦揺れ
^se01,file:SE018





％v_ufj0361
【尤希尔】
「我找到了可丽饼的摊子，这在日本很普遍的说吗？」
^chara01,file2:S_,file4:1_,file5:02





^sentence,fade:cut
^chara02,file4:1_,file5:09




％v_asa0771
【小仓朝日】
「这，怎么说？」
^chara02,x:390,rotz:0,time:300
^face,file:朝日/ASA_F_2_0_01





％v_ufj0362
【尤希尔】
「虽然在巴黎也有卖可丽饼的移动摊位……」
^chara01,file5:01




％v_asa0772
【小仓朝日】
「那边的不是小摊，而是正规的店铺」
^face,file:朝日/ASA_F_2_0_05
^se01,file:none





％v_ufj0363
【尤希尔】
「是的吗？虽然见过在外面吃的可丽饼，但却没有见过如此装饰精美的。就好像是要在比赛上展出的点心一样的说」
^chara01,file4:0_





^sentence,fade:cut
^chara02,file4:0_,file5:00





％v_min0642
【柳之濑凑】
「但是那个，最贵的也就500元哦」
^chara02,ay:0,time:300





％v_ufj0364
【尤希尔】
「这才是最吃惊的，明明用了鲜奶油和草莓，还添加了巧克力，为什么能卖那种价格的说？外观也很好看，看上去一点都不便宜啊」
^chara01,file5:03





％v_ufj0365
【尤希尔】
「日本人学习了我们的文化，在独自开发的领域内又是天才级的呢。枪炮如此，水果亦如此，对你们的勤勉我表示敬意」
^chara01,file5:00





％v_min0643
【柳之濑凑】
「就是说，你是想吃那个吗？那么大家一起去吃吧，那样也比较省事。我要特制巧克力香蕉草莓鲜奶油蛋奶冻口味的！」
^chara02,file4:2_,file5:04





％v_ufj0366
【尤希尔】
「这是有多没节操的口味……比起点心的艺术性，我对吃法更有疑问，边走边吃算怎么回事的说？」
^chara01,file5:03





％v_min0644
【柳之濑凑】
「在这边很常见哦，把柿子掰开了就能吃，还有长在院子里的石榴什么的，那个也特别好吃」
^chara02,file5:00




％v_asa0773
【小仓朝日】
「凑大人，不要把一少部分人，而且是小孩子们的感觉扩大解释成是普遍性的风俗。这一点都不普通啊。而且偷吃别人家院子里的柿子是犯法的」
^face,file:朝日/ASA_F_2_0_03





％v_min0645
【柳之濑凑】
「但是朝日小的时候也在鱿鱼童小丫的店门口吃过东西的吧？（注：鱿鱼童小丫出自现实中的糖果制作公司よっちゃん，其吉祥物为鱿鱼童小哟）」
^chara02,file5:04




％v_asa0774
【小仓朝日】
「不，没吃过」
^face,file:朝日/ASA_F_2_0_01





^chara02,file2:M_,file4:0_
^se01,file:SE102





^sentence,wait:click:200
^chara02,motion:嬃偒





％v_min0646
【柳之濑凑】
「骗人吧，对我说实话也可以哦？身为日本人，没试过边走边吃烤鱿鱼的人应该是不存在的哦？」
^chara02,motion:嬃偒




％v_asa0775
【小仓朝日】
「那个，难道您是认真的吗。比起凑大人所知道的，有过边走边吃烤鱿鱼经历的日本人应该不多。如果按男女分开的话，女性的比例就更低了」
^face,file:朝日/ASA_F_2_0_04





％v_min0647
【柳之濑凑】
「诶，骗人？讨厌啦朝日，在我面前不用害羞的哦？像干炸食品什么的在便利店买了之后马上就会开始吃吧？」
^chara02,file5:07
^se01,file:none




％v_asa0776
【小仓朝日】
「不，不会吃的」
^face,file:朝日/ASA_F_2_0_01





％v_ufj0367
【尤希尔】
「我也是，对那种吃法无法想象」
^chara01,file4:1_,file5:06





％v_min0648
【柳之濑凑】
「也是啊，我也没有过哦。骗人骗人刚才完全是骗人的。像鸡肉啊乌贼啊面包里夹着的肉啊，是不会边走边吃的。但可丽饼的话是很常见哦，这是真的，大家都这么做的」
^chara02,motion:桴偔,file2:S_,file5:08





％v_ufj0368
【尤希尔】
「这么说起来，大家都边走边吃，这真的可以的说吗？这不就像是正在咬着带骨头的肉的原始人吗」
^chara01,file5:03





％v_min0649
【柳之濑凑】
「那随你们了，我一个人边走边吃。朝日和尤希是不会吃那种没有教养的东西的吧」
^chara02,file4:1_,file5:05





％v_ufj0369
【尤希尔】
「作为可丽饼原产地的人，我还是想要尝一尝的」
^chara01,file5:09





^sentence,fade:cut
^chara02,file4:0_,file5:04





％v_min0650
【柳之濑凑】
「对吧！那就试着吃一次吧。对吧，不管什么事，最重要的都是去挑战啦」
^chara02,motion:桴偔




％v_asa0777
【小仓朝日】
「是，这倒无所谓。但是，我觉得现在应当优先与瑞穗大人汇合」
^face,file:朝日/ASA_F_2_0_01





％v_min0651
【柳之濑凑】
「啊，是啊。瑞穗，还没有回复吗？」
^chara02,file4:2_,file5:03





％v_ufj0370
【尤希尔】
「啊对了，刚才，我好像看见瑞穗了，于是就试着一路寻去，却看到她被男性搭讪，于是就赶来通知，结果在回来的路上被可丽饼夺走了注意力」
^chara01,file5:07






^effect,motion:振動
^se01,file:SE149




％v_asa0778
【小仓朝日】
「喂！尤希尔大人，这才是最重要的事啊。为何不早点告诉我们！不过谢谢您告诉我！」
^face,file:朝日/ASA_F_2_0_10





^sentence,fade:cut
^chara02,file5:09





％v_min0652
【柳之濑凑】
「诶，诶诶诶，有男人向瑞穗搭讪？不快点的话说不定要出大事了哦，哪里？在哪里？」
^chara02,motion:傉傞傉傞





％v_ufj0371
【尤希尔】
「因为在可丽饼店的附近，就在那条路的……啊，那个，把照片放在一起贩卖的地方的说」
^chara01,file5:02











^sentence,fade:cut
^bg02,file:bg/BG24a,x:1920





^sentence,wait:click:1000
^bg01,x:-640,time:1000
^bg02,x:640,time:1000
^chara01,x:-390,time:1000
^chara02,x:-890,time:1000





　尤希尔大人所指的地方，是面向高中生出售偶像写真的商店。
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:2_,file4:2_,file5:05,show:false,x:390,time:0





　瑞穗大人是不可能在那种地方的，虽然一瞬间对尤希尔大人有所怀疑，但——啊？那个黑发的人确实是瑞穗大人……？
^chara03,show:true
^se01,file:SE134












％v_x080001
【潮男＠潮男J】
「喂——喂——看什么蛎崎银姬的照片嘛！你喜欢偶像吗？那么你自己当偶像不就好了嘛？我知道一家不错的事务所哦？」
^bg03,file:cutin/CUT009,x:890
^se01,file:SE503











％v_x080002
【潮男＠潮男ZZ】
「话说啊，KYT48的足利义昭子在出道前就跟我很熟了哦？跟我走的话，说不定有机会见到哦？也有机会交谈哦？还有机会一起玩哦？」
^se01,file:SE503





％v_x080003
【潮男＠潮男MAX】
「稍微听我说会儿话啊，一起去卡拉OK不？然后一起唱个歌不？之后不跟我们爱一个吗？呀哈哈哈哈！」
^se01,file:SE503





％v_miz0175
【花之宫瑞穗】
「请把路让开……！」
^chara03,file4:0_
^se01,file:none











^sentence,wait:click:500
^bg02,x:1920,time:500
^bg03,x:2170,time:500
^bg01,x:640,time:500
^chara01,x:890,time:500
^chara02,x:390,time:500
^chara03,x:1670,time:500





　虽然非常靠近瑞穗大人了，但应该还没被她发现。在众多男性的包围之中，瑞穗大人被遮在他们的影子里几乎都看不见了。
^bg02,show:false
^bg03,show:false
^chara03,show:false






^chara02,file5:01,show:true




％v_asa0779
【小仓朝日】
「凑大人，尤希尔大人，请马上报警，另外联系萨莎小姐和北斗小姐。我去救瑞穗大人，二位请呆在这里，绝对不要动」
^bg02,file:none,x:640
^bg03,file:none,x:890
^chara03,file0:none,x:$center
^face,file:朝日/ASA_F_2_0_09





^sentence,fade:cut
^chara02,file5:07





％v_min0653
【柳之濑凑】
「诶，不要动是说……你打算一个人过去！？」
^chara02,motion:傉傞傉傞




％v_asa0780
【小仓朝日】
「不能把二位卷进去。而且，瑞穗大人目前的危机，是把视线从她身上移开的我的责任」
^face,file:朝日/ASA_F_2_0_09





％v_ufj0372
【尤希尔】
「朝日也应该和我们一起等警察过来的说」
^chara01,file5:05
^chara02,file5:05




％v_asa0781
【小仓朝日】
「不能让他们碰瑞穗大人一个指头！」
^face,file:朝日/ASA_F_2_0_10






^se01,file:SE218





％v_ufj0373
【尤希尔】
「朝日，等一下——朝！」
^chara01,file0:none
^chara02,file0:none
^face,file:ユルシュール/UFJ_F_2_0_05





　尤希尔大人出声叫我时，我已经跑了过去。之前我被瑞穗大人所救，而现在的状况比那次更糟糕，不能置之不理。










％v_asa0782
【小仓朝日】
「瑞穗大人！」
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:2_,file4:2_,file5:05,show:true
^face,file:朝日/ASA_F_2_0_10
^music01,file:BGM33





％v_x080004
【潮男＠潮男GOD】
「所以说就和我们稍微聊聊嘛……啊？」
^se01,file:SE503





％v_miz0176
【花之宫瑞穗】
「朝日！」
^chara03,file4:0_,file5:07





^sentence,wait:click:100
^chara03,motion:傉傞傉傞





^sentence,wait:click:200
^chara03,x:540,time:200





　强行分开男人们的包围圈钻了进去，走到瑞穗大人面前。然后站在她的前面，将她挡在我背后。




％v_asa0783
【小仓朝日】
「瑞穗大人，请呆在我身后——我来晚了，万分抱歉」
^face,file:朝日/ASA_F_2_0_09





％v_miz0177
【花之宫瑞穗】
「朝日……来救我了吗？而且是只身一人……」
^chara03,file4:2_,file5:08





　虽然瑞穗大人之前强撑着与他们周旋，但仅仅是保持不吓晕过去似乎就已经竭尽全力了。她抓着我袖子的那只手不断地颤抖着。





％v_x080005
【潮男＠潮男小帅】
「哈？莫名其妙？『来救你了』，把我们搞得好像坏人一样啊？我们只是跟女孩子讲讲话搭个讪而已哦？只是想邀请一起吃个饭而已哦？」
^se01,file:SE503





％v_x080006
【潮男＠潮男小兵】
「呀哈哈哈，我们不就是坏人吗！那又如何？来救人？我说这出不就是那个吗？肉包子打狗嘛。来救人的这个，超合我的口味啊？」
^se01,file:SE503





％v_x080007
【潮男＠潮男激斗篇】
「不如说，又增加了一个女孩子热烈欢迎，对吧？那么，两人一起来陪我们玩玩吧？」
^se01,file:SE503




％v_asa0784
【小仓朝日】
「我拒绝」
^face,file:朝日/ASA_F_2_0_09





％v_x080008
【潮男＠北国潮男】
「诶～？这孩子，态度很强硬啊？合我胃口哦？」
^se01,file:SE503





　在警察来之前必须竭尽全力保护瑞穗大人，就算我的头发被抓住，假发被扯掉，真身被发现。





　如果可以的话，能通过谈话解决就谢天谢地了，但这气氛怎么看都无法善终……啊？
^se01,file:SE134





％v_min0654
【柳之濑凑】
「朝、朝日！一个人过去很危险的啊！」
^face,file:柳ヶ瀬湊/MIN_F_2_0_05





％v_ufj0374
【尤希尔】
「有这么多人在，就没有一个人拔刀相助吗？日本人竟然是如此可悲的民族的说吗！？」
^face,file:ユルシュール/UFJ_F_2_0_05





％v_x080009
【潮男＠潮男·魂】
「啊？怎么回事？感觉人数又增加了」
^se01,file:SE503





％v_x080010
【潮男＠乍眼一看是潮男】
「我说，你们不觉得她们都很可爱吗？这是为我们而来的天使吗？」
^se01,file:SE503





　明明都跟她们说了不要过来，凑和尤希尔大人……两人被其他男人隔在了相反的另一侧，这样下去就无法保护所有人了！





　听到了尤希尔大人的话，某位男性正准备挺身而出，却被一个手上有纹身的人抓住了衣服领子，毫无办法只能跑掉了。果然只能靠我一个人了。




％v_asa0785
【小仓朝日】
「明白了……我陪你们去，所以请不要对其他人出手」
^face,file:朝日/ASA_F_2_0_09





％v_miz0178
【花之宫瑞穗】
「朝日！？」
^chara03,file4:0_,file5:07





％v_x080011
【潮男＠潮男突破极限】
「哦，你挺懂事的嘛。对对，我们也是很讨厌使用暴力的哦？」
^se01,file:SE503





％v_x080012
【潮男＠不是潮男】
「你这个级别的女孩子哪怕只来一个，也能玩得很开心啦——」
^se01,file:SE503




％v_asa0786
【小仓朝日】
「明白了。但是，我有话要说，大家都一起来吧。那个，总之先离开这里，到别的地方去吧」
^face,file:朝日/ASA_F_2_0_09





％v_miz0179
【花之宫瑞穗】
「啊，朝日？怎么会，为了我们而让朝日牺牲……」
^chara03,file5:06




％v_asa0787
【小仓朝日】
「不，你错了瑞穗大人。我有另有对策，这里请务必交给在下」
^face,file:朝日/ASA_F_2_0_00





％v_miz0180
【花之宫瑞穗】
「朝日……我们马上就会去求救，所以拜托你一定别出事」
^chara03,file4:2_











　在凑和尤希尔大人被他们碰到之前，我带着他们去了其它地方。离开写真店100米、200米……到这里就不会被大小姐们听到了吧。
^chara03,file0:none




％v_asa0788
【小仓朝日】
「那个，话说回来，我有个很重要的事忘记和你们说了」
^face,file:朝日/ASA_F_2_0_09





％v_x080013
【潮男＠潮男（笑）】
「啊，什么事？如果要跟我们坦白你这鼓起之物其实是D罩杯的话，我们可是很欢迎的呀哈哈哈！」
^se01,file:SE503




％v_asa0789
【小仓朝日】
「不、不要说D罩杯了，我的罩杯数根本用不了字母表。我的胸口一点都不鼓，连A都没有。0罩杯，是超级贫乳」
^face,file:朝日/ASA_F_2_0_04





％v_x080014
【潮男＠潮男大结局】
「真的假的！」
^message,fontsize:36:36
^se01,file:SE503
^se02,file:SE809




％v_asa0790
【小仓朝日】
「就让你们看看吧，这是我的胸部」
^message,fontsize:24:24
^face,file:朝日/ASA_F_2_0_03





　把衣领敞开，让他们看到胸部的上半部分，原本兴奋不已的他们瞬间蔫了。
^se02,file:SE146




％v_asa0791
【小仓朝日】
「我就在这里说一下，其实她们也全部都是假胸部，都是装出来的。如果这样你们也无所谓的话，那陪你们一会儿也无所谓，不过，大概会在你们的心中留下深深的伤口哦」
^face,file:朝日/ASA_F_2_0_02





％v_x080015
【潮男＠再来一发潮男】
「还是算了……」
^se01,file:SE503





　他们失望地坐着电车离开了，从他们上的站台来看是往外回线方向去的，活动据点大概是在新宿或是池袋附近吧，并不在我们的生活范围之内，看来不会再相遇了。





　呼，被那么多人围住还真有点害怕……不过能平安无事地解决真是太好了。
^music01,file:none
^se02,file:none
^se01,file:none






^chara01,file0:ユルシュール/,file1:UFJ_,file2:M_,file3:2_,file4:0_,file5:05,show:false,x:1040,time:0
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:M_,file3:2_,file4:0_,file5:05,show:false,x:240,time:0
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:M_,file3:2_,file4:0_,file5:05,show:false,x:$center,pri:580,time:0





％v_miz0181
【花之宫瑞穗】
「朝日！」
^chara01,show:true
^chara02,show:true
^chara03,show:true
^music01,file:BGM00





　三位大小姐们，被姗姗来迟的警察保护着。我笑着跟她们说，没事了，他们把我放回来了。





　但我的表情仍无法使她们感到安心。瑞穗大人一副泫然欲泣的样子紧紧地握住了我的手。





％v_miz0182
【花之宫瑞穗】
「朝日，你能平安无事真是太好了……别让我们太担心啊，再怎么说也没必要一个人带着那么大一群人……」
^chara03,file5:06




％v_asa0792
【小仓朝日】
「瑞穗大人和其他大小姐们的肌肤，就算是一根指头也不想让他们碰到。为了这个，我认为自身的安全无法与之一起放在天平上衡量」
^face,file:朝日/ASA_F_2_0_00





％v_min0655
【柳之濑凑】
「小……朝日，保护了我们呢」
^chara02,file5:00




％v_asa0793
【小仓朝日】
「是，保护大家是我的职责。而且，从个人的感情上来说，我不希望我珍视的大小姐们被随随便便搭讪」
^face,file:朝日/ASA_F_2_0_06







^se01,file:SE202





％v_ufj0375
【尤希尔】
「Bravo！」
^chara01,file4:1_,file5:04





　尤希尔大人数次与我合掌相庆，而瑞穗大人则握紧了我另外一只手。





％v_ufj0376
【尤希尔】
「朝日，真了不起的说。比起那群连出来阻止那群野蛮人都做不到的路人男，你毫无疑问是位勇敢的少女的说！」
^chara01,file4:0_











％v_ufj0377
【尤希尔】
「虽然我听说这个国家是个武士之国，但那个时候，这里的武士只有朝日一人的说。威风凛凛品格高尚的勇敢少女……你是与我国的骑士们相比也毫不逊色的日本的圣女贞德的说」
^chara01,file5:00
^se01,file:none




％v_asa0794
【小仓朝日】
「您这就太抬举我了。本应有更巧妙的方法，但我当时那样已经是竭尽全力了。您太夸张了，尤希尔大人」
^face,file:朝日/ASA_F_2_0_07





％v_miz0183
【花之宫瑞穗】
「一点都不夸张！」
^chara03,file2:L_,file5:05







^effect,motion:横衝撃





　哇啊。最终，连我的手腕都成了瑞穗大人的东西了。





％v_miz0184
【花之宫瑞穗】
「我，要和朝日结婚」
^chara03,file4:1_,file5:06




％v_asa0795
【小仓朝日】
「为什么会产生这样的想法啊」
^chara02,file5:07
^face,file:朝日/ASA_F_2_0_05





％v_miz0185
【花之宫瑞穗】
「因为就像尤希所说，明明如同骑士般出色，但外表看上去又如此可爱……就好像是我所憧憬着的，拥有坚强的内心，站在舞台上的少女们一般」
^chara03,file5:10





　站在舞台上……这什么比喻吧？





％v_min0656
【柳之濑凑】
「我也被迷住了——！」
^chara02,file2:L_,file5:04




％v_asa0796
【小仓朝日】
「哇啊！」
^effect,motion:振動
^face,file:朝日/ASA_F_2_0_15
^se01,file:SE217






^sentence,fade:rule:500:wipe_08:$00
^bg02,file:ev/ZZZ01A,show:true
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none





　这次换成了凑抱住了我另一只手。现在如果有谁一个直拳打过来的话，我肯定完全无法防御了。





％v_min0657
【柳之濑凑】
「很帅气哦朝日！就算是同性也会迷上你的呢！会想抱你的！」





％v_miz0186
【花之宫瑞穗】
「你如果想要抱我的话我也会接受的」
^se01,file:none




％v_asa0797
【小仓朝日】
「那、那个，我没有这种打算。不行，性取向异常的行为是不会去做的」












％v_min0658
【柳之濑凑】
「要是这样的话不就能抱了嘛」
^message,fontsize:12:12




％v_asa0798
【小仓朝日】
「凑大人！」
^message,fontsize:24:24
^se01,file:SE107





％v_miz0187
【花之宫瑞穗】
「嗯，朝日……我希望你能一直保持这份纯洁和美丽。朝日会变成男人的东西什么的，我讨厌，绝不想看到」




％v_asa0799
【小仓朝日】
「啊，这点我认为完全没问题，我完全没有和男性交往的打算」





％v_miz0188
【花之宫瑞穗】
「真的！」
^se01,file:SE153





　啊啊，一不小心条件反射说了多余的话。刚才不如随便捏造一下喜欢的男性的类型，装出超喜欢男性的样子会比较好吧。





　但如果真那么说的话，凑好像会觉得很恶心，那样的话也让人很难过……





％v_miz0189
【花之宫瑞穗】
「太好了……朝日和我一样对男性没有兴趣。作为在我国无法结婚的同伴，两人一起互相扶持生活下去吧？我想与朝日有更亲密的关系」




％v_asa0800
【小仓朝日】
「那个，我们是朋友，是挚友，更是佣人与客人的关系」





％v_miz0190
【花之宫瑞穗】
「这也是仅限于在学校时的关系不是吗？毕业之后我会直接跟露娜谈判，请考虑下以后一直待在我身边的未来吧」





　瑞穗大人是有多认真啊，觉得她最近突然有种想向更深一步的方向发展的趋势。
^se01,file:none





％v_min0659
【柳之濑凑】
「我、我也要跟露娜直接谈判！」





％v_miz0191
【花之宫瑞穗】
「虽然我很不擅长和别人争夺，但对不起，我不会让出朝日的」





　毕业之后我就不当露娜大人的女仆了，但现在的气氛，这话怎么也说不出口啊。





％v_ufj0378
【尤希尔】
「啊……三位，我认为差不多该离开这个地方了哦？万一，先前的那帮野蛮人又多了几个，再回来就麻烦了的说」












^sentence,fade:rule:500:wipe_09:$00
^bg02,file:none
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:2_,file4:1_,file5:01,x:$right
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:2_,file5:00,x:$left
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:M_,file3:2_,file4:0_,file5:10




％v_asa0801
【小仓朝日】
「啊，的确如此。虽然我觉得没事了，但也没必要故意停留在遭遇过危险的地方呢」
^face,file:朝日/ASA_F_2_0_00,show:true





　说到这里突然注意到一件事，说起来，她们到的太迟了吧。




％v_asa0802
【小仓朝日】
「对了，萨莎小姐和北斗小姐呢？要是向她们求助过的话，差不多也该赶到了吧」
^face,file:朝日/ASA_F_2_0_01





　那两人如果知道尤希尔大人和瑞穗大人遇到危险，不管天涯海角都会以最快的速度飞奔而来。





％v_ufj0379
【尤希尔】
「没叫她们」
^chara01,file5:00




％v_asa0803
【小仓朝日】
「诶？」
^face,file:朝日/ASA_F_2_0_16





％v_ufj0380
【尤希尔】
「今天难得大家一起出来玩，我希望到最后都能是我们几个一起开心度过的说」
^chara01,file4:0_





％v_min0660
【柳之濑凑】
「如果联系了那两个人，完事之后就会把我们带回公馆吧，所以我想用我们自己的力量想办法去解决」
^chara02,file4:0_,file5:03




％v_asa0804
【小仓朝日】
「怎么这样，明明遇到了危险」
^face,file:朝日/ASA_F_2_0_04





％v_ufj0381
【尤希尔】
「但是朝日不是想办法帮我们解决了吗」
^chara01,file5:04





　怎么能这样，虽说平安无事真的太好了，但这也算是紧急情况啊。





　虽然这么认为，但以我的立场也不能去斥责她们，所以只能点头表示明白。




％v_asa0805
【小仓朝日】
「但如果下次还发生同样的事，请一定要呼叫求助」
^face,file:朝日/ASA_F_2_0_01





％v_ufj0382
【尤希尔】
「在这之前，应该是朝日要多用点心，别让类似的事再发生的说」
^chara01,file4:1_,file5:00




％v_asa0806
【小仓朝日】
「是、是的。真是非常抱歉」
^face,file:朝日/ASA_F_2_0_04





　是啊，我的职责是监护。这次是看丢了瑞穗大人的我的责任。





％v_miz0192
【花之宫瑞穗】
「真是的，尤希太过分了。怪罪如此努力的朝日……我都想拿什么来答谢一下前来救我们的朝日了」
^chara03,file4:1_,file5:05





％v_miz0193
【花之宫瑞穗】
「啊，对了。如果朝日会觉得高兴的话，我想为你做些什么事。有什么想要的吗？什么都可以说哦」
^chara03,file5:04




％v_asa0807
【小仓朝日】
「诶诶？就如同刚才所说，我只是在尽自己的职责而已，并没有做出什么值得道谢的事」
^face,file:朝日/ASA_F_2_0_05












　虽然试着这么拒绝了，但瑞穗大人没有退让的打算，凑也点头支持瑞穗大人，看来是不能完全推辞掉了啊。





　话虽如此，但我在公馆内的生活并没有什么不如意的地方，现在也没有什么特别想要的东西……




％v_asa0808
【小仓朝日】
「啊，那么，就实现尤希尔大人的愿望吧，这刚好也遵从了想要一起游玩的凑大人，和说要想实现我的愿望的瑞穗大人的命令」
^face,file:朝日/ASA_F_2_0_06





％v_min0661
【柳之濑凑】
「这怎么说？」
^chara02,file5:07




％v_asa0809
【小仓朝日】
「大家一起去吃可丽饼吧」
^face,file:朝日/ASA_F_2_0_07





　凑和尤希尔大人都曾说想尝尝，借这次机会大家一起品尝，想必会成为一个美好的回忆吧。
^chara01,file4:0_,file5:14
^chara02,file5:00
^chara03,file5:07





％v_ufj0383
【尤希尔】
「嘛，你们三位都吃的话，我陪你们一下也无所谓的说。但是瑞穗，能做到边走边吃吗？」
^chara01,file4:1_,file5:04





％v_miz0194
【花之宫瑞穗】
「诶，边走边吃？这……因为没有经历过所以觉得有点害羞，如果朝日这么期望的话，那我会奉陪的」
^chara03,file5:03





％v_min0662
【柳之濑凑】
「明明没这么夸张啦……呃，瑞穗也没有边吃干炸食品边走路的经历吗？」
^chara02,file5:03





％v_miz0195
【花之宫瑞穗】
「那是在哪里卖的东西啊？」
^chara03,file5:02





^sentence,fade:cut
^chara01,file5:02
^chara02,file4:2_,file5:04
^chara03,file2:S_





　瑞穗大人好像没有在便利店购物的经历，于是详细听了听凑的说明，尤希尔大人也一边嗯嗯点着头一边听着。
^chara01,x:890,time:300
^chara02,x:390,time:300






^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー拫_廲
^message,show:false
^bg02,file:ev/ZZZ02A
^chara01,file0:none
^chara02,file0:none
^chara03,file0:none
^music01,file:none





％v_miz0196
【花之宫瑞穗】
「果、果然，一边走路一边吃东西，还是觉得有点犹豫啊……」
^music01,file:BGM13





％v_min0663
【柳之濑凑】
「不赶紧吃掉的话，冰淇淋要化掉了哦？像这样、这样！啊呜！」





％v_ufj0384
【尤希尔】
「像这种东西，不是应该从头开始优雅地吃完吗？包着的纸稍稍有点碍事就是了……嗯，很好吃啊。如果能用上新鲜水果和上等奶油的话，说不定会更加美味的说呢」





％v_min0664
【柳之濑凑】
「很抱歉打扰到你优雅的进餐，因为你从头开始小口地吃，导致鼻头沾上了生奶油哦」





％v_ufj0385
【尤希尔】
「的说！我高贵的鼻子上居然有生奶油！？」
^effect,motion:振動
^se01,file:SE135




％v_asa0810
【小仓朝日】
「现、现在就帮您擦掉。这是常有的事情，请不要在意」





％v_ufj0386
【尤希尔】
「真的是常有的事的说？不是在安慰我吧？」





％v_min0665
【柳之濑凑】
「就是在安慰你啦。换成平常的吃法的话，就不会有这种问题了。应该像我这样优雅地大口吃的哟，哦呵呵」





％v_ufj0387
【尤希尔】
「的说！？」
^effect,motion:振動





％v_miz0197
【花之宫瑞穗】
「那、那么我也下定决心吃了！小心而又大胆地吃就好了吧。我开动了！」





％v_ufj0388
【尤希尔】
「只有我一个太耻辱了的说，瑞穗也在鼻子上沾上生奶油吧」






^effect,motion:縦衝撃
^se01,file:SE107





　在瑞穗大人咬下去的瞬间，尤希尔大人自下而上打了一下她的手肘。





　瑞穗大人的脸啪地一声埋在了奶油里，她的嘴边一片雪白。尤希尔大人，太过份了。





％v_miz0198
【花之宫瑞穗】
「呜，虽然很好吃但太害羞了。真是的，尤希，不可以糟蹋粮食哦」





％v_min0666
【柳之濑凑】
「用舌头全部舔掉就好了哦！嘴边的话完全能够着」





　听到凑的发言，尤希尔大人和瑞穗大人一脸吃惊的样子盯着她。惊讶程度比听说要「边走边吃」时更甚。顺带一提，我也由于太过于惊讶，睁大眼睛看向了凑。





％v_min0667
【柳之濑凑】
「不不那是骗人的，超级骗人的，我才不会做这种事。又不是猫，用舌头舔之类的才不会做哦，讨厌。这只是玩笑话啦。用舌头把奶油舔掉这种事，你们居然会这么认真，哇哈啊啊，好好笑」
^se01,file:none





　四个人的笑声重叠在了一起。虽然只有凑的声音好像很寂寞，但混杂在热闹的喧闹中，逐渐变成了开心的笑声。





^sentence,fade:rule:500:wipe_07:$00
^bg02,file:bg/BG_wh
^bg01,file:bg/BG30b





％v_min0668
【柳之濑凑】
「啊哈哈哈，好好笑——」
^sentence,fade:rule:500:wipe_07:$00
^bg02,file:none
^face,file:柳ヶ瀬湊/MIN_F_2_0_08





％v_min0669
【柳之濑凑】
「嗯，哈……生长环境很一般，真是对不起了」
^face,file:柳ヶ瀬湊/MIN_F_2_1_09
^se01,file:SE826





　笑声再一次重叠了，这次是四个充满活力的笑声合在了一起。





　这之后玩了一整天，作为回忆的见证，我们给露娜大人买了特制巧克力香蕉草莓鲜奶油蛋奶冻口味的可丽饼作为土特产带回去。她能高兴就好了。





^message,show:false
^music01,file:none
^se01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞ー廲,rep0:bg/EC01






^sentence,fade:catch
^bg01,file:none
^bg04,file:none,rep0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
