; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"悲惨世界（法国作家维克多·雨果同名作品）\"|\"12月下旬\""]
[eval exp='global.SceneName = "悲惨世界（法国作家维克多·雨果同名作品）"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.copy(Q, "sys", "\\lk,0")']
[qlie tag="syssub" name="Avg_Create"]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[stopse buf="3"]
[eval exp="1"]
[jump target="*SecneBack"]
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
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg07c.png"]
[playbgm storage="data1/音楽/bgm01.ogg" vol="100" loop="true" time="800" pan="50" voltype="bgm"]
[endif]
[eval exp="0"]
[qlie tag="savefilter" arg="1"]
[playse buf=0 storage="data14/ボイス/v_yuu0821.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「只有这件事我想确定一下」
[p page="【大藏游星】「只有这件事我想"]
[facehide]
[playse buf=0 storage="data1/ボイス/v_lun6198.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「什么」
[p page="【樱小路露娜】「什么」"]
[playse buf=0 storage="data14/ボイス/v_yuu0822.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不仅仅是朝日，对[ruby text="僕"]我也会更加喜欢吧？」
[p page="【大藏游星】「不仅仅是朝日，"]
[playse buf=0 storage="data1/ボイス/v_lun6199.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「真是个少女啊」
[p page="【樱小路露娜】「真是个少女啊"]
[cm]
[cm]
[layopt layer=13 page=fore visible=false]
[faceimg show="true"]
被说要夺走我的第一次的人这么说，真让人无语。
[p page="被说要夺走我的第一次的人这么"]
[playse buf=0 storage="data1/ボイス/v_lun6200.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「当然了，我正是这个意思，我想爱你更深」
[p page="【樱小路露娜】「当然了，我正"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data5/立ち絵/ルナ/lun_l_2_0_04.png"]
[playse buf=0 storage="data14/ボイス/v_yuu0823.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那么我要换衣服了，你先出去到外面等一下可以吗？」
[p page="【大藏游星】「那么我要换衣服"]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[cm]
我满足了露娜的愿望，而她的喜悦超出了我的想象。
[p page="我满足了露娜的愿望，而她的喜"]
[playse buf=0 storage="data1/ボイス/v_lun6201.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「太好了。我一直很在意以前的约定，这样就终于可以实现我和朝日的誓言了」
[p page="【樱小路露娜】「太好了。我一"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_00.png"]
[cm]
是露娜主动说出「想和我结合」时候的事情吗？如果是的话，我当时可就做了一个不得了的约定啊。但是既然她很高兴，那就没什么不好吧，我这么想过。当时没有太深入地考虑。
[p page="是露娜主动说出「想和我结合」"]
[playse buf=0 storage="data1/ボイス/v_lun6202.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么我也回房间去做些准备。那个道具放在哪儿呢……毕竟是两个月前的事情了」
[p page="【樱小路露娜】「那么我也回房"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_0_02.png"]
[cm]
现在看来，如果当时想得更深一些就好了。
[p page="现在看来，如果当时想得更深一"]
[playse buf=0 storage="data1/ボイス/v_lun6203.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，而且我和朝日的初吻是最美好的回忆。为了营造那天的气氛，穿上校服等着我」
[p page="【樱小路露娜】「啊，而且我和"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_2_2_00.png"]
[cm]
而且要求越来越多了，我真的不要紧吗。
[p page="而且要求越来越多了，我真的不"]
[stopbgm]
[cm]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data5/立ち絵/ルナ/lun_l_0_2_01.png"]
[playse buf=0 storage="data1/ボイス/v_lun6204.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，本来应该是夏季校服……脱了会很冷吧，这次就这样吧」
[p page="【樱小路露娜】「嘛，本来应该"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[cm]
露娜大人总是很积极。她抱着胳膊威严地站立着，平时的干劲不足就像是骗人的一样，不过这样也挺帅气的。
[p page="露娜大人总是很积极。她抱着胳"]
[playse buf=0 storage="data1/ボイス/v_lun6205.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么朝日」
[p page="【樱小路露娜】「那么朝日」"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_04.png"]
[playse buf=0 storage="data11/ボイス/v_asa3368.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「在」
[p page="【小仓朝日】「在」"]
[layopt layer=7 page=fore visible=false]
[playse buf=0 storage="data1/ボイス/v_lun6206.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「今天我作为主导的一方，可能会对你提出各种无理的要求，所以有言在先」
[p page="【樱小路露娜】「今天我作为主"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_00.png"]
[playse buf=0 storage="data11/ボイス/v_asa3369.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的」
[p page="【小仓朝日】「好的」"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun6207.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我喜欢你」
[p page="【樱小路露娜】「我喜欢你」"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_04.png"]
[playse buf=0 storage="data11/ボイス/v_asa3370.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是的」
[p page="【小仓朝日】「是、是的」"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun6208.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「要说有多喜欢的话，我可以对你奉献出超越当前的一切，所以我也希望你把一切都奉献给我」
[p page="【樱小路露娜】「要说有多喜欢"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data5/立ち絵/ルナ/lun_l_0_2_00.png"]
[playse buf=0 storage="data11/ボイス/v_asa3371.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的。但是为什么现在要说这种话呢？」
[p page="【小仓朝日】「好的。但是为什"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun6209.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「因为我可能会做出一些稍微强迫你的事，但是，我爱你，只有这件事希望你不要怀疑，就是这个意思」
[p page="【樱小路露娜】「因为我可能会"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data5/立ち絵/ルナ/lun_l_0_2_01.png"]
[playse buf=0 storage="data11/ボイス/v_asa3372.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的」
[p page="【小仓朝日】「好的」"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[cm]
露娜大人真的很会操纵我的心情，现在我觉得除了疼痛以外无论什么我都能忍受。
[p page="露娜大人真的很会操纵我的心情"]
[playse buf=0 storage="data1/ボイス/v_lun6210.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么，首先是——」
[p page="【樱小路露娜】「那么，首先是"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data5/立ち絵/ルナ/lun_l_0_2_02.png"]
[cm]
露娜大人瞥了一眼我的裙子。呜，突然有一种将要发生什么的预感。
[p page="露娜大人瞥了一眼我的裙子。呜"]
[playse buf=0 storage="data1/ボイス/v_lun6211.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「在这个状态下，把内衣脱到膝盖位置」
[p page="【樱小路露娜】「在这个状态下"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data5/立ち絵/ルナ/lun_l_0_2_01.png"]
[playse buf=0 storage="data11/ボイス/v_asa3373.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「一上来就很变态呢」
[p page="【小仓朝日】「一上来就很变态"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[cm]
反正都要被她脱掉，不是连裤袜而是过膝袜真是太好了。如果是连裤袜被脱掉的话，感觉变态度更高。
[p page="反正都要被她脱掉，不是连裤袜"]
[playse buf=0 storage="data1/ボイス/v_lun6212.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我没有用牙齿帮你脱，你就应该谢天谢地了」
[p page="【樱小路露娜】「我没有用牙齿"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_01.png"]
[playse buf=0 storage="data11/ボイス/v_asa3374.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个……」
[p page="【小仓朝日】「那个……」"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[cm]
本来想拖延一下时间，但是露娜大人仍然是那副威严站立的姿态，似乎不太可能轻易放过我。不过她已经说了爱我，总之先老老实实地听从指示吧。我把手深进裙子里，把内衣脱到膝盖位置。
[p page="本来想拖延一下时间，但是露娜"]
[playse buf=0 storage="data1/ボイス/v_lun6213.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这种动作也练习过吗？」
[p page="【樱小路露娜】「这种动作也练"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_08.png"]
[playse buf=0 storage="data11/ボイス/v_asa3375.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「姑且做过一些女性风格的走路练习，但是也仅此而已」
[p page="【小仓朝日】「姑且做过一些女"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun6214.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「原来如此。接下来，坐到床上」
[p page="【樱小路露娜】「原来如此。接"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data5/立ち絵/ルナ/lun_l_0_2_00.png"]
[playse buf=0 storage="data11/ボイス/v_asa3376.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的。普通的坐姿可以吗？」
[p page="【小仓朝日】「好的。普通的坐"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun6215.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「对。坐下之后，把裙子提起来」
[p page="【樱小路露娜】「对。坐下之后"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data5/立ち絵/ルナ/lun_l_0_2_01.png"]
[playse buf=0 storage="data11/ボイス/v_asa3377.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「怎、怎么感觉变态度增加了呢……」
[p page="【小仓朝日】「怎、怎么感觉变"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[cm]
而且露娜大人在我的眼前蹲下，就在正前方。
[p page="而且露娜大人在我的眼前蹲下，"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_00.png"]
[playse buf=0 storage="data11/ボイス/v_asa3378.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个，这个距离太让人害臊了……」
[p page="【小仓朝日】「那个，这个距离"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_lun6216.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么，我和你第一次结合时衣服被脱掉就不觉得害臊吗？」
[p page="【樱小路露娜】「那么，我和你"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_01.png"]
[playse buf=0 storage="data11/ボイス/v_asa3379.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是，是我给您脱的……」
[p page="【小仓朝日】「是，是我给您脱"]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="dpng_fixed/data12/立ち絵/朝日/asa_s_1_0_06.png"]
[cm]
对啊，这么说来这样就扯平了。自己干坏事的时候竟然没有罪恶感，虽然已经晚了，还是应当反省。
[p page="对啊，这么说来这样就扯平了。"]
[cm]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18a.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
但是在她眼前这样，果然还是感到特别羞耻。
[p page="但是在她眼前这样，果然还是感"]
[playse buf=0 storage="data11/ボイス/v_asa3380.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人」
[p page="【小仓朝日】「露娜大人」"]
[playse buf=0 storage="data1/ボイス/v_lun6217.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么了」
[p page="【樱小路露娜】「怎么了」"]
[playse buf=0 storage="data11/ボイス/v_asa3381.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「太羞耻了，请尽量不要看」
[p page="【小仓朝日】「太羞耻了，请尽"]
[playse buf=0 storage="data1/ボイス/v_lun6218.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你是少女吗」
[p page="【樱小路露娜】「你是少女吗」"]
[playse buf=0 storage="data11/ボイス/v_asa3382.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「比起那个，为什么还开着灯呢？太羞耻了，请把灯关掉吧」
[p page="【小仓朝日】「比起那个，为什"]
[playse buf=0 storage="data1/ボイス/v_lun6219.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你是少女吗」她在一一吐槽之后，握住了手中的东西。一想到我正在被露娜大人触摸，就不可思议地硬了。
[p page="【樱小路露娜】「你是少女吗」"]
[playse buf=0 storage="data1/ボイス/v_lun4812a.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「然而那一天，我很惊讶你竟然还长着这种东西，不过说老实话，当时的样子很萎靡……」
[p page="【樱小路露娜】「然而那一天，"]
[playse buf=0 storage="data11/ボイス/v_asa3383.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「非常抱歉」
[p page="【小仓朝日】「非常抱歉」"]
[playse buf=0 storage="data1/ボイス/v_lun6221.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，这不需要道歉。只是觉得我自己还处于从容的状态，所以那并不是那么讨厌的东西」露娜大人把我重要的部位朝右朝左拨弄，太难为情了。
[p page="【樱小路露娜】「不，这不需要"]
[playse buf=0 storage="data1/ボイス/v_lun6222.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，痛吗？抱歉」
[p page="【樱小路露娜】「啊，痛吗？抱"]
[playse buf=0 storage="data11/ボイス/v_asa3384.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，不太……或者说完全没有。甚至，那个……」
[p page="【小仓朝日】「不，不太……或"]
[playse buf=0 storage="data1/ボイス/v_lun6223.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「舒服吗？」我微微点头。既然被露娜大人掌握了主动权，说谎也没有意义。
[p page="【樱小路露娜】「舒服吗？」我"]
[playse buf=0 storage="data1/ボイス/v_lun6224.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，不得了了」
[p page="【樱小路露娜】「朝日，不得了"]
[playse buf=0 storage="data11/ボイス/v_asa3385.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这、这次又怎么了」
[p page="【小仓朝日】「这、这次又怎么"]
[playse buf=0 storage="data1/ボイス/v_lun6225.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「到刚才为止一直觉得『并不是那么讨厌的东西』，变成了『太可爱了没办法』的东西」
[p page="【樱小路露娜】「到刚才为止一"]
[playse buf=0 storage="data11/ボイス/v_asa3386.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「真是难以言喻的光荣」
[p page="【小仓朝日】「真是难以言喻的"]
[playse buf=0 storage="data1/ボイス/v_lun6226.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「让喜欢的人感到舒服，真是非常开心的事……怎么感觉胸口一紧」露娜大人，您这句话让我也胸口一紧。
[p page="【樱小路露娜】「让喜欢的人感"]
[playse buf=0 storage="data1/ボイス/v_lun6227.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「话说，其实呢，我试着调查了一些引起快感的方法」
[p page="【樱小路露娜】「话说，其实呢"]
[playse buf=0 storage="data11/ボイス/v_asa3387.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
[p page="【小仓朝日】「哈？」"]
[playse buf=0 storage="data1/ボイス/v_lun6228.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以说，上次我们都太无知了对吧，应该怎么做好呢……我调查了一番」
[p page="【樱小路露娜】「所以说，上次"]
[playse buf=0 storage="data11/ボイス/v_asa3388.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「如、如何调查的？」
[p page="【小仓朝日】「如、如何调查的"]
[playse buf=0 storage="data1/ボイス/v_lun6229.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘛，那个……在网络上」我愕然了。
[p page="【樱小路露娜】「嘛，那个……"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[cm]
我高傲的主人，在网上……调查什么呢……
[p page="我高傲的主人，在网上……调查"]
[playse buf=0 storage="data1/ボイス/v_lun6230.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，不好了。渐渐萎了下去，这是我的责任吗？我的心情变得非常抱歉」
[p page="【樱小路露娜】「朝日，不好了"]
[playse buf=0 storage="data11/ボイス/v_asa3389.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜呜，不能这样，露娜大人……那个美丽高傲的露娜大人，竟然在因特网上打出中学生经常搜索的关键字，一想到这里，就想为自己的没用而落泪，我竟然让露娜大人去做那种事……」
[p page="【小仓朝日】「呜呜，不能这样"]
[playse buf=0 storage="data1/ボイス/v_lun6231.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你……变成朝日之后真的很入戏啊，已经找不到一点游星同学的影子了哦」
[p page="【樱小路露娜】「你……变成朝"]
[playse buf=0 storage="data11/ボイス/v_asa3390.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「非常抱歉，今天已经不行了……我的可爱的露娜大人竟然……搜索那种关键字……」
[p page="【小仓朝日】「非常抱歉，今天"]
[playse storage="data5/効果音/se146.ogg" buf="1"]
[cm]
假如现在进入露娜大人的搜索引擎，在空的状态下点击之后会列出那些单词呢？只是想象一下就感到心里非常难受。
[p page="假如现在进入露娜大人的搜索引"]
[playse buf=0 storage="data1/ボイス/v_lun6232.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……好像都是我的责任呢。知道了，是我不好。现在就用网上看到的方法让你舒服，期待吧。如果你不期待的话，我会伤心的」
[p page="【樱小路露娜】「啊……好像都"]
[playse buf=0 storage="data11/ボイス/v_asa3391.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人看了……这种动画呀、那种动画……」
[p page="【小仓朝日】「露娜大人看了…"]
[playse buf=0 storage="data1/ボイス/v_lun6233.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日不好的地方是一旦入戏之后就连我的话都不听了。也罢，我也很想疼爱朝日，实在没办法等待了。开始啰」我已经变成了无意识的、空虚的人偶，断了线的提线人偶。
[p page="【樱小路露娜】「朝日不好的地"]
[stopse buf="1"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
但是那些线硬是被露娜大人给接上了，于是提线人偶又复活了。
[p page="但是那些线硬是被露娜大人给接"]
[playse buf=0 storage="data11/ボイス/v_asa3392.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呃……」
[p page="【小仓朝日】「呃……」"]
[playse buf=0 storage="data1/ボイス/v_lun6234.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊姆……嗯姆，嗯——」
[p page="【樱小路露娜】「啊姆……嗯姆"]
[playse buf=0 storage="data11/ボイス/v_asa3393.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呃，诶！？诶——！？」
[p page="【小仓朝日】「呃，诶！？诶—"]
[playse storage="data5/効果音/se809.ogg" buf="2"]
[cm]
我吃了一惊。何止吃惊，甚至都要吓死了。露娜大人竟然？我的可爱的露娜大人竟然？做什么呢！？
[p page="我吃了一惊。何止吃惊，甚至都"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse storage="data5/効果音/se127.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_asa3394.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「您的脑袋被门挤了吗！？」
[p page="【小仓朝日】「您的脑袋被门挤"]
[font size="29:29"]
[cm]
舔来舔去。
[p page="舔来舔去。"]
[font size="24:24"]
[playse buf=0 storage="data11/ボイス/v_asa3395.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯……！」
[p page="【小仓朝日】「嗯……！」"]
[quake time=180 timemode=ms hmax=16 vmax=16]
[cm]
露娜大人的舌头紧贴着我的敏感部位。从未体验过的快感使我的芯不禁颤动起来。
[p page="露娜大人的舌头紧贴着我的敏感"]
[stopse buf="1"]
[stopse buf="2"]
[playse buf=0 storage="data11/ボイス/v_asa3396.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人，不可以……作为樱小路露娜大人」
[p page="【小仓朝日】「露、露娜大人，"]
[playse buf=0 storage="data1/ボイス/v_lun6235.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯姆……噗哈。我不是那么高大的人物哦」
[p page="【樱小路露娜】「嗯姆……噗哈"]
[playse buf=0 storage="data11/ボイス/v_asa3397.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是露娜大人，怎么能，用嘴……嘴，那个……我的……」
[p page="【小仓朝日】「但是露娜大人，"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18a.png"]
[playse buf=0 storage="data1/ボイス/v_lun6236.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「受惊了吗」我不停地点头。露娜大人从心里感到满意似的微笑了。
[p page="【樱小路露娜】「受惊了吗」我"]
[playse buf=0 storage="data1/ボイス/v_lun6237.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「据说这样非常舒服，而且这是我这边可以掌握主导权的好方法」
[p page="【樱小路露娜】「据说这样非常"]
[playse buf=0 storage="data1/ボイス/v_lun6238.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「更进一步，考虑到从这里还可以观察朝日的表情……不好意思，我有点激动了」真是个抖S呢。
[p page="【樱小路露娜】「更进一步，考"]
[playse buf=0 storage="data1/ボイス/v_lun6239.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我一直期待着对朝日做这种事，不要干扰嘛」
[p page="【樱小路露娜】「我一直期待着"]
[playse buf=0 storage="data11/ボイス/v_asa3398.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但、但是那个、脏……脏东西……」
[p page="【小仓朝日】「但、但是那个、"]
[playse buf=0 storage="data1/ボイス/v_lun6240.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼」哔唧！被她用指尖戳了一下。我的命根再次传过一阵颤抖。
[p page="【樱小路露娜】「哼」哔唧！被"]
[playse buf=0 storage="data1/ボイス/v_lun6241.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也一样，其他人的东西就连想象都很讨厌。谁会去碰那种东西啊。要是暴露给我看的话，就把他放到断头台上砍掉」
[p page="【樱小路露娜】「我也一样，其"]
[playse buf=0 storage="data1/ボイス/v_lun6242.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是刚才也说了，朝日的小弟弟是这么的……可爱啊。一点也不脏，甚至可以说现在已经让人爱到无法自拔的程度了。啊……嗯」
[p page="【樱小路露娜】「但是刚才也说"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[cm]
露娜大人再次把我身体的一部分吞进口中，涂上唾液。
[p page="露娜大人再次把我身体的一部分"]
[playse buf=0 storage="data1/ボイス/v_lun6243.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯姆……嗯姆，啾……嘞咯，嗯嘞噢……嘞咯，嘞咯……」
[p page="【樱小路露娜】「嗯姆……嗯姆"]
[playse buf=0 storage="data1/ボイス/v_lun6244.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾，啾，嗯姆，嘞咯……嗯噜噜……啾，嘞咯，嘞溜……嗯，啾」
[p page="【樱小路露娜】「嗯啾，啾，嗯"]
[playse buf=0 storage="data1/ボイス/v_lun6245.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯弗弗……嗯啾，啾，嘞咯……嘞咯，嘞咯嗯……嘞噢，嘞，嘞咯……」
[p page="【樱小路露娜】「嗯弗弗……嗯"]
[playse buf=0 storage="data11/ボイス/v_asa3399.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜，呜哇……」根本没有想到。无法想象。现在发生的事情难以置信。那个露娜大人竟然做出这种事。自尊心很高的我的主人露娜大人正咬着我那肮脏的部位。从这个角度看去，露娜大人的样子妖艳得令人恐惧。虽然本来就是个带有妖气的人……今天的气氛特别蛊惑人心。
[p page="【小仓朝日】「呜，呜哇……」"]
[playse buf=0 storage="data1/ボイス/v_lun6246.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯姆，啾，啾……嘞咯，嘞咯，嗯嘞咯……啾噜」
[p page="【樱小路露娜】「嗯姆，啾，啾"]
[playse buf=0 storage="data1/ボイス/v_lun6247.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘞咯，啾啪，嗯啾……嘞咯，嗯姆，嘞咯，啾啪……嗯，嗯姆……啾」而且最可怕的是……受到如此待遇的我自己……现在非常舒服。被露娜大人咬着的部位逐渐变硬了，甚至涨得有点疼，也就是说我的真实想法是希望露娜大人进一步做下去。好舒服……但是如果说出这句话，就会变成请求露娜大人做出这种行为。
[p page="【樱小路露娜】「嘞咯，啾啪，"]
[playse buf=0 storage="data1/ボイス/v_lun6248.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾，啾，啾噗，嗯，嘞咯……嗯噗，啾，啾……啾叭，啾叭，啾噗」
[p page="【樱小路露娜】「嗯啾，啾，啾"]
[playse buf=0 storage="data1/ボイス/v_lun6249.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾噗，啾，啾噜……嘞咯嘞咯，嗯姆……嘞咯，咯嘞……嗯啾」在我心中处于神圣地位的人，为了我而做出这种事……我不知道怎么应对比较好。但是，我也不知道自己的渴求是否正确。怎么办…露娜大人，我感到、很爽……这时候，我不经意地看向露娜大人的脸，结果和正在窥视我表情的那双眼睛视线相撞。我不敢继续和她对视，只好把目光移开。见状之下，露娜大人发出了坏笑。
[p page="【樱小路露娜】「嗯啾噗，啾，"]
[playse buf=0 storage="data1/ボイス/v_lun6250.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「噗哈……你，感到害羞吗？」
[p page="【樱小路露娜】「噗哈……你，"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18a.png"]
[playse buf=0 storage="data11/ボイス/v_asa3400.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」我默默地点头，心里有一种不好的预感。
[p page="【小仓朝日】「…………」我默"]
[playse buf=0 storage="data1/ボイス/v_lun6251.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「爽吗？」我再次默默地点头，结果被她用舌尖舔了一下。
[p page="【樱小路露娜】「爽吗？」我再"]
[playse buf=0 storage="data1/ボイス/v_lun6252.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「反应太小很无聊……」被她蹬了一眼。可是就算您这么说……
[p page="【樱小路露娜】「反应太小很无"]
[playse buf=0 storage="data1/ボイス/v_lun6253.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，这是命令，发出声音」
[p page="【樱小路露娜】「朝日，这是命"]
[playse buf=0 storage="data11/ボイス/v_asa3401.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈！？」不好的预感果然命中了，无理取闹的要求随即到来。
[p page="【小仓朝日】「哈！？」不好的"]
[playse buf=0 storage="data1/ボイス/v_lun6254.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「有感觉的话就发出声音，不允许憋着。我知道的，因为你这里有反应」我像拨浪鼓一样摇头，而露娜大人很开心地看着这样的我。
[p page="【樱小路露娜】「有感觉的话就"]
[playse buf=0 storage="data1/ボイス/v_lun6255.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「如果你敢憋着」露娜大人伸出手指，把指尖对着那个不能触摸的地方。
[p page="【樱小路露娜】「如果你敢憋着"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse storage="data5/効果音/se860.ogg" buf="1"]
[playse storage="data5/効果音/se132.ogg" buf="2"]
[playse buf=0 storage="data1/ボイス/v_lun6256.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我就插进去」这个人是认真的……
[p page="【樱小路露娜】「我就插进去」"]
[playse storage="data5/効果音/se826.ogg" buf="2"]
[playse buf=0 storage="data1/ボイス/v_lun6257.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么继续。啊……嘞咯嘞咯」
[p page="【樱小路露娜】「那么继续。啊"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[playse buf=0 storage="data11/ボイス/v_asa3402.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嗯……」
[p page="【小仓朝日】「嗯……」"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18c.png"]
[playse buf=0 storage="data1/ボイス/v_lun6258.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「声音」露娜大人的食指前进了。我明白了。
[p page="【樱小路露娜】「声音」露娜大"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[playse buf=0 storage="data1/ボイス/v_lun6259.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯姆……啾，啾噗……嘞咯，嘞，嘞噢……嗯啾，嗯噗……嘞咯嘞咯，嗯啾，啾」
[p page="【樱小路露娜】「嗯姆……啾，"]
[playse buf=0 storage="data1/ボイス/v_lun6260.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘞咯，嗯啾，嗯啾……嘞咯，嗯，嗯姆，咕，嗯咕……嗯啾噗……嗯啾」
[p page="【樱小路露娜】「嘞咯，嗯啾，"]
[playse buf=0 storage="data11/ボイス/v_asa3403.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……」我预感到不出声就会被她杀掉。但是要发出声音，究竟发出什么样的声音好呢。经常在段子里听到的「啊」、「嗯」之类的可以吗。
[p page="【小仓朝日】「哈……」我预感"]
[playse buf=0 storage="data1/ボイス/v_lun6261.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾噜噜，嘞咯嘞咯嘞咯，嗯噜噜噜……」
[p page="【樱小路露娜】「嗯啾噜噜，嘞"]
[stopse buf="2"]
[playse buf=0 storage="data11/ボイス/v_asa3404.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊哈，啊啊，啊啊」
[p page="【小仓朝日】「啊哈，啊啊，啊"]
[playse buf=0 storage="data11/ボイス/v_asa3405.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊啊——。啊——啊——。嗯嗯。嗯哼」插进去了！
[p page="【小仓朝日】「啊啊——。啊—"]
[font size="36:36"]
[quake time=260 timemode=ms hmax=10 vmax=10]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18c.png"]
[playse storage="data5/効果音/se135.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_asa3406.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「……！！」
[p page="【小仓朝日】「……！！」"]
[font size="24:24"]
[cm]
恐怕插到第一关节的深度了。
[p page="恐怕插到第一关节的深度了。"]
[playse buf=0 storage="data1/ボイス/v_lun6262.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾，啾噗，嗯，噜嘞嘞嘞……嗯奴噜……啾噜，嗯，嘞咯」
[p page="【樱小路露娜】「嗯啾，啾噗，"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[cm]
露娜大人已经不用语言警告了，仅仅把「敢开玩笑的话就插你」这种无言的威慑传达给我。可是就算您那么说……我真的不知道怎么做才好。
[p page="露娜大人已经不用语言警告了，"]
[playse buf=0 storage="data1/ボイス/v_lun6263.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯噗，嗯啾，啾噜……嗯啾，嗯啾噜……哈，啾啪，嗯姆……啾噗！啾噜」
[p page="【樱小路露娜】「嗯噗，嗯啾，"]
[playse buf=0 storage="data11/ボイス/v_asa3407.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，哈……啊，啊啊，呼……嗯」没办法，我只好试着表演那种感觉。第一关节以上不要再插入了。
[p page="【小仓朝日】「啊，哈……啊，"]
[playse buf=0 storage="data1/ボイス/v_lun6264.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾噜，啾哩，嗯啾噜……啾啪，啾噗，啾咆！啾噗！」
[p page="【樱小路露娜】「啾噜，啾哩，"]
[playse buf=0 storage="data1/ボイス/v_lun6265.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯嘞，嘞咯，啾噜噜……噜嘞嘞嘞，啾……嘞咯嘞咯，嗯啾噜」
[p page="【樱小路露娜】「嗯嘞，嘞咯，"]
[playse buf=0 storage="data11/ボイス/v_asa3408.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈啊，呼……啊，嗯，呼哈……嗯，啊」当我发出声音的时候，露娜大人抬起头盯着我看。
[p page="【小仓朝日】「哈，哈啊，呼…"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18c.png"]
[cm]
她明显正在观察我嘴上的动作，好过分啊，我明明不想发出声音的。
[p page="她明显正在观察我嘴上的动作，"]
[playse buf=0 storage="data1/ボイス/v_lun6266.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾啪，啾噗，嗯啾，啾……啾！嗯啾，啾，啾！」
[p page="【樱小路露娜】「啾啪，啾噗，"]
[playse buf=0 storage="data11/ボイス/v_asa3409.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，呀，嗯……哈，嗯，啊……呀，哈……」
[p page="【小仓朝日】「啊，呀，嗯……"]
[playse buf=0 storage="data1/ボイス/v_lun6267.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘞咯嘞咯……嗯啾！啾噗！啾噜嗯！嗯啾，啾，啾噜！」
[p page="【樱小路露娜】「嘞咯嘞咯……"]
[playse buf=0 storage="data11/ボイス/v_asa3410.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呼，哈……啊，啊，嗯……呼啊，啊，什、么……啊」露娜大人的手指在我体内咕尼咕尼地乱动，恐怕意思是说「怎么了」。请别再用手指说话了。
[p page="【小仓朝日】「呼，哈……啊，"]
[playse buf=0 storage="data11/ボイス/v_asa3411.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个、以前做的、时候的……快要出来、的感觉……」
[p page="【小仓朝日】「那个、以前做的"]
[playse buf=0 storage="data1/ボイス/v_lun6268.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯啾！啾咆！啾噜嗯！啾咆！啾咆咆！啾咆嗯！」
[p page="【樱小路露娜】「嗯啾！啾咆！"]
[playse storage="data5/効果音/se809.ogg" buf="1"]
[cm]
说了「快要出来」之后变得更加激烈了！到了这一步，露娜大人用手握住我的一部分，开始刮磨。
[p page="说了「快要出来」之后变得更加"]
[playse buf=0 storage="data11/ボイス/v_asa3412.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「什……！那个、不行……求……求求您、了……！」
[p page="【小仓朝日】「什……！那个、"]
[playse buf=0 storage="data1/ボイス/v_lun6269.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾咆！啾嘭！啾咆！啾噗噜！啾咆！啾咆！啾噗！」
[p page="【樱小路露娜】「啾咆！啾嘭！"]
[playse buf=0 storage="data1/ボイス/v_lun6270.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾噜噜！啾嘭！啾咆！啾嘭！啾噗！啾噗噜！啾！啾嗯！」露娜大人好像根本不听我的请求。她摩挲着被唾液涂的黏滑的部位，把前端咬住，用手指抓住下面撸动。我已经忘了出声了。
[p page="【樱小路露娜】「啾噜噜！啾嘭"]
[stopse buf="1"]
[playse buf=0 storage="data11/ボイス/v_asa3413.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，出了，啊，啊！呀，哈。啊，露娜、大人……呼啊，哈！」
[p page="【小仓朝日】「哈，出了，啊，"]
[playse buf=0 storage="data1/ボイス/v_lun6271.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾噗噜！啾噗啾咆，啾嘣！啾噜噜噜，嗯啾！啾，啾咆！」
[p page="【樱小路露娜】「啾噗噜！啾噗"]
[playse buf=0 storage="data1/ボイス/v_lun6272.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾啪！啾噗啾噗，嗯啾！啾啪！啾噜，嗯啾！啾噜！」
[p page="【樱小路露娜】「啾啪！啾噗啾"]
[playse buf=0 storage="data11/ボイス/v_asa3414.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，啊，嘿……！哈，啊，啊，出、出来了……所以、嘴……！」
[p page="【小仓朝日】「啊，啊，嘿……"]
[playse buf=0 storage="data1/ボイス/v_lun6273.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾噗噜！啾嘣！啾噗噜，啾咆……啾噜！啾咕，嗯啾噜！」
[p page="【樱小路露娜】「啾噗噜！啾嘣"]
[playse buf=0 storage="data11/ボイス/v_asa3415.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「所、所以说、要出来了――」我试图用手推开露娜大人。但是在那个瞬间，她的指头插入到第二关节深度，让想说话的我马上卡壳了。太过分了。
[p page="【小仓朝日】「所、所以说、要"]
[quake time=260 timemode=ms hmax=10 vmax=10]
[playse storage="data5/効果音/se135.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_asa3416.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊呜——！？」
[p page="【小仓朝日】「啊呜——！？」"]
[playse buf=0 storage="data1/ボイス/v_lun6274.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾噗噜！啾嘣！啾咆！啾噗噜，啾！啾噜！」
[p page="【樱小路露娜】「啾噗噜！啾嘣"]
[playse buf=0 storage="data1/ボイス/v_lun6275.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾咆，啾咆！啾嘭！啾噗噜，啾啪！啾咆！」
[p page="【樱小路露娜】「啾咆，啾咆！"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data11/ボイス/v_asa3417.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，啊，啊——！出、出来——！」
[p page="【小仓朝日】「啊，啊，啊——"]
[cm]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[stopse buf="1"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data11/ボイス/v_asa3418.ogg"]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈！啊！啊————！」
[p page="【小仓朝日】「哈！啊！啊——"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18d.png"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data1/ボイス/v_lun6276.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯姆！？嗯姆，咕，嗯姆……！嗯姆……啾噜，啾噜……咕噜」
[p page="【樱小路露娜】「嗯姆！？嗯姆"]
[playse buf=0 storage="data1/ボイス/v_lun6277.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啾，啾，啾……啾，啾姆，啾噜……咕噜」让我发射，然后把射出的东西全部喝下……此外还用力吮吸，真的被她全部喝掉了。
[p page="【樱小路露娜】「啾，啾，啾…"]
[playse buf=0 storage="data11/ボイス/v_asa3419.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈啊……哈，哈……哈」
[p page="【小仓朝日】「哈啊……哈，哈"]
[playse buf=0 storage="data1/ボイス/v_lun6278.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哈，哈啊，哈……哈哈，哈哈哈……好、好，你很努力……」
[p page="【樱小路露娜】「哈，哈啊，哈"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18e.png"]
[cm]
在露娜大人心中，我的待遇就像受到演艺训练的小狗一样。
[p page="在露娜大人心中，我的待遇就像"]
[playse buf=0 storage="data11/ボイス/v_asa3420.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「太过分……这种事情……一般、真的会做吗……？」
[p page="【小仓朝日】「太过分……这种"]
[playse buf=0 storage="data1/ボイス/v_lun6279.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「爽了吗？」
[p page="【樱小路露娜】「爽了吗？」"]
[playse buf=0 storage="data11/ボイス/v_asa3421.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」我沉默了。既然已经射了，就不能再找借口了。
[p page="【小仓朝日】「…………」我沉"]
[playse buf=0 storage="data1/ボイス/v_lun6280.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「如果你感觉很爽，那么大家都会做吧，我看着也很开心」
[p page="【樱小路露娜】「如果你感觉很"]
[playse buf=0 storage="data11/ボイス/v_asa3422.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，这一次，是否有快感姑且不论……在露娜大人的、口……口中」
[p page="【小仓朝日】「不，这一次，是"]
[playse buf=0 storage="data1/ボイス/v_lun6281.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
[p page="【樱小路露娜】「嗯？」"]
[playse buf=0 storage="data11/ボイス/v_asa3423.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「射了出来……非常抱歉」虽然多次想提醒她，结果还是射到露娜大人嘴里了。被射了那种东西之后还不讨厌的人应该没有吧。
[p page="【小仓朝日】「射了出来……非"]
[playse buf=0 storage="data1/ボイス/v_lun6282.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「非常难喝」
[p page="【樱小路露娜】「非常难喝」"]
[playse buf=0 storage="data11/ボイス/v_asa3424.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「对不起……」
[p page="【小仓朝日】「对不起……」"]
[playse buf=0 storage="data1/ボイス/v_lun6283.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是特别可爱」
[p page="【樱小路露娜】「但是特别可爱"]
[playse buf=0 storage="data11/ボイス/v_asa3425.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶？」
[p page="【小仓朝日】「诶？」"]
[playse buf=0 storage="data1/ボイス/v_lun6284.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「太可爱了完全停不下来。朝日，我喜欢你……你很可爱。对我来说，没有人比你更可爱了」
[p page="【樱小路露娜】「太可爱了完全"]
[playse buf=0 storage="data1/ボイス/v_lun6285.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以我一点也不讨厌，甚至可以说我希望你射到嘴里，因此硬是想办法让你射了」被射了那种东西之后还不讨厌的人……有了……
[p page="【樱小路露娜】「所以我一点也"]
[playse buf=0 storage="data11/ボイス/v_asa3426.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是果然太害羞了……而且我的心情也充满歉意」
[p page="【小仓朝日】「但是果然太害羞"]
[playse buf=0 storage="data1/ボイス/v_lun6286.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「原谅我」露娜大人抱着我的下半身，在大腿内侧或大腿根、以及有时在萎靡的部位印上吻痕。看来那里似乎已经变得敏感，一旦被露娜大人的嘴唇碰到就会不由自主地颤抖。见此情形，露娜大人再次露出了坏笑。
[p page="【樱小路露娜】「原谅我」露娜"]
[playse buf=0 storage="data1/ボイス/v_lun6287.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你真的很可爱啊。要不以后一直扮成朝日怎么样」
[p page="【樱小路露娜】「你真的很可爱"]
[playse buf=0 storage="data11/ボイス/v_asa3427.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个……我不要」
[p page="【小仓朝日】「那个……我不要"]
[playse buf=0 storage="data1/ボイス/v_lun6288.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？莫非你其实并不愿意吗？那就不好意思了……我希望你实话实说」这是在捉弄我吗，还是说她真的这么天然……不过露娜大人确实对这种事情几乎一无所知。
[p page="【樱小路露娜】「嗯？莫非你其"]
[playse buf=0 storage="data1/ボイス/v_lun6289.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日？」
[p page="【樱小路露娜】「朝日？」"]
[playse buf=0 storage="data11/ボイス/v_asa3428.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「很、很爽……」
[p page="【小仓朝日】「很、很爽……」"]
[playse buf=0 storage="data1/ボイス/v_lun6290.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
[p page="【樱小路露娜】「嗯？」"]
[playse buf=0 storage="data11/ボイス/v_asa3429.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「爽到渴求露娜大人的程度……所以，我很害怕」
[p page="【小仓朝日】「爽到渴求露娜大"]
[playse buf=0 storage="data11/ボイス/v_asa3430.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我不可能强求露娜大人『请为我做这种事吧』，所以请别太逼我了……」
[p page="【小仓朝日】「我不可能强求露"]
[playse buf=0 storage="data1/ボイス/v_lun6291.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「没有逼你。自然地提出请求也没什么不好吧，爽的话就跟我说」
[p page="【樱小路露娜】「没有逼你。自"]
[playse buf=0 storage="data11/ボイス/v_asa3431.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不行，我无法对露娜大人说出『更加激烈一些』、『我希望这样做』、『我希望那样做』什么的」
[p page="【小仓朝日】「不行，我无法对"]
[playse buf=0 storage="data1/ボイス/v_lun6292.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「都说了这里不需要客气」
[p page="【樱小路露娜】「都说了这里不"]
[playse buf=0 storage="data11/ボイス/v_asa3432.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那么，露娜大人会听我的请求吗？」
[p page="【小仓朝日】「那、那么，露娜"]
[playse buf=0 storage="data1/ボイス/v_lun6293.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「――啊？」
[p page="【樱小路露娜】「――啊？」"]
[playse buf=0 storage="data11/ボイス/v_asa3433.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「因为您上次非常害羞……我可以对您说『希望这样做』、『希望那样做』之类的吗？」被略显强迫地玩到最后，再加上羞耻心的作用，我使用了别扭的语气。结果当然是大失败。
[p page="【小仓朝日】「因为您上次非常"]
[playse buf=0 storage="data1/ボイス/v_lun6294.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日……刚才明明那么可爱，竟然说出这种话……你好像还不明白，我和你之间有着所谓主人和仆从的区别，是你自己说过想要这种关系的」
[p page="【樱小路露娜】「朝日……刚才"]
[playse buf=0 storage="data11/ボイス/v_asa3434.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是的」
[p page="【小仓朝日】「是、是的」"]
[playse buf=0 storage="data1/ボイス/v_lun6295.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你还会听我的话吧？」
[p page="【樱小路露娜】「你还会听我的"]
[playse buf=0 storage="data11/ボイス/v_asa3435.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「正有此意」
[p page="【小仓朝日】「正有此意」"]
[playse buf=0 storage="data1/ボイス/v_lun6296.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那就稍微给你一点惩罚吧，而且还没达到最终目的呢」
[p page="【樱小路露娜】「那就稍微给你"]
[playse buf=0 storage="data11/ボイス/v_asa3436.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「最、最终目的……」对啊，露娜大人的目标在别的地方，我们正是为了实现那个目标而开始的。
[p page="【小仓朝日】「最、最终目的…"]
[playse buf=0 storage="data1/ボイス/v_lun6297.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，四脚朝地趴下」
[p page="【樱小路露娜】「朝日，四脚朝"]
[playse buf=0 storage="data11/ボイス/v_asa3437.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
[p page="【小仓朝日】「哈？」"]
[playse buf=0 storage="data1/ボイス/v_lun6298.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「四脚朝地趴下，不是开玩笑哦。来吧，快点」啊，我莫非……正在按下露娜大人的某个绝对不能触碰的开关？但是我也不可能违背她的命令，只好两手两膝着地，变成了像狗一样的姿态。
[p page="【樱小路露娜】「四脚朝地趴下"]
[cm]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19a.png"]
[playse buf=0 storage="data1/ボイス/v_lun6299.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这样真好啊」这超乎常理的情况使我浑身发抖。
[p page="【樱小路露娜】「这样真好啊」"]
[playse buf=0 storage="data1/ボイス/v_lun6300.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日重要的地方全都可以看到。支配感真是太棒了」我现在眼睛看着自己的床，可爱的主人并不在那里。露娜大人转到我的后面，把我脱掉内衣的下半身的裙子卷上去。也就是说我下面什么也没穿，自己最羞耻的部分正展示在露娜大人面前。我并非讨厌这样，但是太丢人了，被露娜大人看着，心里充满了所谓暴露狂的罪恶感。
[p page="【樱小路露娜】「朝日重要的地"]
[playse buf=0 storage="data1/ボイス/v_lun6301.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「先从哪儿下手呢？」剥出的前端被抓住了，无法抵抗。
[p page="【樱小路露娜】「先从哪儿下手"]
[playse buf=0 storage="data11/ボイス/v_asa3438.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人」
[p page="【小仓朝日】「露、露娜大人」"]
[playse buf=0 storage="data1/ボイス/v_lun6302.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么了」
[p page="【樱小路露娜】「怎么了」"]
[playse buf=0 storage="data11/ボイス/v_asa3439.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人不嫌弃吗」
[p page="【小仓朝日】「露娜大人不嫌弃"]
[playse buf=0 storage="data1/ボイス/v_lun6303.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「一点也不。刚才也说过了，只要是你的身体，无论哪个部分都非常可爱」啾，我听到了亲吻的声音。通常的做法应该听不见，她是故意发出声音的。
[p page="【樱小路露娜】「一点也不。刚"]
[playse buf=0 storage="data1/ボイス/v_lun6304.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么继续吧，绝对不要逃避哦，敢逃避就插你」又要被插。
[p page="【樱小路露娜】「那么继续吧，"]
[playse buf=0 storage="data1/ボイス/v_lun6305.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么……嘞咯」
[p page="【樱小路露娜】「那么……嘞咯"]
[playse buf=0 storage="data11/ボイス/v_asa3440.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「――！！」在、舔、哪、里……！我的屁股中心袭来了诱惑的感触。一旦放松的话全身的力气都要消失了一样。
[p page="【小仓朝日】「――！！」在、"]
[playse buf=0 storage="data11/ボイス/v_asa3441.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜、露娜露娜露娜、露娜大人……！」
[p page="【小仓朝日】「露、露娜、露娜"]
[playse buf=0 storage="data1/ボイス/v_lun6306.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「露娜露娜大人是谁。不明白我在做什么也没关系，继续吧」
[p page="【樱小路露娜】「露娜露娜大人"]
[playse buf=0 storage="data1/ボイス/v_lun6307.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯……嘞咯，嘞咯……嘞咯嗯，嘞咯」
[p page="【樱小路露娜】「嗯……嘞咯，"]
[playse buf=0 storage="data11/ボイス/v_asa3442.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人，只有这个是……嘿呜，被可爱的、露娜大人……那样……」
[p page="【小仓朝日】「露娜大人，只有"]
[playse buf=0 storage="data11/ボイス/v_asa3443.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「最、脏的地方……嘿，呜呜……嘿呜！」
[p page="【小仓朝日】「最、脏的地方…"]
[playse buf=0 storage="data1/ボイス/v_lun6308.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「迟也罢早也罢，我要用舌头爬过你身体的每一个地方」
[p page="【樱小路露娜】「迟也罢早也罢"]
[playse buf=0 storage="data1/ボイス/v_lun6309.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「把你的身体变成我的指头和舌头无所不及的东西，你的一切都是我的」
[p page="【樱小路露娜】「把你的身体变"]
[playse buf=0 storage="data11/ボイス/v_asa3444.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……我本来就打算把一切都奉献给您……」从告白「展会那天的晚上把一切都奉献给您」的时候开始。
[p page="【小仓朝日】「露娜大人……我"]
[playse buf=0 storage="data1/ボイス/v_lun6310.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘞咯，嘞咯，嘞啾……嗯啾，啾，嘞咯……」
[p page="【樱小路露娜】「嘞咯，嘞咯，"]
[playse buf=0 storage="data11/ボイス/v_asa3445.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，嘿，呜呜……啊，嘿啊，嗯……！」心爱的人正在舔我肮脏的部位，这种罪恶感和背德感使我的身体更加敏感了。
[p page="【小仓朝日】「哈，嘿，呜呜…"]
[playse buf=0 storage="data1/ボイス/v_lun6311.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，嗯……啾，啾，嘞咯……差不多可以了吧」
[p page="【樱小路露娜】「嗯，嗯……啾"]
[playse buf=0 storage="data11/ボイス/v_asa3446.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「诶……？」
[p page="【小仓朝日】「诶……？」"]
[playse buf=0 storage="data1/ボイス/v_lun6312.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「进入下个阶段。不要忘记最终目的哦」呜……到了这一步，我也不认为能够逃脱，接下来莫非是……
[p page="【樱小路露娜】「进入下个阶段"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19b.png"]
噜噗哩。
[p page="噜噗哩。"]
[playse buf=0 storage="data11/ボイス/v_asa3447.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人――！？你说过逃避的话才会插我，我还没有逃避呢！？」
[p page="【小仓朝日】「露娜大人――！"]
[playse storage="data5/効果音/se149.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun6313.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不是，等等，冷静。要确定事实，不是应该先接受现实吗！」
[p page="【樱小路露娜】「不是，等等，"]
[playse buf=0 storage="data11/ボイス/v_asa3448.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「现实是指什么！？」
[p page="【小仓朝日】「现实是指什么！"]
[playse buf=0 storage="data1/ボイス/v_lun6314.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我说过让你看着前面吧。亲眼看到的东西才是真实的，不要怀疑你的主人」即使在说这些话的期间，露娜大人的指头仍然「呲噗哩」、「呲噗哩」地插了进来。
[p page="【樱小路露娜】「我说过让你看"]
[playse buf=0 storage="data11/ボイス/v_asa3449.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜、大人……等一下，很痛……」
[p page="【小仓朝日】「露娜、大人……"]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun6315.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我知道。我最开始也很痛。体内插入异物还是很恐怖的吧」
[p page="【樱小路露娜】「我知道。我最"]
[playse buf=0 storage="data11/ボイス/v_asa3450.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜呜……露娜大人，我相信您……」每次指头前进的时候，舌头也在附近舔拭，她在给我施加润滑油。而且侵入进来的指头像尺蠖一样活动着，感觉里面正在被扩大。
[p page="【小仓朝日】「呜呜……露娜大"]
[playse buf=0 storage="data11/ボイス/v_asa3451.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……感觉、不太舒服……」
[p page="【小仓朝日】「露娜大人……感"]
[playse buf=0 storage="data1/ボイス/v_lun6316.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，是吗，好奇怪啊……也许还需要一点时间，稍等」露娜大人的手指还在「咕尼咕尼」地活动，但是她很快就发现那里实际上没有反应。露娜大人的手指活动逐渐缓慢下来。
[p page="【樱小路露娜】「嗯，是吗，好"]
[playse buf=0 storage="data1/ボイス/v_lun6317.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「……好无聊啊」
[p page="【樱小路露娜】「……好无聊啊"]
[font size="18:18"]
[playse buf=0 storage="data11/ボイス/v_asa3452.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
[p page="【小仓朝日】「哈？」"]
[font size="24:24"]
[playse storage="data5/効果音/se826.ogg" buf="1"]
[cm]
听到了不得了的声音。
[p page="听到了不得了的声音。"]
[playse buf=0 storage="data11/ボイス/v_asa3453.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……我刚才遭受了相当不得了的事情，您竟然说那个『好无聊』……」
[p page="【小仓朝日】「露娜大人……我"]
[playse buf=0 storage="data1/ボイス/v_lun6318.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么有什么能让你高兴的方法吗，告诉我啊」
[p page="【樱小路露娜】「那么有什么能"]
[playse buf=0 storage="data11/ボイス/v_asa3454.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不知道……非常抱歉，我也是第一次」
[p page="【小仓朝日】「不知道……非常"]
[playse buf=0 storage="data1/ボイス/v_lun6319.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是吗，是这样呢」露娜大人停止活动，开始定睛观察。
[p page="【樱小路露娜】「是吗，是这样"]
[stopse buf="1"]
[cm]
我怎么觉得保持这个姿势待机好像有点傻……
[p page="我怎么觉得保持这个姿势待机好"]
[playse buf=0 storage="data1/ボイス/v_lun6320.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「果然要抓住重点吗」
[p page="【樱小路露娜】「果然要抓住重"]
[playse buf=0 storage="data11/ボイス/v_asa3455.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」露娜大人用没有插入的另外一只手开始摩擦我身体的一部分。
[p page="【小仓朝日】「哈？」露娜大人"]
[playse buf=0 storage="data11/ボイス/v_asa3456.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「什……？」
[p page="【小仓朝日】「什……？」"]
[playse buf=0 storage="data1/ボイス/v_lun6321.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这里确实很舒服吧」正在被「哇唏哇唏」地上下摩擦，而且用力很没有分寸。
[p page="【樱小路露娜】「这里确实很舒"]
[playse buf=0 storage="data11/ボイス/v_asa3457.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「什、什么，等……露娜大人……！？」
[p page="【小仓朝日】「什、什么，等…"]
[quake time=260 timemode=ms hmax=10 vmax=10]
[playse buf=0 storage="data1/ボイス/v_lun6322.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，叫出声来，这是命令」
[p page="【樱小路露娜】「朝日，叫出声"]
[playse buf=0 storage="data11/ボイス/v_asa3458.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜呜……！」刷啦刷啦地上下活动的手，绵软绵软地在里面蠕动的手指。完全被露娜大人的手摆弄的感觉，虽然不算太悲惨，但是无可奈何的屈服感折磨着我。
[p page="【小仓朝日】「呜呜……！」刷"]
[playse buf=0 storage="data11/ボイス/v_asa3459.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈啊，哈……」
[p page="【小仓朝日】「哈，哈啊，哈…"]
[playse buf=0 storage="data11/ボイス/v_asa3460.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呀，咳……露娜大人，这个……要到什么时候……！」
[p page="【小仓朝日】「呀，咳……露娜"]
[playse buf=0 storage="data1/ボイス/v_lun6323.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我的最终目的是你的第一次，已经说过了吧」
[p page="【樱小路露娜】「我的最终目的"]
[playse buf=0 storage="data11/ボイス/v_asa3461.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……！」而且令人可怕的是，被露娜大人的手玩弄的地方，刚刚射过一次却又变大变硬了。
[p page="【小仓朝日】「哈……！」而且"]
[playse buf=0 storage="data1/ボイス/v_lun6324.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？朝日，好像有反应了哦？或许变得有趣了」
[p page="【樱小路露娜】「嗯？朝日，好"]
[playse buf=0 storage="data11/ボイス/v_asa3462.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈啊……露娜大人……那个，这种事情……！」
[p page="【小仓朝日】「哈，哈啊……露"]
[playse buf=0 storage="data1/ボイス/v_lun6325.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「插入第二根」
[p page="【樱小路露娜】「插入第二根」"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19c.png"]
[playse buf=0 storage="data11/ボイス/v_asa3463.ogg"]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「呜呜……呜咕，嘿呜……！」
[p page="【小仓朝日】「呜呜……呜咕，"]
[playse buf=0 storage="data1/ボイス/v_lun6326.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日……太好玩了。你的身体正在做出反应，我终于懂了」
[p page="【樱小路露娜】「朝日……太好"]
[playse buf=0 storage="data11/ボイス/v_asa3464.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那种、事情……呜呜，通常都是、反过来的……！」
[p page="【小仓朝日】「那种、事情……"]
[playse buf=0 storage="data1/ボイス/v_lun6327.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「是你自己选择了主从关系吧。我应该早就提醒过了，我会随心所欲地做各种事」无法反驳。露娜大人确实在事前有过提案，做出选择的是我。被刷啦刷啦地上下摩擦的地方感觉很舒服，一想到我正在被露娜大人那美丽纤细的手指抓着……
[p page="【樱小路露娜】「是你自己选择"]
[playse buf=0 storage="data1/ボイス/v_lun6328.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊，又变大了」
[p page="【樱小路露娜】「啊，又变大了"]
[playse buf=0 storage="data11/ボイス/v_asa3465.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「对不起……！」
[p page="【小仓朝日】「对不起……！」"]
[playse buf=0 storage="data1/ボイス/v_lun6329.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「明明说了不用道歉……那我这样做的话你会怎么办？」
[p page="【樱小路露娜】「明明说了不用"]
[playse buf=0 storage="data1/ボイス/v_lun6330.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「舔……啾」
[p page="【樱小路露娜】「舔……啾」"]
[playse buf=0 storage="data11/ボイス/v_asa3466.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「嘿……！」前端被舔了。那个唾液和粘膜的感触刺激着我的敏感部位。
[p page="【小仓朝日】「嘿……！」前端"]
[playse buf=0 storage="data1/ボイス/v_lun6331.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嘞咯，啾……嗯，又变大了，而且还在颤动」
[p page="【樱小路露娜】「嘞咯，啾……"]
[playse buf=0 storage="data1/ボイス/v_lun6332.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，我一直很想看到这个反应。看上去很痛苦地、焦躁地在我手中跳动的你的身体，我一直很想玩弄，好可爱啊」此人是真正的S……事到如今我已经放弃了……！
[p page="【樱小路露娜】「朝日，我一直"]
[playse storage="data5/効果音/se810.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_asa3467.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人……」
[p page="【小仓朝日】「露娜大人……」"]
[playse buf=0 storage="data1/ボイス/v_lun6333.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
[p page="【樱小路露娜】「嗯？」"]
[playse buf=0 storage="data11/ボイス/v_asa3468.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「只要露娜大人高兴……那么我也会高兴的」
[p page="【小仓朝日】「只要露娜大人高"]
[playse buf=0 storage="data1/ボイス/v_lun6334.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日…………不，即使你那个样子让我心中一荡」啾，敏感部位再次被她亲吻了。
[p page="【樱小路露娜】「朝日…………"]
[stopse buf="1"]
[playse buf=0 storage="data11/ボイス/v_asa3469.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……哈，啊……」
[p page="【小仓朝日】「哈……哈，啊…"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19d.png"]
怎么办。就这样由着她下去，我想最后总会有完的时候。可是露娜大人享受着我的初体验……而且还是相当地享受。不过到了这一步，考虑到已经遭受了相当惨痛的待遇，难道还会有比这更厉害的吗……我想这里就是最后的抉择了。保持沉默的话，就能在这里终止。如果对露娜大人说的话，还会有更加变本加厉的大悲剧等着我。即使这样我还是……？
[p page="怎么办。就这样由着她下去，我"]

*SecneBack
[msgshow]
[link target="*Qsel1_0"]这里就先放弃[endlink]
[link target="*Qsel1_1"]以露娜的乐趣为优先[endlink]
[p]
*Qseldone_1
[cm]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/l12_04d6.ks" target="*MAIN"]

*Qsel1_0
[call storage="scenario/select.ks" target="*L12_04D5_sel1_0"]
[jump target="*Qseldone_1"]

*Qsel1_1
[call storage="scenario/select.ks" target="*L12_04D5_sel1_1"]
[jump target="*Qseldone_1"]
