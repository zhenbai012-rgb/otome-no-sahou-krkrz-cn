@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"感觉好像找到了","5月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG16a","嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂／山吹八千代／名波七愛"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset




























































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG16a,x:960
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:06










％v_lun0582
【樱小路露娜】
「好，今天的课程终于也结束了，等得我急死了」
^music01,file:BGM50
^se01,file:SE301




％v_asa0939
【小仓朝日】
「您真的很期待下课呢，很少见到露娜大人精神不集中的样子啊」
^face,file:朝日/ASA_F_0_0_00





％v_lun0583
【樱小路露娜】
「不是的，是太无聊了。虽然本人不否定要概论性地学习一下时尚史，但讲课的内容都是自己知道的范围的话，那就是地狱了哦。如果有想要做的事就更加如此了」
^chara01,file5:08





　嘛，老实说，我曾经学过这个部分，也觉得很无聊。
^se01,file:none





％v_lun0584
【樱小路露娜】
「如果是邀请外面的设计师或相关人员进行讲解的话，还有一点意思……」
^chara01,file5:06





％v_lun0585
【樱小路露娜】
「关于这点，朝日你们女仆很了不起呢。就连我都被催眠得犯困，你们大家连一个打盹的都没有，都笔直地坐着记着笔记」
^chara01,file5:00




％v_asa0940
【小仓朝日】
「我们是由于工作才在上课的，打盹是不允许的，更何况是在主人的面前」
^face,file:朝日/ASA_F_0_0_00





％v_lun0586
【樱小路露娜】
「话虽如此，但因为睡眠是人的三大欲求之一，所以犯困的时候还是会困吧。特别是朝日，每天都是做家务做到最晚的一个」
^chara01,file5:08




％v_asa0941
【小仓朝日】
「不，即便如此也不能打盹，无法想象在主人面前暴露自己的睡相」
^face,file:朝日/ASA_F_0_0_03





　我不曾在露娜大人的面前睡着过。虽然自己也觉得很不可思议，但我想可能是由于无意识之中的紧张感在作祟吧。





％v_lun0587
【樱小路露娜】
「虽然这份心意我很高兴，但之后说不定你就无法说出这种话了，因为，朝日的帮助是不可欠缺的」
^chara01,file5:00




％v_asa0942
【小仓朝日】
「是，我已经做好觉悟了」
^face,file:朝日/ASA_F_0_0_06





％v_lun0588
【樱小路露娜】
「谢谢。那么事不宜迟，今天就开始进入作业吧，赶紧回教室吧」
^chara01,file5:09





^sentence,fade:rule:300:wipe_01:$00
^message,show:false
^bg02,file:bg/BG_wh
^bg01,x:640,time:300
^chara01,show:false







^sentence,fade:rule:300:wipe_01:$00
^bg01,file:bg/BG13a,imgfilter:mono
^bg02,file:bg/BG14a





　到最后，学校这边给予露娜大人协助的态度似乎没有改变。





^sentence,fade:anime:500:傾僯儊ー僔儑儞/3DTile
^message,show:false
^bg02,file:bg/BG_wh













^sentence,fade:anime:500:傾僯儊ー僔儑儞/3DTile
^bg02,file:none
^chara01,file4:2_,file5:01,show:true,x:$c_left,imgfilter:mono
^chara02,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:00,x:$c_right,imgfilter:mono





　哥哥大人就如同自己所说的那样，对Quartz奖毫不关心。





　但是，他留下了「一定要把作品完成啊」的话，好像只是纯粹地想要看到樱小路露娜的服装设计图被制成成品的样子。





　据凑说，露娜大人把「用不着你说，就算是为了自己也会完成作品」这样的意思，用恭谨中略带讥讽的说法回了过去。而哥哥大人听了是怎么想的就不得而知了。
^chara01,file5:01





　所幸的是，他好像没注意到我。





　在我从教室逃跑之后，「关于樱小路露娜的女仆的话题」由于本人不在而草草结束了。我从凑的短信里，听说了这个事。





^sentence,fade:anime:500:傾僯儊ー僔儑儞/3DTile
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^chara02,show:false













^sentence,fade:anime:500:傾僯儊ー僔儑儞/3DTile
^bg01,file:bg/BG13a,imgfilter:none
^chara01,show:true,x:$center,imgfilter:none





　一回到教室，立刻就被露娜大人叫了过去。





％v_lun0589
【樱小路露娜】
「朝日。从今天起的一段时间里，放学后要腾出时间开始制作服装」




％v_asa0943
【小仓朝日】
「是」
^face,file:朝日/ASA_F_0_0_00





％v_lun0590
【樱小路露娜】
「回答得不错。那么接下来，有个事想先问一下，你迄今为止做过多少衣服？」
^chara01,file5:00




％v_asa0944
【小仓朝日】
「虽然不是很多，但我想应该有二十套左右，或者再多一些」
^face,file:朝日/ASA_F_0_0_01





％v_lun0591
【樱小路露娜】
「是吗。我一次也没有」
^chara01,file5:01




％v_asa0945
【小仓朝日】
「诶，这么多？好厉害露娜大人！」
^face,file:朝日/ASA_F_0_0_15




％v_asa0946
【小仓朝日】
「…………」
^face,file:朝日/ASA_F_0_0_15




％v_asa0947
【小仓朝日】
「哈……？」
^face,file:朝日/ASA_F_0_0_01





％v_lun0592
【樱小路露娜】
「所以说，我没有、经验。虽然在八千代的指导之下，两人三足般挑战服装制作的经历是有的，但次数也一只手就能数过来」
^chara01,file5:05





％v_lun0593
【樱小路露娜】
「不，当然我是个天才，就是那个啦。你看，虽然我也觉得，我只要多做几回的话，就能做出不输于专业人士缝制的服装」
^chara01,file4:2_,file5:02




％v_asa0948
【小仓朝日】
「露娜大人……几乎没有做过吗……」
^face,file:朝日/ASA_F_0_0_04





％v_lun0594
【樱小路露娜】
「你那眼神是什么意思，烦死了，闭嘴。才不是，缝制服装有专门的缝纫师吧。我如果有时间自己去制作服装的话，更倾向于多画些服装设计图，哪怕一张也好」
^chara01,file5:08





％v_lun0595
【樱小路露娜】
「刺绣的话因为兴趣有做过还有点心得，而亲自动手做服装的话请期待我今后的成长」
^chara01,file5:00





％v_lun0596
【樱小路露娜】
「那么，朝日，你的缝纫水平如何」
^chara01,file5:01




％v_asa0949
【小仓朝日】
「应该是一般程度吧。虽然不能说优秀出众，但如果是商店里卖的衣服的制作程度的话，您大可以期待我的表现。以10分为满分的话，自我评价能有9分」
^face,file:朝日/ASA_F_0_0_00





％v_lun0597
【樱小路露娜】
「很好。那么，虽然我也会一起做，但主导权就交给朝日你了」
^chara01,file5:00




％v_asa0950
【小仓朝日】
「啊，是……明白了」
^face,file:朝日/ASA_F_0_0_03





　交给我──





　──来缝制参加Quartz奖的作品？





　我缝制的服装将登上杂志？





　虽然设计者是露娜大人，但能与迄今为止都无缘的世界搭上关系的话，仅仅如此我也很开心。




％v_asa0951
【小仓朝日】
「谢谢您」
^face,file:朝日/ASA_F_0_0_06





％v_lun0598
【樱小路露娜】
「嗯？这值得道谢吗？总之我很期待你的表现」
^chara01,file4:0_,file5:07





　很期待你的表现。作为学生，好歹也进入这个世界多年，这是第一次有人对我说这句话。





　就像魔法一样。我能感到仅仅因为这一句话自己的脸上就泛起了红潮。虽然哥哥大人和露娜大人都说那「只不过」是第一次审查，但我依旧心跳不已。




％v_asa0952
【小仓朝日】
「我、我会努力的！我会竭尽全力的！」
^face,file:朝日/ASA_F_0_0_07





％v_lun0599
【樱小路露娜】
「是、是吗。但不要太过于逞强哦」
^chara01,file5:03



％v_asa0953
【小仓朝日】
「是！」
^effect,motion:頷き
^face,file:朝日/ASA_F_0_0_06





％v_lun0600
【樱小路露娜】
「朝日的脑袋……被肌肉给……」
^chara01,file5:08





^sentence,fade:anime:500:傾僯儊ー僔儑儞/3DTile
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false







^sentence,fade:anime:500:傾僯儊ー僔儑儞/3DTile
^bg01,file:bg/BG14a




　因此，我虽然在外表上装作一副很冷静的样子，但实际上，内心充满了不曾有过的干劲。
^chara01,x:140,time:0





　为了防止由于自己的过失而导致露娜大人落选，所以万事要小心谨慎。





　不逞强，不耍小聪明，一步一步脚踏实地来。





　好，要上了哦。







^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG13a
^chara02,file0:ユルシュール/,file1:UFJ_,file4:1_,file5:01,show:true,x:1140,imgfilter:none
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:04,x:465
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:00,x:815
^se01,file:SE307





％v_min0699
【柳之濑凑】
「哦，来了来了！你们回来的也太晚了吧，难道是刚才用纸杯装果汁开了个庆祝会吗？」





％v_lun0601
【樱小路露娜】
「嗯，凑和尤希吗？什么嘛，还在这里啊」
^chara01,file4:2_,file5:01,show:true





％v_ufj0406
【尤希尔】
「嗯，我听说从今天开始，一段时间内露娜要制作服装了，而我想要温柔地守望这幅光景」
^chara02,file5:09





％v_min0700
【柳之濑凑】
「我的话，自从进入这个学校以来还没做过服装，所以想见习一下」
^chara03,file5:00




％v_lun0602
【樱小路露娜】
「很闲吗，你们」
^chara01,file5:08
^se01,file:none











％v_ufj0407
【尤希尔】
「露娜不擅长画纸样的吧？我很想看看你究竟会画出多么丑的东西呢，哦呵呵呵！」
^chara02,file5:04









^chara01,file5:02,show:true





％v_lun0603
【樱小路露娜】
「…………」











％v_lun0604
【樱小路露娜】
「很可惜啊，我有朝日在。而且朝日也干劲满满！而且我全部交给她来做的想法也是满满满的！」
^chara01,file5:00




％v_asa0954
【小仓朝日】
「诶」
^face,file:朝日/ASA_F_0_0_16





　刚才，露娜大人说过她也要一起动手做的吧……当然能全部交给我的话也很开心。





％v_min0701
【柳之濑凑】
「要我们也帮忙吗？每天都只是见习的话也太那个了」
^chara03,file5:07





％v_lun0605
【樱小路露娜】
「虽然很感谢，但由于Quartz奖的规定，这个会被当成我的『个人作品』，就算你们来帮忙，在外界也只会报我的名字哦。这就有点对不起尤希和凑了」
^chara01,file5:01








％v_ufj0408
【尤希尔】
「尤希和凑……？哎呀，瑞穗被排除在外了的说吗？」
^chara02,file5:07,show:true





％v_miz0203
【花之宫瑞穗】
「我被露娜拜托担任模特了，可以穿比赛用的服装什么的，有点期待呢」
^chara04,file4:1_,file5:04




％v_asa0955
【小仓朝日】
「啊，是这样啊，瑞穗大小姐是在场所有人中个子最高的呢」
^face,file:朝日/ASA_F_0_0_07





％v_lun0606
【樱小路露娜】
「没错，身材方面也无可挑剔，在最初考虑人选时就想过，要拜托人的话只有瑞穗了。只是胸部太大了，这点是作为模特唯一的缺憾」
^chara01,file5:00





％v_miz0204
【花之宫瑞穗】
「怎么会，我的很一般」
^chara04,file4:0_





％v_lun0607
【樱小路露娜】
「嗯？」
^chara01,file5:08





％v_ufj0409
【尤希尔】
「从数字上看也就跟我差了2cm而已」
^chara02,file5:00




％v_lun0608
【樱小路露娜】
「嗯嗯？」
^chara01,file4:0_





％v_min0702
【柳之濑凑】
「但光从身高上来看，朝日比较高吧？而且萨莎和北斗也是高个子吧」
^chara03,file5:00








％v_lun0609
【樱小路露娜】
「说到朝日，首先她是制作服装时不可欠缺的人才」
^chara01,file5:00,show:true





％v_min0703
【柳之濑凑】
「制作服装的人就不能当模特？」
^chara03,file5:07





％v_miz0205
【花之宫瑞穗】
「虽然不是不行，但选不同的人可以省去穿衣脱衣的麻烦，更有效率」
^chara04,file5:00

^sentence,fade:cut
^chara03,file5:03

％v_min0704
【柳之濑凑】
「啊，原来如此！啊哈哈抱歉呢，你看我，完全是个外行」
^chara03,motion:桴偔
^se01,file:SE131




％v_lun0610
【樱小路露娜】
「顺带一提，说到萨莎和北斗，我认为她们要留到各自的主人的作品登上舞台时再登场才对」
^chara01,file4:2_














％v_lun0611
【樱小路露娜】
「所以瑞穗就是最适合的人选，这一个月可不要胖上去瘦下来哦，尺寸会乱掉的」
^chara01,file4:0_








％v_ufj0411
【尤希尔】
「瑞穗是胖子呢，可要注意别再胖上去了厚脸皮女人」
^chara02,file5:04,show:true






^se01,file:SE307





　萨莎小姐和北斗小姐向走廊走去。

^sentence,fade:rule:300:wipe_03:$00
^bg03,file:ev/ZZZ06A
^se01,file:SE049,loop:true


　不久，就多次听到从外面传来的剑戟交错的声音。





　这已经是日常的一部分了，我们都把它当成平常的声音，习以为常了。

^sentence,fade:rule:300:wipe_04:$00
^bg03,file:none
^chara01,file5:08





％v_lun0612
【樱小路露娜】
「话说回来，你们真的打算从现在起，每天都来看我的制作吗」
^se01,file:none





％v_ufj0412
【尤希尔】
「嗯嗯，就是这么打算的说。啊，等不及了，能赶紧暴露出你的丑态吗」
^chara02,file5:00





％v_lun0613
【樱小路露娜】
「哼，不要小瞧我的专属女仆哦？」
^chara01,file5:09





％v_lun0614
【樱小路露娜】
「开始吧朝日！可不要在尤希的面前让我丢脸！」
^chara01,file5:05





　我在这一瞬间明白了，露娜大人完全不打算自己动手了啊。






％v_ufj0413
【尤希尔】
「露娜……你，在某种意义上已经充分暴露出自己的丑态了哦……」
^chara02,file5:03





％v_ufj0414
【尤希尔】
「真是的，这好歹也是你自己的作品吧？不要全部依赖于他人，你也亲自动一下手如何的说」
^chara02,file5:06











％v_lun0615
【樱小路露娜】
「嚯……我姑且先问一句，既然你都这么说了，那么尤希你也亲自画过纸样的吧？」
^chara01,file4:2_,file5:01





％v_ufj0415
【尤希尔】
「…………」
^chara02,file5:02





　一直得意洋洋的尤希尔大人，眼神飘向窗外，沉默不语。她好像也不擅长画纸样。





％v_lun0616
【樱小路露娜】
「嘛，你都这么说了我也不得不动手了……朝日，把瑞穗的人台帮我搬过来」
^chara01,file5:00










％v_asa0956a
【小仓朝日】
「人台？诶，那个，一上来就进入立体剪裁的环节吗？」
^face,file:朝日/ASA_F_0_0_04





^sentence,fade:cut
^chara01,file5:05




　正把粗纺棉布铺开的露娜大人的身体抖了一下。而其他的小姐们则毫无反应。
^chara01,motion:傉傞傉傞,speed:200






％v_lun0617
【樱小路露娜】
「因、因为朝日说，那个……[rb,立体剪裁,dyapiag]会比较好，所以我想配合朝日的方法来制作」




％v_asa0957
【小仓朝日】
「是。我认为这个设计的话用那个方法最好。但是，在初始阶段先画纸样，制作最基础的部分，之后再慢慢加上细节，用这种方法制作会比较好吧」
^face,file:朝日/ASA_F_0_0_00

^sentence,fade:cut
^chara02,file5:04

^sentence,wait:click:200
^chara02,motion:桴偔,speed:200

％v_ufj0416
【尤希尔】
「哦呵呵呵！果然如此的吧，我也从一开始就觉得这样比较好！嗯，真的是这么想的哦！真的是这么想的！」
^chara02,motion:桴偔,speed:200

^sentence,wait:click:300
^chara02,roty:360,time:200

^sentence,wait:click:300
^chara02,roty:720,time:200

　尤希尔大人开始高兴地手舞足蹈。摆出了优雅地旋转（×3）的姿势。
^chara02,roty:1080,time:300

％v_ufj0417
【尤希尔】
「上来就碰钉子，一开始就雪上加霜呢！大快人心的说，哦呵呵呵呵！」
^chara02,file4:0_

^chara01,file5:08,pri:545

^sentence,wait:click:100
^chara01,x:640,ay:100,time:200

％v_lun0618
【樱小路露娜】
「看我把你的裙子掀起来用绷针别在外衣上」
^chara01,x:1140,ay:0,time:200
^se01,file:SE207

^sentence,fade:cut
^chara02,file5:05
^se02,file:SE149

％v_ufj0418
【尤希尔】
「你在干什么的说啊！」
^chara02,motion:傉傞傉傞,speed:200


^chara02,motion:僕儍儞僾傾僂僩
^se01,file:SE019






　内裤后面完全暴露出来的尤希尔大人，慌慌张张地想把裙子放下来。可因为无法拔出别着的绷针，就一直保持着内裤全露的样子。因为萨莎小姐不在，所以能帮忙取下来的人也没有。




％v_lun0619
【樱小路露娜】
「没想到一直信奉君子动口不动手理念的我，也会一不小心采用肉体攻击的手段啊……」
^chara01,file4:0_,file5:06
^se02,file:none





％v_lun0620
【樱小路露娜】
「嗯，能让我如此怒不可遏也是时隔许久了呢，没有比这更屈辱的了。行了，朝日你来继续做吧」
^chara01,file5:05




％v_asa0958
【小仓朝日】
「是，明白了」
^face,file:朝日/ASA_F_0_0_01


　那么，怎么办呢……作为基础的纸样是，公主裙样式的连衣裙吗。因为还不曾在学校学过，于是就决定用以前学习时记的笔记。
^chara01,show:false
^chara02,show:false
^chara03,show:false
^chara04,show:false



％v_asa0959
【小仓朝日】
「那么开始了。怎么说呢，被盯着看果然有点束手束脚」
^chara01,x:140,pri:510,time:0
^chara02,motion:僕儍儞僾僀儞,roty:0,pri:500
^face,file:朝日/ASA_F_0_0_05
^se01,file:none






％v_lun0621
【樱小路露娜】
「你看，朝日都说束手束脚了。你们，稍微回避一下如何」











％v_min0705
【柳之濑凑】
「哇，这是朝日以前用的纸样！？让我看看让我看看！呜哇好厉害，画得超仔细。像线的缝纫方法啊，批注啊，都很漂亮呢。我都看入迷了呢！」
^chara03,file2:M_,file5:04,show:true





％v_miz0206
【花之宫瑞穗】
「也让我看看。哇，朝日好厉害。你平常都是这么仔细地记笔记的吗？有人说过字如其人，朝日的字规矩而又纤细，非常漂亮呢」
^chara04,file2:M_,file5:04,show:true




％v_asa0960
【小仓朝日】
「凑大人，瑞穗大人，笔记被拿走的话我就无法画纸样了。什么都不参考就画我是做不到的」
^face,file:朝日/ASA_F_0_0_04





％v_lun0622
【樱小路露娜】
「故意的吗？故意来捣乱的吗？」
^chara01,file4:2_,file5:08,show:true





％v_miz0207
【花之宫瑞穗】
「完全没有这种打算，但因为最近找到了一家拥有闻名全国的职人的甜食店，所以想带朝日一起去」
^chara04,file4:1_





％v_lun0623
【樱小路露娜】
「给我回去」
^chara01,file4:2_,file5:05

^sentence,fade:cut
^chara03,file4:2_

^sentence,wait:click:100
^chara03,motion:桴偔,speed:300

％v_min0706
【柳之濑凑】
「啊，我也要去甜食店！那在朝日弄完之前，就在这里一边等一边决定要点些什么吧」
^chara03,motion:桴偔,speed:300



％v_lun0624
【樱小路露娜】
「给我出去」
^chara01,file4:0_



％v_ufj0419
【尤希尔】
「也差不多，该把绷针给我拿下来了吧！？」
^chara02,motion:僕儍儞僾僀儞,show:true
^se01,file:SE108





％v_lun0625
【樱小路露娜】
「闭嘴」
^chara01,file5:08

　露娜大人和其他的大小姐，开始吵吵嚷嚷地争论起放学后要怎么度过。
^chara01,show:false
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none




　但托露娜大人挡下她们的福，我能以她们的争论声为BGM进行作业了。
^chara01,x:390,time:0







^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^music01,file:none
^se01,file:none











^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG13c
^chara01,file4:2_,file5:01,show:true
^chara05,file0:山吹八千代/,file1:YAT_,file2:S_,file3:1_,file4:0_,file5:07,x:$c_right






％v_yat0177
【山吹八千代】
「露娜大人，您还留在这里吗。差不多也快到教师们回去的时间了，如果您还想留下的话，我就必须去申请加班了」
^music01,file:BGM11





　一直在全神贯注地干活忘记了时间，直到进入教室的八千代小姐的声音传来，才把我拉了出来。





％v_lun0626
【樱小路露娜】
「嗯，都这个时候了吗。话说回来山吹教师，我应该说过，在学校里请把我当做普通学生吧」
^chara01,file4:0_,file5:07





％v_yat0178
【山吹八千代】
「我觉得以现有的成员来说没问题的。怎么办？还要留在这儿继续吗？」
^chara05,file5:00





　大家的眼睛，全看向了我。的确，现在还在干活的人，只有我一个。





％v_yat0179
【山吹八千代】
「平常的话，现在已经是公馆用晚餐的时间了」
^chara05,file5:01




％v_asa0961
【小仓朝日】
「诶！」
^face,file:朝日/ASA_F_0_0_15





　吓了一跳，应该说是忘了。完全沉浸在绘制纸样当中，把樱公馆的家务全给忘了。




％v_asa0962
【小仓朝日】
「啊啊啊，非常抱歉。明明为大家准备餐点是我的职责，可是」
^face,file:朝日/ASA_F_0_0_14





％v_lun0627
【樱小路露娜】
「你在说什么啊，朝日。帮助作为主人的我制作纸样才是应该优先的事吧，家务就交给其他的女仆」
^chara01,file4:2_,file5:01





％v_lun0628
【樱小路露娜】
「其实在白天，我就联络过直子了。我跟她说过，直到这边的制作结束为止，朝日都没有时间做家务了」
^chara01,file5:00





　直子，全名锅岛直子，是仅次于八千代小姐的在樱公馆工作时间最长的人。现在是担任着类似代理女仆长一类的职位。




％v_asa0963
【小仓朝日】
「但是，那个……」
^face,file:朝日/ASA_F_0_0_04





％v_lun0629
【樱小路露娜】
「朝日？你该不会要对我说，比起制作我参加比赛的服装，更想优先去做公馆的家务这种蠢话吧？」
^chara01,file5:05





　露娜大人用严厉的眼神盯着我。根本没这回事，我不停地摇头。




％v_asa0964
【小仓朝日】
「并不是哪个优先的问题，我在想能不能做到两者兼顾」
^face,file:朝日/ASA_F_0_0_01





％v_lun0630
【樱小路露娜】
「不兼顾也没关系。从现在起，除了上课与睡觉以外，把所有的精力都集中到我的服装制作上来。你该不会告诉我做家务也能当成放松吧？」
^chara01,file5:08




％v_asa0965
【小仓朝日】
「不，如您所说」
^face,file:朝日/ASA_F_0_0_05

％v_asa0966
【小仓朝日】
「料理已经成为了我的兴趣，自己做的东西能够得到大家的赞扬，我就觉得特别满足。之后悠哉悠哉地入浴治愈疲劳，这是我的乐趣」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:0_,file4:1_,file5:07,show:false,x:1140,pri:550,time:0
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:2_,file5:07,show:false,x:140,time:0
^face,file:朝日/ASA_F_0_0_00
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:07,show:false,x:640,pri:400,time:0




^chara01,file5:07
^chara02,show:true
^chara03,show:true
^chara04,show:true
^chara05,file5:07





　除我之外，在场的所有人都瞪大了眼睛，之后立刻纷纷笑了出来。




％v_lun0631
【樱小路露娜】
「你真的很纯真呢」
^chara01,file5:00
^chara02,file5:09
^chara03,file5:04
^chara04,file5:04
^chara05,file5:04




％v_asa0967
【小仓朝日】
「是、是吗。但我只是想说出自己的真心话」
^face,file:朝日/ASA_F_0_0_04





％v_lun0632
【樱小路露娜】
「明白了，你的心情我理解了。但是，现在我想让你专心于这边的工作，虽然很抱歉，家务就克制一下吧」
^chara01,file4:0_

％v_asa0968
【小仓朝日】
「是，明白了。如果这是露娜大人的意愿的话」
^chara02,file5:00
^chara03,file5:00
^face,file:朝日/ASA_F_0_0_06
^chara04,file5:00
^chara05,file5:00




　实际上我已经准备好今晚的菜单了，现在只能把它推到一个月之后了。再见了我的炸鸡。










％v_nan0093
【名波七爱】
「切，净耍小聪明献媚」
^message,fontsize:10:10
^face,file:名波七愛/NAN_F_0_0_08




　只有名波小姐在嘀咕个不停。
^message,fontsize:24:24




％v_lun0633
【樱小路露娜】
「那么，就先到这儿了，我们回去吧」
^chara01,file5:01







％v_asa0969
【小仓朝日】
「是。但是，一个月的时间非常短，我想趁今天把能做的先做好。因为今天能够完成作为原型的纸样，所以不知能否借用一下瑞穗大人的人台呢」
^face,file:朝日/ASA_F_0_0_01





％v_miz0208
【花之宫瑞穗】
「诶，我的？难道，朝日准备之后在家中继续做？」
^chara04,file4:1_,file5:07




％v_asa0970
【小仓朝日】
「是的。我会亲自小心谨慎地带回去，明天也会记住将它带回来。不会给您添麻烦的，拜托了」
^face,file:朝日/ASA_F_0_0_00




％v_miz0209
【花之宫瑞穗】
「露娜？怎么办？」
^chara04,file5:02





％v_lun0634
【樱小路露娜】
「朝日，你的心意我很高兴，但我还没有决定把纸样交由谁做。现在只是想着要确定下来之后的方针，所以暂时交由你来做个样品出来，不用那么投入也没事」
^chara01,file4:2_





　啊……
^music01,file:none




　迄今为止，仿佛在美梦中进行着作业的我，像是被泼了一盆冷水般，被无情地拉回了现实世界。
^music01,file:BGM30





　是啊，我被寄予期待的是缝制方面，而不是被委以了像纸样制作这样的关乎作品好坏的重要职务啊。





　我连这都忘了。仅仅是因为正好在身边才被赋予了临时样品制作工作的我，居然产生了错觉，误以为正式工作也会理所当然地交由我完成。






％v_lun0635
【樱小路露娜】
「说实话，我还在头痛纸样的事。我在烦恼应该交给谁才好」
^chara01,file4:0_





　我的纸样自评采用10分制的话是10分。





　但是……关于设计，就成绩来说也是满分，但对在世界舞台上活跃的哥哥大人来说，那个成绩他完全不认可。





　露娜大人现在想要前往的地方，就是这种外面的世界。





　但是。




　但是，机会难得。虽然是由露娜大人设计的，但跟自己有关的作品可以面向世界，能在自己憧憬的舞台与别人一决胜负。
^se01,file:SE134A




　喉咙发出了吞咽的声音。
^se01,file:SE134A,loop:true





　入学第二个月，第一次诞生出了想去做某事的欲望。




％v_lun0636
【樱小路露娜】
「嗯，身为讲师的八千代无法拜托，这么一来就剩下有经验的萨莎……」
^chara01,file5:02
^se01,file:none





％v_lun0637
【樱小路露娜】
「不、不行。向尤希借佣人，有损我的自尊」
^chara01,file4:2_,file5:05





％v_ufj0420
【尤希尔】
「哼哼？无论如何都想借的话，仅限这次借给你也是可以的哦？」
^chara02,file5:04




　那——
^music01,file:none






^effect,motion:振動








％v_asa0971
【小仓朝日】
「那个！」
^message,fontsize:36:36
^face,file:朝日/ASA_F_0_0_10

　发出了比预想的还要大的声音，而且，还是接近本音的声音，我慌慌张张地捂住了嘴。
^message,fontsize:24:24
^chara01,file4:0_,file5:07
^chara02,file5:07
^chara03,file5:07
^chara04,file5:07
^chara05,file5:07



　但发出的声音不会消失。虽然心脏扑通扑通跳个不停，也只能大步迈出去了。




％v_asa0972
【小仓朝日】
「非常抱歉，不论如何，我都想回到公馆后继续作业」
^face,file:朝日/ASA_F_0_0_09
^music01,file:BGM00





　到了明天说不定就会交给别的人做了。说不定会就此失去表现自己的机会。





　机会只有现在一次，我抱着这样的觉悟想要去挑战。



％v_lun0638
【樱小路露娜】
「如同刚才所说……朝日只是先把『暂时凑合着用』的东西准备好而已，不用勉强继续做下去也行，而且明天还有课」
^chara01,file4:2_,file5:01
^chara02,file5:01
^chara03,file5:01
^chara04,file4:0_,file5:01
^chara05,file5:01





％v_asa0973
【小仓朝日】
「不，请让我做吧，就算是临时用的东西也好，就算只有一个小时我也想把工作继续推进下去」
^face,file:朝日/ASA_F_0_0_09





　用恳求的眼神全力凝视着她。拼命地拜托着，除了露娜大人，连其他人的声音我都听不到了。





　看到这样的我，露娜大人就如同孩子般，双眼闪烁着光芒……





％v_lun0639
【樱小路露娜】
「真好啊」
^chara01,file5:04

^sentence,fade:cut
^chara01,file4:0_

^sentence,wait:click:200
^chara01,x:540,time:200

^sentence,wait:click:200
^chara01,x:390,pri:545,time:200

％v_lun0640
【樱小路露娜】
「虽然我说过我很期待，但能以这个觉悟来协助，我很开心。朝日，谢谢」
^chara01,file2:M_

　露娜大人握住了我的手。虽然不知道谁的体温比较高，但那个热度仿佛汗都要渗出来似的。




　以这幅表情，露娜大人转向了瑞穗大人。那是与年轻少女相称的明亮的表情。





％v_lun0641
【樱小路露娜】
「瑞穗如果没有问题的话，我也想向你借一下人台」
^chara01,file4:2_,file5:02






％v_lun0642
【樱小路露娜】
「这边也会立刻订制按照瑞穗的尺寸做好的人台，但估计会花几天时间才能送到。在此之前，我想先借用一下现成的」





％v_miz0210
【花之宫瑞穗】
「从放学后到现在都在画纸样，朝日你回去之后还要继续吗？没有勉强自己吗？」
^chara04,file5:03





「今天就到此为止如何？」，传来了瑞穗大人善意的关心。





　但是现在，能量不断从身体内侧涌出，一点感觉不到累。比起这个，自己被露娜大人所期待，因此感受到的喜悦要强烈得多。




％v_asa0974
【小仓朝日】
「拜托了，请务必让我继续制作」
^face,file:朝日/ASA_F_0_0_09





％v_lun0643
【樱小路露娜】
「说得好。当初找你当我的佣人真是太好了」
^chara01,file5:04
^chara02,file5:00
^chara03,file5:00
^chara04,file5:00





　有了这一句话，我就觉得自己可以一直做下去。因为就连哥哥大人都认可的一流新星，在服装方面需要我。





　在这所学校，我好像找到了自己的归宿。






^message,show:false
^music01,file:none






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞ー廲,rep0:bg/EC01






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
