@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"成为我的○○○吧","7月中旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG26d","大蔵衣遠／拞擭抝惈"
\if,ResultBtnInt[0]==1\then
	
	\scp,sys	\lk,0
	\sub,@@!Avg_Create





	^sentence,wait:click:2000





	\sub,@@!Avg_Free





	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset






































































^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG26d





　被樱公馆赶出来的我，在夜晚的青山里一个人走着。





　目前想回到里想奈那里去，但是忘记借樱小路家的手机了。





　原来用的手机充电器的线断了，充不了电。
^music01,file:BGM32,time:2000





　当然，身无分文。





　这样下去可不行。大晚上的拿着这么大的行李，一个人走在这种地方，会被警察盘问的。







^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/bg_wh





^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG25d




％v_yuu0235
【小仓朝日＠大藏游星】
「哈哈」
^face,file:大蔵遊星/ASA_F_6_1_04







^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/bg_wh





^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG24d




％v_yuu0236
【小仓朝日＠大藏游星】
「哈哈」
^face,file:大蔵遊星/ASA_F_6_1_12





　虽然想着到了车站前总会有办法的，但是这个时间末班车都走了……





　我不知如何是好。





^sentence,fade:rule:300:wipe_01:$00
^bg02,file:bg/BG_bl
^chara01,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:01





　要是警察多管闲事，让哥哥过来接我的话……





^sentence,fade:rule:300:wipe_02
^bg02,file:none
^chara01,file0:none





　至少这个、至少这个必须得避免……是的。





　晚上的涩谷也有很多行人，就算我这样一个人走着也不会看上去很奇怪。




％v_yuu0237
【小仓朝日＠大藏游星】
「是啊，涩谷，走吧」
^face,file:大蔵遊星/ASA_F_6_1_04







^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/bg_wh





^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG27d




％v_yuu0238
【小仓朝日＠大藏游星】
「哈哈」
^face,file:大蔵遊星/ASA_F_6_1_13





　涩谷确实有很多人。





　因为今天放暑假了，有很多男男女女，像学生和社会人士也有很多。





　但是拿着这么多行李的人也不是很多啊。





　而且，这么疲惫的面孔――





　在这条街上，无论谁都是很快乐的样子――





　――哪儿都没有属于我的地方。





％v_x023001
【中年男性＠无家的孩子】
「小哥」





　褐色皮肤，穿polo衫的大叔和我打了声招呼。





％v_x023002
【中年男性＠无家的孩子】
「小哥，要坐电车吗」





　真遗憾，碰到抢钱的无赖了。




％v_yuu0239
【小仓朝日＠大藏游星】
「不好意思……我没有钱」
^face,file:大蔵遊星/ASA_F_6_1_12





％v_x023003
【中年男性＠无家的孩子】
「啊？没钱？」





％v_x023004
【中年男性＠无家的孩子】
「啊啊，难道说小哥你离家出走」





　如果有这么好的选择的话就好了，但是我的确无家可归。





　又到我照顾里想奈了，这次我就试试啥也不做就混日子会怎么样。




％v_yuu0240
【大藏衣远】
「…………」
^face,file:大蔵遊星/ASA_F_6_1_03





％v_x023005
【中年男性＠无家的孩子】
「那样的话要不要跟我来啊？只有纸箱哟，哈哈」




％v_yuu0241
【小仓朝日＠大藏游星】
「好的……」
^face,file:大蔵遊星/ASA_F_6_1_12





％v_x023006
【中年男性＠无家的孩子】
「啊？」




％v_yuu0242
【小仓朝日＠大藏游星】
「那就拜托了」
^face,file:大蔵遊星/ASA_F_6_1_04





　侍奉什么人的话会很开心，或许我正适合干这种事。





　在樱公馆每天都太开心了，忽然失去了一切就变得很空虚。





　对不起，为了能保持微笑，请给我点逃避现实的空间。




％v_yuu0243
【小仓朝日＠大藏游星】
「我虽然看上去这副样子，但是很擅长料理和做家务。曾经有段时间在个很好的家庭做过仆人」
^face,file:大蔵遊星/ASA_F_6_1_07





％v_x023007
【中年男性＠无家的孩子】
「啊是嘛，好厉害的小哥啊。这么说来，你好香啊」




％v_yuu0244
【小仓朝日＠大藏游星】
「我会全心全意为您服务的」
^face,file:大蔵遊星/ASA_F_6_1_06





％v_x023008
【中年男性＠无家的孩子】
「哦哦是嘛是嘛。可是小哥，你怎么这么可爱呢」





　啪地拍了下我的屁股。从今天起这个男人就是我的新主人……






^chara01,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:06
^music01,file:none





％v_aeo3019
【大藏衣远】
「混蛋你在干什么」




％v_yuu0245
【小仓朝日＠大藏游星】
「诶」
^face,file:大蔵遊星/ASA_F_6_1_16
^se01,file:SE134





　诶。
^se01,file:SE811





　诶诶诶。
^se01,file:SE811





　诶诶诶诶诶诶。
^se01,file:SE812





　为什么哥哥会在这儿，老天爷尽然要考验我到这种程度。
^music01,file:BGM05





％v_aeo3020
【大藏衣远】
「尽管你在末端，但是好歹是个大藏家的人，竟敢在大庭广众之下出洋相……垃圾！」
^chara01,file5:09





％v_x023009
【中年男性＠无家的孩子】
「你个混蛋干嘛！作为主人，我可不允许你斥责我这么可爱的孩子啊！」





^sentence,fade:rule:2000:wipe_09:$00,wait:click:2000
^bg02,file:bg/BG_wh
^bg04,file:effect/廤拞慄1
^chara01,show:false
^se02,file:SE031







^sentence,fade:cut
^effect,motion:フラッシュ点滅2
^bg02,file:none
^chara01,file2:L_,file5:07,show:true
^se01,file:SE071





％v_aeo3021
【大藏衣远】
「你个畜生――！」
^message,fontsize:36:36





^sentence,fade:cut
^bg04,file:none







^effect,motion:フラッシュ点滅
^se01,file:se11_34
^se02,file:none





％v_x023010
【中年男性＠无家的孩子】
「呀啊啊！」




％v_yuu0246
【小仓朝日＠大藏游星】
「啊啊」
^message,fontsize:24:24
^face,file:大蔵遊星/ASA_F_6_1_15





％v_x023011
【中年男性＠无家的孩子】
「呀啊啊！呀啊啊！」
^se01,file:SE111





　新主人弃我而去了。
^chara01,file2:S_,file5:01





％v_aeo3022
【大藏衣远】
「哼，畜生……游星，你也是个垃圾。都堕落到这种程度了，连打你的价值都没有了，混蛋……」
^chara01,file5:03




％v_yuu0247
【大藏衣远】
「…………」
^face,file:大蔵遊星/ASA_F_6_1_12
^se01,file:none




％v_yuu0248
【小仓朝日＠大藏游星】
「是」
^face,file:大蔵遊星/ASA_F_6_1_13




％v_yuu0249
【小仓朝日＠大藏游星】
「这个身体也有点，觉得生在这个世界上，有些累了」
^face,file:大蔵遊星/ASA_F_6_1_13





％v_aeo3023
【大藏衣远】
「嗯？」
^chara01,file5:01




％v_yuu0250
【小仓朝日＠大藏游星】
「有什么工作吗，刚找到收留我的人却被赶跑了」
^face,file:大蔵遊星/ASA_F_6_1_12





％v_aeo3024
【大藏衣远】
「哼，原来如此啊……也行啊，你作为废物还是有点用的。但是看看你这副德性，怎么样都不想用你」
^chara01,file5:04




％v_yuu0251
【小仓朝日＠大藏游星】
「真是非常抱歉，一直保持微笑有点累了」
^face,file:大蔵遊星/ASA_F_6_1_13





％v_aeo3025
【大藏衣远】
「切……」
^chara01,file5:06





％v_aeo3026
【大藏衣远】
「也好，我在日本要呆一个星期，这期间你就伺候我吧」
^chara01,file5:02




％v_yuu0252
【小仓朝日＠大藏游星】
「是的，非常感谢」
^face,file:大蔵遊星/ASA_F_6_1_03











^message,show:false
^bg01,file:bg/BG_bl
^chara01,file0:none
^music01,file:none,time:2000





　就这样，我就再次成为哥哥的侍从了。





　我没有才能，哥哥见我也烦，所以我想他可能很快就到别的地方去了。但是哥哥他这一星期一直在我身旁。





　不过这个稍微平静的一星期，也很快就会结束了。






^message,show:false
^bg02,file:ev/ZZZ09A
^music01,file:BGM34




％v_yuu0253
【小仓朝日＠大藏游星】
「今天的菜单是以镰仓蔬菜为主。主要是直火鸡腿肉排（注：镰仓蔬菜，镰仓农家产的比较高级的蔬菜）」




％v_yuu0254
【小仓朝日＠大藏游星】
「已经把皮去了，我认为比平时吃起来更方面些」





％v_aeo3027
【大藏衣远】
「哼，还跟以前一样，只有饭菜做得比一般人好」




％v_yuu0255
【小仓朝日＠大藏游星】
「是，谢谢您的夸奖」





％v_aeo3028
【大藏衣远】
「但是离我舌头喜欢的味道还是差得远啊，给我记住，我喜欢的完美的味道」




％v_yuu0256
【小仓朝日＠大藏游星】
「是的，明白了……记住？」





　我的工作不是今天就结束了吗？边想边看过去，哥哥正皱着眉头努力地吃着鸡肉。
^bg02,file:ev/ZZZ09B





％v_aeo3029
【大藏衣远】
「前天，一直照顾我的厨师跑了。因为一次料理失误的原因，我拿铁板敲他了，好像对此很不满」





％v_aeo3030
【大藏衣远】
「算上这次的话，专用厨师都换了三次了，况且再调教人适应我的喜好也麻烦……所以游星，你就别从我这儿逃跑哦」





％v_aeo3031
【大藏衣远】
「就算你是个废物，也能够把握我喜欢的食物吧，今天开始侍奉我吧」





　哥哥又狠狠地咬了口鸡肉，滋滋地咀嚼着。




％v_yuu0257
【小仓朝日＠大藏游星】
「请问味道如何啊」





％v_aeo3032
【大藏衣远】
「刚才不是说过了吗，距离我喜欢的还差得远呢」




％v_yuu0258
【小仓朝日＠大藏游星】
「那我就从现在起学习怎样做才会让您喜欢，是不是味道重一点比较好呢，还是说保持食材的原味会比较好呢」





％v_aeo3033
【大藏衣远】
「味道重一点，虽然和美食家那些家伙打过交道，但比起原味我更喜欢重口味的」




％v_yuu0259
【小仓朝日＠大藏游星】
「好的，我明白了」






^bg02,file:ev/ZZZ09C





％v_aeo3034
【大藏衣远】
「不要老让我重复同样的话――你为什么笑」




％v_yuu0260
【小仓朝日＠大藏游星】
「小的时候，哥哥当面教过的事都会在第二次重复的时候让我记住」




％v_yuu0261
【小仓朝日＠大藏游星】
「因此想到小时候的事了，好怀念啊，那一天樱花好美啊」





％v_aeo3035
【大藏衣远】
「哼，好恶心。不过是久违的微笑啊，就这么保持吧」




％v_yuu0262
【小仓朝日＠大藏游星】
「好的。非常感谢，温柔的衣远哥哥」





％v_aeo3036
【大藏衣远】
「将来的日子，怎么使唤你，或者说是否留在我身边，就看到时候是什么情况了」




％v_yuu0263
【小仓朝日＠大藏游星】
「明白了。这个身体将任由您差遣，衣远哥哥」





　说这是奢望也无所谓，能待在让我想起那怀念的日子的您的身边，真是太好了。





　但是我知道他对此感到不爽，结果我什么都没说出口。





【大藏衣远】
「…………」





％v_aeo3037
【大藏衣远】
「对了游星，你那个被叫做母狗的母亲的脸还记得吗」




％v_yuu0264
【小仓朝日＠大藏游星】
「母亲吗？最近随着成长，已经模模糊糊记不太清楚了，但是脸的轮廓却记得很清楚」





％v_aeo3038
【大藏衣远】
「是吗……那当你快忘记的时候，就算勉强，你也要笑着站到镜子前，这就能看到了」




％v_yuu0265
【小仓朝日＠大藏游星】
「我很像我的母亲吗？」





％v_aeo3039
【大藏衣远】
「可以说是一模一样啊……」





　我知道哥哥很讨厌我的母亲，这是个事实。





　但是，又不能让人看出焦躁而歪曲的表情，哥哥肯定这么想的──
^sentence,fade:rule:500:wipe_10:$02
^bg02,file:bg/BG_wh





％v_aeo3040
【大藏衣远】
「哼，令人怀念的日子……吗」
^bg02,file:bg/BG33c,y:256,imgfilter:sepia
^bg04,file:effect/回想_白枠
^chara01,file0:朝日/,file1:ASA_,file2:S_,file3:3_,file4:0_,file5:06,imgfilter:sepia





％v_y090036
「──────」


















^include,last1





^include,last2





^checkpoint,1






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
