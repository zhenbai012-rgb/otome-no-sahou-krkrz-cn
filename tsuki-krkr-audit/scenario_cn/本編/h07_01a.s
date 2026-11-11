@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"秘密的会谈","7月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG01a","嶗彫楬ルナ乛花之宮瑞穂乛柳ヶ瀬湊乛ユルシュール乛名波七愛乛サーシャ乛悪懞北斗"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊乕僔儑儞/僔儍僢僞乕僆乕僾儞廲
^bg01,file:bg/BG01a



















































^music01,file:BGM01





　进入暑假之后房子里安静了许多，因为大家只在吃饭喝茶的时候才能碰面。





　各位小姐不是待在工作室就是待在自己的房间里，或者陪同去买设计必需的东西。我也陪着露娜大人出去了几次。





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG08a





　露娜大人在减少每天完成的张数，一边仔细斟酌一边选出用来展示的设计。算是磐石般的体制了。





亾v_lun0712
亂樱小路露娜亃
「现在，什么时间了……？」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:01




亾v_asa1378
亂小仓朝日亃
「啊……是，11点53分，快到午餐的时间了呢」
^face,file:朝日/ASA_F_5_0_00





亾v_lun0713
亂樱小路露娜亃
「我呢，这可不是意气用事哦」
^chara01,file5:02




亾v_asa1379
亂小仓朝日亃
「诶……突然间，这是怎么了？」
^face,file:朝日/ASA_F_5_0_16





　露娜大人停下了握着铅笔的手，看向这边。因为我在考虑着午餐菜单的事情，所以没能立刻联想到什么。





亾v_lun0714
亂樱小路露娜亃
「不……我只是在想，虽说我们互为对手，但像这样在彼此之间竖起高墙，看起来是不是像小孩子之间怄气呢」
^chara01,file4:0_,file5:01




亾v_asa1380
亂小仓朝日亃
「我并不这么认为，必须要有紧张感，才能做出更好的东西」
^face,file:朝日/ASA_F_5_0_07





亾v_lun0715
亂樱小路露娜亃
「你意外地……了解了竞争社会的原理呢。你的人生到底是怎么度过的呢，我很感兴趣呢」
^chara01,file4:2_




亾v_asa1381
亂小仓朝日亃
「是、是……您能这么说就是我的荣幸了」
^face,file:朝日/ASA_F_5_0_23





　胜负这种事情，是从我出生之时就追在我身后的现实。





　不过面向菲利展组队的话，比起竞争来，团队合作更重要吧。那种事，我可以给大家提些意见呢……





亾v_lun0716
亂樱小路露娜亃
「啊啊，不。也不是说要你和我一起烦恼的意思」
^chara01,file5:00





亾v_lun0717
亂樱小路露娜亃
「迄今为止，和其他人在一起的时间里我的脑子到底是做了多少无用功。看来有必要聊一聊」
^chara01,file4:0_




亾v_asa1382
亂小仓朝日亃
「您的意思是……就算由我向大家说也……」
^face,file:朝日/ASA_F_5_0_07





　可以吗，在我说完之前，露娜大人在停了1小时都没画的设计图上，描上了巨大的万能曲线尺。











亾v_lun0718
亂樱小路露娜亃
「把所有人叫来。我也差不多看腻你那张脸了」
^chara01,file4:2_





　虽然有些言语过分，不过对现在的我而言，算是知道了那是露娜大人特有的遮羞方式。





^sentence,fade:rule:300:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,file0:none
^music01,file:none







^sentence,fade:rule:300:wipe_14:$00
^bg01,file:bg/BG31a
^music01,file:BGM13





　出乎意料，各位大小姐都对我和露娜大人的提案表示很高兴……大家回答两声后就从房间里走了出来，聚集在餐厅里。





亾v_ufj0465
亂尤希尔亃
「就算是竞赛，一直对着画也会变得消极啊。无论何事都优雅相对，才能创造出优秀的作品」
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:1_,file5:04





亾v_sbj0043
亂萨莎亃
「无法放松就无法创造美。换句话说，我们风光散尽也就是个漂亮的装饰品而已」
^chara02,x:$c_right,time:300
^chara03,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:00,x:$c_left




亾v_asa1383
亂小仓朝日亃
「萨莎小姐，才不是装饰品哦」
^face,file:朝日/ASA_F_5_0_00





亾v_sbj0044
亂萨莎亃
「对，我就是在等这个。只有美丽的我和大小姐两个人的话，就缺少吐槽的人了。每天过着不经意说出露娜大人和朝日的名字，就得害羞地捂住嘴的日子」
^chara03,file5:03





亾v_ufj0466
亂尤希尔亃
「你、你在说些什么啊。不要随便把别人想成傲娇好吗？」
^chara02,file5:15





亾v_miz0232
亂花之宫瑞穗亃
「没有朝日在身边我也没办法安心，不停地叹气……回过神来写下不少忧郁的文字呢」
^chara02,x:$center,time:300
^chara03,x:$left,time:300
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:1_,file5:06,x:$right





　无意识间写出忧郁的文字真是厉害呢。话说现在可不是感叹的时候。





亾v_lun0719
亂樱小路露娜亃
「虽然这样说显得我小家子气，不过明明是在我的地盘，一介女仆倒成了精神支柱是怎么回事。给我说清楚，朝日」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:0_,file5:03
^chara02,file0:none
^chara03,file0:none
^chara04,file0:none





亾v_min0754
亂柳之濑凑亃
「这事啊，该说无可奈何吧，因为是朝日啊」
^chara01,x:$c_left,time:300
^chara05,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:3_,file4:0_,file5:04,x:$c_right





　虽说得适应这种情况，不过每次凑的说话方式都让我心跳不已……只有在这种时候，我才希望能有哥哥大人那样钢铁般的心脏。





亾v_min0755
亂柳之濑凑亃
「哈——不过总觉得安下心来了。只有在吃饭的时候大家才能碰面呢，特别是露娜」
^chara05,file5:00





亾v_lun0720
亂樱小路露娜亃
「我待在房间里的时候，也没有特别寂寞啊。画设计图的时候自然就忘记了时间」
^chara01,file4:2_,file5:00











亾v_nan0097
亂名波七爱亃
「切……那你们就不要做些多余的事情啊。要不是你们叫我们来，我是打算让大小姐『啊——』张嘴的啊，给我点气氛啊。我这边本来从昨天开始就被微妙地冷落了呢」
^message,show:false,fontsize:8:8
^chara01,file0:none
^chara06,motion:傉傞傉傞,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:08,show:true,x:$c_left




亾v_asa1384
亂小仓朝日亃
「七爱小姐这么精神比什么都好。请注意不要中暑哦」
^message,fontsize:24:24
^face,file:朝日/ASA_F_5_0_07
^chara05,file5:03





亾v_nan0098
亂名波七爱亃
「要是以为我体质虚弱，那就大错特错了，压制住小仓小姐的力气我还是有的」
^chara06,file5:03





亾v_lun0721
亂樱小路露娜亃
「喂，吃饭的时候不要拌嘴。这之外的时间，对朝日做什么都没关系」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:08,show:false
^chara05,file5:07





亾v_min0756
亂柳之濑凑亃
「好了，STOP。七爱，朝日是在关心你，好好地道个歉」
^chara05,file4:1_,file5:03,x:$center,time:500,move:linear,movepow:50





　被凑这么一说，名波小姐一动不动地看了会后，慢慢地把头转到了这边……多么恐怖的迫力啊。
^chara05,x:$c_right,time:500,move:linear,movepow:50





亾v_nan0099
亂名波七爱亃
「这份恩情总有一天我会报答的，直到下一代」
^chara06,file5:05




亾v_asa1385
亂小仓朝日亃
「不，不用放在心上啊……我也没做什么。趁着还没凉掉，请注意保暖」
^face,file:朝日/ASA_F_5_0_05
^chara05,motion:傉傞傉傞,file5:07





亾v_nan0100
亂名波七爱亃
「我在大小姐坐过的椅子上取暖呢」
^chara06,file5:10





亾v_min0757
亂柳之濑凑亃
「屁、屁股就会……我没注意的这会儿就变成这样了，真是的。因为这也太奇怪了」
^chara05,motion:傉傞傉傞,file5:18





　凑想都没想就站了起来，像是在意臀部般地整了整裙子。名波小姐看到这幅景象之后，犹如少女般羞红了脸……这个人的爱是真心的。





亾v_hok0036
亂杉村北斗亃
「某个把高山当作神来信仰的部落，流传着这么一句话。在山里遭难的时候，最后依靠的温暖，便是人的体温」
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:0_,file5:00,x:$c_left
^chara05,file0:none
^chara06,file0:none
^chara07,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:00,x:$c_right





亾v_miz0233
亂花之宫瑞穗亃
「那时候最好裸体相拥呢。若是我和朝日遭难了，也打算毫不犹豫地那样做」
^chara04,file4:1_,file5:04











亾v_nan0101
亂名波七爱亃
「…………」
^chara06,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:10,show:false





亾v_min0758
亂柳之濑凑亃
「七爱，说不出名言就不要一声不吭地打手了。瑞穗也过于大胆了，就算是朋友也该有点羞耻心吧」
^chara05,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:3_,file4:0_,file5:03,show:false





亾v_lun0722
亂樱小路露娜亃
「看样子，瑞穗会毫不犹豫地那么做，接着我家的女仆也会顺水推舟吧」
^chara01,show:true,x:$center,time:0
^chara04,file0:none
^chara07,file0:none,x:$center




亾v_asa1386
亂小仓朝日亃
「我给您那种留下了那种印象么……我明白了，我会努力的」
^face,file:朝日/ASA_F_5_0_17





亾v_min0759
亂柳之濑凑亃
「想象力丰富的朝日酱，总会考虑很多东西吧？如果真的遭难了之类的」
^chara05,file4:1_,file5:04





　凑说得没错，也暗地牵制着身为男性的我。不过裸体相拥肯定会暴露真身，实在不能轻易想象。





亾v_ufj0467
亂尤希尔亃
「说到高山，在我的故乡都是些举世闻名的山峰的说，虽然偶尔也有恐怖的地方」
^chara01,x:$c_left,time:300
^chara02,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:0_,file5:04,x:$c_right





亾v_sbj0045
亂萨莎亃
「登山和追求美丽有异曲同工之妙呢，就是登上顶点，也会向往更加危险的高处」
^chara01,x:$left
^chara02,x:$right
^chara03,file0:サーシャ/,file1:SBJ_,file2:S_,file3:0_,file4:0_,file5:00,show:true,x:$center





　萨莎小姐摆出如同雕像般的姿势这么说道。设计也是这样呢……常常得挑战自己的极限。





亾v_lun0723
亂樱小路露娜亃
「无论在场的哪位都有着各自的顶点。那么，考虑之后的事情还为时过早呢」
^chara01,file5:00





亾v_sbj0046
亂萨莎亃
「您所言极是。说了些为时过早的话……在下错了」
^chara03,file5:03





亾v_miz0234
亂花之宫瑞穗亃
「萨莎，是『抱歉』。搞得跟像武士阶级说话似的」
^chara01,x:$left,time:300
^chara02,x:$right,time:300
^chara03,show:false
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:0_,file5:01,x:$center





亾v_ufj0468
亂尤希尔亃
「帮助我家的女仆取得教育，真是感谢呢」
^chara02,file4:1_,file5:00





亾v_miz0235
亂花之宫瑞穗亃
「不是取得，是『得到』……但是，你还真的很努力呢。做得很好，尤希尔」
^chara01,file5:09
^chara04,file5:04





亾v_ufj0469
亂尤希尔亃
「是啊，我的确了不起。不管怎么说，我作为设计师留名青史了呢。首先，我自己编集了维基媒体呢」
^chara02,file4:1_,file5:04





　尤希尔大人咳嗽了一下，接着挺起了那形状姣好的胸脯。露娜大人缩了缩肩膀扭过头来，我们相视一笑。





亾v_lun0724
亂樱小路露娜亃
「顺便一提，随便改写维基是违规的哦。你的那一页可是被删除了呢」
^chara01,file5:01





亾v_ufj0470
亂尤希尔亃
「的说——！？」
^chara02,motion:忋偪傚偄,file5:08
^se01,file:SE135





　而且露娜大人对网络上的要求很严厉。萨莎小姐支撑着犯了贫血的尤希尔大人，低下头摆着美丽的姿势。
^chara01,file0:サーシャ/,file1:SBJ_,file3:0_,file4:0_,file5:04
^chara02,file2:M_,file5:06,show:true,x:$c_right
^chara04,show:false
^se01,vol:0,time:0





^sentence,fade:rule:500:wipe_14:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^chara02,show:false







^sentence,fade:rule:500:wipe_14:$00
^bg01,file:bg/BG04a





　饭后，连着午后的下午茶时间也一并渡过了，各位大小姐们果断地转换了心情回到了制作中。





　我领会到了女孩子们把谈话作为能量之源这件事情。要不是时间有限，一定还能谈得更起劲吧。





亾v_miz0236
亂花之宫瑞穗亃
「露娜，能占用点时间吗。有些话想两人单独说下」
^chara04,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:1_,file5:00,show:true,x:$center





亾v_lun0725
亂樱小路露娜亃
「嗯……真稀奇呢，悄悄话吗？终于要把朝日拐去自己家之类的这种话吗。我可不会让你得逞哦」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:0_,file5:00,show:true,x:$c_left
^chara04,x:$c_right,time:300





亾v_miz0237
亂花之宫瑞穗亃
「呃……露娜你，果然有的时候十分敏锐呢。和朝日有关的事情，这点你猜对了呢」
^chara04,file5:03




亾v_asa1387
亂小仓朝日亃
「我吗？还请吩咐」
^face,file:朝日/ASA_F_5_0_07





亾v_lun0726
亂樱小路露娜亃
「不不，瑞穗是想先和我说话，要尊重她的想法」
^chara01,file5:01




亾v_asa1388
亂小仓朝日亃
「是、是……我明白了。那么，我便在外面等候」
^face,file:朝日/ASA_F_5_0_00





亾v_miz0238
亂花之宫瑞穗亃
「谢谢，朝日。对不起，虽然我也想让你一起听，不过面对面地说有些害羞……」
^chara04,file5:00





亾v_hok0037
亂杉村北斗亃
「知礼慎行的美德，即使在我们部落也会被赞颂。各位小姐，我们等会再见」
^chara01,x:$left
^chara04,x:$right
^chara07,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:00,show:true





　北斗像个管家般行了一礼走开了。露娜大人和瑞穗大人，也跟着走远了……大概，是要去露娜大人的房间谈话吧。
^chara01,file0:none
^chara04,file0:none
^chara07,show:false





　我该怎么办呢……总之一边打扫一边等候吧。







^sentence,fade:cut,wait:click:2000
^message,show:false
^bg04,$base_bg,pri:900,file:motion/僔儍僢僞乕廲,rep0:bg/EC01
^music01,file:none





^sentence,fade:catch
^effect,clear:def
^bg01,file:none
^bg04,file:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
