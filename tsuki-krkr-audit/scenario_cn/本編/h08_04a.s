@@@AVG\header.s
@@MAIN







^checkpoint,0
^savescene,"夏之花","8月下旬"






\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear





\sub,@@!SceneSkipMenu,,__SSText,"bg/BG01a","花之宮瑞穂／嶗彫楬ルナ／柳ヶ瀬湊／ユルシュール／サーシャ／名波七愛／悪懞北斗／山吹八千代"
\if,ResultBtnInt[0]==1\then
	
	\sub,@@!FilejumpName,self,SelfFileName
	\jmp,ResultStr[0],_RouteFile
	
	
	
	
	
\end











\end











^include,allset







^sentence,fade:anime:$fadefast:傾僯儊ー僔儑儞/僔儍僢僞ー僆ー僾儞廲
^bg01,file:bg/BG01a



















































^music01,file:BGM00





　凑她们回来后过了一个多星期，瑞穗大人还没回来。





　我感觉度日如年，发现自己总是想着她，好不容易才把思绪调整了过来。





^sentence,fade:rule:500:僪僢僩_墶:$00
^message,show:false
^bg01,file:bg/BG_wh







^sentence,fade:rule:500:僪僢僩_拞:$00
^bg01,file:ev/MIZ04A,imgfilter:sepia





　可以敞开心扉的距离，能够无话不谈的对象。那些理所当然的日子，是多么的幸福……





^sentence,fade:rule:500:wipe_01:$00
^message,show:false
^bg01,file:bg/BG_wh






^sentence,fade:rule:500:wipe_01:$00
^bg01,file:bg/BG02a,imgfilter:none





　不知为何，情不自禁就沉浸于感伤之中。我的脑子变得一片空白，麻木地浇着院子里的花。




％v_asa1682
【小仓朝日】
「呼……」
^face,file:朝日/ASA_F_5_0_04





　浇完水后，我用手帕擦着汗水，差不多得开始准备午餐了吧。






^sentence,fade:rule:300:wipe_07
^message,show:false
^bg01,file:bg/BG_bl




％v_asa1683
【小仓朝日】
「……哎呀？」
^face,file:朝日/ASA_F_5_0_13
^music01,file:none





　突然间，视野一片漆黑。我很冷静地掌握了现状……有人，蒙住了我的眼睛。





％v_miz0432
【花之宫瑞穗＠？】
「知道我是谁吗？猜猜看……」





　冰凉的，女生的手。银铃般清脆的声音，在耳边温柔地响起。




％v_asa1684
【小仓朝日】
「瑞穗……？」
^face,file:朝日/ASA_F_5_0_03






^sentence,fade:rule:300:wipe_06
^message,show:false
^bg01,file:bg/BG02a





　在用这双眼睛确认之前，身为挚友的我便深信不疑地说出了那个名字。
^music01,file:BGM04











％v_miz0433
【花之宫瑞穗】
「呵呵……还好吗？」
^chara01,file0:花之宮瑞穂/,file1:MIZ_,file2:S_,file3:3_,file4:0_,file5:04




％v_asa1685
【小仓朝日】
「嗯，托您的福，刚刚到吗？」
^face,file:朝日/ASA_F_5_0_00





％v_miz0434
【花之宫瑞穗】
「是的……总是不让我回东京很困扰啊。还好得到了母亲大人的帮助，悄悄回来了」
^chara01,file5:03





％v_hok0137
【杉村北斗】
「虽说需要准备上学，但对老爷来说……和回家的大小姐度过的每一天，都是无法取代的」
^chara01,x:$c_left,time:300
^chara02,file0:北斗/,file1:HOK_,file2:S_,file3:0_,file4:0_,file5:01,x:$c_right





　这么回事啊……大小姐的父母，大家都或多或少地挂念着自家女儿吧。





％v_miz0435
【花之宫瑞穗】
「而且呢，今天还有个无论如何都要回来的理由」
^chara01,file5:02




％v_asa1686
【小仓朝日】
「理由……？」
^face,file:朝日/ASA_F_5_0_16





％v_miz0436
【花之宫瑞穗】
「今晚有盛大的烟花大会哦，据说从公馆里都能看见，期待已久啊」
^chara01,file5:04





％v_hok0138
【杉村北斗】
「创造暑假最后的回忆。朝日，和大小姐们的预定没问题吗？」
^chara02,file5:04




％v_asa1687
【小仓朝日】
「没事，大家今天都在自己的房间里」
^face,file:朝日/ASA_F_5_0_08





％v_miz0437
【花之宫瑞穗】
「谢谢，我也去和大家说一声。朝日，干完活后一起去吧」





％v_hok0139
【杉村北斗】
「这样好吗，大小姐。再享受一下和朝日重逢的喜悦吧……」
^chara02,file5:00











％v_miz0438
【花之宫瑞穗】
「…………」
^chara01,file4:2_,file5:11





　瑞穗大人朝着我这边看过来，一脸羞涩的模样……连我的脸也发烫了。





％v_hok0140
【杉村北斗】
「我先回屋子去和八千代小姐打个招呼，那么我先走了」





　北斗小姐行了礼后便朝着屋子走去。留下我们两个人，一时间鸦雀无声。
^chara01,x:$center,time:300
^chara02,show:false












　看到对方的身影时，是多么喜悦……不过我和瑞穗大人，都没有表露出来。






％v_miz0439
【花之宫瑞穗】
「就算只是蒙眼睛……我也觉得这太胡闹了，看来还不够啊」
^chara01,file4:2_,file5:13




％v_asa1688
【小仓朝日】
「是啊……请随便吧，瑞穗」
^face,file:朝日/ASA_F_5_0_18





　瑞穗大人向我走来，走到一半时直接飞奔而起，紧紧地抱住了我。
^effect,motion:墶梙傟
^chara01,file2:M_,file4:0_,file5:14
^se01,file:SE_懗傪偮偐傓、怳傝暐偆





％v_miz0440
【花之宫瑞穗】
「朝日……我回来了」
^chara01,file2:M_,file4:0_,file5:10
^se01,file:none




％v_asa1689
【小仓朝日】
「欢迎回来」
^face,file:朝日/ASA_F_5_0_25





％v_miz0441
【花之宫瑞穗】
「我都不知道……你不在身边，是如此的寂寞」
^chara01,file5:13





　瑞穗大人说着说着，眼眶就湿润了。我也感慨万千，心中的情感快要溢了出来。





　我们互相……感受到了这种羁绊。心中很充实，这一点确信无疑。





％v_miz0442
【花之宫瑞穗】
「对朝日念念不忘，结果坐立不安……然后，就回来了」




％v_asa1690
【小仓朝日】
「我很高兴……但是，请不要为了我勉强自己」
^face,file:朝日/ASA_F_5_0_18





％v_miz0443
【花之宫瑞穗】
「勉强什么……这只是我的任性而已，一想到这之后要拜托你做的事情就……」
^chara01,file5:16




％v_asa1691
【小仓朝日】
「诶……拜托？」
^face,file:朝日/ASA_F_5_0_16





　瑞穗大人稍稍远离了我，带着些许恶作剧般的微笑……这种展开是……





％v_miz0444
【花之宫瑞穗】
「我从前就在想……朝日，不太喜欢化妆吧？」
^chara01,file4:1_,file5:06











％v_asa1692
【小仓朝日】
「不、不……那个，我比较喜欢自然点的妆……」
^face,file:朝日/ASA_F_5_0_23
^effect,file:effect/effect01,motion:廲徴寕
^music01,file:none
^se01,file:SE135





％v_miz0445
【花之宫瑞穗】
「那样的确也挺可爱，不过适当地涂些腮红，或是口红……看看是不是适合这种妆容，不也挺好吗？」
^chara01,file5:08
^music01,file:BGM23
^se01,$stop




％v_asa1693
【小仓朝日】
「瑞穗想给我化妆吧……？」
^face,file:朝日/ASA_F_5_0_05





％v_miz0446
【花之宫瑞穗】
「并、并不是想拿你做实验……因为这是必要的流程……」
^chara01,file4:2_,file5:09





　正中靶心，瑞穗大人动摇了……想化妆，却难于直说出来。





％v_miz0447
【花之宫瑞穗】
「朝日……不喜欢我帮你化妆吗？是不是其他人更合适点？」
^chara01,file5:03




％v_asa1694
【小仓朝日】
「不、不。只是有些不好意思，也不知道适不适合自己……」
^face,file:朝日/ASA_F_5_0_05












％v_miz0448
【花之宫瑞穗】
「才不会！」
^effect,file:effect/effect01,motion:廲徴寕
^chara01,file2:L_,file4:0_,file5:05




％v_asa1695
【小仓朝日】
「瑞、瑞穗大人……太近了……」
^face,file:朝日/ASA_F_5_0_05





　瑞穗大人的脸都快贴到鼻尖了。清澈的双眸，映出我那摇摆不定的脸庞。
^chara01,file5:13





％v_miz0449
【花之宫瑞穗】
「画完妆后，形象会为之大变。你所不知道的个人魅力，就由我来挖掘出来」
^chara01,file4:1_,file5:19






^se01,file:SE148,loop:true





　犹如烈火般灼热的视线……热情这种东西，果然能切身感觉到温度啊。





％v_miz0450
【花之宫瑞穗】
「我在那边时，一有空就会想，该画怎样的妆呢……啊啊，于是就变得坐立不安了」
^chara01,file2:M_,file5:04




％v_asa1696
【小仓朝日】
「原来如此……究竟是有多想给我化妆啊」
^chara01,motion:傉傞傉傞
^face,file:朝日/ASA_F_5_0_05
^se01,$stop





　自己知道这不可以，但还是说了出来。瑞穗大人红着脸，也没有否定我的话。





％v_miz0451
【花之宫瑞穗】
「因为一旦开始思考就停不下来了……化妆的那段时间，我就是朝日的造型师嘛」
^chara01,file4:1_,file5:09





　瑞穗大人满脸陶醉地说着……想要成为我的第一名粉丝，看来是真心实意的呢。
^bg02,file:effect/敀壛嶼
^se01,file:SE153




％v_asa1697
【小仓朝日】
「我、我明白了。既然瑞穗都说到了这个份上，那就拜托你了」
^bg02,file:none
^face,file:朝日/ASA_F_5_0_05





％v_miz0452
【花之宫瑞穗】
「听起来有点不情愿……不过真的可以吗？」
^chara01,file4:0_,file5:13




％v_asa1698
【小仓朝日】
「啊哈哈……说起来，真正化妆这还是第一次呢，有些紧张罢了」
^face,file:朝日/ASA_F_5_0_23
^se01,$fadeout,file:none,time:2000





　虽说为了扮成女生做了些基本的派头，但更深层的事情里想奈就没教我了啊……
^chara01,file5:00





　为了更加像女性，化妆是必备的技术。让瑞穗大人教我，并铭记于心吧。





％v_miz0453
【花之宫瑞穗】
「朝日，如果可以的话，我还想给你做个配套的发型……行吗？」
^chara01,file4:2_,file5:04




％v_asa1699
【小仓朝日】
「那、那个不行。我祖母说过发型不能改」
^face,file:朝日/ASA_F_5_0_17





％v_miz0454
【花之宫瑞穗】
「既然你的祖母大人这么说了，那就不改了。朝日……啊啊，越来越优雅了」
^chara01,motion:傉傞傉傞,file5:10





　在这时候搬出祖母大人太卑鄙了啊……我想道。不过能理解我真是谢天谢地。





　不过戴着假发梳头的话很容易暴露呢……我得自己检查下。





^sentence,fade:anime:500:傾僯儊ー僔儑儞/僋儕僢僩
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^music01,file:none







^sentence,fade:anime:500:傾僯儊ー僔儑儞/僋儕僢僩
^bg01,file:bg/BG07a
^music01,file:BGM00





　难得大家一起共进午餐，我回到了自己的房间，为了给里想奈打电话。







^message,show:false
^se01,file:SE_揹榖傉傞傞傞傞,loop:true





^sentence,wait:click:500





^sentence,wait:click:500






^se01,file:SE642





^sentence,wait:click:1000






^se01,$stop





％v_res0220
【大藏里想奈】
「喂喂，我是妹妹。我也正准备打电话给你，因为感觉到了命运的气息」
^face,file:大蔵りそな/RES_F_0_0_01




％v_asa1700
【小仓朝日】
「是吗，那太好了。不过我有件事想和你商量……」
^face,file:朝日/ASA_F_5_0_00





％v_res0221
【大藏里想奈】
「总之，先回答命运的气息这句话。否则，里想奈酱无法启动，将会强制终止」
^face,file:大蔵りそな/RES_F_0_0_13




％v_asa1701
【小仓朝日】
「啊、等……那、那个，我也感觉到了命运的气息呢」
^face,file:朝日/ASA_F_5_0_17





％v_res0222
【大藏里想奈】
「虽然多少有点被迫说这话的感觉，不过算了。想要商量什么，女装吗」
^face,file:大蔵りそな/RES_F_0_0_02




％v_asa1702
【小仓朝日】
「不愧是里想奈，为什么会知道我在想什么呢？真厉害啊」
^face,file:朝日/ASA_F_5_0_16





％v_res0223
【大藏里想奈】
「请别让我说：因为我一直在朝思暮想着哥哥啊」
^face,file:大蔵りそな/RES_F_0_0_13




％v_asa1703
【小仓朝日】
「谢谢你关心我。那么，关于这个假发……」
^face,file:朝日/ASA_F_5_0_00





　我把事情解释了一遍。重点是，希望能把假发加固到即使化妆也不容易暴露的程度。





％v_res0224
【大藏里想奈】
「我还想着慢慢向女性化方向发展，正常地说进展顺利我还很放心。你还没满足吗？」
^face,file:大蔵りそな/RES_F_0_0_09




％v_asa1704
【小仓朝日】
「与其说是不满足……倒不如说如今的我必须成为完美的女生呢，我准备学会化妆」
^face,file:朝日/ASA_F_5_0_13





％v_res0225
【大藏里想奈】
「虽然妹妹闻到了一丝不道德的气息，有些犹豫……不过我明白了」
^face,file:大蔵りそな/RES_F_0_0_03





％v_res0226
【大藏里想奈】
「现在就给你送些质量好的假发，我就知道会发生这种情况，早就选好了几个目标」
^face,file:大蔵りそな/RES_F_0_0_00




％v_asa1705
【小仓朝日】
「谢谢你，里想奈。妹妹才是最宝贵的啊」
^face,file:朝日/ASA_F_5_0_07





％v_res0227
【大藏里想奈】
「那么，关于化妆。难不成是要女生手把手地教你这种老套的展开吧」
^face,file:大蔵りそな/RES_F_0_0_08











％v_asa1706
【小仓朝日】
「我以前也说过……这是为了准备菲利展」
^effect,file:effect/effect01,motion:廲徴寕
^face,file:朝日/ASA_F_5_0_05
^se01,file:SE108





％v_res0228
【大藏里想奈】
「哈啊……渐渐向着女性化的方向进发啊，如此锻炼女生的魅力，你想怎样啊」
^face,file:大蔵りそな/RES_F_0_0_08
^se01,$stop





％v_res0229
【大藏里想奈】
「要是对目的和手段产生误解可不行哦。哥哥要是变成女生的话，我就得变成男生了」
^face,file:大蔵りそな/RES_F_0_0_05




％v_asa1707
【小仓朝日】
「那、那可不行啊？里想奈现在这样是最好的啊」
^face,file:朝日/ASA_F_5_0_04





％v_res0230
【大藏里想奈】
「哥哥真会宠爱妹妹呢……好吧，原谅你了」
^face,file:大蔵りそな/RES_F_0_0_13





％v_res0231
【大藏里想奈】
「我也在忙学业，所以有段时间不能使用小帮手里想奈酱了哦」
^face,file:大蔵りそな/RES_F_0_0_02





　刚才还顺势叫了声里想奈酱，现在就要改变想法吗。还是说这是什么捏他吗……感觉是听过的短语啊




％v_asa1708
【小仓朝日】
「嗯，谢谢。收到假发的话给你发短信哦」
^face,file:朝日/ASA_F_5_0_06





％v_res0232
【大藏里想奈】
「可以的话，请给里想奈发条精炼的短信，那么我先挂了」
^face,file:大蔵りそな/RES_F_0_0_00











　总是在有麻烦的时候向里想奈求助呢……差不多也该自立了啊，不过正因为是自己的妹妹，所以才值得信赖啊。
^se01,file:SE649B





　这样，就算在化妆的时候碰到假发也没事了，也不会让瑞穗大人的回忆留下遗憾了。
^se01,$stop







^sentence,fade:anime:$timeshutter:傾僯儊ー僔儑儞/僔儍僢僞ー栭_墶
^message,show:false
^bg01,file:bg/BG01c





　晚餐过后，我在庭院前做着赏烟花的准备。天气很好，就算从这里也能看到呢。





％v_lun0858
【樱小路露娜】
「我倒是觉得没必要把大家叫来一起看啊」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:3_,file4:2_,file5:01,show:true,x:500,time:0




％v_asa1709
【小仓朝日】
「难得嘛，能从公馆这里看到烟花不觉得很棒吗」
^face,file:朝日/ASA_F_5_0_00





％v_miz0455
【花之宫瑞穗】
「真是雅致的住宅呢，居住在这里居然还能够品味到四季的风情」
^chara02,file0:花之宮瑞穂/,file1:MIZ_,file3:3_,file4:2_,show:true,x:200





％v_lun0859
【樱小路露娜】
「嘛……这可是我想要的公馆呢」
^chara01,file5:00





　虽然话不多，但也能看出露娜大人很高兴。感受到了她对这座公馆的感情，我的心里也觉得温暖。





％v_lun0860
【樱小路露娜】
「不过烟花这种东西，全日本都不嫌其烦地为此兴奋着的神经，我可是没有」
^chara01,file5:02




％v_asa1710
【小仓朝日】
「啊，啊哈哈……的确会有很多呢……」
^face,file:朝日/ASA_F_5_0_05





％v_min0862
【柳之濑凑】
「诶，是吗？我看过很多次还是觉得不过瘾呢，要是从本家把浴衣带来就好了」
^chara03,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:3_,file4:1_,file5:09,x:800





％v_ufj0503
【尤希尔】
「浴衣？会露出不少肌肤，我可无法赞同呢。日本人真是够大胆，光系着一根带子」
^chara04,file0:ユルシュール/,file1:UFJ_,file2:S_,file3:3_,file4:1_,file5:00,x:1100,pri:560





％v_lun0861
【樱小路露娜】
「不光是浴衣，穿和服的时候也要记得穿内衣哦。得入乡随俗」
^chara01,file5:09





　以前是这样，如今都会穿……不过瑞穗大人又怎样呢。不，应该穿了吧。





％v_ufj0504
【尤希尔】
「也就是说……为什么瑞穗每次穿和服的时候……都、都是那么紧绷绷的说」
^chara04,file5:08





％v_miz0456
【花之宫瑞穗】
「和服的带子，不系紧的话很容易掉下来的吧？」
^chara02,file5:04





　诶……刚才的语气，简直就像没有穿内衣一样……





％v_min0863
【柳之濑凑】
「瑞穗穿衣服很麻烦吧。要使带子没有上下错位，塞好布吧」
^chara03,file5:01





％v_miz0457
【花之宫瑞穗】
「是的。必须得押好，虽然会有些痛苦……不过习惯了就没事了」
^chara01,file5:01





％v_ufj0505
【尤希尔】
「那种服装……比起我的身材，的确更适合瑞穗呢」
^chara04,file5:02





　尤希尔大人不知是不是想到了刚才的争论，目不转睛地看着瑞穗大人。





％v_miz0458
【花之宫瑞穗】
「尤希的话，需要塞点比我还多的布呢」
^chara02,file5:00





％v_ufj0506
【尤希尔】
「呃呃，衣服张弛有度太过也不好的说，我为我的无理发言道歉」
^chara04,file5:06





％v_miz0459
【花之宫瑞穗】
「不，别在意。像尤希这种身材，非常适合穿洋服，我很羡慕哦」
^chara02,file5:04





　在气氛融洽谈笑风生的两人身旁，露娜大人低头看了看自己的胸部，微微地叹了口气。
^chara01,file5:08





％v_lun0862
【樱小路露娜】
「朝日……胸部变大了，气量也会变大吗？」
^chara01,file4:0_,file5:05




％v_asa1711
【小仓朝日】
「这、这就不知道了……」
^face,file:朝日/ASA_F_5_0_05





％v_min0864
【柳之濑凑】
「露娜会穿和服吗？参加仪式的时候」
^chara03,file4:0_,file5:00





％v_lun0863
【樱小路露娜】
「嘛，必要时会穿的。跟预料中的一样，很适合我，因为我是贫乳嘛」
^chara01,file4:2_,file5:01





　露娜大人若无其事地说了出来，然后端着茶杯喝了口红茶。虽然这算是自谦，不过效果很明显啊。
^chara01,file4:0_
^chara02,file4:0_,file5:00
^chara03,file5:03
^chara04,file5:09





％v_min0865
【柳之濑凑】
「啊，差不多到时间了。大家，快看西边的天空！」
^chara03,file5:07





　听到凑的话，大家齐齐地望向西方的天空。接着……
^chara01,file5:07
^chara04,file4:0_,file5:00








^sentence,fade:rule:500:wipe_08:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^chara02,show:false
^chara03,show:false
^chara04,show:false
^se01,file:SE_壴壩戝夛





^sentence,wait:click:3000





　幽蓝的夜空中，闪过绚丽的光辉，那是点缀着早已结束的季节，夏之花。
^sentence,fade:rule:500:wipe_09:$00
^bg01,file:bg/BG30c





　声音稍后传了过来。共计一万两千发的烟花，开始不断地升起……






^sentence,fade:rule:500:wipe_06:$00
^message,show:false
^bg01,file:bg/BG_wh





％v_min0866
【柳之濑凑】
「哇……虽然很小，但还是清晰可见，声音也能听到」
^sentence,fade:rule:500:wipe_06:$00
^bg01,file:bg/BG01c
^chara01,file4:0_,file5:00,show:true
^chara02,file4:0_,show:true
^chara03,file4:0_,file5:04,show:true
^chara04,file4:0_,file5:04,show:true





％v_ufj0507
【尤希尔】
「那朵白色的烟花很美的说，感觉能给我些灵感的说」





％v_lun0864
【樱小路露娜】
「那个叫垂柳，那边黄色的叫做菊，红色的叫做牡丹」
^chara01,file5:01





％v_ufj0508
【尤希尔】
「说来说去还挺了解嘛」
^chara04,file5:01





％v_lun0865
【樱小路露娜】
「无意中看到的而已，也不是有多喜欢这些」





　看着这样说话的露娜大人，大家都笑了。不过露娜大人并没有生气，而是微笑着欣赏烟花。
^se02,file:SE_壴壩戝夛





％v_hok0141
【杉村北斗】
「只有在看烟花的时候，连身为仆从的我也想喊『[rb,键屋,kagiya]，[rb,玉屋,tamaya]』（注：键屋和玉屋都是江户时代的著名烟花生产老铺，现在则是日本人在燃放烟花的时候口中常常说到的加油助威口号）」
^face,file:北斗/HOK_F_0_0_04





％v_sbj0067
【萨莎】
「所谓的Japanese精粹么。[rb,键——屋,ka——giya] ,[rb,玉——屋,ta——maya] 」
^face,file:サーシャ/SBJ_F_0_0_04





％v_nan0127
【名波七爱】
「节奏慢半拍，正常说[rb,键屋,kagiya],[rb,玉屋,tamaya]就行了」
^face,file:名波七愛/NAN_F_0_0_01





％v_yat0197
【山吹八千代】
「慢半拍？最近的年轻人，总喜欢用这些陌生的词汇呢……」
^face,file:山吹八千代/YAT_F_0_0_03





　包括出来看看情况的八千代小姐在内，其他的女仆也来到了庭院，这下赏烟花就变成了举屋同庆的大活动了。
^chara01,show:false
^chara02,show:false
^chara03,show:false
^chara04,show:false
^se01,$fadeout_long,file:none











　五彩斑斓的烟花不断被射向空中。看样子还要持续两个小时左右，之后她们还要入浴，所以就更久了……




％v_asa1712
【小仓朝日】
「啊……」
^face,file:朝日/ASA_F_5_0_16





　不知何时我的手被牵住了，向身旁看去，安静了一会儿的瑞穗大人，一言不发地握住了我的手。
^chara02,file2:M_,file5:10,show:true,x:$center





　她面带微笑，却不说一句话，向我传达着希望就这样待一会儿的心情。
^chara02,file4:2_,file5:00





^sentence,fade:rule:500:wipe_07:$00
^message,show:false
^bg01,file:bg/BG_wh
^chara02,file0:none
^se02,$fadeout_long,file:none






^sentence,fade:rule:500:wipe_07:$00
^bg01,file:bg/BG30c











　夏日赏烟花，秋日赏明月，接着冬日赏白雪。
^bg02,file:effect/敀壛嶼
^se01,file:SE_壴壩戝夛





　和公馆的诸位一起，感受这四季的变迁，那便是我发自内心感到高兴的事。
^bg02,file:none





　希望在樱花的季节再次来临之时，我们还能在一起。我向着烟花这样祈祷着。





^message,show:false







^sentence,fade:cut,wait:click:2000
^message,show:false
^bg04,$base_bg,pri:900,file:motion/僔儍僢僞ー廲,rep0:bg/EC02
^chara01,file0:none
^se01,file:none,vol:0,time:2000





^sentence,fade:catch
^bg01,file:none
^bg04,file:none
^effect,clear:def
^music01,file:none






@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
