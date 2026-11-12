@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"Season in the sun到来（TUBE乐队歌曲《Season in the sun》）","7月上旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG02a","嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／花之宮瑞穂／山吹八千代／儊僀僪俙"
\if,ResultBtnInt[0]==1\then
	\scp,sys	\lk,0
	\sub,@@!Avg_Create
	^include,allset
	\cal,AVG_SceneOnSkip=1
	\jmp,@@SecneBack
\end











\end











^include,allset

































































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲,wait:click:2000
^bg01,file:bg/寧愗傝懼傢傝夋柺_07寧





^sentence,fade:cut,wait:click:1500





^sentence,fade:overlap:800
^bg01,file:bg/BG_wh





^bg01,file:bg/BG02a










　夏。
^se01,file:SE814




　热季很夏（朝日的卖萌）。才七月出头就那么热了，今年八月会热成什么样啊。
^music01,file:BGM12





％v_y123009
【女仆A】
「啊啊，好热啊。这种天气打扫庭院真是太……啊，朝日？为什么穿冬装？」





％v_y133005
【女仆B】
「诶，大热天穿长袖，而且还是紧身衣裤！？不热吗？真的假的？果然在我家小大姐身边能使痛苦转变为快感？」




％v_asa1229
【小仓朝日】
「啊，不是的，是自己的意愿。我的皮肤虽然不像露娜大人那样但也很脆弱。为了不让皮肤晒伤，所以穿了长袖紧身衣裤」
^chara07,$faceonly_on,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:00,show:false



％v_asa1230
【小仓朝日】
「哪里是痛苦变快感啊，就连露娜大人都会说我热得难受吧」
^chara07,file5:05





％v_y123010
【女仆A】
「嗯，因为热得受不了啊」





％v_y133006
【女仆B】
「光看着你我就出汗了，真是的，好了，要是这样就别管这了，去扫房间吧」




％v_asa1231
【小仓朝日】
「好的，真是非常感谢」
^chara07,file5:06







^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/bg_wh
^message,show:false





^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG03a





　其实并不是皮肤不适，只是不想露出过多，做了对不起锅岛小姐和百武小姐的事情呢。





　穿制服是出于无奈，不过若是可以的话，还是不想露出太多。虽然总算瞒到了今天，但不管怎么说还是个男人的身体。





　我想尽可能地减少有关性别的因素。在这层意味上，夏天是个非常危险的季节。





　因为公馆有空调，所以这身打扮也没啥问题……可要去外面买东西的话就不得不换衣服啊。可以的话我想避免外出。






^chara01,file0:山吹八千代/,file1:YAT_,file2:S_,file3:0_,file4:0_,file5:01





％v_yat3002
【山吹八千代】
「小仓小姐，如果现在手头没活的话，我想拜托你去买东西」





　这个世界果然没那么简单。





％v_yat3003
【山吹八千代】
「大小姐想要Quiry·Maison·Fait·Bon季节限定的水果馅饼。其他的女仆们手头都很忙，所以请小仓小姐去一趟吧（注：指现实中的Quil·Fait·Bon，总店位于静冈，主打产品是季节限定的水果馅饼）」
^chara01,file5:02



％v_asa1232
【小仓朝日】
「我知道了」
^chara07,file5:00






^chara01,show:false





　夏天的衣服质地很薄，被汗浸湿后就会变透明，身体的曲线也会露出来。可穿多了又太热，鱼与熊掌不可兼得。要离开樱公馆的话还是换件衣服吧。






^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/bg_wh
^music01,file:none






^chara02,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:01,x:140
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:1_,file5:01,x:1140
^chara05,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:3_,file4:0_,file5:00,x:815
^chara06,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:0_,file5:00,x:465
^bg01,file:bg/BG04a
^sentence,fade:rule:500:wipe_01:$00





％v_lun3112
【樱小路露娜】
「嗯？」
^music01,file:BGM13





％v_miz3117
【花之宫瑞穗】
「啊！朝日，贵安」
^chara06,file4:2_,file5:04




％v_asa1233
【小仓朝日】
「贵安，各位。是在客厅集合吗？」





　各自的仆从也混杂在客人之中。客厅并不小，但却显得十分拥挤。




％v_asa1234
【小仓朝日】
「啊，各位都在这集合的话，水果小馅饼按照人头来准备可以吗？」
^chara07,file5:06




％v_lun3113
【樱小路露娜】
「啊啊，是朝日去买东西吗。这么热的天，真是辛苦了」
^chara02,file5:00





％v_ufj3086
【尤希尔】
「水果馅饼？买东西？在说什么的说？好像有很股美味的香气啊。顺便您可能知道，瑞士的人们最最最喜欢的美味点心只限于芝士锅和水果馅饼的说」
^chara03,file5:00




％v_asa1235
【小仓朝日】
「是的。露娜大人托我去买季节限定的水果馅饼。Quiry·Maison·Fait·Bon即便在国内也是数一数二的水果馅饼人气店」
^chara07,file5:08

^sentence,fade:cut
^chara03,file5:07


％v_ufj3087
【尤希尔】
「你说什么！我也想吃的说啊！」
^chara03,motion:傉傞傉傞,speed:200





％v_miz3118
【花之宫瑞穗】
「想吃的话，我就和朝日一起去买尤希的那份好了，好期待两个人一起去买东西啊」
^chara06,file4:0_





　唔，和瑞穗大人一起去的话就没办法换成男装了……真是没办法，有些遗憾啊。





％v_ufj3088
【尤希尔】
「哎呀，买东西倒是没有问题，但是瑞穗还是不要吃甜食比较好吧。会直接变胖的吧？会变成伊比利亚之宫瑞穗吧？（注：这里指伊比利亚黑猪，西班牙著名的腊肠火腿都是用这种猪肉制成的）」
^chara03,file4:0_,file5:04

^sentence,fade:cut
^bg03,file:ev/ZZZ06A,x:-640,time:0

^sentence,wait:click:500
^bg03,x:640,time:300,move:inoutquart


^sentence,wait:click:300
^bg03,x:1920,time:300,move:inoutquart
^se01,file:SE049

％v_miz3119
【花之宫瑞穗】
「尤希？请不要再扯出这个话题了好吗？我之后也开始减肥了吧？」
^chara06,file5:03




％v_ufj3089
【尤希尔】
「既然在减肥，那最好不要吃那些多余的东西」
^bg03,file:none,x:640,time:0
^chara03,file5:01





％v_lun3114
【樱小路露娜】
「比起这个，还没有到吃点心的时间吧。朝日，你可以不用按人头来准备」
^chara02,file5:01





％v_ufj3090
【尤希尔】
「嗯嗯，瑞穗的那份买成减肥用的魔芋回来也没有关系」
^chara03,file5:04






^se01,file:SE049




％v_lun3115
【樱小路露娜】
「魔芋也不要带，现在大家好像都要出门」
^chara02,file4:0_





％v_min3037
【柳之濑凑】
「不不不。不是『现在大家要』，而是露娜也被邀请了。夏天的野外鲜花盛开，大家一起去乘凉吧hey man」
^chara05,file5:04





％v_lun3116
【樱小路露娜】
「不好意思，我拒绝，我有预定了，你们就自己去吧。对了，我来介绍一个在上层有最高级泳池的酒店给你们吧」
^chara02,file5:02




％v_min3038
【柳之濑凑】
「呀，虽然我也想去泳池，感觉会很愉快，但是偶尔也想和露娜一起出门哦？不行的话在客厅举办『首届！传说中的吃水果馅饼自由冠军资格赛 ～为容易变胖的少女们而设～』也很好吧？」
^chara05,file4:1_
^se01,file:none











％v_ufj3091
【尤希尔】
「也该适可而止的说！如果举办那种比赛的话，猪穗会被我们排挤的说。再这样把她养肥下去是要闹哪样的说？应该要阻止这样的自虐行为的说！」
^chara03,file5:05








^sentence,fade:cut
^chara06,file5:05

^sentence,wait:click:100
^chara06,x:390,time:100

^sentence,fade:cut
^chara06,pri:545,time:0

^sentence,wait:click:50
^chara06,x:845,ay:50,time:100

^sentence,wait:click:200
^chara06,x:1140,ay:0,time:100

％v_miz3120
【花之宫瑞穗】
「事不过三！啊！面！面！用弹簧垫的面！」
^chara06,motion:傇傞傇傞塱媣,speed:200
^se01,file:SE122,loop:true

^sentence,wait:click:150
^chara03,motion:桴偔,speed:200

％v_ufj3092
【尤希尔】
「好疼的说！好疼的说！其实不是别的地方疼，而是我的心疼啊！只有这回我对你是忠言逆耳的说！」
^chara03,motion:桴偔,speed:200

^chara06,motion:0

^chara03,file0:none
^chara06,file0:none
^se01,file:none
^se02,file:SE019

％v_min3039
【柳之濑凑】
「我就算是变胖也想和露娜一起去玩哟？预定是什么？要我等到你结束吗？」
^chara05,file4:0_

^sentence,fade:cut
^chara02,file4:2_

％v_lun3117
【樱小路露娜】
「我想去画服装设计图。再过一小时，我就打算一个人闷在画室里。不举办水果馅饼大会的话，三个人一起出门也很不错吧？」
^chara02,x:465,time:200
^se02,file:none

　露娜大人的绝对防御墙就是把设计当做理由来拒绝别人。如果把这个拿出来的话，不仅毫无反驳的余地，就连留在公馆内和露娜大人聊天也不行，真是开挂的王牌。

　啊，话说我有种不好的预感。
^chara06,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:2_,file5:01,show:false,x:140,time:0

％v_lun3118
【樱小路露娜】
「对了，因为我没法去，所以朝日，我想让你来替我去陪大家。季节水果馅饼让别人去买吧」
^chara02,file5:01



　哇，果然……诶，等等。这次的地点有些不妙吧。
^chara03,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:1_,file5:01
^chara06,show:true,pri:580





％v_lun3119
【樱小路露娜】
「麻烦就现在去联系这个酒店，去预约总统套房，还有游泳池的使用权也稍带上」
^chara02,file4:0_,file5:00








^se01,file:SE133


　果然是泳池！
^chara03,file5:00
^chara05,file5:07
^chara06,file5:04





％v_lun3120
【樱小路露娜】
「如果房间腾不出来的话找间差不多的也行。嘛，这个时间应该没问题。最好把泳池包下来，因为是夏天，所以不太容易。里面应该都是些有素质的人，所以这方面只要妥协一下就行了」
^chara02,file5:01



　这这这这不行我办不到！在泳池要穿泳衣还要裸体，那个，我是男人，怎么能这样。即使现在我也是小心翼翼不露太多，要在大家面前裸体，这不几乎是在自杀吗——！
^effect,motion:振動継続,value1:10,value2:0
^se01,file:SE221,loop:true




　我全身的毛孔都张得超大，一身的冷汗就跟全身的体液一样多。嘴巴在一张一合，膝盖在颤动，心中在发抖，心跳都停了。
^effect,motion:def



％v_asa1236
【小仓朝日】
「啊啊啊那个那个那个，我没泳装，是个没自信的旱鸭子」
^chara07,file5:14
^se01,file:none





％v_lun3121
【樱小路露娜】
「附近有个卖泳装的店，在那里买就行了。还有，你是为了担任招待和保镖才去的，没必要会游泳。最后也没人会在意你穿泳装的样子，所以不需要有自信」
^chara02,file5:04




　我哑口无言。
^se01,file:SE1010







％v_miz3121
【花之宫瑞穗】
「诶，朝日穿泳装的样子？而且是现在买吗？我来给你选！」
^chara05,file5:12
^chara06,file2:M_,file4:0_,show:true





　这里有在意我的泳装的人，终究逃不过啊。





％v_ufj3093
【尤希尔】
「我也没有泳装，所以我和朝日一起去选的说。我在当地被称为湖之妖精的说，哦呵呵呵呵呵」
^chara03,file5:04





％v_lun3122
【樱小路露娜】
「闭嘴，湖之妖怪」
^chara02,file4:2_,file5:08





％v_ufj3094
【尤希尔】
「反正露娜不会游泳吧？啊啊，嘴硬真是让我愉快的说！朝日？一起去试穿泳衣，然后互相比较的说」
^chara03,file4:0_,file5:09



％v_asa1237
【小仓朝日】
「试衣间是分开的吧！？」
^chara07,file5:10
^se01,file:SE814





％v_ufj3095
【尤希尔】
「当、当然的说。虽然只有，但是没有想到你会那么不愿意的说。都不愿意到眼充血了呢……」
^chara03,file5:06





％v_lun3123
【樱小路露娜】
「真是遗憾啊湖之妖怪。哈哈哈，愉快愉快，干得漂亮朝日」
^chara02,file5:09





　对不起尤希尔大人，我现在无法说出得意忘形的发音，所以没办法遵从您。





　只是，就算不说话，去泳池是变不了的……要想出能够在现在扭转局势的办法……






^se01,file:SE132





　对了，凑！





　就算那两人想去，只要由凑强硬地决定地点的话，或许还有扭转的余地！不，倒不如说以凑的活力可以从容地扭转局势！











％v_min3040
【柳之濑凑】
「泳、泳池吗。是吗，泳装啊。嗯，嘛、嘛，虽然没什么自信……嗯，我也有些期待……吧。毕竟好久没去了」
^chara05,file5:13






^se01,file:SE826





　凑……





％v_min3041
【柳之濑凑】
「顺便说一下之前学校的话题，因为我是同年级里面唯一一个能游到竹生岛的女人，所以我也被称为湖之妖怪啊！（注：竹生岛是琵琶湖北部的一个岛屿，属于滋贺县长滨市管辖）」
^chara05,file4:1_,file5:04

^sentence,fade:cut
^chara03,file5:05

％v_ufj3096
【尤希尔】
「不是『也』的说！我不是妖怪而是湖之妖精的说！」
^chara03,motion:桴偔,speed:200
^se01,file:none





％v_miz3122
【花之宫瑞穗】
「竹生岛……」
^chara06,file5:18





％v_ufj3097
【尤希尔】
「哎呦？瑞穗你怎么了？」
^chara03,file4:1_,file5:07





％v_miz3123
【花之宫瑞穗】
「游到了竹生岛……？竹生岛所在的琵琶湖比尤希本地的湖还要大吧？」
^chara06,file5:08





％v_ufj3098
【尤希尔】
「诶？是这样的说吗？比那个宏伟的日内瓦湖还要广阔的说？」
^chara03,file4:0_





％v_miz3124
【花之宫瑞穗】
「竹生岛距离湖岸有多远？」
^chara06,file4:2_,file5:03





％v_min3042
【柳之濑凑】
「嗯，有6km吧？往返有12km」
^chara05,file5:02


％v_ufj3099
【尤希尔】
「12km……游过去的吗？」
^chara02,file5:07
^chara03,file4:1_
^chara06,file5:07
^se01,file:SE1010





％v_miz3125
【花之宫瑞穗】
「那可真是……虽然有些忌讳，但是被叫成妖怪也没差啊」
^chara06,file5:03

^sentence,fade:cut
^chara05,file4:0_,file5:04

^sentence,wait:click:200
^chara05,motion:桴偔,speed:200

％v_min3043
【柳之濑凑】
「不要那么夸我啊！啊哈哈哈，总觉得好久没游泳了，有点期待啊！」
^chara05,motion:桴偔,speed:200

　我的想法没有传达给凑。凑和那两个人正兴高采烈地聊着，完全没有想要停下来的打算。
^chara02,file5:01
^chara03,file5:00
^chara05,file5:08
^chara06,file2:S_,file5:04
^se01,file:none


　不暴露……倒不如说，我能不能活着回来啊……





％v_lun3124
【樱小路露娜】
「话说得太多了。朝日预约完之后，大家就可以去了」
^chara02,file5:00







％v_min3044
【柳之濑凑】
「嗯……我明白了，谢谢！但是下次露娜也要一起去啊？」
^chara05,file5:00





％v_ufj3100
【尤希尔】
「没错的说？我和朝日在露娜很难看到的地方玩，然后进行劝诱，朝日说不定最后会被我得到手的说？即使毕业了也不会只留在露娜的身边」
^chara03,file5:04





％v_lun3125
【樱小路露娜】
「朝日不是轻浮的女人，毕业之后也是打算留在我身边的」
^chara02,file4:0_





　毕业后我就要变回原来的性别了，所以能不能留在其身边工作要全看露娜大人。





％v_miz3126
【花之宫瑞穗】
「露娜的身边……啊，话说朝日还一起来吗？看起来好像不愿意游泳和穿泳装」
^chara06,file5:01




　哈！瑞穗大人传了一脚好球。拜托名波小姐和萨莎小姐与她们同行，然后我留在露娜大人身边的话，不去泳池的事就能搞定了吧？
^se01,file:SE1009





％v_lun3126
【樱小路露娜】
「朝日是我的代理人，一定要同行，这是命令」
^chara02,file5:01




　但是露娜大人一句话把这件事说死了。
^chara03,file5:01





　说来之前也是……在黄金周的时候，也有似曾相识的一幕。





　暂且把自己的事情放在一边，在大家一起玩的时候，只有露娜大人独自行动……但是我知道，如果我发现这一点，再问出来的话，一定会惹露娜不高兴。



　虽然露娜大人应该没有发觉我正在想的事情，但却皱着眉看向这边。
^chara02,file4:2_,file5:05
^se01,file:none






％v_lun3127
【樱小路露娜】
「朝日，回答呢？」





  就像是要想说「难道该不会要拒绝吧？」一样，露娜大人的语气相当的尖锐。





@@SecneBack






^branch1
^branchjmp





@@C07_01A0_Branch1_1





^message,show:true





^select,和大家一起去游泳,待在露娜的身边
^selectset1
^selectjmp



























^sentence,fade:cut
^bg04,$base_bg,file:motion/僔儍僢僞ー廲,show:false,pri:900,rep0:bg/EC01






^include,僔儍僢僞ー僄儞僪
^sentence,fade:cut,wait:click:2000
^bg04,show:true






^include,僔儍僢僞ー僄儞僪2






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
