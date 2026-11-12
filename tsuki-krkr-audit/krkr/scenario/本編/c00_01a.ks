; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"序章　～我死去的那天～\"|\"少年时代\""]
[eval exp='global.SceneName = "序章　～我死去的那天～"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/c00_01b.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[stopse buf="3"]
[cm]
[cm]
[position layer=message0 page=fore frame="msgfull" left=0 top=0 width=1280 height=720 marginl=180 margint=48 marginr=180 marginb=60 visible=true]
前略。
[l]
[playse storage="data5/効果音/se038.ogg" buf="1"]
因为母亲去世了，我也不想活了。
[l]
[playbgm storage="data1/音楽/bgm30.ogg"]
[playse storage="data5/効果音/se09_42.ogg" buf="1"]
[playse storage="data5/効果音/se908.ogg" buf="2" vol="50"]
如果是渺小到这种程度的愿望，只要现在迈出一步走出这个地下室，让自己暴露在光天化日之下，凶手那不加区别的子弹就会替我实现了吧。
[l]
虽然还残留着些许的恐惧，但是现在我认为，自己遭遇到这样的状况，是上天赐予我的机会。
[l]
[playse storage="data5/効果音/battle_fx_71.ogg" buf="1"]
[stopse buf="2"]
长期与病魔斗争的母亲已经辞世一个月了。
[l]
[cm]
现在无论是谁都已经不再对我抱有任何期待了，而这个名为大藏游星的不孝子也没有什么特别值得苟延残喘于世的理由了。
[l]
我虽然不曾去过学校之类的地方，为了给即将到来的「面世」作准备，整天都有来自各种领域的优秀的家庭教师给我授课，多亏这样，好歹还不算是个彻头彻尾的笨蛋。
[l]
家主大人、老爷、夫人，还有其他声名熠熠的大藏家的显赫人物，都把我这个污秽的孩子当成极其碍眼的存在，这一点我心知肚明。
[l]
所以不要等到几年后再「面世」了，现在我就赶快一命归天，如果这样能使得大家都能心安平静地生活的话，我作为一个祈愿着一族繁荣的人也会喜出望外──
[l]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
[stopbgm]
[playse storage="data5/効果音/se237.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_sta0001.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「呼——真可惜……！」
[l]
突然。
[l]
正思考着遗书该怎么写的时候，突然，不安的感觉从暗处的小房间那边冷不防袭来。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0001.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「呜！」
[l]
[cm]
[playse storage="data5/効果音/se055.ogg" buf="1"]
[layopt layer=13 page=fore visible=false]
我依然没有下定决心——但生存的本能——让我不假思索就将右手拿着的厨刀扔了出去。
[l]
深夜的酒窖里发出了细微的响声。
[l]
[quake time=260 timemode=ms hmax=10 vmax=10]
[playse storage="data5/効果音/se317.ogg" buf="1" vol="50"]
虽然因为太黑看不清楚，但如果击中了我瞄准的地方，那把刀应该刚好擦过距离入侵者的鼻尖3英寸的地方，扎在盛有自家酿葡萄酒的木桶上。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0002.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「啊？」
[l]
[cm]
对方的脚步停下了，是注意到无言的警告了吧。
[l]
[playse storage="data5/効果音/gravel_65.ogg" buf="1" vol="200"]
[cm]
[cm]
[layopt layer=base page=fore visible=false]
[playse storage="data5/効果音/se207.ogg" buf="2"]
瞬间，我脱下浸染着母亲气息的夜色毛毯，像猫一样悄无声息地蹬了一下地板。
[l]
[playbgm storage="data1/音楽/bgm33.ogg" vol="100"]
黑暗中作战，生死在伊始就已经分晓──正如教我防身术的伊万诺夫老师所灌输给我的那样，要是不能像这样出人意料地先发制人，无力的我只要被反击的子弹打中的话就完蛋了。
[l]
也就是说，刚刚还在考虑着这样的结局也不算坏的我，事到如今已经没有任何犹豫了。
[l]
正面扑向对方的胸膛，拔出扎在木桶里的刀，顺势将刀尖对准暗中的对方刺过去。
[l]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
[playse storage="data5/効果音/se023.ogg" buf="2"]
[playse storage="data5/効果音/se035.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_yuu0002.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「请不要轻举妄动」
[l]
[cm]
[playse buf=0 storage="data1/ボイス/v_sta0003.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「噢噢！？」
[l]
[playse storage="data5/効果音/se208.ogg" buf="2"]
从大约高出我三个头的位置，传来了怪里怪气的悲鸣。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0004.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「喂喂，我还以为这里是酒窖，原来是鬼屋吗？有人在就说有人在嘛，这样会吓人一跳的吧」
[l]
[layopt layer=1 page=fore left=640 top=884]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_07.png"]
[facehide]
[playse storage="data5/効果音/gravel__3.ogg" buf="1"]
[stopse buf="2"]
在黑暗的前方，高大的身影从短刀的空隙处退了一步。
[l]
[layopt layer=1 page=fore left=$center top=$bottom]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_07.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0003.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我说过了请不要轻举妄动」
[l]
[cm]
[playse storage="data5/効果音/飛び出しナイフ.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_sta0005.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「哈？」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_08.png"]
就像法语老师马塞尔老师曾经严厉地训斥过我的那样，果然我的法语还带着很重的日语口音，也许很难听懂也说不定。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0006.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「…………」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_01.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0004.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
[l]
半夜里入室抢劫的强盗，对，将地下仓库当作睡床的我。
[l]
好一阵子，两人互相紧盯眼前的黑暗，对峙着。
[l]
[cm]
[layopt layer=13 page=fore visible=false]
[faceimg show="true"]
在地下通道绿幽幽的应急灯光的掩映下，黑暗中的人影隐约浮现出来。入侵者好像是个年轻的白人。
[l]
[facehide]
[playse buf=0 storage="data1/ボイス/v_sta0007.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「那个……您是谁？家住在这里的人吗？？」
[l]
[layopt layer=1 page=fore left=$center top=0]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_03.png"]
如果在这个问题上作出肯定回答的话，我还能被原谅吗。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0005.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我是看守仓库的」
[l]
我既没有说[ruby text="是"]Oui也没有说[ruby text="不是"]Non，就这么答道。
[l]
同时，向着漆黑得如同密林深处的暗处，将细小的刀刃用力扎了过去。
[l]
[playse storage="data5/効果音/飛び出しナイフ.ogg" buf="1"]
[playse storage="data5/効果音/se023.ogg" buf="2"]
[playse buf=0 storage="data11/ボイス/v_yuu0006.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我有守卫这个家的义务，请缴枪投降。否则，就算与你同归于尽，我也非要阻止你不可」
[l]
[cm]
[playse buf=0 storage="data1/ボイス/v_sta0008.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「哎呀？这家伙竟然充当着勇敢武士的角色哦」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_09.png"]
[playse storage="data5/効果音/se208.ogg" buf="1"]
[stopse buf="2"]
[playse buf=0 storage="data1/ボイス/v_sta0009.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「吓了一跳呢。真不愧是臭名昭著的大藏家的别墅呢，竟然用这么刺激的特别节目迎接不小心走错地方的客人，真是恶趣味」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_07.png"]
很明显，他虽然不会再向前踏出一步，却也没有把我这边的觉悟当成是认真的。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0010.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「说来，为了慎重起见确认一下，你……」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_08.png"]
他伸出脖子，用逐渐习惯了黑暗的双眼目不转睛地盯着我。
[l]
[stopbgm]
[playse buf=0 storage="data1/ボイス/v_sta0011.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「你，还是个小孩子吧？」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0007.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「虽然我是个小孩，但听到枪声的话，大人们很快就会赶过来的。就算你开枪也没用」
[l]
我保持着刺出刀刃的姿势不慌不忙地向前走。
[l]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
[playbgm storage="data1/音楽/bgm34.ogg" time="2000"]
[playse storage="data5/効果音/飛び出しナイフ.ogg" buf="1" delay="50"]
就算被打中也无所谓。对方会开枪也不错。甚至还有点想被打中。
[l]
想被打中。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0012.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「O Mon Dieu（哦，我的上帝）……」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_09.png"]
他摇着头对天祈祷。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0013.ogg"]
[font size=20 color=0xffffff]【法语的声音】[resetfont][r]「这个家里的人，果然兴趣很糟糕啊。你也挺不容易的吧？连胸部都没好好地发育起来，就已经被他们培养成一个全身心都绝对顺从的保镖了呢」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_07.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0008.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「请您保持安静，Monsieur（先生）」
[l]
[cm]
愚弄老爷和家主大人的发言绝对不可以被无视。我转而使用比法语多少更有些自信的英语开始对话。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0009.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我再说一遍。请您保持安静，先生。您能听懂我说的话吗」
[l]
我故意踩了踩地板发出大声响。同时像蛇吐信子那样向对方展示着尖锐的武器。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0014.ogg"]
[font size=20 color=0xffffff]【英语的声音】[resetfont][r]「Uh……sorry」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_03.png"]
男人的回答也变成了英语。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0015.ogg"]
[font size=20 color=0xffffff]【英语的声音】[resetfont][r]「没关系的，放心吧。除了追求美人之外，我向来都是很安静的类型啦」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_04.png"]
[playse buf=0 storage="data1/ボイス/v_sta0016.ogg"]
[font size=20 color=0xffffff]【英语的声音】[resetfont][r]「当然，你将来一定会成为大美人的。嘛，虽然因为太暗看不清脸罢了，但光听声音就知道的。所以就容我啰嗦几句，希望您能宽容地原谅我，lady」
[l]
[cm]
[playse buf=0 storage="data11/ボイス/v_yuu0010.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我是男的」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0017.ogg"]
[font size=20 color=0xffffff]【英语的声音】[resetfont][r]「啊是吗？那真是失礼了。哎呀，听不出来呢，声音完全没有感情呢，你」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0011.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「你可刚刚才说过，一听声音就知道了」
[l]
[cm]
[playse buf=0 storage="data1/ボイス/v_sta0018.ogg"]
[font size=20 color=0xffffff]【英语的声音】[resetfont][r]「哎呀出现了呢，青春期的著名台词『不是你说的吗』，真是美好呢。这个就是所谓年轻的特权哦，用自己正确的意见，顶撞成年人没道理的话什么的」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_05.png"]
[playse buf=0 storage="data1/ボイス/v_sta0019.ogg"]
[font size=20 color=0xffffff]【英语的声音】[resetfont][r]「嘛，学到东西了吧？这就是社会的缩影哦。虽然长辈说乌鸦是白的，那乌鸦就是白的；说海豚是鱼类，那么海豚就是鱼类；不过说后辈很坦率的话，后辈也就是很坦率了。啊，你有烟吗？」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_00.png"]
像唱歌一样的调子，好像正在内侧口袋里找什么。
[l]
[playse storage="data5/効果音/se217.ogg" buf="1" vol="200"]
[playse buf=0 storage="data11/ボイス/v_yuu0012.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要轻举妄动」
[l]
[cm]
[playse storage="data5/効果音/飛び出しナイフ.ogg" buf="1"]
我放出了警告。
[l]
用爽朗的东拉西扯以降低对方的警惕心──这是为了改变局面而装出来的吧。不能听信他的话，不能被对方牵着鼻子走是关键所在，教我谈判的史密斯老师也这样说过。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0013.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「请把枪放下」
[l]
[cm]
[playse buf=0 storage="data1/ボイス/v_sta0020.ogg"]
[font size=20 color=0xffffff]【英语的声音】[resetfont][r]「这就难办了，真是可悲的矛盾局面呀。作为成年人，虽然很想尽可能满足小子你任性的要求，不过就算是我也没办法把本来就没带的东西丢掉啊。记得在遥远东方的某个认真的国家里确实有着这样的谚语呢」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
巧妇难为无米之炊。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0014.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要说话。请先将两手举起来」
[l]
[cm]
[playse buf=0 storage="data1/ボイス/v_sta0021.ogg"]
[font size=20 color=0xffffff]【英语的声音】[resetfont][r]「不许动·不要说话·举起手来。真是个要求很多的酒窖看守呢，下一个命令是什么呢」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_07.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0015.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「今晚擅自闯入这个家的罪过，请向你的神忏悔去吧。然后请你老老实实地投降」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0022.ogg"]
[font size=20 color=0xffffff]【英语的声音】[resetfont][r]「可以啊，如果是这种程度的愿望，就算是善良的市民也能实现哦。阿门」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_00.png"]
对方好像漫不经心地弯下了身子。
[l]
[cm]
[cm]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se207.ogg" buf="1" vol="200"]
眼睛基本上也习惯了深绿色的暗处，所以知道男人弯下了腰。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0023.ogg"]
[font size=20 color=0xffffff]【英语的声音】[resetfont][r]「哎呀哎呀，那么在大人们或者谁谁谁找来之前，我就悠闲地等着吧」
[l]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_04.png"]
[playse buf=0 storage="data1/ボイス/v_sta0024.ogg"]
[font size=20 color=0xffffff]【英语的声音】[resetfont][r]「啊啊，我是让·皮埃尔·史丹利。相识不久，请你多多指教咯少年」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_05.png"]
他盘腿坐下来，大大地舒了一口气。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0016.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
[l]
我不知为什么也松了口气。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0017.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「只要知错就改就再好不过了，就算是迷途的狼也能得到主的指引」
[l]
[cm]
虽然因为用英语交谈而说出了那种在英语里很常用的话，其实我并不太相信神明这种东西。
[l]
因为，我的母亲明明是那样虔诚的信徒，却还是凄惨地被病魔吞噬而夺去了生命。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0025.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「别用这种死人一样的语气说话哟，少年」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
从脚边传来了不怀好意的声音。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0026.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「这样的话，总觉得会让我想要试试更加拼命地抵抗一下哦」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_04.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0018.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
[l]
男人向上方投来的视线中，闪烁着仿佛看穿了什么似的冷笑……隐约能看得出来。虽然入侵者已经投降了，但我仍然没有把灯点亮。
[l]
虽然没有什么特别的理由。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0019.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「请您老老实实地呆着，我现在就叫大人们来」
[l]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/gravel_65.ogg" buf="1"]
我为了寻找能用来绑住他的东西，回头向地下室的暗处看去。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0027.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「喂喂，不要这么不加遮掩地把后背朝向别人啊，少年」
[l]
[cm]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_09.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0020.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0028.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「难道说，你想那样？像当初计划的那样，被发出巨大枪声的子弹打中然后死掉吗」
[l]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0021.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「怎么可能，您开玩笑了」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0029.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「啊，是吗？那要不要稍微试试看呢」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
男人的声音突然放低了八度。
[l]
[stopbgm]
男人挑衅地露出了白色的牙齿后，像魔术师一样，以优雅的动作不露声色地将右手插进了怀里。
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse storage="data5/効果音/布～すれる音.ogg" buf="1" vol="200"]
[playse buf=0 storage="data11/ボイス/v_yuu0022.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不许动！」
[l]
[cm]
[font size="30:30"]
[quake time=260 timemode=ms hmax=10 vmax=10]
[playse storage="data5/効果音/se035.ogg" buf="1" vol="200"]
[playse storage="data5/効果音/se207.ogg" buf="2"]
我心里一惊，叫了出来。
[l]
[cm]
[font size="24:24"]
[playbgm storage="data1/音楽/bgm31.ogg" time="2000"]
虽然已经做好了觉悟，当死亡的阴影突然袭来时，身体还是老实地做出了反应。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0030.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「不会动的啦，我的屁股现在就好好地坐在冰冷的地板上。不过，你可是用两条腿站着的。是这样吧，少年」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_04.png"]
上衣的内侧发出了不祥的金属声，像乳房一样朝向这边鼓了起来。
[l]
[playse storage="data5/効果音/se037.ogg" buf="1"]
[stopse buf="2"]
在杀意的锋芒袭来的那个瞬间，仿佛闪过一阵刺眼的光，我的脑海被染成一片纯白。
[l]
[cm]
[cm]
[layopt layer=13 page=fore visible=false]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[playse storage="data5/効果音/se134.ogg" buf="2"]
[playse storage="data5/効果音/se159.ogg" buf="1" loop="true"]
一到紧急关头，果然，还是害怕。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0023.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「请、请把枪，放下」
[l]
[cm]
[cm]
[layopt layer=12 page=fore visible=false]
[quake time=260 timemode=ms hmax=10 vmax=10]
喉咙发干，舌头也有点打结。沸腾翻涌着的恐怖感在全身游走。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0031.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「动摇了呢。也好，就让爱管闲事的大哥哥给你解脱吧」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_sta0032.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「像你这样的小鬼（的心思）我还是懂的。哈哈，我知道哦。要是作为会像这样完蛋的角色活着的话，对你来说这世界上的一切都没什么意思吧。还不如死掉比较好」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_04.png"]
还是死掉比较好。
[l]
那种事──
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0024.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我知道的——」
[l]
[cm]
[cm]
我一直都知道的。
[l]
如果我没有被生下来就好了。
[l]
就算我活着也不会有任何人感到快乐。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0025.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这种事，我知道的」
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0026.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「还是死掉比较好，这种事，我一直都知道的」
[l]
[cm]
亲口承认了之后，有种从什么地方解脱出来松了口气的感觉。
[l]
手无力地垂下来。
[l]
总觉得抵抗也好颤抖也好，都懒得去做了。
[l]
我用苍白沙哑的声音说道。
[l]
[cm]
[playse buf=0 storage="data11/ボイス/v_yuu0027.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「请朝我开枪吧……」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0033.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「是吗。那我开枪了」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
被遮盖隐藏起来的枪口，为了寻找射击点而上下移动着。
[l]
[playse storage="data5/効果音/se502.ogg" buf="2"]
我的刀子从毫无力道的手中滑落。
[l]
[playse storage="data5/効果音/se079.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_sta0034.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「还有十秒就送你上路。来吧少年，要等你向上天祈祷完吗」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
[playse storage="data5/効果音/se207.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_yuu0028.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不用了」
[l]
[stopse buf="1"]
[stopse buf="2"]
[playse buf=0 storage="data1/ボイス/v_sta0035.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「还有九秒。对家人和朋友有什么遗言吗？」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_01.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0029.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「没有那种东西」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0036.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「还有八秒。诶，家人也没有？家人全都没有了吗？」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_04.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0030.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「为我提供衣食住行的人们对我说过，不希望我不谨慎地将他们称为家人」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0037.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「啊是吗，真是沉重啊，还有七秒。那么，是谁都好啦，没有什么要留给这个世界的话了吗」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
要留给这个世界的话。
[l]
[cm]
[playse buf=0 storage="data11/ボイス/v_yuu0031.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「刚才，正好在思考遗书要怎么写」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0038.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「刚才，正好。哼嗯，真是高尚的兴趣呢。还有六秒」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_03.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0032.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不过到头来，还是变成了像对一族的讽刺般的东西，实在是无法作为遗书留下来」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0039.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「啊是吗。这样的话──」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
没有在暗中拿着枪的那只手，在他装模作样的笑脸旁边伸展开来，摆出了还有五秒的姿势。
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
[playse storage="data5/効果音/se215.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_sta0040.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「对了——有喜欢的人吗？临终前的告白什么的，可是很浪漫的哦？」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
说不定是这样。曾几何时，侍奉老爷夫妇观看过的法国电影的一幕闪现在脑海中。
[l]
仅此而已，临死之前重新拾起的浪漫回忆，结束。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0041.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「就算不用仔细想，也有的吧？喜欢的一两个女人」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_05.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0033.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「没有」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0042.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「到这时就不要害羞了，反正总归会死，就说出来吧，我会对你班上的同学们保密的」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
我从来没去过学校这种地方，至今为止接受的教育都是在家里进行的。
[l]
男人虽然笑眯眯的，却坚定地放下了一根手指，标示着无情的倒计时。还有四秒。
[l]
[cm]
[playse buf=0 storage="data11/ボイス/v_yuu0034.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「抱歉。确实没有，真的」
[l]
我无法满足他想看八卦的愿望，感到有些惭愧。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0035.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要说恋爱了，梦也好希望也罢，一切拥有自我意志的事，在我的人生里都是不被允许的」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0043.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「啊，是吗」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
还有三秒，他弯下了自己的食指上端──
[l]
[cm]
[playse buf=0 storage="data1/ボイス/v_sta0044.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「嗯？」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_07.png"]
然后又重新竖了起来，还是剩下四秒。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0045.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「不，等等啊少年。刚才你说什么？拥有自己的意志是不被允许的？」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
[playse buf=0 storage="data1/ボイス/v_sta0046.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「这样的解释是行不通的吧，你啊，恋爱啊梦啊希望啊，全都是从自己的内心涌现出来，在自己的内心渐渐膨胀起来的冲动。要是自己有了那样的心情，别人从外界可是阻止不了的哦」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0036.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是这样呢」
[l]
因为被相当平淡无奇的大道理给说教了，脸上不由得露出了宽慰的微笑。
[l]
第二次倒数三秒。我知道在死亡迫在眉睫时，人可以达到能饶恕一切的宽大境界，这就是所谓的神之爱吧。
[l]
[cm]
[playse buf=0 storage="data1/ボイス/v_sta0047.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「明明什么都不知道，你是想要这样笑话我吧？少年」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_sta0048.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「嗯，虽然我确实不知道你到底有多么不幸之类的。嘛，这样也好。那我现在就不说那些漂亮话了，给你讲点实在的吧」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_01.png"]
还有两秒。我短暂的人生，就要在入室抢劫的凶恶强盗假充圣人的高谈阔论中闭幕了。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0049.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「喂，少年。要是因为得不到自由就自暴自弃的话，可就确确实实变成死人了哦。无论被多么不可理喻的限制约束到什么程度，是我的话，至少也要把名为自我这个最低限度的意志守护到底呀」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
[playse buf=0 storage="data1/ボイス/v_sta0050.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「意志哦，意志，自己想要这样做的意志。意志产生希望，希望孕育梦想，梦想改变世界啊」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_05.png"]
[playse buf=0 storage="data1/ボイス/v_sta0051.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「不幸·不合理，不都很好嘛。障碍也好困难也罢，人们都会把其中的一大部分转化为自己的动力哦。从整体着眼的话，人生中可没有什么大敌之类的，无论什么都是必要的呢」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_sta0052a.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「你到底在与谁战斗呢？那个，就是自己吧」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_01.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0037.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
[l]
被狠狠地教训了一通，也只是陈词滥调而已。事到如今已经产生不了什么共鸣或者触动了。
[l]
即使如此，在临死前一秒，这些毫无新意的话仍然如鲠在喉，让我的心里莫名焦躁起来。
[l]
说老实话，我有些生气。为什么我迄今为止的人生，非要被一个完全不了解我、擅自闯入别人家的强盗否定到这种程度不可呢。
[l]
[cm]
[playse buf=0 storage="data11/ボイス/v_yuu0038.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「虽然您这么说」
[l]
[playse storage="data5/効果音/gravel_65.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_sta0053.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「时间到」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_01.png"]
[playse storage="data5/効果音/se037.ogg" buf="1"]
然而正当我开口打算反驳的时候──不如说男人终于等到我把嘴张开的时候──他故意使坏地弯下了最后一根手指。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0054.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「再见了，没有梦想的少年。来世见吧」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
[stopbgm]
[playse buf=0 storage="data11/ボイス/v_yuu0039.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶」
[l]
好不容易战胜了恐惧感，明明已经做好觉悟的，在最后的最后，只是因为一点点的不甘心，怀有留恋的声音在无意识中脱口而出。
[l]
我的遗言是完全暴露出日本人身份的「诶」。
[l]
多么残酷的人啊。
[l]
[cm]
[playse buf=0 storage="data1/ボイス/v_sta0055.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「砰！」
[l]
[cm]
[layopt layer=12 page=fore visible=false]
[playse storage="data5/効果音/se038.ogg" buf="1" delay="500"]
枪口喷出火舌，我死了──
[l]
[cm]
[layopt layer=12 page=fore visible=false]
[layopt layer=base page=fore visible=false]
[layopt layer=1 page=fore visible=false]
[stopse buf="1"]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[stopquake]
[facehide]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[layopt layer=8 page=fore visible=false]
[layopt layer=9 page=fore visible=false]
[layopt layer=10 page=fore visible=false]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[stopse buf="3"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/c00_01b.ks" target="*MAIN"]
