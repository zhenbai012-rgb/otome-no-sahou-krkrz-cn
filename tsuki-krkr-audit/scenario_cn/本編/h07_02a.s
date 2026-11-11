@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"二人的设计","7月下旬"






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
^bg01,file:bg/BG12a,y:0



















































^music01,file:BGM10





　接着，7月的最后一天，我们一起在学校集合。





　大小姐们离开公馆，来到教室。我和露娜大人则乘坐出租车来到了这里。





亾v_lun0770
亂樱小路露娜亃
「那么……我们进去吧。丑话说在前头，朝日，我可不觉得我会输给瑞穗哦」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:2_,file5:01




亾v_asa1459
亂小仓朝日亃
「我知道，瑞穗大人也说过不会输」
^face,file:朝日/ASA_F_1_0_00





亾v_lun0771
亂樱小路露娜亃
「哼哼……一开始觉得你是个不靠谱的女仆，不过说变就变了呢」
^chara01,file5:00




亾v_asa1460
亂小仓朝日亃
「都是因为被露娜大人锻炼出来的」
^face,file:朝日/ASA_F_1_0_06





亾v_lun0772
亂樱小路露娜亃
「要把错怪在别人身上……是吗是吗。脾气不错嘛，我并不讨厌有反抗心的家伙」
^chara01,file4:0_,file5:03





亾v_lun0773
亂樱小路露娜亃
「不过……这次就让我来赢了瑞穗吧。只比我差那么一点，努力将才能埋没给我看吧」
^chara01,file5:01




亾v_asa1461
亂小仓朝日亃
「露娜大人……」
^face,file:朝日/ASA_F_1_0_01





　露娜大人好像发现说了些不符合自己风格的话，羞红了脸。





亾v_lun0774
亂樱小路露娜亃
「不、不过以你的资质，就算努力也是有限度的，以职业设计师为目标才是比较现实的」
^chara01,file4:2_,file5:14




亾v_asa1462
亂小仓朝日亃
「您说得是……因为我喜欢做衣服。无论以什么样的形式，只要能参与其中就行了」
^face,file:朝日/ASA_F_1_0_00





亾v_lun0775
亂樱小路露娜亃
「过于钦佩的话，会不忍下手的」
^chara01,file5:02




亾v_asa1463
亂小仓朝日亃
「诶……？」
^face,file:朝日/ASA_F_1_0_16





亾v_lun0776
亂樱小路露娜亃
「没什么。阳光太烦人了，快点走吧」
^chara01,file5:00





　我为露娜大人撑着伞，遮住了阳光，向着校舍走去。





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh,y:$centery
^chara01,file0:none







^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG14a,y:$centery





　暑假里的学校重新恢复了平静，虽说只要得到老师的许可就能进入，但几乎没有人来学校。





　更何况，以来这所学校上学的人的家庭背景来说，大部分人都会在暑假去海外吧。即使不这样，拥有别墅的人也不在少数。





亾v_lun0777
亂樱小路露娜亃
「我想起来了，也得给你点休息时间吧，现在还是暑假来着」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:2_,file5:01




亾v_asa1464
亂小仓朝日亃
「露娜大人，也请您从明天开始稍作休息吧」
^face,file:朝日/ASA_F_1_0_00





亾v_lun0778
亂樱小路露娜亃
「不用你说我也知道，我睡眠相当不足……即便我是个夜猫子，也没办法连续几天熬夜」
^chara01,file4:0_





　露娜大人苦笑着揉了揉眼睛，陪着通宵的我，估计也是一副疲惫不堪的样子吧……







^sentence,fade:rule:300:wipe_01:$00
^message,show:false
^bg01,file:bg/BG13a
^chara01,show:false





　教室里，其他6人早就到了，都把各自的文件夹摆在了桌子上。





亾v_min0760
亂柳之濑凑亃
「早上好——！不过你们两个，时间踩得太准了！我们可是为了早点解放，提前10分钟就到了啊！」
^chara01,show:true
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:2_,file5:05,x:$c_left
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:00,x:$c_right





亾v_ufj0471
亂尤希尔亃
「得到解放的是露娜的哦，你就败在我的手下，好好尝尝失败的滋味吧。哦呵呵呵呵！」
^chara03,file4:1_,file5:04










亾v_nan0102
亂名波七爱亃
「你们是不把我家大小姐放在眼里吗……没有自觉性的傲慢是永久中立国那伯爵家的拿手好戏吗？需要我把那头金发编进蕾丝手帕里，缝出漂亮的针脚给你看吗」
^message,show:false,fontsize:5:5
^chara01,show:false
^chara02,show:false
^chara03,show:false
^chara06,motion:傇傞傇傞塱媣,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:08,show:true
^se01,file:SE148




亾v_sbj0047
亂萨莎亃
「还是一如既往地不知道隐藏杀气啊，你……现在是长假，暑假吧？稍微说些符合夏季的、活泼点的话啊」
^message,show:false,fontsize:24:24
^chara07,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:02,show:true,x:$left





亾v_nan0103
亂名波七爱亃
「我想举办只有和凑大小姐两人的游泳大会」
^chara06,motion:嬃偒,file5:10
^se01,file:SE132





亾v_min0761
亂柳之濑凑亃
「好了，那个话题就到此为止！那么在开会之前，麻烦瑞穗做个点评！ 」
^chara01,file5:00,show:true,x:$c_left
^chara02,file5:19,show:true,x:$center
^chara03,file5:01,show:true
^chara06,show:false
^chara07,show:false
^se01,file:none





亾v_miz0290
亂花之宫瑞穗亃
「这算是开幕宣言吧，我明白了。我们一同起誓：堂堂正正提交各自的作品并评价各自的设计」
^chara02,file0:none
^chara03,file0:none
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:0_,file5:04,x:$c_right





亾v_lun0779
亂樱小路露娜亃
「我是做出了自信之作才来到这里的。如果大家和我一样的话，对谁都不会有怨言吧」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:00,x:$c_left
^chara04,x:$c_right,time:300





亾v_hok0046
亂杉村北斗亃
「堂堂正正，赌上荣耀的比赛……虽然这话有点过了，不过还是会让人摩拳擦掌，跃跃欲试啊」
^chara01,file0:none
^chara04,file0:none
^chara05,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:04,show:true





亾v_sbj0048
亂萨莎亃
「你只要别摩拳、别擦掌、别大叫，安静地坐一边看着，我就谢天谢地了」
^chara05,x:$c_right,time:300
^chara07,file5:05,show:true,x:$c_left





亾v_hok0047
亂杉村北斗亃
「哼……防范得滴水不漏呢。依我看，你的脸看着才更加可疑吧……」
^chara05,file5:02











亾v_sbj0049
亂萨莎亃
「居、居然说我可疑！？你倒是说说我的脸上哪里写着那样的话了！妈妈咪呀！（注：妈妈咪呀，即《Mamma Mia》，2008年的英美电影，是个歌舞剧）」
^chara07,motion:嬃偒,file5:08
^music01,file:BGM21
^se01,file:SE138





亾v_ufj0472
亂尤希尔亃
「算了萨莎，你什么时候会说意大利语了？」
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:07
^chara05,file0:none
^chara07,motion:傇傞傇傞塱媣





亾v_min0762
亂柳之濑凑亃
「倒是说说，这种话给人肌肉猛男电影的感觉呢。因为说起来好像很有魄力似的，所以想对瑞穗说一次……啊，没什么」
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:03,x:$c_left
^chara07,motion:0,file0:none
^se01,file:none





亾v_lun0780
亂樱小路露娜亃
「硬要说的话应该是『做好觉悟』吧，被七爱说出来总感觉怪怪的呢」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:2_,file5:09,show:true
^chara02,show:false
^chara03,show:false
^chara06,file5:00,show:true,x:$c_right





亾v_nan0104
亂名波七爱亃
「做好觉悟吧，大藏游星……顺便还有小仓朝日」
^chara06,file5:08





　同时讨厌两个人还真厉害啊……不禁把这当成别人的事情了。要是知道了都是同一个人的话，总而言之还是离名波小姐远点比较好。





亾v_miz0291
亂花之宫瑞穗亃
「倒是说说……土佐那边，好像会这么说吧」
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:1_,file5:01,x:$c_right,time:0
^chara06,show:false





　说起来……瑞穗大人虽是京阪出生，但说的都是普通话呢，不会说些雍容华贵的话吗。
^chara01,file5:01











亾v_sbj0050
亂萨莎亃
「虽然我们在此邂逅，却不巧赶上百年战争，我就此放过你，咱们就此别过」
^chara01,show:false
^chara02,file0:none
^chara04,file0:none
^chara05,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:05,show:true,x:$c_left,time:0
^chara07,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:05,show:true,x:$c_right





亾v_hok0048
亂杉村北斗亃
「已经是第一百个年头，我在此订正你的话……我们之间的因缘，比起纪念碑谷雄壮的景色，是那样微不足道（注：纪念碑谷是在科罗拉多高原一个由砂岩形成的巨型孤峰群区域）」
^chara07,file5:02





　这两个人，是不是应该让她们找个地方好好地说一次呢……感觉只要有个契机，她们绝对会很合得来的。





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara05,file0:none
^chara07,file0:none
^music01,file:none







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG13a
^music01,file:BGM12





　各位大小姐按顺序拿出服装设计图，并彼此给予评价，最先的是凑的设计图。





亾v_min0763
亂柳之濑凑亃
「太、太让人害羞了……大家都来看我的图……」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:03,show:true,x:$center,time:0





亾v_nan0105
亂名波七爱亃
「大小姐觉得害羞的话，我也一样害羞……身体好热……」
^chara03,x:$c_left,time:300
^chara06,file5:06,show:true,x:$c_right





　看起来名波小姐的反应有点微妙，不过还是不吐槽为好。眼下得认真看看凑的图。
^chara06,file5:17





亾v_lun0781
亂樱小路露娜亃
「即使学习的时间不长，能够做到这种程度。说实话，我大吃一惊」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:07,show:true,x:$c_right,time:0
^chara06,file0:none





亾v_ufj0473
亂尤希尔亃
「是的啊，老实说，我低估你了。因为凑总是给别人一种刻苦学习的印象呢」
^chara01,x:$center,time:300
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:00,show:true,x:$right
^chara03,x:$left,time:300





亾v_min0764
亂柳之濑凑亃
「谢谢。不过我还赶不上大家的水平呢，这一点我心知肚明」
^chara03,file5:00





亾v_nan0106
亂名波七爱亃
「大小姐……」
^chara06,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:00,show:false





亾v_lun0782
亂樱小路露娜亃
「客观来说，这种形状有些过时，还得继续向着流行元素靠拢呢」
^chara01,file4:2_,file5:01





亾v_lun0783
亂樱小路露娜亃
「不过，首饰的设计很新颖呢。这是想着能够亲手做出来而绘制的吗」
^chara01,file5:00





亾v_min0765
亂柳之濑凑亃
「嗯，因为我比较擅长那方面，也用现成的材料做了饰品」
^chara03,file4:2_





亾v_miz0292
亂花之宫瑞穗亃
「能够单靠自学，就做出这种程度作品的人可不多呀，很可靠呢」
^chara02,file0:none
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:0_,file5:00,x:$right





　大家评价着凑的饰品……而名波小姐的脸则罕见地微微泛红了。
^chara03,file4:0_,file5:13





亾v_nan0107
亂名波七爱亃
「大小姐被称赞了……我也感到很开心。谢谢」
^chara01,show:false
^chara04,show:false
^chara06,file5:10,show:true,x:$c_right





亾v_sbj0051
亂萨莎亃
「像这样坦率地笑出来就很好哦，你」
^chara03,show:false
^chara07,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:00,show:true,x:$c_left





亾v_hok0049
亂杉村北斗亃
「主人受到表扬的喜悦之情能够彼此分享，为此而感到的欣喜，是我们为数不多的共同之处呢」
^chara05,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:04,show:true,x:$center
^chara06,x:$right
^chara07,x:$left




亾v_asa1465
亂小仓朝日亃
「是的。无论在座的哪位被表扬了，我都很高兴」
^face,file:朝日/ASA_F_1_0_06





亾v_lun0784
亂樱小路露娜亃
「女仆之间意外地意气相投啊……朝日，你是打算成为我的监护人吗？」
^chara01,file4:0_,file5:02,show:true,x:$center
^chara05,show:false
^chara06,show:false
^chara07,show:false



亾v_asa1466
亂小仓朝日亃
「没、没有……我明白自己的立场，有些说过头了」
^face,file:朝日/ASA_F_1_0_01





亾v_ufj0474
亂尤希尔亃
「露娜你，真是不够坦率呢。那么，接下来轮到我了的说……萨莎」
^chara01,file0:none
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:1_,file4:0_,file5:04,x:$center
^chara03,file0:none
^chara04,file0:none





亾v_sbj0052
亂萨莎亃
「Oui。那么请看，尤希尔大人的作品『我所爱的科西嘉岛』（注：科西嘉岛为法国最大的岛屿）」
^chara07,file5:03





亾v_miz0293
亂花之宫瑞穗亃
「……？拿破仑是法国的皇帝，所以和瑞士没多大关系吧？」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:1_,file4:0_,file5:00,x:$left,time:0
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:1_,file4:0_,file5:01,show:true,x:$right

　法国皇帝拿破仑，在科西嘉岛渡过了他的童年。也就是说……和尤希尔大人的故乡瑞士没有直接关系啊。
^chara02,file5:01


亾v_lun0785
亂樱小路露娜亃
「话说，都已经在名字那写上娜尔希了呢，是娜希尔吗」
^chara01,file5:01





亾v_ufj0475
亂尤希尔亃
「你、你把名字反过来不也是娜露吗！火大！」
^chara02,motion:嬃偒,file5:15





亾v_sbj0053
亂萨莎亃
「[rb,自我陶醉,narcissism]，那是美，就连泉水中倒映出的自己，也爱上了我这句话所衍生出的词语」
^chara07,file5:04





亾v_hok0050
亂杉村北斗亃
「能别向大小姐灌输虚伪的事情吗？她只听真实之事……因为我们部落是不撒谎的」
^chara05,file5:05





亾v_miz0294
亂花之宫瑞穗亃
「真是的……又跑题了。就算是我也听说过[rb,自我陶醉,narcissism]的故事」
^chara04,file5:03





　与其说是故事，倒不如说是神话呢。[rb,自我陶醉,narcissism]给人的印象，很符合萨莎小姐。





亾v_lun0786
亂樱小路露娜亃
「那么，是科西嘉岛啊，原来如此，以『美之岛』为中心思想的啊」
^chara01,file5:02
^chara02,file4:1_,file5:01





亾v_ufj0476
亂尤希尔亃
「以地中海的大海，和山的形象设计的……不过『原来如此』这词，难道说是以娜露而衍生来的吗？」
^chara02,file5:07
^chara04,file5:00





亾v_lun0787
亂樱小路露娜亃
「别挑我字眼，我可没打算那样说……颜色搭配不错。这一点我就给点称赞吧」
^chara01,file4:2_,file5:08





　以淡蓝色和白色相间的这件长裙，就算是女演员穿着去走红地毯，也不会显得突兀华丽的。
^chara01,file5:00
^chara02,file5:00





亾v_sbj0054
亂萨莎亃
「在科西嘉岛上有我家的宅邸。用设计表现出，小姐们想去那儿度假的心情」
^chara07,file5:00





亾v_min0766
亂柳之濑凑亃
「哈～……够华丽。我就算想破脑袋，也想不出这种构思啊」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:1_,file4:0_,file5:07,show:false





亾v_miz0295
亂花之宫瑞穗亃
「真漂亮呢……我觉得很不错」
^chara01,file5:00
^chara04,file5:04





亾v_lun0788
亂樱小路露娜亃
「嗯，还是挺不错的。不过尤希，只是『挺不错』而已」
^chara01,file4:2_,file5:01





亾v_ufj0477
亂尤希尔亃
「哼、哼……我可是很有自信的说。既然你这么说的话，把你的作品拿出来给我看看嘛」
^chara02,file5:05





亾v_lun0789
亂樱小路露娜亃
「行啊。不过，也让瑞穗和我一起……拿出作品吧」
^chara01,file5:00





　露娜大人朝着瑞穗大人的方向看了一眼。瑞穗大人虽然有些惊讶，不过立刻点了点头。
^chara04,file4:1_,file5:07





亾v_miz0296
亂花之宫瑞穗亃
「我明白了，既然露娜都这么说了……那么请吧」
^chara04,file5:00





　露娜大人和瑞穗大人同时拿出了服装设计图。那一瞬间，教室里的气氛立刻变了。
^se01,file:SE681





亾v_ufj0478
亂尤希尔亃
「多么令人厌恶的女人的啊……这种程度的作品，居然能够不以为然地拿出来」
^chara01,file4:0_
^chara02,file4:0_
^se01,file:none





亾v_sbj0055
亂萨莎亃
「瑞穗大人的设计也……这才是所谓的日本·富士山，[rb,棒极了,très bien]」
^chara07,file5:04





　露娜大人和瑞穗大人的设计，西洋风对和风。以为我的眼光来看，两人的设计不分伯仲……





亾v_min0767
亂柳之濑凑亃
「虽说我早就知道会这样，不过这两个人的水平太高啦……完全不是同一次元的」
^chara03,file5:03





亾v_nan0108
亂名波七爱亃
「以和服为基础的偶像服装……那份不计后果的劲头，七爱并不讨厌」
^chara06,file5:01





　在年轻女性中，可是会有特别喜欢这种服装的人群……不过因为名波小姐也看到了，所以她说了失礼的话，我觉得也情有可原。
^chara04,file5:10





亾v_ufj0479
亂尤希尔亃
「正是对和服有着深刻的理解才能做出这种作品的呢，活用民族特色不失为是个好创意」
^chara01,file4:2_,file5:01
^chara02,file5:00
^chara04,file5:00





亾v_ufj0480
亂尤希尔亃
「但是……总给人一种故弄玄虚的感觉。露娜的作品我虽不喜欢，但觉得在艺术成就方面确实很高」
^chara02,file4:1_,file5:01





亾v_lun0790
亂樱小路露娜亃
「我和瑞穗的作品在你们看来不分伯仲，我的作品遵循了现在的流行趋势，也就这么一点区别吧」
^chara01,file5:02
^chara02,file5:01
^chara04,file5:01





　听到露娜大人这么总结之后，尤希尔大人和凑也点头认可。而听到这些的瑞穗大人，只是微微一笑。
^chara04,file5:00





亾v_miz0297
亂花之宫瑞穗亃
「如果是那样的话，我觉得，还是选择有着主流意识的设计比较……」
^chara04,file4:0_,file5:01





亾v_lun0791
亂樱小路露娜亃
「若是在设计上不分伯仲的话，我觉得不应该随便选一个」
^chara01,file4:0_





亾v_min0768
亂柳之濑凑亃
「露娜……你这是什么意思？」
^chara03,file5:07





亾v_lun0792
亂樱小路露娜亃
「双方都准备服装，然后到举办菲利展为止再考虑让哪方出场就行了」
^chara01,file5:00





亾v_lun0793
亂樱小路露娜亃
「既然要在菲利展上出场的话，就需要考虑模特和服装这两方面。既然瑞穗打算让朝日来穿，那么就需要更多的动力呢」
^chara01,file4:2_,file5:01





亾v_min0769
亂柳之濑凑亃
「诶……瑞穗，让朝日来穿……？」
^chara03,file5:07
^chara04,file4:2_,file5:19





亾v_miz0298
亂花之宫瑞穗亃
「是、是的……我是想着让朝日来穿才做的设计哦，这一星期画了三十张……」
^chara04,file5:10





亾v_ufj0481
亂尤希尔亃
「三……三十张的说吗？这种麻烦的结构……不、繁琐的结构……」
^chara02,file4:0_,file5:07





亾v_hok0051
亂杉村北斗亃
「因为对于大小姐来说，设计和服是从小就有的爱好」
^chara05,file5:03





　虽说瑞穗大人习惯于设计和服，不过这是不同于和服的新风格。就算只考虑设计一张图，把握好平衡也很困难。





　光是我看到的就有30张，加上练习的作品一共画了有100多张。更多的动力，这些数字就能够证明。
^chara04,file4:0_,file5:00





亾v_lun0794
亂樱小路露娜亃
「瑞穗，朝日。我并不是承认输给了你们，也没打算让着你们」
^chara01,file5:00





亾v_lun0795
亂樱小路露娜亃
「到12月为止，要是不把完成度提高到120%，我可是要把你们撇下咯。给我记好了」
^chara01,file5:01
^chara02,file5:00





　露娜大人说出的话，也就意味着决定采用我们组的设计。





　樱小路露娜、花之宫瑞穗，两位大小姐各自准备的设计……在菲利展开场之际，要拿出完成度更高的那一方的作品。





亾v_min0770
亂柳之濑凑亃
「好了，肩上的负担也减轻了，我也会尽全力做好自己力所能及的事情哦。谢谢了，大家仔细地看完了我的设计」
^chara01,file0:none
^chara03,file5:04,show:true





亾v_ufj0482
亂尤希尔亃
「虽然这次我甘心做候补，但有下次机会时，我一定坚持到最终选拔给你们看」
^chara02,motion:桴偔,file5:05





亾v_miz0299
亂花之宫瑞穗亃
「大家，谢谢你们，我也会为了不落选而努力的」
^chara04,file4:0_,file5:04





　瑞穗大人也好露娜大人也罢，一直都在不停钻研……飞往高空的鸟儿，总是想飞向更高的天空。





　在她们的带领下，我们也能够飞往高处。看着互相欢笑的大家，我想那样的未来也近在咫尺。
^chara02,file5:00
^chara03,file5:00
^chara04,file5:00





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none
^music01,file:none







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG03b
^music01,file:BGM11





　在选拔完设计之后，我们就地解散。因为今天学校还有课程，所以从明天起，真正意义的暑假就要开始了。





　露娜大人到家之后，便立刻洗了澡去休息了。我还有些体力，便和其他的女仆一起打扫房间。





亾v_hok0052
亂杉村北斗亃
「辛苦了，朝日。剩下的就交给我吧」
^chara05,show:true,x:$center




亾v_asa1467
亂小仓朝日亃
「好的，谢谢你。那我开始准备晚餐」
^face,file:朝日/ASA_F_5_0_07





亾v_hok0053
亂杉村北斗亃
「在那之前……虽然这么做会有些多余，但我能拜托你一件事吗？」
^chara05,file5:02





亾v_hok0054
亂杉村北斗亃
「瑞穗大小姐在找你，说是想对你说声谢谢」
^chara05,file5:00




亾v_asa1468
亂小仓朝日亃
「我、我……什么都没做，都是瑞穗大人自己的实力」
^face,file:朝日/ASA_F_5_0_16




亾v_asa1469
亂小仓朝日亃
「瑞穗大人看了下大家，便创作出了自我感觉良好的作品。我只是和大人待在一起而已……」
^face,file:朝日/ASA_F_5_0_00





亾v_hok0055
亂杉村北斗亃
「若和大小姐待在一起的不是你，也不会有今天这样的结果吧。瑞穗大人能够参加菲利展，也都是有你在大小姐身后推了一把」
^chara05,file5:04




亾v_asa1470
亂小仓朝日亃
「是那样吗……？」
^face,file:朝日/ASA_F_5_0_16





　瑞穗大人总是拼尽全力，这十分少见。看着想要提出疑问的我，北斗小姐稍微想了想便继续说了下去。





亾v_hok0056
亂杉村北斗亃
「大小姐她……似乎在烦恼自己前行的道路是否正确。因为做了这种不符合父母意愿的事情，所以感到了迷茫」
^chara05,file5:00











亾v_hok0057
亂杉村北斗亃
「光是你和瑞穗大人一同生活，便驱散了那些迷茫。这并不是什么用不用在意的事情」
^chara05,file5:04





　说实话，能被这么说我很开心。不过……果然，我并没做什么值得称赞的事情。




亾v_asa1471
亂小仓朝日亃
「我作为瑞穗大人的朋友，只想成为大人的力量，仅此而已」
^face,file:朝日/ASA_F_5_0_00





亾v_hok0058
亂杉村北斗亃
「没想到……居然在这东京，能够遇到花之宫需要的人才啊」
^chara05,file5:00





亾v_hok0059
亂杉村北斗亃
「若是遵从星星的指引早些发现你的话，或许就能成为服侍大小姐的左右手了」
^chara05,file5:04




亾v_asa1472
亂小仓朝日亃
「非、非常感谢……」
^face,file:朝日/ASA_F_5_0_23





　如果被认为是必不可少的话，我的幸福则是作为女仆的人生了……也不能这样想。





亾v_hok0060
亂杉村北斗亃
「过于热衷挖墙脚的话，会被露娜大人责骂的吧……那么，我差不多也该走了」
^chara05,file5:00




亾v_asa1473
亂小仓朝日亃
「北斗小姐，瑞穗大人在何处？」
^face,file:朝日/ASA_F_5_0_07





亾v_hok0061
亂杉村北斗亃
「在庭园里，因为待在房间里无法平复激动的心情」
^chara05,file5:03





亾v_hok0062
亂杉村北斗亃
「自从和你相遇之后……瑞穗大人有时，会表现出这个年龄段的少女的样子。对于这一点，我也暗中感到高兴」
^chara05,file5:04





　北斗小姐用食指抵着嘴唇，做出请保密的动作。我也模仿她，约定不告诉别人，便和她分开了。





^sentence,fade:rule:500:僽儔僀儞僪_墶:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara05,file0:none
^music01,file:none






^sentence,fade:rule:500:僽儔僀儞僪_墶:$00
^bg01,file:bg/BG30b





　在去庭园的路上，我一直感觉到自己的胸口在跳动。
^se01,file:SE766,loop:true,vol:20





　教室里的设计选拔结束时，瑞穗大人并没有流露出多少喜悦之情……不过，我能明白她在抑制自己的心情。





^sentence,fade:rule:500:wipe_06:$00
^message,show:false
^bg01,file:bg/BG_wh







^sentence,fade:rule:500:wipe_06:$00
^bg01,file:bg/BG02b











　夕阳浸染着周围的景色，站在其中的她发觉了我的到来，然后回过头。











亾v_miz0300
亂花之宫瑞穗亃
「朝日……工作结束了吗？」
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:0_,file5:00,x:$center
^music01,file:BGM14




亾v_asa1474
亂小仓朝日亃
「之后正要准备晚餐。在那之前，稍微有点空」
^face,file:朝日/ASA_F_5_0_07
^se01,vol:0,time:5000





亾v_miz0301
亂花之宫瑞穗亃
「呵呵……露娜一直都在休息，朝日也休息下不就好了」
^chara04,file5:04




亾v_asa1475
亂小仓朝日亃
「我……刚开始，觉得女仆的工作很辛苦。但逐渐也喜欢上活动活动身体的感觉了」
^face,file:朝日/ASA_F_5_0_00





亾v_miz0302
亂花之宫瑞穗亃
「嗯……能够娶了你的人，一定会很幸福呢，虽然我并不想把你送给男人」
^chara04,file5:00





亾v_miz0303
亂花之宫瑞穗亃
「我这么说……朝日会觉得奇怪吗？」
^chara04,file4:2_




亾v_asa1476
亂小仓朝日亃
「不……我有时也会自我考虑」
^face,file:朝日/ASA_F_5_0_00




亾v_asa1477
亂小仓朝日亃
「作为仆从对主人尽心尽力，同时还追逐着自己的梦想，我觉得那很棒」
^chara04,file4:0_
^face,file:朝日/ASA_F_5_0_06





亾v_miz0304
亂花之宫瑞穗亃
「为此，不能一心二用，不能喜欢上任何人……心里面这么决定了吗？」
^chara04,file4:1_,file5:01




亾v_asa1478
亂小仓朝日亃
「现在……是啊，我想的确应该那样做」
^face,file:朝日/ASA_F_5_0_03





　被凑告白的时候也很平静，就算觉着她很可爱，心里面也不会有所动摇。
^chara04,file5:10





　我从那时候开始……比起恋爱这种事，更想拼命地隐藏身份。





　但是如今……如今，有所不同了。在我心中，瑞穗大人的存在……日益增长。





亾v_miz0305
亂花之宫瑞穗亃
「那……朝日，能一直做我的挚友吗」
^chara04,file4:0_,file5:14





　但是『[rb,我,僕]』的思想，被她的那句话封住了。是的……在我们之间是不能有『喜欢』这种恋爱感情的。





亾v_miz0306
亂花之宫瑞穗亃
「我有些……担心。要是我总是对你说喜欢的话……同为女生，感觉会让大家担心的」
^chara04,file5:03





亾v_miz0307
亂花之宫瑞穗亃
「我并不是那种想法……我只是希望能是那种毫无顾忌、能够敞开心扉的关系」
^chara04,file5:16




亾v_asa1479
亂小仓朝日亃
「瑞穗大人……」
^face,file:朝日/ASA_F_5_0_19





　我并没有能够回应她心意的资格，但若是发誓，继续用谎言掩饰下去的话……
^chara04,file4:2_,file5:18





　『小仓朝日』便能够回应瑞穗大人的心意。





亾v_miz0308
亂花之宫瑞穗亃
「或许……对你来说，这种心意会成为负担。但是……我……」
^chara04,file5:16





　因为是同性……以为是同性，所以瑞穗大人的感情是无比纯洁美丽的。





　若是约定好不去玷污那份感情的话，我就能从内心中萌发的感情那里移开目光了。





　不过，面对如此暧昧不清的恋情，我并不想给瑞穗大人的心里留下任何伤痕……而这份感情，则会让我做出抉择。




亾v_asa1480
亂小仓朝日亃
「并不认为那是负担……瑞穗大人能够说到这个份上，我感到很荣幸」
^face,file:朝日/ASA_F_5_0_25




亾v_asa1481
亂小仓朝日亃
「我是露娜大人的女仆，要是这样您也不嫌弃的话……我……」
^face,file:朝日/ASA_F_5_0_29





　说出这之后的话是需要勇气的。我快要控制不住自己的感情了，喉咙几乎已发哑。
^chara04,file5:12
^music01,file:none
^se01,file:SE766,vol:50,time:5000,delay:0





　我直到现在都没能发现。





　当初，要和我成为朋友的她。
^chara04,file4:0_,file5:13





　对视我为特别存在的……瑞穗大小姐。




亾v_asa1482
亂小仓朝日亃
「能够……将我称为瑞穗大小姐的挚友吗？」
^face,file:朝日/ASA_F_5_0_29





　感觉若是再延长一刻，自己的心就像是要碎裂一般。我在回望与她的回忆之前，说出了无法回头的誓言。





亾v_miz0309
亂花之宫瑞穗亃
「……朝日……！」
^chara04,file4:2_,file5:14







^message,show:false
^chara04,file0:none
^se02,file:SE216





　失去力气的身体，在被抱紧后恢复了知觉。
^se02,file:none





　在装饰着夏日的夜蝉声之中，在温柔地吹过庭园的夜风之中，我……被重要的人抱在怀里。






^sentence,fade:rule:500:wipe_08:$00
^message,show:false
^bg01,file:bg/BG_wh
^music01,file:BGM41
^se01,file:none,time:5000





^sentence,fade:rule:500:wipe_08:$00
^bg01,file:none
^bg03,file:ev/MIZ06A





　她的面容近在咫尺，在树叶缝隙中洒漏的阳光下，那双眼睛好似燕尾蝶的羽毛般美丽通透。





　相互触碰的胸口，传来阵阵温暖。那份女性般的柔软，完全地包容了我。





亾v_miz0310
亂花之宫瑞穗亃
「能够……称我为你的挚友吗？」




亾v_asa1483
亂小仓朝日亃
「一直以来……我都感受到瑞穗大人如此接纳我。我对那份感情，无法做出明确的回应」





亾v_miz0311
亂花之宫瑞穗亃
「是的……那么，只有我对你……」




亾v_asa1484
亂小仓朝日亃
「并不是那样。我对瑞穗大小姐……」





　表达女生之间友爱的时候，该怎么说才好……我并不清楚。但是眼下的我，只能想到一点。




亾v_asa1485
亂小仓朝日亃
「我……爱慕着瑞穗大小姐您」





亾v_miz0312
亂花之宫瑞穗亃
「这不是梦吧……我真的没有，感觉到累而在房间睡觉吧……？」





　越是害怕这是梦境，越是感到喜悦。想到这一点，抱着她的手就情不自禁地颤抖。






^message,show:false
^bg01,file:bg/BG02b
^bg03,file:none





　所以，我将手搭在瑞穗大人的肩上以拉开距离，摆出没有挚友之外的心思的样子。
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:M_,file3:3_,file4:0_,file5:11




亾v_asa1486
亂小仓朝日亃
「这并不是梦。我听说瑞穗大人在屋子里平静不下来，便来到了这里」
^face,file:朝日/ASA_F_5_0_18





亾v_miz0313
亂花之宫瑞穗亃
「是北斗吗……告诉朝日你这些的啊。之后得向她道谢呢」
^chara04,file4:1_,file5:10





亾v_miz0314
亂花之宫瑞穗亃
「抱歉……太激动了，突然就抱住你。明明是我说希望你不要误会的」
^chara04,file5:13




亾v_asa1487
亂小仓朝日亃
「没……大家，都心知肚明的哦，都了解瑞穗大人的人品」
^face,file:朝日/ASA_F_5_0_06





亾v_miz0315
亂花之宫瑞穗亃
「之前……我曾说过『存在不纯洁的感情』，这也包括在内吗？」
^chara04,file4:1_,file5:06




亾v_asa1488
亂小仓朝日亃
「为了实现目的而加油努力，我并不觉得那不纯洁」
^face,file:朝日/ASA_F_5_0_00





亾v_miz0316
亂花之宫瑞穗亃
「是、是吗……要是这样的话，感觉自己在苦恼的事情就失去意义了……」
^chara04,file5:03





　瑞穗大人羞涩地扭转了气氛，发觉自己脸红而捂住脸颊的表情，很可爱。
^chara04,file2:S_





亾v_miz0317
亂花之宫瑞穗亃
「今天……对我来说，是一个值得纪念的日子。被露娜和大家认可了设计，还有……」
^chara04,file5:00




亾v_asa1489
亂小仓朝日亃
「我们在真正意义上，成为了挚友的日子……呢」
^face,file:朝日/ASA_F_5_0_18





亾v_miz0318
亂花之宫瑞穗亃
「是的……这一天，这个地方，我会永远铭记在心的」
^chara04,file5:14





亾v_miz0319
亂花之宫瑞穗亃
「如果，你能穿着我做的衣服，登上菲利展的舞台……还能，再来到这里和我一起分享喜悦吗？」
^chara04,file4:0_,file5:13




亾v_asa1490
亂小仓朝日亃
「会的……约好了」
^face,file:朝日/ASA_F_5_0_18





亾v_miz0320
亂花之宫瑞穗亃
「谢谢你……朝日，能拉勾勾吗？」
^chara04,file4:2_





　瑞穗大人伸出了小拇指，两人的手指缠在一起，瑞穗大人便略举高了手。
^chara04,file2:M_,file4:2_,file5:14





亾v_miz0321
亂花之宫瑞穗亃
「拉钩上吊一百年不许变。谁要是说谎……朝日就由我家接手了」
^chara04,file5:00




亾v_asa1491
亂小仓朝日亃
「诶……那、那是……」
^face,file:朝日/ASA_F_5_0_35





亾v_miz0322
亂花之宫瑞穗亃
「呵呵……玩笑话。朝日是不会破坏约定的嘛」
^chara04,file5:04





　看着她开心地笑着，我……比起之前，更加需要用女装掩饰自己。我的脑海里，全是这件事。





　更何况如果说谎的话，那么现在正在此地的我本身就是谎言的产物。
^chara04,file4:0_,file5:00





　瑞穗大人不需要知道真相……因为对她来说，需要的是『小仓朝日』。
^chara04,file0:none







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
