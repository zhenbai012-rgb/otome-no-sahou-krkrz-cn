@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"害羞的大小姐","9月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG10c","ユルシュール／サーシャ"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset






































































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG10c
^chara01,file0:ユルシュール/,file1:UFJ_,file2:L_,file3:3_,file4:1_,file5:04
^chara05,file0:サーシャ/,file1:SBJ_,file2:S_,file3:1_,file4:0_,file5:00,x:$c_left














％v_ufj3758
【尤希尔】
「真是太高兴了的说！」
^message,fontsize:36:36
^bg04,file:effect/廤拞慄1
^se01,file:SE152



「的说」都出来了。
^message,fontsize:24:24
^bg04,file:none





　的确非常高兴，尤希尔大人在房间里一圈一圈地转着，最后坐到了床上。



％v_ufj3759
【尤希尔】
「嘛，优秀的作品会深受好评是理所当然的吧？不过也需要一个好机会」
^chara01,file2:S_,file5:00,x:$c_right
^music01,file:BGM03




％v_ufj3760
【尤希尔】
「我现在有一种终于被认可的感觉了。就算这个评价只是班主任的个人感想，但是我的作品能从屈指可数的作业中脱颖而出就已经让我非常高兴了」
^chara01,file4:0_,file5:08



％v_asa3852
【小仓朝日】
「真是恭喜您了」
^face,file:朝日/ASA_F_5_0_07
^chara05,file5:05




％v_ufj3761
【尤希尔】
「要是这样夺冠会怎么样。在校内和菲利展上会优先展示我的作品，评价也会比露娜更胜一筹」
^chara01,file5:04



％v_asa3853
【小仓朝日】
「是的，很有可能变成这样呢」
^face,file:朝日/ASA_F_5_0_06
^chara05,file5:04





％v_ufj3762
【尤希尔】
「啊，嘛，终究只是在学校里玩玩，对外界的影响力微乎其微吧？这并不是能让我认真起来的活动」
^chara01,file5:19





　难道是她说到一半的时候害羞了吗，现在完全在遮遮掩掩。

^sentence,fade:rule:300:wipe_15:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none
^chara05,file0:none

　晚餐时，凑和瑞穗大人听到这个消息后的反应都是「好厉害」。露娜大人用一副受刺激的样子回答道「真不愧是尤希。我也一定要努力」。
^sentence,fade:rule:300:wipe_15:$00
^bg01,file:bg/BG04a,imgfilter:mono
^chara02,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:2_,file5:04,x:$left,imgfilter:mono
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:0_,file5:00,imgfilter:mono
^chara04,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:3_,file4:1_,file5:04,x:$right,imgfilter:mono

^sentence,fade:rule:300:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh,imgfilter:none
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none

^sentence,fade:rule:300:wipe_14:$00
^bg01,file:bg/BG10c
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:0_,file5:00,x:$center

％v_asa3854
【小仓朝日】
「期待那一天啊，尤希尔大人」
^message,show:true
^face,file:朝日/ASA_F_5_0_07

％v_ufj3763
【尤希尔】
「没错。虽然不知道其他的作品是什么样的，但是说白了，我这次信心十足」
^chara01,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:0_,file5:04

％v_asa3855
【小仓朝日】
「是的，作品很出色」
^face,file:朝日/ASA_F_5_0_00

％v_ufj3764
【尤希尔】
「不对，正因为作品很出色，所以原因才不是这个」
^chara01,file5:00

　尤希尔大人摇了摇头。虽然我认为那是在自谦，但事实上并非如此。




％v_ufj3765
【尤希尔】
「如果这是我自己一个人的作品，就不会那么有自信了。但是这次的作品连游星先生最初都说了是这次暑假作业里最好的作品，所以我有了自信」
^chara01,file4:1_



％v_asa3856
【小仓朝日】
「诶」
^face,file:朝日/ASA_F_5_0_34
^se01,file:SE134





　突然被叫了本名，我不由得心头一震。




％v_ufj3766
【尤希尔】
「最让我高兴的是，我的自信能真正地被表现出来，我认为这个方法非常正确，我和游星先生的实力正在互相提高着的感觉似乎涌现了出来」
^chara01,file4:0_




％v_asa3857
【小仓朝日】
「啊，是」
^face,file:朝日/ASA_F_5_0_27





　再次被叫本名时我并没有动摇，其实可能是很久没有被叫本名了，所以不知为何紧张了起来。





％v_ufj3767
【尤希尔】
「你难道不高兴吗？」
^chara01,file5:08




％v_asa3858
【小仓朝日】
「诶？」
^face,file:朝日/ASA_F_5_0_01





％v_ufj3768
【尤希尔】
「我们的作品被选中，你难道不高兴吗？」
^chara01,file4:1_,file5:01




％v_asa3859
【小仓朝日】
「不，怎么会！不用说我肯定高兴。只是我提出的意见还不足以得到『我们』这个称呼，这终归只是尤希尔大人的个人实力」
^face,file:朝日/ASA_F_5_0_15





％v_ufj3769
【尤希尔】
「我认为单凭我一人，无法创作出来」
^chara01,file5:12





　尤希尔大人稍微挪了一下坐在床上的位置，她往右侧慢慢地空了出来些地方。




％v_ufj3770
【尤希尔】
「因为和你相处了一个月，所以我认为你给了我很大的影响」
^chara01,file4:0_,file5:08




％v_asa3860
【小仓朝日】
「是，真是谢谢您，不过我也一样，和尤希尔大人一起画设计图真的非常高兴」
^face,file:朝日/ASA_F_5_0_00





％v_ufj3771
【尤希尔】
「所以请更高兴一点」
^chara01,file5:04




％v_asa3861
【小仓朝日】
「我已经很高兴了，能够获得第一名就更好了」
^face,file:朝日/ASA_F_5_0_07





％v_ufj3772
【尤希尔】
「都说到这个份上的话，那就是合伙人了」
^chara01,file5:00





　嗙的一声，尤希尔大人拍了一下自己旁边的空位。





％v_ufj3773
【尤希尔】
「我希望你能坐在这，然后说恭喜我」
^chara01,file5:10




％v_asa3862
【小仓朝日】
「好的」
^face,file:朝日/ASA_F_5_0_00





　我试着坐到尤希尔大人的旁边，床上的弹簧垫非常柔软。
^chara01,file2:M_




％v_ufj3774
【尤希尔】
「萨莎」
^chara01,file4:1_,file5:01
^se01,file:SE512





　我坐过去之后，她做的第一件事是叫了自己仆从的名字。




％v_ufj3774a
【尤希尔】
「去做些吃的东西来，要两人份的」
^chara01,file5:04





％v_sbj3133
【萨莎】
「Oui」
^face,file:サーシャ/SBJ_F_1_0_05









　等等？这样萨莎小姐不就不在了吗？
^music01,file:BGM41,time:5000
^se01,file:SE234




　注意到的时候，房间里只剩下我和尤希尔大人了。
^se01,file:SE233





％v_ufj3775
【尤希尔】
「游星先生」
^chara01,file4:0_,file5:00




％v_asa3863
【小仓朝日】
「在」
^face,file:朝日/ASA_F_5_0_01




％v_ufj3776
【尤希尔】
「我以前就想过，游星先生你明明出生在比让梅尔家族的门第更高的家族，感觉有点客气过头了」
^chara01,file4:1_,file5:03




％v_asa3864
【小仓朝日】
「不，我并不是正统血脉，其实在大藏家里并没我的归属」
^face,file:朝日/ASA_F_5_0_05




％v_asa3865
【小仓朝日】
「所以说不定，我现在的立场不一定是错的」
^face,file:朝日/ASA_F_5_0_04




％v_ufj3777
【尤希尔】
「这样的话，就把想要获得正嫡宝座的野心展示出来啊」
^chara01,file5:05




％v_asa3866
【小仓朝日】
「那可是那个哥哥啊？我不认为我敢去对抗他」
^face,file:朝日/ASA_F_5_0_05





　光想象自己和衣远哥哥互相对视的样子，感觉都会忍不住笑出来，自不量力也要有个限度啊。




％v_ufj3778
【尤希尔】
「我明白了。但是即使做不到这种程度，我也想让你在只有我们二人时稍微平等一些」
^chara01,file5:02





％v_ufj3779
【尤希尔】
「我想和你共同分享更多的喜悦」
^chara01,file5:11




％v_asa3867
【小仓朝日】
「我真的非常高兴，但是如果表现力不足的话，真是非常抱歉」
^face,file:朝日/ASA_F_5_0_00





％v_ufj3780
【尤希尔】
「你又来了……我又不是瑞穗，我希望你不要用敬语」
^chara01,file5:03




％v_asa3868
【小仓朝日】
「这个……情况紧急时，我可以在众人面前一视同仁地说话」
^face,file:朝日/ASA_F_5_0_05




％v_ufj3781
【尤希尔】
「但是你和凑之间一直都是平等相处的样子吧？」
^chara01,file4:0_





　的情，我完全想不到能够反驳这个与凑平等相处的例子。




％v_ufj3782
【尤希尔】
「如果不站在平等的立场上，我就无法明确地决定我自己到底想要做什么」
^chara01,file5:06




％v_asa3869
【小仓朝日】
「想做什么？为什么那么说？」
^face,file:朝日/ASA_F_5_0_01





％v_ufj3783
【尤希尔】
「其实是你真的要来瑞士吗，想去的话，我们之间的立场得想个办法」
^chara01,file5:01





　啊，正在劝诱我，但是我近期只有那一次想过毕业后去瑞士看看。





　现在有露娜大人在，所以绝对不行，不过最近和尤希尔大人一起搞服装创作，让我觉得非常快乐。




％v_ufj3784
【尤希尔】
「总之，现在我想对游星先生的意识改革踏出第一步」
^chara01,file5:08




％v_asa3870
【小仓朝日】
「那个方法就是不对尤希尔大人使用敬语吗？」
^face,file:朝日/ASA_F_5_0_01





％v_ufj3785
【尤希尔】
「这个是最好，不过没办法马上就做到吧？这样的说就循序渐进吧」
^chara01,file4:1_,file5:01




％v_ufj3786
【尤希尔】
「首先我希望你能叫我尤希」
^chara01,file5:00



％v_asa3871
【小仓朝日】
「诶？」
^face,file:朝日/ASA_F_5_0_16
^se01,file:SE134





　尤希。这是其他的大小姐共通称呼尤希尔大人的昵称。





％v_ufj3787
【尤希尔】
「我允许只有两个人独处的时候可以叫。我希望你能用亲密的昵称来称呼我」
^chara01,file5:03




％v_asa3872
【小仓朝日】
「该……怎么办。如此狂妄的事能被允许吗，请多加考虑……」
^face,file:朝日/ASA_F_5_0_04





％v_ufj3788
【尤希尔】
「我说过可以了。好了，快点试着叫我一次」
^chara01,file4:0_,file5:00




％v_asa3873
【小仓朝日】
「尤希」
^face,file:朝日/ASA_F_5_0_01





　叫了一次，感觉格外的亲密。这也是因为在这个世界里我们同在海外长大，昵称也存在于日常生活里吧。




％v_ufj3789
【尤希尔】
「那么我也一样。游星先生」
^chara01,file5:08




％v_asa3874
【小仓朝日】
「有什么事吗，尤希」
^face,file:朝日/ASA_F_5_0_01




％v_asa3875
【小仓朝日】
「唔。昵称和敬语混在一起有些别扭啊。的确在叫完这个叫法后会想用普通的说话方法说话」
^face,file:朝日/ASA_F_5_0_22





％v_ufj3790
【尤希尔】
「比我想象的还要立竿见影真是高兴。今后，我希望我们两人独处的时候你都这样叫我」
^chara01,file5:19




％v_asa3876
【小仓朝日】
「但是尤希你对我也是用的敬语吧？」
^face,file:朝日/ASA_F_5_0_00





％v_ufj3791
【尤希尔】
「因为这种说话方法是在让我学习日语，游星先生」
^chara01,file5:09




％v_asa3877
【小仓朝日】
「这个理由总觉得有点狡猾啊，尤希？」
^face,file:朝日/ASA_F_5_0_05





％v_ufj3792
【尤希尔】
「我认为能够变得亲密起来的话就可以自然的不使用敬语了，游星先生」
^chara01,file5:08




　尤希哧哧窃笑了起来。正如尤希的目标一样，我感觉朝日向游星的意识改革已经开始了。
^chara01,file5:14





％v_ufj3793
【尤希尔】
「说话我现在才注意到游星和尤希这两个名字很相像啊，游星先生」
^chara01,file5:00




％v_asa3878
【小仓朝日】
「是的。但是，我认为这是那种算不上什么的发现，尤希」
^face,file:朝日/ASA_F_5_0_00









^message,show:false
^music01,file:none
^se01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC02






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
