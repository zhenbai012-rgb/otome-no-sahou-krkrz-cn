@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"百合之园（开玩笑）","9月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG13a","嶗彫楬ルナ乛柳ヶ瀬湊乛ユルシュール乛花之宮瑞穂乛名波七愛乛彈惗搆俙"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset






































































^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,file:bg/BG13a
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:00
















亾v_lun3821
亂樱小路露娜亃
「朝日，我口渴了」
^music01,file:BGM50




亾v_asa2918
亂小仓朝日亃
「好的，马上给您沏上凑大人送的滋贺土山的煎茶」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:1_,file4:0_,file5:07,show:false





亾v_y013007
亂女学生A亃
「哎呀，太美好了。那个女仆正在为露娜大人沏茶呢。肯定对温度、涩度和口味都很熟知呢」





亾v_y023006
亂女学生B亃
「是啊，她对露娜大人的喜好全部铭记于心哦。这已经不仅仅是忠诚了，而是只有爱情才能做到的事情哦」





亾v_lun3822
亂樱小路露娜亃
「啊，不行了，我竟然把下节课素描用的铅笔用完了，借一下朝日的……」
^chara01,file5:02




亾v_asa2919
亂小仓朝日亃
「下周也要用的吧，我去小卖部买。露娜大人请先喝着茶，在教室里等一下」
^chara07,file5:00





亾v_y013008
亂女学生B亃
「其实很想二人单独在一起的，为了露娜大人而一个人去买东西也不嫌弃。多么美丽的主从关系……呵呵，假如真的只是主从关系的话就好了吧？」





亾v_y023007
亂女学生B亃
「真的，这已经是献身这种词所无法表达的一心一意了……莫非其实连身体都奉献了吗……呀——」





亾v_y013009
亂女学生A亃
「成松同学，你脑补过度了吧？不过如果那是事实的话……呀——」





亾v_lun3823
亂樱小路露娜亃
「朝日，等等，我还是一起去吧」
^chara01,file5:05







^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/bg_wh
^chara01,show:false





^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG14a
^chara01,file5:02,show:true











亾v_y063003
亂女学生F亃
「嘛，露娜大人和她的女仆小仓同学……在校内约会吗？」











亾v_y073003
亂女学生G亃
「不行哦，小河同学，声音太大让她们听见就太可怜了，她们应该也小心翼翼地不想引起流言」





　对不起，已经听见了。





　走在我前面的露娜大人什么也没说，但是也一定听到了吧，只是不动声色地忍耐着。





　然而，我也很难对露娜大人说起这个话题。





　文化祭以来，我和露娜大人在同班同学中间成为了话题。





　不，不只是同班同学，好像流言都传到普通班的学生那里了。





　内容是「校内第一对百合情侣」。比如在哪儿看到我们了吗、又有什么新的传说吗、我和露娜大人比以前更亲近了、而且以特别亲密的方式相处着……之类的传言。





亾v_y033003
亂女学生C亃
「樱小路同学，去买东西吗？我是可美子哦。最近跟您的女仆关系真好呢。莫非买东西只是借口，其实是为了两个人单独相处而离开教室什么的？呵呵呵」




　其中也有一些女生开门见山地询问，但是不等我们回答就走了。
^se01,file:SE712





　露娜大人的发色很显眼，无论走到哪里都会吸引很多目光……





亾v_lun3824
亂樱小路露娜亃
「真是的，人言可畏啊。男女间也就罢了，我只是和朝日走在一起，为什么要被好奇的目光盯着啊」




亾v_asa2920
亂小仓朝日亃
「这个，哇」
^chara07,file5:15






^effect,motion:廲徴寕
^chara01,file2:L_,file5:07




　露娜大人突然停下脚步，走在后面的我差点就撞上她了。
^se01,file:none





亾v_lun3825
亂樱小路露娜亃
「……！」
^chara01,file5:17




亾v_asa2921
亂小仓朝日亃
「真、真是非常抱歉，刚才在想事情」
^chara07,file5:04





亾v_lun3826
亂樱小路露娜亃
「太、太近了！」
^chara01,file5:15






^chara01,file2:S_




　反射性地推开了我的胸部，并不是很大的力气，但是拉开了我和露娜大人之间的距离。
^effect,motion:墶徴寕




亾v_asa2922
亂小仓朝日亃
「真是非常抱歉……」
^chara07,file5:12





亾v_lun3827
亂樱小路露娜亃
「啊……」
^chara01,file5:17





亾v_lun3828
亂樱小路露娜亃
「不，我并没有生气。那个小狗似的表情是怎么回事。你应该明白我想说什么吧？」
^chara01,file5:06




亾v_asa2923
亂小仓朝日亃
「是的」
^chara07,file5:04





亾v_lun3829
亂樱小路露娜亃
「因为在教室里也会引起奇怪的传言，为了不招来误解我才这么做的」
^chara01,file5:01




亾v_asa2924
亂小仓朝日亃
「是」
^chara07,file5:12





亾v_lun3830
亂樱小路露娜亃
「所、所以别那样笑得很寂寞的样子」
^chara01,file5:08





　露娜大人的眼睛快速转动，窥探周围有没有人。





亾v_lun3831
亂樱小路露娜亃
「朝日」
^chara01,file5:02




亾v_asa2925
亂小仓朝日亃
「在」
^chara07,file5:01





亾v_lun3832
亂樱小路露娜亃
「这样如何」
^chara01,file2:M_





　我的手突然被握了一下，虽然时间不长，但也算是和露娜大人牵手了。
^chara01,file5:12





　她应该也不太想引起流言，但是为了让我打起精神而抑制了自己的羞耻心……




亾v_asa2926
亂小仓朝日亃
「我很高兴，谢谢您为了我这么做，温柔的露娜大人」
^chara07,file5:06





亾v_lun3833
亂樱小路露娜亃
「别摆出一副很幸福的表情，那样就真的像小狗一样了」
^chara01,file5:00





　露娜大人好像惊呆了一样唧咕着，即使如此也没有嘲笑我无聊。





　最近的露娜大人对我特别温柔，虽然从做衣服开始对我很温柔这一点并没有变，但是在此之上对我个人也更加珍重了。





　只是站在她旁边就很高兴，露娜大人一定也这么想吧。





　对，一定是这么想的。这就是我们成为流言对象的根本原因。





　不过所谓的流言也是事实。虽然我们并没有交往，名义上不是情侣，但是已经到了准情侣程度的亲密。





　这样一来，以前不会在意的事情一个接一个变成了问题浮现出来。首先，从文化祭第二天的早上开始就错了。








^music01,file:none





^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile
^message,show:false
^bg01,file:bg/bg_wh
^chara01,show:false





^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile
^bg01,file:bg/BG06a





　文化祭那天晚上，露娜大人说「到早上彼此就能冷静下来」……







^se01,file:SE228




亾v_asa2927
亂小仓朝日亃
「露娜大人，早上好，我是朝日。快到上学时间了，您醒来了吗」
^chara07,file3:5_,file5:00
^music01,file:BGM10











亾v_lun3834
亂樱小路露娜亃
「啊，是朝日吗……我已经起来了，进来吧」
^chara01,file2:S_,file3:5_,file5:01











^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG08a
^chara01,show:true
^se01,file:SE234










亾v_asa2928
亂小仓朝日亃
「失礼了……」
^chara07,file5:01




亾v_asa2929
亂小仓朝日亃
「……」
^chara07,file5:20
^se01,file:none





亾v_lun3835
亂樱小路露娜亃
「……为什么把脸转向那边？来个早安的问候怎么样」
^chara01,file5:08




亾v_asa2930
亂小仓朝日亃
「早、早上好，今天早上天气也很不错呢」





亾v_lun3836
亂樱小路露娜亃
「看着别人的眼睛说话」
^chara01,file5:03




亾v_asa2931
亂小仓朝日亃
「失礼了，早上好」
^chara07,file5:00











亂樱小路露娜亃
「…………」
^chara01,file4:2_,file5:01




亾v_asa2932
亂小仓朝日亃
「您今天早上起来的真早呢，昨天晚上很早就睡着了吗？」
^chara07,file5:00





亾v_lun3837
亂樱小路露娜亃
「不，完全没有睡着」
^chara01,file5:02




亾v_asa2933
亂小仓朝日亃
「诶？」
^chara07,file5:01





亾v_lun3838
亂樱小路露娜亃
「虽然睡了好几次，但是怎么也睡不踏实，真让人困扰。起来又想睡，睡下又起来，迷迷糊糊的过程中，就到了这个时间了」
^chara01,file4:0_,file5:01




亾v_asa2934
亂小仓朝日亃
「是这样吗……睡眠不足的话，上课时会不会精神涣散呢，这可真让人担心」
^chara07,file5:04





亾v_lun3839
亂樱小路露娜亃
「这么说来朝日呢？肌肤比平时更艳丽，怎么了……」
^chara01,file5:08




亾v_asa2935
亂小仓朝日亃
「啊，我完全没有迷迷糊糊，因为不怎么睡得着，就果断起来继续做衣服了」
^chara07,file5:00





亾v_lun3840
亂樱小路露娜亃
「你啊，昨天应该耗费了不少精力，即使这样还在给我做衣服吗」
^chara01,file5:00




亾v_asa2936
亂小仓朝日亃
「啊，是的」





亾v_lun3841
亂樱小路露娜亃
「真有献身精神啊」




亾v_asa2937
亂小仓朝日亃
「没关系，我对露娜大人的心意都快溢出来了，所以可以说更能细心工作了……」
^chara07,file5:05




亾v_asa2938
亂小仓朝日亃
「只要想着和露娜大人相关的事，做衣服也变成了一种享受」
^chara07,file5:06











亾v_lun3842
亂樱小路露娜亃
「…………」
^chara01,file5:17





亾v_lun3843
亂樱小路露娜亃
「大清早别说那种话，害得我在今天一天之内都无法直视你的脸了」
^chara01,file5:12




亾v_asa2939
亂小仓朝日亃
「是，对不起」
^chara07,file5:00





亾v_lun3844
亂樱小路露娜亃
「……嘛，好不容易这么早起来，我们两个一起享受红茶吧」
^chara01,file5:10












^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile
^message,show:false
^bg01,file:bg/bg_wh
^chara01,show:false
^music01,file:none





^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile
^bg01,file:bg/BG14a





　从那以后，每次去叫露娜大人起床的时候，就会重复类似的对话。
^music01,file:BGM50





　而且让人困扰的是，以前在房间里的时候，露娜大人在我面前衣衫不整也不介意，现在却若无其事地自己整理好穿着打扮才肯见我。





　因为不想让别人看到自己白皙的肌肤……并非如此，好像只是单纯害羞而已。





　这样一来，就好像承认了对我存有些许恋爱感情似的……





　在学校也是如此。无意间身体碰了下，或者像现在这样脸离得很近也时不时会有，但是露娜大人每次都会反应过头。





　像以前那样捉弄我的游戏也不再玩了，岂止如此，如果尤希尔大人想揶揄我的话就会对她进行报复。





　这也会成为教室的传言哦，因为就连我自己也认为被她所珍重着呢。





　啊，被露娜大人所珍重着，什么时候说一下试试。





　顺便一提，虽然两人单独相处的时候是那种感觉，但是和其他大小姐们在一起的时候，要注意自己的言行——露娜大人如此提醒。













^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile
^message,show:false
^bg01,file:bg/bg_wh





^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile





　可惜做得并不是很好，比如午餐的时候。






^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile
^message,show:false
^bg01,file:bg/BG18a
^chara01,file3:1_,file4:2_,file5:01,show:true,x:465,pri:535
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:1_,file5:03,x:1140
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:2_,file5:01,x:140
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:0_,file5:01,x:815





亾v_ufj3311
亂尤希尔亃
「刚才休息时，在班上听到了奇怪的事情」





亾v_lun3845
亂樱小路露娜亃
「哦？终于开始怀疑你是瑞士人了吗。挺好的嘛，给你谈谈心也没关系」
^chara01,file5:00





亾v_ufj3312
亂尤希尔亃
「有人问我，露娜和朝日在家里也是一起睡吗」
^chara02,file5:02

^sentence,fade:cut
^chara01,file5:17

亾v_lun3845a
亂樱小路露娜亃
「…………」
^chara01,motion:傉傞傉傞,speed:200
^se01,file:SE135





亾v_ufj3313
亂尤希尔亃
「还问我洗澡也是一起吗。我回答说没那种事，然后大家感到很遗憾」
^chara02,file5:03





亾v_ufj3314
亂尤希尔亃
「我追问她们为什么要问这些，结果听说现在流传着露娜和朝日正在交往的传言的说」
^chara02,file5:01











亾v_miz3252
亂花之宫瑞穗亃
「真的吗！？」
^message,fontsize:30:30
^chara04,file4:1_,file5:19
^se01,file:SE153





亾v_lun3846
亂樱小路露娜亃
「那是毫无根据的假话。我也想听一下具体情况，为什么会有那种传言呢」
^message,fontsize:24:24
^chara01,file5:05





亾v_ufj3315
亂尤希尔亃
「真不像话的说，明明不可能有百合那种事的。所以我好好地回答说，至少露娜肯定不是那样的」
^chara02,file5:04




亾v_ufj3316
亂尤希尔亃
「光是对佣人出手就已经无法想象了，百合什么的笑死人的说。哦呵呵呵！」
^chara01,file5:01
^chara02,file5:09





亾v_lun3847
亂樱小路露娜亃
「说起来尤希，我听说把红茶和酱油混合起来很好喝」
^chara01,file5:00





亾v_ufj3317
亂尤希尔亃
「哎呀，是那样的吗？我也喜欢酱油，应该是不错的组合。那就快点，把最高级的大吉岭红茶和香川县的高级酱油混合起来试试」
^chara02,file5:00
^se01,file:none











亾v_ufj3318
亂尤希尔亃
「咳咳」
^sentence,fade:cut
^chara02,file4:0_,file5:05,show:false
^face,file:ユルシュール/UFJ_F_1_0_05

^effect,motion:廲徴寕
^se01,file:SE018


亾v_miz3253
亂花之宫瑞穗亃
「朝日，为什么不告诉我呢？」
^chara04,file4:0_,file5:14




亾v_asa2940
亂小仓朝日亃
「是这样，并不需要正式说明啊」
^chara07,file3:1_,file5:03





亾v_miz3254
亂花之宫瑞穗亃
「我还认为我和朝日是亲密的朋友呢……和露娜相关的事情对我来说也是大事对吧？为什么连正式交往都不跟我说呢，真是不明白」
^chara04,file5:03





亾v_lun3848
亂樱小路露娜亃
「因为我们没有正式交往」
^chara01,file5:05





亾v_miz3255
亂花之宫瑞穗亃
「嗯，我也觉得这可能不太好对外公开，但是不要忘了，只有我是你们的坚定伙伴」
^chara04,file5:04




亾v_nan3015
亂名波七爱亃
「我也是露娜大人的伙伴……另外没想到我竟然会有成为小仓小姐的伙伴的一天……」
^chara05,$faceonly_on,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:02,show:false
^se01,file:none





亾v_nan3016
亂名波七爱亃
「我认为那是非常美好的……露娜大人亲自为我们展现了，对于主人和仆从来说，即使性别相同，只要有爱就算交往也没关系……」
^chara05,file5:06





亾v_nan3017
亂名波七爱亃
「哦……太美了……露娜大人的爱就像金阁一样美……七爱也憧憬着那样的爱……」
^chara05,file5:17




亾v_lun3849
亂樱小路露娜亃
「你们啊，为什么就想把话题转向那个方向呢。好吧，我应战了，你们两个是关西人吧，朝日，明天给她们两个的早饭加入纳豆」
^chara01,file5:08
^chara02,file5:04,y:1440,time:0





亾v_ufj3319
亂尤希尔亃
「真是的，误解也太严重了的说。嘛，憧憬美好事物的心情谁都会有的。我们知道这是空穴来风，放心就好的说。对吧，凑？」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:09,show:true,y:740,time:200





亾v_min3252
亂柳之濑凑亃
「嗯？嗯、嗯……呵、呵呵呵，但是最近，关系好也没错啊」
^chara03,file4:0_,file5:03





亾v_lun3850
亂樱小路露娜亃
「因为朝日对我表露了至诚之心，珍重她也是理所当然的」
^chara01,file4:2_,file5:00





亾v_min3253
亂柳之濑凑亃
「是、是这样啊！我觉得恋爱果然还是正常一点比较好……对吧？哎呀？露娜是正常的。呵呵，呵呵呵呵」
^chara03,file4:2_,file5:04












^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile
^message,show:false
^bg01,file:bg/bg_wh
^chara01,show:false
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none





^sentence,fade:anime:500:傾僯儊乕僔儑儞/3DTile
^bg01,file:bg/BG14a





　说起来凑的样子很奇怪，或许最近应该把我的心意告诉她了。




　这样就不能再得到她的帮助什么的……在凑身上真是不愿去想。不过，即使需要做出这种觉悟，我也必须告诉她，因为我也是通过不正当途径得知凑的心意的。
^chara01,file5:01,x:640,time:0





亾v_lun3851
亂樱小路露娜亃
「朝日？在想什么呢？」
^chara01,show:true




亾v_asa2941
亂小仓朝日亃
「啊，不，我在想衣服好像今天就能完成了」
^chara07,file5:06





亾v_lun3852
亂樱小路露娜亃
「啊，好像是的，那也是你的功劳，放学后我很期待」
^chara01,file5:04





　隐藏也好，公开也好，都很不容易啊，我和露娜大人的关系。





　在露娜大人对同性恋还表现出抵抗的期间，就不能面对面地对她说「我喜欢你」，要是她能早点放弃正常性取向就好了。





　哎呀？但是我是男的，所以她是正常的？要是露娜大人做好了准备，也能早日坦白就好了……






^message,show:false
^music01,file:none






^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞乕廲,show:false,pri:900,rep0:bg/EC01






^include,僔儍僢僞乕僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞乕僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
