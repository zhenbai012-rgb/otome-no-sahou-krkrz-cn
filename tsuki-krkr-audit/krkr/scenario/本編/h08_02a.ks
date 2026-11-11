; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"放松一秒，抱憾终生\"|\"8月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/h08_02b.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg01c.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg07c.png"]
[playse storage="data5/効果音/se649a.ogg" channel="1" loop="true"]
亾v_asa1602亂小仓朝日亃「嗯……哎、哎呀……」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[cm]
等我回过神来，发现自己躺在了床上。对了……晚餐收拾完毕后我就回来了，想着休息会。放在桌上充电的手机振动了起来，我支起身子，伸手拿过了手机。亾v_asa1603亂小仓朝日亃「你好，我是大藏」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[stopse channel="1"]
[cm]
亾v_res0188亂大藏里想奈亃「哥哥太掉以轻心了，妹妹担心你是不是早就暴露身份了」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[cm]
亾v_asa1604亂小仓朝日亃「啊……因、因为是里想奈嘛。在里想奈的面前，我就是大藏游星哦」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[cm]
亾v_res0189亂大藏里想奈亃「嘛，算了。我打电话过来是因为有些事想确认一下。哥哥，在盂兰盆节期间休息了吗？」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_02"]
[cm]
亾v_asa1605亂小仓朝日亃「你没听露娜大人说吗？我只能回去几天」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[cm]
在刚刚的晚餐席间，瑞穗大人说起回老家的事情时，露娜大人这么说了。亾v_res0190亂大藏里想奈亃「露娜酱有些犹豫，因为哥哥不在的话，就没有一起玩的人了」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[cm]
亾v_asa1606亂小仓朝日亃「啊哈哈……说是一起玩，不如说是我被玩」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[cm]
亾v_res0191亂大藏里想奈亃「妹妹我正在友情和爱情之间摇摆不定，于是妹妹就想到了，哥哥只需要回来2天1夜就行了」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[cm]
亾v_res0192亂大藏里想奈亃「哥哥有没有沾染上其他女人的味道，我要用1天的时间来确认下」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[cm]
亾v_asa1607亂小仓朝日亃「才、才没有呢……我可是一丝不苟地在当女仆啊」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[cm]
亾v_res0193亂大藏里想奈亃「哥哥虽然对什么事情都很认真，但放弃得也快，没有想过出柜会更有意思吗？」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[cm]
亾v_asa1608亂小仓朝日亃「啊哈哈……哈啊，今天曾经这么想过一点点哦……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[cm]
亾v_res0194亂大藏里想奈亃「我就知道会是这样，发生什么了？全盘托出会比较轻松哦 」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
[cm]
亾v_asa1609亂小仓朝日亃「那个……我、那个、那个，不要笑话我哦？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[cm]
亾v_res0195亂大藏里想奈亃「啊哈哈哈哈哈哈，在你说之前就笑完了，不会再笑了，那么请说吧」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_04"]
[cm]
亾v_asa1610亂小仓朝日亃「提前笑话我吗，那个……嘛算了。我，要成为偶像了」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[cm]
亾v_res0196亂大藏里想奈亃「哈……？抱歉，请让我撤回前笑，这个笑话一点都不好笑」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
[playbgm storage="data1/音楽/bgm23.ogg"]
[cm]
亾v_asa1611亂小仓朝日亃「抱、抱歉……突然这么说也没办法明白的」
[p]
[faceimg file="朝日/ASA_F_5_0_14"]
[cm]
亾v_res0197亂大藏里想奈亃「我就知道，想到在樱公馆这三个月的生活能把哥哥玩坏成这样，我就后悔得不行，真可怕」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_06"]
[cm]
亾v_asa1612亂小仓朝日亃「啊哈哈……里想奈太夸张了呢，我的精神很正常的，不用担心」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[cm]
亾v_res0198亂大藏里想奈亃「若是神志不清，妹妹对哥哥的爱慕之情能起到什么作用的话，或许会发生奇迹吧」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_04"]
[cm]
亾v_res0199亂大藏里想奈亃「哥哥是在认真地以偶像为目标吗？照镜子后发现了自己的可爱之处嘛。诶诶，现在的哥哥很可爱哦」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[cm]
亾v_asa1613亂小仓朝日亃「啊哈哈……我可没那样的自信。不过，朋友希望我能够成为偶像」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[cm]
亾v_asa1614亂小仓朝日亃「确切来说，在学校12月举办的菲利展上，可能会穿着和风的偶像服装登场」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[cm]
亾v_res0200亂大藏里想奈亃「可能……吗，听到哥哥你们要组队的时候，我还在想会不会用露娜酱的设计呢」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[cm]
亾v_res0201亂大藏里想奈亃「露娜酱是我的朋友，同时她也有自己的目标」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[cm]
亾v_asa1615亂小仓朝日亃「嗯……我也很尊敬她，很了不起的主人呢」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[cm]
亾v_res0202亂大藏里想奈亃「再表扬下去的话，妹妹我要吃醋了。请分清楚那点微妙的心理，我可是兄控」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[cm]
毫不犹豫地从自己的口中说出兄控这种事，想想就觉得很厉害啊……不过接受了这点的我也是有点那什么。
[p]
[stopbgm]
[cm]
亾v_res0203亂大藏里想奈亃「说起来，露娜酱曾说过，虽然哥哥作为设计师还很不够格，但作为版型师还是很有前途的」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[playbgm storage="data1/音楽/bgm12.ogg"]
[cm]
亾v_asa1616亂小仓朝日亃「啊……说了那样的话吗，总觉得有些不好意思呢」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[cm]
亾v_res0204亂大藏里想奈亃「妹妹当设计师，哥哥是版型师，不论公私，作为搭档也不赖呢，呵呵」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_10"]
[cm]
亾v_asa1617亂小仓朝日亃「里想奈设计的衣服做起来也很有趣呢，下次一起做吧」
[p]
[faceimg file="朝日/ASA_F_5_0_08"]
[cm]
亾v_res0205亂大藏里想奈亃「哥哥还是一如既往地迟钝呢……妹妹真是为此感到惊讶。但是，做衣服的约定我会写进ToDo的清单里」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
[cm]
亾v_res0206亂大藏里想奈亃「菲利展的模特么……哥哥朝着当初没有预料的方向发展了呢」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[cm]
亾v_asa1618亂小仓朝日亃「若是采用露娜大人的设计的话，我就不用出场了。我也只是当瑞穗小姐的模特」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[cm]
亾v_res0207亂大藏里想奈亃「专属模特……妹妹我感到了一丝危机，哥哥是不是对瑞穗小姐抱有好感」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[cm]
女孩子真是，为什么直觉会这么敏锐呢……明明我一点儿都没有表现出来。
[p]
[fx kind="effect" file="effect/effect01" motion="廲梙傟"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[cm]
亾v_res0208亂大藏里想奈亃「就算当我没问，那和露娜酱相争是怎么回事。反驳主人这种事情，不太像哥哥你的风格，真是胆大呢」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[stopse channel="1"]
[cm]
亾v_asa1619亂小仓朝日亃「组员之间相互竞争会更有好处，瑞穗小姐的设计也很漂亮」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[cm]
亾v_res0209亂大藏里想奈亃「花之宫……瑞穗小姐，我以为是富人用来消遣学校的，没想到还有真货呢」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[cm]
亾v_res0210亂大藏里想奈亃「顺便说一句，我可不打算认输哦。我准备超过哥哥们，在下个时代达到巅峰」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[cm]
亾v_asa1620亂小仓朝日亃「嗯……那样的话，或许哥哥大人也会成为我的同伴呢」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[cm]
亾v_res0211亂大藏里想奈亃「我可没有意识到那种事情，只想二哥和一起追逐梦想而已」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[cm]
亾v_res0212亂大藏里想奈亃「眼前，那个人甩下我们很远，但是二哥如果拿出干劲的话，绝对……」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[cm]
我……并没有考虑战胜衣远哥哥大人的事情，只是想成为设计师罢了。如果他以胜者的身份认为自己的想法都是正确的，我就必须要获胜。想要比别人站得更高，没有竞争意识是会被淘汰的。不过……我想要做的事……说到底，还是做服装。我意识到即使无法成为设计师，能够做到九牛一毛也就足够了。亾v_asa1621亂小仓朝日亃「战胜哥哥大人……这种事情我从一开始就没有想过，或许这就是答案吧」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[cm]
亾v_asa1622亂小仓朝日亃「说的是啊……但如果可以获胜的话，或许我就能够成为连哥哥大人都要向我寻求协助的，一名出色的版型师了吧」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[cm]
亾v_res0213亂大藏里想奈亃「当那个人寻求帮助的时候……就会有种认输的感觉吧」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[cm]
亾v_res0214亂大藏里想奈亃「我明白哥哥的心情了。我会也从现在开始拼尽全力，思考参展作品的」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[cm]
亾v_asa1623亂小仓朝日亃「嗯，一起加油吧，到你入学为止我都会等着你的」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[cm]
亾v_res0215亂大藏里想奈亃「……妹妹我有时候会想。要不是女校的话，哥哥是不是早就被爆了菊花了？」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[cm]
亾v_asa1624亂小仓朝日亃「爆、爆菊……女孩子别说那种话」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[cm]
亾v_res0216亂大藏里想奈亃「所以说就算哥哥身着女装，我也不能绝对放心，因为哥哥的内心任何时候都是男生的」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[cm]
亾v_asa1625亂小仓朝日亃「话虽如此……我也不是没感觉」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[cm]
亾v_res0217亂大藏里想奈亃「那样的哥哥，生活在周围全是女性的樱公馆和学校里……不可能不去想心中有愧的事」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[cm]
和女孩子混得越熟，我作为男生的痛苦就越多。每到那时，我都要告诫自己。亾v_res0218亂大藏里想奈亃「要是过度地欲求不满的话……不，妹妹的内心迷茫了，请忘掉刚才的话」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_12"]
[cm]
亾v_res0219亂大藏里想奈亃「那么，请继续加油。总是放弃真的很可惜，不过盂兰盆节2天1夜的假期足够了」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[cm]
亾v_asa1626亂小仓朝日亃「嗯，谢谢你。那么再见了，我还会联系你的」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[cm]
里想奈好像欲言又止……我作为哥哥也就装作没发现。
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[cm]
欲求不满吗……要是可以测算出数值的话，我肯定相当高吧。
[p]
[stopse channel="1"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg04c.png"]
洗澡也被迫推迟了，这个点我还以为早就熄灯了，没想到依然灯火通明。我快步向浴室走去，但也保持着女仆的风度，留意不让裙边翻起来。因为是男生所以没办法，这话可不能说，我必须比现在更像个女生。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
想着不如有谁也半夜起来和我一起洗，但还是不要说出如此奢侈的想法。这个时候没啥问题吧，我随便就拿下了一直戴在头上的假发。取下来也没事吧，反正要去洗澡的。
[p]
[cm]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[stopse channel="1"]
[stopbgm]
这一瞬间的松懈，导致了绝对的失误——明明我的耳朵听到了些动静，但大脑还没有反应过来。
[p]
[playse storage="data5/効果音/se855.ogg" channel="1"]
[cm]
亾v_asa1627亂小仓朝日亃「诶……？」
[p]
[stopse channel="1"]
[cm]
眼下我打开了更衣室的大门。但从里面传来了喀拉喀拉的拉门被打开的声音。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/zzz05a.png"]
[fx kind="effect" motion="怳摦"]
[playse storage="data5/効果音/se137.ogg" channel="1"]
亾v_asa1628亂小仓朝日亃「（……不……！）」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_33"]
[playbgm storage="data1/音楽/bgm21.ogg"]
[cm]
不行不行不行不行不行不行不行不行不行不行啊啊啊啊啊啊啊啊！
[p]
[fx kind="effect" file="effect/effect01" motion="怳摦"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[cm]
亾v_hok0107亂杉村北斗亃「朝日……的样子？又不是……朝日」
[p]
[stopse channel="1"]
[cm]
完了……不，还没有。我还在这地方……可是，怎么想这都完蛋了。
[p]
[playse storage="data5/効果音/se828.ogg" channel="2"]
[cm]
亾v_hok0108亂杉村北斗亃「好像泡得有点过头了呢……我回去再来一遍……」
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
[stopse channel="2"]
[playse storage="data5/効果音/se855a.ogg" channel="1"]
喀拉喀拉，门关上了。我的心脏犹如火山爆发般猛烈跳动着，不知所措，连动都动不了。
[p]
[stopse channel="1"]
[cm]
这已经是今天第二次看到女性的裸体了……北斗小姐胸前用布遮着的凸起，映入眼帘了数秒。大小姐和仆从的裸体都被我看到了……而且北斗小姐的下身还穿着……我只能以死谢罪了。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/zzz05a.png"]
[playse storage="data5/効果音/se855.ogg" channel="1"]
在我烦恼的时候，拉门再次被拉开，北斗小姐还是一副呆若木鸡的样子。
[p]
[stopse channel="1"]
[cm]
亾v_asa1629亂小仓朝日亃「哇啊……不、不行，现在打开的话我可在这里啊！？」
[p]
[fx kind="effect" motion="怳摦"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[cm]
自己也不知道该说些什么，明明该闭上双眼，却依然睁得老大的我真是太差劲了，不，这一点我也很清楚。亾v_hok0109亂杉村北斗亃「这究竟是怎么回事呢……朝日的头发变短了……我也没做梦啊……」
[p]
[stopse channel="1"]
[cm]
亾v_asa1630亂小仓朝日亃「所、所以说前面！请挡住前面，或者我这就出去！」亾v_hok0110亂杉村北斗亃「前面……？」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/zzz05b.png"]
亾v_hok0111亂杉村北斗亃「……前面……我的裸体……这又怎么了？」亾v_asa1631亂小仓朝日亃「………」难道说……北斗小姐属于被人看到裸体也不会害羞的那种人吗。或许在部落里，经常会有上半身赤裸生活着的人吧。可是，连下身都赤裸，只能说不愧是美洲大陆吗。亾v_hok0112亂杉村北斗亃「……朝日的头发变短了……而我裸着……」亾v_asa1632亂小仓朝日亃「……所、所以说……不可以。北斗小姐，被别人看到的话……」亾v_hok0113亂杉村北斗亃「被看到肌肤这种事情，对于主人来说是不礼貌的……只有结婚的对象才……」诶……北斗小姐……难道说过于混乱，陷入迷茫了……亾v_asa1633亂小仓朝日亃「那、那个……」亾v_hok0114亂杉村北斗亃「唔……！」
[p]
[fx kind="effect" motion="怳摦"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/zzz05c.png"]
亾v_hok0115亂杉村北斗亃「……印第安战斧……狩猎用的猎枪……武器，我需要武器」亾v_hok0116亂杉村北斗亃「保……保不住我的荣誉的话……朝日……大小姐的挚友……」亾v_asa1634亂小仓朝日亃「北、北斗小姐，请冷静点！」北斗小姐的眼睛已经失去了焦点，脸也涨得通红。这么红的样子，我还是第一次见到。亾v_hok0117亂杉村北斗亃「在结婚之前身体……被看到了的话，就算是两败俱伤也好……短头发的朝日……」亾v_asa1635亂小仓朝日亃「对、对不起对不起……真的很对不起！」亾v_hok0118亂杉村北斗亃「道歉要是有用的话……还、还需要族长么……唔、唔……」亾v_hok0119亂杉村北斗亃「……短……发的，朝日……啾」
[p]
[cm]
[cm]
[fx kind="effect" file="effect/effect01" motion="怳摦"]
[playse storage="data5/効果音/se018.ogg" channel="1"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
[stopse channel="1"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg30c.png"]
亾v_asa1636亂小仓朝日亃「北斗小姐、北斗小姐！请振作点啊！」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_33"]
[cm]
亾v_hok0120亂杉村北斗亃「……就算拼上我这条命……纯洁……」发现了……我的事情吗。要是再迟一点，拿下假发的话……或许这已经是绝望的状况了，但是眼下，得先解决北斗小姐的事情……需要给她把衣服先穿上。
[p]
[cm]
[cm]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="motion/僔儍僢僞乕廲"]
[stopse channel="1"]
[layopt layer=base page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" clear="def"]
[stopbgm]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/h08_02b.ks" target="*MAIN"]
