; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"小王子（圣·埃克絮佩里同名小说）\"|\"12月下旬\""]
[eval exp='global.SceneName = "小王子（圣·埃克絮佩里同名小说）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/l12_04d2.ks" target="*MAIN"]
[endif]
[eval exp="1"]
[endif]

*REPLAY1
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[eval exp="1"]
[endif]
[if exp="Q.AVG_SceneOnSkip==1"]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[stopse buf="3"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=640 top=360]
[image layer=base page=fore storage="data2/画像/bg/bg07c.png" opacity=$FF]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore left=640 top=360]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png" opacity=$FF]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[playbgm storage="data1/音楽/bgm01.ogg" vol="100" loop="true" time="800" pan="50" voltype="bgm"]
[endif]
[eval exp="0"]
嗯，我知道把主导权交给露娜的话就会发生很悲惨的事……
[p page="嗯，我知道把主导权交给露娜的"]
[facehide]
[playse buf=0 storage="data14/ボイス/v_yuu0756.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我果然还是想作为男生当你的男朋友哦」
[p page="【大藏游星】「我果然还是想作"]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore left=640 top=360]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png" opacity=$FF]
[playse buf=0 storage="data1/ボイス/v_lun6082.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，如你所愿也无所谓」
[p page="【樱小路露娜】「嗯，如你所愿"]
[playse buf=0 storage="data14/ボイス/v_yuu0757.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「虽然好像还有点不太习惯的感觉」实际上考虑到也许还有机会和露娜拥抱，于是私下里用手机上网做了各种调查，应该会比昨天（正确来说是今天）做得更好吧。
[p page="【大藏游星】「虽然好像还有点"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg07c.png"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_00.png"]
[faceimg show="true"]
嘿呀，把露娜从膝盖上放了下来。
[p page="嘿呀，把露娜从膝盖上放了下来"]
[playse buf=0 storage="data1/ボイス/v_lun6083.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
[p page="【樱小路露娜】「嗯？」"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_07.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0758.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不，因为是平等的立场，所以不存在谁主导的问题，不过我在想能不能说一下我想做的事」
[p page="【大藏游星】「不，因为是平等"]
[layopt layer=7 page=fore visible=false]
[cm]
我抱住了露娜纤细的肩膀，她迅速看了一眼我的手。
[p page="我抱住了露娜纤细的肩膀，她迅"]
[playse buf=0 storage="data1/ボイス/v_lun6084.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「原来如此，你想做的事情吗？我也有兴趣呢」
[p page="【樱小路露娜】「原来如此，你"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_10.png"]
[cm]
从正面这样看过去，就会明白露娜的脸长得非常端庄。这是个美人，也许是因为受她皮肤和头发颜色的影响，很少有人会认真地直视她的脸。但是这样正面观察的话就会明白，这漂亮姑娘跟了我真是有点浪费了。
[p page="从正面这样看过去，就会明白露"]
[playse buf=0 storage="data14/ボイス/v_yuu0759.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我想和你接吻」
[p page="【大藏游星】「我想和你接吻」"]
[playse buf=0 storage="data1/ボイス/v_lun6085.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「接吻吗？不算坏，我也想和你接吻」
[p page="【樱小路露娜】「接吻吗？不算"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_12.png"]
[playse buf=0 storage="data1/ボイス/v_lun6086.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「没想过会被你抱着肩膀、被你的手抚摸着接吻，稍微有点紧张」
[p page="【樱小路露娜】「没想过会被你"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_10.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0760.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜，闭上眼睛」
[p page="【大藏游星】「露娜，闭上眼睛"]
[playse buf=0 storage="data1/ボイス/v_lun6087.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯。嘛，也好吧」
[p page="【樱小路露娜】「嗯。嘛，也好"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_12.png"]
[cm]
露娜好像意识到了平等立场的约定，把我说的话斟酌了一遍之后闭上了眼睛。
[p page="露娜好像意识到了平等立场的约"]
[playse buf=0 storage="data1/ボイス/v_lun6088.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯」
[p page="【樱小路露娜】「嗯」"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_11.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0761.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」
[p page="【大藏游星】「嗯……」"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun6089.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯么」她坦率地接受着我的吻。我想起了获得最优秀奖时候的事情，心情变得极好。
[p page="【樱小路露娜】「嗯么」她坦率"]
[playse buf=0 storage="data14/ボイス/v_yuu0762.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯……」我亲了一下她的后颈，露娜的身体一颤。
[p page="【大藏游星】「嗯……」我亲了"]
[playse buf=0 storage="data1/ボイス/v_lun6090.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
[p page="【樱小路露娜】「嗯……」"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_16.png"]
[playse buf=0 storage="data1/ボイス/v_lun6091.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，嗯，嗯？意外的很性急嘛。不，你可以这么做，不过还真是很积极呢」
[p page="【樱小路露娜】「嗯，嗯，嗯？"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_13.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0763.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我想试一下你对朝日做过的事」
[p page="【大藏游星】「我想试一下你对"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun6092.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那会让我困扰的」
[p page="【樱小路露娜】「那会让我困扰"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_08.png"]
[cm]
干净利落地拒绝了。
[p page="干净利落地拒绝了。"]
[playse buf=0 storage="data14/ボイス/v_yuu0764.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「为什么？」
[p page="【大藏游星】「为什么？」"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun6093.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因为我和朝日是主从关系，与现在和你的关系不同」
[p page="【樱小路露娜】「因为我和朝日"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_m_2_0_08.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0765.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「并不是要做完全一样的事情哦，我只是在说我想模仿一下露娜的积极性」
[p page="【大藏游星】「并不是要做完全"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun6094.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那是当然，怎么可能让你对我做同样的事情啊」
[p page="【樱小路露娜】「那是当然，怎"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_m_2_2_08.png"]
[playse buf=0 storage="data1/ボイス/v_lun6095.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你以为我是如何玩弄朝日的？如果你说要我把裙子卷到极限位置的话，就算是将来的丈夫，我也会向八千代告状的」
[p page="【樱小路露娜】「你以为我是如"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_m_2_2_00.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0766.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「求你别这样。把其他人卷入进来就太狡猾了哦。况且（把裙子卷起来什么的）这是你自己说的吧？」
[p page="【大藏游星】「求你别这样。把"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun6096.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我是对朝日那么说的，所以没问题，因为无论我说什么朝日都会听的」
[p page="【樱小路露娜】「我是对朝日那"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_m_2_0_04.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0767.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜就知道喜欢朝日，你也喜欢一下游星好不好」
[p page="【大藏游星】「露娜就知道喜欢"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[cm]
[cm]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png"]
[layopt layer=1 page=fore visible=false]
[facehide]
嘿咻，再次抱起露娜，让她坐到我的大腿上。
[p page="嘿咻，再次抱起露娜，让她坐到"]
[playse buf=0 storage="data1/ボイス/v_lun6097.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你的力气还真大呢……」
[p page="【樱小路露娜】「你的力气还真"]
[playse buf=0 storage="data14/ボイス/v_yuu0768.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为我是男孩子嘛」
[p page="【大藏游星】「因为我是男孩子"]
[playse buf=0 storage="data1/ボイス/v_lun6098.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「被那种力量推倒的话，无力的我是抵抗不了的呢」
[p page="【樱小路露娜】「被那种力量推"]
[playse buf=0 storage="data14/ボイス/v_yuu0769.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我不会强迫你哦，因为我不想被露娜讨厌」我温柔地抱住她的肩膀。露娜就像自己说的一样，觉得没有作用，所以没有抵抗。继续亲吻她的耳垂，从背后咬住，让舌头在上面游走。
[p page="【大藏游星】「我不会强迫你哦"]
[playse buf=0 storage="data1/ボイス/v_lun6099.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」不停地舔着她的耳垂，我发现露娜的身体正在微微颤抖。
[p page="【樱小路露娜】「嗯……」不停"]
[playse buf=0 storage="data1/ボイス/v_lun6100.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「咳……咳、咳……！」好像很痒的样子……然而因为我现在很想抱露娜，所以要继续爱抚，把舌头伸进她的耳朵里。
[p page="【樱小路露娜】「咳……咳、咳"]
[playse buf=0 storage="data1/ボイス/v_lun6101.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哦呵呵呵呵呵呵呵呵呵——……」
[p page="【樱小路露娜】「哦呵呵呵呵呵"]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11b.png"]
[cm]
露娜发出了无法形容的微妙声音。
[p page="露娜发出了无法形容的微妙声音"]
[playse buf=0 storage="data1/ボイス/v_lun6102.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那是什么……不同寻常的酥痒……好吧我知道了，到此为止」
[p page="【樱小路露娜】「那是什么……"]
[playse buf=0 storage="data14/ボイス/v_yuu0770.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「今天不能做到最后吗？」
[p page="【大藏游星】「今天不能做到最"]
[playse buf=0 storage="data1/ボイス/v_lun6103.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你真直接呢，让我都害羞起来了」
[p page="【樱小路露娜】「你真直接呢，"]
[playse buf=0 storage="data14/ボイス/v_yuu0771.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「有点害羞吧，其实从露娜过来的时候我就在想了」
[p page="【大藏游星】「有点害羞吧，其"]
[playse buf=0 storage="data1/ボイス/v_lun6104.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵，原来你早有打算」
[p page="【樱小路露娜】「呵，原来你早"]
[playse buf=0 storage="data14/ボイス/v_yuu0772.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯。比如展会的事情啊、这一个月是怎么过的，想说的事情太多了，实在是让人头疼」
[p page="【大藏游星】「嗯。比如展会的"]
[playse buf=0 storage="data14/ボイス/v_yuu0773.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「而且全部说完也没时间，我打算以后慢慢再说」
[p page="【大藏游星】「而且全部说完也"]
[playse buf=0 storage="data14/ボイス/v_yuu0774.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是只有这份心情没有办法抑制，想在这里解决。如果露娜同意的话，我想和你肌肤相亲」
[p page="【大藏游星】「但是只有这份心"]
[playse buf=0 storage="data1/ボイス/v_lun6105.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你这样太会耍滑头了吧。引出今天发生的事情和分开期间的事情之后，我也不可能拒绝了」
[p page="【樱小路露娜】「你这样太会耍"]
[playse buf=0 storage="data14/ボイス/v_yuu0775.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那好，如果实在忍不住的话就说哦」我用舌头吮吸她的耳垂。
[p page="【大藏游星】「那好，如果实在"]
[playbgm storage="data1/音楽/bgm42.ogg" time="2000"]
[playse buf=0 storage="data1/ボイス/v_lun6106.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「受不了……」不到两秒就投降了。
[p page="【樱小路露娜】「受不了……」"]
[playse buf=0 storage="data14/ボイス/v_yuu0776.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么这里呢？」让舌头在她的脖子上滑动，轻轻地、尽量不要过于刺激。
[p page="【大藏游星】「那么这里呢？」"]
[playse buf=0 storage="data1/ボイス/v_lun6107.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「太痒了……」好像无论如何都不行。
[p page="【樱小路露娜】「太痒了……」"]
[playse buf=0 storage="data14/ボイス/v_yuu0777.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么从衣服上面开始」
[p page="【大藏游星】「那么从衣服上面"]
[playse buf=0 storage="data1/ボイス/v_lun6108.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯」露娜似乎很敏感。虽然以前和朝日有过很多接触，但是没有这么大的反应，主要还是因为心情不同吧。隔着衣服慢慢地揉她的胸。
[p page="【樱小路露娜】「嗯」露娜似乎"]
[cm]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11d.png"]
[playse buf=0 storage="data1/ボイス/v_lun6109.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「……嗯」
[p page="【樱小路露娜】「……嗯」"]
[playse buf=0 storage="data14/ボイス/v_yuu0778.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「舒服的话，说出来我会很高兴的。因为我也没有经验，实际上并不知道怎么做比较好」
[p page="【大藏游星】「舒服的话，说出"]
[playse buf=0 storage="data1/ボイス/v_lun6110.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「实在说不出别再继续摸索了」
[p page="【樱小路露娜】「实在说不出别"]
[playse buf=0 storage="data14/ボイス/v_yuu0779.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯」如她所说，暂时更温柔地抚摸露娜的胸部。
[p page="【大藏游星】「嗯」如她所说，"]
[playse buf=0 storage="data1/ボイス/v_lun6111.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
[p page="【樱小路露娜】「嗯……」"]
[playse buf=0 storage="data14/ボイス/v_yuu0780.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如何？」
[p page="【大藏游星】「如何？」"]
[playse buf=0 storage="data1/ボイス/v_lun6112.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……」
[p page="【樱小路露娜】「嗯……」"]
[playse buf=0 storage="data14/ボイス/v_yuu0781.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「果然不能触摸露出的肌肤吗？」
[p page="【大藏游星】「果然不能触摸露"]
[playse buf=0 storage="data1/ボイス/v_lun6113.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「刚才那种情况很抱歉，不可能忍耐得住」露娜似乎受不了痒。
[p page="【樱小路露娜】「刚才那种情况"]
[playse buf=0 storage="data14/ボイス/v_yuu0782.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么腿部呢？」
[p page="【大藏游星】「那么腿部呢？」"]
[playse buf=0 storage="data1/ボイス/v_lun6114.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「腿部……嘛，好吧」这个姿势很难摸到腿……稍微换个姿势吧。嘿咻。
[p page="【樱小路露娜】「腿部……嘛，"]
[cm]
[cm]
[layopt layer=13 page=fore visible=false]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun15a.png"]
然后一旦试着触摸之后，就切实感受到露娜的腿真是纤细欲折。
[p page="然后一旦试着触摸之后，就切实"]
[qlie tag="savefilter" arg="1"]
[playse buf=0 storage="data1/ボイス/v_lun6115.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不过，为何变成了如此羞耻的姿势……」
[p page="【樱小路露娜】「不过，为何变"]
[playse buf=0 storage="data14/ボイス/v_yuu0783.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要紧，从后面看不到哦」
[p page="【大藏游星】「不要紧，从后面"]
[playse buf=0 storage="data1/ボイス/v_lun6116.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「普普通通地从上面摆弄不行吗」
[p page="【樱小路露娜】「普普通通地从"]
[playse buf=0 storage="data14/ボイス/v_yuu0784.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为你马上就会逃避」我听见露娜用鼻子哼了一声，就像在说「这不是挺了解我吗」。露娜连这种弱点也能自豪地应对，好可爱啊。
[p page="【大藏游星】「因为你马上就会"]
[playse buf=0 storage="data14/ボイス/v_yuu0785.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「实在不行的话可以说出来，但是先稍微忍耐一下吧」
[p page="【大藏游星】「实在不行的话可"]
[playse buf=0 storage="data1/ボイス/v_lun6117.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「没有退路了，有点困难呢」我把指尖伸进露娜的大腿内侧，希望她不会感到太痒……
[p page="【樱小路露娜】「没有退路了，"]
[playse buf=0 storage="data1/ボイス/v_lun6118.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「打住……」露娜就像毫无忍耐力的孩子一样。
[p page="【樱小路露娜】「打住……」露"]
[playse buf=0 storage="data14/ボイス/v_yuu0786.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「希望你再稍微多努力一点啊」
[p page="【大藏游星】「希望你再稍微多"]
[playse buf=0 storage="data1/ボイス/v_lun6119.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真的就稍微多一点哦」即使一瞬间的接触也会立刻宣告终止的样子……没办法，只好放弃直接接触，隔着袜子用手指轻轻抚摸。
[p page="【樱小路露娜】「真的就稍微多"]
[playse buf=0 storage="data1/ボイス/v_lun6120.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……」露娜身体一颤，只是隔着布稍微摸了一下就这样了，直接触摸皮肤什么的是不行的。对不起，不该说你是毫无忍耐力的孩子。
[p page="【樱小路露娜】「哈……」露娜"]
[playse buf=0 storage="data1/ボイス/v_lun6121.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，呼……哈，呜呜……」
[p page="【樱小路露娜】「哈，呼……哈"]
[playse buf=0 storage="data1/ボイス/v_lun6122.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……啊，哈……嗯，呜呜……哈……」
[p page="【樱小路露娜】「哈……啊，哈"]
[playse buf=0 storage="data1/ボイス/v_lun6123.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「……怎、怎么样？这次我是不是特别能忍耐？虽然有点痒，不过这样我也没问题」
[p page="【樱小路露娜】「……怎、怎么"]
[playse buf=0 storage="data14/ボイス/v_yuu0787.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「太好了！不愧是露娜，意志很坚强哦」
[p page="【大藏游星】「太好了！不愧是"]
[playse buf=0 storage="data1/ボイス/v_lun6124.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「一般吧」露娜的直觉很敏锐，想奉承她也不容易。我继续隔着吊带袜用手指摩挲着。
[p page="【樱小路露娜】「一般吧」露娜"]
[playse buf=0 storage="data1/ボイス/v_lun6125.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……哈，啊……呜呜……嗯！呜呜……太痒了……！」
[p page="【樱小路露娜】「哈……哈，啊"]
[playse buf=0 storage="data1/ボイス/v_lun6126.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，啊……呀，啊……呜啊……啊，啊……嗯！哈……啊」
[p page="【樱小路露娜】「哈，啊……呀"]
[playse buf=0 storage="data1/ボイス/v_lun6127.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜啊……嗯！呼，哈……啊……没、没想到我也有被你如此对待的一天……」
[p page="【樱小路露娜】「呜啊……嗯！"]
[playse buf=0 storage="data14/ボイス/v_yuu0788.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果不算我是朝日的时间，那么今天只是我们第二次见面而已」
[p page="【大藏游星】「如果不算我是朝"]
[playse buf=0 storage="data1/ボイス/v_lun6128.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真是个啰嗦的丈夫。爱的深度和天数什么的有关系吗？你要更加郑重地对待我啊」
[p page="【樱小路露娜】「真是个啰嗦的"]
[playse buf=0 storage="data14/ボイス/v_yuu0789.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我觉得这已经非常温柔了」
[p page="【大藏游星】「我觉得这已经非"]
[playse buf=0 storage="data1/ボイス/v_lun6129.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「腿已经够了……太痒了，我累了」虽说如此，但是露出的部分全都不行，又找不到其他有感觉的地方。经过考虑之后，我得出了「那么还是从这里开始抚摸吧」的结论。
[p page="【樱小路露娜】「腿已经够了…"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun15b.png"]
[playse buf=0 storage="data1/ボイス/v_lun6130.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呃……」隔着内衣试着摸了一下露娜的重要部位。意外地，指尖沾上了粘液。露娜刚才感觉很舒服吗？
[p page="【樱小路露娜】「呃……」隔着"]
[playse buf=0 storage="data1/ボイス/v_lun6131.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘿呜……！那、那里是最不能摸的吧……！」
[p page="【樱小路露娜】「嘿呜……！那"]
[playse buf=0 storage="data14/ボイス/v_yuu0790.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「但是这里是最后接触的地方，或许应该从现在开始习惯」
[p page="【大藏游星】「但是这里是最后"]
[playse buf=0 storage="data1/ボイス/v_lun6132.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「咳，确实无论从哪里开始接触都没区别……知道了，我会忍耐的」一边增加指头的力度，一边慢慢在其周围捉捏。
[p page="【樱小路露娜】「咳，确实无论"]
[playse buf=0 storage="data1/ボイス/v_lun6133.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜，嘿，嘿呜……呐，库……这种程度……嗯！」
[p page="【樱小路露娜】「呜，嘿，嘿呜"]
[playse buf=0 storage="data1/ボイス/v_lun6134.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……果、果然可能受不了……嘿呜呜呜！」露娜的意志真是薄弱……明明平时意志那么坚强。但是因为身体的情况，无法忍耐的事情还是忍受不了吗……哎呀？忽然手指感到一种违和感。刚才一直只想着自己增加力度……稍微停止增加力度试试看。
[p page="【樱小路露娜】「哈……果、果"]
[playse buf=0 storage="data1/ボイス/v_lun6135.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈……哈，呜呜……这种、事情……嗯！」
[p page="【樱小路露娜】「哈……哈，呜"]
[playse buf=0 storage="data1/ボイス/v_lun6136.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……！嗯，哈……哈，呜呜……嗯！」露娜主动把身体压过来。虽然她一直在说不行，不过似乎也在努力获得快感。既然如此，那就稍微继续下去吧……
[p page="【樱小路露娜】「嗯……！嗯，"]
[playse buf=0 storage="data1/ボイス/v_lun6137.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，哈，啊……库，这种声音……哈，啊」
[p page="【樱小路露娜】「嗯，哈，啊…"]
[playse buf=0 storage="data1/ボイス/v_lun6138.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊……啊，啊……嗯，库呜……哈，哈」我配合着露娜的动作，也不深追，当她压过来的时候就轻轻用力，一直保持这样，她慢慢地变得不再抗拒。这个过程变得越来越自然。我对露娜的爱抚越来越顺手了。
[p page="【樱小路露娜】「啊，啊……啊"]
[playse buf=0 storage="data1/ボイス/v_lun6139.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，啊，啊……呼，哈……嗯……哈，啊，库……」
[p page="【樱小路露娜】「哈，啊，啊…"]
[playse buf=0 storage="data1/ボイス/v_lun6140.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜库……！嗯！啊，呜……库，被丈夫随心所欲地对待真是不甘心……库！」她很不甘心。另外「丈夫」什么的……我有点高兴，于是试着前进一步，让自己的手指侵入露娜的体内。
[p page="【樱小路露娜】「呜库……！嗯"]
[playse buf=0 storage="data1/ボイス/v_lun6141.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呼啊——……！」嘣噔！她做出了几乎跳起来的反应。那个露娜竟然……如此吗。
[p page="【樱小路露娜】「呼啊——……"]
[playse buf=0 storage="data14/ボイス/v_yuu0791.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是不是和昨天的出血有关系……该不会弄疼你了吧！？」如此一来，今天的行为只能中断了。看到她过大的反应，我心里有点不安。但是露娜用不满的声音说……
[p page="【大藏游星】「是不是和昨天的"]
[playse buf=0 storage="data1/ボイス/v_lun6142.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「库……！既、既然你有这种顾虑，那么非得要我把话说白吗……！」
[p page="【樱小路露娜】「库……！既、"]
[playse buf=0 storage="data1/ボイス/v_lun6143.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你做的事情让我得到了快感，因为控制不住而发出了声音！有什么问题吗！？」被她训斥了。
[p page="【樱小路露娜】「你做的事情让"]
[playse buf=0 storage="data1/ボイス/v_lun6144.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你在行为过程中说得太多了，我希望你稍微少说点话」被她怒骂了，看来只能说对不起了。我连「那么继续吧」都不敢说了，默默地继续活动手指。
[p page="【樱小路露娜】「你在行为过程"]
[playse buf=0 storage="data1/ボイス/v_lun6145.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊——呜——……！突、突然重新开始，这种情况给我说一声啊！？」真是反复无常。既然如此，干脆彻底激怒她，问清楚露娜想要的东西。
[p page="【樱小路露娜】「啊——呜——"]
[playse buf=0 storage="data14/ボイス/v_yuu0792.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「舒服吗？」
[p page="【大藏游星】「舒服吗？」"]
[playse buf=0 storage="data1/ボイス/v_lun6146.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「说出那么羞耻的话的人……啊——，啊！呀，嘿呜！呀——！别问我的感想」
[p page="【樱小路露娜】「说出那么羞耻"]
[playse buf=0 storage="data14/ボイス/v_yuu0793.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「接下来把食指变成钩形，在内壁随意搔抓哦。之后把中指也放进去哦？」
[p page="【大藏游星】「接下来把食指变"]
[playse buf=0 storage="data1/ボイス/v_lun6147.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「别、别解说了，这是什么羞耻play……啊，啊——……啊，啊哈……呀，呜啊！闭上嘴干活……！」
[p page="【樱小路露娜】「别、别解说了"]
[playse buf=0 storage="data14/ボイス/v_yuu0794.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
[p page="【大藏游星】「…………」"]
[playse buf=0 storage="data1/ボイス/v_lun6148.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊——，啊，嘿啊……啊，哈呜！指头、不行，笨蛋，啊，啊……至少回答一下……！」露娜……莫非是……
[p page="【樱小路露娜】「啊——，啊，"]
[playse buf=0 storage="data1/ボイス/v_lun6149.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，够了，不要用指头……不过，舌头就更讨厌了……」
[p page="【樱小路露娜】「哈，够了，不"]
[playse buf=0 storage="data14/ボイス/v_yuu0795.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那就没办法了哦……？」
[p page="【大藏游星】「那就没办法了哦"]
[playse buf=0 storage="data1/ボイス/v_lun6150.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「做到最后……不好吗……？现在……」做到最后……当然，从一开始我就打算做到最后的，但是被露娜这么一说，我忍不住咽了一口唾液。露娜现在不要紧吗，另外昨天是女装形态,而今天第一次以男性身份来做……也有这种紧张。
[p page="【樱小路露娜】「做到最后……"]
[playse buf=0 storage="data1/ボイス/v_lun6151.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「总之我已经讨厌指头了……」露娜就快筋疲力尽了，我也正在和不想出来的状态苦战着，把自己身体的一部分取出来，放到露娜的入口处。
[p page="【樱小路露娜】「总之我已经讨"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun15c.png"]
[playse buf=0 storage="data1/ボイス/v_lun6152.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……啊————！」好像昨天的苦战是假的一样，一下子就被她吞没了。
[p page="【樱小路露娜】「啊……啊——"]
[playse buf=0 storage="data14/ボイス/v_yuu0796.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「太难受的话说出来哦……？」
[p page="【大藏游星】「太难受的话说出"]
[playse buf=0 storage="data1/ボイス/v_lun6153.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯！啊，库……呼，哈，嗯……嗯！」
[p page="【樱小路露娜】「嗯！啊，库…"]
[playse buf=0 storage="data1/ボイス/v_lun6154.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，啊，某种意义上很吃力……不这样做的话，你就无法满足吧？」
[p page="【樱小路露娜】「哈，啊，某种"]
[playse buf=0 storage="data14/ボイス/v_yuu0797.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，那么，直到最后……」露娜在我上面很难运动。我两手抓住腰，从下面把她顶起来。
[p page="【大藏游星】「嗯，那么，直到"]
[playse buf=0 storage="data1/ボイス/v_lun6155.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，呀，啊，呀……！呀，哈，那，啊，呜……」
[p page="【樱小路露娜】「哈，呀，啊，"]
[playse buf=0 storage="data1/ボイス/v_lun6156.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「为什么我会发出这种声音……呜呜，本来打算用冷静的目光俯视着拼命振动腰部的你……！」原来她是这么想的，怪不得一直在故作从容。
[p page="【樱小路露娜】「为什么我会发"]
[playse buf=0 storage="data14/ボイス/v_yuu0798.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「昨天没有做到这里……」
[p page="【大藏游星】「昨天没有做到这"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「…………」
[p page="【樱小路露娜】「…………」"]
[playse buf=0 storage="data1/ボイス/v_lun6157.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「昨天混着一半的疼痛……所以和今天感觉完全不同」啊，那么……既然承认理解了昨天的情况……
[p page="【樱小路露娜】「昨天混着一半"]
[playse buf=0 storage="data14/ボイス/v_yuu0799.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那是因为，露娜的体质很敏感――」
[p page="【大藏游星】「那是因为，露娜"]
[playse buf=0 storage="data1/ボイス/v_lun6158.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯！嗯、嗯！嗯——！」她奋力闭上嘴，不想发出声音。
[p page="【樱小路露娜】「嗯！嗯、嗯！"]
[playse buf=0 storage="data14/ボイス/v_yuu0800.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「可能的话，坦率地享受快感吧，这样我也会高兴的，而且我也很舒服」
[p page="【大藏游星】「可能的话，坦率"]
[playse buf=0 storage="data1/ボイス/v_lun6159.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「骗人的……不是还很从容吗……啊啊，呜，哈……！」
[p page="【樱小路露娜】「骗人的……不"]
[playse buf=0 storage="data14/ボイス/v_yuu0801.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「或许要再过一会儿才会舒服吧，昨天也是那样」我为了寻找快感，试着加快腰部运动，结果导致露娜向前倾倒下来。
[p page="【大藏游星】「或许要再过一会"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun15d.png"]
[playse buf=0 storage="data1/ボイス/v_lun6160.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊！呀，怎么，这样……哈，没有听见……」
[p page="【樱小路露娜】「啊！呀，怎么"]
[playse buf=0 storage="data1/ボイス/v_lun6161.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，啊，啊……！嗯，哈，啊……嗯……嗯，啊！」我敬爱的、心仪的人正在张开双腿乱动着。我的心境很复杂。一方面不想玷污她，另一方面又因为她的这种表现而感到开心。我的脑海中浮现出露娜站在舞台上的样子……那个比世上一切东西更美丽的人现在正在这样爱着我……这种背德感似的感情开始推高我的快感。这个时间非常可爱……
[p page="【樱小路露娜】「哈，啊，啊…"]
[playse buf=0 storage="data1/ボイス/v_lun6162.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呼，啊，哈……！啊，呀，嗯……啊，啊——！」
[p page="【樱小路露娜】「呼，啊，哈…"]
[playse buf=0 storage="data1/ボイス/v_lun6163.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「么，啊，库……啊，啊……呜，嗯！嗯，哈……」
[p page="【樱小路露娜】「么，啊，库…"]
[playse buf=0 storage="data1/ボイス/v_lun6164.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜呜呜，我的、丈夫……有点坏心眼啊……呜呜，我想见朝日……！」
[p page="【樱小路露娜】「呜呜呜，我的"]
[playse buf=0 storage="data14/ボイス/v_yuu0802.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「嗯，知道了……呼，下一次，按照露娜希望的来……变成朝日见你哦」
[p page="【大藏游星】「嗯，知道了……"]
[playse buf=0 storage="data1/ボイス/v_lun6165.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真的吗！？」
[p page="【樱小路露娜】「真的吗！？」"]
[playse storage="data5/効果音/se153.ogg" buf="1"]
[playse buf=0 storage="data14/ボイス/v_yuu0803.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「很开心的样子呢……稍微多喜欢游星一点怎么样」
[p page="【大藏游星】「很开心的样子呢"]
[playse buf=0 storage="data1/ボイス/v_lun6166.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「都说了我爱你……但是恋人是……嗯！哈，啊，啊……因为我和朝日共享了很多重要的时间……」这个也有点心情复杂，不过还是很高兴。如果露娜那么想的话，我希望得到二人份的爱。
[p page="【樱小路露娜】「都说了我爱你"]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun6167.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊，啊……已经……难受……哈，啊」承受不了快感而开始前倾的露娜，终于从我身上下来，抓住椅子。
[p page="【樱小路露娜】「啊，啊，啊…"]
[cm]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun16a.png"]
[playse buf=0 storage="data1/ボイス/v_lun6168.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，啊，呜……什么啊，这个姿势……这样，讨厌……」露娜瞬间理解了自己的样子，无法忍受这个姿势的羞耻而不停地摇头。
[p page="【樱小路露娜】「哈，啊，呜…"]
[playse buf=0 storage="data14/ボイス/v_yuu0804.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱起，露娜……我感觉这样比较好……」
[p page="【大藏游星】「抱起，露娜……"]
[playse buf=0 storage="data1/ボイス/v_lun6169.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「诶……？」
[p page="【樱小路露娜】「诶……？」"]
[playse buf=0 storage="data14/ボイス/v_yuu0805.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「很舒服……这样下去，昨天的……最后的那个……」
[p page="【大藏游星】「很舒服……这样"]
[playse buf=0 storage="data1/ボイス/v_lun6170.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你在舒服的时候……就会出来吗？」虽然知道看不见，我还是点了点头，不过这似乎确实传达了过去，露娜手上用力，已经不再讨厌这个姿势。
[p page="【樱小路露娜】「你在舒服的时"]
[playse buf=0 storage="data14/ボイス/v_yuu0806.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……？」
[p page="【大藏游星】「露娜……？」"]
[playse buf=0 storage="data1/ボイス/v_lun6171.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，我尽想着朝日，让你感到不安了吧……？」
[p page="【樱小路露娜】「啊，我尽想着"]
[playse buf=0 storage="data1/ボイス/v_lun6172.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「其实不是那样……嗯，哈，嗯库……！我确实爱着你……作为证明……啊，哈，啊……」
[p page="【樱小路露娜】「其实不是那样"]
[playse buf=0 storage="data1/ボイス/v_lun6173.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「就连这个难以忍受的样子也接受……同意你的要求……所以希望你也原谅我……啊」
[p page="【樱小路露娜】「就连这个难以"]
[playse buf=0 storage="data1/ボイス/v_lun6174.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「将来在我身边的人是你……无论去那里，我想和你一起……但是朝日呢……在我疲倦的时候、需要设计灵感的时候……」
[p page="【樱小路露娜】「将来在我身边"]
[playse buf=0 storage="data1/ボイス/v_lun6175.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「无论如何都是必要的……所以我无法停止爱你们二人……哈，啊，啊……希望你原谅花心的我……」
[p page="【樱小路露娜】「无论如何都是"]
[playse buf=0 storage="data1/ボイス/v_lun6176.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「今天把我的身体奉献给你……原谅我，爱我……」
[p page="【樱小路露娜】「今天把我的身"]
[playse buf=0 storage="data14/ボイス/v_yuu0807.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「别说那种话……」明明是同一个人……但是，对露娜来说是两个……虽然不能断言，我们是共享思考和记忆的特别存在……感受到露娜深沉的、巨大的爱情，我已经停不下来。我抱住她的腰，拼命地振动身体。非常舒服。很想就这样到达顶峰。
[p page="【大藏游星】「别说那种话……"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun16b.png"]
[playse buf=0 storage="data1/ボイス/v_lun6177.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊——，啊，啊……啊，啊……啊……！」
[p page="【樱小路露娜】「啊——，啊，"]
[playse buf=0 storage="data1/ボイス/v_lun6178.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊嗯！呜呜，这样、错乱的声音……啊！啊，啊……我以为、自己不会发出……！」
[p page="【樱小路露娜】「啊嗯！呜呜，"]
[playse buf=0 storage="data1/ボイス/v_lun6179.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是现在……控制不了……啊，啊……已经……啊，就这样……直到最后」
[p page="【樱小路露娜】「但是现在……"]
[playse buf=0 storage="data14/ボイス/v_yuu0808.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……我也，爱你……非常、深地爱……」
[p page="【大藏游星】「露娜……我也，"]
[playse buf=0 storage="data1/ボイス/v_lun6180.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，嗯，库……！啊，哈，啊啊……啊，呀，库呜……嗯！」
[p page="【樱小路露娜】「啊，嗯，库…"]
[playse buf=0 storage="data1/ボイス/v_lun6181.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呜啊，啊，哈，啊啊……呀，库……啊嗯！啊，哈，啊——，啊！」
[p page="【樱小路露娜】「呜啊，啊，哈"]
[playse buf=0 storage="data1/ボイス/v_lun6182.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「已经……怎么、样了……这种……啊！啊，已经，我……喜欢，你……！」这句话提醒了我，迸发的思念集中到自己的前端。
[p page="【樱小路露娜】「已经……怎么"]
[playse buf=0 storage="data14/ボイス/v_yuu0809.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱歉……这个，已经……这样下去，要出来了……！」
[p page="【大藏游星】「抱歉……这个，"]
[playse buf=0 storage="data1/ボイス/v_lun6183.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「没关系……怎么样都好……随你、喜欢……！」露娜纤细而美丽、娇小的身躯非常柔弱。我用自己的身体一次又一次地撞击那个尤物。马上就到极限了。
[p page="【樱小路露娜】「没关系……怎"]
[playse buf=0 storage="data1/ボイス/v_lun6184.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊！啊，呀！库呜……啊——！啊！啊，啊——嗯！」
[p page="【樱小路露娜】「啊，啊！啊，"]
[playse buf=0 storage="data1/ボイス/v_lun6185.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呀，哈，乱了……啊！啊，哈，啊……啊！啊，啊啊！」
[p page="【樱小路露娜】「呀，哈，乱了"]
[playse buf=0 storage="data1/ボイス/v_lun6186.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊——，啊，啊，啊——，啊，啊——！啊，啊，啊，啊——……！」
[p page="【樱小路露娜】「啊——，啊，"]
[playse buf=0 storage="data14/ボイス/v_yuu0810.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「出来了……！」
[p page="【大藏游星】「出来了……！」"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[cm]
我抓紧露娜的下半身，在喷出的瞬间，一口气把自己从那个身体里拔出来。
[p page="我抓紧露娜的下半身，在喷出的"]
[cm]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data1/ボイス/v_lun6187.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，啊——！啊！啊——，啊，啊——！」
[p page="【樱小路露娜】「啊，啊——！"]
[cm]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data1/ボイス/v_lun6188.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊——！啊，啊————！」
[p page="【樱小路露娜】「啊——！啊，"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun16c.png"]
[cm]
从身体里面迸出的储藏的爱情全部飞散到露娜身上。
[p page="从身体里面迸出的储藏的爱情全"]
[playse buf=0 storage="data14/ボイス/v_yuu0811.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈……哈，哈啊……」
[p page="【大藏游星】「哈……哈，哈啊"]
[playse buf=0 storage="data1/ボイス/v_lun6189.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……啊，哈啊……啊，啊……」露娜疲惫地倒向椅子，我为了支撑住她的腰而保持着姿势。就像把自己的体力全部榨出来了一样的疲劳感……
[p page="【樱小路露娜】「啊……啊，哈"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun16d.png"]
[playse buf=0 storage="data1/ボイス/v_lun6190.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……啊——……很舒服……」露娜难得亲口承认自己的快乐。
[p page="【樱小路露娜】「啊……啊——"]
[playse buf=0 storage="data14/ボイス/v_yuu0812.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「很舒服吗……？我也很舒服……都快动不了」
[p page="【大藏游星】「很舒服吗……？"]
[playse buf=0 storage="data1/ボイス/v_lun6191.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，很舒服……我自己也很吃惊……已经使出了全力」
[p page="【樱小路露娜】「啊，很舒服…"]
[playse buf=0 storage="data14/ボイス/v_yuu0813.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「太好了……因为你是那么爱我……」我很开心，感觉自己和露娜的爱情深深的重合了。这么幸福的疲劳感……我还不太懂呢……
[p page="【大藏游星】「太好了……因为"]
[playse buf=0 storage="data1/ボイス/v_lun6192.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，总算明白了……爱情要说得夸张一点才更容易渐入佳境呢……」
[p page="【樱小路露娜】「啊，总算明白"]
[playse buf=0 storage="data14/ボイス/v_yuu0814.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是啊，爱情还是要说出来才……夸张……」夸张？当我因此发愣的时候，或许是注意到了，露娜忽地转向这边。
[p page="【大藏游星】「是啊，爱情还是"]
[playse buf=0 storage="data1/ボイス/v_lun6193.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，同时爱着两个人啊，花心很对不起啊，希望你原谅啊……你以为我说的是认真的吗？」
[p page="【樱小路露娜】「不，同时爱着"]
[playse buf=0 storage="data1/ボイス/v_lun6194.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我爱你是确实的，但是我也不打算说得很夸张，就是普通的喜欢，仅此而已」
[p page="【樱小路露娜】「我爱你是确实"]
[playse buf=0 storage="data14/ボイス/v_yuu0815.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
[p page="【大藏游星】「…………」"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg07c.png"]
[layopt layer=12 page=fore visible=false]
[faceimg show="true"]
好过分……我无法支撑自己的身体而倒在地板上。和铺着柔软绒毯的大小姐们的房间不同，我房间的地板很坚硬。
[p page="好过分……我无法支撑自己的身"]
[quake time=180 timemode=ms hmax=16 vmax=16]
[playse storage="data5/効果音/se018.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun6195.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「没事吧……？喂」
[p page="【樱小路露娜】「没事吧……？"]
[faceimg file="ルナ/LUN_F_2_0_07"]
[playse buf=0 storage="data14/ボイス/v_yuu0816.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我明明那么感动……对于深沉的、巨大的爱情」
[p page="【大藏游星】「我明明那么感动"]
[faceimg file="大蔵遊星/ASA_F_6_1_14"]
[playse buf=0 storage="data1/ボイス/v_lun6196.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不好意思。嘛……只是夸大其辞而已。我所说的话里面还是有大约十分之一是真心的」
[p page="【樱小路露娜】「不好意思。嘛"]
[faceimg file="ルナ/LUN_F_2_0_04"]
[cm]
十分之一吗……嗯，虽然只有那么点，她还是为我考虑了很多，所以这样就好。
[p page="十分之一吗……嗯，虽然只有那"]
[playse buf=0 storage="data1/ボイス/v_lun6197.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「另外我也没有忘记下次和朝日的约定，我很期待」
[p page="【樱小路露娜】「另外我也没有"]
[faceimg file="ルナ/LUN_F_2_0_00"]
[stopse buf="1"]
[cm]
算了，无论我还是朝日，让她爱吧，用同样深的爱情。
[p page="算了，无论我还是朝日，让她爱"]
[qlie tag="savefilter" arg="0"]
[cm]
[stopbgm]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/l12_04d2.ks" target="*MAIN"]
