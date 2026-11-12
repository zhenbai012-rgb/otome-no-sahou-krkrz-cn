; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"如今最想见到的人\"|\"12月下旬\""]
[eval exp='global.SceneName = "如今最想见到的人"']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/l12_03b.ks" target="*MAIN"]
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
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_bl.png"]
前略。
[p page="前略。"]
[playbgm storage="data1/音楽/bgm34.ogg"]
[cm]
十二月也接近尾声了，英国已经下雪了吧。大概一个月没有外出，听说这边也很冷的样子。虽然没有下雪，围巾、手套之类的防寒用品也是必不可少的。想起曾几何时两个人互相依偎取暖的日子，我很担心我不在身边，您有没有被冻坏。现在您在一个人发抖吗？我想见您，有很多很多话想对您说。我怀揣着泫然的爱情，叱咤着自己无限激情，想要把好多好多事情全都告诉您。我想再次见到您，您现在也盼望着和我相见吗？您想回到和我一起度过的那些日子吗？…………
[p page="十二月也接近尾声了，英国已经"]
[stopbgm]
[cm]
骗人的。
[p page="骗人的。"]
[playbgm storage="data1/音楽/bgm40.ogg"]
[cm]
我撒了个大谎，对不起。可能无论道歉多少次都不够。我现在最想见到的人并不是您。我现在最想说话的人并不是您。因为和您相见的愿望已经无法实现了。假如能够实现的话，我无论舍弃什么也必须祈求与您再会。可是，并非如此。无论如何，我也想见到她。泫然的爱情，无限的激情，现在全都是为她奉献的感情。我想再次见到她，我想见她。如果她正在一个人发抖的话，我想立刻跑过去抱住她。回到过去什么的已经不再去想了。即使您会对我说出感谢的话语，即使可以回到和她离别的一个月前，我也不再想要回到过去了。所以我想立刻见到明天的她，我想见到她，告诉她我现在很幸福。您的笑容改变了我的世界。过去改变了，世界开始闪耀，我深切地感受到被您生下来的幸福。她的笑容再次改变了我的世界。明天改变了，未来光辉灿烂，我深切地感受到活着的幸福。她说过我是「不可或缺的」，彼此不可或缺真是一种美好的关系呢。您在我小的时候，对于我想要为谁做点什么的行为，说「这是非常好的事」。那个教诲一定没有错，因为想要为她效力的我现在感到非常幸福。所以我现在必须马上到她身边去。她虽然很坚强，但是还有点涉世未深，所以我必须支撑起她。万一她正在泄气、正在哭泣的话，我想立刻去做「好事」。我想见她，我现在很想立刻冲到她身边。
[p page="我撒了个大谎，对不起。可能无"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
我想马上见到露娜大人！妈妈，谢谢您！我很幸福！所以无需掩饰，说出我最大的愿望。我想见她。我想见露娜大人。我想和我最喜欢的人再次相见。我最喜欢你了，我爱你。请让我梦见两个人再次展望未来的日子。舞台是世界，梦还是大一点比较好吧？就算取笑我也无所谓，我也要尽情大笑。我想要在你身边、和你一边欢笑、一边做出很多衣服，这样生活下去。我喜欢你。我喜欢露娜大人……我爱你……
[p page="我想马上见到露娜大人！妈妈，"]
[playse buf=0 storage="data1/ボイス/v_lun4354.ogg"]
[cm]
[font size=20 color=0xffffff]【】[resetfont][r]「我也爱你」
[p page="【】「我也爱你」"]
[stopbgm]
[cm]
我也……爱你……爱你……
[p page="我也……爱你……爱你……"]
[cm]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/lun09a.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[playse buf=0 storage="data14/ボイス/v_yuu0538.ogg"]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜大人……？」
[p page="【大藏游星】「露娜大人……？"]
[playse buf=0 storage="data1/ボイス/v_lun4355.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你看，又见面了吧？」
[p page="【樱小路露娜】「你看，又见面"]
[playse buf=0 storage="data1/ボイス/v_lun4356.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我一直认为我们绝对还能再次相见。因为我们约好了嘛，我不会破坏和你之间的约定的」
[p page="【樱小路露娜】「我一直认为我"]
[playse buf=0 storage="data14/ボイス/v_yuu0539.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜大人……」我的头枕在某种柔软的东西上面，这是露娜大人的身体……？
[p page="【大藏游星】「露娜大人……」"]
[playse buf=0 storage="data1/ボイス/v_lun4357.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是你却破坏了一个约定。明明说了要保重身体，你怎么有点瘦了」露娜大人就像揶揄似地责备我。但是她的手非常温柔地抚摸着我的额头，真是舒服极了。
[p page="【樱小路露娜】「但是你却破坏"]
[playse buf=0 storage="data14/ボイス/v_yuu0540.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜大人……为什么在这里……」
[p page="【大藏游星】「露娜大人……为"]
[playse buf=0 storage="data1/ボイス/v_lun4358.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你不是说过在展会的前一天到这个房间来取衣服吗」
[p page="【樱小路露娜】「你不是说过在"]
[playse buf=0 storage="data14/ボイス/v_yuu0541.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「说过……但是，没想到露娜大人会亲自过来」
[p page="【大藏游星】「说过……但是，"]
[playse buf=0 storage="data1/ボイス/v_lun4359.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「除了我还能有谁来，而且你不是说了现在想马上见到我吗」
[p page="【樱小路露娜】「除了我还能有"]
[playse buf=0 storage="data14/ボイス/v_yuu0542.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我说了……梦话吗？」
[p page="【大藏游星】「我说了……梦话"]
[playse buf=0 storage="data1/ボイス/v_lun4360.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你说了，还用令人害羞的话倾诉爱情」被她听到了。从自己口中说出这些话已经很震惊了，此外还被她本人听到了，真是非常丢人。好像说了无数次「我爱你」什么的……我因为害羞而暂时不知道该说什么了。露娜大人低头看着这样的我，似乎很开心的样子。但是羞耻之心使我的意识变得清醒，想起了现实世界中残留的重要问题。
[p page="【樱小路露娜】「你说了，还用"]
[playse buf=0 storage="data14/ボイス/v_yuu0543.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「啊……」
[p page="【大藏游星】「啊……」"]
[playse buf=0 storage="data1/ボイス/v_lun4361.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么了？」
[p page="【樱小路露娜】「怎么了？」"]
[playse buf=0 storage="data14/ボイス/v_yuu0544.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「衣服……还没有完成。还剩下最后一项工作……我在途中睡着了……而且还是在缝到最中间的时候」千鸟缝的裙裾，因为选择了比暗缝更费工夫的千鸟缝，所以要让露娜大人等一会儿了。这不是一个小时就能完成的工作。
[p page="【大藏游星】「衣服……还没有"]
[playse buf=0 storage="data1/ボイス/v_lun4362.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「完成了」
[p page="【樱小路露娜】「完成了」"]
[playse buf=0 storage="data14/ボイス/v_yuu0545.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「诶？」
[p page="【大藏游星】「诶？」"]
[playse buf=0 storage="data1/ボイス/v_lun4363.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「已经完成了。你睡了大概三个小时，在此期间我把最后的裙裾完成了」三个小时？我竟然睡了那么久，露娜大人在此期间为了不吵醒我而一直用手缝？
[p page="【樱小路露娜】「已经完成了。"]
[playse buf=0 storage="data14/ボイス/v_yuu0546.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「竟然让露娜大人做那么费时费力的事……」
[p page="【大藏游星】「竟然让露娜大人"]
[playse buf=0 storage="data1/ボイス/v_lun4364.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你是想自己做吧？而且你还想自己把它做完不是吗」
[p page="【樱小路露娜】「你是想自己做"]
[playse buf=0 storage="data1/ボイス/v_lun4365a.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「如果使用暗缝，裙摆被鞋子踩到的时候有可能会拉开，考虑到这一点，宁可自己多费点事也要先考虑到我，所以才选择了更加困难的千鸟缝吧？」
[p page="【樱小路露娜】「如果使用暗缝"]
[playse buf=0 storage="data1/ボイス/v_lun4366.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「在这种状况下还为穿的人……为我着想，而不嫌麻烦对吧？」露娜大人的手放在我的脸颊上，大拇指的指尖抚摸我的唇边。
[p page="【樱小路露娜】「在这种状况下"]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/lun09b.png"]
[playse buf=0 storage="data1/ボイス/v_lun4367.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你还是一点都没变啊」
[p page="【樱小路露娜】「你还是一点都"]
[playse buf=0 storage="data1/ボイス/v_lun4368.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「为了我而绝不偷工减料，不知道妥协，不半途而废」
[p page="【樱小路露娜】「为了我而绝不"]
[playse buf=0 storage="data1/ボイス/v_lun4369.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「只要一看你做的衣服就明白了。真的一点让人怀疑的余地都没有，饱含对我的诚意和爱情」
[p page="【樱小路露娜】「只要一看你做"]
[playse buf=0 storage="data14/ボイス/v_yuu0547.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不，露娜大人才是……总是感谢我……需要着我」
[p page="【大藏游星】「不，露娜大人才"]
[playse buf=0 storage="data14/ボイス/v_yuu0548.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「虽然很想为您尽力，但是只要想起露娜大人高兴时的样子，再苦再累也值，结果却成了自私的行为」
[p page="【大藏游星】「虽然很想为您尽"]
[playse buf=0 storage="data14/ボイス/v_yuu0549.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「这不是诚意，请让我为了露娜大人……更加尽力吧」
[p page="【大藏游星】「这不是诚意，请"]
[playse buf=0 storage="data1/ボイス/v_lun4370.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你早晚会被自己的爱给击溃哦？」
[p page="【樱小路露娜】「你早晚会被自"]
[playse buf=0 storage="data14/ボイス/v_yuu0550.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「不要紧，因为露娜大人很擅长控制我」
[p page="【大藏游星】「不要紧，因为露"]
[playse buf=0 storage="data1/ボイス/v_lun4371.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「哼」脸颊被拧了一下。不过好像不是故意的，只是手上单纯地用了点力而已。
[p page="【樱小路露娜】「哼」脸颊被拧"]
[playse buf=0 storage="data1/ボイス/v_lun4372.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你真的很喜欢我啊」
[p page="【樱小路露娜】「你真的很喜欢"]
[playse buf=0 storage="data14/ボイス/v_yuu0551.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「是的，非常喜欢，我爱慕着您」
[p page="【大藏游星】「是的，非常喜欢"]
[playse buf=0 storage="data1/ボイス/v_lun4373.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也喜欢你」
[p page="【樱小路露娜】「我也喜欢你」"]
[playse buf=0 storage="data14/ボイス/v_yuu0552.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我爱您」
[p page="【大藏游星】「我爱您」"]
[playse buf=0 storage="data1/ボイス/v_lun4374.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也爱你」
[p page="【樱小路露娜】「我也爱你」"]
[playse buf=0 storage="data1/ボイス/v_lun4375.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「想死你了」
[p page="【樱小路露娜】「想死你了」"]
[playse buf=0 storage="data14/ボイス/v_yuu0553.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「我也是……仅仅一个月却好像分别了多年一样……」
[p page="【大藏游星】「我也是……仅仅"]
[playse buf=0 storage="data14/ボイス/v_yuu0554.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「明明知道还能再次相见……我一直不停地盼望着见到您……！」
[p page="【大藏游星】「明明知道还能再"]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/lun09c.png"]
[playse buf=0 storage="data1/ボイス/v_lun4376.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「谢谢……！」
[p page="【樱小路露娜】「谢谢……！」"]
[playse buf=0 storage="data14/ボイス/v_yuu0555.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜大人……！」我握住了她的手，她也回握了我的手。
[p page="【大藏游星】「露娜大人……！"]
[playse buf=0 storage="data14/ボイス/v_yuu0556.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「因为知道还能相见……所以想微笑着度过这段日子，但是在想见您的时候却听不到您的声音，内心十分痛苦……」
[p page="【大藏游星】「因为知道还能相"]
[playse buf=0 storage="data14/ボイス/v_yuu0557.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「见到您真是太幸福了……我喜欢您……！」
[p page="【大藏游星】「见到您真是太幸"]
[playse buf=0 storage="data1/ボイス/v_lun4377.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我也喜欢你……最喜欢你了……希望你一直待在我身边……！」
[p page="【樱小路露娜】「我也喜欢你…"]
[playse buf=0 storage="data1/ボイス/v_lun4378.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我爱你……因为我爱你……！」
[p page="【樱小路露娜】「我爱你……因"]
[playse buf=0 storage="data14/ボイス/v_yuu0558.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜大人……！」
[p page="【大藏游星】「露娜大人……！"]
[playse buf=0 storage="data1/ボイス/v_lun4379.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「现在……我不是你的主人，就这样爱我也可以……！」
[p page="【樱小路露娜】「现在……我不"]
[playse buf=0 storage="data14/ボイス/v_yuu0559.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜……」
[p page="【大藏游星】「露娜……」"]
[playse buf=0 storage="data14/ボイス/v_yuu0560.ogg"]
[cm]
[font size=20 color=0xffffff]【大藏游星】[resetfont][r]「露娜！」
[p page="【大藏游星】「露娜！」"]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="dpng_fixed/data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[playse storage="data5/効果音/se207.ogg" buf="1"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg32d.png"]
直呼其名使得爱意更加高涨，再也抑制不住，我们互相拥抱，用最大力气互相拥抱。无数次唇齿相接，互相渴望的心情将我们引向更深的行为。
[p page="直呼其名使得爱意更加高涨，再"]
[cm]
[stopbgm]
[stopse buf="1"]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/l12_03b.ks" target="*MAIN"]
