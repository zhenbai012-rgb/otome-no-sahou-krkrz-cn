; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"愛の巣に届く激励のお便り\"|\"１１月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/Y11_05A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
[cm]
お風呂から上がったあとは、湯冷めしないように早く休む。桜屋敷にいた頃よりも夜は冷え込んで、僕らは布団の中で身を寄せ合っていた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=0 page=back storage="data2/画像/ev/min10a.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data1/ボイス/v_min6697.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「明日からお仕事だね。ゆうちょ、一緒に頑張ろうね。私、早起きしてお弁当作るから」
[p]
[msgshow]
[voice storage="data14/ボイス/v_yuu1489.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕も一緒に作るよ。二人で暮らしていくんだから、家事は全部分担しよう」
[p]
[voice storage="data1/ボイス/v_min6698.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そんなこと言っといて……ゆうちょ、私がうかうかしてたら全部やっちゃいそう」
[p]
[voice storage="data14/ボイス/v_yuu1490.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お屋敷での生活習慣が身についちゃったからね。掃除洗濯、買い物と炊事は常に頭にあるんだよ」
[p]
[voice storage="data1/ボイス/v_min6699.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふふっ……ゆうちょ、立派にメイドさんしてたもんね。七愛も感心してたよ、私と二人のときに」名波さんは僕の目の前じゃああだから、甘いところは見たことない……湊の僕への心情を考えてくれた部分はあるだろうけど。褒められていたことは素直に嬉しい。屋敷の話題が出ると、湊は少し申し訳なさそうにする。今はまだ、気にせずにいられなくても無理はない。
[p]
[voice storage="data1/ボイス/v_min6700.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「巻き込んじゃってごめん……ゆうちょは、まだみんなと一緒に勉強できたのに」
[p]
[voice storage="data14/ボイス/v_yuu1491.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ううん。僕は全然後悔してないし、これからすることもないよ」僕は湊の頭を撫でてあげながら言う。いつも気丈な彼女が、今はどこかあどけなく、子供のように不安げに見えるから。
[p]
[voice storage="data14/ボイス/v_yuu1492.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「仕事、全力で頑張るよ。大変かもしれないけど、一緒に頑張っていこう」
[p]
[image layer=0 page=back storage="data2/画像/ev/min10b.png"]
[voice storage="data1/ボイス/v_min6701.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ゆうちょ。ありがとう」大蔵の力を頼れば、もっと効率的なお金の稼ぎ方は幾らでもある……けれど、今必要なのは、僕と湊のふたりで自立するだけの収入を得ることだ。
[p]
[voice storage="data14/ボイス/v_yuu1493.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕……この小さな部屋でも、自分の城を持てて嬉しいんだ」
[p]
[voice storage="data14/ボイス/v_yuu1494.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「今までの環境は恵まれてたけど、どこか甘えがあったと思う。男として湊を幸せにするって、胸を張って言うことが出来る状態じゃなかった」
[p]
[voice storage="data14/ボイス/v_yuu1495.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「こうして二人で暮らせてるのも、ルナ様の援助のおかげで……僕の力じゃない。だから、彼女に貰った資金を戻して、そのまま残せるくらいに頑張ろうと思う」
[p]
[voice storage="data1/ボイス/v_min6702.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「この状況で貯金するんだ……お給料、二人合わせてもそんなにないかもだよ？」
[p]
[voice storage="data14/ボイス/v_yuu1496.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「無理をするって言ってるわけじゃないよ。町の人たちが優しくしてくれるからこそ、甘えずに自活していきたい」
[p]
[voice storage="data1/ボイス/v_min6703.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……私もそう思う。お父さんが町の人に慕われてるからって、頼りきりじゃいけないよね」
[p]
[voice storage="data14/ボイス/v_yuu1497.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いつかはこうやって、独り立ちしなきゃいけなかったんだ。卒業まで服飾の勉強を続けるつもりでいたけど、それが永久に出来なくなったわけじゃない」
[p]
[voice storage="data14/ボイス/v_yuu1498.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……どういう形でも、庇護を離れて生きるっていうふんぎりをつけられたのは、湊のお陰だよ。ありがとう」
[p]
[image layer=0 page=back storage="data2/画像/ev/min10c.png"]
何度も口にした感謝の言葉……それはひとつずつ積み重なり、不安を消していく。湊の頬から涙がこぼれる。彼女は目元を拭いながら、心のうちを伝えてくれた。
[p]
[voice storage="data1/ボイス/v_min6704.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……私こそありがとう。ううん、ありがとうじゃ足りない」
[p]
[voice storage="data1/ボイス/v_min6705.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……私、ゆうちょのこと幸せにするから。幸せに出来るように、頑張るから」
[p]
[voice storage="data1/ボイス/v_min6706.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「こんな状況で何言ってるんだって思うだろうけど……ゆうちょを不幸にしたら、一緒になった意味がないから」
[p]
[voice storage="data14/ボイス/v_yuu1499.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕は湊がいたら、それだけで幸せだよ。何があっても、それだけは忘れないで」
[p]
[voice storage="data1/ボイス/v_min6707.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……うん。私もゆうちょが居たら、それだけで……ふぁぁ……」
[p]
[voice storage="data14/ボイス/v_yuu1500.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あはは……眠くなってきちゃったんだ。おやすみ、湊」
[p]
[voice storage="data1/ボイス/v_min6708.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょの話聞いてたら、安心して……ぐっすり寝られそう……」
[p]
[voice storage="data1/ボイス/v_min6709.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……おやすみ……すぅ……」
[p]
[image layer=0 page=back storage="data2/画像/ev/min10d.png"]
湊は目を閉じて、寝息を立て始める。僕は彼女の頭をそっと撫でて、近くでその寝顔を見つめていた。兄さまや大蔵の人たちには若さ故の過ちと言われるかもしれないけど、精一杯湊と二人でやってみせる。……そういえばなかなかりそなに連絡するタイミングがなかったな。と思って携帯を見やると、メールの着信ランプが点滅していた。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg21d.png"]
枕元の携帯を手に取り、湊を起こさないようにメールを開く……すると、軽く１０件を突破していた。そのうちのひとつ、『兄が家を出たと聞いて』というりそなの題名のメール……どんなことが書いてあるのか、だいたい想像はついていた。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
[voice storage="data1/ボイス/v_res6001.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ルナちょむの家を出たって何ですか。正体バレもして、おかげで私はルナちょむにさんざん釘を刺されました。針のむしろです」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[voice storage="data1/ボイス/v_res6002.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そういえば兄とおそろいのピンクッションを作りました。私もこれで入学準備万端です。とか思っていたら何ですかこの展開は」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[voice storage="data1/ボイス/v_res6003.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ミナトンと恋人になって家を出たとか、私に黙ってなんですか、兄は私を妹だと思っていないんですか？　人を人とも思わぬ仕打ちという意味です」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_09"]
耳が痛い……というか、僕は妹に対してまったく筋を通さなかったからな。驚くくらい薄情に思われても無理はない……明日にでも電話して謝らないと。
[p]
[voice storage="data1/ボイス/v_res6004.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「しかし休学ということでちょっと安心しました。退学したら、兄と一緒の学院に行けません」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_02"]
[voice storage="data1/ボイス/v_res6005.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「私に出来ることがあるか分かりませんが……とりあえず、お金が無かったら仕送りするので、ひと段落したら会いに戻ってきてください」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_10"]
[voice storage="data1/ボイス/v_res6006.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「くれぐれもお願いします。というか駆け落ちということだったら、正直やってらんねえです＼（｀Д´）／」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_09"]
顔文字が思い切り怒っている……そうだ、りそなを一人にしておいて良いわけなかった。今さらに変な汗が背中を流れ落ちる。
[p]
[voice storage="data1/ボイス/v_res6007.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「無事ならメールくらい返してください、携帯を見守るお仕事も疲れましたので。私のお兄さまは、そんなに薄情ものでないと信じています」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
こんな時だけ『お兄さま』なんて……僕は頬をかきながら、メールの返信を打ち込み始める。
[p]
[playse storage="data5/効果音/se649a.ogg" channel="1"]
そうこうしているうちに、またメールが届く……こっちに来てから色々立て込んでて返せなかった。これはなかなか寝られそうにないな……。
[p]
[stopse channel="1"]
僕はりそなへの返信を送り終えて、次にルナ様のメールを開いた。
[p]
[voice storage="data1/ボイス/v_lun6581.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「おい、無事で着いたなら連絡くらいしろ。私の貸した２０万、耳をそろえて返すまで取り立てるからな」
[p]
[faceimg file="ルナ/LUN_F_2_2_08"]
給料としていただけたんじゃなかったんですね……ええ、ルナ様ならそういうこともあるかと思ってました。……なんてことはなくて、ルナ様なりの優しさだと思いたい。でもこの場合、『ちゃんと返します』って返信するしかないな。次はユルシュール様だ。
[p]
[voice storage="data1/ボイス/v_ufj6468.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日、湊、お元気ですか？　私は変わらず美しいです。貴女たちも大変だと思いますが、いつでも心は美しくないといけませんわよ──美るしゅ～る」
[p]
[faceimg file="ユルシュール/UFJ_F_2_0_00"]
……何だろうこの、ルナ様の香りのするメールは。けれど文面自体は、おそらくユルシュール様の言葉を聞き取って打ち込んだものだろう。ありがとうございます、ユルシュール様もお元気で、なんて無難な文面を返しておく。次は……瑞穂様だ。
[p]
[voice storage="data1/ボイス/v_miz6069.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「拝啓　元気にしている？　私はね、朝日がいなくなってから、つがいを失ったおしどりのように元気がないの」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_2_0_03"]
[voice storage="data1/ボイス/v_miz6070.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「いつもあなたのことを考えては、ため息をガラスに吹きかけて絵を描いてるわ。↓こんな感じ」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_2_1_02"]
瑞穂様……窓ガラスのくもりで山水画を描くのは、才気煥発にも程があります。
[p]
[voice storage="data1/ボイス/v_miz6071.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そのうちお休みを取ってそっちに行こうかなと思っているけど、朝日も帰ってこられるならいつでも来て。そう、次の日曜日にでも。一緒に原宿のアイドルショップに行きましょう？」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_2_1_00"]
[voice storage="data1/ボイス/v_miz6072.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、あなたが男の人だっていっても、私の前では女装をしてもらわないと困りますから。あしからず」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_2_1_03"]
……それでいいのなら、僕は東京に戻るときは女装をしよう。もちろん、湊の気持ちを一番に考えるけれど。他にもいっぱい来てる……割愛するのはなんだから、メイドのみんなの中から名波さんのものを選んで開いた。怖いけど、見ないほうがもっと不安だ……過激なことが書いてありませんように。
[p]
[voice storage="data1/ボイス/v_nan6154.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「大蔵遊星、君は蜘蛛の糸という話を知っているかい？」
[p]
[faceimg file="名波七愛/NAN_F_0_0_06"]
[voice storage="data1/ボイス/v_nan6155.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「私があなたにそれを垂らしたなら、途中まで登ったところでハサミで切る。奈落に落ちろ」
[p]
[faceimg file="名波七愛/NAN_F_0_0_07"]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se149.ogg" channel="1"]
……考えすぎかもしれないけど。名波さんはもしや、女性の勘で僕と湊が男女の関係になったことを察しているのでは……と思うと、この文面も無理はないと思える。しかしそれだけで終わらず、文章が下にスクロール出来た。そして出てきたのは……。
[p]
[voice storage="data1/ボイス/v_nan6156.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「子供作ったりするなよ、お嬢様はまだ若いんだ、お前と違って将来あるんだ。お嬢様の優しさに甘えて中途半端なことしたらただじゃすまさない」
[p]
[faceimg file="名波七愛/NAN_F_0_0_08"]
[fx kind="effect" file="effect/effect01" motion="横衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
……名波さんと分かりあえるかと思っていたけれど……湊を思っているという意味では、気持ちを共有できそうな気がしたけれど。今さら理解するのもなんだけど、名波さんは僕のことが嫌いだ……それは仕方がない。僕は生まれてから一番、メールの返信に悩むことになりそうだった。
[p]
[fx kind="effect" file="none"]
[stopse channel="1"]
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
[jump storage="scenario/本編/Y11_05A.ks" target="*MAIN"]
