; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"近江でチャ☆チャ☆チャ\"|\"９月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U09_01B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="bg/月切り替わり画面_09月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[position layer=0 page=back left=0 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_00.png"]
[voice storage="data1/ボイス/v_min3387.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「今日から二学期だ！」
[p]
[playse storage="data5/効果音/se152.ogg" channel="1"]
湊は学院から離れた位置で力強く拳を握った。
[p]
[voice storage="data1/ボイス/v_min3388.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「間に合わなかった！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_07.png"]
[playse storage="data9/効果音/se907.ogg" channel="1"]
[voice storage="data1/ボイス/v_min3389.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私、服飾の学校とかって宿題なんてないと思ってた！」
[p]
[image layer=1 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_s_1_1_08.png"]
[voice storage="data1/ボイス/v_min3390.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それ以前にさ、この年になると、宿題って自動的に新学期前に終わるものだと思ってた！　どうしてまだ終わってないんだろう私！？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_06.png"]
[playbgm storage="data1/音楽/bgm50.ogg"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_nan3047.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「湊お嬢様、大丈夫です。七愛はいつもお嬢様の味方です。叱られる時も立たされる時も、屋敷へ戻って気まずい思いをする時も……」
[p]
[faceimg file="名波七愛/NAN_F_0_0_00"]
[voice storage="data1/ボイス/v_min3391.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちょ、みんな聞いてよ！　きのう八千代さんに『同じ屋敷に住む誼みとかありませんか？』って聞いたら『滋賀のお土産ありがとうございました。とても美味しかったです』ってぜんぜん関係ないこと言うんだよ！？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_03.png"]
[voice storage="data11/ボイス/v_asa3839.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。『一週間も帰省して遊んできたんだから、言い訳なんて通ると思うなよ』という関連付けで良いかと思います」
[p]
[faceimg file="朝日/ASA_F_1_0_03"]
[voice storage="data1/ボイス/v_min3392.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どうして瑞穂も帰省したのに、きちんと宿題終えたりするの！？　これじゃ私一人が悪者みたいだよね！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_05.png"]
[voice storage="data1/ボイス/v_miz3341.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日と、海とプールと水着と海とデートとホテルに行こうと思ってたから、帰省する前に済ませちゃった」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_0_04.png"]
[voice storage="data1/ボイス/v_min3393.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「夏は少女を雌へと変えるね！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_07.png"]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz3342.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でも実際には海はおろか、お祭りにも花火にも行けなかった……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_06.png"]
[voice storage="data1/ボイス/v_sbj3129.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「花美？」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_07"]
[voice storage="data1/ボイス/v_miz3343.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、酷い。いつも私の誘いを衣装製作があるからと言って断ってばかりで……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_03.png"]
[voice storage="data11/ボイス/v_asa3840.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません瑞穂様。ルナ様から期待をされていたもので」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
というより海とプールは無理。水着はとても神経を磨りへらされるので、もう着たくない。それとホテルも無理。
[p]
[voice storage="data1/ボイス/v_sbj3130.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「花美……それは新しい美のカタチ。『海岸に咲く全裸の美』……トレ・美アン」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_15"]
[playse storage="data5/効果音/se_花火大会.ogg" channel="2" vol="200"]
[playse storage="data9/効果音/se816.ogg" channel="1"]
[voice storage="data1/ボイス/v_min3394.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そういえば一学期のルナは期限を気にしてピリピリしてたけどさ。最近は言わなくなったね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_01.png"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_miz3344.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「言われてみれば、今朝は随分と穏やかだったような……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_02.png"]
[voice storage="data11/ボイス/v_asa3841.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「一週間も遅れているので、呆れられてしまったのかもしれません」
[p]
[faceimg file="朝日/ASA_F_1_0_12"]
製作は順調と言いがたかった。ルナ様に時間のことで何度か注意を受けたけど、厳守すべきは「質」だった。出来が悪くなるくらいなら、納得いくまで続けろとのことだった。つまり時間を気にしつつ、丁寧にやれってことだから……こちらも常に心掛けていることであって、実際にルナ様のチェックも厳しく、結果として進行は遅れてしまった。実力不足で申し訳ないことをしてしまった……それでもルナ様はイライラをぶつけてきたりはせず、注意をするときは冷静に、正しい言葉で指摘してくれた。だけど最近は、縫製のやり直しはあっても、ペースを上げろとは言ってこなくなってしまった……うう、申し訳ない。
[p]
[voice storage="data1/ボイス/v_min3395.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まあまあ、製作に関しては私たちの力不足もあるし。朝日一人が悩んだりすることでもないよ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_03.png"]
[voice storage="data1/ボイス/v_miz3345.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん。グループなんだから、問題は全員で共有していこう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_00.png"]
[voice storage="data11/ボイス/v_asa3842.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ありがとうございます」
[p]
[faceimg file="朝日/ASA_F_1_0_00"]
製作については誰も手を抜いてるわけじゃない。客人である彼女たちにいま以上の努力を求めることはルナ様でもできなかった。宿題ネタでテンションを上げていた湊もしんみりしてしまった。うーん……。
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_06.png"]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_03.png"]
[voice storage="data11/ボイス/v_asa3843.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「すみません、せっかくの学期始めですから、もっと明るくできればと思ったのですけど……」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
[voice storage="data1/ボイス/v_ufj3728.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうです！　もっと明るくいきましょう！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_04.png"]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_06.png"]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_06.png"]
みんながしんみりした中、ユルシュール様だけはご機嫌だった。
[p]
[position layer=1 page=fore left=240 top=0]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_06.png"]
[position layer=2 page=fore left=1040 top=0]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_06.png"]
[voice storage="data1/ボイス/v_ufj3729.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今年の夏休みはとても楽しかったです。東京探索もできましたし、ああ素晴らしいお休みでした！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[voice storage="data1/ボイス/v_min3396.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ううっ。ちくしょう、バイタリティは誰にも負けない自信があったのに。今年のユーシェの夏・充実っぷりを見てると、私も実家なんかに帰省してる場合じゃなかったぜ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_05.png"]
[voice storage="data1/ボイス/v_miz3346.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ユーシェは私たちの中だと、朝日とルナの次に製作もがんばっていたのにね」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_01.png"]
そう。ユルシュール様はルナ様と僕の扱いについて言い争ってから「では普段助けてもらっている分、今度は私が朝日を手伝います」と平日はみんなより二時間多く製作に参加してくれた。それでも土日は東京探索を欠かさず「Ｏ－ＭＡＴＵＲＩ」や「ＨＡＮＡ－ＢＩ」を存分に楽しんできたらしい。近所のカフェやスイーツの店も開拓していた。
[p]
[voice storage="data1/ボイス/v_min3397.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんかユーシェ夏休みはずっと楽しそうだったね！　いいことあった？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_00.png"]
[voice storage="data1/ボイス/v_ufj3730.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、とても。終生のホモを得たと言いますか、自分を高めるきっかけに出会ったと言いますか。ひととの交わりがこれほど大切だったのかと、目からおぼこが落ちたようでした。切羽詰ったというものですね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data1/ボイス/v_min3398.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「日本語に関してはライバルを見つけて切磋琢磨した方が良さそうだけどね！」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_2_04.png"]
[voice storage="data1/ボイス/v_miz3347.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「慣用句を三つも使って……ユーシェは本当に楽しそう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_00.png"]
その楽しさの原因は、今の話を聞くにどうも僕みたいだ。夏休み中、衣装製作で苦戦した時期以外は、ほぼ毎日ユルシュール様の部屋へ通ってたからなあ。その間に自信のある作品も幾つか生まれた。「ちょうど良いタイミングのコンテストがあれば、応募してみる」なんてことまで言っていた。特に「これ！」っていうデザイン画が二人の間で生まれたときのユルシュール様の笑顔は……本当に、見ていて清々しくなるくらい無邪気で、今みたいに、はしゃぎたくなる彼女の気持ちもわかる。
[p]
[voice storage="data1/ボイス/v_ufj3731.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「二学期も楽しくなる予感がします」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_04.png"]
[voice storage="data1/ボイス/v_min3399.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まずは宿題を切りぬけてから……だけどな！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_05.png"]
[stopbgm]
八千代さん……いや、山吹先生のお叱りを、果たして湊は無事に免れることはできるのだろうか。乞うご期待！
[p]
[cm]
[position layer=0 page=back left=0 top=$centery]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_00.png"]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[position layer=3 page=fore left=$right top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_00.png"]
湊が山吹先生に呼びだされた昼休み。僕たちは彼女の帰りを待って寛いでいた。
[p]
[playbgm storage="data1/音楽/bgm12.ogg"]
話題提供者として活躍する湊がいないと、わりと会話はまったりめの進行だった。今は瑞穂様の「今年は京都でこんなお寺に行きました」話のターン。
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_2_00.png"]
だけどその話も、聞き手が、旅行は好きでも参拝などは辛いルナ様、お寺と神社をごっちゃにしているユルシュール様だったせいか、いまいち盛りあがりに欠けた。僕は好きだったんだけどなあ。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_03.png"]
少し残念そうにした瑞穂様は、次の話題を探して考えこんでいる風だった。その間に僕は彼女のお土産の煎茶を煎れる。宇治の煎茶は舌にまろやかだった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_02.png"]
[voice storage="data1/ボイス/v_miz3348.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、そういえば……再来週には文化祭があるね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data1/ボイス/v_lun5050.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「文化祭……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_03.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_01.png"]
ルナ様はうんざり顔だった。
[p]
[voice storage="data1/ボイス/v_lun5051.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あの学院長様の行う文化祭だから、悪趣味ではあっても、それなりに楽しめるものだと期待していたら……はあ、ただのお祭り騒ぎだろう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
確かにあの兄が、模擬店やコンサートをよく許可したものだと思う。そういうの嫌いどころか、そもそも何故行うか理解すらできなそうなのに。それはルナ様も同じだった。もしかしてルナ様は、性格的にお兄様と近いものがあるんだろうか。
[p]
[voice storage="data11/ボイス/v_asa3844.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「初年度ですから展示するものもありませんし、仕方ないのだと思います。十二月にはフィリコレがありますから、衣装を用意するにもそちらの準備で手一杯ですし」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
[voice storage="data1/ボイス/v_lun5052.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だからと言って、喫茶店はないだろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
ルナ様は僕たちのクラスの出し物にも不満みたいだ。
[p]
[voice storage="data1/ボイス/v_lun5053.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「本音を言えば反対だったんだ。だけど私が反対すると、気を使う連中が教室内にいるだろう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
はい。半数以上は。
[p]
[voice storage="data1/ボイス/v_lun5054.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかもなんだ、メイド喫茶？　メイドなら本職がいるじゃないか。何の面白味もないだろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_03.png"]
[voice storage="data11/ボイス/v_asa3845.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、お客様は楽しまれるのではないかと」
[p]
[faceimg file="朝日/ASA_F_1_0_05"]
[voice storage="data1/ボイス/v_ufj3732.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私も楽しみです。古来より、王が平民の真似をして楽しむというお話は多いじゃありません？　下々に混じってみるのも良い趣向だと思います」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_04.png"]
[voice storage="data1/ボイス/v_lun5055.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私はやらないぞ……みんなに悪いから裏方は務めるが、もしウェイトレスも担当することになったら、朝日、君が代われ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data11/ボイス/v_asa3846.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「かしこまりました」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
ちょっとだけルナ様のメイド姿を見てみたいと思ったのは内緒だ。
[p]
[voice storage="data1/ボイス/v_miz3349.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日のメイド姿……ああ楽しみ。とても楽しみ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_09.png"]
[voice storage="data1/ボイス/v_lun5056.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君、毎日見てるだろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[voice storage="data1/ボイス/v_miz3350.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お屋敷と教室で見るのでは色々と違うから。ただ、朝日が男性に囲まれてしまわないかとても心配……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_02.png"]
そっか、男性も関係者の父兄だったり、たくさん来るんだ。それは少し心配……同性から見ると、女性にでは気付かない男らしい部分があるかもしれないし……来週は特に気を使って女の子らしくしよう。
[p]
[voice storage="data1/ボイス/v_ufj3733.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私も声を掛けられてしまうでしょうね！　それはもう多くのひとに！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[voice storage="data1/ボイス/v_lun5057.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「顔はいいからな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_miz3351.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「スタイルもいいし……あ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[voice storage="data1/ボイス/v_min3400.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ただいまどっせーい……」
[p]
[position layer=4 page=fore left=790 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_03.png"]
疲れきった顔の湊が帰ってきた。
[p]
[position layer=1 page=fore left=190 top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[position layer=2 page=fore left=490 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[position layer=3 page=fore left=1090 top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[voice storage="data1/ボイス/v_lun5058.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊、いいところへ戻ってきたな。ちょうど今、つまらない話題になりかけてたんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
[voice storage="data1/ボイス/v_ufj3734.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どうしてそんな酷いことを言うのです？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[voice storage="data1/ボイス/v_min3401.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いやー、こってりしぼられたー……普段から、食っちゃ寝食っちゃ寝してたのを見られてたのが痛かったー……遊びにも行ったし」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_06.png"]
[voice storage="data1/ボイス/v_min3402.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、や、でも太ってはないからね！？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_07.png"]
湊は特定の誰かを見ながらではなく、その場の全員に言い訳をした。普通に細いんだから、そんなこと思わないのに。
[p]
[voice storage="data1/ボイス/v_min3403.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たーはは、食っちゃ寝は言いすぎたかな！　でも食っちゃごろ寝、食っちゃごろ寝くらいはしてたかな？」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_03.png"]
[voice storage="data1/ボイス/v_miz3352.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「さぼってるようにも見えなかったけど？　何の課題が残ってたの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_01.png"]
[voice storage="data1/ボイス/v_min3404.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「デザイン画二十枚……」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_06.png"]
[voice storage="data1/ボイス/v_lun5059.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が夏休み中、一日に描いたデザイン画の平均的な枚数だな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
湊はその場に体育座りでしゃがみ込んだ。下着が見えているから、あまり教室ではやらない方が良さそう。あとで教えてあげよう。
[p]
[position layer=4 page=fore left=0 top=1670]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_06.png"]
[voice storage="data1/ボイス/v_min3405.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「一日一枚は守ろうとしたんだよ？　でもほら帰省したから？　そこからペース崩れちゃって、そのあともずるずると？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_1_03"]
[voice storage="data1/ボイス/v_ufj3735.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その枚数なら今日一日で終わるでしょう？　描けばいいのです」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_01.png"]
湊は体育座りをしたまま、とうとう横向きに床へ寝転んだ。目が民衆を率いる自由の女神のようになっていた（日本語訳：「あいつらやっつければいいんだよな？」）。
[p]
[voice storage="data1/ボイス/v_nan3048.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「この腐れ天才が。やればじゃねえよこっちもテメエ殺るぞ。自分にできることを当たり前に他人ができると思ってんじゃねえよクソスイス。天才だけど性格悪くてオホホ笑いって何時代の設定だ化石女が」
[p]
[font size="8:8"]
[faceimg file="名波七愛/NAN_F_0_0_08"]
[voice storage="data1/ボイス/v_min3406.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「もう私、ショー用にデザインした三枚のやつを宿題として提出しようかな……どうせもう使わないし」
[p]
[font size="24:24"]
[faceimg file="柳ヶ瀬湊/MIN_F_1_0_06"]
[voice storage="data1/ボイス/v_miz3353.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「問題はないはずだけど……別の目的があって描いたものって、なぜか課題には使いにくいよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_03.png"]
[voice storage="data1/ボイス/v_ufj3736.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「というよりも、そこまで苦戦する課題だった？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[voice storage="data1/ボイス/v_min3407.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いやそりゃあユーシェは天才肌だから問題ないかもしれないけどさ。こっちはやっちゃんせんせーに明日も絞られると思うと気がヘヴィなんだよ」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_1_09"]
本人いないと好き勝手呼ぶなこの子は。やっちゃん誰？
[p]
[voice storage="data1/ボイス/v_min3408.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、そういえばやっちゃんせんせいからユーシェがどこにいるか聞かれてた。たぶんサロンですって答えたら、じゃあ後でもいいか的な空気だったけど」
[p]
[position layer=4 page=fore left=0 top=$bottom]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj3737.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私です？　どうしてです？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
[voice storage="data1/ボイス/v_min3409.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それは私じゃわからないけどさ。なんか片手にユーシェのデザイン画持ってたよ。今朝見たやつだからユーシェので間違いないと思う。七愛ー、のど渇いたからお茶ちょーだい」
[p]
[voice storage="data1/ボイス/v_ufj3738.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ふ、ふぅん。私のデザイン画……先生ったらどうしたんです？　きっとまた誉められてしまうのですね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_09.png"]
余裕のある振りをしてるけど、内心ではそわそわしてることが僕にだけはわかった。でも本当になんの用事だろう。夏休みに描いたものなら、僕が見てもいい出来だったし、ポジティブな話ではあっても、ネガティブな話にはならなそうだけど。
[p]
[voice storage="data1/ボイス/v_nan3049.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「このお茶……何煎目？」
[p]
[faceimg file="名波七愛/NAN_F_0_0_01"]
[voice storage="data11/ボイス/v_asa3847.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、二煎目です。茶葉を変えましょうか」
[p]
[faceimg file="朝日/ASA_F_1_0_00"]
[voice storage="data1/ボイス/v_min3410.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ！　じゃあ、うちの地元の土山茶使ってよ。宇治に負けないくらいおいしいよ」
[p]
[position layer=4 page=fore left=0 top=$bottom]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_miz3354.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、お屋敷でも湊のお茶はおいしかった。私も賛成」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_0_04.png"]
[voice storage="data1/ボイス/v_min3411.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うんうんうん。じゃあ私、取ってくるよ」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_2_04.png"]
[voice storage="data1/ボイス/v_ufj3739.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、湊は戻ってきたばかりでしょう。私が取りにいってあげます」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
サーシャさんを含めた全員が「え？」という顔をした。もちろん僕も。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_07.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_07.png"]
だってユルシュール様が他人の持ち物を取りにいくって……どういう心境？
[p]
[voice storage="data1/ボイス/v_lun5060.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちっ、私の持ち物なら全力でパシらせたものを」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data1/ボイス/v_ufj3740.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その代わり朝日をお借りします。一人で湊の鞄をごそごそと漁っていると、何か浅ましいことでもしていると誤解されそうですから」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_00.png"]
[voice storage="data1/ボイス/v_min3412.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、だからってなんで朝日？　サーシャさんでいいんじゃ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj3741.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャは今そこで美の化身と化しているからです」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_01.png"]
[voice storage="data1/ボイス/v_sbj3131.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「我が渾身の『美勒菩薩』……これぞ東西文明の融合、シルクロードを体で表した美しきポージング」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_15" blend="linearlight"]
[playse storage="data9/効果音/se808.ogg" channel="1"]
サーシャさんは親指と薬指を繋げ、美しき仏の手を自らの体で演出していた。
[p]
[faceimg file="none" blend="normal"]
[voice storage="data1/ボイス/v_miz3355.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日と一緒なら私も行――」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data1/ボイス/v_ufj3742.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ぞろぞろ行く必要はありません。いきますよ朝日」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[layopt layer=3 page=fore visible=false]
ええとと思ってルナ様を見れば、呆れにも似た付きあってあげろという表情で顎をくいと動かした。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun5061.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「最近ユーシェは朝日がお気に入りみたいだからな。二人で話したいならそう言えばいいものを。勧誘はされるなよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[voice storage="data1/ボイス/v_min3413.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お気に入り？　なんて？」
[p]
[image layer=4 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_s_1_1_08.png"]
[voice storage="data1/ボイス/v_miz3356.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そういえば前よりもよく会話しているような……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_02.png"]
もしかしてデザイン画のことかなと思ったので、僕はユルシュール様の後を追いかけた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[position layer=3 page=fore left=$center top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_04.png"]
[voice storage="data1/ボイス/v_ufj3743.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「きっと薔薇をテーマにした、あのデザイン画が良かったんだと思います」ルナ様の言うとおり、ユルシュール様は僕と話したくてたまらなかったみたいだ。
[p]
[voice storage="data1/ボイス/v_ufj3744.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もしかして優秀な作品だから、校内に展示したいなどの話かもしれません」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data11/ボイス/v_asa3848.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。そうなったら本当に嬉しいですね」
[p]
[faceimg file="朝日/ASA_F_1_0_07"]
[voice storage="data1/ボイス/v_ufj3745.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あのデザインも、きっかけは朝日が『ユルシュール様は薔薇がお好きなのに、モチーフとしては使われないんですか？』と聞いてきたからです」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_08.png"]
[voice storage="data11/ボイス/v_asa3849.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そういえば、その質問の答えはまだ伺ってませんでした。教えてください、どうして薔薇を避けていたんですか」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data1/ボイス/v_ufj3746.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あまりに[ruby text="ベタ"]定石[/ruby]すぎて、幼い頃から何度も使っていたんです。でもやはり美しいものには魅力があって当然でしたね。自信作が生まれたんですから」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_09.png"]
オホホとユルシュール様は最後に笑った。この笑い方だけはなかなか直せないみたいだ。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
サロンから教室まではさほど離れてない。目的のものを手にした僕たちは、廊下の窓際で少し二人きりの時間を作っていた。コロコロと笑うユルシュール様は、人目に付く場所にも関わらず、部屋で二人きりの時のように幼い笑顔を浮かべていた。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_00.png"]
まだ何に使うか決まったわけでもないのに。でも明るい期待をするのはいいことだ。
[p]
[voice storage="data1/ボイス/v_yat3184.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「あ、ユルシュールさん。小倉さんも？」
[p]
[faceimg file="山吹八千代/YAT_F_1_0_00"]
珍しい組み合わせ？　と言いたげな目で八千代さんこと山吹先生から声を掛けられた。
[p]
[position layer=3 page=fore left=$c_left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[position layer=5 page=fore left=$c_right top=0]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj3747.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_17.png"]
[voice storage="data1/ボイス/v_ufj3748.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんですか？　なにか私にご用事ですか？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
対して、何か期待感が表に出てしまっているユルシュール様。余裕のある自分を演じるのは慣れているはずなのに、僕の前だからか、少し演技が下手だった。そんな彼女が微笑ましい。
[p]
[voice storage="data1/ボイス/v_yat3185.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ええ、実はユルシュールさんを探していたんです。夏休みの提出物のデザイン画を見せてもらいました」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_ufj3749.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「は、はい」
[p]
[image layer=3 page=fore storage="data9/立ち絵/ユルシュール/ufj_s_1_1_11.png"]
[voice storage="data1/ボイス/v_yat3186.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「素晴らしい出来でした。今までの提出物の中でも、群を抜いて良い作品だと思います」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_04.png"]
八千代さんはユルシュール様の夏休みの課題を手にしている。その作品は、ちょうど今まで話していた薔薇がモチーフの服だった。
[p]
[voice storage="data1/ボイス/v_yat3187.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「それで実はお願いがあって……今年の文化祭のステージイベントの一つに、デザインコンペがあるんです」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_09.png"]
[voice storage="data1/ボイス/v_yat3188.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「一般のクラスからは参加者がいるんですけど、私のクラスからは参加者が少なくて困っていたんです」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_03.png"]
[voice storage="data1/ボイス/v_yat3189.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「宿題もメイド任せの子が多くて。過去の提出物と比べれば、誰が描いたかはすぐわかるんです。メイドの作品をコンペに出そうというひともいないでしょう？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_08.png"]
[voice storage="data1/ボイス/v_yat3190.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「でもあなたの作品は間違いなく自分で描いたものだし、この出来なら担任としての顔も立ちます。参加してくれませんか？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
ユルシュール様なら、欧州にいた頃にこの手の経験を何度かしていると言っていた。だから経験的にも慣れているはずだ。そう思って彼女の様子を窺えば、唇が微かに震えていた。
[p]
[voice storage="data1/ボイス/v_ufj3750.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「しっ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_12.png"]
そして自信満々に見せる為のポージング。
[p]
[voice storage="data1/ボイス/v_ufj3751.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「仕方ありませんね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_09.png"]
[voice storage="data1/ボイス/v_ufj3752.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「担任から直々に声を掛けられたんじゃ、参加しないわけにもいきませんから」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data1/ボイス/v_yat3191.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「そうですか。ありがとうございます、助かります」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_04.png"]
[voice storage="data1/ボイス/v_ufj3753.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いいえ。模範として作品を展示されるのは、スイスにいた頃から慣れっこです」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_04.png"]
[playse storage="data5/効果音/se707.ogg" channel="1"]
心強いですね、と言いのこして山吹先生は参加の登録をしに職員室へ戻っていった。
[p]
[layopt layer=5 page=fore visible=false]
後に残る僕とユルシュール様。もうこの時点で、隣で立つ体がうずうずしてるのが伝わってくる。
[p]
[position layer=3 page=fore left=$center top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3754.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa3850.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_1_0_00"]
[voice storage="data1/ボイス/v_ufj3755.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「待たせてしまっているから、今はサロンに戻ります」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_02.png"]
[voice storage="data1/ボイス/v_ufj3756.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「けど今夜はどんなに衣装製作が忙しくても、私の部屋へ……いいですね？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa3851.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。お伺いいたします」
[p]
[faceimg file="朝日/ASA_F_1_0_00"]
[voice storage="data1/ボイス/v_ufj3757.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「お待ちしてます！」
[p]
[image layer=3 page=fore storage="data9/立ち絵/ユルシュール/ufj_s_1_0_14.png"]
リンゴみたいな頬をしたユルシュール様の笑顔。こんな顔をしていたんじゃ、みんなにはしゃいでるのがバレちゃうんじゃないかと不安になった。
[p]
[cm]
[stopbgm]
[stopse channel="1"]
[layopt layer=13 page=fore visible=false]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[layopt layer=13 page=fore visible=false]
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
[jump storage="scenario/本編/U09_01B.ks" target="*MAIN"]
