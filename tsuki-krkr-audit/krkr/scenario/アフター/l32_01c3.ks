; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"站起来是王子大人，坐下是女仆\"|\"2月中旬\""]
[eval exp='global.SceneName = "站起来是王子大人，坐下是女仆"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/l33_01a.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[stopse buf="3"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg08c.png"]
姑且像自己之前所想的那样试着躺在露娜的床上。然后像眼前的人一样把身体横过来躺着，露娜的脸近在咫尺。
[p page="姑且像自己之前所想的那样试着"]
[playse buf=0 storage="data13/ボイス/v_lun31779.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵，我还想象了你从上面压在我身上的样子，但是这样平等的感觉也挺好的」
[p page="【樱小路露娜】「呵，我还想象"]
[layopt layer=1 page=fore visible=false]
[playse buf=0 storage="data13/ボイス/v_asa31923.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我没有那么想过哦。我只想和你一起躺下而已」
[p page="【大藏游星】「我没有那么想过"]
[layopt layer=6 page=fore visible=false]
[playse buf=0 storage="data13/ボイス/v_lun31780.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嚯嚯」
[p page="【樱小路露娜】「嚯嚯」"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/ルナ/lun_m_2_0_12.png"]
[playse buf=0 storage="data13/ボイス/v_asa31924.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这样悠闲地聊着，互相注视着，不知不觉地睡着了或许也不错呢」
[p page="【大藏游星】「这样悠闲地聊着"]
[layopt layer=6 page=fore visible=true]
[layopt layer=6 page=fore visible=true]
[image layer=6 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_0_0_00.png"]
[playse buf=0 storage="data13/ボイス/v_lun31781.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那种情景也令人向往呢。然而即使我可以那样，你还是会忍不住进行身体的交往吧？真是个让人无可奈何的丈夫呢」
[p page="【樱小路露娜】「那种情景也令"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/ルナ/lun_m_2_0_10.png"]
[cm]
露娜今天好积极啊，我应该感到高兴吧。
[p page="露娜今天好积极啊，我应该感到"]
[playse buf=0 storage="data13/ボイス/v_asa31925.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜的脸看着好漂亮……甚至还有一些神秘的感觉呢」
[p page="【大藏游星】「露娜的脸看着好"]
[layopt layer=6 page=fore visible=true]
[layopt layer=6 page=fore visible=true]
[image layer=6 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_0_0_00.png"]
[playse buf=0 storage="data13/ボイス/v_lun31782.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，怎么突然说这些」
[p page="【樱小路露娜】「嗯，怎么突然"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/ルナ/lun_m_1_0_14.png"]
[playse buf=0 storage="data13/ボイス/v_asa31926.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不是突然哦。我是在营造气氛」
[p page="【大藏游星】「不是突然哦。我"]
[layopt layer=6 page=fore visible=true]
[layopt layer=6 page=fore visible=true]
[image layer=6 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_0_0_00.png"]
[playse buf=0 storage="data13/ボイス/v_lun31783.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗，抱歉打扰你了，说起来你是个英国绅士呢，口里说出来的话都是手段吗」
[p page="【樱小路露娜】「是吗，抱歉打"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/ルナ/lun_m_2_0_11.png"]
[playse buf=0 storage="data13/ボイス/v_asa31927.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「即使这样，我不认为自己是八千代小姐所说的月之王子大人。但是露娜有可能是月之大小姐呢」
[p page="【大藏游星】「即使这样，我不"]
[layopt layer=6 page=fore visible=true]
[layopt layer=6 page=fore visible=true]
[image layer=6 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_0_0_00.png"]
[playse buf=0 storage="data13/ボイス/v_lun31784.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这不是没什么区别吗」
[p page="【樱小路露娜】「这不是没什么"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/ルナ/lun_m_1_0_14.png"]
[playse buf=0 storage="data13/ボイス/v_asa31928.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为露娜很适合月亮（的比喻），名字也和月亮有关，另外在时装展开始前的电梯里，担任工作人员的女生们都说你『宛如月之妖精』」
[p page="【大藏游星】「因为露娜很适合"]
[layopt layer=6 page=fore visible=true]
[layopt layer=6 page=fore visible=true]
[image layer=6 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_0_0_00.png"]
[playse buf=0 storage="data13/ボイス/v_lun31785.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嚯，这还是第一次听说，原来如此，心情不错呢」
[p page="【樱小路露娜】「嚯，这还是第"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/ルナ/lun_m_2_0_10.png"]
[playse buf=0 storage="data13/ボイス/v_asa31929.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也心情大好哦，因为我正在和她们所说的那个人交往中」
[p page="【大藏游星】「我也心情大好哦"]
[layopt layer=6 page=fore visible=true]
[layopt layer=6 page=fore visible=true]
[image layer=6 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_0_0_00.png"]
[playse buf=0 storage="data13/ボイス/v_lun31786.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「别说了，情绪会变得无法控制的」
[p page="【樱小路露娜】「别说了，情绪"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data12/立ち絵/ルナ/lun_m_1_0_14.png"]
[playse buf=0 storage="data13/ボイス/v_asa31930.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这个状态下有必要控制情绪吗？」
[p page="【大藏游星】「这个状态下有必"]
[layopt layer=6 page=fore visible=true]
[layopt layer=6 page=fore visible=true]
[image layer=6 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_0_0_00.png"]
[cm]
[facehide]
[qlie tag="savefilter" arg="1"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/lun32b.png"]
[playbgm storage="data1/音楽/bgm42.ogg" vol="100"]
这句话使自己失去了控制，我们的嘴唇重合了，露娜也自然地接受了。终于做了自己想做的事，真是非常开心，那也是因为我正在和这么优秀的人接吻。
[p page="这句话使自己失去了控制，我们"]
[playse buf=0 storage="data13/ボイス/v_lun31787.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
[p page="【樱小路露娜】「嗯……」"]
[playse buf=0 storage="data13/ボイス/v_asa31931.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯」仔细想想，这是多么难得的事情啊。那一天，在樱公馆相会的时候，我根本想不到能够和这个人用这种方式结合。凛凛可畏、威风凛凛的我的主人，以男性的身份成为她的恋人什么的，至今依然有些不敢相信。如果真的有命运这种东西，我想感谢它。有了这么优秀的恋人，以后再也无法爱上其他人了吧。
[p page="【大藏游星】「嗯」仔细想想，"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/lun32a.png"]
[playse buf=0 storage="data13/ボイス/v_lun31788.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵……」唇与唇暂时分离，伴随着齿间漏出的寂寞声音，眼前的人儿用略带戏谑的微笑注视我。
[p page="【樱小路露娜】「呵……」唇与"]
[playse buf=0 storage="data13/ボイス/v_lun31789.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「仅此而已吗？」
[p page="【樱小路露娜】「仅此而已吗？"]
[playse buf=0 storage="data13/ボイス/v_asa31932.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不，我想做点下流的事」
[p page="【大藏游星】「不，我想做点下"]
[playse buf=0 storage="data13/ボイス/v_lun31790.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「有何不可？现在我可以接受，来吧」
[p page="【樱小路露娜】「有何不可？现"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/lun32b.png"]
[cm]
这也是之前想做的事情，再次覆盖她的嘴唇，将舌头伸入上下齿的缝隙之间。
[p page="这也是之前想做的事情，再次覆"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/lun32c.png"]
[playse buf=0 storage="data13/ボイス/v_lun31791.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
[p page="【樱小路露娜】「嗯……」"]
[playse buf=0 storage="data13/ボイス/v_asa31933.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啾……啾，嗯啾，啾……啾……」
[p page="【大藏游星】「啾……啾，嗯啾"]
[playse buf=0 storage="data13/ボイス/v_lun31792.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯姆……嘞咯，哈……嘞咯，嘞咯，嗯……嗯姆……」
[p page="【樱小路露娜】「嗯姆……嘞咯"]
[playse buf=0 storage="data13/ボイス/v_lun31793.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾……呵，哈……哈，啾……嗯，嘞咯……哈，嘞咯……」是因为嘴里有点痒吗，每次用舌头捣弄的时候，露娜的身体就会微微颤抖。说起来，她有着很敏感的体质。
[p page="【樱小路露娜】「嗯啾……呵，"]
[playse buf=0 storage="data13/ボイス/v_lun31794.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……嗯，啾……呜，嗯……！嗯，啾……哈，哈……嗯啾」
[p page="【樱小路露娜】「哈……嗯，啾"]
[playse buf=0 storage="data13/ボイス/v_lun31795.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾……嘞咯，嗯呜……啾，哼……嗯！嘞咯……哈，哈，嗯……啾」
[p page="【樱小路露娜】「啾……嘞咯，"]
[playse buf=0 storage="data13/ボイス/v_lun31796.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾，啾……嘞咯，嘞咯……嘞咯，啾，哈，哈，嗯啾……啾」好开心，如此这般舌头互相纠缠，感觉就像在和露娜玩游戏一样。那也是尚处于儿童时期的男女之间勉强可以进行的游戏。就像和喜欢的男子玩耍时嘴唇相接，进而尝试着轻轻地伸出舌头，对方也顺势配合的样子。其结果是，在不知道行为内容的情况下开始对这种互相追求的游戏产生兴趣，尽管有违道德，但是仍然能够坚称那是游戏。但是从这里向前……毫无疑问就是那个「行为」。
[p page="【樱小路露娜】「啾，啾……嘞"]
[playse buf=0 storage="data13/ボイス/v_asa31934.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……我帮你脱衣服吧」
[p page="【大藏游星】「露娜……我帮你"]
[playse buf=0 storage="data13/ボイス/v_lun31797.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……我丈夫很积极嘛，心情非常好」
[p page="【樱小路露娜】「嗯……我丈夫"]
[playse buf=0 storage="data13/ボイス/v_asa31935.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也心情不错。没被拒绝真是太好了」
[p page="【大藏游星】「我也心情不错。"]
[playse buf=0 storage="data13/ボイス/v_lun31798.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因为多数时候是我主动要求的，偶尔也想看看你把持不住的粗暴姿态」对不起，我一点也不粗暴。比起那个，现在我还在考虑怎么做才能让露娜高兴，我能满足她的期待吗。
[p page="【樱小路露娜】「因为多数时候"]
[playse storage="data5/効果音/se132.ogg" buf="1"]
[cm]
哈！从现在开始，必须制造出我能做到最后的假象。要是再发生以前那种事情的话，就会让露娜怀疑自己的身体是不是没有魅力，最后使她蒙羞。
[p page="哈！从现在开始，必须制造出我"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/lun32d.png"]
[playse buf=0 storage="data13/ボイス/v_lun31799.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……呵呵，像这样给你看我的身体是第几次了呢？虽然不想忘记那种羞耻」
[p page="【樱小路露娜】「哈……呵呵，"]
[stopse buf="1"]
[playse buf=0 storage="data13/ボイス/v_asa31936.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我觉得很漂亮……真的，我最喜欢露娜的身体了。非常漂亮，甚至让人觉得很神圣」我以事实作为借口，趁现在张开防线。
[p page="【大藏游星】「我觉得很漂亮…"]
[playse buf=0 storage="data13/ボイス/v_lun31800.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这是我的荣幸呢……就连平时不怎么显露性趣的你，也对我的身体如此兴奋」明明我正在说神圣的话题。
[p page="【樱小路露娜】「这是我的荣幸"]
[playse buf=0 storage="data13/ボイス/v_lun31801.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这么说了之后总感觉，自从和你结合以来，就连我的身体也变得更有女性魅力了不是吗？昨天在更衣室也这么想了」
[p page="【樱小路露娜】「这么说了之后"]
[playse buf=0 storage="data13/ボイス/v_lun31802.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么样，能够满足身为男子的你的期待吗」
[p page="【樱小路露娜】「怎么样，能够"]
[playse buf=0 storage="data13/ボイス/v_asa31937.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是的。我觉得非常有魅力，美丽的露娜大人」
[p page="【小仓朝日】「是的。我觉得非"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/lun32e.png"]
[playse storage="data5/効果音/se132.ogg" buf="1"]
哈！完了，迷迷糊糊地用女性口吻回答了！
[p page="哈！完了，迷迷糊糊地用女性口"]
[playse buf=0 storage="data13/ボイス/v_lun31803.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你啊，这个笑话可不好笑呢。我觉得英国绅士应该懂得选择时间和场合吧？」
[p page="【樱小路露娜】「你啊，这个笑"]
[playse buf=0 storage="data13/ボイス/v_asa31938.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜的身体很有魅力哦，这是千真万确的」
[p page="【大藏游星】「露娜的身体很有"]
[playse buf=0 storage="data13/ボイス/v_lun31804.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「莫非，你该不会仅仅通过胸部隆起的大小来判断一个人吧。我可不打算依从那么低俗的丈夫哦？」
[p page="【樱小路露娜】「莫非，你该不"]
[stopse buf="1"]
[playse buf=0 storage="data13/ボイス/v_asa31939.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是胸部还是小一点比较好哦。模特里面没有胸大的人吧，因为衣服的线条看起来非常漂亮哦」
[p page="【大藏游星】「但是胸部还是小"]
[playse buf=0 storage="data13/ボイス/v_lun31805.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不要一本正经地胡说八道。如果你是那种水平的话，我应该让你加深对女性身体的兴趣，一直烦恼着『再稍微大一点比较好吧』，我真是个笨蛋」
[p page="【樱小路露娜】「不要一本正经"]
[playse buf=0 storage="data13/ボイス/v_asa31940.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「比起那个，露娜为什么会在意这种事呢？大了之后有什么好处吗？」
[p page="【大藏游星】「比起那个，露娜"]
[playse buf=0 storage="data13/ボイス/v_lun31806.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你啊，向全世界接受丰胸手术的人道歉吧。我虽然因为身体原因不能接受手术，但是那种心情我十二分地理解」
[p page="【樱小路露娜】「你啊，向全世"]
[playse buf=0 storage="data13/ボイス/v_asa31941.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「完全不明白。因为露娜的身材已经很完美了。不过，我可以理解世界上存在『大的比较好』这种潮流」
[p page="【大藏游星】「完全不明白。因"]
[playse buf=0 storage="data13/ボイス/v_lun31807.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「过了成长期以后，圆希尔开始变得很喜欢谈论身高、胸围、腰围的数值呢。明明其他方面没有一个比她差，那个女人仅仅因为这一点而欢呼雀跃，真让人火冒三丈（注：露娜所说的“圆希尔”等于“圆形的尤希尔”）」不愧是露娜，很有孩子气呢。
[p page="【樱小路露娜】「过了成长期以"]
[playse buf=0 storage="data13/ボイス/v_lun31808.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「有一次我不经意间说出了自己的数字，电话那边的人兴奋到以头撞墙的程度呢。我怒不可遏，就把她记的『说』这个动词矫正成了『嗍』」
[p page="【樱小路露娜】「有一次我不经"]
[playse buf=0 storage="data13/ボイス/v_lun31809.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「从那以后，我就再也不碰这个话题了。你明白我的心情吗」
[p page="【樱小路露娜】「从那以后，我"]
[playse buf=0 storage="data13/ボイス/v_asa31942.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哼嗯。在现有感情之外，我对身体上的特征并不抱有特别的感情哦」
[p page="【大藏游星】「哼嗯。在现有感"]
[playse buf=0 storage="data13/ボイス/v_lun31810.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗。嘛，那样也好。那么当然了，你现在应该能够没有任何不自由地与我结合吧？」来了！
[p page="【樱小路露娜】「是吗。嘛，那"]
[playse storage="data5/効果音/se134.ogg" buf="1"]
[cm]
顺便一提，我现在完全没达到露娜所期望的身体状态。比起那个，在说了这些话以后，「兴奋起来吧」这种要求本来就是强人所难。
[p page="顺便一提，我现在完全没达到露"]
[playse buf=0 storage="data13/ボイス/v_lun31811.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我愿意把身体交给你。来吧，赌上我的尊严，你能够没有任何问题地爱我对吧，老公？」而且略微读到了我的心思。嘛，虽然从外表可以看出来也说不定，但是「真的一点也没兴奋」这种话很难说出口。我要想办法在那之前让自己的身体发生反应……为此，我试着大胆地剥开露娜的衣服。
[p page="【樱小路露娜】「我愿意把身体"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/lun33a.png"]
[playse buf=0 storage="data13/ボイス/v_lun31812.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嚯、嚯……这可真是相当大胆呢。原来如此，你也是嘴上说一套，实际上很喜欢这种性感的姿势呢」来吧，加油吧。来吧，现在开始兴奋吧。露娜是读取我心思的天才，但她暂时被羞耻心分散了注意力，我想在她冷静下来之前决出胜负。
[p page="【樱小路露娜】「嚯、嚯……这"]
[playse buf=0 storage="data13/ボイス/v_lun31813.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「明确地说，我觉得这个样子非常丢人，身体全部都暴露无疑了。正因为是你，我才允许这样，希望你理解这一点」
[p page="【樱小路露娜】「明确地说，我"]
[playse buf=0 storage="data13/ボイス/v_asa31943.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「当然。这是我的荣幸哦」
[p page="【大藏游星】「当然。这是我的"]
[playse buf=0 storage="data13/ボイス/v_lun31814.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「另外有空让朝日也摆出同样的造型」
[p page="【樱小路露娜】「另外有空让朝"]
[playse buf=0 storage="data13/ボイス/v_asa31944.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个等到朝日登场的时候再问吧」比起那个，现在被她这么说了以后，难得兴奋起来的心情又变淡了，所以请别再这样了。
[p page="【大藏游星】「那个等到朝日登"]
[playse buf=0 storage="data13/ボイス/v_asa31945.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「话说回来，露娜，在那之后我也做了一些研究」
[p page="【大藏游星】「话说回来，露娜"]
[playse buf=0 storage="data13/ボイス/v_lun31815.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「研究？」
[p page="【樱小路露娜】「研究？」"]
[playse buf=0 storage="data13/ボイス/v_asa31946.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。为了让露娜高兴，应该怎么做才好、做什么才好……我学习了很多」
[p page="【大藏游星】「嗯。为了让露娜"]
[playse buf=0 storage="data13/ボイス/v_asa31947.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为我也不喜欢强迫你，真心不愿意的话就说出来哦。但是我希望尽我所能地让露娜高兴」
[p page="【大藏游星】「因为我也不喜欢"]
[playse buf=0 storage="data13/ボイス/v_lun31816.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「为了让我高兴，意思是？」
[p page="【樱小路露娜】「为了让我高兴"]
[playse buf=0 storage="data13/ボイス/v_asa31948.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「用舌头」我把脸凑到了露娜重要的地方，并不是脑袋被人摁住一样。
[p page="【大藏游星】「用舌头」我把脸"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/lun33b.png"]
[playse buf=0 storage="data13/ボイス/v_asa31949.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我要爱抚露娜敏感的地方」
[p page="【大藏游星】「我要爱抚露娜敏"]
[playse buf=0 storage="data13/ボイス/v_lun31817.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘿呜」舌头滑过，露娜马上漏出了甜美的气息。她果然是敏感体质。但我不可能在这里停下，舌头像伸进去一样开始向露娜的里面入侵。
[p page="【樱小路露娜】「嘿呜」舌头滑"]
[playse buf=0 storage="data13/ボイス/v_lun31818.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘿呀！？呀，哈，滑、滑了……感觉、刚才、滑了一下……（注：某种粘液可以减小运动物体之间的摩擦力）」她好像对我说了些什么，但是我没办法回答，只能继续这样爱抚。
[p page="【樱小路露娜】「嘿呀！？呀，"]
[playse buf=0 storage="data13/ボイス/v_lun31819.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，呵啊，啊，呀……等、等等，等一下，等一下等一下，凡事都该有个先后顺序吧……嘿呜！」这是露娜比较容易发现的弱点之一，但是我希望她明白，我没有实行她最怕的全身爱抚已经很算是温柔了。
[p page="【樱小路露娜】「哈，呵啊，啊"]
[playse buf=0 storage="data13/ボイス/v_lun31820.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，啊，嗯……！呜，哈，呀……受、受不了……」
[p page="【樱小路露娜】「哈，啊，嗯…"]
[playse buf=0 storage="data13/ボイス/v_lun31821.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊啊啊！啊，哈……呵，这种、未知的感觉、受不了……嗯，咕……啊，呀……！」
[p page="【樱小路露娜】「啊啊啊！啊，"]
[playse buf=0 storage="data13/ボイス/v_lun31822.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘿，呜呜，呜……啊，呀……！嗯！为什、么……我会发出这种声音……呜呜，不行……」露娜剧烈地颤抖了一下，是因为很害羞吗？真的忍受不住了吗？她没有了平时的坚强。也可能是因为我的手牢牢地按着她，使她无处可逃吧……漏出甘甜的气息并拼命挣扎。
[p page="【樱小路露娜】「嘿，呜呜，呜"]
[playse buf=0 storage="data13/ボイス/v_lun31823.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，呵啊，啊……呀！呜……嘿！啊，啊，忍耐不住……嗯！哈，呵……」
[p page="【樱小路露娜】「啊，呵啊，啊"]
[playse buf=0 storage="data13/ボイス/v_lun31824.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈……哈嗯！啊，哈……嘿，呼……啊，啊，啊……呜，呀……这、这种事情……呜呜，我不想被这样……」
[p page="【樱小路露娜】「哈，哈……哈"]
[playse buf=0 storage="data13/ボイス/v_lun31825.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「另、另外……让未来的丈夫、做这种事情、没问题吗，我在想这个问题……」我现在说不了话，所以握住她的手作为回答，我完全没关系的。幸好我本来是个女仆，这种侍奉精神已经在我心里扎下了根。舌头动啊、动啊，舔到精疲力尽为止。
[p page="【樱小路露娜】「另、另外……"]
[playse buf=0 storage="data13/ボイス/v_lun31826.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「等、等一下等一下等一下，莫非你在这种时候发挥了女仆心理……嗯！连这个行为都要用你那愚痴的侍奉精神为我尽力吗！？」
[p page="【樱小路露娜】「等、等一下等"]
[playse buf=0 storage="data13/ボイス/v_lun31827.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呀、等等等等一……那么、小心的、规规矩矩的、毫不妥协的、一心一意的朝日的心用来做这种事的话……嘿啊！」
[p page="【樱小路露娜】「呀、等等等等"]
[playse buf=0 storage="data13/ボイス/v_lun31828.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「等、等一下，听我说……啊嗯！你不是说过如果我说了真心不愿意的话你就会停下来吗……呵啊，嘿啊！不、不要，不行不行不行……嘿啊啊啊啊！」
[p page="【樱小路露娜】「等、等一下，"]
[playse buf=0 storage="data13/ボイス/v_lun31829.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊啊——！朝日救我……呀啊啊啊啊——！」很遗憾，朝日不在这里哦。她变成星星了。之后，我精心地舔舐她的体内和入口，对反应强烈的地方持续刺激，在那个为之尽力的身体无数次的颤抖中，持续侍奉了30分钟以上。
[p page="【樱小路露娜】「啊，啊啊——"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/lun33c.png"]
[playse buf=0 storage="data13/ボイス/v_lun31830.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「已经……明白了……我痛切地感受到了你对我的珍惜之情……」
[p page="【樱小路露娜】「已经……明白"]
[playse buf=0 storage="data13/ボイス/v_lun31831.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以，暂时别再……用舌头了……身、身体……已经动不了了……」做得有点过了。露娜筋疲力尽了，我对她的爱太强了，以至于不知不觉地埋头于侍奉了。
[p page="【樱小路露娜】「所以，暂时别"]
[playse buf=0 storage="data13/ボイス/v_asa31950.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……对不起，我对你的爱一发不可收拾」用侍奉精神对露娜尽力之后，自己的感情也慢慢地兴奋起来了。正在为心爱之人尽力的真实感给我心里带来了爱意和兴奋。看到被我的行为折腾得气喘吁吁的露娜，我的心被爱意紧紧包围。
[p page="【大藏游星】「露娜……对不起"]
[playse buf=0 storage="data13/ボイス/v_lun31832.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你啊……当爱情暴走的时候就会有病娇气质，要小心一点……」
[p page="【樱小路露娜】「你啊……当爱"]
[playse buf=0 storage="data13/ボイス/v_asa31951.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那种时候你只要说『我想画服装设计图』，我就会戛然而止吧」
[p page="【大藏游星】「那种时候你只要"]
[playse buf=0 storage="data13/ボイス/v_lun31833.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「原来如此，还有那种手段……」
[p page="【樱小路露娜】「原来如此，还"]
[playse buf=0 storage="data13/ボイス/v_asa31952.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「另外我觉得现在可以结为一体了。稍微有点累也说不定，可以陪我吗」
[p page="【大藏游星】「另外我觉得现在"]
[playse buf=0 storage="data13/ボイス/v_lun31834.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「好啊……我宁愿那样，因为我也能欣赏你的表情呢……在此之前都是你在单方面地侍奉我，不可否认有一些美中不足的感觉……」
[p page="【樱小路露娜】「好啊……我宁"]
[playse buf=0 storage="data13/ボイス/v_lun31835.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「看不到你有感觉之后困惑的样子，我果然无法满足……来吧，让我好好欣赏你的脸……」
[p page="【樱小路露娜】「看不到你有感"]
[playse buf=0 storage="data13/ボイス/v_asa31953.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「谢谢你那么爱我」脱下裤子，我的身体已经准备好了。虽然有点害羞，但是我果然很喜欢露娜。
[p page="【大藏游星】「谢谢你那么爱我"]
[playse buf=0 storage="data13/ボイス/v_lun31836.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你、刚才、绝对在想什么错误的事情吧……因为这和爱情稍微有点方向不同吧……？」
[p page="【樱小路露娜】「你、刚才、绝"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/lun33d.png"]
[playse buf=0 storage="data13/ボイス/v_lun31837.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……！」侍奉了30分钟的露娜的身体，已经做好了接受我的准备。对准她的入口往里一推，我身体的一部分就顺滑地埋没到她的体内了。
[p page="【樱小路露娜】「嗯……！」侍"]
[playse buf=0 storage="data13/ボイス/v_lun31838.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，呵啊……呵，被折腾了那么久之后……这么……！」露娜搂住了我的身体，明明她不喜欢暴露沉迷于这种事情的自己。
[p page="【樱小路露娜】「嗯，呵啊……"]
[playse buf=0 storage="data13/ボイス/v_lun31839.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，哈，啊……呀，嗯，呵……嗯！嗯，哈，啊啊啊啊！」
[p page="【樱小路露娜】「啊，哈，啊…"]
[playse buf=0 storage="data13/ボイス/v_lun31840.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，呀！嗯，哈，啊，呜呜……嗯，嗯！哈，哈啊……」
[p page="【樱小路露娜】「啊，呀！嗯，"]
[playse buf=0 storage="data13/ボイス/v_lun31841.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜，呵……呼……呜，老公……很舒服、不是吗……！」
[p page="【樱小路露娜】「呜，呵……呼"]
[playse buf=0 storage="data13/ボイス/v_asa31954.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「真的……？太开心了……」
[p page="【大藏游星】「真的……？太开"]
[playse buf=0 storage="data13/ボイス/v_lun31842.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，呵，哈……嗯！哈，啊……呜，嗯，啊呜……呵……」
[p page="【樱小路露娜】「嗯，呵，哈…"]
[playse buf=0 storage="data13/ボイス/v_lun31843.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈！啊，呀，咕……嗯！哈，哈……呜，呜……这种……这种事情每天都做的话……」
[p page="【樱小路露娜】「哈！啊，呀，"]
[playse buf=0 storage="data13/ボイス/v_asa31955.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶……？」
[p page="【大藏游星】「诶……？」"]
[playse buf=0 storage="data13/ボイス/v_lun31844.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「开始和你一起生活之后……一段时间内，每天，都会做这种事情……吧……」
[p page="【樱小路露娜】「开始和你一起"]
[playse buf=0 storage="data13/ボイス/v_lun31845.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「和你一起的话，那样也没关系吧……暂时沉迷于恋爱……也很快乐的样子……哈哈」
[p page="【樱小路露娜】「和你一起的话"]
[playse buf=0 storage="data13/ボイス/v_lun31846.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「最重要的是，我想看到单纯的你专注于我的样子……呵呵，现在的表情也不错……嗯」
[p page="【樱小路露娜】「最重要的是，"]
[playse buf=0 storage="data13/ボイス/v_asa31956.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我的脸……明明不用看也可以……呵，哈……但是露娜能看到我的脸意味着，反之也是当然的哦……？」
[p page="【大藏游星】「我的脸……明明"]
[playse buf=0 storage="data13/ボイス/v_lun31847.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我已经放弃了……只要能看到你高潮瞬间的表情的话，那就可以了……呃呵……」
[p page="【樱小路露娜】「我已经放弃了"]
[playse buf=0 storage="data13/ボイス/v_asa31957.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个……就算道歉也不会原谅我吧……」太丢人了，但是很快就能看到那个表情。现在也是马上就要到达的感觉。露娜的身体里面很紧。之前已经侍奉过了，现在还是被紧紧包围，就连我的快感的时机也被她支配着一样。
[p page="【大藏游星】「那个……就算道"]
[playse buf=0 storage="data13/ボイス/v_lun31848.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……哈，嗯，哈……呜，啊……嗯！呜，哈……」
[p page="【樱小路露娜】「哈……哈，嗯"]
[playse buf=0 storage="data13/ボイス/v_lun31849.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜——，呼……嗯！嗯！哈，哈……啊！啊，呵啊……」
[p page="【樱小路露娜】「呜——，呼…"]
[playse buf=0 storage="data13/ボイス/v_lun31850.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈，啊……嗯！呵，哈……呜，呜……啊，哈，啊……！」
[p page="【樱小路露娜】「哈，哈，啊…"]
[playse buf=0 storage="data13/ボイス/v_asa31958.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈……嗯，咕……露娜……哈，啊，我，已经……」
[p page="【大藏游星】「哈，哈……嗯，"]
[playse buf=0 storage="data13/ボイス/v_lun31851.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，呼……哈哈，很好哟……那个难受的表情真是可爱到爆……希望你为了我们的行为再多努力一下……嗯，嗯，哈……」她用脉脉含情的眼神侧着一瞥来偷窥我的脸，露娜好像很爱这种表情。知道了露娜期望看到我高潮的表情，于是我朝着自己迸发的瞬间，开始了最后的抽插，甚至能听到体液混合的声音。
[p page="【樱小路露娜】「嗯，呼……哈"]
[playse buf=0 storage="data13/ボイス/v_asa31959.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，啊，哈……啊，嗯……呵，嗯，呵……哈……」
[p page="【大藏游星】「哈，啊，哈……"]
[playse buf=0 storage="data13/ボイス/v_lun31852.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈……哈，啊，呵……哈，啊，嗯……咦……嗯，嗯！」
[p page="【樱小路露娜】「哈，哈……哈"]
[playse buf=0 storage="data13/ボイス/v_lun31853.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……哈，哈啊……！嗯！哈，再来……很好……哈，啊，啊，嗯，呜……！」
[p page="【樱小路露娜】「嗯……哈，哈"]
[playse buf=0 storage="data13/ボイス/v_lun31854.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊呜……！呜，再、稍微……哈，啊，嗯……把脸……转过来……嗯！哈，啊，啊！哈……！」我本想通过接吻来隐藏，但是既然她这么要求，我只好把互相拥抱的身体分开，两手撑在露娜的头两边，使自己的脸正对着她。
[p page="【樱小路露娜】「啊呜……！呜"]
[playse buf=0 storage="data13/ボイス/v_asa31960.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，哈……呵，哈……露娜……啊，哈……嗯」
[p page="【大藏游星】「哈，哈……呵，"]
[playse buf=0 storage="data13/ボイス/v_lun31855.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵啊，咕……呜，嗯，哈……嗯！咕……嗯！哈，哈……！」
[p page="【樱小路露娜】「呵啊，咕……"]
[playse buf=0 storage="data13/ボイス/v_lun31856.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，嗯……啊！啊，嗯，啊……！呜啊，咕，哈，嗯……嗯！嘿呜！」
[p page="【樱小路露娜】「哈，嗯……啊"]
[playse buf=0 storage="data13/ボイス/v_lun31857.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈，啊……啊！啊，哈……啊，你的……最可爱的表情……！」
[p page="【樱小路露娜】「哈，哈，啊…"]
[playse buf=0 storage="data13/ボイス/v_asa31961.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈，啊，露娜……对不起，要出来了……！」我忍住想要抱紧她的冲动，把自己马上就要爆炸的东西从她的最深处拔了出来。
[p page="【大藏游星】「哈，啊，露娜…"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data13/ボイス/v_lun31858.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，还有人在这种时候拔出来吗――啊，啊，啊，呀，啊……！啊啊啊啊啊啊啊！」
[p page="【樱小路露娜】「啊，还有人在"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/lun33e.png"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data13/ボイス/v_lun31859.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊！啊啊啊啊啊！啊……啊啊啊啊啊啊！」
[p page="【樱小路露娜】「啊！啊啊啊啊"]
[playse buf=0 storage="data13/ボイス/v_asa31962.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，咕……！嗯，哈，啊……啊，呵——……」比她白皙的肌肤远远更脏的欲望撒到她的身体上，我的身体也剧烈地颤抖着。
[p page="【大藏游星】「嗯，咕……！嗯"]
[playse buf=0 storage="data13/ボイス/v_lun31860.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……啊……明明以前说过，我想用自己的身体承受你忍耐不住吐出来的东西……」
[p page="【樱小路露娜】「啊……啊……"]
[playse buf=0 storage="data13/ボイス/v_asa31963.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……但是为了彼此的将来，等我们结合以后再那样——我也这样说过吧……？」
[p page="【大藏游星】「嗯……但是为了"]
[playse buf=0 storage="data13/ボイス/v_lun31861.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「而、而且……」
[p page="【樱小路露娜】「而、而且……"]
[playse buf=0 storage="data13/ボイス/v_asa31964.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯？」
[p page="【大藏游星】「嗯？」"]
[playse buf=0 storage="data13/ボイス/v_lun31862.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「被下半身吸引了注意力，没有看到你高潮瞬间的最好表情……！开什么玩笑，笨蛋……现在马上给我做出那个表情……！」
[p page="【樱小路露娜】「被下半身吸引"]
[playse buf=0 storage="data13/ボイス/v_asa31965.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……明天还有面试，下次吧」
[p page="【大藏游星】「嗯……明天还有"]
[playse buf=0 storage="data13/ボイス/v_lun31863.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，是吗……哼哼，但是你这个人连面试都忘了，渴望着我的身体……彼此都必须反省了，但是心情不坏……」结果最后还是变成了由我主动要求这个行为，果然无法接受。
[p page="【樱小路露娜】「啊，是吗……"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[qlie tag="savefilter" arg="0"]
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[return]
[endif]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg30a.png"]
后日谈。里想奈在哥哥面前用堂堂正正的态度完成了面试，赢得了他笑着给予的所谓「强盗似的1分」的加分，从四月开始就可以成为菲利亚学院女子部一年级学生了。我也平安无事地及格了，这样就能让罕见地抱着「万一发生什么事，都是我的错吧」这种不安的露娜放心了。可喜可贺。
[p page="后日谈。里想奈在哥哥面前用堂"]
[cm]
[cm]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/アフター/l33_01a.ks" target="*MAIN"]
