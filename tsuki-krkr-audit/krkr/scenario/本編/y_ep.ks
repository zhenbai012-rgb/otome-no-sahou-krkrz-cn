; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/y_ep", 0)']
[scenetitle arg="\"今后也要依偎在一起的二人\"|\"尾声\""]
[eval exp='global.SceneName = "今后也要依偎在一起的二人"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/y_ep")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/y_ep"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.copy(Q, "sys", "\\lk,0")']
[qlie tag="syssub" name="Avg_Create"]
[eval exp='global.QFx.prepareUnit("avg", [], [%["wait" => "click:2000"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="syssub" name="Avg_Free"]
[qjump from="ResultStr[0]" root="_RouteFile"]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [], [%["fade" => "anime:300:アニメーション/シャッターオープン縦", "wait" => "click:1500"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[endif]
[qop name="env" arg="$base_bg,pri:900"]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"], "render" => false], %["kind" => "image", "id" => 3, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "700"], "render" => false], %["kind" => "image", "id" => 4, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "800"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "560", "show" => "true"]], %["kind" => "actor", "id" => 2, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "550", "show" => "true"]], %["kind" => "actor", "id" => 3, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "540", "show" => "true"]], %["kind" => "actor", "id" => 4, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "530", "show" => "true"]], %["kind" => "actor", "id" => 5, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "520", "show" => "true"]], %["kind" => "actor", "id" => 6, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "510", "show" => "true"]], %["kind" => "actor", "id" => 7, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "500", "show" => "true"]]], [%["autowait" => "true"]])']
[eval exp='global.QImages.update(1, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"])']
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[eval exp='global.QActors.update(1, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "560", "show" => "true"], "avg")']
[eval exp='global.QActors.update(2, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "550", "show" => "true"], "avg")']
[eval exp='global.QActors.update(3, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "540", "show" => "true"], "avg")']
[eval exp='global.QActors.update(4, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "530", "show" => "true"], "avg")']
[eval exp='global.QActors.update(5, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "520", "show" => "true"], "avg")']
[eval exp='global.QActors.update(6, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "510", "show" => "true"], "avg")']
[eval exp='global.QActors.update(7, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "500", "show" => "true"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y_ep", 0)']
[cm]
　在观看了展示露娜大人的服装设计的菲利亚·圣诞节·时装展的第二天，我们租了某栋大楼一层的店铺正式开张营业了。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="在观看了展示露娜大人的服装设"]
[eval exp="global.QReader.after()"]
[playbgm storage="data1/音楽/bgm02.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min11a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min11a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x036006.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 1)']
[cm]
[font size=20 color=0xffffff]【男客人】[resetfont][r]「不好意思，可以点菜吗？」
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="【男客人】「不好意思，可以点"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7007.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 2)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯，马上来！七爱，你去收拾一下5号桌」
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯，马上来！七"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6161.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 3)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「是，马上就去。店长？」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「是，马上就去。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4629.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 4)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我吗？好的，马上就去……啊，那请名波小姐你负责收下钱」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我吗？好的，马"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6162.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 5)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「……切。久等了，一共3500日元」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「……切。久等了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 6)']
[cm]
　名波小姐虽然有点像学校里的问题学生，但她的这种冷酷相当有人气，在这家店保持着第三名的位置。
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="名波小姐虽然有点像学校里的问"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 7)']
[cm]
　我、凑、名波小姐，还有几个打工女孩子的六人小店……还算经营得不错。
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="我、凑、名波小姐，还有几个打"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7008.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 8)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「七爱小姐，请您去12号桌写番茄酱文字」
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「七爱小姐，请您"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6163.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 9)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「……失礼了，主人。可以让我随便写点什么吗……怨念」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「……失礼了，主"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x036007.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 10)']
[cm]
[font size=20 color=0xffffff]【男客人】[resetfont][r]「嗯，另外，虽然不好意思，可以骂我是一个废物吗」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【男客人】「嗯，另外，虽然不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6164.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 11)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「……你这没有上进心的笨蛋」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「……你这没有上"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_x036008.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 12)']
[cm]
[font size=20 color=0xffffff]【男客人】[resetfont][r]「啊啊……要死了……这位女仆，你的话让我有活着的感觉了」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【男客人】「啊啊……要死了…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 13)']
[cm]
　名波小姐点了点头后走过这里时，嘴里念叨了一句『你这屎壳郎』……有特殊性癖的人，似乎会喜欢这种谩骂。
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="名波小姐点了点头后走过这里时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 14)']
[cm]
　也有人怀疑这是否健全，但这出奇得很受欢迎，因为大家都有不同层次的追随者。
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="也有人怀疑这是否健全，但这出"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 15)']
[cm]
　而且名波小姐这样个性鲜明的角色，可以说是我们店里不可或缺的元素。和广桥先生联系了以后，他说那边也马上雇了一个负责谩骂的人。
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="而且名波小姐这样个性鲜明的角"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7009.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 16)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「久等了，请点菜吧……啊，是、是要『啊——』着吃泡芙吗？」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「久等了，请点菜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7010.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 17)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「这个，虽然不能喂你吃，但是可以让大家看着你然后说『啊——』的」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「这个，虽然不能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6165.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 18)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「……这才1000日元简直太良心了」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「……这才100"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4630.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 19)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我们的宗旨是提供优质的服务……这位客人，啊——」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我们的宗旨是提"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 20)']
[cm]
　我也完全已经适应了……不管男女老幼，都能以女仆的姿态笑脸相迎。
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="我也完全已经适应了……不管男"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se615.ogg" buf="1"]
[eval exp='global.QReader.unit("本編/y_ep", 21)']
[cm]
　这个时候，又同时来了两组客人……因为座位已满，而且等候室也没地方了。
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="这个时候，又同时来了两组客人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min11b.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min11b.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7011.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 22)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「非常抱歉，现在满员了……呃，可以在外面等吗？」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「非常抱歉，现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4631.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 23)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「非常感谢！有空座位的时候就马上邀请你，请稍等片刻」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「非常感谢！有空"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6166.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 24)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「……给等待着的你们表演一个特殊节目，七爱特色魔术。在这里有一本合上的书，没有任何手脚」
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「……给等待着的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 25)']
[cm]
　名波小姐为了取乐凑，学会了不少个人魔术……现在这也成了她人气的一部分。
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="名波小姐为了取乐凑，学会了不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min11c.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min11c.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y_ep", 26)']
[cm]
　就像这样，我们店没有遇见任何麻烦……每天都快快乐乐地经营至今。
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="就像这样，我们店没有遇见任何"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7012.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 27)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「谢谢惠顾！祝您一路顺风，大小姐！」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「谢谢惠顾！祝您"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 28)']
[cm]
　凑热情地打着招呼……只有在女仆咖啡厅，才会用对主人说话的语气说『祝您一路顺风』来送客。
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="凑热情地打着招呼……只有在女"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6167.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 29)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「……老爷，夫人，欢迎回来。请由我为您们带路」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「……老爷，夫人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4632.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 30)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「柳之濑，帮我把这份料理送给5号桌的主人」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「柳之濑，帮我把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7013.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 31)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「是，遵命，女仆长！让您久等了，这是您的季节水果豪华蛋糕！」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「是，遵命，女仆"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_06"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30f.png"], "render" => true]], [%["fade" => "rule:500:wipe_06"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30f.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y_ep", 32)']
[cm]
　因为像是门店一样特色齐全，所以客人越来越多，店铺经营完全步入正轨了。
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="因为像是门店一样特色齐全，所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 33)']
[cm]
　如果打工的人再多点，到了能让我们请假的时候，我和凑打算准备参加设计学校的入学考试。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="如果打工的人再多点，到了能让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 34)']
[cm]
　明年入学的话，考试会在1月份……虽然大多数事项都已完成，但考试也绝对不能放松。
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="明年入学的话，考试会在1月份"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30g.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30g.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [], [%["wait" => "click:500"]])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm11.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg30h.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg30h.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y_ep", 35)']
[cm]
　营业时间也不会开到深夜。本店的晚上会安排酒会，二号店还没有这种高级饭店的活动。
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="营业时间也不会开到深夜。本店"]
[eval exp="global.QReader.after()"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa4633.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 36)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「大家今天也辛苦了」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「大家今天也辛苦"]
[eval exp="global.QReader.after()"]
[faceimg file="名波七愛/NAN_F_1_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_nan6168.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 37)']
[cm]
[font size=20 color=0xffffff]【名波七爱】[resetfont][r]「……辛苦了。凑大小姐，明天见」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【名波七爱】「……辛苦了。凑"]
[eval exp="global.QReader.after()"]
[faceimg file="柳ヶ瀬湊/MIN_F_4_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7014.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 38)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「嗯，你也辛苦了」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「嗯，你也辛苦了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 39)']
[cm]
　名波小姐暂时还住在樱公馆……八千代小姐很中意她，也建议她存够钱以后再搬出去。
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="名波小姐暂时还住在樱公馆……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 40)']
[cm]
　虽然是我后来才知道的，在我走了以后，露娜大人在学校里没有继任的随从……名波小姐受八千代小姐所托，一直在远远地照看着她。
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="虽然是我后来才知道的，在我走"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 41)']
[cm]
　她对于所谓的恩义，是非常忠实的……但凑说，是时候该和她做回普通的朋友了。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="她对于所谓的恩义，是非常忠实"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 42)']
[cm]
　这不是说嫌弃她，而是毋庸置疑，对自己而言，她是朋友。
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="这不是说嫌弃她，而是毋庸置疑"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min22a.png"], "render" => true]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min22a.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y_ep", 43)']
[cm]
　冬天的夜晚虽然很寒冷，但两人并肩前行，就不觉得冷了。
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="冬天的夜晚虽然很寒冷，但两人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 44)']
[cm]
　我走出店的时候，小心翼翼地把女装脱掉。虽然我是这个样子，但是在店里还是很有人气的……
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="我走出店的时候，小心翼翼地把"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1646.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 45)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这样可以了吗……？我明明是男的，是不是到了收手转向幕后去的时候了呢」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这样可以了吗…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7015.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 46)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「你说什么呢，比我还有人气啊。这之后要作为一届精英继续活跃哦」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「你说什么呢，比"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1647.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 47)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果开始上学的话，我就不能一直在店里工作了……」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「如果开始上学的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7016.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 48)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「没关系，有七爱在。七爱已经对这个店了如指掌了……即使当店长也能很好地教会别人的」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「没关系，有七爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7017.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 49)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「我们就调成夜班吧，上完课以后可以继续工作」
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「我们就调成夜班"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 50)']
[cm]
　同时兼顾学习和工作会很幸苦……露娜大人这样说道。
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="同时兼顾学习和工作会很幸苦…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_16"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg04a.png", "imgfilter" => "sepia"], "render" => true]], [%["fade" => "rule:500:wipe_16"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg04a.png", "imgfilter" => "sepia"])']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6595.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y_ep", 51)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「其实，你们要住在公馆也可以哦。你们的房间在你们走之后就没有动过」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「其实，你们要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 52)']
[cm]
　虽然露娜提出的房租相当便宜，但在我们已经无法当公馆女仆的情况下，实在是有些不好意思。
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="虽然露娜提出的房租相当便宜，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1648.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 53)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「要看店，还是住附近吧。正因为有了这家店铺，我们才有了在东京自给自足的生活」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「要看店，还是住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7018.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 54)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「露娜……为我们考虑那么多，谢谢你。真的很感谢你，我们两人也会尽可能努力的」
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「露娜……为我们"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6596.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 55)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗……明白了。但是朝日，凑，别忘了你们将来要当我的社员哦」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「是吗……明白"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "rule:500:wipe_16"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[playbgm storage="data1/音楽/bgm14.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/ev/min22a.png", "imgfilter" => "none"], "render" => true]], [%["fade" => "rule:500:wipe_16"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/ev/min22a.png", "imgfilter" => "none"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/y_ep", 56)']
[cm]
　我能再一次为露娜大人的服装制作纸样……关门打烊后，或者在休息日也会多少继续进行。
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="我能再一次为露娜大人的服装制"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 57)']
[cm]
　果然，我喜欢做服装……何况是露娜大人如此才华横溢的设计。
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="果然，我喜欢做服装……何况是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 58)']
[cm]
　但是把这当做我的职业这事，还是先推迟一段时间。在完成学业以后开始也不算晚。
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="但是把这当做我的职业这事，还"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7019.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 59)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……小游，买了什么礼物吗？」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……小游，买了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 60)']
[cm]
　马上就是圣诞节了……所以我们都偷偷地买好了礼物，而且也不知道送对方什么。
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="马上就是圣诞节了……所以我们"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1649.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 61)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我只是选了凑可能会喜欢的东西……不过不好意思，也有可能是你不喜欢的」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我只是选了凑可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7020.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 62)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「不会啊，什么都行。只要是小游给我的东西，我都喜欢」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「不会啊，什么都"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 63)']
[cm]
　本来真的有些忐忑不安……但是，我希望能把无形的誓言变成有形。
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="本来真的有些忐忑不安……但是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 64)']
[cm]
　和凑的诞生石相配的戒指……我还没有我的那一份，但我打算把结婚戒指送给她。
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="和凑的诞生石相配的戒指……我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 65)']
[cm]
　这样做，也是因为凑的父亲曾经说过。凑的父亲送给我们的时候，曾经这样说过……
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="这样做，也是因为凑的父亲曾经"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 66)']
[cm]
　请给我们的女儿买个戒指吧，我自己这里已经没事了……
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="请给我们的女儿买个戒指吧，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7021.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 67)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「……圣诞节，说是会下雪，会有积雪吗？」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「……圣诞节，说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1650.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 68)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不知道啊……如果有积雪的话，去樱公馆玩吧。大家一起打雪仗」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不知道啊……如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7022.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 69)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「啊哈哈，这也不错啊。但是如果是圣诞节，还是希望两人单独过啊」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「啊哈哈，这也不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu1651.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 70)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……嗯」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……嗯」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 71)']
[cm]
　我感受着依偎着我的凑的体温回答道……然后，凑露出了微笑。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="我感受着依偎着我的凑的体温回"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_min7023.ogg")']
[eval exp='global.QReader.unit("本編/y_ep", 72)']
[cm]
[font size=20 color=0xffffff]【柳之濑凑】[resetfont][r]「小游，我最喜欢你了。今后我们一直都要在一起」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【柳之濑凑】「小游，我最喜欢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 73)']
[cm]
　从相遇至今，经过了多久呢……我突然想起了这件事。
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="从相遇至今，经过了多久呢……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 74)']
[cm]
　……比起没有在一起的时间，比起没有意识到她的心情。在我们面前的时间，还很长。
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="……比起没有在一起的时间，比"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/y_ep", 75)']
[cm]
　所以，我再也不会放手了……因为我终于找到了，不可替代的人的温暖。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="所以，我再也不会放手了……因"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[qop name="env" arg="clear:def"]
[qlie tag="ev01" raw="clear:def"]
[qlie tag="ev02" raw="clear:def"]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["clear" => "def"], "render" => false], %["kind" => "image", "id" => 3, "props" => %["clear" => "def"], "render" => false], %["kind" => "image", "id" => 4, "props" => %["clear" => "def"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 2, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 3, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 4, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 5, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "image", "id" => 1, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true]], [%["fade" => "overlap:2500"]])']
[eval exp='global.QImages.update(1, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[eval exp='global.QActors.update(1, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(2, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(3, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(4, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(5, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[cm]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[qop name="env" arg="clear:def"]
[qlie tag="ev01" raw="clear:def"]
[qlie tag="ev02" raw="clear:def"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 2, "props" => %["clear" => "def"], "render" => false], %["kind" => "image", "id" => 3, "props" => %["clear" => "def"], "render" => false], %["kind" => "image", "id" => 4, "props" => %["clear" => "def"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 2, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 3, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 4, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "actor", "id" => 5, "props" => %["clear" => "def", "storage" => ""]], %["kind" => "image", "id" => 1, "props" => %["file" => "none"], "render" => true]], [%["fade" => "overlap:2500"]])']
[eval exp='global.QImages.update(1, %["file" => "none"])']
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[eval exp='global.QActors.update(1, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(2, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(3, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(4, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp='global.QActors.update(5, %["hide" => "false", "show" => "true", "id" => "none", "x" => "0", "y" => "0", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "alignx" => "center", "aligny" => "bottom", "motion" => "0", "time" => "0", "move" => "linear", "movepow" => "100", "base" => "none", "file0" => "none", "file1" => "none", "file2" => "none", "file3" => "none", "file4" => "none", "file5" => "none", "file6" => "none", "file7" => "none", "texfilter" => "pass", "alpha" => "$FF", "addcolor" => "$000000", "mulcolor" => "$FFFFFF", "blend" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "0", "extax" => "0", "extay" => "0", "extaz" => "0", "clear" => "def", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[savepoint arg="1"]
[eval exp='global.QScenes.checkpoint("本編/y_ep", 1)']
; engine include skipped: AVG/footer.s
[qjump from="ResultStr[0]" root="_RouteFile"]
