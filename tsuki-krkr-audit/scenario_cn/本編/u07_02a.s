@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"Alcohol·Install·Livepool","7月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG23b","ユルシュール／サーシャ"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset

































































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG23b





　把这里擦一下，就完成了。





　今天的浴室卫生也搞完了，感觉挺舒畅的。虽然不用做家务，但为了最后的洗澡，还是想先把善后工作做好。





　还不如说，如果不这样做的话，到时候做设计就会很在意。





　不过回过头来看看，虽说是简易版，可一个人打扫了如此宽敞的浴室，就连我都觉得很厉害。换衣服时我如此想到。







^sentence,fade:rule:300:wipe_08:$00
^message,show:false
^bg01,file:bg/BG_wh

^sentence,fade:rule:300:wipe_08:$00
^bg01,file:bg/BG01d









　然后回到房间画服装设计图……这周的流程本应如此。





　但是现在，后面还有一个工作。深夜一点开始，多了个例行的秘密会议。







^sentence,fade:rule:300:wipe_09:$00
^message,show:false
^bg01,file:bg/BG_wh

^sentence,fade:rule:300:wipe_09:$00
^bg01,file:bg/BG06d










^se01,file:SE227





　这个集合暗号也是惯例之一。











％v_sbj3103
【萨莎】
「利物浦」
^chara02,file0:サーシャ/,file1:SBJ_,file2:S_,file3:1_,file4:0_,file5:01,show:false
^se01,file:SE811




％v_asa3626
【小仓朝日】
「扎伊尔」
^face,file:朝日/ASA_F_5_0_01
^se01,file:SE811







^sentence,fade:rule:300:wipe_13:$00
^message,show:false
^bg01,file:bg/BG_wh
^se02,file:SE234






^sentence,fade:rule:300:wipe_13:$00
^bg01,file:bg/BG10c
^chara02,file5:04,show:true








％v_z000002
【萨莎＠朝日·萨莎】
「伊斯坦布尔！」
^face,file:朝日/ASA_F_5_0_08
^music01,file:BGM03
^se01,file:SE812




^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:1_,file5:05,x:$c_right,pri:510





％v_ufj3540
【尤希尔】
「昨天是下水道·啦啦队女孩·愚人节来着，有什么想要跟我说的话吗？」




　集合暗号每天都在变。第一天是从萨莎小姐开始，没有什么特别的疑问，所以就继续下去了。
^chara02,x:390,time:300





％v_sbj3105
【萨莎】
「别这样，只是集合暗号而已哦？要是知道每天深夜两人都在开学习会的话，她主人肯定会生气的」
^chara02,file5:05





％v_ufj3541
【尤希尔】
「深夜来访的人，除了他也不会有别人了。来，朝日，坐这边」
^chara01,file5:02,pri:570





　尤希尔大人手里拿着一沓服装设计图，是我拿的好几倍。





％v_ufj3542
【尤希尔】
「得意之作什么的，以后再说。那个，最初做的话可能不会很好，但后来做的应该就能知道为什么自己会做不好了。因为这就是所谓的不断尝试，总会成功的道理的说」
^chara01,file5:14


％v_asa3628
【小仓朝日】
「您依旧在说一些复杂的日语呢」
^face,file:朝日/ASA_F_5_0_00
^se01,file:none
^se02,file:none











％v_ufj3543
【尤希尔】
「这叫见多识广。来来，赶紧来看看。想听一下朝日的感想的说」
^chara01,file5:00




％v_asa3629
【小仓朝日】
「是」
^face,file:朝日/ASA_F_5_0_00





　尽量在一点钟前都在画服装设计图的深夜学习会，这就是我们这周的流程。








^sentence,fade:anime:300:傾僯儊ー僔儑儞/3DTile
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^chara02,show:false





^sentence,fade:anime:300:傾僯儊ー僔儑儞/3DTile
^bg01,file:bg/BG10c,imgfilter:mono





　尤希尔大人真的很努力，每天都画超过30张的服装设计图给我看，有时甚至是50张。







^sentence,fade:anime:500:傾僯儊ー僔儑儞/3DTile
^message,show:false
^bg01,file:bg/BG_wh





^sentence,fade:anime:500:傾僯儊ー僔儑儞/3DTile
^bg01,file:bg/BG04a
^chara01,file4:1_,show:true,x:$c_right,imgfilter:mono
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:01,x:$c_left,imgfilter:mono











　尽管如此，白天的生活一切照旧。明明凑还在闭门不出战斗着，尤希尔却能很好的调整过来画出这么多图纸，她确实很厉害。





　我也惊讶于她自己的步调没有出错。被露娜大人问「感觉如何？」的时候也能回答「绰绰有余的说」，其实是焦虑不安，内心明明应该充斥着各种各样的感情才对。








^sentence,fade:anime:500:傾僯儊ー僔儑儞/3DTile
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^chara03,file0:none





^sentence,fade:anime:500:傾僯儊ー僔儑儞/3DTile
^bg01,file:bg/BG10c,imgfilter:none
^chara01,file5:11,show:true,x:$center,imgfilter:none





　证据就是唯独两人相处时就老实了。因为非常担心，我看着服装设计图的时候，她经常带着一副不安的表情偷偷瞟着。




％v_asa3630
【小仓朝日】
「呃……最初绘制的设想能老老实实告诉我吗？」
^face,file:朝日/ASA_F_5_0_01





％v_ufj3544
【尤希尔】
「不可以的说！现在朝日看的这一部分是让我说点什么就能十分明白的部分的说，不用了的说。这就可以了的说，你继续往后看吧的说」
^chara01,file4:0_,file5:17





　虽然本人说那是失败之作，我不否认有太过前卫的部分。不过，貌似是个有趣的设计啊。





　同类型的设计出现了好几个。尤希尔大人看到我的表情，脸上浮现出困惑，和平时游刃有余的态度相比，气势真是想象不到的弱啊。
^chara01,file4:1_,file5:12





　总觉得挺好笑的。





％v_ufj3545
【尤希尔】
「刚刚笑我了吧，太过分了的说」
^chara01,file4:1_,file5:15




％v_asa3631
【小仓朝日】
「不是的。没觉得傻，只是觉得很可爱」
^face,file:朝日/ASA_F_5_0_00





％v_ufj3546
【尤希尔】
「真的吗！？是哪些的说？这一部分的设计图，我完全想不到哪里可爱啊」
^chara01,file4:0_,file5:04,x:$center




％v_asa3632
【小仓朝日】
「啊，不是说设计图。是说看上去很不安的尤希尔大人的脸」
^face,file:朝日/ASA_F_5_0_05





％v_ufj3547
【尤希尔】
「……」
^chara01,file5:17





　忍住。虽然准备说心里话的，但却变成了调戏，还真是抱歉。
^chara01,file4:1_,file5:12





　要是以前，就算被还嘴也不奇怪，现在只是红着脸忍耐着，似乎是因为知道了我的身份了。





　尽管拜托她要和以前一样对待我，但似乎无论怎样都很在意，感觉还真是贤淑。一定是在各种忍耐·弗洛·让梅尔。





　但是这个忍耐所露出的表情还真是很有尤希尔大人的风格……	





％v_ufj3548
【尤希尔】
「又、又笑了吧，太过分了的说」
^chara01,file5:13




％v_asa3633
【小仓朝日】
「不，这次也是在笑尤希尔大人的脸，因为脸跟憋了气一样红」
^face,file:朝日/ASA_F_5_0_00





％v_ufj3549
【尤希尔】
「……～你！」
^chara01,motion:傇傞傇傞塱媣,speed:200




　手终于微微颤抖了起来，怎么办，我明明陷入了无法脱身的状况了，这紧张感白费了啊。
^chara01,motion:0




％v_asa3634
【小仓朝日】
「但是说真的，还请像以前一样对待我」
^face,file:朝日/ASA_F_5_0_00





％v_ufj3550
【尤希尔】
「不管是以前还是现在，忍耐什么的才没有呢」
^chara01,file5:12




％v_asa3635
【小仓朝日】
「以前我觉得你说话会更直接一点」
^face,file:朝日/ASA_F_5_0_06





％v_ufj3551
【尤希尔】
「那么我就说了。希望你能更加专心地看设计图的说」
^chara01,file4:0_,file5:13




％v_asa3636
【小仓朝日】
「啊，抱歉。我在认真看」
^face,file:朝日/ASA_F_5_0_01





　原来如此。尤希尔大人现在应该很焦虑，会感到不安也是理所当然的吧，如果我再不认真起来的话。





　再次认真地看向设计图，尤希尔大人也一直认真地注视着我。
^chara01,file4:0_,file5:01





　哎呀？只有这一张的脸太长了，一定是太急于绘制和上色，甚至连脸都没注意到吗。





％v_ufj3552
【尤希尔】
「为、为什么不经意地笑了的说，表情怎么又变得奇怪了？」
^chara01,file5:03




％v_asa3637
【小仓朝日】
「是的，太长了」
^face,file:朝日/ASA_F_5_0_01

^sentence,fade:cut
^chara01,file5:07
^se01,file:SE812

％v_ufj3553
【尤希尔】
「长！我的脸，很长的说！？」
^chara01,motion:傉傞傉傞,speed:200




％v_asa3638
【小仓朝日】
「是。请看这里，只有这一张的特别长」
^face,file:朝日/ASA_F_5_0_00





％v_ufj3554
【尤希尔】
「啊，服装设计图的吗……的确，是长了，太失败了。吓了我一跳」
^chara01,file5:16




％v_asa3639
【小仓朝日】
「为啥吓到了……啊，难道说以为是在说自己的脸吗？」
^face,file:朝日/ASA_F_5_0_01





％v_ufj3555
【尤希尔】
「……！」
^chara01,file5:17




％v_asa3640
【小仓朝日】
「因为被骂了一次，这次就认真地在看服装设计图了，没有注意尤希尔大人的脸哦」
^face,file:朝日/ASA_F_5_0_06





％v_ufj3556
【尤希尔】
「真、真是的……」
^chara01,file4:1_,file5:16




％v_asa3641
【小仓朝日】
「怎么了？」
^face,file:朝日/ASA_F_5_0_04





％v_ufj3557
【尤希尔】
「就如朝日所说，才没有在忍耐呢！太过分了的说！太不好意思的说了！」
^chara01,file4:0_,file5:15












^sentence,fade:cut
^chara01,file2:M_
^se01,file:SE221,loop:true

％v_asa3642
【小仓朝日】
「疼啊疼啊。对不起，请不要拿枕头砸我，假发会掉下来的。这样就看不到服装设计图了啊」
^effect,file:effect/effect01,motion:怳摦宲懕,value1:5,value2:5
^face,file:朝日/ASA_F_5_0_05



　啊哈哈，虽然没了紧张感，但是好开心。啊，不过这个设计画得不错啊。
^effect,clear:def,$base_effrect,file:effect/effect01,motion:def
^chara01,file4:1_,file5:16
^se01,file:none







^message,show:false







^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー拫_廲
^bg01,file:bg/BG10c
^chara01,file2:S_,file4:0_,file5:01,show:true,x:$c_right
^chara02,show:true





％v_sbj3106
【萨莎】
「我拿冷饮来了」





％v_ufj3558
【尤希尔】
「谢谢。朝日也喝的吧」
^chara01,file4:0_




％v_asa3643
【小仓朝日】
「不用客气。但是，这样悠闲没关系吗，虽然说距明早还有时间」
^chara02,file5:00
^face,file:朝日/ASA_F_5_0_00





　一看时间，凌晨两点都过了。还剩点时间能再加一把劲。





　但是尤希尔大人神情自若，昨天之前的紧张感就好像是假的一样，看上去绰绰有余。





％v_ufj3559
【尤希尔】
「设计的事就到此为止了的说。我们两人已经选好了三点。如果现在开始画然后再看的话，朝日睡觉的时间就没了」
^chara01,file4:1_,file5:09




％v_asa3644
【小仓朝日】
「因为是很重要的一天，所以不用管我的睡觉时间也没事」
^face,file:朝日/ASA_F_5_0_04





％v_ufj3560
【尤希尔】
「不，我很在意。朝日是为了我而腾出时间的。再怎么说，也是为了我而把自己前进道路的决心推迟的哦？」
^chara01,file5:01




％v_asa3645
【小仓朝日】
「说……的也是，我的确觉得自己的设计不会被选上，但是——」
^face,file:朝日/ASA_F_5_0_03





　自己画的服装设计图再拿起来看看，似乎也不差。我觉得上课时交上去的话，都能获得个不错的评价。如此的我这次放弃的理由。




％v_asa3646
【小仓朝日】
「——但是，尤希尔大人的设计说不定全部都会被选中，那就完美无缺了」
^face,file:朝日/ASA_F_5_0_00






^sentence,fade:cut
^bg03,file:cutin/CUT021,x:1600





　今天看的是最后的服装设计图，说是画得不好所以放在后面了，不过我觉得应该是最有自信的。
^bg03,x:640,time:300





　见到的一瞬间，我脱口而出「就是这个」。尤希尔大人听到这句话时的羞涩笑容让人难以忘怀。
^bg03,x:-320,time:300










％v_asa3647
【小仓朝日】
「看到这个设计的瞬间，就会考虑要完成这个服装该怎么做，纸样啊布料的构思啊之类的想法接二连三涌了上来」
^face,file:朝日/ASA_F_5_0_00




％v_asa3648
【小仓朝日】
「能让制作人建立起想象力，我认为是设计做得特别好的证据」
^face,file:朝日/ASA_F_5_0_06





％v_ufj3561
【尤希尔】
「太高兴了的说。因为我和朝日一样，一看到这个设计时，头脑中就会不断涌现出布料啊装饰用的形象之类的说」
^chara01,file5:00




％v_ufj3562
【尤希尔】
「到目前为止，我是画不出想象不到的成品的设计图的。但是只有在这时，却先产生了想看一下这件服装，想穿一下这件衣服的憧憬，就像小孩子一样，用纯粹的的感觉来画的说」
^chara01,file4:0_,file5:04




％v_ufj3563
【尤希尔】
「想起初次画服装设计图的感觉了的说」
^chara01,file5:00





　理想是不能凭空变成现实的，但如果把被现实印证的理想创造出来的话，我认为那的确是成品。




％v_ufj3564
【尤希尔】
「一定是因为朝日每晚过来看我的缘故的啦」
^chara01,file5:04




％v_asa3649
【小仓朝日】
「诶？」
^face,file:朝日/ASA_F_5_0_16





％v_ufj3565
【尤希尔】
「朝日一开始称赞了我的服装设计图，感想是值得信赖的人。因为每天都在为提升我的能力而认真地给我提出建议……」
^chara01,file5:08




％v_ufj3566
【尤希尔】
「每天都很高兴，一想到想要早点给朝日看的时候，设计的灵感就源源不断涌现了出来。比起自己逼自己画的时候，感觉到脑海中那个阻碍之壁像是消失了一般，能以一份清澈透明的心情来面对桌子了」
^chara01,file5:04





％v_ufj3567
【尤希尔】
「谢谢你的说，朝日」
^chara01,file5:00




％v_asa3650
【小仓朝日】
「哪里哪里……而且，正是因为尤希尔大人的努力才——」
^face,file:朝日/ASA_F_5_0_00





　刚说到这，萨莎小姐摆出一副NONONO的手势打断了我的话。
^chara02,file5:05





％v_sbj3107
【萨莎】
「大小姐如此高兴，都想送你东西了」
^chara02,file5:00





　原来如此，有道理。对方也准备了这种时候要用日语说的话。




％v_asa3651
【小仓朝日】
「失礼了。对于你们的感激之情，我表示非常欣慰。不用谢，尤希尔大人」
^face,file:朝日/ASA_F_5_0_07





　不由得对尤希尔大人致以微笑，可以的话还是想用同样的表情面对她。
^chara01,file5:08





％v_sbj3108
【萨莎】
「矮油真讨厌，这气氛真棒」
^chara02,file5:03





　但是这短暂的微笑被人搅黄了。





％v_sbj3109
【萨莎】
「大小姐，大藏家并不比让梅尔家差。你们二人互相结合的话一定能给家族带来极大的发展吧。啊啊，多么美妙的邂逅。祝贺你们」
^chara02,file5:05





％v_ufj3568
【尤希尔】
「这种泼冷水的行为最讨厌了的说」
^chara01,file4:1_,file5:05

^sentence,wait:click:100
^chara01,motion:忋偪傚偄
^se01,file:SE068

^sentence,fade:cut
^chara02,file5:08

　萨莎小姐的脑袋挨了重重一击，看起来好疼。
^chara02,motion:傉傞傉傞,speed:200
^se02,file:SE041


％v_ufj3569
【尤希尔】
「今后也是，正因如此才考虑到毕业之后也想和朝日交往，你这种让我们相互之间变得很尴尬的玩笑还是不要开了的说」





％v_sbj3110
【萨莎】
「不，其实呢？就我来说还是希望两人能结合的，让梅尔家对于女装男子来说也是个安定的地方，这样努下力不就能实现了吗」
^chara02,file5:05

^sentence,fade:rule:300:wipe_08
^bg02,file:bg/BG_wh
^chara01,show:false
^chara02,show:false
^se02,file:SE807

^chara02,motion:僕儍儞僾傾僂僩,x:640,time:0

^chara02,file2:L_,file5:19

％v_sbj3111
【萨莎】
「多么美妙的[rb,玫瑰人生,La·Vie En·Rose]！（注：玫瑰人生，法国女歌手艾迪特·皮雅芙的同名歌曲，创作于1946年）」
^chara02,motion:僕儍儞僾僀儞,show:true

^sentence,fade:rule:300:wipe_09
^bg02,file:none
^chara01,file4:0_,show:true
^chara02,file2:S_,file5:05,x:$c_left,time:0

％v_ufj3570
【尤希尔】
「为什么我要为了萨莎的个人爱好而去决定一生的伴侣的说啊？」
^se01,file:none
^se02,file:none

％v_sbj3112
【萨莎】
「但还是认可他作为服装版型师的能力了，对吧？在你还以为他是女性的时候，不是说了好几次想要她嘛」
^chara02,file5:00

％v_ufj3571
【尤希尔】
「……嘛，这个想法到现在也没改变。不，这次在设计上也助我一臂之力，我越来越想带他去瑞士了」
^chara01,file5:00




％v_ufj3572
【尤希尔】
「但是朝日，毕业了不想在露娜那里工作吗？即使放弃了设计师的梦想，但服装版型师对于露娜说来也是必不可少的，不是吗？」
^chara01,file4:1_,file5:01




％v_asa3652
【小仓朝日】
「这个嘛……如果露娜大人需要我的话，我想将她对我的所做的一切当作报恩来回应她的心情」
^face,file:朝日/ASA_F_5_0_00




　这话明明是从自己嘴里说出来的，尤希尔却是一副闹别扭的样子，把视线移开了。刚才应该说否定的话才比较好吗。
^chara01,file5:05




％v_asa3653
【小仓朝日】
「但是，露娜大人未必能认同我的性别」
^face,file:朝日/ASA_F_5_0_03




％v_ufj3573
【尤希尔】
「啊，说的也是。一毕业就打算全部公开的说吗？」
^chara01,file5:07




％v_asa3654
【小仓朝日】
「我不知道。我想再多与露娜大人接触下，确信她能够原谅我的话就坦白。但如果不这样的话，为了不伤害她，可能就不能再以朝日的身份和她见面了」
^face,file:朝日/ASA_F_5_0_01





％v_ufj3574
【尤希尔】
「这样啊……说得也是，我也是从朝日那里获得了一定程度的信赖，才原谅了以前当朝日是女性而共同生活过的事的说」
^chara01,file5:02





％v_ufj3575
【尤希尔】
「露娜能容忍到什么程度，要取决于她自己呢」
^chara01,file5:00





　收回了闹别扭的表情，尤希尔大人点了两三下头，然后很快便露出了的明朗的表情。





％v_ufj3576
【尤希尔】
「但是朝日？我因为已经知道你的事情了，所以什么时候接受你都可以哦？就算现在为我工作也无所谓」
^chara01,file4:0_,file5:04




％v_asa3655
【小仓朝日】
「不，那个，毕业之后就不想当佣人了」
^face,file:朝日/ASA_F_5_0_05




％v_ufj3577
【尤希尔】
「哎呀，这样啊。那做我的搭档如何的说？」
^chara01,file5:00





％v_sbj3113
【萨莎】
「嫁人的话我觉得会不会太早了一点啊？尤希尔·弗洛·大藏家」
^chara02,file5:05

^sentence,fade:cut
^chara01,file4:1_,file5:15


％v_ufj3578
【尤希尔】
「不要泼冷水！」
^chara01,x:640,time:100











％v_sbj3114
【萨莎】
「要被推倒了！」
^effect,file:effect/effect01,motion:怳摦
^chara02,motion:僕儍儞僾傾僂僩,file5:08
^se01,file:SE012A





　斜视了一眼遭到枕头一击后华丽地自转一圈倒下的萨莎小姐，尤希尔大人来到了我的旁边。





％v_ufj3579
【尤希尔】
「虽然没要你现在就给我答复，但希望你在毕业前能考虑一下来欧洲的事的说」
^chara01,file2:M_,file4:0_,file5:00,x:$center
^chara02,file0:none




％v_asa3656
【小仓朝日】
「啊，是。我会考虑一下的。非常感谢您的盛情邀请」
^face,file:朝日/ASA_F_5_0_00





　她所追求的服装版型师的技术，我在这以后能发展到什么程度也不清楚，对我的评价是不是过高了……




％v_asa3657
【小仓朝日】
「但如果是事业上的搭档的话，和露娜大人在一起不好吗？」
^face,file:朝日/ASA_F_5_0_01




％v_ufj3580
【尤希尔】
「对露娜的对抗心，可是我非常重要的一个激情的说。要是没了这个，做设计的能量就会下降。所以说要时常和她保持着一定的距离的说」
^chara01,file5:04




％v_asa3658
【小仓朝日】
「啊，原来如此……尤希尔大人的感情还真是强烈呢。我被露娜大人的设计所击败，而成了没有自信的那一方了」
^face,file:朝日/ASA_F_5_0_00




　虽然也有憧憬的感情，但与此相反，我觉得她和我根本就不是一个世界的人，有自卑感。
^se01,file:none




％v_asa3659
【小仓朝日】
「但是，如果这次的设计是尤希尔大人的被选上了的话，我觉得会更加努力的」
^face,file:朝日/ASA_F_5_0_06





％v_ufj3581
【尤希尔】
「是的吗？」
^chara01,file4:1_,file5:01




％v_asa3660
【小仓朝日】
「是的。尤希尔大人让我看到了就算没有才能，只要努力也能赶上。在看到这个服装设计图的时候，让我产生了这样的期待」
^face,file:朝日/ASA_F_5_0_07




％v_asa3661
【小仓朝日】
「我也做出不亚于尤希尔大人的努力的话，觉得能更加提高自己，所以不知为何觉得有点开心了」
^face,file:朝日/ASA_F_5_0_07





％v_ufj3582
【尤希尔】
「呵呵，说得好像已经被选上了一样的说。露娜肯定能画出非常好的设计的」
^chara01,file5:00




％v_asa3662
【小仓朝日】
「不，我不想输。虽然对于露娜大人来说非常抱歉，但这次就算是为了自己，也想支援尤希尔大人的设计」
^face,file:朝日/ASA_F_5_0_00




％v_asa3663
【小仓朝日】
「当然了，我也想感受一下露娜大人的心情。从她本人那里，这一次不把她当作主人也可以，说了认真放手一搏……」
^face,file:朝日/ASA_F_5_0_01





％v_ufj3583
【尤希尔】
「太爽了的说，朝日第一次放弃露娜选择了我啊」
^chara01,file4:0_,file5:08





　在句尾小小地加上了个但是，尤希尔大人温柔地笑了。





％v_ufj3584
【尤希尔】
「这个服装设计图不仅仅是我一个人的作品，而是我和朝日两人共同创作的作品的说」
^chara01,file5:04




％v_asa3664
【小仓朝日】
「哪有。绘制和构思，都是靠尤希尔大人一个人的努力。我只是把你给我看的东西，把想到的原原本本地说出来而已」
^face,file:朝日/ASA_F_5_0_16





％v_ufj3585
【尤希尔】
「我说过了，这样的你非常重要的说。还是说讨厌和我一起的吗？」
^chara01,file4:1_,file5:00




％v_asa3665
【小仓朝日】
「不不不、不是这样，不是这么回事啦。只是，我觉得对尤希尔大人所创作出来的东西却主张有自己的影响力，这未免有些太过厚颜无耻而已」
^face,file:朝日/ASA_F_5_0_15





％v_ufj3586
【尤希尔】
「事实如此，没关系。如果觉得我画的东西很棒的话，希望你可以为自己对此做出的贡献而感到骄傲的说」
^chara01,file4:0_




％v_asa3666
【小仓朝日】
「是」
^face,file:朝日/ASA_F_5_0_06





　虽然在露娜大人做衣服的时候也想到过，能把让自己感动的东西创造出来的人，他所需要的喜悦，是一种无可替代的幸福。





％v_ufj3587
【尤希尔】
「但是，对露娜很不好意思呢。两个人一起向她挑战，还挖了她的墙角」
^chara01,file5:03




％v_asa3667
【小仓朝日】
「如果露娜大人说需要我的话，我也会去协助她的。但她不是，在设计相关的方面需要别人帮助的人」
^face,file:朝日/ASA_F_5_0_01





％v_ufj3588
【尤希尔】
「嘛，说得也是。不管是一个人还是两个人，若能看到更好的设计，她是反而会高兴的那种人的吧」
^chara01,file5:04





　露娜大人虽然也是那种不服输的人，但是对自己认同的事物还是会表示敬意的。所以说看到这个设计的话，对于为什么我要帮助尤希尔大人，应该能够理解的吧。





％v_ufj3589
【尤希尔】
「朝日，再说一次，谢谢你」
^chara01,file5:08





％v_ufj3590
【尤希尔】
「啊……感谢的时候称呼你为游星先生会比较好吗」
^chara01,file5:00




％v_asa3668
【小仓朝日】
「不，在这个公馆里时叫我朝日就可以了。还有，不用谢，尤希尔大人」
^face,file:朝日/ASA_F_5_0_07





　明明已经是为了不影响明天而该休息的时候了，但在那之后我们又互相说了一个小时这周碰到的麻烦事。








^message,show:false
^music01,file:none
^se01,file:none
^se02,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC02






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
