; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"審判のとき\"|\"１０月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H11_01A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg01m.png"]
[cm]
[playbgm storage="data1/音楽/bgm30.ogg"]
りそなを家まで送ったあと、僕は女物の服に着替えて家に戻ってきた。瑞穂に正体が知れてしまったのに、まだ偽り続けることに意味があるんだろうか。……瑞穂は、みんなに全てを話してはいないだろう。だから僕は、瑞穂のことを諦めることが出来たなら、このまま正体を明かさずにいられるのかもしれない。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
でも、そうすることにはどれほどの意味もなかった。誰かに露見してしまったのなら……少なくともこの屋敷のみんなには、嘘をつき続けられない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg03c.png"]
瑞穂の悲しそうな表情を思い出す。正体を知っている湊以外は、あの失望に満ちた目で僕を見るだろう。……けれど、逃げることが出来ない。全てを失うとしても、先に進むことしか……。
[p]
[voice storage="data1/ボイス/v_yat0238.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……小倉さん。夕方までに戻るのではなかったのですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0312.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……申し訳ありません。罰を受けます」
[p]
[layopt layer=7 page=fore visible=false]
責められることをしたら、罰を受ける。それが当たり前だった頃の自分に、僕はいつの間にか立ち戻っていた。厳しい顔をしていた八千代さんは、ふぅ、と小さくため息をつく。少なからず、彼女の心労を感じさせる吐息だった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_03.png"]
[voice storage="data1/ボイス/v_yat0239.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さんに会えるかもしれないと、瑞穂お嬢様が出かけられて……戻ってこられてから、ずっとお部屋から出ていらっしゃいません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_03.png"]
[voice storage="data1/ボイス/v_yat0240.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「北斗さんに事情を聞きましたが、何も話してくれませんでした……小倉さん、何か知っていますか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_06.png"]
小倉さんと呼ばれるたびに胸が痛む。僕は、そう呼ばれていてはいけない……瑞穂に否定された名前だから。北斗さんはどこから見ていたんだろう。あの時は気が動転して、彼女の姿まで確かめている余裕がなかった。
[p]
[voice storage="data1/ボイス/v_yat0241.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「とにかく、無事に帰ってきてくれて良かった……ルナ様も、心配されていましたよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0313.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……あの、メイド長。これから、皆さんにお話しなければならないことがあります」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat0242.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……急に『八千代さん』で無くなるということは……やはり、何かあったのですね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_03.png"]
僕は頷きを返す。八千代さんは逡巡していたけれど、リビングに皆を集めるように取り計らってくれた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[layopt layer=1 page=fore visible=false]
[position layer=1 page=fore left=$center top=740]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[position layer=3 page=fore left=$left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
[position layer=4 page=fore left=$right top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"]
[image layer=0 page=back storage="data2/画像/bg/bg04c.png"]
入浴の時間だったけれど、みんな先に僕の話を聞くために集まってくれた。湊は僕の様子から、何の話をするのかを薄々と察しているようだった。
[p]
[voice storage="data1/ボイス/v_min0955.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、あれ？　どうしたのこのシリアスな空気……」
[p]
[voice storage="data1/ボイス/v_lun1035.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「瑞穂はまだ出てこないのか？　というか朝日、夕食まで帰ってこないとは何ごとだ。夜遊びしたい年頃か」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_05.png"]
[voice storage="data1/ボイス/v_ufj0592.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「時々あなたにも感心しますわね……この空気、気づいていませんの？　朝日も今までになくシリアルな顔をしていますし」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_05.png"]
[voice storage="data1/ボイス/v_sbj0116.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ノンノン、お嬢様。シリアルではなく、シリアヌではありませんでしたか？」
[p]
[layopt layer=5 page=fore visible=false]
[voice storage="data1/ボイス/v_yat0243.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「サーシャさん、今はぎりぎり踏みとどまりましたが……もう少し違う間違え方をしたら、あなたの綺麗な顔にもみじが出来るところですよ」
[p]
[layopt layer=6 page=fore visible=false]
[voice storage="data1/ボイス/v_nan0166.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「変態メイドの語彙は危険。湊お嬢様の耳が汚れる」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_min0956.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、私朝日が心配で全然話を聞いてないから」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_03.png"]
[voice storage="data1/ボイス/v_lun1036.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……それで、どうした。こんな夜中に全員を集めたんだ、それなりに真剣な話だろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data1/ボイス/v_ufj0593.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それなりというか……朝日、大丈夫ですの？　顔が真っ白ですわよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
僕は自分がどんな表情をしているのかも分からない。まともに何も考えることが出来ていなかった。
[p]
[voice storage="data1/ボイス/v_yat0244.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さん、無理はしなくていいんですよ。もし体調が悪いのなら、日を改めても……」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0314.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……いえ。最初に……申し上げます。私は、皆さんに対して……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0957.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちょ……ちょっと待って、朝日。何があったのか知らないけど、それは……っ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_05.png"]
[voice storage="data1/ボイス/v_nan0167.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……湊お嬢様？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
言ってはいけない。湊がそう言いたいのはよく分かる……けれど僕は、首を振った。
[p]
[voice storage="data1/ボイス/v_lun1037.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私たちに対して……？　その続きはなんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_05.png"]
彼女が僕を従者にしてくれたから、僕は夢を追いかけることが出来た。――それを今、自分の手で手放す。夢が、夢のままで終わる。
[p]
[voice storage="data11/ボイス/v_yuu0315.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……僕は、皆さんのことを、ずっと裏切っていた。嘘を、ついていたんです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
その一言を口にしたとき、場の空気が凍りついた。誰もが目を見開いて、僕のことを見ている。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_05.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_07.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_05.png"]
[voice storage="data1/ボイス/v_ufj0594.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……何を、言っているんですの？　あなたが、裏切り……そして、『僕』って……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_07.png"]
[voice storage="data1/ボイス/v_min0958.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ち、違うよ……裏切ってたとかじゃなくて、ゆうちょは……っ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_05.png"]
[voice storage="data1/ボイス/v_yat0245.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「お嬢様方……申し訳ありませんが、今はお静かに。小倉さんの話は終わっていません」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun1038.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
ルナ様は何も言わない……けれど、その唇が震えている。赤い瞳に僕を映しながら、もっとずっと遠くを見ているように思えた。
[p]
[voice storage="data1/ボイス/v_sbj0117.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「……『僕』と言ったわね。撤回するつもりはない……覚悟があると思っていいのね？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_ufj0595.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「さ、サーシャ……ちゃんと考えて言っているんですの！？　それでは朝日が、まるで……っ」
[p]
[voice storage="data11/ボイス/v_yuu0316.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……はい。僕は……『小倉朝日』でもなくて、女性でもない」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_1_06.png"]
[voice storage="data11/ボイス/v_yuu0317.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕の本当の名前は……『大蔵遊星』です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1039.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大蔵……まさか、りそなの……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_07.png"]
[voice storage="data1/ボイス/v_nan0168.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……男……小倉さんが……？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_yat0246.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「…………」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
みんなの視線が、『小倉朝日』を見るものから……知らない誰かを見る目に変わっていく。瑞穂がそうだったように……みんなが知っているのは朝日で。ここに座って、正体を明かした僕じゃない……。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_05.png"]
僕は椅子を引いて立ち上がると、その場で深く頭を下げた。全員に向けての謝罪だった。
[p]
[voice storage="data11/ボイス/v_yuu0318.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕は皆さんを騙していた……それは事実です。言い訳のしようもありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat0247.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……瑞穂お嬢様のことに、あなたのことが関わりがあるのですか？」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0319.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕が男であることを、瑞穂さんに知られました……今日、街で会って……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_yuu0320.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「瑞穂さんが男性を苦手にしていると知っていながら、僕は……最悪の形で、彼女を裏切ったんです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_yuu0321.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……ここに帰ってくることも許されないと分かっています。皆さんの前におめおめと顔を晒して、本当のことを言って……それ自体が、もう必要の無いことだっていうことも」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0959.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょ……もういい、もういいからっ……！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_06.png"]
湊が僕に取りすがって、頭を下げることを止めさせる。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
彼女にも嘘をつくことを強いた……僕を好きでいてくれることを知りながら。……なんて、甘い。全てが上手くいくと思っていた……その僕の驕りは、罰せられて然るべきものだった。
[p]
[voice storage="data1/ボイス/v_lun1040.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……だが……逃げずに、戻ってきた。必要がないはずなのに、なぜだ？」
[p]
[voice storage="data1/ボイス/v_lun1041.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんな死にそうな顔をして戻ってきて……正体を告げて。そうしてから居なくなれば、私たちが喜ぶとでも思っているのか……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_05.png"]
……正直に言ってしまえば。僕はこの後のことさえ、考えていなかった。前に進むことが出来ない。時間がまともに流れていく気がしない……後悔で、全てが塗りつぶされている。
[p]
[voice storage="data11/ボイス/v_yuu0322.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……『メイド』じゃない僕に、この家に居ていい理由はありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopbgm]
[cm]
[cm]
[fx kind="effect" motion="フラッシュ"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_0_05.png"]
[voice storage="data1/ボイス/v_lun1042.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「……ふざけるなっ！」ルナ様が大音声を張る。その小さな身体から出せたとは信じられないくらい、激情に満ちた声だった。
[p]
[voice storage="data1/ボイス/v_lun1043.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お前の気持ちはそんなものだったのか……？　大蔵の人間が女装までして、私の従者として仕えて……」
[p]
[playbgm storage="data1/音楽/bgm32.ogg" vol="100"]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se_袖をつかむ、振り払う.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun1044.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そこまでして選んだ道を、簡単に捨てられるのか。捨てていいと思えるくらいのものだったのかっ！」ルナ様に胸ぐらを掴まれても、僕はただ彼女を見返すことしか出来ないでいた。そのうちに、ルナ様の手からすっと力が抜ける。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_0_08.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun1045.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……もういい。お前の気持ちはよく分かった……好きにすればいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_05.png"]
[voice storage="data1/ボイス/v_min0960.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ルナっ……！」
[p]
[layopt layer=1 page=fore visible=false]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_05.png"]
部屋を出ていくルナ様を、湊が追いかけていく。名波さんは八千代さんに一礼して、その後に続いた。
[p]
[voice storage="data1/ボイス/v_ufj0596.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……私はもう少し、朝日の……いえ。遊星さんの話を聞かせてもらいたいですわね」
[p]
[position layer=3 page=fore left=$center top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
[position layer=5 page=fore left=$left top=0]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[position layer=6 page=fore left=$right top=0]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_yat0248.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……サーシャさん、あなた……気づいていたんですね？　元から、小倉さんのことに」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_sbj0118.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「気が付かないわけにはいきませんでしたよ。朝日は美しい……私はその美しさの本質を、見抜いただけのことです」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_ufj0597.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……皆を驚かせないように。遊星さんのことを思って、黙っていたんですのね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_06.png"]
[voice storage="data1/ボイス/v_sbj0119.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「不粋なことを言わずにいたほうが、楽しくなるかと思ってね……けれど、残念なことになってしまったなあ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_yat0249.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さん……あなたの今後をどうするか、私たちには考える時間が必要です」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0323.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい……すべて、決定に従います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat0250.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……そこまで全てを否定するのはおやめなさい。私があなたを『小倉朝日』と呼び続ける理由が分からないほど、子供ではないでしょう」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj0598.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナや瑞穂の気持ちは、同じ女性として良くわかりますが。私はあなたが、いたずらに嘘をついていたとは思えませんわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_01.png"]
ユルシュールさんは立ち上がって、僕の席の傍らに近づく。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_2_0_01.png"]
彼女は僕の肩に手を置こうとしたけれど……僕の顔を見て、途中でびくりと手を止める。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_2_0_03.png"]
[voice storage="data1/ボイス/v_ufj0599.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「す、すみません……って、なぜ私が謝っているんですの。殿方だからといって、意識させないでくださいまし」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_2_0_15.png"]
[voice storage="data1/ボイス/v_sbj0120.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ふふっ……お嬢様、男性だからといって恋してはいけませんよ。横恋慕になってしまいます」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_ufj0600.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なっ……ななっ、何を言ってるるんですののっ！？　私がここ恋だなんてっ、ひっ、ひとぼれめとでででもっ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_2_1_17.png"]
[voice storage="data1/ボイス/v_yat0251.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「コホン……緊張感のない方々ですね。ユルシュール様、どうか落ち着いて。深呼吸をしてください」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj0601.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「すぅ……はぁ。ふう、多少落ち着きましたわ。恋ではなく、単に女性が男性に変わったのですから、慣れるまで時間がかかるということですわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_13.png"]
[voice storage="data1/ボイス/v_yat0252.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ユルシュール様のお気持ちは分かりました。ですが小倉さん……あなたには、しばらく謹慎してもらわなければなりません。ルナ様と瑞穂様は、あなたを見ると気持ちを乱されるでしょうから」
[p]
[image layer=6 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_sbj0121.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「……メイド長がそう仰るのであれば。私も、何も言うことはないわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_06.png"]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
サーシャさんが言うと、ユルシュール様は何か言いたげにする。けれど僕はあえて席を立ち、三人に向けて一礼して部屋を後にした。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
部屋に戻ってきた僕は、りそなから来ていたメールを見ていた。大丈夫なのかと心配するメール……。僕は正直に、しばらく謹慎することになったと伝えた。『心配要らない』なんて、逆に心配させてしまう。ただ流れる時間を待ち続けていると、逆に時間は流れてゆかない……まるで、止まっているみたいに。
[p]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data11/ボイス/v_yuu0324.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……はい。どなたですか……？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
返事をしても、声は聞こえてこない……その理由を察した僕は、誰かを確かめる前にドアを開けた。
[p]
[stopse channel="1"]
[playse storage="data5/効果音/se245.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0961.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……あ、あの。ごめん、急に……ちょっといい？」
[p]
[position layer=4 page=fore left=$center top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_03.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data11/ボイス/v_yuu0325.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……でも、いいの？　名波さんが心配しないかな……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
名波さんは湊の気持ちを知っていたから、『大蔵遊星』のことを良く思っていなかったはずだ。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0962.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いや、それが……七愛、思ったよりゆうちょのこと悪く言ってなかった。なんか、すっごい落ち込んでたから逆に可哀想になったのかな」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_02.png"]
[voice storage="data1/ボイス/v_min0963.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ……そ、そうじゃなくて。可哀想とかじゃなくて……うー。言葉が難しい……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_08.png"]
いつもなら『ちゃんと伝わってる』と言えるけれど、今の僕はそれだけの力さえ残っていない……我ながら、抜け殻みたいだ。
[p]
[voice storage="data1/ボイス/v_min0964.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……瑞穂、今はショック受けてるかもしれないけど。許してくれるよ、きっと」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_00.png"]
[voice storage="data11/ボイス/v_yuu0326.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……ありがとう。でも……言われたんだ、僕は『小倉朝日じゃない』って」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_yuu0327.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「当たり前のことだよね……フィリア女学院に入るためだけに、作られた名前だったんだから。僕が大蔵遊星だと知れたら、小倉朝日はいなくなる」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0965.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……なんだその、さっきから全部諦めてるみたいな言い方。なんで？　ねえなんで？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_05.png"]
[voice storage="data11/ボイス/v_yuu0328.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「湊……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
優しく語りかけてくれていた湊が、ルナ様と同じように詰め寄ってくる。そして僕の両肩に手を置いて揺さぶってきた。
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_0_05.png"]
[playse storage="data5/効果音/se_袖をつかむ、振り払う.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0966.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんでそんな、全部終わったみたいな顔してるの。なんも終わってないよ、始まったばっかじゃん」
[p]
[voice storage="data1/ボイス/v_min0967.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「しっかりしろ、ゆうちょっ！　何のために、私が今まで黙っててあげたと思ってんのっ！」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0968.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ひとにまで付きあわせといて、自分の嘘がばれたら一抜けたって、一番ずるいじゃん！　そんな情けないやつじゃないでしょ、ゆうちょはっ！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_1_06.png"]
湊は僕のことを揺さぶって、気持ちの丈をぶつけてくる。その目から涙がこぼれて、ぽろぽろと頬を伝った。
[p]
[voice storage="data1/ボイス/v_min0969.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はー……もうやだ。なんで私が泣いてるんだろ。バカゆうちょ……ぐすっ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_l_2_1_08.png"]
[voice storage="data11/ボイス/v_yuu0329.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……ありがとう、湊。でも……僕は八千代さんたちの決定に従うよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_yuu0330.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「自分がしたことのけじめはつけなきゃいけない。僕は、それだけのことをしたんだ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0970.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ねえ、どうしてそんなことになっちゃったの？　瑞穂、帰ってきた時凄い顔してたよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_06.png"]
[voice storage="data1/ボイス/v_min0971.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「真っ青になって、部屋に駆け込んでいって。ただごとじゃないっていうのは、私もわかってた」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_03.png"]
[voice storage="data1/ボイス/v_min0972.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ゆうちょ、もしかして……『朝日』だったときに、瑞穂に何かした？　答え次第じゃ、私も心を鬼にしなきゃいけないんだけど」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_05.png"]
[voice storage="data11/ボイス/v_yuu0331.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それは……してない。誓ってもいいよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0973.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあ、私は許した。元から怒ってさえいないけどね……今の、怒ったうちに入んないから」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_00.png"]
湊は照れ笑いして言う。そんな彼女を見ていると、心の端が言葉になってこぼれた。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_13.png"]
[voice storage="data11/ボイス/v_yuu0332.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……湊は、どうしてそんなに……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0974.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どうしてそんなに優しいの？　とか言ったら、バックドロップするよ。本気で首の骨を折りに行くから」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_05.png"]
湊はふん、と腕を折り曲げて力こぶを示してみせる……けど、そんなにはっきり主張はしなかった。
[p]
[voice storage="data1/ボイス/v_min0975.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ていうか、ゆうちょは自分のしてきたことを無かったことにしすぎ。ちゃんと勉強してたし、仕事だって頑張ってたじゃん」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_01.png"]
[voice storage="data1/ボイス/v_min0976.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私たち、みんなゆうちょに助けられてたよ。ルナだって……瑞穂だって、そのはずだよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_2_05.png"]
[voice storage="data1/ボイス/v_min0977.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だって、あんなに楽しそうだったじゃん。私が羨ましいって思うくらい、瑞穂と親友してたよね？　どうなんだこら、思い出したか」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_2_08.png"]
[voice storage="data11/ボイス/v_yuu0333.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……忘れてない。忘れられるわけないよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
湊と話してるうちに、いつの間にか力が湧いてきていた。言葉を返すことさえままならなかったのに……。
[p]
[voice storage="data1/ボイス/v_min0978.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……そっかそっか。じゃあいいよ、もう言わない。あとは私、見守ってるからさ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_2_00.png"]
[voice storage="data1/ボイス/v_min0979.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんて……勝手に盛り上がって、勝手に落ち着いて。変だよね、私……たはは」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_03.png"]
[voice storage="data11/ボイス/v_yuu0334.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……ありがとう。いや、ありがとうじゃ足りないよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0980.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ん。たぶんね、ルナは私と同じ気持ちだと思うんだ。それで……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_01.png"]
[voice storage="data1/ボイス/v_min0981.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ルナは私があげられない言葉を、ゆうちょにあげられると思う。だから、あの子のこと待ってなよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_00.png"]
[voice storage="data11/ボイス/v_yuu0335.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「待ってるだけでいいのかな……ここに居ると、瑞穂が気に病むかもしれない」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0982.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……それはあるかもしれないけど。だからって、逃げるのは無しだよ。ゆうちょも、瑞穂もね」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_05.png"]
[voice storage="data1/ボイス/v_min0983.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私は瑞穂が極端なことしないように見てることにする。あの子も思いつめてるみたいだし……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_03.png"]
[voice storage="data11/ボイス/v_yuu0336.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「思いつめてるって……まさか……っ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0984.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……自分を傷つけるとかじゃなくて。あの子、決めたら譲らないところがあるから……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_02.png"]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0985.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ……七愛が来たみたい。１５分って言っておいたけど、あっという間だった」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_04.png"]
[voice storage="data11/ボイス/v_yuu0337.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……ありがとう。おやすみ、湊」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0986.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おやすみ。せっかくの休みなんだから、しばらくゆっくりしてなさい。時間が解決することもあると思うし」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[stopse channel="1"]
[layopt layer=4 page=fore visible=false]
[playse storage="data5/効果音/se245.ogg" channel="1"]
[position layer=5 page=fore left=$center top=0]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
湊は最後まで僕を励まして、部屋を出ていく……そして、名波さんが代わりに入ってきた。
[p]
[voice storage="data1/ボイス/v_nan0169.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……君は美しくない処女だと言ったけれど、それは当たり前の話だった。なぜなら大蔵遊星は童貞だから」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu0338.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「っ……そ、それだけを言うために入ってきたんですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
名波さんは溜飲が下がったような顔をしている……よっぽど言いたくて仕方がなかったんだろう。
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_nan0170.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「湊お嬢様と友情のままで居てくれるなら、七愛は大蔵の子息を少しだけ許す気持ちになる」
[p]
[voice storage="data1/ボイス/v_nan0171.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……本命が瑞穂様というのは話の流れでなんとなく分かった。違う？」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se233.ogg" channel="1"]
名波さんの突然の発言に、湊がびっくりして音を立てる……大丈夫かな。
[p]
[voice storage="data1/ボイス/v_nan0172.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「叶わぬ恋に胸を焦がす苦しみを、少しくらい味わうといい」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu0339.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい……すみません。今まで、騙していて」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_nan0173.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「人生は騙し騙されるもの。今回は、あなたの方が上手だったというだけ……」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_nan0174.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……私に触れたりしたことは忘れて。男に触られたなんて、私の記憶から消し去りたい」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu0340.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「は、はい……ごめんなさい」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_nan0175.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……湊お嬢様と、夜に二人で話させてあげるのは今日だけ。私たち以外でも、色目を使ったら許さない」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu0341.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そんなことしたら、僕は本当に……どうしようもなくなります。これ以上下なんてないのに」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_nan0176.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「そういう意味じゃなくて……まあ、いい。自分の立場を弁えているのは良いこと」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_nan0177.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「明日は私と湊お嬢様が仲良くなって帰ってくるところを、そっと窓から伺っているといい。それじゃ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[layopt layer=5 page=fore visible=false]
[playse storage="data5/効果音/se246.ogg" channel="1"]
名波さんはわざと挑発的に言うと、部屋を出ていく。湊と歩きながら、何か話しているのが聞こえた。……二人の気持ちが嬉しくて、底まで落ちていた気持ちが少しだけ浮上した。でも……今はまだ、この部屋で待つしかない。ルナ様が、男だと分かった僕に対してどんな結論を下すのかを。
[p]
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
[jump storage="scenario/本編/H11_01A.ks" target="*MAIN"]
