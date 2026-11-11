@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"主人和挚友","9月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG12a","花之宮瑞穂乛嶗彫楬ルナ乛ユルシュール乛柳ヶ瀬湊乛サーシャ乛名波七愛乛悪懞北斗"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,file:bg/BG12a



















































^music01,file:BGM12





　下午全是自习，把研究课题需要完善的地方在笔记里整理好，已经提交的人就可以先回家了。





^sentence,fade:rule:500:wipe_14
^bg01,file:bg/BG_wh







^sentence,fade:rule:500:wipe_14
^bg01,file:bg/BG12b





　我们交完后还没有回去，这次要确认面向12月的菲利展的进展。





^sentence,fade:rule:500:wipe_01
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:wipe_01
^bg01,file:bg/BG13b





亾v_lun0930
亂樱小路露娜亃
「虽然趁着暑假让朝日帮忙做了作业，不过果然费时间啊」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:01,x:500





亾v_miz0547
亂花之宫瑞穗亃
「我也是，到满意为止还需要些时间」
^chara02,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:0_,file5:01,x:800





亾v_min0905
亂柳之濑凑亃
「哈——我不什么都不用做吗？虽说还是做好了心理准备」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:01,x:200





亾v_ufj0542
亂尤希尔亃
「需要的时候和我们说一声不就行了吗？像我们这种大人物，还是在幕后操作比较好」
^chara04,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:00,x:1100,pri:560





亾v_lun0931
亂樱小路露娜亃
「与其说你是大人物，倒不如说你只是有大到浪费的部分吧。和瑞穗比起来算小了，半斤八两的」
^chara01,file5:03





亾v_ufj0543
亂尤希尔亃
「暴露出你的自卑咯，露娜。那种事情，在外面说有些粗俗吧？」





亾v_lun0932
亂樱小路露娜亃
「真自大啊……你才该脱落下来呢。说得有些过了吗，那么就下垂吧」
^chara01,file5:05





亾v_ufj0544
亂尤希尔亃
「虽然我也很担心那点，不过没关系的说。我听说使用东洋针灸的力量来刺激胸部的肌肉，便能够长时间地保持鼓起」











亾v_miz0548
亂花之宫瑞穗亃
「我最近肩膀酸得很厉害。是没怎么活动身体吗……有时候得拉弓呢，都有些生疏了」
^chara02,file5:03





亾v_lun0933
亂樱小路露娜亃
「去按摩下怎么样，都是女性经营的医院，瑞穗也比较方便吧」
^chara01,file5:02





亾v_miz0549
亂花之宫瑞穗亃
「嗯，可以的，我也想去呢……说起来尤希，朝日的按摩技术非常厉害吧？」





亾v_ufj0545
亂尤希尔亃
「确有其事。让露娜的女仆来按摩简直太舒服了，就像到了天国一般。哦呵呵呵」
^chara04,file5:04





亾v_sbj0091
亂萨莎亃
「朝日，居然还藏了如此有魔力的一手吗……可怕的人」
^face,file:サーシャ/SBJ_F_0_0_06





亾v_nan0142
亂名波七爱亃
「我也想帮我家大小姐按摩，所以老老实实地教我就行了」
^face,file:名波七愛/NAN_F_0_0_01





亾v_min0906
亂柳之濑凑亃
「你的好意我心领了，不过因为七爱太温柔了，所以不行哦。都说按摩是越疼越好呢」
^chara03,file5:03





亾v_nan0143
亂名波七爱亃
「温柔得适得其反了吗……七爱反省」
^face,file:名波七愛/NAN_F_0_0_02





　名波小姐美滋滋地说着，凑则避免了只有她俩的按摩而松了一口气。





亾v_lun0934
亂樱小路露娜亃
「想让朝日来按摩的话，在她有空的时候让她做就是了。我现在赢了猜拳，心情很好」
^chara01,file5:00





亾v_miz0550
亂花之宫瑞穗亃
「真的吗？谢谢你露娜，过几天就拜托你哦」
^chara02,file5:04





亾v_min0907
亂柳之濑凑亃
「那个，那时候和我们也说一声，把你俩放一起要有心理准备啊」





亾v_hok0158
亂杉村北斗亃
「只有朝日不会对大小姐做出无理的行为吧，我相信她」
^face,file:北斗/HOK_F_0_0_04












　这时候我才会特别的感到愧疚……比起按摩时引起的奇怪感觉，更明显的则是惊讶于女性那身体构造的纤细感。
^effect,file:effect/effect01,motion:廲徴寕
^se01,file:SE135





亾v_min0908
亂柳之濑凑亃
「那啥，瑞穗，猫耳护士的事情没关系吗？」
^chara03,file5:00





亾v_miz0551
亂花之宫瑞穗亃
「要是能忘记这事儿的话……该有多好啊。我明白的，我接受现实」
^chara02,file4:1_,file5:06
^se01,$stop





亾v_lun0935
亂樱小路露娜亃
「真的没关系吗？别太勉强哦」
^chara01,file5:01





　看着露娜大人说得那么事不关己，瑞穗看起来有些怨恨……这也难免呢。





　不过每组都要有猫耳女仆、护士、旗袍女、魔女的阵容，瑞穗也不会太明显。





　而且，其他班似乎也很出色，这样的活动充分调动起了大小姐们的热情，八千代小姐也会眉开眼笑吧。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_bl
^chara01,show:false
^chara02,show:false
^chara03,show:false
^chara04,show:false
^music01,file:none







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG01c
^se01,file:SE_楅拵,loop:true







^sentence,wait:click:500





　那天晚上，我按照瑞穗的要求被叫去了她的房间，给她的肩膀按摩。





^sentence,fade:rule:500:僽儔僀儞僪_墶
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:僽儔僀儞僪_墶
^bg01,file:bg/BG11c






^music01,file:BGM04
^se01,$fadeout_long,file:none





亾v_miz0552
亂花之宫瑞穗亃
「那么，就拜托了呢。等帮我按摩完了，就让我帮你按」
^chara02,file3:3_,file4:0_,file5:04,show:true,x:$center,time:0




亾v_asa1776
亂小仓朝日亃
「不、不用……我没关系的，也没有特别酸痛的地方」
^face,file:朝日/ASA_F_5_0_05





亾v_miz0553
亂花之宫瑞穗亃
「真是的……那么在意的话，我会内心不安的」
^chara02,file5:03




亾v_asa1777
亂小仓朝日亃
「对不起，您的好意我就心领了。瑞穗能够这么对我说，我就非常高兴了」
^face,file:朝日/ASA_F_5_0_00





亾v_miz0554
亂花之宫瑞穗亃
「是、是吗……其实我呢，也没有那么酸痛」
^chara02,file5:11





亾v_miz0555
亂花之宫瑞穗亃
「所以，一会就可以了。朝日也累了吧？」





　倒不如说现在精神起来了……并不是作为有好感的女性，只是作为挚友不能被触碰。





亾v_miz0556
亂花之宫瑞穗亃
「朝日……脸很红哦？难道发烧了吗？」
^chara02,file5:13





^sentence,fade:rule:500:wipe_01
^message,show:false
^bg01,file:bg/BG_wh
^chara02,show:false






^sentence,fade:rule:500:wipe_01
^bg01,file:ev/MIZ06A




亾v_asa1778
亂小仓朝日亃
「（哇……！）」





　瑞穗撩起我的头发，贴在我的额头上，仅仅碰了几秒钟后便离开了。





　我明白了……这是在量温度。本来抑制住自己的感情就很困难了……心里的堤坝，决口了。





亾v_miz0557
亂花之宫瑞穗亃
「好像……没发烧呢……」
^face,show:false




亾v_asa1779
亂小仓朝日亃
「瑞穗……」
^music01,$fadeout,vol:0





　这、这不对劲。我是女生……瑞穗也应该这么认为，不应该再继续发展下去了。





亾v_miz0558
亂花之宫瑞穗亃
「朝日的眼睛……非常漂亮。我一直都想近距离地看一看」





　以这副模样……女生之间，挚友之间。这样的两人之间，会互相亲吻吗。





　压上那柔软艳丽的嘴唇，甜蜜的感觉在全身游走……这之后，我们还能把对方当成自己的朋友吗
^music01,file:BGM41,vol:100,time:1000





　就算是女生之间……以这种心情接吻的话，那就只能是恋人了。




亾v_asa1780
亂小仓朝日亃
「瑞穗……」





亾v_miz0559
亂花之宫瑞穗亃
「等、等等……朝日……那是……」





　叫着我的名字，我能听清瑞穗咽口水的声音。而那拒绝的微妙差异，我无法区别开来。




亾v_asa1781
亂小仓朝日亃
「瑞穗……不喜欢吗？」





亾v_miz0560
亂花之宫瑞穗亃
「不是……如果是朝日的话……我……」






^message,show:false
^bg01,file:ev/MIZ06B





^sentence,wait:click:1000





　接着，瑞穗闭上了双眼。我们从来没有像这样亲密过……但是，已经无法停下了。





　我把手搭在瑞穗的肩膀上，慢慢地靠近……彼此的唇能够感到呼吸的距离。






^music01,$fadeout
^se01,file:SE227





亾v_lun0936
亂樱小路露娜亃
「瑞穗，朝日来了吗？有些事要交给她，让她快回来」





^sentence,fade:rule:500:wipe_01
^message,show:false
^bg01,file:bg/BG_wh
^se01,$stop






^sentence,fade:rule:500:wipe_01
^bg01,file:bg/BG11c







^music01,file:BGM04,vol:100,time:1000
^se01,file:SE215





亾v_miz0561
亂花之宫瑞穗亃
「唔……露、露娜？稍微等等，我现在就开门」
^effect,file:effect/effect01,motion:怳摦
^chara02,file5:17,show:true
^face,show:true











　瑞穗整理了下头发和乱掉的衣服，打开门把露娜大人迎了进来。
^se01,file:SE248





亾v_lun0937
亂樱小路露娜亃
「啊啊，找到了找到了。身为女仆，就给我待在自己的房间里。让主人来叫你看家简直不可理喻」
^chara01,file3:3_,file4:2_,file5:05,show:true,x:$c_left
^chara02,x:$c_right,time:300




亾v_asa1782
亂小仓朝日亃
「是、是……真是非常抱歉，露娜大人。以后我会注意的」
^face,file:朝日/ASA_F_5_0_13
^se01,$stop





亾v_lun0938
亂樱小路露娜亃
「朝日和瑞穗……我怎么觉得有点微妙的色情啊。话说，这种成人的气氛是闹哪样」
^chara01,file5:03












亾v_miz0562
亂花之宫瑞穗亃
「没、没什么啊。怎么会有什么奇怪的事情，我们可是挚友啊」
^effect,file:effect/effect01,motion:廲徴寕
^chara02,file4:2_,file5:19
^se01,file:SE135




亾v_asa1783
亂小仓朝日亃
「是、是的……没什么。露娜大人所想的那种事情……」
^face,file:朝日/ASA_F_5_0_17





亾v_lun0939
亂樱小路露娜亃
「啊嗯？那种说法感觉在骗我呢，那么想让我说出自己奇怪的想象吗」
^chara01,motion:忋偪傚偄,file5:05
^se01,$stop




亾v_asa1784
亂小仓朝日亃
「太太、太不合情理了那种事情！」
^face,file:朝日/ASA_F_5_0_01





亾v_miz0563
亂花之宫瑞穗亃
「露、露娜……别太欺负朝日了。我也有责任」
^chara02,file5:03





亾v_lun0940
亂樱小路露娜亃
「欺负？我哪里欺负她了，我这只是在确认女仆的操行啊」
^chara01,file5:01





亾v_lun0941
亂樱小路露娜亃
「嘛……你们要是百合的早说啊。我也得做好心理准备啊，那个，那啥，不好意思」
^chara01,file5:12





亾v_miz0564
亂花之宫瑞穗亃
「…………」
^chara02,file5:13





　露娜大人要是不来的话，搞不好我们早就亲上了……或者说，是我强迫的。





亾v_lun0942
亂樱小路露娜亃
「不过，我也不是不明白瑞穗的心情。我家的朝日，有时候就连女孩子看起来就是有些色情呢」
^chara01,file5:00




亾v_asa1785
亂小仓朝日亃
「露、露娜大人？那个也就是说，我该说些什么才好呢……」
^face,file:朝日/ASA_F_5_0_21





亾v_miz0565
亂花之宫瑞穗亃
「不能否定这一点的话……就无话可说了呢」
^chara02,file4:1_,file5:12





　连瑞穗都……和露娜大人心有灵犀地交换着眼神。真的可以说那种事情吗，在这个只有大小姐们的女生圈子里。
^chara01,file5:02





亾v_lun0943
亂樱小路露娜亃
「在我家的女仆中呢，朝日也特受欢迎啊。看着她梳起头发时的后颈就小鹿乱撞之类的，这种」
^chara01,file4:0_,file5:02




亾v_asa1786
亂小仓朝日亃
「诶……那种事情，我从来没听说过啊」
^face,file:朝日/ASA_F_5_0_16





亾v_miz0566
亂花之宫瑞穗亃
「所以，我并不是那么想的……不过……」
^chara02,file5:11





亾v_miz0567
亂花之宫瑞穗亃
「朝日能这么大受欢迎……我觉得那也挺好的」





亾v_lun0944
亂樱小路露娜亃
「呵呵……你可得注意自己的挚友别被其他的女人抢走了哦。就我所知，还是有不少的哦」
^chara01,file5:03





亾v_lun0945
亂樱小路露娜亃
「不过算了，你们都已经好到一起睡觉了嘛。我也稍微识相点……晚安」
^chara01,file5:01
^chara02,motion:傉傞傉傞,file4:2_,file5:19





亾v_miz0568
亂花之宫瑞穗亃
「不用了露娜，我的事情也就结束了。朝日，谢谢你陪我说话」
^chara02,file5:00





亾v_lun0946
亂樱小路露娜亃
「不用了吗？那，就让我把她带走吧」
^chara01,file5:00
^chara02,file4:0_




亾v_asa1787
亂小仓朝日亃
「是。我是，露娜大人的女仆」
^face,file:朝日/ASA_F_5_0_00





亾v_lun0947
亂樱小路露娜亃
「哼……要是再坦率点就好了呢，你也好瑞穗也好」
^chara01,file5:08





　瑞穗就算被这么说了，也只能红着脸微笑……我的心情也一样。露娜大人，已经完全把我们当成是那种关系了。
^chara02,file4:1_,file5:13





^message,show:false
^chara01,show:false
^chara02,show:false







^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG06c
^music01,file:none






^se01,file:SE248





　在去露娜大人房间的路上，露娜大人突然停下了脚步。接着，快速地转过身来。
^music01,file:BGM11





亾v_lun0948
亂樱小路露娜亃
「我应该说过……你是我的，看来最近，是我太宠你了啊」
^chara01,file5:01,show:true,x:$center,time:0
^se01,$stop




亾v_asa1788
亂小仓朝日亃
「唔……非、真是非常抱歉」
^face,file:朝日/ASA_F_5_0_13





亾v_lun0949
亂樱小路露娜亃
「不过……自己的所有物，别人也想要的感觉也不坏。虽然不坏……」
^chara01,file5:03





　露娜大人像是早就猜到自己的心情一般，双手抱胸。我沉默着，等待她接下来的话。
^chara01,file4:2_,file5:02





亾v_lun0950
亂樱小路露娜亃
「是么……这么回事啊」
^chara01,file4:0_,file5:01




亾v_asa1789
亂小仓朝日亃
「露娜大人……？」
^face,file:朝日/ASA_F_5_0_16





亾v_lun0951
亂樱小路露娜亃
「不。我认可朝日拥有的实力。但是你要不要留在我的手下，都随你的意愿」
^chara01,file4:2_,file5:02





亾v_lun0952
亂樱小路露娜亃
「我会以尤希为模特制作服装。那个轻浮的女人，虽然品味不怎样，不过身材确实一流呢」
^chara01,file5:01





　还认可了她的品味吗……尤希尔大人听到的话肯定会高兴吧。





　不过说到身材一流，不经意地触碰到了我本来的性别的那根弦，也就是nice body呢。




亾v_asa1790
亂小仓朝日亃
「也就是说，小组要分成两部分吗？露娜大人和瑞穗大人」
^face,file:朝日/ASA_F_5_0_01





亾v_lun0953
亂樱小路露娜亃
「对……凑保持中立。不然的话，就没办法维持小组的局面了」
^chara01,file4:0_





亾v_lun0954
亂樱小路露娜亃
「我要和瑞穗一决胜负，赌注就是你」
^chara01,file5:05





　我早料到会变成如今的这种局面。两种设计林立，也就意味着必须选出一种。
^music01,file:none





亾v_lun0955
亂樱小路露娜亃
「我理解瑞穗如此想要你，并不是现在才察觉到，这个夏天我一直都感受到了」
^music01,file:BGM14




亾v_asa1791
亂小仓朝日亃
「就算这样……我也无法，轻易答应」
^face,file:朝日/ASA_F_5_0_01





亾v_lun0956
亂樱小路露娜亃
「那也难怪呢……毕竟在学校的这段期间，你都是我的女仆」
^chara01,file5:00





亾v_lun0957
亂樱小路露娜亃
「不过，我无法保证之后你还能永久就职。也就是说，想得太美就麻烦了」
^chara01,file4:0_,file5:09




亾v_asa1792
亂小仓朝日亃
「是……我明白」
^face,file:朝日/ASA_F_5_0_01





　总不能一直都当女仆……早晚都得选择前进的道路。




亾v_asa1793
亂小仓朝日亃
「谢谢您，露娜大人。为我考虑了那么多」
^face,file:朝日/ASA_F_5_0_06





亾v_lun0958
亂樱小路露娜亃
「我有吗？我只是宣告要拼尽全力获胜而已」
^chara01,file5:08





亾v_lun0959
亂樱小路露娜亃
「无论参加菲利展的是哪边的衣服，都是关系你人生的问题。无论是哪边的衣服，都会交到你的手上吧」




亾v_asa1794
亂小仓朝日亃
「是……我是这样打算的。请让我帮忙到最后一刻」
^face,file:朝日/ASA_F_5_0_01





　露娜为主，我为从。并且……从今以后，也会成为全力竞争的对象。





亾v_lun0960
亂樱小路露娜亃
「丑话说在前头……你们不可能赢过我。今天你回房间吧」
^chara01,file5:01





　露娜大人放出这句话后，便自行回了房间。我向着那背影深深地鞠了一躬。
^chara01,file0:none
^se01,file:SE_懌壒_僸乕儖棫偪嫀傞





　要是瑞穗听到了刚才的话……会是怎样的表情呢。会更加热心于服装制作吧。




亾v_asa1795
亂小仓朝日亃
「搞不好我会成为花之宫家的女仆……呃」
^face,file:朝日/ASA_F_5_0_03
^music01,file:none
^se01,$fadeout,file:none











　我，可是个男人啊……最糟糕的情况，我得一直当个女仆。
^effect,motion:怳摦
^music01,file:BGM23
^se01,file:SE137





　本来光想着在让的手下学习才来到这的，并没有想过会一辈子无法摆脱女仆这种展开……




亾v_asa1796
亂小仓朝日亃
「船、船到桥头自然直……嗯，就是这样」
^face,file:朝日/ASA_F_5_0_13
^se01,$fadeout,file:none





　说出来之后，稍微安心点了。





　无论怎样，都得参与面向菲利展的服装制作。至于我是奖品这种事，现在就不去想它吧。







^sentence,fade:cut,wait:click:2000
^message,show:false
^bg04,$base_bg,pri:900,file:motion/僔儍僢僞乕廲,rep0:bg/EC02





^sentence,fade:catch
^bg01,file:none
^bg04,file:none
^effect,clear:def
^music01,file:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
