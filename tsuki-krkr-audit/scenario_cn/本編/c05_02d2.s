@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"请别使唤我","5月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG04c","嶗彫楬ルナ乛柳ヶ瀬湊乛ユルシュール乛花之宮瑞穂"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end





\cal,AVG_SceneOnSkip=1





\end





\if,AVG_SceneOnSkip==1,\then






^include,allset

^message,show:false
^bg01,file:bg/BG04c
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:5_,file4:2_,file5:01,x:140
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:5_,file4:1_,file5:05,x:1140
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:5_,file4:1_,file5:05,x:465
^chara05,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:5_,file4:0_,file5:09,x:815
^chara07,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:00,show:false,hide:true,x:1100
^music01,file:BGM13
^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲:$4,wait:click:300,pri:990,bgcolor:$000000,autowait:true










\end





\cal,AVG_SceneOnSkip=0






























































亾v_asa1007
亂小仓朝日亃
「既然是有些重要的话要对我说，那么这次就先陪尤希尔大人了」
^face,file:朝日/ASA_F_5_0_06






亾v_ufj0439
亂尤希尔亃
「听了对你没坏处哦」
^chara03,file5:04








亾v_min0736
亂柳之濑凑亃
「唔——那我只好等明天了」
^chara04,file5:09






亾v_miz0220
亂花之宫瑞穗亃
「那和我就是在明天晚上啦」
^chara05,file5:04





亾v_lun0681
亂樱小路露娜亃
「所以说不要再打扰朝日了」
^chara01,file5:05



　从正在说教两人的露娜大人身边经过，之后跟在尤希尔大人身后，向她房间的方向走去。
^chara03,file0:none
^chara05,file5:09





^music01,file:none





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none
^chara04,file0:none
^chara05,file0:none






^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG10c
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:5_,file4:0_,file5:04,x:640,time:0












^chara01,show:true




亾v_ufj0440
亂尤希尔亃
「在那边坐下就可以了的说，今天允许你和我进行平等的对话」
^music01,file:BGM03




亾v_asa1008
亂小仓朝日亃
「是……谢谢您？」
^chara07,file5:01





　尤希尔大人像小孩子一样笑着，心情似乎很好的样子。





亾v_ufj0441
亂尤希尔亃
「朝日，我对于你[rb,立体剪裁,dyapiag]的技术有很高的评价」
^chara01,file5:00




亾v_asa1009
亂小仓朝日亃
「是，谢谢」
^chara07,file5:00





亾v_ufj0442
亂尤希尔亃
「就像是找到宝石的原石一样的心情的说，露娜好像之前也没有察觉到呢，真是粗心大意的说」
^chara01,file5:04





　怎么办呀。被认同虽然很高兴，但明明结果还没有出来，感觉有点赞美过度了。





亾v_ufj0443
亂尤希尔亃
「所以啊，朝日在露娜手下太浪费了的说。到我家来吧」
^chara01,file4:1_


亾v_asa1010
亂小仓朝日亃
「哈！？」
^effect,motion:墶徴寕,mulcolor:$FFFFFF
^chara07,file5:16
^se01,file:SE134A





亾v_ufj0444
亂尤希尔亃
「我要说的就是这个的说。在这个业界，挖角之类的手段并不是什么稀奇的事。有才能的人想拥有更好的环境是理所当然的事的啊」
^chara01,file5:00





亾v_ufj0445
亂尤希尔亃
「樱小路家的话，会支付给朝日多少薪水呢？我可以给你加倍的薪水的说，而且不会让你做佣人的工作。被我雇佣为我的版型师就可以了的说」
^chara01,file4:0_,file5:04




亾v_asa1011
亂小仓朝日亃
「诶？不、那个！？」
^chara07,file5:15




　不行啊，背叛露娜大人是做不到的，再说本来我就不是佣人。
^se01,file:none




亾v_asa1012
亂小仓朝日亃
「那、那个，因为已经有萨莎小姐陪在尤希尔大人身边了……」
^chara07,file5:04





亾v_ufj0446
亂尤希尔亃
「萨莎是照顾我日常起居的，要委托给朝日的是别的工作的说」
^chara01,file5:00




亾v_asa1013
亂小仓朝日亃
「真是对不起。难得您盛情相邀，但是我不能答应」
^chara07,file5:03





亾v_ufj0447
亂尤希尔亃
「因为不能背叛露娜的说？朝日你原本就只是憧憬她的设计吧？又不是代代服侍她家，对露娜的情义没必要那么强烈吧？」
^chara01,file4:1_,file5:01




亾v_asa1014
亂小仓朝日亃
「诶？」
^chara07,file5:01





　说起来，我的确不会为露娜大人献出今后的一生。但在尤希尔大人说出这话之前，我心里简直就像是在那么想一样。





　虽然露娜大人对我确实有照顾之恩，不过因此就奉献出自己的全部什么的也太极端了。





　比起这个，即使是一瞬间，我居然在心里真把自己当成佣人身份了，这让我非常惊讶……明明我只是装作佣人而已。





亾v_ufj0448
亂尤希尔亃
「如果觉得我做的设计比露娜更优秀的话，随时都可以来我这里哟」
^chara01,file5:00




亾v_asa1015
亂小仓朝日亃
「不、不是，毕业之后的话我想自己……」
^chara07,file5:04





亾v_ufj0449
亂尤希尔亃
「能不能帮我把文件夹从那个书架的第三层架子上拿下来？」
^chara01,file4:0_




亾v_asa1016
亂小仓朝日亃
「诶？这个……吗？」
^chara07,file5:16





　话说，刚才聊天的时候没有注意到，尤希尔大人的书架上有法语、德语、意大利语等各国的书籍，全部排在一起，还都是关于时装的。





　尤希尔大人在关于服装学习方面真是斯多葛派作风啊……（注：斯多葛派意指信奉严肃主义，严格克己的人）





　而她所说的第三层，好像有很多样子相似的书脊排在一起，这究竟是什么？




亾v_asa1017
亂小仓朝日亃
「能让我看看里面的内容吗？」
^chara07,file5:01





亾v_ufj0450
亂尤希尔亃
「可以啊」
^chara01,file5:01





　哗啦……翻了一页，马上发现了。这个是尤希尔大人画的服装设计图。
^chara01,show:false





　继续哗啦哗啦翻着，这些设计图虽然看上去不是很奇拔，但不管哪一个都充满了设计性。其中可以直接拿来做成商品的设计图也不在少数，和略带前卫的露娜大人的作品相比更容易让人接受。





　颜色搭配也恰到其处，做出来的都是高等级的设计绘图。





　之前在客厅看到尤希尔大人的作品的时候就想到了，关于色彩运用方面的能力，尤希尔大人应该在露娜大人之上。真要说的话，这说不定更接近设计和服的天才，瑞穗大人的才能呢。





　而更重要的是，这些书架上排列的文件夹的数量……看起来应该有五十册左右，因为现在我手上的这册里画有二十张服装设计图，一次推测，来日本之后的两个月便画了千张以上？





　明明从举止中完全看不出有这样的努力态度。如果真的能用那么短时间做出这种级别的设计，那么这个人果然是个天才。当然我是连比都没法比的。





　可能是我看服装设计图看入迷的表情让她很高兴吧，尤希尔大人也露出了优雅的微笑。





亾v_ufj0451
亂尤希尔亃
「我的提议也不错吧？」
^chara01,file5:08,show:true




亾v_asa1018
亂小仓朝日亃
「啊，不……那个」
^chara07,file5:04





亾v_ufj0452
亂尤希尔亃
「不是现在马上就要你做决定。好好考虑下，在这之后回答也没有关系」
^chara01,file5:04





　明明刚开始就可以干脆地拒绝，第二次被她邀请居然不能马上回绝掉了。





　才能这种东西真是可怕，一旦被其所魅惑，人的理性马上就会很简单地崩溃掉。我不断地摇着头。





亾v_ufj0453
亂尤希尔亃
「哦——呵呵呵呵呵！真是不错啊，那个反应！一想到朝日是被我的设计迷住，心情就觉得非常舒畅的说啊！」
^chara01,file4:1_





亾v_ufj0454
亂尤希尔亃
「一想到还能夺走露娜的东西，就更加想要朝日了啊。感觉要对朝日产生执着了的说，等着你令人满意的回复哦」
^chara01,file2:M_,file5:00





　尤希尔大人一边向我呼出微热的气息，一边用手抚摸着我的脸颊。




　呜，对不起露娜大人，一瞬间居然心动的我，真是何等不纯洁啊。
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:5_,file4:2_,file5:08,show:false,x:390,time:0








^music01,file:none
^se01,file:SE231






亾v_lun0682
亂樱小路露娜亃
「是谁在迷惑谁啊，你这个坏希尔」
^chara02,show:true

^sentence,fade:cut
^chara01,file5:07



亾v_ufj0455
亂尤希尔亃
「的说！？」
^chara01,motion:傉傞傉傞,speed:200











亾v_lun0683
亂樱小路露娜亃
「不要诱拐人家的女仆，你是婊子吗，真是个轻浮的女人。轻浮希尔、卖身希尔、发春希尔」
^chara02,file5:05
^music01,file:BGM23
^se01,file:none





亾v_ufj0456
亂尤希尔亃
「为、为什么知道我在劝诱朝日的说？」
^chara01,file5:05





亾v_lun0684
亂樱小路露娜亃
「是你刚才在大声地哦呵呵呵笑着，然后叫着心情很爽的吧。好了回去吧，朝日，让你和尤希独处的我真是笨蛋」
^chara02,file2:M_,file4:0_,file5:08

^sentence,wait:click:200
^chara01,x:840,time:200
^chara02,x:440,time:100

^chara02,pri:570,time:0

^sentence,wait:click:200
^chara01,x:640,time:200
^chara02,x:390,time:100

亾v_ufj0457
亂尤希尔亃
「朝日，我等你令人满意的回答哦」
^chara01,file4:0_,file5:04

^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none
^chara02,file0:none





^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG06c





　听到最后抛给我的这句话，我摇了摇头，然后低头告辞。我的礼还没行完，就被露娜大人拽着手拖到了走廊上。





亾v_asa1019
亂小仓朝日亃
「哈，吓了一跳。打扰到露娜大人真是对不起……露娜大人？」
^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:5_,file4:2_,file5:08,show:false,x:640,time:0





亾v_lun0685
亂樱小路露娜亃
「你，没有被迷惑住吧？」
^chara02,show:true




亾v_asa1020
亂小仓朝日亃
「啊？」
^chara07,file5:16





亾v_lun0686
亂樱小路露娜亃
「你可不要听尤希的话哟？你是我的东西，我可没有把你让给她的打算」
^chara02,file5:01




亾v_asa1021
亂小仓朝日亃
「啊，是」
^chara07,file5:01





亾v_lun0687
亂樱小路露娜亃
「真是的，居然对我家的佣人出手……丝毫不能疏忽大意啊」
^chara02,file5:02





　啊，果然不是「朝日」，而是重要的「我家的佣人」啊。虽然这是理所当然的事情。





　但是被人所守护，被人所需要，这让我很高兴啊……





　等等，我可不是佣人，不能这样想啊。





亾v_lun0688
亂樱小路露娜亃
「因为朝日是我听话的佣人啊」
^chara02,file5:01




亾v_asa1022
亂小仓朝日亃
「是，您说得对露娜大人」
^chara07,file5:06





　明明不能去赞同附和，却不得不给予回应，这种悲剧……呜呜，必须要注意不能被影响了啊。






^message,show:false
^music01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞乕廲,show:false,pri:900,rep0:bg/EC02






^include,僔儍僢僞乕僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞乕僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
