; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='Q.copy(Q, "sys", "\\n2,0,"主从契约结束的证明"")']
[eval exp='Q.copy(Q, "sys", "\\n2,1,"12月下旬"")']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/l12_05a.ks" target="*MAIN"]
[endif]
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
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore left=640 top=360]
[image layer=12 page=fore storage="data2/画像/ev/lun19d.png" opacity=$FF]
[layopt layer=13 page=fore visible=false]
[quake time=180 timemode=ms hmax=16 vmax=16]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[playbgm storage="data1/音楽/bgm42.ogg" vol="100" loop="true" time="800" pan="50" voltype="bgm"]
[stopse buf="2"]
[endif]
[eval exp="0"]
[qlie tag="savefilter" arg="1"]
自己再辛苦也就这一次而已，而露娜大人为了这件事已经两眼放光，我把她的期待作为优先事项……！
[p page="自己再辛苦也就这一次而已，而"]
[facehide]
[playse buf=0 storage="data11/ボイス/v_asa3482.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露……露娜大人！」我下定决心，开始说话。
[p page="【小仓朝日】「露……露娜大人"]
[playse buf=0 storage="data1/ボイス/v_lun6351.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么了？我打算继续这样让你舒服」
[p page="【樱小路露娜】「怎么了？我打"]
[playse buf=0 storage="data11/ボイス/v_asa3483.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那样虽然也很不错，但是难得露娜大人如此期待……那个」
[p page="【小仓朝日】「那、那样虽然也"]
[playse buf=0 storage="data1/ボイス/v_lun6352.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
[p page="【樱小路露娜】「嗯？」"]
[playse buf=0 storage="data11/ボイス/v_asa3484.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这样下去，体力就会耗尽……初体验就无法进行了」
[p page="【小仓朝日】「这样下去，体力"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「…………」
[p page="【樱小路露娜】「…………」"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19c.png"]
[cm]
露娜大人突然停止手上动作，另一只手的手指也从我的后面拔出。
[p page="露娜大人突然停止手上动作，另"]
[playse buf=0 storage="data1/ボイス/v_lun6353.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你、该不会真的讨厌这样吧」
[p page="【樱小路露娜】「你、该不会真"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19d.png"]
[playse buf=0 storage="data11/ボイス/v_asa3485.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「什么？」
[p page="【小仓朝日】「什么？」"]
[playse buf=0 storage="data1/ボイス/v_lun6354.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不会真的讨厌吧。如果你什么都不说，也能顺利进行下去」
[p page="【樱小路露娜】「不会真的讨厌"]
[playse buf=0 storage="data11/ボイス/v_asa3486.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是……说实话，我很害怕，也讨厌疼痛。如果是其他人，我肯定忍受不住」
[p page="【小仓朝日】「是……说实话，"]
[playse buf=0 storage="data11/ボイス/v_asa3487.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是对于露娜大人……因为我从心里爱慕着露娜大人，如果您想独占我，就算把一切都奉献出来也没关系」
[p page="【小仓朝日】「但是对于露娜大"]
[playse buf=0 storage="data11/ボイス/v_asa3488.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「虽然很害羞，但是女性的初体验一定也是这种心情吧，当然我想露娜大人上次也是如此」
[p page="【小仓朝日】「虽然很害羞，但"]
[playse buf=0 storage="data11/ボイス/v_asa3489.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「既然如此，请让我尽自己所能吧……」
[p page="【小仓朝日】「既然如此，请让"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「…………」露娜大人无言地抱住我的下半身，向我传来温热的气息。
[p page="【樱小路露娜】「…………」露"]
[playse buf=0 storage="data1/ボイス/v_lun6355.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你真的很喜欢我啊……」
[p page="【樱小路露娜】「你真的很喜欢"]
[playse buf=0 storage="data11/ボイス/v_asa3490.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是的，平时会让人想要逃跑的事情我也可以忍耐」
[p page="【小仓朝日】「是的，平时会让"]
[playse buf=0 storage="data1/ボイス/v_lun6356.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「谢谢，我很高兴。为了不浪费你的真情告白，现在就夺走你的全部」露娜大人拿出一个纸袋，指示我仰面躺下。
[p page="【樱小路露娜】「谢谢，我很高"]
[cm]
[layopt layer=12 page=fore visible=false]
我一边望着天花板一边想，她会从哪里下手呢。
[p page="我一边望着天花板一边想，她会"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun20a.png"]
[playse buf=0 storage="data1/ボイス/v_lun6357.ogg"]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么开始吧」露娜大人就像开始手术一样的语气。被她命令摆出这种姿势，我现在很想去死。在喜欢的人面前，没有比这更屈辱的姿势了。但是告诉自己「变成露娜大人的东西」之后 ，心情不可思议地平静下来。她的手上拿着一个不得了的东西，那个将要进入我的身体吧。
[p page="【樱小路露娜】「那么开始吧」"]
[playse buf=0 storage="data11/ボイス/v_asa3491.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我只有一个疑问，那个是从哪儿弄到的？」
[p page="【小仓朝日】「我只有一个疑问"]
[playse buf=0 storage="data1/ボイス/v_lun6358.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「要说哪里……就是专卖店。我去买的，戴着假发、帽子和墨镜」
[p page="【樱小路露娜】「要说哪里……"]
[playse buf=0 storage="data11/ボイス/v_asa3492.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人亲自！？」
[p page="【小仓朝日】「露娜大人亲自！"]
[font size="36:36"]
[quake time=260 timemode=ms hmax=10 vmax=10]
[playse storage="data5/効果音/se810.ogg" buf="1"]
[cm]
我明明处于这种姿势，仍然不停地摇头。这是为了让露娜大人看到「那是不行的」的意思。
[p page="我明明处于这种姿势，仍然不停"]
[font size="24:24"]
[playse storage="data5/効果音/se221.ogg" buf="2"]
[playse buf=0 storage="data11/ボイス/v_asa3493.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不行……樱小路露娜大人竟然去那种店……」
[p page="【小仓朝日】「不行……樱小路"]
[playse buf=0 storage="data1/ボイス/v_lun6359.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你总是说这种话呢。嘛，把我神圣化也可以，心情不错。但是对于你的初体验，这个是必不可少的」
[p page="【樱小路露娜】「你总是说这种"]
[playse buf=0 storage="data1/ボイス/v_lun6360.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「邮购会被八千代发现吧。另外为了不让你受苦，也需要一定的知识」
[p page="【樱小路露娜】「邮购会被八千"]
[playse buf=0 storage="data11/ボイス/v_asa3494.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那您可以吩咐我啊，我自己去买来」
[p page="【小仓朝日】「那您可以吩咐我"]
[stopse buf="1"]
[stopse buf="2"]
[playse buf=0 storage="data1/ボイス/v_lun6361.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不……那就太可怜了吧。比起让囚犯自掘坟墓，更像是命令死囚制作让自己最痛苦的处刑道具一样」
[p page="【樱小路露娜】「不……那就太"]
[playse buf=0 storage="data1/ボイス/v_lun6362.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「唯一抱歉的是，这是把你当成女性的时候买的」
[p page="【樱小路露娜】「唯一抱歉的是"]
[playse buf=0 storage="data1/ボイス/v_lun6363.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以有点大，前用和后用的好像是明确分开卖的。后用的本来打算有机会再买，所以还没有买到。可能稍微有点紧，希望你原谅」
[p page="【樱小路露娜】「所以有点大，"]
[playse buf=0 storage="data11/ボイス/v_asa3495.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的……为了露娜大人」
[p page="【小仓朝日】「好的……为了露"]
[playse buf=0 storage="data1/ボイス/v_lun6364.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「另外有个无理的要求，可能的话希望你在开始阶段发出可爱的声音。太痛苦的话，果然还是无法继续下去」露娜大人向我后面的小穴滴入粘稠的液体，那是润滑剂。
[p page="【樱小路露娜】「另外有个无理"]
[playse buf=0 storage="data11/ボイス/v_asa3496.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……」
[p page="【小仓朝日】「啊……」"]
[playse buf=0 storage="data1/ボイス/v_lun6365.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「果然很害怕吗？」
[p page="【樱小路露娜】「果然很害怕吗"]
[playse buf=0 storage="data11/ボイス/v_asa3497.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「恐惧是必然伴随的，我已经做好觉悟了。另外……如果露娜大人能够温柔一些，无论什么我都可以忍耐」
[p page="【小仓朝日】「恐惧是必然伴随"]
[playse buf=0 storage="data1/ボイス/v_lun6366.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我爱你。不管未来如何，现在我的心情是千真万确的」露娜大人的手指插入我的体内，温柔地左右活动，将入口扩大。
[p page="【樱小路露娜】「我爱你。不管"]
[playse buf=0 storage="data11/ボイス/v_asa3498.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个，露娜大人。展会的前一天，您到我的房间来迎接我。对我来说，那个光景是作为恋人的最好回忆」
[p page="【小仓朝日】「那个，露娜大人"]
[playse buf=0 storage="data1/ボイス/v_lun6367.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那是我和你的初吻，为了忍住眼泪就已经倾尽全力了」露娜大人亲了一下手中的东西，用舌头充分地舔拭，沾满自己的唾液。大概是为了表示「这是自己身体的一部分」的意思吧。
[p page="【樱小路露娜】「那是我和你的"]
[playse buf=0 storage="data11/ボイス/v_asa3499.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「在展会上获胜的时候当然也很感动，但是那不同于我们两个之间的秘密回忆，那个」
[p page="【小仓朝日】「在展会上获胜的"]
[playse buf=0 storage="data1/ボイス/v_lun6368.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日」露娜大人把那个东西紧贴着我的入口。
[p page="【樱小路露娜】「朝日」露娜大"]
[playse buf=0 storage="data1/ボイス/v_lun6369.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「再说一遍，我爱你」我的恋人和主人非常温柔地笑了。那是温柔地、异常淫靡的微笑。
[p page="【樱小路露娜】「再说一遍，我"]
[playse buf=0 storage="data11/ボイス/v_asa3500.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我、我也对露娜大人――」
[p page="【小仓朝日】「我、我也对露娜"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun20b.png"]
[playse buf=0 storage="data11/ボイス/v_asa3501.ogg"]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊————！」故意没有发出伴随着痛苦的哀嚎，因为露娜大人说过「可爱的声音比较好」。
[p page="【小仓朝日】「啊————！」"]
[playse buf=0 storage="data11/ボイス/v_asa3502.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……哈……啊……露娜大人……」
[p page="【小仓朝日】「哈……哈……啊"]
[playse buf=0 storage="data1/ボイス/v_lun6370.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「比想象的更容易进入。恭喜你，前端已经进去了」露娜大人用手掌托住那个东西的底部，用力往里推。或许是因为事前准备比较好，刚才觉得那么大的东西，比我想象的更轻松地进去了。
[p page="【樱小路露娜】「比想象的更容"]
[playse buf=0 storage="data1/ボイス/v_lun6371.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日好可爱。那么，再稍微忍耐一下」露娜大人继续往里推送。虽然有点痛，但也并非无法忍受。或者说和初体验时出血的露娜大人相比……这个已经很好受了吧。
[p page="【樱小路露娜】「朝日好可爱。"]
[playse buf=0 storage="data1/ボイス/v_lun6372.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「很好，初体验完成」听到露娜大人的声音之后，我总算抬起脸观看，那么大的东西竟然完全放进去了。
[p page="【樱小路露娜】「很好，初体验"]
[playse buf=0 storage="data11/ボイス/v_asa3503.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「完、完成了呢……很高兴。这样一来，全部都被夺走了，名副其实地成为露娜大人的所有物了呢」
[p page="【小仓朝日】「完、完成了呢…"]
[playse buf=0 storage="data1/ボイス/v_lun6373.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这样好吗，自己承认那种事情」
[p page="【樱小路露娜】「这样好吗，自"]
[playse buf=0 storage="data11/ボイス/v_asa3504.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是的，没有什么后悔的，纯粹爱意满满」
[p page="【小仓朝日】「是的，没有什么"]
[playse buf=0 storage="data1/ボイス/v_lun6374.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「可爱的家伙……没事吧？疼吗？」
[p page="【樱小路露娜】「可爱的家伙…"]
[playse buf=0 storage="data11/ボイス/v_asa3505.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没事，虽然有压迫感，并不是很疼，和露娜大人连为一体让我很开心」这句话让她感到高兴吗，露娜大人轻抚我的身体。
[p page="【小仓朝日】「没事，虽然有压"]
[playse buf=0 storage="data1/ボイス/v_lun6375a.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……怎么回事，这种类似征服感和支配感的压倒性的独占欲……一想到这样朝日的身体和心就完全变成自己的东西，太恍惚了，好像要羽化升天一样」
[p page="【樱小路露娜】「啊……怎么回"]
[playse buf=0 storage="data1/ボイス/v_lun6376.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「咳，现在这种时候，衣服的灵感不断涌出又消失真是可恶……！这是我的人生中最大级的想象力解放。但是不可能在这里结束，还不能去工作室……！」露娜大人在插入我的状态下，又握住了我的重要的东西。虽然已经完全萎了，但是被露娜大人握住以后又取回了几分硬度。
[p page="【樱小路露娜】「咳，现在这种"]
[playse buf=0 storage="data11/ボイス/v_asa3506.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人，露娜大人的设计就连哥哥也称之为宝，如果有灵感浮现出来的话，就这样放着我去画设计图也可以……」
[p page="【小仓朝日】「露娜大人，露娜"]
[playse buf=0 storage="data1/ボイス/v_lun6377.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「对于现在的我来说，你比流传后世的设计更重要」露娜大人又开始摩擦我的身体。
[p page="【樱小路露娜】「对于现在的我"]
[playse buf=0 storage="data11/ボイス/v_asa3507.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，嗯……怎么能这样，露娜大人竟然说、比服装更重要的东西……什么的……嗯！」
[p page="【小仓朝日】「哈，嗯……怎么"]
[playse buf=0 storage="data1/ボイス/v_lun6378.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「现在而已。爱战胜了设计。话说回来，你好可爱啊」
[p page="【樱小路露娜】「现在而已。爱"]
[playse buf=0 storage="data11/ボイス/v_asa3508.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，啊，呜呜……嗯，哈，啊，啊……」此前的调教已经准备充分，再加上露娜大人手的运动比预想的更加刺激，我的身体很快又昂扬起来。
[p page="【小仓朝日】「哈，啊，呜呜…"]
[playse buf=0 storage="data1/ボイス/v_lun6379.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你是为了我而有意识地发出声音的吧？看来你已经熟知怎样取悦我了呢」发声的方式模仿了露娜大人初体验时候的叫声，这个是不能说的……如果不是有意而为，我根本不可能发出那种声音。
[p page="【樱小路露娜】「你是为了我而"]
[playse buf=0 storage="data11/ボイス/v_asa3509.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是的……今后我也想一直待在您的身边……！」
[p page="【小仓朝日】「是、是的……今"]
[playse buf=0 storage="data11/ボイス/v_asa3510.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……我想作为露、露娜大人的搭档，作为一个版型师前进……嗯嗯！我不想被您抛弃……哈……！」
[p page="【小仓朝日】「哈……我想作为"]
[playse buf=0 storage="data1/ボイス/v_lun6380.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我不会抛弃你的，无论发生什么」
[p page="【樱小路露娜】「我不会抛弃你"]
[playse buf=0 storage="data11/ボイス/v_asa3511.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「因为露娜大人是天才……啊……可能会找到比我更优秀的版型师……但是，我会磨练自己的技术，也会用身体为您尽忠……」
[p page="【小仓朝日】「因为露娜大人是"]
[playse buf=0 storage="data11/ボイス/v_asa3512.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「恳请、永远爱我……啊！啊——！」露娜大人的手终于进入高速运动状态，我也已经不能再忍耐了。
[p page="【小仓朝日】「恳请、永远爱我"]
[playse buf=0 storage="data11/ボイス/v_asa3513.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人……哈，啊，呼……」
[p page="【小仓朝日】「露、露娜大人…"]
[playse buf=0 storage="data1/ボイス/v_lun6381.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？怎么了？」
[p page="【樱小路露娜】「嗯？怎么了？"]
[playse buf=0 storage="data11/ボイス/v_asa3514.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那个，保持这个姿势也没关系……但是，那个，这个角度……嗯！」
[p page="【小仓朝日】「那、那个，保持"]
[playse buf=0 storage="data1/ボイス/v_lun6382.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，会射到脸上呢」
[p page="【樱小路露娜】「嗯，会射到脸"]
[playse buf=0 storage="data11/ボイス/v_asa3515.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
[p page="【小仓朝日】「…………」"]
[playse storage="data5/効果音/se134.ogg" buf="1"]
[cm]
明白了她从一开始就是这种打算，我只好把身体交给露娜大人的手。
[p page="明白了她从一开始就是这种打算"]
[playse buf=0 storage="data11/ボイス/v_asa3516.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，啊，啊……呜，呜，哈，哈……」呜……明明是这种状态却感觉很爽。我终于感觉到自己的心和身体都被开发，变成了露娜大人的所有物。
[p page="【小仓朝日】「哈，啊，啊……"]
[playse buf=0 storage="data11/ボイス/v_asa3517.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，啊，啊……！呜……呀，啊，啊——！」不如干脆……希望以后也任由露娜大人随心所欲地处置，我甚至这样想……
[p page="【小仓朝日】「哈，啊，啊……"]
[playse buf=0 storage="data11/ボイス/v_asa3518.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，啊……露娜大人，啊，啊……把持不住了……！」
[p page="【小仓朝日】「啊，啊……露娜"]
[playse buf=0 storage="data1/ボイス/v_lun6383.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「足够了，这样都能忍住，我已经完全接受了你的爱」
[p page="【樱小路露娜】「足够了，这样"]
[stopse buf="1"]
[cm]
露娜大人把我的身体吻了一下。另外不知道为什么，她又把插进去的东西往外拔。
[p page="露娜大人把我的身体吻了一下。"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data11/ボイス/v_asa3519.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈，啊……呜，啊，哈……已经……！」
[p page="【小仓朝日】「哈，哈，啊……"]
[playse buf=0 storage="data1/ボイス/v_lun6384.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，这是今天最后的命令」
[p page="【樱小路露娜】「朝日，这是今"]
[playse buf=0 storage="data11/ボイス/v_asa3520.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好、好的……」
[p page="【小仓朝日】「好、好的……」"]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[cm]
停止的瞬间，露娜大人一边握住我的前端，一边用力把一度拔出的东西插进最大深度。
[p page="停止的瞬间，露娜大人一边握住"]
[playse buf=0 storage="data1/ボイス/v_lun6385.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「去吧」
[p page="【樱小路露娜】「去吧」"]
[cm]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[layopt layer=15 page=fore visible=true]
[image layer=15 page=fore storage="flash.png"]
[wait time=70 canskip=false]
[freeimage layer=15 page=fore]
[playse buf=0 storage="data11/ボイス/v_asa3521.ogg"]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊——！啊，啊！啊————！」
[p page="【小仓朝日】「啊——！啊，啊"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun20c.png"]
[cm]
尽管今天已经射过一次，我再次喷发了，污秽物几乎到达自己的脸上。姑且把脸背了过去，至少躲开了正面冲击，仅仅是侧面被射到而已，但是自己被自己弄脏的事实并没有变。
[p page="尽管今天已经射过一次，我再次"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun20d.png"]
[playse buf=0 storage="data11/ボイス/v_asa3522.ogg"]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……哈，哈……露娜大人……」
[p page="【小仓朝日】「哈……哈，哈…"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「…………」
[p page="【樱小路露娜】「…………」"]
[playse buf=0 storage="data11/ボイス/v_asa3523.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人，虽然有点痛苦，但因为是露娜大人做的，所以我感觉很爽……露娜大人？」
[p page="【小仓朝日】「露娜大人，虽然"]
[playse buf=0 storage="data1/ボイス/v_lun6386.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不……」
[p page="【樱小路露娜】「不……」"]
[playse buf=0 storage="data11/ボイス/v_asa3524.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没事吧？怎么了？」
[p page="【小仓朝日】「没事吧？怎么了"]
[playse buf=0 storage="data1/ボイス/v_lun6387.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我掌握到了大宇宙的真理」
[p page="【樱小路露娜】「我掌握到了大"]
[playse buf=0 storage="data11/ボイス/v_asa3525.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
[p page="【小仓朝日】「哈？」"]
[playse buf=0 storage="data1/ボイス/v_lun6388.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「最后一瞬间朝日的表情太可爱了，我的脑子里窥见了众神也必须眷顾的衣服构想」
[p page="【樱小路露娜】「最后一瞬间朝"]
[playse buf=0 storage="data11/ボイス/v_asa3526.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
[p page="【小仓朝日】「…………」"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[cm]
我的主人已经坏掉了。
[p page="我的主人已经坏掉了。"]
[playse buf=0 storage="data1/ボイス/v_lun6389.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「然而那就像闪光一样，真的只有一刹那的闪耀就消失了。要看见相同的东西就必须再次夺走朝日的初体验，但是那已经不可能了」
[p page="【樱小路露娜】「然而那就像闪"]
[playse buf=0 storage="data1/ボイス/v_lun6390.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这种事情还是第一次。我真是非常喜欢朝日呢。没能把那个影像留在脑子里，我很不甘心」一般认为，坏掉的应该是遭受如此待遇的我才对。
[p page="【樱小路露娜】「这种事情还是"]
[stopse buf="1"]
[playse buf=0 storage="data1/ボイス/v_lun6391.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「算了……迟早还会看见别的影像的」
[p page="【樱小路露娜】「算了……迟早"]
[playse buf=0 storage="data1/ボイス/v_lun6392a.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以，当你露出最好的表情时，异想天开的创意就会降临于我。以后就拜托你了」
[p page="【樱小路露娜】「所以，当你露"]
[playse buf=0 storage="data11/ボイス/v_asa3527.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，那个……可以的话，就今天这一次」
[p page="【小仓朝日】「不，那个……可"]
[playse buf=0 storage="data1/ボイス/v_lun6393.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，今后还会再做的，你知道我有多喜欢你吗」
[p page="【樱小路露娜】「不，今后还会"]
[playse buf=0 storage="data11/ボイス/v_asa3528.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」这个人真的很过分。以后只要被说了「喜欢」之后我就再也无法反抗了，不假思索地点头了。
[p page="【小仓朝日】「…………」这个"]
[playse buf=0 storage="data1/ボイス/v_lun6394.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵……莫非、我可能有点虐待倾向呢」到了这个时候您还在说什么呢，露娜大人……您是货真价实的虐待狂……不是有虐待「倾向」，而是把萨德侯爵丢弃在佐渡岛然后让其一个人回到新潟这种级别的虐待狂……请有点自觉……
[p page="【樱小路露娜】「呵……莫非、"]
[playse buf=0 storage="data1/ボイス/v_lun6395.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么接下来，保持这个样子也很可怜……我想和你一起去淋浴呢」
[p page="【樱小路露娜】「那么接下来，"]
[playse buf=0 storage="data11/ボイス/v_asa3529.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的……我也想」
[p page="【小仓朝日】「好的……我也想"]
[playse buf=0 storage="data1/ボイス/v_lun6396.ogg"]
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是毕竟也累了，姑且先睡一觉吧？有人来了也很麻烦，所以深夜再去浴室吧。暂时只能擦一擦脸，先忍耐一下……来，转向这边」
[p page="【樱小路露娜】「但是毕竟也累"]
[playse buf=0 storage="data11/ボイス/v_asa3530.ogg"]
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是，能得到您的亲手擦拭就已经足够了。非常感谢，温柔的露娜大人」
[p page="【小仓朝日】「是，能得到您的"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg07c.png"]
[layopt layer=12 page=fore visible=false]
[qlie tag="savefilter" arg="0"]
露娜大人抬起我的脸，轻轻地吻了一下，明明脸还脏着。她说「我不觉得你的脸脏」，我很幸福。但是，之后会马上变回游星吗，我非常不安……太羞耻了，没脸见人……
[p page="露娜大人抬起我的脸，轻轻地吻"]
[cm]
[stopbgm]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[layopt layer=13 page=fore visible=false]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/l12_05a.ks" target="*MAIN"]
