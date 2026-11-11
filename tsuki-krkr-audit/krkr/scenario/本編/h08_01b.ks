; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"プール際のヴィーナス\"|\"８月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H08_02A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg30a.png"]
[playbgm storage="data1/音楽/bgm04.ogg"]
前に、皆で行ったプール。瑞穂様は僕らと勉強する前には、そこを二時間貸し切りにする予約を取り付けていた。
[p]
[playse storage="data5/効果音/se_プールの環境音01.ogg" channel="1"]
二度目の水着……もう慣れたとはいえ、やっぱり人の目に触れるのは恥ずかしい。
[p]
[voice storage="data1/ボイス/v_miz0374.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、こっちに来て。基本的なポーズを説明するわね」
[p]
[voice storage="data11/ボイス/v_asa1556.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ポーズ……っていうと、やっぱりアイドルの？」
[p]
[voice storage="data1/ボイス/v_miz0375.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ、写真集などでは定番になっているから、見たことはあると思うわ」瑞穂様は言って、プールサイドに座る。僕は正直なところ、すでに正面から見られなかった。というかうちのお屋敷に、水着姿を正面から見て平静で居られる人は一人もいない。中でも瑞穂様は……。
[p]
[voice storage="data1/ボイス/v_miz0376.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……少し恥ずかしいけれど、アイドルの基本です。朝日も後で同じようにしてね」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/ev/miz05a.png"]
[stopbgm]
[image layer=11 page=fore storage="data2/画像/effect/白加算.png"]
[playse storage="data5/効果音/se_キラキラ.ogg" channel="2"]
瑞穂様はぺたんと女の子座りをして、僕のほうに微笑みを向けてきた。
[p]
[position layer=12 page=fore left=400 top=320]
[image layer=12 page=fore storage="data2/画像/ev/miz05a.png"]
[cm]
[layopt layer=11 page=fore visible=false]
[position layer=12 page=fore left=1280 top=600]
[image layer=12 page=fore storage="data2/画像/ev/miz05a.png"]
あまりにも眩しくて、一瞬思考が止まってしまう。本物のアイドルも顔負けの、水際のヴィーナスがそこにいた。
[p]
[stopse channel="2"]
[voice storage="data1/ボイス/v_miz0377.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「こうして上目遣いにするのが定番だけど……どうかな？」
[p]
[layopt layer=12 page=fore visible=false]
[stopbgm]
[voice storage="data11/ボイス/v_asa1557.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、えっと……その……あのっ」人は感動しすぎると何も言えなくなってしまう。賞賛するにも、言葉が足りないときがあるからだ。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz0378.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私も見よう見まねでやっているから……おかしくても、笑わないでね」
[p]
[voice storage="data11/ボイス/v_asa1558.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ。その……私なんかより、瑞穂にはずっとアイドルの素質があると思う。それくらい凄いです」
[p]
[voice storage="data1/ボイス/v_miz0379.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふっ……ありがとう、敬語を控えてくれて」
[p]
[voice storage="data1/ボイス/v_miz0380.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日も同じようにしてみてくれる？　二人で可愛く見えるように研究しましょう」可愛いとかそれ以前に……ボクは、水着を着るためにいろいろと締め付けているわけなんだけど。
[p]
[voice storage="data1/ボイス/v_miz0381.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「こういう角度はどうかしら……少し恥ずかしいけど、挑戦していかないと……」髪をかきあげながら、瑞穂様がはにかむ。彼女の目を見ていられなくて、視線が下にずれてしまう。そこにある、ルナ様が扇情的と表現した膨らみ。首筋から白い丘陵に流れるラインが、ため息がでるほど綺麗だった。
[p]
[voice storage="data11/ボイス/v_asa1559.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うっ……く……」どうやっても変化を抑えることが出来ない……無理やり抑えたところに痛みが走って、前にうずくまりそうになる。
[p]
[voice storage="data1/ボイス/v_miz0382.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日も気にしているの？」胸に視線を感じたのか、瑞穂様が尋ねてくる。僕は反射的につい、と目をそらした。
[p]
[voice storage="data1/ボイス/v_miz0383.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そっちじゃなくて、ウェストの方はどうかしら。ユーシェに言われて引き締めを頑張っているんだけど、やっと数ミリ絞れたのよ」
[p]
[voice storage="data11/ボイス/v_asa1560.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……は、はい。素敵なラインだと……い、いえ、なんといいますか……」ここに来た目的を考えると視線をそらすわけにもいかないし、見たら見たで、視線が瑞穂様の女性的な部分に吸い寄せられてしまう。
[p]
[voice storage="data1/ボイス/v_miz0384.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「出来るだけ可愛いものを選ぼうと思ったんだけど、サイズが少なくて……ちょっと地味かな？」
[p]
[voice storage="data11/ボイス/v_asa1561.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんなことは。すごく似合ってます」
[p]
[voice storage="data1/ボイス/v_miz0385.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう？　ありがとう……朝日も可愛いよ、すごく」親しげに話してくれる瑞穂様を見ているうちに、胸がずきずきと痛み始める。
[p]
[stopbgm]
[playse storage="data5/効果音/se828.ogg" channel="1"]
……親友になったのに。僕はすでに、最大の裏切りを犯している……本当に良かったのか、これで。瑞穂様がこんなに無防備な姿を見せてくれてるのは、僕のことを信用しているからだ。それにしたって……なんて学生離れした体型をしてるんだろう。胸ってこんなに大きくなるものなんだ……。
[p]
[voice storage="data1/ボイス/v_miz0386.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ……朝日？　顔が真っ赤になってきてるみたい……」
[p]
[voice storage="data11/ボイス/v_asa1562.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……す、すみません。こういうシチュエーションに慣れてないので……女性同士といえど、照れてしまっています」
[p]
[voice storage="data1/ボイス/v_miz0387.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう？　朝日だってすごく素敵なのに……恥ずかしがらなくてもいいよ？」微妙に会話がすれ違っている……瑞穂様は、僕が水着姿を恥ずかしがってると思ってるんだ。実際は人に言えないような痛みに襲われながら、何とか平静を保とうとしてるだけだったりする。ここでバレたら僕は死ぬしかない……。
[p]
[voice storage="data1/ボイス/v_miz0388.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「暑いのなら、水に一度浸かった方がいいと思うわ。一緒に入りましょう」瑞穂様が身体を起こして、こちらに手を伸ばそうとする。その瞬間、彼女のビキニに収まった豊かな胸が、ぱちんと弾けるように大きく揺れた。
[p]
[stopse channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=11 page=fore storage="data2/画像/ev/miz05b.png"]
[voice storage="data1/ボイス/v_miz0389.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「きゃぁっ……！」
[p]
[position layer=11 page=fore left=800 top=400]
[image layer=11 page=fore storage="data2/画像/ev/miz05b.png"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[voice storage="data11/ボイス/v_asa1563.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「（きゃぁぁっ！）」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
女の子みたいな悲鳴を出すのが申し訳なくて、なんとか押し殺す。頭が真っ白になったまま、ボクは目を見開いて眼前の光景に釘付けになる。
[p]
[fx kind="effect" file="effect/effect01"]
[layopt layer=11 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/ev/miz05b.png"]
[playbgm storage="data1/音楽/bgm20.ogg"]
[stopse channel="1"]
そんな、胸が大きすぎてビキニが取れるなんて……考えられない。きゅうくつな中に、弾力のあるものが収まっていたらそうなることもあるのか……。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/miz05c.png"]
[voice storage="data1/ボイス/v_miz0390.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ご、ごめんなさいっ……まさかこんなに急に取れるなんて。きつく結んだはずだったんだけど……っ」
[p]
[voice storage="data11/ボイス/v_asa1564.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいっ、いいぇぇっ！　おおっ、お気になさらずっ……じゃ、じゃなくてっ」
[p]
[voice storage="data1/ボイス/v_miz0391.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ど、どうしましょう……朝日、ひもを結んでくれますか？　私はこうやって押さえているから」
[p]
[voice storage="data11/ボイス/v_asa1565.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「みみっ……みっ、みっ……」見えてます……なんて言葉に出来ない。もう女物の水着を着てる苦しさなんて、忘却のかなたに飛んでいった。痛みなんて通り越してしまった……この窮地を乗り越えたら、もう怖いものなんて何もない。いろんな意味で、極限のピンチを迎えている。
[p]
[voice storage="data1/ボイス/v_miz0392.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ど、どうしたの？　そんなに前かがみになって……お腹が痛いの？」
[p]
[voice storage="data11/ボイス/v_asa1566.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「すみません、少しだけ待って……うぅ……」まさに地獄絵図だ……情けない。視界に入った桃色の部位が、頭に刻み込まれて消えてくれない。耐えるんだ、僕は今小倉朝日なんだ。女の子だから痛くない、存在しないものが痛いわけがない。僕は女の子、女の子、女の子……女の子！
[p]
[cm]
[fx kind="effect" motion="フラッシュ"]
[playse storage="data5/効果音/se131.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1567.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂、ちょっとじっとしていてください。すぐに結び直します」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz0393.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お、お願い……と言いたいけど、朝日、顔色が悪いみたい。無理はしないで、もう少し落ち着いてからでいいから」
[p]
[voice storage="data11/ボイス/v_asa1568.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいえ、一刻も早く結び直さないといけません」自己催眠をかけることに成功した僕は、ひたすら使命感に燃えていた。北斗さんに瑞穂様のことを頼まれた以上、情けないことは言っていられない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
僕は後ろに回って、瑞穂様の水着の紐を手に取ったところで目を閉じた。そして元通りに結び始める。
[p]
[voice storage="data11/ボイス/v_asa1569.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「蝶結びでいいんですよね……私、得意ですから」
[p]
[voice storage="data1/ボイス/v_miz0394.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んっ…もう少し引っ張っても大丈夫。そうでないと、また外れてしまうから」
[p]
[voice storage="data11/ボイス/v_asa1570.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい……これくらいで……」
[p]
[cm]
[playse storage="data5/効果音/se103.ogg" channel="1"]
[stopse channel="1"]
水着の紐を引っ張ると、間接的に弾力が伝わってくる。その時点で僕の理性にヒビが入った。
[p]
[fx kind="effect" file="effect/effect01" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se138.ogg" channel="1"]
瑞穂様と一緒にいると、僕は否応なく自分の性別を思い出させられる。女の子らしくなんて、夢のまた夢だ。
[p]
[stopse channel="1"]
緊張のあまりに手の感覚が麻痺する。僕は感覚のない指先をなんとか動かして、蝶結びを成し遂げた。
[p]
[stopbgm]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/ev/miz05a.png"]
[voice storage="data1/ボイス/v_miz0395.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありがとう、朝日。これなら、もう取れたりしないと思うわ」
[p]
[playbgm storage="data1/音楽/bgm52.ogg"]
[voice storage="data11/ボイス/v_asa1571.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ど、どういたしまして……瑞穂は、海に行くときはワンピースの方が良さそうですね」
[p]
[voice storage="data1/ボイス/v_miz0396.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そもそも不特定多数の人が居るところでは、恥ずかしくて水着なんて着られないわ。男性がいたりしたらもってのほかだから」それほど恥じらい深い瑞穂様が、アイドルの心得を指導するために身体を張るなんて……なんてことをさせてしまってるんだ、僕は。……正直を言うと、なんて幸せなんだろうとも思ってしまう。女の子の水着姿が嫌いな男なんて、居るわけないじゃないか（開き直り）。
[p]
[voice storage="data1/ボイス/v_miz0397.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「さあ、朝日も同じようにして。視線を浴びても、表情を強張らせずに……アイドルは、いつも笑顔でないと」
[p]
[voice storage="data11/ボイス/v_asa1572.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい……それでは、失礼します。このような形でしょうか」瑞穂様の前で、同じようにポーズを取ろうとする……しかし女の子座りは、僕の骨格では難易度が高かった。
[p]
[voice storage="data1/ボイス/v_miz0398.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「まあ……朝日は意外と身体が固いのね。これから毎日、私と一緒に柔軟体操をしましょうか」
[p]
[voice storage="data1/ボイス/v_miz0399.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「身体は、柔らかい方が色んなポーズを取れるし、良いと思うの。怪我もしにくくなるし」
[p]
[voice storage="data11/ボイス/v_asa1573.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「すみません、カチカチで……お酢を飲んだりするといいって本当でしょうか」
[p]
[voice storage="data1/ボイス/v_miz0400.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お酢は健康には良いけれど、直接身体を柔らかくするということはないわ。日々の積み重ねが必要なのよ」
[p]
[voice storage="data1/ボイス/v_miz0401.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「では……早速、基本的な柔軟からやってみましょう。朝日、開脚してそこに座って」
[p]
[voice storage="data11/ボイス/v_asa1574.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「開脚……っ！？」
[p]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
そんな姿勢を取ったら、さすがに……幾らなんでも、もう限界じゃないかな。あ、泣きたくなってきた。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz0402.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「大丈夫よ、少しずつ負荷をかけていくから。痛い思いはさせないわ」涙目の僕を見て、瑞穂様はしっかり勘違いをしていた。痛いといえば痛いけど、それより正体がバレる方が痛い。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30a.png"]
無常にも瑞穂様は立ち上がって、僕の後ろに回った。そして促されるままに僕は足を広げて、股割りの姿勢を取る。足は１２０度くらいしか開いてない。
[p]
[voice storage="data11/ボイス/v_asa1575.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「み、瑞穂っ……だめ、これ以上は……無理……」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se124.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0403.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「これは開かなさすぎね……もう少し頑張って開いてみましょうか。ゆっくりいきます」瑞穂様が後ろから、僕の両方の太ももの内側を持ってゆっくり足を広げる。痛いのは勿論のこと、この姿勢は……。
[p]
[voice storage="data11/ボイス/v_asa1576.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……あ、当たってる……当たってます、瑞穂、胸っ……」
[p]
[playse storage="data5/効果音/se103.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0404.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ストレッチだから仕方がないわ。もう少しだけ広げて、そこで終わりにしましょう」
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1577.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うっ……うぐ……も……もう……」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se124.ogg" channel="1"]
もう駄目だ……股関節は悲鳴を上げているし、隠しているところも限界だ。沢山の限界が重なると、人は果たしてどうなるのだろう。もはや他人ごとだ。
[p]
[voice storage="data1/ボイス/v_miz0405.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、朝日……身体が震えてきてるけど、大丈夫？　もうちょっとだから、我慢してね……えいっ」
[p]
[playse storage="data5/効果音/se103.ogg" channel="1"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1578.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひ……ひぎっ……」
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se103.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0406.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ひぎ？」
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1579.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ひぎぃぃぃぃぃっ！」
[p]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopse channel="1"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg02b.png"]
[playbgm storage="data1/音楽/bgm11.ogg" vol="100"]
柔らかいものが後ろから迫ってきて、背中に押し付けられる。僕は前に押され、股を割られて悶絶する。……そんな夢を見ていた。いや、夢じゃないけど。
[p]
[voice storage="data1/ボイス/v_hok0088.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「朝日、帰ってきてからずっとそうしていますが……どうしたんです？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa1580.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……だ、大丈夫です。瑞穂様は、どうされていますか？」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
僕は悶絶してからよく覚えてないんだけど、なんとなく瑞穂様に優しくしてもらった気はする。そして、どうにか正体もばれずに済んだ。
[p]
[voice storage="data1/ボイス/v_hok0089.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「びっくりするほど朝日の身体が固いから、少しずつ柔らかくしてあげたいと……情熱を燃やされておりました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa1581.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですか……すみません、お世話をかけてしまって」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_hok0090.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「柔軟性は体質によるものもありますしね。瑞穂様は足が垂直に上がるほど柔らかいのですが、特に訓練はされていません」
[p]
[voice storage="data11/ボイス/v_asa1582.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「すごいな……やっぱり、瑞穂様の方がアイドルに向いていると思います」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_hok0091.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「花之宮は旧華族の流れを汲む家柄ですから、お嬢様がアイドルになるというのは、現実的に許されないことです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_02.png"]
[voice storage="data1/ボイス/v_hok0092.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「瑞穂様がこちらのデザイナー学院を志望されたのも、アイドルに興味を持つことにご両親が反対されたからなのですよ」
[p]
[voice storage="data11/ボイス/v_asa1583.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……そうだったんですか」
[p]
[faceimg file="朝日/ASA_F_5_0_11"]
僕は瑞穂様のアイドル好きを、趣味の一環として捉えていたけど……そのために家を出るなんて、並々ならぬ覚悟があってのことだ。
[p]
[voice storage="data1/ボイス/v_hok0093.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「瑞穂様は和装にアイドル衣装の要素を取り入れて、見事に賞を取りました」
[p]
[voice storage="data1/ボイス/v_hok0094.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「それでもご両親は理解を示されない。花之宮の名前に瑕をつけるようなことはしてくれるなと、瑞穂様に言ったのです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
ルナ様も、家の反発を受けている……ファッションっていうものに対して、保守的な家は理解を示しにくいってことだろう。
[p]
[voice storage="data1/ボイス/v_hok0095.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「瑞穂様は少しだけ猶予が欲しいとおっしゃいました。最終的に家の指示に従うとしても、それまで時間が欲しいと」
[p]
[voice storage="data11/ボイス/v_asa1584.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「学院にいるうちに結果を残して、ご両親を説得したいということですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_hok0096.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……そこまでは伺っておりません。私は、一介の従者ですから」
[p]
[voice storage="data1/ボイス/v_hok0097.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ご両親の考えを変えることは難しい。伝統とは、一代で容易に変化させて良いものではありません」長く続いている花之宮の家。瑞穂様は、歴史と伝統をそのまま引き継ぐことを望まれている。そして彼女は、最後にはその期待に添おうとするんだろう。彼女の夢が、違う方向を向いていたとしても。
[p]
[voice storage="data1/ボイス/v_hok0098.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「しかし瑞穂様の情熱が、いつかご両親の心を動かすこともあるやもしれない。人生とは流転するものです」
[p]
[voice storage="data11/ボイス/v_asa1585.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……北斗さんは、どうなると良いと思っているんですか？　不躾ですが、聞かせてください」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_hok0099.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「新しいことをするには風当たりが強くなりますが……瑞穂様なら、それを乗り越えられると信じております」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa1586.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私もそう思います。瑞穂様は、もう最初の階段を登っていますから」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_hok0100.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「そうです。ここからは、皆で一緒に階段を上がっていくのですよ……少なくとも、１２月のショーまでは」
[p]
[image layer=1 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa1587.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。自信がないなんて言ってられないですね、もう」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_hok0101.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「その意気です。ショーにはテレビ局も入りますから、一気にあなたの知名度が全国区になる可能性もありますよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa1588.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「と、とにかく……身体を柔らかくしようと思います。物腰ももう少し、お淑やかにしたいですし」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_hok0102.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「キャラクター性もアイドルの武器の一つですよ。どうですか？　先住民系アイドルというのは」
[p]
[voice storage="data11/ボイス/v_asa1589.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうでしょう……日本に前例があったでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_hok0103.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「よろしければ部屋にお邪魔して、一晩中でも我が部族のことをお話しますよ。あなたとなら語り明かせそうだ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa1590.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい……北斗さんにお時間がある時に、ぜひ聞かせてください」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_hok0104.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「さっそく一つお教えしましょう、我が部族の別れの挨拶です。ハコネ！」
[p]
[voice storage="data11/ボイス/v_asa1591.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「箱根？　外国の部族なのに箱根ですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_hok0105.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ふふっ……あなたならそう言ってくれると思っていました。偶然、我が国の箱根と発音が同じなのですよ」僕のリアクションが満足だったのか、北斗さんはとても嬉しそうにしている。ハコネか……。
[p]
[voice storage="data11/ボイス/v_asa1592.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「教えてくれてありがとうございます。私はそろそろルナ様のところに戻りますね。えーと……ハコネ！」
[p]
[faceimg file="朝日/ASA_F_5_0_23"]
[voice storage="data1/ボイス/v_hok0106.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「まだ恥じらいがありますが、十分に荒野を吹く風を感じました。その調子ですよ、朝日」瑞穂様だけでなく、順調に北斗さんとも打ち解けられてるな……この調子だと、ルナ様に怒られてしまいそうだ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg08a.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
ルナ様は屋敷の窓から庭の方を見ていたそうで、僕と北斗さんが楽しそうに談笑しているように見えたらしかった。
[p]
[voice storage="data1/ボイス/v_lun0836.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今日はこれから夕食までデッサンをしようと思う。朝日、脱げ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1593.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_lun0837.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「返事はいいから脱げ。今すぐ脱げ。恥ずかしくても脱げ。むしろ恥ずかしがれ」
[p]
[voice storage="data11/ボイス/v_asa1594.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんなっ！　無茶苦茶じゃないですか！」
[p]
[faceimg file="朝日/ASA_F_5_0_17"]
[voice storage="data1/ボイス/v_lun0838.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が常識人だといつ言った？　何時何分何秒？　答えられないなら脱げ」
[p]
[voice storage="data1/ボイス/v_lun0839.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「瑞穂にアイドルとして調教されてきたんだろう。だったら脱ぎっぷりで女優らしさを見せてみろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_09.png"]
[voice storage="data11/ボイス/v_asa1595.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、アイドルと女優は近いようにも見えますけど、一朝一夕じゃどっちも身につきませんっ！」
[p]
[faceimg file="朝日/ASA_F_5_0_17"]
[voice storage="data1/ボイス/v_lun0840.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「減らず口を……私は不機嫌なときに言われる正論が一番嫌いだ。もういい、私がじきじきに脱がせてやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data11/ボイス/v_asa1596.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どどっ、どうしてそこまで脱がせたいんですかっ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_05.png"]
[faceimg file="朝日/ASA_F_5_0_17"]
[voice storage="data1/ボイス/v_lun0841.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そこに朝日がいるからに決まっている。りそなだってそう言うはずだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_09.png"]
ルナ様とりそながどれくらい本性を見せ合っているか分からないけど……確かにりそなも、そういう理不尽なことを言いそうだ。
[p]
[voice storage="data1/ボイス/v_lun0842.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私はひとつ気になっていたんだ、お前の胸が私より大きいのかどうか。見た目では実に微妙なところだからな」
[p]
[voice storage="data11/ボイス/v_asa1597.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わ、私は、例え小さめでも、ルナ様のスタイルにとても合っていらして、調和が……」
[p]
[faceimg file="朝日/ASA_F_5_0_15"]
[voice storage="data1/ボイス/v_lun0843.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「身分相応だと言いたいのか。今の君が何を言っても、もはや全部墓穴だと思うぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_3_2_08.png"]
[voice storage="data11/ボイス/v_asa1598.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなこと言ってませぇぇんっ！」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_14"]
[playse storage="data5/効果音/se136.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0844.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふぅ……まあいい、わかった。スカートをちょっと持ち上げて、太ももを出したところでデッサンさせろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1599.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うぅ……分かりました、それくらいでしたら」
[p]
[faceimg file="朝日/ASA_F_5_0_22"]
[voice storage="data1/ボイス/v_lun0845.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「パンツを見せて何がそれくらいだ、このビッチ。やはり瑞穂に調教されたな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_05.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1600.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それ以上言ったら泣きますよ！　今日はただでさえ涙腺がゆるいんですから！」
[p]
[faceimg file="朝日/ASA_F_5_0_14"]
[voice storage="data1/ボイス/v_lun0846.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「な、なんだ……変な脅し方をするな。泣きそうになるようなことがあったのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_07.png"]
僕は瑞穂様とのプールでの出来事を思い出す。恥ずかしい……穴があったら入ってしまいたい。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
[voice storage="data1/ボイス/v_lun0847.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「よく分からんが……あまり気に病むな。そのうちいいことがある、って私がなぐさめてどうする」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data1/ボイス/v_lun0848.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何か情緒不安定のようだから、とりあえず部屋で休め。夕食の支度は出来るか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_03.png"]
[voice storage="data11/ボイス/v_asa1601.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……大丈夫です。今日のメニューは、夏バテ防止にピリ辛にしようと思っています」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_lun0849.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「落ち込んでいても料理に関しては信頼出来るな。色々言って悪かった、君は優秀なメイドだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
ルナ様が心配してくれて、僕は何とか立ち直ることが出来そうだった。夕食の時は、なんとか瑞穂様と顔を合わせられそうだ……。
[p]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[stopse channel="1"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" clear="def"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/H08_02A.ks" target="*MAIN"]
