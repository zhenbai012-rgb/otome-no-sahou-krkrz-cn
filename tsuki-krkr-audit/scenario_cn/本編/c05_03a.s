@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"桃花期","5月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG16a","嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂／名波七愛"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset



























































^bg01,file:bg/BG_bl
^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲










％v_asa1023
【小仓朝日】
「嗯……皱褶……皱褶……前后身的形状要保持不住了……啪嗒啪嗒……」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:0_,file4:0_,file5:03,show:false












％v_min0737
【柳之濑凑】
「朝日，朝——日——」
^message,fontsize:8:8
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:05,show:false



％v_asa1024
【小仓朝日】
「呜呜，胸口位置的线偏了……轮廓怎么都做不好看……瑞穗大人的胸部……太大了……」
^message,fontsize:24:24
^chara07,file5:13











％v_min0738
【柳之濑凑】
「朝日！不行了。七爱，没办法了，你来悄悄地叫醒他吧」
^message,fontsize:8:8
^chara01,file4:2_,file5:03




％v_nan0094
【名波七爱】
「凑大小姐直接下令了，说我刺下去也可以……再见了小仓小姐，我会在每次看到这根刺向你的自动铅笔时，回忆起你来的……请安心上路吧」
^message,fontsize:4:4
^chara02,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:08,show:false











％v_min0739
【柳之濑凑】
「啊！哎呀，七爱不行――！」
^message,fontsize:8:8
^chara01,file5:05








^effect,motion:僼儔僢僔儏揰柵
^se01,file:SE135




％v_asa1025
【小仓朝日】
「疼！？」
^message,fontsize:36:36
^chara07,file5:17





【全校学生】
「…………」
^message,fontsize:24:24





^bg01,file:bg/BG16a,x:960
^se01,file:none




　在聚集了全年级学生的课堂上，我禁不住叫了出来，大厅内的所有人都把视线朝向了发出声音的地方。
^music01,file:BGM50





　然后我马上察觉到自己刚在打瞌睡。











％v_asa1026
【小仓朝日】
「真、真是万分抱歉……伸懒腰的时候抽筋了」
^chara07,file5:12





　无奈只能找个理由撒了个谎。上课时坐着还会感觉到疼的原因，除此之外只能想到「裂痔」了。比起屁股上的事故，我想肌肉抽筋还算好的。





　因为还在上课，大家的兴趣马上又回到了黑板上，课程又接着开始了。





　啊啊不好，居然打瞌睡了……






^chara01,show:true,x:$c_left
^chara02,file5:02,show:true,x:$c_right





％v_min0740
【柳之濑凑】
「我说七爱！用自动铅笔刺人，太过分了啊！」





％v_nan0095
【名波七爱】
「但是凑大小姐……再那样睡下去，被发现的时候小仓小姐会变成樱小路家的耻辱……放眼望过去，所有女仆里在打瞌睡的也只有小仓小姐一个人……」




％v_asa1027
【小仓朝日】
「你，你说的是。非常感谢七爱小姐把我叫起来，今后我会注意的」
^chara07,file5:04





　还有悲鸣声不注意一下的话……再怎么说当时睡着了没意识，那样也会暴露我是男性的。




％v_asa1028
【小仓朝日】
「让你们看到我的丑态了……做了有辱樱小路家名誉的事情，真是非常对不起」
^chara07,file5:13













％v_lun0689
【樱小路露娜】
「我可不在意你成为樱小路家耻辱什么的。因为最近朝日全部言行举止都完美过头了，一点都没让我看到不像样的地方。没捉弄的机会真是无聊」
^face,file:ルナ/LUN_F_0_0_00



％v_asa1029
【小仓朝日】
「不、不，我不会再打瞌睡了。身为露娜大人的仆从，居然做出了打瞌睡这种不得了的事」
^chara01,file5:03
^chara07,file5:09





％v_lun0690
【樱小路露娜】
「真的吗？果真如此的话，下次再打瞌睡的话，你就在这桌子下面把裙子卷到极限的位置吧」
^face,file:ルナ/LUN_F_0_2_09




％v_asa1030
【小仓朝日】
「我明白了」
^chara07,file5:01

^sentence,fade:cut
^chara01,file4:0_,file5:05


％v_min0741
【柳之濑凑】
「不用明白也可以啊！真是的，为什么露娜要提出这种像怪蜀黍一样的要求！？」
^chara01,motion:傉傞傉傞,speed:200





％v_lun0691
【樱小路露娜】
「那除了这个怪蜀黍般的点子，你给我想个其它的让朝日困扰的方法啊。不然就没办法当成是对打瞌睡的惩罚了」
^face,file:ルナ/LUN_F_0_2_02






％v_min0742
【柳之濑凑】
「唔……嗯，不能打人、在这里也没办法让朝日吃难吃的或者辣的东西……倒立啦在台阶上做兔子跳啦，现在也不可能……」
^chara01,file4:2_,file5:03





　凑陷入了沉思中。完全没有想要阻止露娜大人惩罚我的意思呢。






　不过，只要我不再打瞌睡就行了。再说，本来作为佣人，在上课时打瞌睡就是一件非常不好的事。





　唔，但是今天的时装历史课已经在以前的家庭教育中听过很多次了……老是听已经教过的东西有点……呜呜呜。



　不行了……睡了就等于有辱露娜大人……然后还会有怪蜀黍式的惩罚……唔嗯，现在还是露娜大人的名誉更加重要……可是……
^chara01,file0:none
^chara02,file0:none











　唔唔，露娜大人……怪蜀黍……我……啊啊不行了……露娜大人和怪蜀黍的脸在我的脑海里开始模糊了……
^bg03,file:bg/BG_bl,alpha:$80



　我最重要的……蜀黍……露娜蜀黍……
^bg03,time:500,alpha:$FF
^music01,file:none











％v_lun0692
【樱小路露娜】
「呵呵，又在打瞌睡了，好可爱的睡脸。嗯，看我戳你的脸」
^message,fontsize:18:18
^face,file:ルナ/LUN_F_0_0_04
^se01,file:SE103




％v_miz0221
【花之宫瑞穗】
「戳脸颊什么的，真有好朋友的感觉啊。我也要戳脸颊，嘿」
^face,file:花之宮瑞穂/MIZ_F_0_0_04
^se01,file:SE103




％v_min0743
【柳之濑凑】
「啊！真、真、真狡猾，这样的话我也要戳……嘿」
^face,file:柳ヶ瀬湊/MIN_F_0_2_09
^se01,file:SE103












％v_nan0096
【名波七爱】
「啊，不好……被其他的学生关注了……快起来小仓小姐……『因为是徒然，才是七爱应该做的』。阿弥陀佛（注：这句话的原文出自三岛由纪夫的《金阁寺》）」
^message,fontsize:6:6








^effect,motion:僼儔僢僔儏揰柵
^se01,file:SE135




％v_asa1031
【小仓朝日】
「疼！？」
^message,fontsize:36:36
^chara07,file5:17






^sentence,fade:overlap:500
^message,fontsize:24:24
^bg03,file:none
^chara02,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:02
^chara03,file0:ルナ/,file1:LUN_,file2:S_,file3:0_,file4:0_,file5:04,x:390
^music01,file:BGM50











　火燎似的疼痛在皮肤上游走，将自动铅笔点在对方的胳膊上，用大拇指轻弹一下稍微露出头的笔芯……虽然手法很古典，但是却相当疼。




％v_asa1032
【小仓朝日】
「灰、灰常对八起……」
^chara07,file5:14





％v_lun0693
【樱小路露娜】
「看起来很困啊。但是惩罚就是惩罚，给我卷裙子」
^chara03,file5:09



％v_asa1033
【小仓朝日】
「是……这样就可以了吗」
^chara07,file5:13
^se01,file:SE207

^sentence,fade:cut
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:0_,file5:05,x:640,pri:535,time:0



％v_min0744
【柳之濑凑】
「呜啊啊啊啊！朝日的、朝日漂亮的腿和卷裙子时娇艳的动作，总觉得好讨厌啊啊啊！」
^chara01,motion:傇傞傇傞塱媣,speed:200

^chara01,motion:0
^se01,file:SE315,loop:3

　凑用头往桌子上咚咚咚地撞了三次，为了不发出声响，所以控制了速度。
^chara01,motion:僕儍儞僾傾僂僩



^message,show:false
^music01,file:none
^se01,file:none










^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー拫_廲
^bg01,file:bg/BG14a,x:640,time:0
^chara01,file0:none
^chara02,file0:ユルシュール/,file1:UFJ_,file4:1_,file5:06,show:true,x:$c_right,time:0
^chara03,file4:2_,file5:01,show:true,x:$c_left,time:0




％v_ufj0458
【尤希尔】
「啊啊，可怜的朝日。重要的身体被粗暴对待……如果是我的话，打瞌睡这种程度的事一定会原谅的。话说那种程度就生气，真是没有同情心的主人的说啊」
^music01,file:BGM03





％v_lun0694
【樱小路露娜】
「我也从一开始就没有生气。我知道朝日为了努力在短时间内做完衣服，每天都努力到很晚」





％v_lun0695
【樱小路露娜】
「但是惩罚就是惩罚。只是身为主人，要赏罚分明地行事而已，这也是为了她本人好」
^chara03,file4:0_





％v_ufj0459
【尤希尔】
「朝日，比起那种过分的主人，到我这儿来对你才更好的哦。我会像对待家中玫瑰园里盛开的玫瑰那样好好疼爱你哟」
^chara02,file5:04





　自从我的立体剪裁能力被认可以来，尤希尔大人日复一日地猛烈邀请着我。





　在纸样技术被认可之前，明明只是把我当成一个稍微有点烦人的女仆来对待，总是说「烦人」「别来打扰我」之类的话。但现在和我打招呼时的声音，简直像是追求自己的恋人的意大利人一样热情。





　说真的，在看到尤希尔大人画的服装设计图时，也有过和这个人一起做衣服的想法，也有过被拥有高才能的人劝诱也不坏之类的感觉，但是我不可以背叛露娜大人。





％v_ufj0460
【尤希尔】
「朝日，到今天早上为止你的制作过程我都看在眼里了。才三天时间就能把那个幼稚自大的设计做成这种程度的实物，这是货真价实的才能的说啊。在那件衣服完成后也没关系，到我家来厚脸皮」
^chara02,file4:0_,file5:00





％v_lun0696
【樱小路露娜】
「我说过多少遍了，不是「厚脸皮（あばずれ）」而是「请务必（あそばせ）」吧。话说尤希，不管怎么说，在我面前光明正大地拉拢我的女仆，太没有道德了吧。我差不多快要生气了，给我适可而止吧」
^chara03,file4:2_,file5:05





％v_ufj0461
【尤希尔】
「如果露娜能好好对待朝日的话，我也就不会做这种事了。这副在将来会对我会很重要的躯体，受到了超出必要程度的惩罚而受伤，我只是因此感到非常心痛的说」
^chara02,file5:04







^effect,motion:墶徴寕
^chara02,file2:L_,file4:1_,file5:00,x:1140





　尤希尔大人一边装作很悲伤的样子，一边突然抱住了我的胳膊。这真是相当热烈的示好啊。




％v_asa1034
【小仓朝日】
「那、那个，尤希尔大人。虽然大家都是女生，不过还是感觉有点害羞啊」
^chara07,file5:05





％v_ufj0462
【尤希尔】
「才不要的说，我不会放手的。无论是从比喻意义上，还是实际肉体的意义上，这都是我最重要的、最重要的右臂的说啊」
^chara02,file5:09





％v_lun0697
【樱小路露娜】
「尤希，要是因你那沉重的肉体挂在那里，导致朝日不能工作的话，你打算怎么负责啊。纸样还没有完成，想要打扰朝日的话，至少等你比我更轻了再说」
^chara03,file4:2_,file5:08





％v_ufj0463
【尤希尔】
「你说的跟我好像很胖似的啊。这样的话，跟在蔑视瑞穗是一样的意思的哦？是不是啊？」
^chara02,file5:02





％v_miz0222
【花之宫瑞穗】
「尤希？差不多也不要再把我当成胖子看了吧？」
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:0_,file4:0_,file5:03




　啊啊，要是再说这种话，萨莎小姐和北斗小姐两人就又要到校舍后面解决问题了。虽然听说因为这样的对决很有意思，所以也有学生很期待两人的决斗就是了。
^chara03,x:240,time:300
^se01,file:SE049





％v_miz0223
【花之宫瑞穗】
「话说回来……朋友被别人认可，连我在旁边看着也觉得很开心。朝日，恭喜你」
^chara04,file5:00




％v_asa1035
【小仓朝日】
「不，现在还说不上完成了什么东西。而且要真有这方面才能的话，我想要继续提高自己的技术，更好地为露娜大人服务」
^chara07,file5:00





％v_ufj0464
【尤希尔】
「为尤希尔大人服务也可以哦。啊啊，这种一心一意的态度也让我觉得很有好感的说。如果为我工作的话，应该也会一心一意地只想着我吧」
^chara02,file5:04





％v_lun0698
【樱小路露娜】
「闭嘴。这个世纪都不会出现朝日为尤希工作的未来。然后，你也差不多该从我家女仆身边离开了吧」
^chara03,file5:05


　伴随着两人的争吵，我们回到了教室。尤希尔大人带着满足的微笑放开了我。
^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG13a
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^se01,file:none











％v_min0745
【柳之濑凑】
「呜呜呜，设计能力，真想要设计能力啊……还有像瑞穗那样宽阔的心胸也好想要啊……」
^chara01,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:0_,file4:2_,file5:06,show:true,x:$center





　虽然对于凑的好意感到很高兴，但是对不起，我已经是露娜大人的佣人了。





　然后，下一节课是我最喜欢的服装设计课，所以无论是服装制作也好，被尤希尔大人邀请的事也好，这时我都应该统统忘掉，集中精力听课。
^chara01,file0:none






^message,show:false
^music01,file:none






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞ー廲,rep0:bg/EC01






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
