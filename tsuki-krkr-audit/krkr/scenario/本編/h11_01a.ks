; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"絶望からの再スタート\"|\"１１月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H11_01B.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[image layer=0 page=back storage="bg/月切り替わり画面_11月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg01k.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
謹慎の処分を受けてから、僕はほとんど部屋から出ることをせずに過ごした。僕が男性であることを知っているのは、瑞穂と北斗さん……そして、あの夜に同席していた人たちだけ。他のメイドさんには、僕のことは伏せられていた。僕が大蔵の人間だと知れば、見る目が変わってしまう……そう判断されて。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
僕は部屋にいるあいだも、女装は続けていた。食事をするときに、どうしても他のメイドさんと顔を合わせなければならないから。学園の授業については、僕は八千代さんのはからいで、風邪で休んでいることになってる……勉強の内容は、湊が僕に伝えてくれていた。
[p]
[voice storage="data11/ボイス/v_yuu0342.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「……やっぱり、良いな」
[p]
[layopt layer=7 page=fore visible=false]
僕は時折ルナ様のデザインのデータを呼び出して眺めたり、どう縫製するかを手持ちの布で練習したりしていた。……ルナ様の信頼を無くした僕が、仕事を任されるとは思えない。けれど湊は、僕のグループでの役目は変わっていないと教えてくれた。それよりも、何よりも……瑞穂の様子が、大きく変わりすぎて。発注した布が届いても、風合いを確かめることさえ出来ていないのが現状だった。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
そうして、二週間ほどが過ぎて……１１月の一週目が終わろうとしていたころのことだった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
メイドさんたちに呼ばれて昼食の席にやってくると……いつもと、まるで空気が違っていた。
[p]
[voice storage="data1/ボイス/v_y120020.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「朝日、謹慎処分もそろそろ退屈じゃない？　ルナ様も、いい加減許してくれたらいいのに」
[p]
[voice storage="data11/ボイス/v_yuu0343.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いえ……私は、それだけのことをしましたから。ご心配をかけて申し訳ありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_y130002.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「ううん、気にしないで……あっ、そういえば。さっき瑞穂お嬢様と北斗さんが屋敷に戻ってきたんだけど、聞いた？」
[p]
[voice storage="data1/ボイス/v_y120021.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「何かあったの？　最近瑞穂お嬢様も元気なかったし、家の方から何か言われたとか？」
[p]
[voice storage="data1/ボイス/v_y130003.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「それが……瑞穂お嬢様が、学園で倒れたんだって。最近食事がしっかり取れていなくて……貧血だったみたい」
[p]
[voice storage="data11/ボイス/v_yuu0344.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「っ……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
動揺を隠しきれずに顔に出す。瑞穂が倒れた……食事が出来てないなんて話も聞いてない。
[p]
[voice storage="data1/ボイス/v_y120022.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「見るからに痩せてしまわれて……朝日は何があったか知ってる？　仲が良かったじゃない、瑞穂様と」
[p]
[voice storage="data1/ボイス/v_y130004.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「これは、聞いていいものかと思ってたんだけれど……瑞穂様が体調を崩されているのは、朝日さんと仲違いをしたからだったりしないかしら」
[p]
[voice storage="data11/ボイス/v_yuu0345.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……申し訳ありません、私からは何も……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_y130005.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「そうなの……朝日さん、今からでもいいからお見舞いしてさしあげたら？」
[p]
[voice storage="data1/ボイス/v_y120023.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「それはダメよ、謹慎中は他のお嬢様の部屋に出入りしてはいけないことになっているから」そう……彼女の言うとおり。瑞穂が倒れたと聞いても、僕は会いに行くことすら許されていなかった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg06a.png"]
会うことは出来ないと分かっていても、僕はまっすぐ部屋に戻る気になれなかった。２階に上がり、瑞穂の部屋の方向を見た時。扉の前に立っていた北斗さんが、こちらを見た。
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[stopbgm]
[voice storage="data1/ボイス/v_hok0209.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
初めは、肌に感じられるくらいの敵意を感じた。瑞穂を誰より大事に思ってる彼女が、僕に対してどんな感情を持っているかは分かっていた。けれど北斗さんは、一度目を逸らして視線を切ったあと、僕のほうに向かって歩いてくる。
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data1/ボイス/v_hok0210.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……君の顔を見たら、もう少し自分が怒るのかもしれないと思ってた。けれど、やっぱり違ったよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
北斗さんはそう言って苦笑する。僕は彼女の心情がわからず、ただ見ていることしかできない。
[p]
[voice storage="data1/ボイス/v_hok0211.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「少し話がしたい。瑞穂お嬢様は一人にして欲しいとおっしゃっているから……私も、ここには居られないんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0346.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……わかりました。外までご一緒します」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg02f.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
冬の近づいた庭園は、少し物寂しく感じる。しばらく北斗さんは遠くの空を見ていたけれど、不意に振り返ってこちらを見やった。
[p]
[voice storage="data1/ボイス/v_hok0212.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……謹慎している間、瑞穂お嬢様がどうしていたか。本当は言うべきではないのだろうけど……」
[p]
[voice storage="data1/ボイス/v_hok0213.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「私は、今ばかりは……忠義よりも自分の心に従おうと思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu0347.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「瑞穂様は、どんなふうに過ごされていたんですか……？」
[p]
[voice storage="data1/ボイス/v_hok0214.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「まず……目に見えて、食事を摂る量が少なくなった。学院の授業は、気丈に受けていたのだけど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_06.png"]
[voice storage="data1/ボイス/v_hok0215.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「数日前から体調を崩して、不調を皆には隠していた。けれど、今日は皆の目につくところで倒れてしまったんだ」
[p]
[voice storage="data1/ボイス/v_hok0216.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「救急車を呼んで、病院で点滴をしてから屋敷に戻ってきた。お嬢様は大丈夫だと言うけれど……私の目には、あまりに痛々しいお姿だ」僕はそれほどまで大きな傷を、瑞穂の心に残してしまった。いつも元気だった彼女が、そこまで変わってしまうなんて……。
[p]
[voice storage="data1/ボイス/v_hok0217.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……瑞穂様は、最も必要としていた大切な人を失ってしまった。その空白は、代わりのものでは埋まらない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_02.png"]
[voice storage="data1/ボイス/v_hok0218.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「君にこういうのは酷だと思うけど、言うよ。瑞穂様をここまで追い詰めたのは、大蔵遊星……あなただ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
僕の本当の名前を呼んで、北斗さんは冷たく僕を眇める。けれどそれも、それほど長くは続かなかった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data1/ボイス/v_hok0219.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「私は……君のことを分かっていたのに、見てみぬふりをしようとしていた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_06.png"]
[voice storage="data1/ボイス/v_hok0220.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……もしかして君なら、と期待したんだ。瑞穂様の男性に対する意識を、変えられるかもしれないと」
[p]
[voice storage="data1/ボイス/v_hok0221.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「君と風呂場で会った時に……私は、君の正体を見ていた。かつらを外した、男性としての姿を」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu0348.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……僕は、貴女の裸を見てしまった。そのことも、叱責されるべきです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok0222.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……それはそうかもしれない。私は、怒るべきなんだろうね。従者である前に女だったのなら」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
[voice storage="data1/ボイス/v_hok0223.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「でも、そうじゃない。本当はね……私は瑞穂様の男性恐怖症を治して、家に連れて帰るようにという使命を帯びていたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0349.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……瑞穂さんのご両親は、跡継ぎとして瑞穂を諦めていない……？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
北斗さんは静かに頷く。従妹が継ぐという手紙が来たっていうのは、瑞穂に対する揺さぶりだったんだ……。
[p]
[voice storage="data1/ボイス/v_hok0224.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「男装なんてしても、瑞穂様の気持ちは変えられない。私はそう分かっていて、ポーズを取っていただけだった」
[p]
[voice storage="data1/ボイス/v_hok0225.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……問題を、先延ばしにしていただけなんだ。どうすることも出来ないままに」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_06.png"]
北斗さんは自嘲めかせて言う。それはいつも凛とした強さを感じさせる北斗さんが、初めて見せた弱い姿だった。
[p]
[voice storage="data1/ボイス/v_hok0226.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……だから私は、君に期待した。君のことが、個人的に気に入っていたということもある」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data1/ボイス/v_hok0227.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「瑞穂様に仕える者として……彼女が親友として選んだ君には、私には出来ないことが出来る。そう思っていた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[layopt layer=1 page=fore visible=false]
そこまで言って、北斗さんは僕に頭を下げる。止める前に、彼女はそのままの姿勢で言葉を続けた。
[p]
[voice storage="data1/ボイス/v_hok0228.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……済まない。私は君と何も話し合うことをせず、抱えているものを打ち明けず、ただ期待をかけていただけだった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_06.png"]
[voice storage="data1/ボイス/v_hok0229.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「従者として、できることを尽くさずに……ただ、見ていることしかしなかった……」この２週間のあいだ……僕が部屋にいるあいだに、北斗さんは瑞穂のことをずっと見ていた。……そうして、彼女も傷ついたんだ。大切な人が悲しむところを見て、平気で要られる人なんていない。僕の足元に、ぽたぽたと水滴が落ちる……北斗さんは、頭を下げたままで泣いている。
[p]
[voice storage="data11/ボイス/v_yuu0350.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「顔を上げてください、北斗さん。あなたが自分を責めることはないんです……悪いのは、僕なんですから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok0230.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……お嬢様を追い詰めたのは君だなんて言って。ひどい裏切りだ……君に全てを任せておきながら、手のひらを返したようにそんなことを口にして……私は……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data11/ボイス/v_yuu0351.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……いいんです。僕だって、問題を先送りにしていた」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_yuu0352.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「瑞穂や、みんながくれる時間に……甘えすぎていたんです。居心地が良くて……とても、優しかったから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
北斗さんの肩に手を置くと、彼女は躊躇いながらも顔を上げてくれる。泣いている顔は隠して見せなかった。
[p]
[voice storage="data1/ボイス/v_hok0231.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「本当に済まない。私は……もう少し早くに、君に会って話さなければならなかった」
[p]
[voice storage="data11/ボイス/v_yuu0353.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……何があったんですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok0232.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……少し前の文化祭の報道が、瑞穂様の父上……旦那様の目に触れてしまった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_06.png"]
[voice storage="data1/ボイス/v_hok0233.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「警報の中で声を張る瑞穂様を見て……旦那様は、手元に引き戻したいという気持ちを強くされた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data1/ボイス/v_hok0234.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「今は私のところで止まっているけれど、じきにルナ様に、そして学院に親書が送られるだろう。瑞穂様を返すようにと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0354.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……そうなったら、瑞穂は……京都に……？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok0235.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「今の瑞穂お嬢様は、創造する行為に注ぐ力を無くされている。ここに残り、学院に通う動機が薄れてしまっている……」
[p]
[voice storage="data1/ボイス/v_hok0236.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「正月には、必ず実家に戻らなければならない。その時に今の瑞穂様の姿を見せたら……この屋敷に戻ることは、二度とできないと思っていい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
娘を案じている父親が、傷ついて痩せた姿を見たら……どんなことをしてでも取り返そうとするだろう。
[p]
[voice storage="data1/ボイス/v_hok0237.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「瑞穂様にも、『どうしても東京に戻る』と主張する気力は残っていない。夏休みに帰省した時にも、かなりの苦労を必要としたのに……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_06.png"]
瑞穂が帰ってくるのが遅くなったことを、ただ待ち詫びていただけで終わらせた。……本当は、もっと真剣に考えるべきだったんだ。瑞穂と実家の関係……そして、彼女がどんな状況で東京に来ているのかを。
[p]
[voice storage="data1/ボイス/v_hok0238.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「今の瑞穂様は心を固く閉ざしている。誰の言葉も耳に届かないだろう」
[p]
[voice storage="data1/ボイス/v_hok0239.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「それでも……私は、最後まで君に望みをかけなければならない。お嬢様と共に過ごした時間では、誰にも負けるつもりはないけれど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data1/ボイス/v_hok0240.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「君にしか……君じゃないとダメなんだ。瑞穂様を救うには……」彼女を失望の淵に突き落とした僕に、手を差し伸べる資格があるのか。触れることさえかなわない……そんな未来しか、今は見えない。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=12 page=fore storage="data2/画像/ev/miz09c.png"]
[image layer=13 page=fore storage="data2/画像/effect/黒帯.png"]
[image layer=12 page=fore storage="data2/画像/ev/miz09c.png"]
……もう一度、拒絶されることが怖かった。積み上げた時間の全てを、この手で壊してしまったあの日から。
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
その日の夜、僕は食事を摂らなかった。食べようとしても、満足に喉を通ってくれなかった。それで、瑞穂に少しでも申し訳を立てようっていうのか……今まで、彼女がどんな状況か知らずにいたのに。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
何を考えても、正の方向に向かわない。このまま待っているわけにいかないのに、部屋を出ることさえできない。偶然にでも、瑞穂に見られることが怖い。正体を知られてなお、女装を続けている僕を見られることが。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[voice storage="data1/ボイス/v_miz0685.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「『私の名前を呼ばないで……あなたは、朝日なんかじゃない……！』」……彼女が好きでいてくれた、親友になってくれた朝日は、もういない。僕は……『大蔵遊星』は、瑞穂にとって必要な人間じゃない。このまま消えてしまいたくなる。謹慎が決まってから、ルナ様とは一度も言葉を交わしていない……姿を見る機会さえ、与えられていない。必要とされていない。価値がない。……励ましてくれた人たちのことを考えると、こうしているわけにはいかないのに。僕の心を占めているのは……僕が笑っていられたのは。皆が揃って、笑っていてくれたからなんだ……。
[p]
[cm]
[stopbgm]
[playse storage="data5/効果音/se228.ogg" channel="1"]
……眠ってしまっていた。どれだけの時間が過ぎただろう……耳には、ノックの音が聞こえている。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[stopse channel="1"]
[playse storage="data5/効果音/se228.ogg" channel="1"]
ノックは続いている。控えめだった音が、さっきより少し大きくなっている……僕はベッドから身体を起こして、ドアに近づいた。
[p]
[playse storage="data5/効果音/se245.ogg" channel="1"]
ドアを開けると、外に居たのは……。
[p]
[voice storage="data1/ボイス/v_lun1046.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……主人を無視するとはいい度胸だ。いよいよ、君の雇用について見直さなければな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_05.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data11/ボイス/v_yuu0355.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ち、違います……無視だなんて、私は……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopse channel="1"]
ルナ様はきっと僕を睨みつける……彼女は、僕の解雇を告げに来たのか。そんな考えが頭を過ぎる。
[p]
[voice storage="data1/ボイス/v_lun1047.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「男だということを隠して……女装までして。大蔵のメイドどころか、君はりそなの兄だった」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_05.png"]
[voice storage="data1/ボイス/v_lun1048.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「りそなから電話がかかってきて、必死で謝られたよ。何でもするから兄を許してくれ、とな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_06.png"]
[voice storage="data11/ボイス/v_yuu0356.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……妹は何も悪くありません。悪いのは、全て……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1049.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……それが気に入らないと言っている。悪い？　悪いと思うのか、自分のしたことが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_05.png"]
[voice storage="data1/ボイス/v_lun1050.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私のメイドになったことも、学院に入ったことも。皆と知り合い、共に学んだことも……全て、君の中で後悔する罪悪でしかないというのか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_05.png"]
[voice storage="data11/ボイス/v_yuu0357.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……そんなことはありません。けれど、皆さんを騙してまですることではなかった」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_yuu0358.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「今では……そう思っています」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1051.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……違うだろう。正直に言ってはどうだ、君が何に罪悪感を覚え、絶望しているのかを」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_09.png"]
ルナ様はそう言って……初めて会った時からも見たことがなかったような、冷たい笑みを浮かべた。
[p]
[voice storage="data1/ボイス/v_lun1052.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……寂しいんだろう？　瑞穂に嫌われた今、君は全てを失ったような顔をしている」
[p]
[voice storage="data1/ボイス/v_lun1053.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「世界で自分が一番不幸だと、何も言うことなく、行動することなく、その態度で主張している……違うのか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_03.png"]
[voice storage="data11/ボイス/v_yuu0359.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……私は……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
否定することが出来ない。今だって僕は食事を摂らないことで、瑞穂と同じだけ傷つきたいと願っただけだ。……何もせずにただ待ち続ける僕の姿は。不幸だと主張する、子供のように見えて……ルナ様の、みんなの不興を買っていたのだろう。
[p]
[voice storage="data11/ボイス/v_yuu0360.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……申し訳ありません。私はまだ、自分を罰することが足りませんでした」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1054.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「やせ我慢をしなくていい。今の君の言葉は全てが強がり、虚勢だ。私はそれを否定しないし、それほど傲慢でもない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_09.png"]
[voice storage="data1/ボイス/v_lun1055.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は放逐されて震える羊に、気まぐれで情けをやろうと思っただけだ。それが愛情などと、生半可なものだと勘違いはしてくれるな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_03.png"]
[voice storage="data11/ボイス/v_yuu0361.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……ルナ様……何を……？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1056.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が言いたいことが分かるか……？　朝日。分かるのなら、答えてみろ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_05.png"]
[voice storage="data11/ボイス/v_asa1920.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……いいえ。私には……ルナ様の、お考えは……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1057.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……分からないのなら教えてやる。そこでじっとしていろ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[stopbgm]
ルナ様は言って席を立つ。そして僕の目の前まで歩いてくる。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_01.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[layopt layer=2 page=fore visible=false]
僕は頬を打たれることを覚悟して、目を閉じる。今の体たらくは、それだけの罰を受けて然るべき罪だ。けれど、頬はいつまでも打たれることはなかった。代わりに、ルナ様の手が僕の両肩に置かれる。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_00.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[voice storage="data11/ボイス/v_yuu0362.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……ルナ様……？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1058.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こういう時は、そちらから跪くものだ。でないと、やりにくい」ルナ様に従って、僕はその場に膝をつく。そうすることに、何の抵抗も感じなかった。
[p]
[voice storage="data1/ボイス/v_lun1059.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「本当は……こんなふうに甘やかすのは、私の性には合わない……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_06.png"]
僕の頭を抱きしめるようにして、ルナ様が言う。……どうしてこんなに安心するんだろう。僕よりも小さな女の子……その温もりを感じているだけなのに。けれど……彼女は、かけがえのない僕の主人で。他の人が僕に与えられないものを、惜しみなく与えてくれる。
[p]
[voice storage="data1/ボイス/v_lun1060.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私はいつも、君に厳しくしてきた。君がうまくやったと思っても、簡単に褒めたりはしなかった」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_01.png"]
[voice storage="data1/ボイス/v_lun1061.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「身びいきをしたくはなかったからだ。身内だからという理由で、君の評価を水増しするようなことはしたくなかった」
[p]
[voice storage="data1/ボイス/v_lun1062.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなつまらない意地を張っている私に……君は、素直に褒める機会を与えてくれた。時に努力をして、時に自分の天分を私に見せることで」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_00.png"]
[voice storage="data11/ボイス/v_yuu0363.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……僕は……あなたに、認めてもらいたくて……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
いつからか、僕の目から熱いものが流れ落ちていた。それを察するように、ルナ様が僕の後ろ髪に優しく指を通してくれる。
[p]
[voice storage="data1/ボイス/v_lun1063.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……そんな君だからこそ、瑞穂も親友になりたいと思った。それ以上の気持ちを抱いた」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_00.png"]
[voice storage="data1/ボイス/v_lun1064.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は確かにウソをついた。私に対しても、全てに対しても……けれどそれは、自分に正直であるためだったんだろう？」
[p]
[voice storage="data11/ボイス/v_yuu0364.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「けれど……けれど僕は……瑞穂が男性を苦手にしているって知っていながら、その気持ちを裏切ったんです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_yuu0365.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「許されるようなことじゃない。許して欲しいなんて、とても言えない……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
声が震えることさえ許されないと知っていた……けれど、もう感情を抑えきれなかった。子供のように、彼女に縋りついて泣きたかった。そうしないのは……もう、ルナ様が僕をメイドではなく、『大蔵遊星』として見ているから。
[p]
[voice storage="data1/ボイス/v_lun1065.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……確かに君は、瑞穂を驚かせた。けれど私は……この状況になってみても、まだ確信している」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_01.png"]
[voice storage="data1/ボイス/v_lun1066.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「瑞穂が君を憎むことなどありえない。気持ちはそう簡単に風化するものではないんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_00.png"]
[voice storage="data1/ボイス/v_lun1067.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は君が男だと知っても……初めは憤りを感じもしたが。瑞穂のことを思えば、私の感情など些細なものだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_01.png"]
[voice storage="data1/ボイス/v_lun1068.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……君は私に、よく尽くしてくれた。男であっても、それは変わらない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_09.png"]
[voice storage="data11/ボイス/v_yuu0366.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……申し訳ありません、ルナ様……僕は初めから、何もかも……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1069.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いい。もう言うな……色々考えた末に、私もこうしているんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_01.png"]
ルナ様は労るように僕の背中を撫でてくれる。その拙い手つきに、とめどもなく涙がこぼれる。
[p]
[voice storage="data1/ボイス/v_lun1070.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は男であるということを、対外的にはまだ隠さなくてはならない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_00.png"]
[voice storage="data1/ボイス/v_lun1071.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかし学院長代理……君の兄は、最悪の場面で君の正体を人々に暴露しようとするだろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_05.png"]
[voice storage="data11/ボイス/v_yuu0367.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……僕が瑞穂様の衣装を仕上げて、ステージに立つとしたら。その時に……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
ルナ様は答えを言葉にはせずに、ただ頷く。瑞穂が思っていた通りの夢を叶えることは……もう、できない。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_01.png"]
[stopbgm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[playbgm storage="data1/音楽/bgm14.ogg"]
[image layer=12 page=fore storage="data2/画像/ev/miz05a.png"]
[layopt layer=13 page=fore visible=false]
『小倉朝日』として、彼女の親友になった。彼女が僕をアイドルにすると言い出した時、初めは驚かされたものだった……けれど。彼女は、初めからずっと真剣だった。恥ずかしいことでも大真面目にやって、僕にアイドルとしての気構えを教えてくれようとした。
[p]
[cm]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=12 page=fore storage="data2/画像/ev/miz07a.png"]
メイクだってそうだ。彼女は僕のことを心の底から、『可愛い』と言ってくれた。僕にはアイドルなんて無理だ……そんな気持ちを薄れさせてしまうほど、瑞穂の笑顔は眩しかった。
[p]
[cm]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=12 page=fore storage="data2/画像/ev/miz04a.png"]
一緒のベッドで夢を語った。それは、僕が男として彼女に出会っていたら存在し得なかった時間。……その寝顔を愛しいと思ったのは、いつからだろう。思えば、初めからだったのかもしれない。
[p]
[cm]
[layopt layer=12 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
その全てが、今は僕を責め苛む。時間は戻らない……取り返しがつかないことがある。こうなるかもしれないと分かっていたのに。僕は……やっぱり、分かっていなくて。享受するべき痛みと苦しみに耐えられないで、ただ涙を流すことしかできない。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data1/ボイス/v_lun1072.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……君と瑞穂が同じ方向を向くようになって。私は……それを見ていて、羨ましいと思っている自分に気がついた」
[p]
[voice storage="data1/ボイス/v_lun1073.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君の主人として過ごして……君を信頼するようになった自分が、心地よかった。人を信じられるというのが、いかに安らぐことかを思い知らされた」
[p]
[voice storage="data1/ボイス/v_lun1074.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……だから私は。いっそのこと、君を奪ってやろうかと思っていた。私の元に取り戻して、永久就職でもさせてやろうかと」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_09.png"]
[voice storage="data11/ボイス/v_yuu0368.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……ルナにそう思ってもらえるような資格は、僕には……」
[p]
[voice storage="data1/ボイス/v_lun1075.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は私が男に興味を持たれるとしたら、財力にだと言ったな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data1/ボイス/v_lun1076.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その時から、立場は逆転していたんだ。私は……君が男であろうと女であろうと、『欲しい』と思われるような輝きを身につけたいと思った」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_02.png"]
[voice storage="data1/ボイス/v_lun1077.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は確かに金を持っていて、それがステータスの一つであることは否定しない。だが……それでは、あまりに空虚過ぎる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_06.png"]
[voice storage="data1/ボイス/v_lun1078.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……一人の人間として、君に見て欲しいと思った。君が瑞穂に対して、そうしていたように」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_08.png"]
……僕が何気なく口にしてしまった言葉が、ルナの心を変えた。僕はそれに気づきもしないで、瑞穂のことばかりを目で追うようになっていた。
[p]
[voice storage="data1/ボイス/v_lun1079.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だが、今の君の目は好きにはなれない。私の欲しかった小倉朝日とは違う……大蔵遊星とは、そんなに情けない男だったのか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_05.png"]
[voice storage="data1/ボイス/v_lun1080.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……どうした、言い返してみろ。私みたいな生意気な女に、そこまで言われて腹は立たないのか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_03.png"]
[voice storage="data11/ボイス/v_yuu0369.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……生意気なんて、そんなことない。僕は、ルナのそういうところが……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
言おうとしたところで、ルナ様は指で僕の唇に触れて言葉を押しとどめた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data1/ボイス/v_lun1081.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「尊敬している……という言い方にしておけ。好きとかそういうのはな、違う意味でも私には言うな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_02.png"]
[voice storage="data11/ボイス/v_yuu0370.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……うん。ありがとう、気づかせてくれて」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1082.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うんじゃなくて、はいだ。それに男だとバレたからといきなり『様』を取るな。君が私の従者であることに変わりはないぞ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_05.png"]
[voice storage="data1/ボイス/v_lun1083.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君にはこれからも、『小倉朝日』で居てもらわなければ困る。新しい付き人を探すのは面倒だからな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_00.png"]
ルナ様はそう言って……赤い瞳を少し潤ませて、はにかむように笑う。その眩しいくらいの輝きと共に、僕は自分が誰で、どうあるべきかを思い返した。――私は。これからも、『小倉朝日』であり続けたい。
[p]
[voice storage="data11/ボイス/v_asa1921.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます、お優しいルナ様。こんな私を、受け入れてくれて」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data1/ボイス/v_lun1084.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……なんだ、笑えるんじゃないか。だったらこの世の終わりみたいな顔をしてるんじゃない。大げさな奴だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_18.png"]
ルナ様は僕から離れて、顔を赤らめる。僕は優しい気持ちになって、気がつけば微笑んでいた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_12.png"]
[voice storage="data1/ボイス/v_lun1085.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかし……さっき言った通りだ。瑞穂の衣装を着て、君がショーに出るのは不可能だと思ったほうがいい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_08.png"]
[voice storage="data11/ボイス/v_asa1922.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……はい。ショーには、ルナ様の衣装で、ユルシュール様にモデルを……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1086.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「短絡的に考えるな。私は自分の服を出すことは無いと思っていたんだ……最後の手段として考えておけ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_00.png"]
[voice storage="data1/ボイス/v_lun1087.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……それにショーに出ることを諦めるのは。君が瑞穂のことを諦めるのと同じだ……違うか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_08.png"]
[voice storage="data11/ボイス/v_asa1923.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……でも、他に方法が……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1088.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから、考えることをやめるなと言っている。君がしたいことはなんだ？　そのために出来ることは？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_05.png"]
僕がしたいこと……それは。瑞穂が笑ってくれていた頃に戻ること。……いや、違う。戻ることは出来ない……戻れるわけがない。『小倉朝日』としても、『大蔵遊星』としても……瑞穂に受け入れられたい。そうしなければ、生きる意味を失っているのと同じだから。
[p]
[voice storage="data1/ボイス/v_lun1089.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「答えが分かったのなら、私にも出来ることをしよう。今のこの屋敷にある閉塞した空気を、私自身も打破したいからな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_00.png"]
[stopbgm]
[playse storage="data5/効果音/se245.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj0602.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今ばかりはルナに同じですわ。瑞穂が引きこもってばかりでは、うちのサーシャのライバルも消沈したままで落ち着きませんし」
[p]
[position layer=3 page=fore left=$left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_00.png"]
[position layer=4 page=fore left=$right top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
[voice storage="data11/ボイス/v_asa1924.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふ、二人とも……もしかして、聞いてたんですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
[voice storage="data1/ボイス/v_min0987.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私にはルナみたいな励まし方思いつかないから、聞いてるしかなかっただけだよ。なんかいきなり入ったらダメそうだったし」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj0603.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あなたが殿方だったということを落ち着いて考えると、その……恥ずかしくなってしまって。声をかけられないで、申し訳ありませんでしたわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_16.png"]
[voice storage="data1/ボイス/v_ufj0604.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私は考えに考えた末に……これからも変わらず、あなたの友人で居たいと思いました。ちなみにルナよりも優先度が高いですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_02.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_10.png"]
[voice storage="data1/ボイス/v_lun1090.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あー、別にどうでもいいがな、ユーシェにどう思われていようと。湊、あきらめはついたのか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_08.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
[voice storage="data1/ボイス/v_min0988.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、ついてないよ。つくわけないじゃん。でも一人で泣いたりしないから心配しないでいいよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_05.png"]
[voice storage="data1/ボイス/v_ufj0605.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その時はサーシャを泣き女として派遣しますわ。意外に良い声で鳴きますわよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_lun1091.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「トリュフ豚……もといナルシュールの方が良い声で鳴くんじゃないのか？　朝日を欲しいと思っていた一人だろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_09.png"]
[voice storage="data1/ボイス/v_ufj0606.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それは否定しませんが、今の私は友情に生きる女になりましたのよ。どうです、好感度が上がる一方でしょう」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_08.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_03.png"]
[voice storage="data11/ボイス/v_asa1925.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ありがとうございます、お優しいユルシュール様」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj0607.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……殿方と分かってから敬語を使われると、別の気持ちよさがありますわね。エクスタシーと言うのでしょうか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_19.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_01.png"]
[voice storage="data1/ボイス/v_min0989.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、それ行き過ぎだから。むしろ行くところまで行っちゃってるから」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
[voice storage="data1/ボイス/v_lun1092.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ゆうちょ……か。私と愛称が似てるなんて奇遇だな。やっぱりうちのメイドで一生終えるか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
[voice storage="data1/ボイス/v_ufj0608.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ユルちょ、シューちょ……くっ、確かに私の名前では馴染みませんわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_13.png"]
[voice storage="data1/ボイス/v_min0990.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私なんてミナトンだよ？　トンってなにげに女の子のあだ名に使っちゃダメだと思うんだよね。重そうだし」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_09.png"]
最近僕らのことを気遣って口数が少なかったみんなが、賑やかに話してる……それを見るだけで、感謝せずにはいられない。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_04.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa1926.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ありがとう。ごめん、心配かけて」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0991.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あー、もう全然気にしないで、私たちは大したことしてないから。ここぞというときはやっぱルナだよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_04.png"]
ルナ様は言い返さず、少し照れて髪を撫で付けている……それを見て、みんなで顔を見合わせて笑う。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_12.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_min0992.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちなみにゆうちょ、まだ『私』って言わなきゃ駄目だよ。みんなが正体知ってても、それはダメだよ。ルールだから」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_05.png"]
[voice storage="data1/ボイス/v_ufj0609.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あなたに卒業までクラスメイトで居てもらうためには、必要なことですわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_08.png"]
[voice storage="data11/ボイス/v_asa1927.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……はい。私は……皆様に会えて良かったと、今心からそう思っています」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1093.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、あぁん？　大げさだな。むやみに恥ずかしいことを言うと、今からでも女装男と罵ってやるところだぞ。ちなみに君は変態だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_19.png"]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1928.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「これ以上無く単刀直入に言われた！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa1929.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……でも、何だか嬉しいです。変ですね、ヘンタイって言われて喜ぶなんて」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj0610.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「本当ですわ、ヘンタイは当家のサーシャだけで結構だと思っていましたのに」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_02.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0993.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いい変態と悪い変態がいて、ゆうちょは……今の瑞穂からしてみたら、悪い変態のほうだね」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_02.png"]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun1094.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こ、こら……せっかく元気づけてやったところだったのに。意外に私よりＳだな、湊は」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_03.png"]
[voice storage="data1/ボイス/v_min0994.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だって私、ゆうちょのこと前から知って黙ってたし。瑞穂への気持ち誤魔化してることも、ずーっと見てたし」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_01.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
[voice storage="data1/ボイス/v_ufj0611.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「多少つらく当たってしまうのも無理はありませんわね。乙女心を傷つけた罪、それなりに償ってもらった方が良いでしょうか……ふふふっ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_09.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun1095.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、私も傷ついたぞ。これはもう、私の無茶を十回くらい聞いてもらわないとわりに合わない。今からアルプスに行って天然水を汲んでこい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_09.png"]
[voice storage="data1/ボイス/v_min0995.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょだったらそんなのお茶の子さいさいだよね。ジェットで行ってこい、ジェットで」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa1930.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんな目立つことしたらお兄様になんて言われるか……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1096.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お兄様？　お兄様だと？　なんだ君、心の底からあの男に服従しているのか。それで情けなくはないのか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_05.png"]
[voice storage="data1/ボイス/v_ufj0612.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「兄弟の情もあるでしょうが、あなたと学院長代理は相まみえる定めにあるのですわ。覚悟を決めて剣をとりなさい」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_05.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
確かに……お兄様に気持ちで負けていたら、何も出来ない。本当の剣じゃなくても、心の剣を握らないと。
[p]
[voice storage="data1/ボイス/v_lun1097.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、今何か中二病っぽいことを考えなかったか？　面白そうだから言え、大蔵遊子」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_09.png"]
[voice storage="data11/ボイス/v_asa1931.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「小倉朝日ですっっ！　……じゃ、じゃなくて。それでよろしいんですよね？」
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se136.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0996.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「遊子ってなんかすっごい遊んでそうな感じするよね。ゆうちょも実際遊んでるけどね」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_09.png"]
[voice storage="data11/ボイス/v_asa1932.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの……湊、どうして時々辛辣だったり、優しかったりするの？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0997.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え？　辛辣じゃないよ、全然甘いよ。ゆうちょはいいよね、モテモテで。モテの星から来たモテモテ星人だこりゃ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
[voice storage="data1/ボイス/v_ufj0613.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……湊、そうだったんですのね。その気持ち、６割くらい理解できますわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_16.png"]
[voice storage="data1/ボイス/v_lun1098.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いちいちツッコミ所を作るのはやめてくれ……時間がいくらあっても足りない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_08.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_07.png"]
[voice storage="data1/ボイス/v_lun1099.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「とにかく元気が出たなら行け、今すぐ瑞穂にぶつかって砕けてこい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_09.png"]
[voice storage="data11/ボイス/v_asa1933.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……はい。みんなのおかげで、そうする勇気を持つことが出来ました……ありがとう」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0998.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……女装してるゆうちょの笑顔にドキッとするっていうのは、ちょっといけない感じするよね」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_19.png"]
[voice storage="data1/ボイス/v_ufj0614.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「男性でも女性でも色気がある……ということですわね。ところでその胸、パッドなんですの？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_12.png"]
[voice storage="data1/ボイス/v_lun1100.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言われてみればそうだな……ま、まあ、男だろうとメイドを続けさせるからどうでもいいが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_12.png"]
[voice storage="data1/ボイス/v_ufj0615.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どうなってるのか見たいですわー。ですわですわ……胸板がぺたん、ってなっているんでしょうか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_19.png"]
[voice storage="data1/ボイス/v_min0999.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ホルモン注射とか打ってないよね？　ゆうちょ。モロッコに旅行とか」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_15.png"]
[voice storage="data11/ボイス/v_asa1934.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、行ってないよ……証拠は見せられないけど」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj0616.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……胸板のほうなら、大して問題はないと思うのですけれど。見せてくださいませんか？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_10.png"]
[voice storage="data1/ボイス/v_lun1101.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うわっ……い、いきなり何を言ってるんだ。こんなとこで脱がせた事実が出来たら、落ち着かないだろう！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_15.png"]
[voice storage="data1/ボイス/v_ufj0617.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私たちも、ずっと女性だと思わされていたのですから……事実を知る権利があると思いますわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_18.png"]
[voice storage="data1/ボイス/v_ufj0618.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「何も知らないとはいえ、身体を触られたりしましたし……同じだけの辱めは受けてほしいですわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_14.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_12.png"]
[voice storage="data1/ボイス/v_min1000.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆ、ユーシェ、やめようよそういうの……ゆうちょの胸板なんて見たって……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_18.png"]
湊はそう言いつつ、真っ赤な顔でちらりと僕を見る……その視線が、今はパッドで膨らんでいる胸の上をすべっていった。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_11.png"]
[voice storage="data1/ボイス/v_min1001.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……あ、赤信号、みんなで渡れば怖くない……って、瑞穂に悪いかな……？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_19.png"]
[voice storage="data1/ボイス/v_lun1102.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……二人共興味津々か。そこまで言うなら仕方ないな……おいユーシェ、めくってやれ。私は興味ないから、向こうを向いてるが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_12.png"]
[voice storage="data1/ボイス/v_ufj0619.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「この期に及んでそんなことを言うなんて、潔くないですわ……ん。あの、改めて聞くのですけど、ほんとに男性なんですの？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_5_0_17.png"]
[voice storage="data1/ボイス/v_min1002.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちょ、そんな距離近くして脱がせなくても……わ、腹筋……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_17.png"]
[voice storage="data11/ボイス/v_asa1935.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ごめんなさい……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
ユルシュール様に服を脱がせられて、お腹から胸の下くらいまでを見せる。湊は顔を真っ赤にして、ユルシュールさんはこくんと息を飲んでいた。
[p]
[voice storage="data1/ボイス/v_ufj0620.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……ルナ、指の隙間ががら空きですわよ」
[p]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_17.png"]
[position layer=3 page=fore left=200 top=740]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_5_1_10.png"]
[position layer=4 page=fore left=1130 top=740]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_0_17.png"]
[voice storage="data1/ボイス/v_lun1103.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「わ、私は、朝日をモデルにして寸法を決めてたんだから、今更見るまでもないしな……言いがかりをつけるな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_18.png"]
[voice storage="data1/ボイス/v_min1003.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも何ていうか、女の子としてちゃんと許容される範囲のお腹だよね。ゆうちょ、調整してる？」
[p]
[position layer=4 page=fore left=1000 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_1_11.png"]
[voice storage="data11/ボイス/v_asa1936.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「トレーニングをしてないから、自然にこれくらいになってきたんだよ。夏ごろには、もうほとんど見えなくなっちゃってたし」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
視線が落ち着かないので、服を元に戻す。これから瑞穂に、今の気持ちを伝えようっていうのに、心を乱してはいられない。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_18.png"]
……でも、これほど前向きになれたのはみんなのおかげだ。僕は心の中で、この子たちににどんなことをしても恩返しをしようと誓った。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_5_0_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_5_1_04.png"]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[cm]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[camera clear="def"]
[facehide]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef01" clear="def"]
[fx kind="ef02" clear="def"]
[fx kind="effect" clear="def"]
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
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/H11_01B.ks" target="*MAIN"]
