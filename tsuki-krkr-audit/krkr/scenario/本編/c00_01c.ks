; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"序章　～我出生的那一天～\"|\"少年时代\""]
[eval exp='global.SceneName = "序章　～我出生的那一天～"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/c02_01a.ks" target="*MAIN"]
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
[facehide]
[cm]
[position layer=message0 page=fore frame="msgfull" left=0 top=0 width=1280 height=720 marginl=180 margint=48 marginr=180 marginb=60 visible=true]
悲剧，大藏游星的一生。
[l]
最终章，第三幕。
[l]
『死后的世界』
[l]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
[playse buf=0 storage="data1/ボイス/v_sta0056.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「哟，看到了[ruby text="美梦"]走马灯了么？想死的少年」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_00.png"]
[playbgm storage="data1/音楽/bgm31.ogg"]
[playse buf=0 storage="data11/ボイス/v_yuu0103.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
[l]
立刻说不出话来。
[l]
脑海里一片空白，喉咙里也一阵干涩。
[l]
连支起横卧着的身体的力气都没有了。
[l]
只是一瞬间，全身的力气都像是被抽干了一样，自己也好像变成了一具空壳。
[l]
[cm]
然而只有心脏，仍然疯狂地鼓动到近乎疼痛。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0104.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈啊……哈啊……哈啊……」
[l]
[cm]
虽然没办法立刻理清现状，但只有一件事我可以确定。
[l]
我还活着。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0057.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「哎呀，不好意思吓了你一跳呢。可能因为太暗看不太清楚吧，不过这个可不是真枪，只是用手指比出来的枪而已。砰——！」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_05.png"]
[playse buf=0 storage="data1/ボイス/v_sta0058.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「哎呀，是不是被骗得很惨，有些生气啊？我最开始不就好好说了吗，没有拿着那种东西啊」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_04.png"]
[playse buf=0 storage="data1/ボイス/v_sta0059.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「不过啊，这一跳还真是带感呢，少年。从今以后，要继续磨炼这项特技比较好哦。我感觉你很有天分，真是相当出色的过激反应呢」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_05.png"]
不对。
[l]
我避开了。
[l]
并不是由于惊吓而倒下的。
[l]
我在「枪」喷出火苗的瞬间，为了避开弹道，整个人用力向旁边跳开了。
[l]
[cm]
虽然不记得这是下意识的还是无意识的。
[l]
那个瞬间，不知为什么，我选择了活下去。
[l]
这是为什么呢。
[l]
为什么我会──
[l]
[playse buf=0 storage="data1/ボイス/v_sta0060.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「哦，什么嘛少年，难得你拥有一样梦幻般的东西啊。让我见识下吧」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
[playse storage="data5/効果音/gravel_65.ogg" buf="1"]
脸就这样贴在地下室冰冷的地板上，我恍惚地看着他的鞋尖来到我眼前。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0061.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「哎呀，这个真不错！」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_05.png"]
[playse storage="data5/効果音/se208.ogg" buf="1"]
头上响起「唰啦」划破空气的声音，那股温柔的香味拂过鼻腔。
[l]
[playse storage="data5/効果音/se207.ogg" buf="1"]
就算看不见也知道，就算充满酒精的臭味，只有这个气息我能分辨出来。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0062.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「唔——嗯……是什么呢，这种能让胸口深处突然一紧的温柔感触，真好啊，太狡猾了。既不是技术也不是感觉呢，这个味道」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_04.png"]
[playse buf=0 storage="data1/ボイス/v_sta0063.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「让我来猜猜看吧，是爱着少年的某人送给你的东西吧，这个」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
尘埃飞舞着，用温柔的黑暗将我的身体包裹起来。
[l]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_bl.png"]
[layopt layer=1 page=fore visible=false]
空壳一般的躯体，好像渐渐被令人怀念的温暖填满了。
[l]
闭上眼睛，一片迷蒙的白色就在脑海中蔓延开来，覆盖掉了黑色的杂念。
[l]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
回过神来，不知什么时候已经听不见那些残暴的吼叫和枪声了。
[l]
[cm]
[stopbgm]
好像那些暴徒已经从地上的金库和事务所中得到了满意的收获而离去了。
[l]
我听不见那些世俗的嘈杂声，摇摇晃晃地打起了瞌睡。
[l]
说起来，有多久没有好好睡过了呢。
[l]
[cm]
我周身被毛毯轻轻包裹起来，在那曼彻斯特的阁楼小屋中，仿佛睡在母亲的臂弯里。
[l]
场景转换。
[l]
[cm]
[cm]
[layopt layer=base page=fore visible=false]
悲剧，大藏游星的一生。
[l]
『走马灯R』
[l]
[cm]
[cm]
[msgshow]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_bl.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=640 top=250]
[image layer=base page=fore storage="data2/画像/bg/bg33c.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0097.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为有女孩子被欺负了」
[l]
[playbgm storage="data1/音楽/bgm34.ogg" vol="100"]
那个夜晚，一直住着的阁楼小屋。
[l]
打破了和母亲约定的我的记忆。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0098.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「在楼下有个小女孩被欺负了，哇哇地哭着……所以我，非常抱歉，就想要去帮助她」
[l]
[cm]
[playse buf=0 storage="data11/ボイス/v_yuu0099.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为我是个要为谁派上用场的孩子。不是为了自己，而是要为了别人而派上用场的孩子」
[l]
[cm]
[playse buf=0 storage="data11/ボイス/v_yuu0100.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为我是要变成这样出色大人的孩子，因为我是母亲大人这样祈愿着而生下的孩子，所以就自作主张这样想了──」
[l]
[cm]
[playse buf=0 storage="data11/ボイス/v_yuu0101.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「──回过神来已经打破了约定。母亲大人，真的非常对不起」
[l]
[cm]
[playse buf=0 storage="data1/ボイス/v_y090030.ogg"]
[font size=20 color=0xffffff]【游星的母亲】[resetfont][r]「游星……」
[l]
母亲空洞的瞳孔中，幽暗的颜色重新凝聚起来。
[l]
[playse buf=0 storage="data1/ボイス/v_y090031.ogg"]
[font size=20 color=0xffffff]【游星的母亲】[resetfont][r]「这种事……嗯，是这样啊……」
[l]
[cm]
声音恢复了原来的温柔。
[l]
[playse buf=0 storage="data1/ボイス/v_y090032.ogg"]
[font size=20 color=0xffffff]【游星的母亲】[resetfont][r]「嗯嗯，真的，你这是──」
[l]
[cm]
重新露出了笑容。
[l]
[playse buf=0 storage="data1/ボイス/v_y090033.ogg"]
[font size=20 color=0xffffff]【游星的母亲】[resetfont][r]「──这是做了一件非常好的事情呢」
[l]
然而泪水却止不住地越流越多。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0110.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「非常对不起」
[l]
[cm]
我继续重复着谢罪的话语，母亲却以沾满泪水的笑脸不停地左右摇头。
[l]
[playse buf=0 storage="data1/ボイス/v_y090034.ogg"]
[font size=20 color=0xffffff]【游星的母亲】[resetfont][r]「没关系，不需要道歉。妈妈才是，对不起啊。你并没有错，做了非常正确的事呢。可以挺起胸来哦」
[l]
[playse buf=0 storage="data1/ボイス/v_y090035.ogg"]
[font size=20 color=0xffffff]【游星的母亲】[resetfont][r]「你已经成为足以为别人派上用场的可靠的男孩子了，太好了，妈妈放心了呢」
[l]
[cm]
母亲带着嘶哑的哭腔这样在我耳边低语着，用力地抱紧了我。
[l]
[quake time=180 timemode=ms hmax=16 vmax=16]
[playse storage="data5/効果音/se207.ogg" buf="1"]
那是会让人想要哭出来的温暖与柔软。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0111.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「母亲大人，非常感谢您」
[l]
[cm]
我也将母亲的身体用手臂环绕起来说道──
[l]
好像说了——又好像，没能说出来。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0112.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我能出生在这间公馆里真的太好了，非常感谢您」
[l]
[cm]
不对。
[l]
不是这样，我没有这么说。虽然想要这么说，但是没有说出来。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0113.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我能身为母亲大人的孩子，真的太好了。直到现在我都心存感激」
[l]
[cm]
不对，不是这样，我没能说出这句话。
[l]
这是什么，这是骗人的，这不是记忆而是愿望，是幻觉。
[l]
因为，其实那个时候，我并没有好好地向母亲道谢。
[l]
[cm]
因为，今生竟然会就此永别这种事，就算做梦也没有想过。
[l]
还以为分开居住后，偶尔也能见面。
[l]
[cm]
还以为努力攒旅费的话，一年还是能见面一次的。
[l]
还以为总有一天长大成人以后，就能继续两个人一起生活了。
[l]
所以那个时候，我并没有好好地向母亲道谢。
[l]
[cm]
所以我才想回到那一天对母亲说。
[l]
一直一直都很想说出来。
[l]
没能说出口的话语，想要传达的思念，一直一直都像秤砣一样沉重地压在我胸口。
[l]
[cm]
很重很重。
[l]
反正只要有机会，就算是幻觉也想要说出来。
[l]
想要竭尽全力喊出来。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0114.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「母亲大人！谢谢你！」
[l]
[cm]
[font size="30:30"]
[msgshow]
[playse buf=0 storage="data11/ボイス/v_yuu0115.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「非常感谢您生下了我！」
[l]
[cm]
[cm]
记忆中的母亲微笑着。
[l]
[cm]
[font size="24:24"]
改变了过去的我也笑了。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0116.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我！要成为能为谁派上用场的、出色的大人！」
[l]
[cm]
[font size="30:30"]
[playse buf=0 storage="data11/ボイス/v_yuu0117.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「要像母亲大人一样每天都笑着活下去！」
[l]
[cm]
[playse buf=0 storage="data11/ボイス/v_yuu0118.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「来到这个世界我很幸福！」
[l]
[cm]
[cm]
[playse buf=0 storage="data1/ボイス/v_y090036.ogg"]
[font size=20 color=0xffffff]【声音】[resetfont][r]「谢谢你」
[l]
[cm]
[font size="24:24"]
不是对不起。
[l]
[stopbgm]
母亲第一次──
[l]
对我说了谢谢。
[l]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_bl.png"]
场景转换。
[l]
悲剧，大藏游星的一生。
[l]
最终章，最终幕。
[l]
『生还』
[l]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
[playse buf=0 storage="data1/ボイス/v_sta0064.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「少年、少年」
[l]
[cm]
[quake time=260 timemode=ms hmax=10 vmax=10]
[layopt layer=1 page=fore visible=false]
[playbgm storage="data1/音楽/bgm91.ogg"]
身体被粗鲁地摇晃着。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0065.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「快点起来吧。危机过去了，救兵到了」
[l]
[quake time=180 timemode=ms hmax=16 vmax=16]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
正如他所说的那样，从远处传来了巡逻车的警笛声。
[l]
好像已经是早晨了。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0119.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「非常抱歉……我失礼了……」
[l]
[cm]
我睁开了眼睛。
[l]
好像盖着浸染着母亲体香的夜色毛毯，不知不觉中就睡着了。
[l]
[cm]
虽然只是连十分钟都不到的短暂假寐，不可思议地醒来后感觉并不坏。
[l]
甚至有种摆脱了心魔一样的感觉。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0066.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「哎呀，从各种方面来说今晚都很令人愉快呢。你不这么觉得吗，少年？」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0120.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不觉得」
[l]
我就这么躺着，斩钉截铁地回答。
[l]
不过。
[l]
[cm]
[playse buf=0 storage="data11/ボイス/v_yuu0121.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不过……总觉得，这是有意义的一夜，可能也说不定」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0067.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「啊，是吗，那就够了」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
他把我的话盖过去，百无聊赖地打开手机。
[l]
[playse storage="data5/効果音/se649b.ogg" buf="1" loop="4"]
[playse buf=0 storage="data1/ボイス/v_sta0068.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「还是没有信号吗……哎呀哎呀，真想快点对把我叫到这种地方的损友衣远说句话，哪怕说一句抱怨的话也好」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0122.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
[l]
[cm]
原来如此，他好像并不是凶恶的强盗团伙的同伴，只不过是大藏家的客人而已。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0123.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「物以类聚」
[l]
我把脸埋进毛毯里，嘟哝着樱之国度的成语。
[l]
[playse storage="data5/効果音/se207.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_sta0069.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「说起来，你啊，还不起来吗？」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0124.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「如果您能允许的话。不好意思，在这里发生了各种各样的事，我很累了」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0070.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「啊啊，什么，你还想死吗？」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0125.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「…………」
[l]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=1 page=fore visible=false]
我闭上了眼睛，然后睁开。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0126.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不」
[l]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0127.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我想活下去」
[l]
[cm]
[playse buf=0 storage="data1/ボイス/v_sta0071.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「啊，是吗」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_sta0072.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「…………」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_sta0073.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「嗯，这不是很好嘛。想这样做、想变成这样的这种想法，当这种想法在你心中萌生的那一刻，它就不是别人的东西了。这正是被称为你的意志的东西哦，少年」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_sta0074.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「嘛、虽然『想活下去』这种东西要是称作梦想或者希望的话，稍微有点草率……从这里开始慢慢来吧」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
梦想或者希望。
[l]
居然拥有那种近乎妄想的东西，我也会有这么一天吗。
[l]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
[playse buf=0 storage="data1/ボイス/v_sta0075.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「少年现在已经踏出了第一步，无论什么事，虽然最初的一步都是步履沉重的，但是顺着这个势头，第二步第三步就不成问题啦」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data1/ボイス/v_sta0076.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「嘛，虽然如此，第五步会绊一跤，第十步还会骨折呢」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
真是个会幸灾乐祸地说些不吉利话的人。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0077.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「那么，喝一点没关系吧？」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
我抬头看着地下室的屋顶。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0078.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「那么少年，你先来吧。我也要向着我的梦想和希望，在那没有终点的漫漫长路上踏出几百步了」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
他擅自拿了一瓶瓶装红酒，朝通往地面的楼梯走去。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0128.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「那个」
[l]
[cm]
我站了起来。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0129.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「非常感谢您，Monsieur·史丹利」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0079.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「喂喂，我们不是共度了一夜的同伴嘛，为了加深友谊就叫我让吧。那么，年轻的朋友，你的名字是？」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0130.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「游星。大藏游星」
[l]
[cm]
虽然哥哥可能会觉得不太合适，但我还是说出了那个名字。因为想说就说了，这是我的意志。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0080.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「原来如此，是这样啊」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse storage="data5/効果音/se206.ogg" buf="1"]
让打了个响指。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0081.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「那么，对那个总板着脸的哥哥保密，作为与我的新友人相遇的纪念，送你一个礼物吧。游星，那里有张便条吧」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
在工作用的办公桌上，有一张随随便便折起来的办公用纸。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0082.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「别看我这样，其实还是相当有文采的呢。不过很遗憾，现代文坛还不能理解我深邃的思想」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0131.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「什么啊，这是」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0083.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「什么呢……刚才你在想内容对吧？这是你的遗书哦」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0132.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我的？」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0084.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「啊啊，游星之前想的好像是一些无聊的文句，所以我就替你写出来了。要一直好好保管到你变成老爷爷死掉的那天哦。再见啦」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
伴随着楼梯上响起的金属声，让走出了地下室。
[l]
[cm]
[playse storage="data5/効果音/se713.ogg" buf="1" vol="200"]
四周安静下来，突然觉得有些寂寞。
[l]
然后，这种名为寂寞、一度死去的感情，现在被我饶有兴致地感受着。
[l]
是因为我死过一次，脱胎换骨了吗。
[l]
[cm]
[playse storage="data5/効果音/se713.ogg" buf="1" vol="0" time="5000"]
有所改变真的好吗。
[l]
不，我想要改变。
[l]
这是我的意志。
[l]
我一边强烈地祈愿着，一边打开了那份遗书。
[l]
[cm]
在遥远未来的某一天，终尽天年的我，要传达给留下来的重要之人的最后一句话。
[l]
生于鸟笼之中的我，冒冒失失地度过乱七八糟的一生，在筋疲力尽的终点所说出的最后的话。
[l]
[playse storage="data5/効果音/se654.ogg" buf="1" vol="200"]
『啊啊真愉快呢！』
[l]
[cm]
[font size="36:36"]
[playbgm storage="data1/音楽/bgm90.ogg"]
[cm]
只有一句以龙飞凤舞的笔迹写下的话。
[l]
[cm]
[font size="24:24"]
现在，我一生的基调，就这样被突然邂逅的年长友人定下来了。
[l]
为了不让遗书蒙羞，我想我不得不愉快地生活下去了。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0133.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「让！」
[l]
[cm]
[font size="36:36"]
[playse storage="data5/効果音/se714.ogg" buf="1" vol="200"]
[cm]
我追在他后面，快步踏上了台阶。
[l]
[cm]
[font size="24:24"]
为什么呢，道谢的话已经说过了。
[l]
[stopse buf="1"]
这样啊，我想起来了。
[l]
这就是在与朋友分别时会感觉到的，名为依依不舍的感情。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0085.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「呀，又见面了呢游星」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_05.png"]
让站在楼梯的最上层。
[l]
简直就像在等着我追上来──
[l]
不——不是这样。
[l]
[cm]
[stopbgm]
[playse storage="data5/効果音/se134.ogg" buf="1"]
[playse buf=0 storage="data1/ボイス/v_aeo0018.ogg"]
[font size=20 color=0xffffff]【大藏衣远】[resetfont][r]「哼……好久不见了，母狗的儿子」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
[layopt layer=2 page=fore left=940 top=0]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[playbgm storage="data1/音楽/bgm05.ogg" vol="100"]
将与他会合的人，来到了这里。
[l]
[playse buf=0 storage="data1/ボイス/v_sta0086.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「游星，据我所知，从今以后，你将走上某条道路」
[l]
[cm]
[msgshow]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_01.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0134.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
[l]
[playse buf=0 storage="data1/ボイス/v_sta0087.ogg"]
[font size=20 color=0xffffff]【史丹利】[resetfont][r]「这条道路漫长而艰险，却风光旖旎，而且我也在那条路的前方。如果你将这条路作为自己毕生的选择，虽然可能比较远，不过总有一天会来到我所在的地方吧。到那时就用这瓶酒干杯吧」
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
[playse buf=0 storage="data1/ボイス/v_aeo0019.ogg"]
[font size=20 color=0xffffff]【大藏衣远】[resetfont][r]「闭嘴，史丹利」
[l]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_09.png"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/大蔵衣遠/aeo_m_0_0_06.png"]
[layopt layer=1 page=fore left=390 top=0]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_m_0_0_09.png"]
[layopt layer=2 page=fore left=890 top=0]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/大蔵衣遠/aeo_m_0_0_06.png"]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/大蔵衣遠/aeo_m_0_0_06.png"]
[layopt layer=2 page=fore left=640 top=0]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/大蔵衣遠/aeo_m_0_0_06.png"]
然后哥哥站到了我与让中间。
[l]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="dpng_fixed/data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
[playse buf=0 storage="data1/ボイス/v_aeo0020.ogg"]
[font size=20 color=0xffffff]【大藏衣远】[resetfont][r]「搞成这幅有损大藏家名声的邋遢样子，你这家伙在做什么」
[l]
[cm]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/大蔵衣遠/aeo_m_0_0_01.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0135.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是，我觉得自己有些脱胎换骨了」
[l]
我将本质答了出来。
[l]
[playse buf=0 storage="data11/ボイス/v_yuu0136.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「欢迎来到博纳，哥哥大人。您到这里来有何贵干呢，是工作呢，还是观光呢」
[l]
[cm]
[playse buf=0 storage="data1/ボイス/v_aeo0021.ogg"]
[font size=20 color=0xffffff]【大藏衣远】[resetfont][r]「来把你这家伙从母亲手中夺走」
[l]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/大蔵衣遠/aeo_m_0_0_03.png"]
[playse buf=0 storage="data11/ボイス/v_yuu0137.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「哈……？」
[l]
[cm]
[playse buf=0 storage="data1/ボイス/v_aeo0022.ogg"]
[font size=20 color=0xffffff]【大藏衣远】[resetfont][r]「立刻准备出发，母狗的儿子。我大藏衣远，要考验你的才能。目的地是……吾等的祖国，日本！」
[l]
[cm]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="dpng_fixed/data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[playse storage="data5/効果音/se207.ogg" buf="1"]
[playse buf=0 storage="data11/ボイス/v_yuu0138.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「日、日本……？我吗……？诶……？」
[l]
[cm]
[playse buf=0 storage="data11/ボイス/v_yuu0139.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？诶诶！诶诶诶诶诶！？」
[l]
[cm]
[cm]
[font size="30:30"]
[playse buf=0 storage="data11/ボイス/v_yuu0140.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶诶诶诶诶诶诶诶诶诶诶诶诶诶诶──！？」
[l]
[cm]
[font size="36:36"]
[msgshow]
[quake time=260 timemode=ms hmax=10 vmax=10]
我的──
[l]
[cm]
[stopbgm]
我的一段新人生，就以有点反应过激的方式开始了。
[l]
场景转换。
[l]
[cm]
[cm]
[layopt layer=base page=fore visible=false]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[stopse buf="1"]
朋友们，鼓掌吧，悲剧结束了。
[l]
[cm]
[layopt layer=13 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/c02_01a.ks" target="*MAIN"]
