@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"日本的焰火很美丽（北野武电影《花火》）","8月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG01a","嶗彫楬ルナ乛ユルシュール乛サーシャ"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset


















































































^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,file:bg/BG01a

^se02,file:SE765,loop:true








　好热！
^message,show:true,fontsize:36:36

亾v_asa3811
亂小仓朝日亃
「唔唔……我自己都觉得这身打扮有点太热了……」
^message,show:true,fontsize:24:24
^face,file:朝日/ASA_F_5_0_14

　在盛夏里穿着长袖女仆装，一边擦着汗一边走着路的外国人在门外用惊讶的目光看了看我，日本人真是疯狂。



　不，只有我很热。其他的所有日本人都不会像我这样穿长袖衣服，从刚才开始还有不少行人用看怪人的目光看着我。




　各位，不是这样的！我有必须要穿长袖衣服的理由啊！
^se01,file:SE811






^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:0_,file5:00,x:$c_right
^chara02,file0:サーシャ/,file1:SBJ_,file2:S_,file3:1_,file4:0_,file5:00,x:$c_left


亾v_ufj6001
亂尤希尔亃
「哎呀，朝日，你在干什么……真是看起来相当热的打扮啊」
^chara01,file5:01
^music01,file:BGM03
^se02,file:none,vol:0,time:2000




亾v_asa3812
亂小仓朝日亃
「尤希尔大人，你好。不是这样的，这身打扮是有些原因的。请看看今天的樱公馆」
^face,file:朝日/ASA_F_5_0_13





亾v_ufj6002
亂尤希尔亃
「哎呀，有什么奇怪的地方吗？」
^chara01,file4:1_,file5:07











亾v_sbj6001
亂萨莎亃
「和平常比起来，女仆们压倒性地少啊」
^chara02,file5:02



亾v_asa3813
亂小仓朝日亃
「没错，今天休息的人很多」
^face,file:朝日/ASA_F_5_0_04
^se01,file:SE155





　日本的两大休假，新年和盂兰盆节。最近虽然有人愿意在新年的时候工作，不过只有在盂兰盆节的时候会有很多人休息。




亾v_asa3814
亂小仓朝日亃
「为了不让假期重叠，尽管八千代小姐已经十分注意公馆的女仆轮班安排了，但今天终究还是出现了只有三个人的情况」
^face,file:朝日/ASA_F_5_0_01,scalex:101,scaley:101




亾v_asa3815
亂小仓朝日亃
「八千代小姐在学校的工作无论如何都推不掉，只有今天会让女仆新人小仓朝日复活。我对露娜大人的制作也很感兴趣，所以只会在家务很忙的上午像这样帮帮忙」
^face,file:朝日/ASA_F_5_0_04




亾v_sbj6002
亂萨莎亃
「原来如此」
^chara02,file5:01




亾v_ufj6003
亂尤希尔亃
「穿长袖是怎么回事？」
^chara01,file5:01




亾v_asa3816
亂小仓朝日亃
「过于裸露的话，真身暴露的危险性会很高……」
^face,file:朝日/ASA_F_5_0_05




亾v_sbj6003
亂萨莎亃
「明智的判断」
^chara02,file5:05




亾v_ufj6004
亂尤希尔亃
「算不上是明智的判断。朝日穿泳装的时候都不会被察觉到吧？事到如今穿半袖衣服应该也不会有什么问题吧」
^chara01,file4:0_




亾v_asa3817
亂小仓朝日亃
「即使如此，还是很害怕」
^face,file:朝日/ASA_F_5_0_04





亾v_ufj6005
亂尤希尔亃
「早晚你会在这炎炎夏日里倒下的，到时被人照顾的话，不就全完了吗？」
^chara01,file5:03




亾v_asa3818
亂小仓朝日亃
「啊，的确有一番道理……」
^face,file:朝日/ASA_F_5_0_03





亾v_sbj6004
亂萨莎亃
「都是因为任性公主的错，才导致睡眠不足啊。到深夜2点都要人陪着」
^chara02,file5:06





亾v_ufj6006
亂尤希尔亃
「这、这没办法吧！昨天那些创意源源不断地浮现在我的脑海里，状态非常好，所以无论如何我都想让朝日看」
^chara01,file5:15




亾v_asa3819
亂小仓朝日亃
「啊，没错。我认为昨天尤希尔大人的创意的确非常好。特别是那幅Art·Deco风格的服装设计图，给人有种非常怀念的感觉，但是又布置着现代风，非常符合尤希尔大人的雅致气氛」
^face,file:朝日/ASA_F_5_0_07





^chara01,file5:04
^chara02,file5:00





　哇啊。





　好像很高兴……虽然尤希尔大人高兴的话我也会很高兴，但是现在在工作中，没办法一直长谈。




亾v_ufj6007
亂尤希尔亃
「这个话题再多聊些吧，朝日现在在工作中吗？」
^chara01,file5:00




亾v_asa3820
亂小仓朝日亃
「是的，真是非常抱歉，从午餐结束后到13点为止我都抽不开身」
^face,file:朝日/ASA_F_5_0_01





亾v_ufj6008
亂尤希尔亃
「在那之后呢？」
^chara01,file4:1_,file5:01




亾v_asa3821
亂小仓朝日亃
「我休息到14点，之后要去看露娜大人做衣服。真是非常抱歉，尤希尔大人」
^face,file:朝日/ASA_F_5_0_04





亾v_ufj6009
亂尤希尔亃
「嗯……那么就没办法了。萨莎，暂且回房间一次，然后到了13点再出门」
^chara01,file5:06





亾v_sbj6005
亂萨莎亃
「Oui」
^chara02,file5:05




亾v_asa3822
亂小仓朝日亃
「诶？要先回去一次吗？明明连出门的东西都准备好了……」
^face,file:朝日/ASA_F_5_0_16





亾v_ufj6010
亂尤希尔亃
「我要和朝日一起吃饭。只有一个小时的话，我这边当然也会配合。应该可以去陪我吃顿饭吧？」
^chara01,file4:0_,file5:00




亾v_asa3823
亂小仓朝日亃
「好的，因为是尤希尔大人的邀请，所以我很乐意接受。请务必让我陪您」
^face,file:朝日/ASA_F_5_0_00





亾v_ufj6011
亂尤希尔亃
「之后朝日被人责骂的话就太可怜了，所以我要去露娜那说一声。萨莎，我们走」
^chara01,file4:1_





亾v_sbj6006
亂萨莎亃
「能陪着公主的任性真是多谢了。一会见，小猫咪」
^chara02,file5:04







^chara01,file0:none
^chara02,file0:none




亾v_asa3824
亂小仓朝日亃
「小猫咪……？」
^face,file:朝日/ASA_F_5_0_04





　这句话虽然很不可思议，不过还是「任性」更加让人在意。





　调整自己的出门时间来附和我的预定，为了不添麻烦而去向露娜大人打声招呼。





　这哪里是任性。的确，如果是一个月前，尤希尔大人说不定会让我强行留出预定时间，但是到目前为止，她很为我考虑。

^sentence,fade:rule:300:wipe_07:$00
^bg01,file:bg/BG_wh

　尤希尔大人对我变得温柔了。
^sentence,fade:rule:500:wipe_07:$00
^bg01,file:bg/BG30a
^music01,file:none


　然后，变得温柔的尤希尔大人每天都会让我看到那天真无邪的笑容。
^chara01,file0:ユルシュール/,file1:UFJ_,file2:M_,file3:1_,file4:0_,file5:04,x:$center,alpha:$80





　最近，我像现在这样注意到了，她的笑容加上那原本的美丽，简直就像是天使。







^sentence,fade:anime:$timeshutter:傾僯儊乕僔儑儞/僔儍僢僞乕拫_廲
^message,show:false
^bg01,file:bg/BG27a
^chara01,file2:S_,file3:3_,file4:1_,file5:02,alpha:$FF

^music01,file:BGM51

















亾v_ufj6012
亂尤希尔亃
「没多少时间，不快点决定去哪家店的话……」




亾v_asa3825
亂小仓朝日亃
「好的，我现在就去找一家」
^face,file:朝日/ASA_F_3_0_04




亾v_ufj6013
亂尤希尔亃
「萨莎在的话，就能让她去找了……真是的，现在不是说『想要穿浴衣』什么的场合啊」
^chara01,file5:05





　萨莎小姐在要出门的时候，似乎突然说了想要穿浴衣。估计最晚会在我和尤希尔大人正好吃完饭后与我们见面。





　虽然也说了让我去帮尤希尔大人穿浴衣这种惊人的话，但我非常在意为何会如此正式地拜托我，是在期待着发生什么吗。





亾v_ufj6014
亂尤希尔亃
「啊，朝日，那家店就很不错。我们一起进去吧」
^chara01,file4:0_,file5:04




亾v_asa3826
亂小仓朝日亃
「好的，我明白了」
^face,file:朝日/ASA_F_3_0_00





　尤希尔大人面前的店铺，是以前我和凑去过的咖啡店。



^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none




^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG28a





　说是吃饭，倒不如说局面变成了吃便饭，不过我和尤希尔大人本来饭量就很小，所以这里也可以。





　虽说如此……




　在涩谷的外国人应该不是很少见才对，尽管如此，在开放式座位上优雅地用着午餐的尤希尔大人却格外显眼。
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:0_,file5:00

　首先是那洁白的肌肤衬着的金发太过于美丽，然后是那可以称得上是异常的协调姿态，会吸引别人的眼球也是没有办法的。



亾v_ufj6015
亂尤希尔亃
「啊」
^chara01,file5:07




亾v_asa3827
亂小仓朝日亃
「怎么了？」
^face,file:朝日/ASA_F_3_0_01




亾v_ufj6016
亂尤希尔亃
「因为难得出来吃饭，我应该准备好替换的衣服，让朝日你穿男装出来就好了」
^chara01,file5:01




亾v_asa3828
亂小仓朝日亃
「为什么要这样？」
^face,file:朝日/ASA_F_3_0_01





亾v_ufj6017
亂尤希尔亃
「不为什么，这就是你的自然姿态吧？」
^chara01,file5:00





　啊，真是这样。最近我自己都认为穿女装才正常，这样可不行。





亾v_ufj6018
亂尤希尔亃
「嘛，就这样吧。比起这个，我更想聊关于设计的话题」
^chara01,file4:1_




亾v_asa3829
亂小仓朝日亃
「啊，好的。虽然是这么说，但这好像只是在重复昨天所说的感想而已」
^face,file:朝日/ASA_F_3_0_00





亾v_ufj6019
亂尤希尔亃
「这样说也对。那么机会难得，就变一下话题吧，朝日你还没有要做我的版型师的打算吗？」
^chara01,file5:01




亾v_asa3830
亂小仓朝日亃
「哈啊……」
^face,file:朝日/ASA_F_3_0_04




亾v_ufj6020
亂尤希尔亃
「我这次看了露娜的服装制作，她用的纸样非常漂亮。我的作品也想要这样的技术」
^chara01,file5:00





亾v_ufj6021
亂尤希尔亃
「差不多该放弃露娜，然后和我一起去瑞士了，哦呵呵呵」
^chara01,file4:1_,file5:04





　放弃大人露娜……这肯定不行。





　但是我对尤希尔大人的设计感兴趣也是事实。





　本来露娜大人并没有限制我到毕业后还要继续为她工作，虽然我打算三年间要努力地工作，不过之后的事还没有去考虑。




亾v_asa3831
亂小仓朝日亃
「是……我也想去瑞士一次」
^face,file:朝日/ASA_F_3_0_00





亾v_ufj6022
亂尤希尔亃
「哈？」
^chara01,file5:07




亾v_asa3832
亂小仓朝日亃
「啊，不，我本来就出生在外国，对于欧洲的生活并没有什么抵触」
^face,file:朝日/ASA_F_3_0_06




亾v_asa3833
亂小仓朝日亃
「但是，这是别的意思，我只是想去一次看看……想好好地了解下养育尤希尔大人的地方是什么样的」
^face,file:朝日/ASA_F_3_0_07





亾v_ufj6023
亂尤希尔亃
「哎、哎呀，真让我高兴。我想你一定会很中意的」
^chara01,file4:0_,file5:08




亾v_asa3834
亂小仓朝日亃
「是。如果露娜大人没有认同我，但是尤希尔大人对我评价不错的话，我会试着考虑去瑞士工作」
^face,file:朝日/ASA_F_3_0_00




亾v_asa3835
亂小仓朝日亃
「当然现在我还是露娜大人的仆从，所以我不能放弃露娜大人，不过如果是关于毕业后的事，我会积极和您讨论的」
^face,file:朝日/ASA_F_3_0_00





　当然之后的两年间，为了不使自己提升技术的努力劲头懈怠下来，就必须要那么做。





　尤希尔大人能对我有不错的评价，也是因为她想要的技术就在我自己身上。现在先推辞这个邀请，要让她更需要我。





　我一边悄悄地思考着，一边把百吉饼放到嘴里。











亂尤希尔亃
「…………」
^chara01,file5:07





　嗯？




亾v_ufj6024
亂尤希尔亃
「朝日第一次……积极地考虑了我的邀请……」
^chara01,file5:18




亾v_asa3836
亂小仓朝日亃
「啊，不……不管怎么说现在都是不行的，只能按我刚才所说的来」
^face,file:朝日/ASA_F_3_0_04




亾v_ufj6025
亂尤希尔亃
「这样就够了，到现在为止，我们连讨论都没有讨论过」
^chara01,file5:04




亾v_asa3837
亂小仓朝日亃
「以前我也因为看了您的设计而心动过，倒不如说我是担心自己的技术」
^face,file:朝日/ASA_F_3_0_01





亾v_ufj6026
亂尤希尔亃
「很好，能得到这样的回答已经算是完成了第一步」
^chara01,file4:1_,file5:00





亾v_ufj6027
亂尤希尔亃
「今后我要更加麻利地劝诱……哦呵呵」
^chara01,file4:0_,file5:04




亾v_asa3838
亂小仓朝日亃
「在、在露娜大人面前请不要那么做」
^face,file:朝日/ASA_F_3_0_05







^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^chara01,file0:none
^bg01,file:bg/BG_wh



^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG27a
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:0_,file5:00,x:$c_right
^chara02,file0:サーシャ/,file1:SBJ_,file2:S_,file3:1_,file4:0_,file5:00





　之后萨莎小姐和我们汇合，然后两人为了完成今天的预定事项而外出了。今天好像是想看「BON舞」。




　但是尤希尔大人说了之后也要来我房间，所以今晚的睡觉时间又要推迟了。
^chara02,file5:04









^message,show:false
^music01,file:none
^se01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞乕廲,show:false,pri:900,rep0:bg/EC01






^include,僔儍僢僞乕僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞乕僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
