@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"善良的人","3月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG03a","嶗彫楬ルナ"
\if,ResultBtnInt[0]==1\then
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
\end
\end





^include,allset

















































^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,file:bg/BG03a






^music01,file:BGM13





　哈啊。仔细想想的话，这座公馆内只有我一个男性，以后的生活必须要对各种事都多加小心了。





　不过该怎么提防从背后被人狙击，我就不太清楚了。











亾v_lun0117
亂樱小路露娜亃
「啊啊，朝日，刚才你还真敢背叛我啊。那么，被击中的屁股没事吧？」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:0_,file5:08





　露娜大人……您这是要斥责我呢，还是仅仅在担心我的身体而已呢。





亾v_lun0118
亂樱小路露娜亃
「对你的肉体攻击过头了，我正在反省，不好意思。我来给你疗伤吧，到我的房间，把屁股露出来」
^chara01,file5:01




亾v_asa0163
亂小仓朝日亃
「已经无大碍了，不劳您费心了！」
^chara04,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:10,show:false





亾v_lun0119
亂樱小路露娜亃
「嗯？『已经』？」
^chara01,file5:07




亾v_asa0164
亂小仓朝日亃
「啊，不，这个……已经不是很疼了，刚才也确认了下，没留下瘀痕」
^chara04,file5:05





　因为是类似海绵的东西，还有裙子作缓冲，应该并没有留下瘀痕。





亾v_lun0120
亂樱小路露娜亃
「是吗，没留下伤痕的话就好。安心了……不过，我觉得你好像刚刚才把瑞穗带去她的房间，是什么时候确认的？」
^chara01,file5:00




亾v_asa0165
亂小仓朝日亃
「这是那个，在走廊的转角偷偷看的」
^chara04,file5:02





亾v_lun0121
亂樱小路露娜亃
「真大胆啊？」
^chara01,file5:07





　如果再被追问的话就圆不上谎了，在露娜大人面前提起瑞穗大人的名字，朝那个方向转移话题吧。




亾v_asa0166
亂小仓朝日亃
「说起来瑞穗大人很担心我的身体啊，她真是一个温柔的人」
^chara04,file5:00





亾v_lun0122
亂樱小路露娜亃
「对吧？光看她能一直做我的朋友这件事就知道了，是个心胸宽广的人呢」
^chara01,file4:2_,file5:00





　露娜大人好像不仅知道自己是个性格刁钻的人，而且还接受了这一点，我也觉得这比因此而自卑要好多了。





亾v_lun0123
亂樱小路露娜亃
「而且瑞穗的温柔中，没有包含什么不必要的客气和顾虑呢。我很喜欢她的表里如一。不仅瑞穗如此，尤希也是……那两个人是我为数不多的朋友呢」
^chara01,file4:0_




亾v_asa0167
亂小仓朝日亃
「是……不过，尤希尔大人的」
^chara04,file5:04





亾v_lun0124
亂樱小路露娜亃
「嗯？尤希怎么了，有哪里你不喜欢吗」
^chara01,file4:2_,file5:01




亾v_asa0168
亂小仓朝日亃
「没有那种事，不是这样的。只是……尤希尔大人的，那个」
^chara04,file5:15





亾v_lun0125
亂樱小路露娜亃
「真让人着急，说清楚啊。不是坏话或者造谣的话，有什么不能说的」
^chara01,file5:05




亾v_asa0169
亂小仓朝日亃
「对于露娜大人的身体，她说的有几句话，根据听者理解的不同，可能会让人感觉很受伤……所以我有些在意」
^chara04,file5:12





亾v_lun0126
亂樱小路露娜亃
「嗯？我的身体是说……」
^chara01,file4:0_,file5:07





^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile
^bg01,file:bg/BG_wh
^chara01,file0:none







^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile
^bg01,file:bg/BG03a,imgfilter:mono
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:2_,file5:00,x:240,imgfilter:mono
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:2_,file4:1_,file5:07,x:840,imgfilter:mono
^chara03,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:2_,file4:1_,file5:04,x:1140,imgfilter:mono











亾v_ufj0039
亂尤希尔亃
『是毛吗？你的毛怎么了的说？露娜对体毛的处理也是焦头烂额的说吗？真是个下流粗俗的女人啊。简直就像只日本白兔的说呢，哦呵呵呵』





亾v_ufj0041
亂尤希尔亃
『竟然说皮肤比我白，不可原谅！萨莎，现在马上给我准备画具。我要用露娜的皮肤作为画布，在她的身上画出令人作呕的仿佛外星人皮肤一样的图案！』
^chara01,file5:05
^chara02,file5:05
^chara03,file5:09






^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile
^bg01,file:bg/BG_wh,imgfilter:none
^chara01,file0:none,imgfilter:none
^chara02,file0:none,imgfilter:none
^chara03,file0:none,imgfilter:none





^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile
^bg01,file:bg/BG03a
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:2_,file4:0_,file5:00,x:$center





亾v_lun0127
亂樱小路露娜亃
「啊啊，她刚到公馆时和我拌嘴的话吗……那时我也还嘴了，而且我记得是我先提到关于肤色的话题的。可能我并没有你想象当中那么在意被别人谈及我的健康问题吧」




亾v_asa0170
亂小仓朝日亃
「可是，那个」
^chara04,file5:04





亾v_lun0128
亂樱小路露娜亃
「嘛，是吗。虽然我并不在意，但是在旁边听着的你却很在意吗。我知道了，以后不会在别人面前用自己的身体当做玩笑的话题了。我也会告诉尤希，我们家体贴的女仆很担心我」
^chara01,file5:02




亾v_asa0171
亂小仓朝日亃
「不，不用了。这样会让她觉得我这个佣人在说她做过头了」
^chara04,file5:12





亾v_lun0129
亂樱小路露娜亃
「你难道认为，尤希会讨厌你吗？她不是那种讨厌别人对她实话实说的家伙。她会明白你只是在意我的身体，是个心地善良的女仆」
^chara01,file5:00





亾v_lun0130
亂樱小路露娜亃
「其实，我很高兴朝日你这么为我着想。你这人还不错嘛」
^chara01,file2:M_,file4:2_





　她用额头碰了碰我的胳膊，是打算和我稍微开个玩笑吗，即使对方是佣人，她也毫不在意啊。





亾v_lun0131
亂樱小路露娜亃
「最开始我想，只要会做家务，什么人都无所谓，不过天上掉馅饼了啊。在这三年里，似乎除了学习以外的时间，校园生活也能过得相当愉快啊。我很期待」
^chara01,file4:0_




亾v_asa0172
亂小仓朝日亃
「是，非常感谢您，我会努力不辜负您的期望的」
^chara04,file5:00





　被露娜大人期待了，稍微有点开心。





　话说回来，不能沾沾自喜啊，别连内心都变成佣人了。啊啊必须要振作了！











亾v_lun0132
亂樱小路露娜亃
「不过，在我不知道的时候，你好像已经和尤希还有瑞穗成为朋友了，朝日也开始期待校园生活了吧？」
^chara01,file2:S_




亾v_asa0173
亂小仓朝日亃
「啊，这个当然。我迫不及待地想和各位一起上学了」
^chara04,file5:06





　身为讲师的八千代小姐会很忙，上学后大概要度过一段很艰难的时间才能适应起来吧。不过和萨莎小姐还有北斗小姐说过话之后，就知道大家都很好，所以放心了。





　现在这些人，无论数量还是性格我还都能应付。好，加油吧。





亾v_lun0133
亂樱小路露娜亃
「啊，一周之后还有一个人……加上仆人就两个人了。因为要来新的客人，你去问一下八千代把房间准备好」
^chara01,file4:2_,file5:01






^se01,file:SE811




亾v_asa0174
亂小仓朝日亃
「诶诶——！」
^chara04,file5:17





　又要变得更加忙碌了吗，想安心果然还是太早了。





^message,show:false
^music01,file:none
^se01,file:none






^sentence,fade:cut,wait:click:2000
^bg04,file:motion/僔儍僢僞乕廲,rep0:bg/EC01






^sentence,fade:catch
^bg04,file:none,rep0:none
^bg01,file:none
^chara01,file0:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
