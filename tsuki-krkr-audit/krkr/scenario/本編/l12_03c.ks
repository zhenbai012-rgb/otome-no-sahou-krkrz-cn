; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/l12_03c", 0)']
[scenetitle arg="\"我们的明天\"|\"12月下旬\""]
[eval exp='global.SceneName = "我们的明天"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/l12_03c")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/l12_03c"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/l12_04a.ks" target="*MAIN"]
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
[facehide]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"], "render" => true]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_bl.png"])']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_03c", 0)']
[cm]
　在那之后，过了一会我就睡着了。
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="在那之后，过了一会我就睡着了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 1)']
[cm]
　我并没有要睡觉的打算，因为我不想浪费与露娜在一起的时间，哪怕一秒钟。
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="我并没有要睡觉的打算，因为我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 2)']
[cm]
　但是我已经到了极限，加上体力所剩无几，最主要的是露娜的手抚摸着我太舒服了，最后我还是睡着了。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="但是我已经到了极限，加上体力"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 3)']
[cm]
　可是不管怎么样，我还是想和露娜说话。
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="可是不管怎么样，我还是想和露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 4)']
[cm]
　虽然眼皮沉重不堪，不过不管我打多少次瞌睡，最后都能恢复意识。
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="虽然眼皮沉重不堪，不过不管我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 5)']
[cm]
　我虽然做好了下次打瞌睡的时候，会到第二天早上都起不来的觉悟，不过……
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="我虽然做好了下次打瞌睡的时候"]
[eval exp="global.QReader.after()"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN10A"], "render" => false]], [%["fade" => "overlap:1000"]])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun10a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4614.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 6)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这样我不就和娼妇一样了么」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这样我不就和"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0640.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 7)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「娼妇？」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「娼妇？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 8)']
[cm]
　我眼前的天使说出了表里不一的话语，所以我反问了回去。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="我眼前的天使说出了表里不一的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4615.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 9)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「过来了、被抱住、拿了报酬就回去，这简直就是娼妇」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「过来了、被抱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0641.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 10)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为有爱，所以我认为这与娼妇的行为完全不同」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「因为有爱，所以"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4616.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 11)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「她们也是有爱的，虽然一夜情和至死不渝有所不同罢了」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「她们也是有爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0642.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 12)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但我们是恋人吧？而且也认真地告白过了，那么恋人和娼妇到底有何不同？」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「但我们是恋人吧"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4617.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 13)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「区别不就是第二天有没有一起迎来清晨吗」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「区别不就是第"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0643.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 14)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个，我想两边都差不多……」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这个，我想两边"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4618.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 15)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「拿了报酬，工作也随之结束，之后就没必要看到恋人的脸了吧，但不包括回头客」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「拿了报酬，工"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 16)']
[cm]
　不要拘泥于这种话题啊，难道是因为和我睡过了，所以闹别扭？
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="不要拘泥于这种话题啊，难道是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0644.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 17)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果盯着你的睡脸，会因为过于耀眼，让我不得不闭上双眼。绝对不是打瞌睡」
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「如果盯着你的睡"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4619.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 18)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「为什么你突然变得像冒牌意大利人一样，完全不绅士了」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「为什么你突然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4620.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 19)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我并没有因为你睡着了而生气，说娼妇是为了偷偷跑到你这里而用的理由」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我并没有因为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0645.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 20)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「理由？比起这个，你说偷偷跑到我这里？」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「理由？比起这个"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4621.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 21)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「为了到这来，我用了点强硬的手段。假装自己是里想奈的朋友来这里玩，我想要熟悉这个作战计划就一定要先见她，不然什么都没用」
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「为了到这来，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4622.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 22)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我取了个叫月路樱的假名。虽然若是让那个代理校长听到，立刻就会露馅，但我想还是一天的话还是能蒙混过去的。如果不能一次性让里想奈明白的话，那就没有意义了」
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我取了个叫月"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4623.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 23)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「相当麻烦啊。不管怎么说，这模样肯定会遭到怀疑的，所以我套上了假发，最后连彩色隐形眼镜都带上了。我还化了自己最不擅长的妆，这都是为了让自己的肤色变得更深」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「相当麻烦啊。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 24)']
[cm]
　原来如此……这样的话，说不定可以骗过只知道名字和照片的管理员和仆从了。这特殊的外貌反而立了功，不过。
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="原来如此……这样的话，说不定"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0646.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 25)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……没有弄伤你的肌肤就好」
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜……没有弄"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4624.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 26)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我做过过敏试验，只有一天的话估计没问题。比起这个来，快点夸夸我下的这番功夫」
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我做过过敏试"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0647.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 27)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，谢谢」
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「嗯，谢谢」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4625.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 28)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「还有，我见过一次里想奈，但是她好像是在你的房间里帮忙做衣服。在此期间，我在她的房间里待命，到这里来用了点强硬的手段」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「还有，我见过"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0648.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 29)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「强硬？」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「强硬？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4626.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 30)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「里想奈出门后，我为了继续留在她的房间里而骗了仆从，之后里想奈以想在你出发去英国之前夺去你的童贞为由与我交涉」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「里想奈出门后"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:横揺れ")']
[playse storage="data5/効果音/se135.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0649.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 31)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「咕」
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「咕」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4627.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 32)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「她说只剩下一天，请向哥哥保密……本人，也就是你似乎也希望如此，所以想在日本的最后一天创造出美好的回忆。我是只要给我相应的好处就会答应的人，因为这些话和贿赂，所以我就同意了」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「她说只剩下一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 33)']
[cm]
　那么我就要被露娜上了，假装成里想奈的仆从。嗯，实际上我已经被上了。
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="那么我就要被露娜上了，假装成"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4628.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 34)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以，我从里想奈那拿了备用钥匙后就来你这了」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「所以，我从里"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4629.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 35)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「制服在这一环节中起了很大的用处，如果明天早上没办法回去的话，我就准备直接拿着衣服去学校」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「制服在这一环"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4630.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 36)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「想要瞒住你哥哥，多半的理由是因为我是他学校里的学生，若是暴露了援交这事而导致退学的话，我会很困扰的。所以你要好好帮我保密啊」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「想要瞒住你哥"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0650.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 37)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这真是……给您添麻烦了」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这真是……给您"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 38)']
[cm]
　我因为给她添了麻烦，所以向她道歉，之后露娜扑哧地笑了起来。
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="我因为给她添了麻烦，所以向她"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4631.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 39)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我这边也对不起了，事先没能联络你」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我这边也对不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0651.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 40)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊，唔嗯，没有。我很高兴」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「啊，唔嗯，没有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4632.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 41)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「现在才跟你说，真是对不起」
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「现在才跟你说"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0652.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 42)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我这边才是，没有采取任何对策真是对不起。我一出门就会有人监视所以没办法寄信给你……手机也被抢走，网上通信也全部都被限制住了。里想奈也和我一样」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我这边才是，没"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0653.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 43)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「所以我就一个劲地制作衣服……我认为露娜的话一定会想办法来拿走的」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「所以我就一个劲"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4633.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 44)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯。能够来得及真是太好了。一个人很不安吧？」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯。能够来得"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0654.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 45)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我认为如果这次不行的话，还会有下次的。所以一点都不害怕」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我认为如果这次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4634.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 46)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是完全得不到连络而且还只有一个人……心里会很不安吧？」
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「但是完全得不"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0655.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 47)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「……嗯。只有一次，真的只有那么一次，我那时这样想过如果就这样见不到面的话我该怎么办」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「……嗯。只有一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4635.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 48)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「抱歉」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「抱歉」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 49)']
[cm]
　露娜抱紧了我的双臂。这份温暖让我再次确认这不是梦。
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="露娜抱紧了我的双臂。这份温暖"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4636.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 50)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也要为没能采取对策而道歉。和你不一样的是，我没能赶上」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我也要为没能"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0656.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 51)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「没能赶上……？」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「没能赶上……？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4637.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 52)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「对了。从萨莎那听说之后，我想让你的实力能够得到那个代理校长的认同，所以我开始动手做衣服了」
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「对了。从萨莎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3353.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 53)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……？」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「诶……？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 54)']
[cm]
　第一次听说这事，而且名波小姐也从来没有提过。
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="第一次听说这事，而且名波小姐"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["show" => "false"], "render" => false]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg08c.png", "imgfilter" => "mono"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "S_", "file3" => "2_", "file4" => "0_", "file5" => "08", "show" => "true", "imgfilter" => "mono", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_08.png"]]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg08c.png", "imgfilter" => "mono"])']
[eval exp='global.QActors.update(1, %["file0" => "ルナ/", "file1" => "LUN_", "file2" => "S_", "file3" => "2_", "file4" => "0_", "file5" => "08", "show" => "true", "imgfilter" => "mono", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_08.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[faceimg file="ルナ/LUN_F_0_0_00"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4638.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 55)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你当初画的服装设计图不是还在吗？我就照着那个开工了，因为你不在，所以我就用了你的纸样」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你当初画的服"]
[eval exp="global.QReader.after()"]
[faceimg file="ルナ/LUN_F_0_0_09"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4639.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 56)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「如果用你的设计图拿到了最优秀奖，我想那个男人一定会对你刮目相看的」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「如果用你的设"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 57)']
[cm]
　我也是那么想的……露娜应该也不会轻易放弃的。
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="我也是那么想的……露娜应该也"]
[eval exp="global.QReader.after()"]
[faceimg file="ルナ/LUN_F_0_0_00"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "actor", "id" => 1, "props" => %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_06.png"]]], [])']
[eval exp='global.QActors.update(1, %["file5" => "06", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_s_2_0_06.png"], "avg")']
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4640.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_03c", 58)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是我与你完全不可同日而语。我连剪裁布料都做不好，更不要说一个人试缝完成了」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「但是我与你完"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true], %["kind" => "actor", "id" => 1, "props" => %["show" => "false"]]], [])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[eval exp='global.QActors.update(1, %["show" => "false"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg04a.png"], "render" => true], %["kind" => "actor", "id" => 2, "props" => %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "2_", "file4" => "0_", "file5" => "06", "imgfilter" => "mono", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_2_0_06.png"]], %["kind" => "actor", "id" => 3, "props" => %["file0" => "花之宮瑞穂/", "file1" => "MIZ_", "file2" => "S_", "file3" => "2_", "file4" => "1_", "file5" => "01", "x" => "1040", "imgfilter" => "mono", "storage" => "dpng_fixed/data12/立ち絵/花之宮瑞穂/miz_s_2_1_01.png"]], %["kind" => "actor", "id" => 4, "props" => %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "2_", "file4" => "0_", "file5" => "01", "x" => "240", "imgfilter" => "mono", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_0_01.png"]]], [])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg04a.png"])']
[eval exp='global.QActors.update(2, %["file0" => "ユルシュール/", "file1" => "UFJ_", "file2" => "S_", "file3" => "2_", "file4" => "0_", "file5" => "06", "imgfilter" => "mono", "storage" => "dpng_fixed/data3/立ち絵/ユルシュール/ufj_s_2_0_06.png"], "avg")']
[eval exp='global.QActors.update(3, %["file0" => "花之宮瑞穂/", "file1" => "MIZ_", "file2" => "S_", "file3" => "2_", "file4" => "1_", "file5" => "01", "x" => "1040", "imgfilter" => "mono", "storage" => "dpng_fixed/data12/立ち絵/花之宮瑞穂/miz_s_2_1_01.png"], "avg")']
[eval exp='global.QActors.update(4, %["file0" => "柳ヶ瀬湊/", "file1" => "MIN_", "file2" => "S_", "file3" => "2_", "file4" => "0_", "file5" => "01", "x" => "240", "imgfilter" => "mono", "storage" => "dpng_fixed/data12/立ち絵/柳ヶ瀬湊/min_s_2_0_01.png"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[faceimg file="ルナ/LUN_F_0_0_03"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4641.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 59)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「即使低头拜托大家，无论是凑、尤希还是瑞穗，都没办法像你那样游刃有余吧？做出来的衣服都不怎么样，跟你的完全没法比」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「即使低头拜托"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["show" => "false"], "render" => false], %["kind" => "actor", "id" => 2, "props" => %["show" => "false"]], %["kind" => "actor", "id" => 3, "props" => %["show" => "false"]], %["kind" => "actor", "id" => 4, "props" => %["show" => "false"]]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png"])']
[layopt layer=13 page=fore visible=false]
[eval exp='global.QActors.update(2, %["show" => "false"], "avg")']
[eval exp='global.QActors.update(3, %["show" => "false"], "avg")']
[eval exp='global.QActors.update(4, %["show" => "false"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[facehide]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN10A", "show" => "true"], "render" => false]], [%["fade" => "anime:500:アニメーション/3dtile"]])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun10a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4642.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 60)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「抱歉」
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「抱歉」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0657.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 61)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这种事……闻所未闻。凑大失所望，尤希尔大人垂头丧气……瑞穗大人愤愤不平」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「这种事……闻所"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4643.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 62)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「全都是事实。凑鼓励着我们，尤希以她自己的方式在思考解决的办法。瑞穗虽然很受伤，但是绝对没有讨厌你」
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「全都是事实。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4644.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 63)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以我以想要做衣服为由拜托她们的时候，大家都同意帮助我了。为了把你带回樱公馆，她们都给了我帮助」
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「所以我以想要"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4645.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 64)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「本来不把这件事情告诉你，是为了不让你抱有期待。不能因为你对这边抱有期待，而让你的心情得到缓和。让你一人那么辛苦，我真是个残忍的恋人」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「本来不把这件"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0658.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 65)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「完全没有这回事……露娜所说的是对的。现在知道了这件事，我说不定会向你撒娇」
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「完全没有这回事"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0659.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 66)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢……对我那么严格，真是谢谢。多亏了这份严格，才让我干到了最后。虽然还有一步之遥」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「谢谢……对我那"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4646.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 67)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不要说什么一步之遥，你应该马上就能踏出那一步吧」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不要说什么一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4647.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 68)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「果然单凭我一个人什么都做不到。明明约好下次见面时要变得坚强起来，真是惭愧」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「果然单凭我一"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0660.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 69)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不对啊……」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不对啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["file" => "ev/LUN10B"], "render" => false]], [])']
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun10b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_03c", 70)']
[cm]
　不知何时，我开始泪流满面了。
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="不知何时，我开始泪流满面了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 71)']
[cm]
　作为一个男人，在女朋友面前哭泣，这是何等的差劲。但是，我却停不下来。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="作为一个男人，在女朋友面前哭"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0661.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 72)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜居然会为了我去低头求人……我完全没有想到露娜你会变得那么坚强」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「露娜居然会为了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0662.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 73)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢……我好高兴，露娜居然为了如此尽心尽力……」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「谢谢……我好高"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4648.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 74)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也是同样的心情，感谢你一直为我尽心尽力」
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我也是同样的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0663.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 75)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「大家齐心协力帮助我，我好高兴……」
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「大家齐心协力帮"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4649.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 76)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「大家都很喜欢你，现在也是很希望你能回来」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「大家都很喜欢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0664.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 77)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不光是这样……因为，大家都喜欢露娜……因为不想向露娜示弱，所以才会帮你的」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「不光是这样……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 78)']
[cm]
　我完全没有想到流泪会如此消耗体力。
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="我完全没有想到流泪会如此消耗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 79)']
[cm]
　尽管如此，依然泪流不止。现在我连睁开眼皮的力量都没了，我在露娜的怀里如同婴儿一样哭泣着。
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="尽管如此，依然泪流不止。现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0665.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 80)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢……」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「谢谢……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0666.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 81)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我喜欢的人，和我有着同样的心情，谢谢……」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「我喜欢的人，和"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0667.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 82)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「对我而言，最重要的大家啊，和我展望着同样的未来，谢谢……」
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「对我而言，最重"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data14/ボイス/v_yuu0668.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 83)']
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「大家……喜欢着我喜欢的人，谢谢……」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="【大藏游星】「大家……喜欢着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4650.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 84)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「接下来就交给我吧」
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「接下来就交给"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun4651.ogg")']
[eval exp='global.QReader.unit("本編/l12_03c", 85)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这次我一定会成为你的力量，绝对不会让你的努力付之东流的」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这次我一定会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png", "imgfilter" => "none"], "render" => true], %["kind" => "image", "id" => 4, "props" => %["show" => "false"], "render" => false]], [%["fade" => "overlap:1000"]])']
[eval exp='global.QImages.update(1, %["file" => "dpng_fixed/data2/画像/bg/bg_wh.png", "imgfilter" => "none"])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_03c", 86)']
[cm]
　婴儿如果安心下来的话就会睡着，现在的我如同被包裹在母亲怀里一般地感到安心。
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="婴儿如果安心下来的话就会睡着"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_03c", 87)']
[cm]
　从那遥远的记忆当中回归，现在的我应该能对这世上的一切都怀着感恩的心。
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="从那遥远的记忆当中回归，现在"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QReader.unit("本編/l12_03c", 88)']
[cm]
　眼泪终于停了下来。而这是何时的事情，失去意识的我无从知晓。
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="眼泪终于停了下来。而这是何时"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "motion/僔儍僢僞ー廲", "pri" => "900", "rep0" => "bg/EC02"], "render" => false]], [%["fade" => "cut"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "true"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/l12_04a.ks" target="*MAIN"]
