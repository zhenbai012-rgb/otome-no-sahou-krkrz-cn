; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"夏の華\"|\"８月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H09_01A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg01a.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
湊たちが帰ってきてから一週間が過ぎても、瑞穂様は戻らなかった。一日一日がとても長く感じる。彼女のことばかり考えている自分に気づいては、何とか頭を切り替えようとする。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/ev/miz04a.png"]
話すことが出来る距離に、話したい相手がいる。それが当たり前だった日々が、どれほど幸せだったか……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg02a.png"]
なんて、感傷に浸っていても仕方ない。僕は無心になって、庭の花に水を遣っていた。
[p]
[voice storage="data11/ボイス/v_asa1682.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ふぅ……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
ひと通り水をやり終えて、僕はハンカチで汗を拭った。そろそろお昼の支度を始めようかな。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[voice storage="data11/ボイス/v_asa1683.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「……あれ？」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[stopbgm]
突然、視界が真っ暗になる。僕は冷静に事態を把握しようとする……誰かが、目を塞いでる。
[p]
[voice storage="data1/ボイス/v_miz0432.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂＠？[/font][r]「……誰か分かりますか？　当ててみてください」ひんやりとした、女性の手。そして、鈴の音のように耳にやさしい、涼やかな声。
[p]
[voice storage="data11/ボイス/v_asa1684.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂……？」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg02a.png"]
この目で確かめる前に、親友としてその名前を呼ぶ。それくらい確信を持つことが出来ていた。
[p]
[playbgm storage="data1/音楽/bgm04.ogg"]
[voice storage="data1/ボイス/v_miz0433.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふっ……元気だった？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_04.png"]
[voice storage="data11/ボイス/v_asa1685.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええ、おかげさまで。今着いたところですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_miz0434.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい……なかなか東京に帰してもらえなくて困りました。お母さまに協力してもらって、秘密で戻ってきたんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_03.png"]
[voice storage="data1/ボイス/v_hok0137.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「学業の準備をしなければならないといっても、旦那様にとっては……家に帰るとお嬢様がいる毎日は、何にも代えがたいということです」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_03.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
そういうことか……お嬢様方のご両親は、みんな少なからず娘のことを案じているだろうから。
[p]
[voice storage="data1/ボイス/v_miz0435.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それにね、今日はもうひとつ、どうしても帰りたい理由があったんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_02.png"]
[voice storage="data11/ボイス/v_asa1686.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「理由……？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_miz0436.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「今夜、大きな花火大会があるのよ。お屋敷からでも見えるっていうから、楽しみにしていたの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_04.png"]
[voice storage="data1/ボイス/v_hok0138.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「夏休みの最後の思い出作りです。朝日、お嬢様方のご予定は大丈夫ですか？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa1687.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、皆さん今日はお部屋にいらっしゃいます」
[p]
[faceimg file="朝日/ASA_F_5_0_08"]
[voice storage="data1/ボイス/v_miz0437.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありがとう。みんなにも話してくるわね。朝日もお仕事が落ち着いたのなら、一緒に行きましょう」
[p]
[voice storage="data1/ボイス/v_hok0139.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「良いのですか、お嬢様。もう少し、朝日と二人で再会を喜ばれては……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz0438.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_11.png"]
瑞穂様が僕の方を見て、恥ずかしそうにしてる……こっちまで顔が熱くなってきた。
[p]
[voice storage="data1/ボイス/v_hok0140.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「私は先にお屋敷に戻って、八千代さんに挨拶をして参ります。それでは」北斗さんは一礼してお屋敷の方に歩いていく。残された僕らは、しばらく言葉を発することが出来なかった。
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_11.png"]
[layopt layer=2 page=fore visible=false]
……お互いの姿を見た時、どれほど嬉しかったのか。僕も瑞穂様も、それを表に出さずにいたけれど……。
[p]
[voice storage="data1/ボイス/v_miz0439.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……目隠しでも、十分にはしゃいでしまっていると思っていたんだけど。まだ足りなかったみたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_13.png"]
[voice storage="data11/ボイス/v_asa1688.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……はい。思うようにしてください、瑞穂」
[p]
[faceimg file="朝日/ASA_F_5_0_18"]
瑞穂様が歩み寄ってくる。そして途中からは飛びつくようにして、僕を抱きしめてくれた。
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_14.png"]
[playse storage="data5/効果音/se_袖をつかむ、振り払う.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0440.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日……ただいま」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_10.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1689.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おかえりなさい」
[p]
[faceimg file="朝日/ASA_F_5_0_25"]
[voice storage="data1/ボイス/v_miz0441.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……あなたがいないと、こんなに寂しくなるなんて思ってなかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_13.png"]
そう言う瑞穂様の目が潤んでいる。僕も感激しきっていて、気持ちが溢れそうになる。……僕らはお互いに、そこまでの絆を感じている。それを確かめられて、心はこれ以上なく満たされていた。
[p]
[voice storage="data1/ボイス/v_miz0442.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ずっと朝日のことを考えていたら、居ても立ってもいられなくなってしまって……それで、戻ってきたんです」
[p]
[voice storage="data11/ボイス/v_asa1690.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……嬉しいです。でも、私のために無理はしないでください」
[p]
[faceimg file="朝日/ASA_F_5_0_18"]
[voice storage="data1/ボイス/v_miz0443.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「無理なんて……これはただの、私の我がままだから。あなたにこれからお願いすることを考えたら……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_16.png"]
[voice storage="data11/ボイス/v_asa1691.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……お願い？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
瑞穂様は少し僕から離れて、何かいたずらっぽく微笑んでいる……この展開は……。
[p]
[voice storage="data1/ボイス/v_miz0444.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「前から思っていたのだけど……朝日はお化粧は、あまり好きじゃないの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_06.png"]
[voice storage="data11/ボイス/v_asa1692.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ……その、ナチュラルメイクというか、そういう感じが好きなので……」
[p]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[stopbgm]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0445.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それも可愛いと思うけど、チークを適度に塗ったり、グロスを塗ったり……どういったメイクが合うのかは、分かっておいた方がいいと思うよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_08.png"]
[playbgm storage="data1/音楽/bgm23.ogg"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1693.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……瑞穂は私にメイクをしたいんですね？」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_miz0446.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……た、試してみたいというわけではなくて。必要なことだから……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_09.png"]
図星を突いてしまって、瑞穂様はひどく動揺している……メイクしたい、と素直に言いづらいようだ。
[p]
[voice storage="data1/ボイス/v_miz0447.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日は、私にメイクされるのはいや？　他の人がいいの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_03.png"]
[voice storage="data11/ボイス/v_asa1694.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ。少し恥ずかしいというか、自分には似合わないと思っていて……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_miz0448.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そんなことはありません！」
[p]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_3_0_05.png"]
[voice storage="data11/ボイス/v_asa1695.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「み、瑞穂様……すごく近いです……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
鼻先が触れ合ってしまう距離に瑞穂様の顔がある。澄んだ瞳に、動揺した僕の顔が映っていた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_3_0_13.png"]
[voice storage="data1/ボイス/v_miz0449.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「メイクで印象は随分変わってきます。あなたの分かっていない魅力を、私が引き出してあげる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_3_1_19.png"]
[playse storage="data5/効果音/se148.ogg" channel="1" loop="true"]
火傷しそうなほどその視線が熱い……情熱って、体感できる温度があるんだなあ。
[p]
[voice storage="data1/ボイス/v_miz0450.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「向こうに居る間、空いている時間で考えていたんです。どんなメイクをしようかって……ああ、居ても立っても居られなくなってきました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_04.png"]
[voice storage="data11/ボイス/v_asa1696.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そういう意味だったんですね……どれだけ私にメイクがしたいんですか」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[stopse channel="1"]
いけないと思いつつも素で突っ込んでしまう。瑞穂様は顔を赤らめつつも、僕の言葉を否定しなかった。
[p]
[voice storage="data1/ボイス/v_miz0451.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だって考え始めると止まらなくて……お化粧をしてる間は、朝日のスタイリストになれるんだもの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_1_09.png"]
恍惚として言う瑞穂様……僕の最初のファンになりたい、って言うのは心底本気みたいだ。
[p]
[image layer=11 page=fore storage="data2/画像/effect/白加算.png"]
[playse storage="data5/効果音/se153.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1697.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わ、分かりました。瑞穂がそこまで言うなら、お願いします」
[p]
[layopt layer=11 page=fore visible=false]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_miz0452.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……少し嫌がっている感じがするけれど、本当にいいの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_13.png"]
[voice storage="data11/ボイス/v_asa1698.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……実を言うと本格的なメイクは初体験なので、緊張してるんです」
[p]
[faceimg file="朝日/ASA_F_5_0_23"]
[stopse channel="1"]
女装するための下地作りはしたけど、さらに発展したものはりそなに教えてもらってないからな……。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_00.png"]
女性らしくなるには、メイクは必要な技術だ。瑞穂様に教えてもらって、きちんと身につけておこう。
[p]
[voice storage="data1/ボイス/v_miz0453.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、出来れば髪型もセットしたいのだけど……大丈夫？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_04.png"]
[voice storage="data11/ボイス/v_asa1699.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それはダメです。私、髪型はおばあさまに変えるなと言われているので」
[p]
[faceimg file="朝日/ASA_F_5_0_17"]
[voice storage="data1/ボイス/v_miz0454.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お祖母様から言われたことを守っているのね、朝日は……ああ、ますます奥ゆかしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_10.png"]
こんなときだけお祖母様をだしにするのも卑怯かな……と思ったけれど、分かってくれてよかった。でもウィッグつけたまま髪を上げたりしたらバレそうだな……自分で試してチェックしておかないと。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
久しぶりに全員でお昼の食卓を囲んだあと、僕は自分の部屋に戻ってきた。りそなに電話をするためだ。
[p]
[cm]
[playse storage="data5/効果音/se_電話ぷるるるる.ogg" channel="1" loop="true"]
[playse storage="data5/効果音/se642.ogg" channel="1"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_res0220.ogg"]
[font color="#99ccff"]大蔵りそな[/font][r]「もしもし、妹です。私も丁度電話しようと思っていたところです。運命を感じました」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[voice storage="data11/ボイス/v_asa1700.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうなんだ、ちょうど良かった。ところで相談があるんだけど……」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_res0221.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「とりあえず運命を感じた件についてレスをください。そうでないと、なぜなにりそなちゃんは起動しません。強制終了します」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_13"]
[voice storage="data11/ボイス/v_asa1701.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ、ちょっ……え、えーと。僕も運命的だなって思ったよ」
[p]
[faceimg file="朝日/ASA_F_5_0_17"]
[voice storage="data1/ボイス/v_res0222.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「多少言わされた感が否めませんが、まあいいでしょう。相談ってなんですか。女装のことですか」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_02"]
[voice storage="data11/ボイス/v_asa1702.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「さすがりそな、どうして僕の考えてることが分かるの？　すごいね」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_res0223.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「四六時中、兄のことばかり考えていますから。って言わせないでください」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_13"]
[voice storage="data11/ボイス/v_asa1703.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「心配してくれてありがとう。それで、このウィッグなんだけど……」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
僕は事情を説明した。要は、メイクしてもばれにくいウィッグに強化したいっていうことだ。
[p]
[voice storage="data1/ボイス/v_res0224.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「少しずつ女性として仕上げていこうと思っていたら、普通にうまくいったので楽で良かったのですが。まだ飽き足りませんか？」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_09"]
[voice storage="data11/ボイス/v_asa1704.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「飽きたらないというか……今の僕は、完璧な女の子にならないといけないからね。メイクも覚えるつもりなんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_res0225.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「背徳的な香りがしてきたので、妹は少し躊躇していますが……分かりました」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[voice storage="data1/ボイス/v_res0226.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「今より良い素材のウィッグを送ります。こんなこともあろうかと、幾つか目星をつけておきましたから」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[voice storage="data11/ボイス/v_asa1705.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとう、りそな。持つべきものは妹だよ」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_res0227.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それで、メイクなんですが。もしかして女の子に手取り足取り教えてもらうとか、そういうお約束の展開ですか」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
[voice storage="data11/ボイス/v_asa1706.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……前に言ってた、ショーの準備のためなんだ」
[p]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_05"]
[playse storage="data5/効果音/se108.ogg" channel="1"]
[voice storage="data1/ボイス/v_res0228.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はぁ……徐々に女子化が進んでいきますね。そんなに女子力を鍛えてどうするんですか」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_res0229.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「目的と手段を履き違えては駄目ですよ。兄が女性になったら、私は男性にならないといけません」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[voice storage="data11/ボイス/v_asa1707.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だ、駄目だよ？　りそなはそのままが一番いいよ」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_res0230.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……兄は妹を篭絡するのが上手いですね。いいでしょう、許しました」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_13"]
[voice storage="data1/ボイス/v_res0231.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「私も勉強で忙しいので、しばらくお助けりそなちゃんは使えませんよ」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_02"]
さっきはなぜなにりそなちゃんって言ってたけど、気分で変わるのかな。それとも何かのネタかな……聞いたことのあるフレーズだし。
[p]
[voice storage="data11/ボイス/v_asa1708.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、ありがとう。またウィッグが届いたらメールするよ」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_res0232.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「出来ればそれなりに手の込んだメールにしてください。それでは」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
困ったときのりそな頼みになってるな……そろそろ自立しなきゃいけないと思うけど、自分の妹ながら凄く頼り甲斐があるからな。
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
でもこれで、メイクの時に髪を触られても大丈夫だろう。瑞穂様に残念な思いをさせずに済みそうだ。
[p]
[stopse channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg01c.png"]
夕食の後で、僕らは庭先で花火見物をすることにした。天気がいいから、ここからでも小さく見えるらしい。
[p]
[voice storage="data1/ボイス/v_lun0858.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わざわざ皆で揃って見る必要も無いと思うがな」
[p]
[position layer=1 page=fore left=500 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa1709.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「せっかくですから。屋敷から花火が見えるなんて素敵じゃないですか」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_miz0455.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「雅なお家ね。四季の風情を、居ながらにして味わうことが出来るなんて」
[p]
[position layer=2 page=fore left=200 top=0]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_00.png"]
[voice storage="data1/ボイス/v_lun0859.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……まあ、私が欲しいと思った屋敷だからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
言葉数は少ないけれど、ルナ様は少し嬉しそうに見えた。屋敷への思い入れを感じて、僕も温かい気持ちになる。
[p]
[voice storage="data1/ボイス/v_lun0860.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかし花火なんていう、日本中で飽きもせず垂れ流しているものを見て喜ぶ神経は、私には無い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data11/ボイス/v_asa1710.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あはは……確かにいっぱいやってはいますけど……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_min0862.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えー、そう？　私なんて何度見ても飽きないけどなあ。実家から浴衣持ってくればよかった」
[p]
[position layer=3 page=fore left=800 top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_09.png"]
[voice storage="data1/ボイス/v_ufj0503.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「浴衣？　あんまり肌を出し過ぎるのは感心しませんわね。日本人は大胆すぎますわ、帯一つに全てを委ねるだなんて」
[p]
[position layer=4 page=fore left=1100 top=0]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"]
[voice storage="data1/ボイス/v_lun0861.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「浴衣にかぎらず、和服を着る時は下着をつけてはいけないと覚えておけよ。郷に入りては郷に従えだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_09.png"]
昔はそういうこともあったけど、今は普通につけるっていうけど……瑞穂様はどうしてるんだろう。いや、普通に着けてるだろうな。
[p]
[voice storage="data1/ボイス/v_ufj0504.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ということは……瑞穂はいつも着物を着る時……な、なんてギリギリなんですの」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_08.png"]
[voice storage="data1/ボイス/v_miz0456.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「着物の帯は、しっかり結べば簡単に取れたりしないわよ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
……あれ。今の口ぶりだと、まるで下着をつけてないと言わんばかりのような……。
[p]
[voice storage="data1/ボイス/v_min0863.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「瑞穂は着付けが大変そうだね。帯で段差がつかないように、布を入れたりするんでしょ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_01.png"]
[voice storage="data1/ボイス/v_miz0457.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい。押さえつけなければいけないから、少し苦しいけれど……慣れれば平気よ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data1/ボイス/v_ufj0505.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……そういう衣服なら、確かに私のような体型より、瑞穂の方が似合うのでしょうね」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_02.png"]
ユルシュール様は今のやりとりに思うところがあったのか、瑞穂様をじっと見やった。
[p]
[voice storage="data1/ボイス/v_miz0458.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ユーシェの場合は、私よりもっといっぱい布を入れないといけないわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_00.png"]
[voice storage="data1/ボイス/v_ufj0506.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ。衣服によっては、むやみにメリハリがあっても良くないですわね。失言を謝罪します」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
[voice storage="data1/ボイス/v_miz0459.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「いいえ、気にしないで。ユーシェみたいなスタイルは、洋服がすごく似合うから、それが羨ましいわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
二人が和やかに話している横で、ルナ様は自分の胸を見下ろして小さくため息をついていた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
[voice storage="data1/ボイス/v_lun0862.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……朝日、胸が大きいと気が大きくなるのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_05.png"]
[voice storage="data11/ボイス/v_asa1711.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ど、どうなんでしょう……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_min0864.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ルナは着物着たりする？　行事のときとか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]
[voice storage="data1/ボイス/v_lun0863.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ、必要なときはな。予想通りによく似合うぞ、私は胸が無いからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
ルナ様はやけになったように言い放ち、ティーカップを持ち上げて紅茶を口に運ぶ。謙遜しているけど、しっかりあると思うんだけど。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_00.png"]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_09.png"]
[voice storage="data1/ボイス/v_min0865.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、そろそろ時間だ。みんなー、西の空にちゅーもーく！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]
湊に言われて、揃って西の方を見る。すると……。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_07.png"]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_00.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[playse storage="data5/効果音/se_花火大会.ogg" channel="1"]
濃紺の夜空に、色鮮やかな光が瞬く。それは過ぎ去る季節を彩る、夏の華。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30c.png"]
音が遅れて届いてくる。合計で一万二千発という花火が、絶え間なく打ち上がり始める……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_min0866.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わぁ……さすがにちっちゃいけど、結構くっきり見えるね。音も聞こえてくるし」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg01c.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_00.png"]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
[voice storage="data1/ボイス/v_ufj0507.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「あの白い花火が良いですわね。何かインスピレーションを与えてくれそうですわ」
[p]
[voice storage="data1/ボイス/v_lun0864.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あれは枝垂れ柳と言うんだ。あっちの黄色いのが菊、赤いのが牡丹だな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_ufj0508.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんだかんだ言って詳しいじゃありませんの」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun0865.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何かでついでに見ただけだ。別に好きじゃない」そう言うルナ様を見て、みんなが笑う。けれどルナ様は気を悪くするでもなく、微笑んで花火を見やる。
[p]
[playse storage="data5/効果音/se_花火大会.ogg" channel="2"]
[voice storage="data1/ボイス/v_hok0141.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「花火を見た時だけは、さしもの私も『鍵屋、玉屋』と言いたくなります』」
[p]
[faceimg file="北斗/HOK_F_0_0_04"]
[voice storage="data1/ボイス/v_sbj0067.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ジャパニーズ・粋というものですか。かーぎやっ、たーまやっ」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_04"]
[voice storage="data1/ボイス/v_nan0127.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「リズムが後乗りになってる。普通にかぎや、たまやでいい」
[p]
[faceimg file="名波七愛/NAN_F_0_0_01"]
[voice storage="data1/ボイス/v_yat0197.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「後乗り？　最近の若い子は、すぐに知らない言葉を使うんだから……」
[p]
[faceimg file="山吹八千代/YAT_F_0_0_03"]
様子を見に出てきた八千代さんも加わって、他の勤め人のメイドさんも庭に出てくる。花火見物はこれで、屋敷をあげての一大イベントになった。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[stopse channel="1"]
色とりどりの花火が上がり続けている。二時間ほど続くそうだけど、お風呂もあるからそんなに長くは……、
[p]
[voice storage="data11/ボイス/v_asa1712.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……あ……」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
いつの間にか手を繋がれている。隣を見ると、しばらく静かにしていた瑞穂様が、何も言わずに僕の手を取っていた。
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_0_10.png"]
彼女は微笑むけれど、何も言わない。このままで居て欲しいという気持ちが伝わってくる。
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_3_2_00.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[stopse channel="2"]
[image layer=0 page=back storage="data2/画像/bg/bg30c.png"]
夏は花火、秋には月を、そして冬は白雪。
[p]
[image layer=11 page=fore storage="data2/画像/effect/白加算.png"]
[playse storage="data5/効果音/se_花火大会.ogg" channel="1"]
……お屋敷の皆と一緒に、季節の移り変わりを感じる。それが僕には、心から嬉しいことだと思えた。
[p]
[layopt layer=11 page=fore visible=false]
もう一度桜の季節がやってきた時にも、一緒に居られますように。そう、花火に願いをかけてしまうほどに。
[p]
[cm]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=1 page=fore visible=false]
[stopse channel="1"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" clear="def"]
[stopbgm]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/H09_01A.ks" target="*MAIN"]
