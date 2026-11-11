; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"そうだ　滋賀、行こう\"|\"８月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/Y08_03B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg27a.png"]
[cm]
善は急げという。
[p]
[playbgm storage="data1/音楽/bgm51.ogg"]
湊の里帰りは、翌日の決行となった。特急列車の予約状況などから、出立はちょっと遅めの昼過ぎ。僕は発車時刻までにデパートやショッピングビルを覗いて、足りない旅行用品を揃えることにした。だから、ひとつ屋根の下に暮らしている僕らだけど、今日の待ち合わせは外にしてもらったんだ。それにしても。
[p]
[voice storage="data11/ボイス/v_asa4342.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なんか……落ちつかない……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
僕はいま大蔵遊星として、男の格好で繁華街の真ん中に立っている。ウィッグも付けてない。もし知っているひとに会ってしまったらどうしよう。小倉朝日の姿でないとかえって緊張するっていうのは、いよいよ末期な気もする。そもそも「男の格好」なんて区分け自体が、すでに健全な男の発想じゃない。
[p]
[voice storage="data11/ボイス/v_asa4343.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うーん……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
やけに短く感じられる自毛をもしゃもしゃ掻きまぜながら、ふたりの到着を待った。
[p]
[voice storage="data1/ボイス/v_min6185.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ごめーん、遅れて」
[p]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_05.png"]
集合時刻の数十秒前。湊と名波さんが大きなトラベルバッグを転がしながら現れた。メンゴメンゴはもう飽きたみたいだ。
[p]
[voice storage="data11/ボイス/v_asa4344.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「大丈夫、時間には間に合ってるよ。僕がちょっと早く来過ぎちゃっただけだから」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
すごく楽しみで、じっとしてられなかったんだ。なんて言えないけれど。
[p]
[voice storage="data1/ボイス/v_min6186.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いやー、間に合ったってもギリ過ぎだよね、ホントごめん。ゆうべなかなか寝付けなくてさ。七愛もそうなんだって」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_08.png"]
[voice storage="data11/ボイス/v_asa4345.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「へ、へぇー」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_04.png"]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
だけど眠れなかった理由は、湊と違うのでしょうね名波さん。
[p]
[voice storage="data1/ボイス/v_nan6059.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「七愛は謝らない。彼女……いやさ彼は、私に悪夢のような現実投下し、安らかな眠りを妨げたまさにその張本人だから」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_04.png"]
[voice storage="data11/ボイス/v_asa4346.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですよね……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
名波さんの恨みの視線は、昨日までのそれより一層厳しくなっていた。今回ばかりは至極まっとうな反応だとも思う。名波さんに関しては、最悪、性犯罪として告発される結末まで想定していた。それに比べれば、彼女ひとりの白眼視ぐらいはむしろ寛大な措置だ。
[p]
[voice storage="data1/ボイス/v_nan6060.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「正直、まだ頭の整理が付かない。一生、付く気がしない」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
[voice storage="data1/ボイス/v_nan6061.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「それはあまりに常軌を逸した、恥ずべき行為。七愛はとこしえに嫌悪し、ひたすらに軽蔑する」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_08.png"]
かたや僕はとこしえに反省し、ひたすらに謝罪します。
[p]
[voice storage="data1/ボイス/v_nan6062.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「だけど慈悲深い湊お嬢様が、許してあげてと七愛にすがる。湊様の願いは何物にも優先されるべき」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_17.png"]
[voice storage="data1/ボイス/v_nan6063.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ゆえに七愛は今日より未来において、表面上あの男を赦し、あたかも受けいれた態を装うのであった」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_08.png"]
え、ええと、ここはありがとうございますと言うべきなのでしょうか。
[p]
[voice storage="data1/ボイス/v_min6187.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うちの七愛、優しいよね。なんか言葉は小難しいけど、要は許すってことでしょ？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_2_04.png"]
いえ、要は許さないってことだと思います。主人に命令されたから黙認するってだけで。
[p]
[voice storage="data1/ボイス/v_min6188.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おいおい、出発前から暗いぞう。元気出せ、男の子！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[voice storage="data11/ボイス/v_asa4347.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん、そうだね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
背中を叩かれて、はっとした。みんなの好意でもらった休暇だ。お見舞いが主目的とはいえ、せっかくだから楽しませてもらおう。
[p]
[voice storage="data11/ボイス/v_asa4348.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「よーし、張りきって駅へ行くぞー」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6189.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おー！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_08.png"]
[voice storage="data1/ボイス/v_nan6064.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……っ！」
[p]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュ.png"]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_m_1_0_05.png"]
[playse storage="data5/効果音/se143.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4349.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「す、すいません！」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_17"]
名波さんが険しい目でこっちを見るから、思わず委縮してしまった。だけど、彼女の目が捕えたのは僕じゃなかったらしい。
[p]
[voice storage="data1/ボイス/v_nan6065.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あれは……うちのクラスの……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_m_1_0_03.png"]
[voice storage="data1/ボイス/v_min6190.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ん？　誰かいた？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]
[voice storage="data1/ボイス/v_nan6066.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「はい。名前は記憶してございませんが、たしか湊お嬢様のクラスの糞ビッチどカス女が……いえ、クラスの方が、向かいの歩道に」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_m_1_0_01.png"]
[voice storage="data11/ボイス/v_asa4350.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええっ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_15"]
湊の同級生ということは、もちろん僕の同級生でもある。
[p]
[voice storage="data11/ボイス/v_asa4351.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ど、どうしよう、ばれなかったかな……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[voice storage="data1/ボイス/v_min6191.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「この距離なら大丈夫だよ。髪型ちがうし」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]
[voice storage="data1/ボイス/v_nan6067.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「そんなことでいちいち狼狽するチキンハートなら、無理して男の格好なんかして来なければよかったのに」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_06.png"]
[voice storage="data11/ボイス/v_asa4352.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「む、無理なんかしてません。僕はこれが自然体なんです」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_31"]
さっき緊張していたのは内緒です。
[p]
[voice storage="data11/ボイス/v_asa4353.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おう、とっとと行くぜ。付いてきな、野郎ども」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_10"]
僕は男らしさを強調するため、ポケットに手を入れ外股気味に闊歩した。
[p]
[voice storage="data1/ボイス/v_nan6068.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あっ、ルナ様」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_03.png"]
[voice storage="data11/ボイス/v_asa4354.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「きゃっ！　ちが、ちがうんです、僕は私じゃなくてっ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_35"]
[voice storage="data1/ボイス/v_nan6069.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「きめぇー」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_07.png"]
内股気味に縮こまっておろおろする僕を、名波さんが心から軽蔑した目で睨んでいた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30a.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[stopbgm]
よく晴れた旅行日和。
[p]
[playbgm storage="data1/音楽/bgm52.ogg"]
[playse storage="data5/効果音/se415.ogg" channel="1" vol="200" loop="true"]
車窓の景色も上々で、わくわくが止まらない。もう旅は始まってるんだなあって実感する。
[p]
[voice storage="data11/ボイス/v_asa4355.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ねえ、湊の田舎ってどんなところ？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6192.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「滋賀だよ。湖」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_3_0_00"]
[voice storage="data11/ボイス/v_asa4356.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_11"]
ちょっと質問が漠然とし過ぎたかもしれない。
[p]
[voice storage="data11/ボイス/v_asa4357.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊の実家はどんなところにあるの？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
まさか湖の真ん中ってこともないだろう。
[p]
[voice storage="data1/ボイス/v_min6193.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んー？　商店街の中。申し訳ないぐらいフツーな感じだよ」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_1_04"]
[voice storage="data11/ボイス/v_asa4358.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「へえぇー」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
ある土地のスタンダードが、他の土地の者にとってもスタンダードであるとは限らない。湊の言う「普通の商店街」が楽しみだ。ホテルや旅館が集まったいかにもな観光地とは違って、その土地に暮らす人々の日常的な生活臭を雑味の残ったまま感じられそう。
[p]
[voice storage="data1/ボイス/v_nan6070.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ちなみに旦那さまの柳ヶ瀬運輸は、オフィス街に立派な自社ビルを構えておいでですので念のため」
[p]
[faceimg file="名波七愛/NAN_F_1_0_05"]
名波さんが柳ヶ瀬家の威光を誇示するように付けくわえた。
[p]
[voice storage="data1/ボイス/v_min6194.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そのビルも買い手が見つかり次第、手放すって話だけどねー」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_3_0_03"]
ある種の謙遜なんだろう、湊は自慢話を笑い話へと落とした。笑っていいものか、微妙だったけれど。
[p]
[voice storage="data1/ボイス/v_min6195.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「不景気のばかやろー！　って叫びたいけど、最近の電車、窓開かないし」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_3_1_09"]
[voice storage="data11/ボイス/v_asa4359.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「近代化のばかやろーだね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_nan6071.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「大蔵遊星のばかやろーです」
[p]
[faceimg file="名波七愛/NAN_F_1_0_07"]
和やかに駅弁を囲みながら、僕らはあははと笑────えないですよ！？
[p]
[playse storage="data5/効果音/se149.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4360.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、名波さん……いまの流れで大蔵遊星ばかやろーって、それ全然脈絡なくないですか？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[voice storage="data1/ボイス/v_nan6072.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「はい、ないです。ただ言いたかっただけですから」
[p]
[faceimg file="名波七愛/NAN_F_1_0_00"]
[voice storage="data11/ボイス/v_asa4361.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わあ、言いたかったならしょうがないですね！」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_08"]
あはははは。僕らの笑顔を乗せて電車は走る。
[p]
[cm]
[cm]
[layopt layer=13 page=fore visible=false]
[stopbgm]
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
[jump storage="scenario/本編/Y08_03B.ks" target="*MAIN"]
