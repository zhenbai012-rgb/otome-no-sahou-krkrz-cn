; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"決起集会　～明日から夏休み～\"|\"７月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.copy(Q, "sys", "\\lk,0")']
[qlie tag="syssub" name="Avg_Create"]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[jump target="*SecneBack"]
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
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_yat3016.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「明日から約６週間の夏季休校です」
[p]
[playbgm storage="data1/音楽/bgm50.ogg"]
黄色い歓声が沸いた。
[p]
[playse storage="data9/効果音/黄色い歓声～きゃーきゃー.ogg" channel="1"]
学期末のホームルーム。担任教諭の夏休み宣言に、日ごろ慎みぶかいお嬢様方も今日ばかりは込みあげる高揚を抑えきれなかったみたいだ。
[p]
[voice storage="data1/ボイス/v_yat3017.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はい、静かに！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_05.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_yat3018.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「まったく……この程度のことで浮足立っていては、これから先の長い夏が心配ですね。いいですか皆さん、きちんと自らを律して羽目を外しすぎることのないように」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_08.png"]
[voice storage="data1/ボイス/v_ufj3145.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「リッシテ・ハメオ？」
[p]
[layopt layer=2 page=fore visible=false]
耳慣れない日本語ですわね、とユルシュール様は眉をしかめていた。
[p]
[voice storage="data1/ボイス/v_ufj3146.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャ、どういう意味ですの」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_sbj3003.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「そうね、かいつまんで言うと、要は不純異性交遊の禁止を謳っているわ」
[p]
[layopt layer=3 page=fore visible=false]
かいつまみしたね、随分と。
[p]
[voice storage="data1/ボイス/v_sbj3004.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「夏、それは少女を雌へと変える魔性の季節。負けないで、誘惑に」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
そして盛りますね、情感込めて。
[p]
[voice storage="data1/ボイス/v_sbj3005.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「つまり山吹先生は、今年の夏も変わらず独り寂しい担任を差しおいてベタベタ男とイチャこくなよ小娘ども、と仰っておいでです」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
もはや誹謗中傷ですね、そこまで行くと。
[p]
[voice storage="data1/ボイス/v_yat3019.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「すみません。そこのお付きの方、私語は控えてください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_05.png"]
[voice storage="data1/ボイス/v_sbj3006.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あら失礼。美リュームを絞ったつもりが、あまりの美声ゆえに図らずも場の円滑な進行を妨げてしまったようね。以後、気を付けるわ。美・サイレンス……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
サーシャさんは化粧品のポスターみたいな強めのアンニュイ顔で表情を固めて、そのまま口を閉ざした。あまりに存在感のある目ヂカラ。沈黙してなお雄弁なひとだった。
[p]
[voice storage="data1/ボイス/v_yat3020.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「えー、夏休み中の課題については各教科の先生方から伺っていると思いますが──」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
しかし八千代さんは、視界を奪うアンニュイな彫像にも一切動じることなく、淡々とホームルームを進めていった。その間、作品名『美・サイレンス』は数十秒ごとに『無言、艶っぽい』や『なんも言えなくて、夏』へと推移したけれど、それでも八千代さんは冷静に職務をまっとうし続けた。
[p]
[voice storage="data1/ボイス/v_yat3021.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「──というわけで、夏休み中の登校日については以上となります。ここまでで何か質問はありますか。はい、柳ヶ瀬さん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min3075.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「せんせー、彼氏いないってほんとですか」
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_yat3022.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はい、とくに無いようですね。では次に休み明け、来学期以降の校内行事について大まかに説明しておきます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_04.png"]
八千代さんはあくまで冷静に職務をまっとうし続けた。湊は周囲の生徒に促されて挙手したみたいだ。小声の「山吹先生は黙秘権を行使したよ」という結果報告が聞こえた。
[p]
[voice storage="data1/ボイス/v_yat3023.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「まず特筆すべきは、我が校の二大イベントのひとつ、９月に催される文化祭ですが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[layopt layer=1 page=fore visible=false]
彼女が白墨を手にして黒板へ向かうと、その背後でにわかに生徒たちがざわめきだした。
[p]
[playse storage="data9/効果音/se317c.ogg" channel="1" loop="5"]
いわく「山吹先生キレーなのに」「でも男に完璧を求めそうだから」「夜も神経質そうだし」「愛撫の手順が違いますとか説教始めそう」「ドン引きされて二回目がないタイプ」「単発消費型コンテンツ」。教室内にひそひそと同情的な憶測が飛びかっても、八千代さんは[ruby text="かたく"]頑[/ruby]なにすべてを無視して板書を続けた。
[p]
[voice storage="data1/ボイス/v_nan3005.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あたかもその様は、孤独を受けいれ、世界に背を向けて生きる彼女の人生そのものであった」
[p]
[layopt layer=5 page=fore visible=false]
名波さんがナレーションを加えた。
[p]
[voice storage="data1/ボイス/v_hok3005.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ひとりで風雨を凌げる者は強い。私は孤高を選んだ彼女の崇高な魂に敬意を払います」
[p]
[layopt layer=6 page=fore visible=false]
北斗さんが風の精霊に祈りをささげた。
[p]
[voice storage="data1/ボイス/v_sbj3007.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「本当は独り寝の夜が寂しいくせに、子供たちの前では決して涙を見せないあなたの強さ。ええ、たしかにそれもひとつの美だわ……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
感銘を受けたサーシャさんは、その強く儚い姿に名前を与えた。作品名『[ruby text="せな"]背中[/ruby]で泣いてる女の美学』。振りむかない八千代さんに、教え子たちから万雷の拍手が贈られた。
[p]
[playse storage="data5/効果音/se_ショー_大拍手01.ogg" channel="1"]
いわく「山吹先生負けないで」「人生にはひとりの時間も必要」「今は自分と向きあう季節」「いつか運命のひとに出逢えるよ」「焦らなくても大丈夫」「適齢期なんて恐くない」「女は三十からが花道」。みんなからの激励を受けても、それでもなお、八千代さんは振りむかなかった。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_yat3024.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「私はまだ二十代です」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
訂正。そこだけは看過できなかったみたいだ。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_lun3202.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ところで、他人事のように言う君たちには恋人がいるのか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
教室は一瞬で静まりかえった。
[p]
[playse storage="data5/効果音/se1010.ogg" channel="1"]
みな何事もなかったように年間行事のプリントへ目を落とす。作品名『調和』。そのとき教壇からルナ様へ、一瞬ばかり送られた感謝の瞳を僕は忘れない。
[p]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_yat3025.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「そして二大イベントのもうひとつがこちら──」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
八千代さんも何事もなかったかのように、大きく綴った板上の催事名を示す。
[p]
[voice storage="data1/ボイス/v_yat3026.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「──フィリア・クリスマス・コレクション」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
教室の反応は、おもに溜息とも感嘆ともつかない微妙な息遣いだった。
[p]
[stopse channel="1"]
期待より不安。興奮より緊張。中には「たりー」とか「だりー」なんて、あからさまな無気力派もいるみたい。だけど、僕はとても楽しみにしている。それは入学当初から知らされていた、学院最大の年間行事。生徒たちの作品を発表するためのステージイベント。もちろん一観覧客として楽しみにしているけれど、けれど、もしも大会規定で許されているならば。付き人の僕も、在籍生徒（ルナお嬢様）の手伝いという形でショーに関わりたい。それは楽しいことだけじゃなくて、大変なこともいっぱいあるだろうけど、だけど最後にはきっと「ああ楽しかった！」って言える気がするんだ。だから勿体ないなあって思う。なんでみんな、もっとわくわくしないのかなあって思う。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_min3076.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「フィリア・クリスマス・コレクション。なんだっけ、それ」
[p]
[position layer=4 page=fore left=$center top=0]
[image layer=4 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
そもそも知らない子もいたようです。たぶんすごい少数派。
[p]
[layopt layer=5 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj3147.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「湊、あなたそんなことも知りませんの？　入学式の日、なにを聞いていたのかしら」
[p]
[voice storage="data1/ボイス/v_min3077.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え？　や、知ってるよ？　思いだしちゃったよ？　アレでしょ、あの、クリスマスの……パーティー的な……？　あっ、うん、そーだよね、そんな感じだよね」
[p]
[image layer=4 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
[layopt layer=6 page=fore visible=false]
ちらちら僕や瑞穂様の反応を窺いながら、湊は無謀な知ったかぶりを続けた。
[p]
[voice storage="data1/ボイス/v_min3078.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でー？　お客さんとかが？　来ちゃうー……よね！　そうそう、ウッジャウジャ来るんだよね！」
[p]
[image layer=4 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
[voice storage="data1/ボイス/v_min3079.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でー？　音楽とか、もー？　流すのかなー？　うん分かった、流すのね。そう、ガンガン流しちゃうよね」
[p]
[image layer=4 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
観衆の声援。華やかな音楽。踊る照明。ステージの上で、自分たちの作りあげたドレスが脚光を浴びる。それはいわゆるファッション・ショーで、将来プロを目指す生徒たちにとっては遥けき夢の予行演習だ。
[p]
[voice storage="data1/ボイス/v_min3080.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でー？　蝋燭立ててー？　ケーキとかもー？　あ、それはない？　そっか、ケーキじゃなくてターキーとかね？」
[p]
[image layer=4 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
[voice storage="data1/ボイス/v_min3081.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、ターキーもない？　あ、そう。寂しいクリスマスだね。んーと、じゃあ……え、なんだ？　あとクリスマス、なにある？　なに食べるの？」
[p]
[image layer=4 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
[voice storage="data11/ボイス/v_asa1342.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なにも食べません……湊お嬢様……」
[p]
[layopt layer=7 page=fore visible=false]
そういうイベントではないのです。彼女を救いきれなかった僕と瑞穂様は、自らの無力さと湊の食欲旺盛さとに泣いた。おもに後者に泣いた。
[p]
[image layer=4 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
[voice storage="data1/ボイス/v_ufj3148.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ターキーだなんて庶民には贅沢が過ぎるのじゃなくて、湊？　日本人は日本人らしく、ナットゥーや倦怠期でも召しあがっていれば良いのですわ、ホーホホホ！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_03.png"]
[voice storage="data1/ボイス/v_min3082.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ハーハハハ！　ユーシェは今日も元気もりもりだな！」
[p]
[image layer=4 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
ユルシュール様の挑発は、いつも通りすぎてまるで効果がない。
[p]
[playse storage="data5/効果音/se519.ogg" channel="1" loop="true"]
代わりにどこからともなくコンコンコンコンと小刻みの金属音が聞こえてきた。発生源を辿ると血走った形相の名波さんが、金髪ツインテールの藁人形に無数の釘を打ちこんでいた。僕は見なかったことにした。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min3083.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ねーねー、ユーシェに倦怠期勧められたんだけど、倦怠期おにぎりと倦怠期茶漬け、どっちがクリスマスに合うかなあ」
[p]
[image layer=4 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
[voice storage="data11/ボイス/v_asa1343.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うーん、辛子倦怠期は和風ですから、基本的にクリスマスには合わないんじゃないでしょうか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3144.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でも、洋っぽければ大丈夫じゃない？　倦怠期パスタとか」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
ところで今更ですけど、ほんとに誰もツッコまないんですね倦怠期。
[p]
[voice storage="data11/ボイス/v_asa1344.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でしたらフランスパンに辛子倦怠期とマーガリンをまぶした、倦怠期フランスなんてどうでしょう。お手軽だし、意外と美味しいんですよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3084.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうなんだ。それはフラ～ンスって感じだね」
[p]
[image layer=4 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
[voice storage="data1/ボイス/v_miz3145.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「湊、感想雑……」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
はい、湊お嬢様は幼少時代からしばしば感想が雑でございます。
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_03.png"]
[playse storage="data5/効果音/se519.ogg" channel="1" loop="true"]
[voice storage="data1/ボイス/v_ufj3149.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ちょ、ちょっと……ねえ、そんなことより、この教室空調が効き過ぎではないかしら……私、急におぞましい寒気を催しましてよ……」
[p]
[voice storage="data1/ボイス/v_nan3006.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ホーホホ、ホーホホうるせンだよ、フクロウか。憎まれ口叩いて構ってもらおうとかオメエそれ何万世紀前の手口だよ。いまどき乳幼児でも使わねえわ。素直に遊んでくださいってドタマ下げろや断るけどなクソが」
[p]
[font size="2:2"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_ufj3150.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「さ、寒い……まるで雄大なるアルプスの冬ですわ、ぶるぶるぶる……ああ、こんなとき私の可愛いモトカレがワインをぶらさげて駆けつけてくれたなら体が温まりますのに……」
[p]
[font size="24:24"]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_03.png"]
[stopse channel="1"]
年頃の少女が集う教室に震撼が走った。「元カレで温まる？」「まあ、なんて大胆な」「さすが欧米の子は進んでるわね」「マジかよ、あいつ見た目のわりにとんだビッチだな」「きっと下半身も緩しゅ～る」。
[p]
[playse storage="data9/効果音/黄色い歓声～きゃーきゃー.ogg" channel="2"]
[voice storage="data1/ボイス/v_ufj3151.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「な、なんですった！　失礼ね、勝手に早とちりしてあらぬ噂を振りまかないで頂戴。モトカレはただの可愛い犬ですわ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_03.png"]
さらに激震が走った。「元カレはただの犬！？」「従順な性奴隷ってことかしら」「男を屈服させて歪んだ快感を得るのね」「マジかよ、あいつ見た目のわりにとんだドＳだな」「きっと下半身も緩しゅ～る」。
[p]
[playse storage="data9/効果音/黄色い歓声～きゃーきゃー.ogg" channel="2"]
[cm]
[position layer=1 page=fore left=$right top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png" opacity=$00]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_ufj3152.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「ムキー！　さっきからどなたですの！　この誇り高きジャンメール伯が娘・ユルシュールの名を愚弄する不届き者は！　サーシャ、即刻見つけだして引っとらえなさい！」
[p]
[layopt layer=1 page=fore visible=false]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_03.png"]
[voice storage="data1/ボイス/v_ufj3153.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャ！？　サーシャは何をしてますの！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_03.png"]
[voice storage="data1/ボイス/v_sbj3008.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「『マジかよ、あいつ見た目のわりにとんだ淫乱肉奴隷だな』『まさに下半身も緩しゅ～』……え？　あら、お嬢様。呼んだ？」
[p]
[voice storage="data1/ボイス/v_ufj3154.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「Ｏｍａｅｋａｙｏ！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_03.png"]
[fx kind="effect" motion="フラッシュ点滅2"]
[playse storage="data5/効果音/se107.ogg" channel="1"]
ユルシュール様もときにはバラエティ番組で新しい日本語を覚えたりするようです。ホームルームはいよいよ混沌まっさかり。
[p]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[voice storage="data11/ボイス/v_asa1345.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうやら皆さん、もう気持ちがすっかり夏休みに入ってらっしゃるようですね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz3146.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん、今日はいつになく脱線が多いね」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_1_0_04"]
[voice storage="data1/ボイス/v_lun3203.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「脱線してるのは君たちだけだ。本線は止まらず進行してるぞ」
[p]
[faceimg file="ルナ/LUN_F_1_0_01"]
[voice storage="data1/ボイス/v_yat3027.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「えー、そして翌々年３月の卒業式についてですが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png" opacity=$FF]
[playse storage="data5/効果音/se811.ogg" channel="1"]
止まらず進行どころか、すでに列車は終着駅のホームへ侵入していた。
[p]
[voice storage="data1/ボイス/v_miz3147.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「どうしよう朝日、いつの間にか仰げば尊い感じになっちゃってる」
[p]
[layopt layer=1 page=fore visible=false]
[faceimg file="花之宮瑞穂/MIZ_F_1_2_03"]
[voice storage="data11/ボイス/v_asa1346.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「残念です。フィリコレについては、私も早いうちから心の準備をしておきたかったのですけど」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3085.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ようし、みんなで謝って話を戻してもらおう」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_05.png"]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_05.png"]
[voice storage="data1/ボイス/v_min3086.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「先生ごめんなさい！　私たちは！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_05.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[stopse channel="1"]
[cm]
[font color="#99ccff"]瑞穂＋ユルシュール＠在校生たち[/font][r]「私たちは！」
[p]
[voice storage="data1/ボイス/v_miz3148.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂＠在校生たち[/font][r]「私たちは！」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_05.png"]
[voice storage="data1/ボイス/v_ufj3155.ogg"]
[cm]
[font color="#99ccff"]ユルシュール＠在校生たち[/font][r]「私たちは！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
[voice storage="data1/ボイス/v_min3087.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ぶっちゃけ話を聞いてませんでした！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_05.png"]
[cm]
[font color="#99ccff"]瑞穂＋ユルシュール＠在校生たち[/font][r]「聞いてませんでした！」
[p]
[voice storage="data1/ボイス/v_miz3149.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「聞いてませんでした！」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_05.png"]
[voice storage="data1/ボイス/v_ufj3156.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「聞いてませんでした！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[voice storage="data1/ボイス/v_min3088.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「楽しかった！　夏休み！」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[cm]
[font color="#99ccff"]瑞穂＋ユルシュール＠在校生たち[/font][r]「夏休み！」
[p]
[voice storage="data1/ボイス/v_miz3150.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「夏休み！」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data1/ボイス/v_ufj3157.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「夏休み！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[voice storage="data1/ボイス/v_min3089.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「美味しかった！　倦怠期！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_04.png"]
[cm]
[font color="#99ccff"]瑞穂＋ユルシュール＠在校生たち[/font][r]「フランスパンとも意外に合います！」
[p]
[voice storage="data1/ボイス/v_miz3151.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「フランスパンとも意外に合います！」
[p]
[image layer=6 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_2_00.png"]
[voice storage="data1/ボイス/v_ufj3158.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「フランスパンとも意外に合います！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data1/ボイス/v_sbj3009.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「恐くなかった！　適齢期！」
[p]
[cm]
[font color="#99ccff"]瑞穂＋ユルシュール＠在校生たち[/font][r]「だって仕事が恋人だもの！」
[p]
[voice storage="data1/ボイス/v_miz3152.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だって仕事が恋人だもの！」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_05.png"]
[voice storage="data1/ボイス/v_ufj3159.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だって仕事が恋人だもの！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[voice storage="data1/ボイス/v_yat3028.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「えー、それでは卒業証書を配ります。相沢さん──」
[p]
[faceimg file="山吹八千代/YAT_F_1_0_02"]
[voice storage="data1/ボイス/v_min3090.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「待ってええええ……せんせえごめんなさいいいぃぃぃ……！」
[p]
[image layer=4 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_s_1_1_08.png"]
[playbgm storage="data1/音楽/bgm50.ogg"]
[playse storage="data5/効果音/se146.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3204.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「山吹教諭、すまないが話を少々戻してくれないか。フィリコレに関して、私ももう一度頭を整理したい」
[p]
[faceimg file="ルナ/LUN_F_1_0_01"]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[voice storage="data1/ボイス/v_yat3029.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「そうですか。真面目に聞いていた桜小路さんがそう言うなら仕方ありませんね」
[p]
[faceimg file="山吹八千代/YAT_F_1_0_01"]
八千代さんは予定調和のような芝居じみた溜息を漏らした。
[p]
[voice storage="data1/ボイス/v_ufj3160.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャ。今日のあなたは少々血の気が余っているようだから、しばらく廊下の向こうで北斗に遊んでもらってらっしゃい」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data1/ボイス/v_miz3153.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうですね。お願いできますか、北斗」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_00.png"]
[voice storage="data1/ボイス/v_hok3006.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「愚問です。瑞穂様の命とあらば、あの者の魂を大地に還すことさえ厭いません」
[p]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_sbj3010.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「フッ、圧倒的な美技に魂を抜かれるのは君の方だよ。ハハハ！　さあ、おいで！　可愛いベビードール！」
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[playse storage="data5/効果音/se049.ogg" channel="1"]
[playse storage="data9/効果音/se303.ogg" channel="2"]
仲良しのふたりは今日も元気にお外へ駆けていった。
[p]
[voice storage="data1/ボイス/v_min3091.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「七愛もお願い、見届け役！」
[p]
[layopt layer=2 page=fore visible=false]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_05.png"]
[voice storage="data1/ボイス/v_nan3007.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「行ってまいります。七愛はお嬢様の千里眼。美しい[ruby text="がんか"]眼窩[/ruby]に[ruby text="はま"]嵌[/ruby]った二つの宝玉に代わり、七愛は見届ける。彼らの体が朽ちゆく様を」
[p]
[font size="18:18"]
ぶつぶつ呟きながら名波さんも出ていった。
[p]
[font size="24:24"]
[position layer=2 page=fore left=1600 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[stopse channel="1"]
[playse storage="data9/効果音/se303.ogg" channel="2"]
そして八千代さんがホームルームを再開した。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[layopt layer=2 page=fore visible=false]
[stopbgm]
[voice storage="data1/ボイス/v_yat3030.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「フィリア・クリスマス・コレクション。通称『ＦＣＣ』または『フィリコレ』、あるいはシンプルに『ショー』」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
[voice storage="data1/ボイス/v_yat3031.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「皆さんが授業の中で作りあげた作品を、ファッション・ショー形式で一般公開するイベントです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun3205.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んー……」
[p]
[faceimg file="ルナ/LUN_F_1_2_05"]
[voice storage="data11/ボイス/v_asa1347.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
いきなりルナ様が眉をしかめた。なんだろう。気になったけど、また話の腰を折るのも気が引ける。あとで聞いてみようと思った。
[p]
[stopse channel="2"]
[voice storage="data1/ボイス/v_yat3032.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「開催日については現在調整中ですが、その名の通りクリスマス前後になるかと思います」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
いまから５ヵ月後だ。楽しみだけど、この数字は長いような短いような。
[p]
[voice storage="data1/ボイス/v_yat3033.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「会場には一般のお客さまはもちろん、いわゆるプレスや業界関係者の方も大勢お見えになる予定です」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
一例として、八千代さんはナンバーワン誌『クワルツ・ド・ロッシュ』をはじめ、錚々たる誌名やデザイナー名を羅列した。それらを聞かされた僕らの目は丸くなった。
[p]
[voice storage="data1/ボイス/v_miz3154.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「驚きました。大がかりなイベントになるとは聞いてましたが、それほどまでに注目を集めているのですね」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_07.png"]
[voice storage="data1/ボイス/v_min3092.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ねー？　うちら、単に学芸発表会のおしゃれ版だと思ってたよねー？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
[voice storage="data1/ボイス/v_miz3155.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「う、うん」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_03.png"]
そこに同意したのは、Ｎｏと言えない大和撫子だけだったけど。
[p]
[voice storage="data1/ボイス/v_min3093.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どどど、どうすっぺえ……そんな御大層な方々に、オラみたいな初心者が授業で教科書見ながら作った服なんか、とんとお見せできないだよ……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[voice storage="data1/ボイス/v_yat3034.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「柳ヶ瀬さんは本当に何も知らないんですね。生徒一人一人の作品を発表するわけではありません。四人一組の班ごとに制作してもらうことになります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_09.png"]
[voice storage="data1/ボイス/v_min3094.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あー、そっか。そういや前に、グループ単位での授業もあるとかって言ってたっけ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
[voice storage="data1/ボイス/v_min3095.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はあ、よかった。それなら班の中で役割分担して、それぞれが得意分野を受けもてば……うん、それならどの班もそれなりに見せられる物ができるかもだ」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_ufj3161.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はん、そんな心配いりませんわよ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data1/ボイス/v_ufj3162.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どうせそういった世界レベルの方々は『あのＪ・Ｐ・スタンレーがオーガナイズしたショー』を見に来るのであって、つまるところ、そこに登壇する素人学生のお遊戯作品なんてまともに見る気もないでしょうから」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_09.png"]
[voice storage="data1/ボイス/v_yat3035.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「それは、ええ、たしかに……完全には否定しきれないかもしれません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_03.png"]
あらためて実感する。ジャンはこの世界じゃそれほど吸引力のある才能なんだ。
[p]
[voice storage="data1/ボイス/v_yat3036.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「だけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3206.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だけどだ」
[p]
[faceimg file="ルナ/LUN_F_1_0_01"]
八千代さんの逆接に、ルナ様が同じ言葉をかぶせた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_07.png"]
それは私が言いたい、という悪戯な光がその目にきらめいていた。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_lun3207.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だけど、だからこそ、そういう連中のラクダみたいな目を、私たちの才能でかっ開いてやりたいとは思わないか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
教室に一瞬の静寂が訪れた。しかし僕がすぐに頷いた。
[p]
[voice storage="data11/ボイス/v_asa1348.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「素敵です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
僕は生徒じゃなくて、生徒の付き人だけど、許されるかぎりのバックアップをしたい。
[p]
[position layer=5 page=fore left=1140 top=0]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_09.png"]
[voice storage="data1/ボイス/v_ufj3163.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ふん」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[playse storage="data5/効果音/se309.ogg" channel="1"]
まず、ユルシュール様が敢然と立ちあがった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[voice storage="data1/ボイス/v_ufj3164.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「先に言われてしまいましたわね。私も丁度そう思っていたところですわ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_09.png"]
続いて、瑞穂様が小さく手を上げた。
[p]
[position layer=6 page=fore left=140 top=0]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_03.png"]
[voice storage="data1/ボイス/v_miz3156.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……うん、ちょっと私も思うところあって……そういうの、いいかも……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_2_00.png"]
次に、湊が身を乗りだした。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_02.png"]
[position layer=4 page=fore left=815 top=0]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_min3096.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「面白そうだな。オレも入れろよ」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_1_00.png"]
[playse storage="data5/効果音/se309.ogg" channel="1"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
最後に、僕がもう一度言った。
[p]
[position layer=2 page=fore left=465 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[voice storage="data11/ボイス/v_asa1349.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「素敵です。皆さま、お手伝いさせてください」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
ルナ様は口の端を吊りあげて満足げに微笑んだ。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3208.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「決まりだな。いま決起した者は、放課後サロンに集合だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
そんな僕たちを、八千代さんは慈母のような笑顔で見守っていた。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_00.png"]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data1/ボイス/v_yat3037.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「うん、うん……立派な向上心です、先生嬉しいです。私にできることがあったら何でも言ってくださいね」
[p]
[faceimg file="山吹八千代/YAT_F_1_0_00"]
[voice storage="data1/ボイス/v_min3097.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あっ、それじゃひとつ分からないことがあるんですけど」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
[voice storage="data1/ボイス/v_yat3038.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「なあに？　なんでも聞いてごらんなさい」
[p]
[faceimg file="山吹八千代/YAT_F_1_0_04"]
[voice storage="data1/ボイス/v_min3098.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「せんせー彼氏いないって本当ですか」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_08.png"]
[voice storage="data1/ボイス/v_yat3039.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ほーたーるのー」
[p]
[faceimg file="山吹八千代/YAT_F_1_0_04"]
長い夏休みの始まる前日、この良き日に、私立フィリア女学院では柳ヶ瀬湊の卒業式がしめやかに執りおこなわれたという。
[p]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
[layopt layer=2 page=fore visible=false]
[position layer=4 page=fore left=640 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_08.png"]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[voice storage="data1/ボイス/v_min3099.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ま、帰ってきたけどね」
[p]
[playbgm storage="data1/音楽/bgm13.ogg"]
放課後。特別指導室へ連行された湊が、遅れてサロンへやってきた。どこか一皮剥けたような、一時間前とは違う柳ヶ瀬湊がそこにいるような気がした。
[p]
[layopt layer=6 page=fore visible=false]
[voice storage="data1/ボイス/v_miz3157.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ど、どうだった……？」
[p]
[voice storage="data1/ボイス/v_min3100.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん。山吹先生は大人だったよ」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_1_00.png"]
漠然とした質問に、淡々と解答する湊。
[p]
[voice storage="data1/ボイス/v_min3101.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ところでみんな、恋と愛の違いって知ってる？　あのね、好きなひとのすべてを知るまでが恋で。すべてを知ってから、それを赦しつづけるのが愛なんだよ。ふふっ」
[p]
[layopt layer=2 page=fore visible=false]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_09.png"]
湊は顔が笑ってるけど目が笑ってなかった。
[p]
[voice storage="data1/ボイス/v_miz3158.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、どうしよう。湊が恋愛経験豊富っぽい香りを発してる」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data11/ボイス/v_asa1350.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ど、どうしようと言われましても……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
空白の一時間。いったい湊はどれほど厳しい教育指導を受けたのだろう。
[p]
[voice storage="data1/ボイス/v_min3102.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やあ、朝日。なぜ人間という動物は、繁殖本能にいちいち恋愛などという名を与えて過剰に賛美するのだろうね。これも知恵の実を食して羞恥を覚えてしまった種の、逃れられない十字架なのかな」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa1351.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、どうしましょう。湊お嬢様が自己啓発っぽい香りを発しておいでです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3209.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「熱血少年漫画でも与えて小一時間ほどフタしとけ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data11/ボイス/v_asa1352.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ど、どうぞ、湊様。『デニムの玉子様』最新刊です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3159.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ、だめ！　それはいま危険、違う方に目覚めちゃう」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data11/ボイス/v_asa1353.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうなんですか？　じゃあ『里子のパスケ』は？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3160.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「最悪。いまが旬」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data11/ボイス/v_asa1354.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「難しいんですね。じゃあ『スクラップラー牙』とか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3161.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それなら大丈夫」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data11/ボイス/v_asa1355.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「よかった、処方許可が出た……さあ湊お嬢様、こちらでゆっくり読む薬をどうぞ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_ufj3165.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ではその間に、私たちは話し合いの続きをいたしましょう」
[p]
[faceimg file="ユルシュール/UFJ_F_1_0_00"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data1/ボイス/v_min3103.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いやあ、カマキリって強いんだねえ」しばらくして湊が、憑き物の落ちたような笑顔で戻ってきた。
[p]
[playbgm storage="data1/音楽/bgm13.ogg"]
[voice storage="data11/ボイス/v_asa1356.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、お帰りなさいませ、湊お嬢様。ご気分はいかがですか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3104.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ん？　へーきだよ？　わりとマンティス」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_00.png"]
Ｍａｎｔｉｓ［英］蟷螂。カマキリ。
[p]
[playse storage="data9/効果音/se064.ogg" channel="1"]
うん。よく分からないけど、これこそ健全な湊だ。
[p]
[voice storage="data1/ボイス/v_min3105.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んだば、どうだいショーについては」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_lun3210.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、大体アウトラインは固まったと思う。順を追って話そう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_lun3211.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代の言によれば、フィリアコレクションには、生徒が授業の中で制作した作品を発表するということだったが……私はまず、そこが気に入らなかった」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
八千代さんがショーの説明をしているとき、ルナ様の表情が不機嫌に歪んだのはそのせいだった。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min3106.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんで？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
[voice storage="data1/ボイス/v_lun3212.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「当然だろう。授業は授業だ。効率的に技を磨き、感性を育て、知識や経験を積ませることに特化した場だ。その性格上、そこで生みだされるものが習作の域を出ることはない。私に言わせればな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_min3107.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うんうん、そっかー」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_2_04.png"]
と言って僕を振りむいた湊の空笑い。
[p]
[voice storage="data1/ボイス/v_min3108.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……なんて？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_08.png"]
[voice storage="data11/ボイス/v_asa1357.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええと、おそらくルナ様は『習作』ではなく『作品』を世に出したいのだと思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3213.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
反論がなかったから、僕の推測は外れていないんだろう。
[p]
[voice storage="data1/ボイス/v_ufj3166.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ふん、さすがは我がライバル。やはり天才同士、似た考えに至ってしまうようですわね」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[voice storage="data1/ボイス/v_min3109.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ユーシェも？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj3167.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ。学院から出される課題では、なんというのかしら、モチベーションが上がりきらないというか……」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[voice storage="data1/ボイス/v_ufj3168.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「教室で大勢のいる中、さぁやれ！　なんて言われましても、いまひとつ天才のインスピレーションが閃きませんのよね」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[voice storage="data1/ボイス/v_min3110.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「瑞穂は？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_02.png"]
[voice storage="data1/ボイス/v_miz3162.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「学校の授業って、何時から何時までとかきっちり枠が決められてるけど、自分のペースで作業したいときってあるでしょう？」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data1/ボイス/v_miz3163.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「すごく調子いいときとか、何時間でも集中切らさないで続けたかったりするし。逆に体調が悪くて頭が回らないような日でも、学校の授業では機械的に手を動かさなきゃいけないし」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data1/ボイス/v_min3111.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なるほどねー。出来るひとには出来るひとの悩みがあるんだねー」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
[voice storage="data1/ボイス/v_min3112.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私は出来ない子だから、単にフツーに授業受けてるだけじゃ追っつかないって意味で、みんなと一緒にがんばるよ」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_03.png"]
[voice storage="data1/ボイス/v_lun3214.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「よく言ってくれた。そういう君だから、私は昔から評価してるんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
同感です。湊は昔からとても頑張り屋さんで──
[p]
[voice storage="data1/ボイス/v_min3113.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日はどうなの」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_07.png"]
[voice storage="data11/ボイス/v_asa1358.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[voice storage="data11/ボイス/v_asa1359.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……え？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3114.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えじゃなくて、だから、授業だけで満足してたらフィリコレ戦えないよねって話。朝日の意見は？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_01.png"]
[voice storage="data11/ボイス/v_asa1360.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、失礼しましたすみません。私も皆さまと同じように考えております」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa1361.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もっとも、私は正規の班員ではないので、意見させていただくのもおこがましいのですが……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3215.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、くだらないことを言うな。八千代もああ言ってただろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
ホームルームの最後にルナ様が確認してくれた。大会規定にはこんな条項があったらしい。特別生徒（甲）は専属の使用人（乙）に対し、望むなら助力を請うことができ、本規定においてその範囲は限定しない。
[p]
[voice storage="data1/ボイス/v_lun3216.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「つまり我々は四人ともメイド持ちだから、桜小路班は総勢八名とも考えられるな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_ufj3169.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうですわね。ジャンメール班は総勢八名とも考えられますわね」
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[position layer=7 page=fore left=1920 top=0]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[position layer=11 page=fore left=1920 top=0]
[image layer=11 page=fore storage="data2/画像/bg/bg18a.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_07.png"]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[stopbgm]
[playse storage="data5/効果音/se118.ogg" channel="1"]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[position layer=1 page=fore left=240 top=0]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_07.png"]
[position layer=2 page=fore left=-640 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[position layer=3 page=fore left=1040 top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
[position layer=4 page=fore left=-640 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_07.png"]
[position layer=5 page=fore left=-640 top=0]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[position layer=6 page=fore left=-640 top=0]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[position layer=7 page=fore left=640 top=0]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_sbj3011.ogg"]
[font color="#99ccff"]サーシャ[/font][r]「話は美かせてもらったわ！」
[p]
[image layer=13 page=fore storage="effect/集中線1"]
[playbgm storage="data1/音楽/bgm20.ogg"]
[voice storage="data1/ボイス/v_nan3008.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ばばーん」
[p]
[voice storage="data1/ボイス/v_min3115.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「な、なにィ！　馬鹿な、おまえたちは──」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_05.png"]
[voice storage="data1/ボイス/v_min3116.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「──伝説の柳ヶ瀬班暗黒三銃士！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_05.png"]
[voice storage="data1/ボイス/v_ufj3170.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「な、なんですって……あれがあの伝説のジャンメール班暗黒三銃士……」
[p]
[layopt layer=13 page=fore visible=false]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_hok3007.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「お待たせして申し訳ありません、瑞穂様。花之宮班帝国遊撃隊、ただいま推参いたしました」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
[voice storage="data1/ボイス/v_ufj3171.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「よしなに。貴女方には期待してますわよ、ジャンメール班帝国遊撃隊」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[voice storage="data11/ボイス/v_asa1362.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あのう、それではお言葉に甘えてご意見させていただきますけど、一応チーム名は統一しておいた方がよろしいんじゃないかと……」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
[voice storage="data1/ボイス/v_ufj3172.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうですわね。皆さんつまらないいがみ合いはやめて、朝日の言うとおりチーム名はジャンメール班に統一いたしましょう」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[voice storage="data1/ボイス/v_lun3217.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ、名前なんて所詮は識別符に過ぎん。正直なんでもいい。ただしジャンメール班を除く」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_ufj3173.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ムキー！　私だって本当は桜小路班以外ならなんだっていいですわよ！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz3164.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あのう、ここは公平に、私たち四人以外のひとに決めてもらってはどうでしょう」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data1/ボイス/v_min3117.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、いいねそれ。じゃあ朝日、決めて」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_2_04.png"]
[voice storage="data11/ボイス/v_asa1363.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぼっ……私！？　なんでっ？」
[p]
[faceimg file="朝日/ASA_F_1_0_15"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_01.png"]
[stopse channel="1"]
[cm]
[layopt layer=11 page=fore visible=false]
[layopt layer=0 page=back visible=false]
[position layer=1 page=fore left=1520 top=0]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_07.png"]
[position layer=2 page=fore left=140 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[position layer=3 page=fore left=2320 top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
[position layer=4 page=fore left=465 top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_01.png"]
[position layer=5 page=fore left=1140 top=0]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[position layer=6 page=fore left=815 top=0]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[position layer=7 page=fore left=1920 top=0]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3118.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、なんとなく。いちばん角が立たないかなーって。そんな感じしない？」
[p]
[voice storage="data1/ボイス/v_ufj3174.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ハア？　そうかしら？　朝日・七愛・北斗・サーシャ……あら、たしかに朝日がいちばんまともですわね」
[p]
[layopt layer=11 page=fore visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_sbj3012.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ＨａＨａＨａ！　参ったな、あのクソガキあんなこと言ってやがるぜ」
[p]
[layopt layer=3 page=fore visible=false]
[faceimg file="サーシャ/SBJ_F_0_0_04"]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_miz3165.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「どう、朝日？　だれ班にするか決まった？」
[p]
[layopt layer=1 page=fore visible=false]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data11/ボイス/v_asa1364.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やっ、そんな、聞かれましても！　困ります、私には決められません！」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_15.png"]
[voice storage="data1/ボイス/v_min3119.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「大丈夫だよ、朝日の決定なら誰も文句言わないし」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_2_04.png"]
[voice storage="data1/ボイス/v_miz3166.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうだよ？　みんな朝日のこと、私ほどじゃないとは言え大好きなんだから。私ほどじゃないとは言え」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data1/ボイス/v_min3120.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「この子なんで二回言った？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_02.png"]
[voice storage="data1/ボイス/v_ufj3175.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「べっ、べつに私は、朝日のことが好きとかそういうわけじゃありませんわよ！　ただ、まあ、よく出来たメイドだから？　そういう意味では多少評価しておりますけど。多少評価しておりますけど」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[voice storage="data1/ボイス/v_min3121.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なにそれ、流行ってんの？」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_2_04.png"]
[voice storage="data1/ボイス/v_lun3218.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まったく、君たちは揃いも揃って朝日マニアか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_lun3219.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、そうだな。なんなら、もういっそ朝日班でいいんじゃないか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data11/ボイス/v_asa1365.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……ルナお嬢様、そんな御冗談は……」
[p]
[image layer=7 page=fore storage="data9/立ち絵/朝日/asa_s_1_0_08.png"]
[cm]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data1/ボイス/v_miz3167.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん、それいい！　私、賛成！　私、賛成！」
[p]
[voice storage="data11/ボイス/v_asa1366.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_00.png"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_05.png"]
[voice storage="data1/ボイス/v_min3122.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わ、私だって賛成！　私だって賛成！」
[p]
[voice storage="data11/ボイス/v_asa1367.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええっ？」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_16.png"]
[voice storage="data1/ボイス/v_ufj3176.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「まあ、落としどころとしては悪くありませんわね。落としどころとしては悪くありませんわね」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[voice storage="data11/ボイス/v_asa1368.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えええええええーっ！？」
[p]
[font size="29:29"]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_15.png"]
[fx kind="effect" motion="def"]
こうして僕たちのチーム名は決まってしまった。
[p]
[font size="24:24"]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
団体名『朝日班』。外国人プレス向けには『ライジング・サン』で登録した。
[p]
[voice storage="data11/ボイス/v_asa1369.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううう……ただのメイドが看板背負うなんて荷が勝ちすぎます……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[image layer=7 page=fore storage="data9/立ち絵/朝日/asa_s_1_0_14.png"]
[voice storage="data1/ボイス/v_lun3220.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「和をはかるための旗頭として、君は適役なんだ。すまないが頼まれてくれ」
[p]
[voice storage="data11/ボイス/v_asa1370.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……ありがたい栄誉を賜りまして、精一杯我慢します……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_12.png"]
なんだか名波さんの視線が痛い気もしますがそれも我慢します。
[p]
[stopbgm]
[voice storage="data1/ボイス/v_lun3221.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「よし、では今日のまとめとして所信表明だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun3222.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「我が朝日班では、来たる１２月のフィリア・クリスマス・コレクションにおいて、世界レベルのトップデザイナーたちから一定の評価を獲得するため、班員みなの力を結集し、もんのすげえ極上のドレスを作る」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
[voice storage="data1/ボイス/v_lun3223.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのためには、他の生徒たちのように通常授業の課題で甘んじたりしない。休日や放課後等を費やし、一流と呼ばれる連中の目が引っくりかえるような、もんのすげえ極上のドレスを作る」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_lun3224.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「せっかくこのメンバーでチームを組めたんだ。悪い意味での馴れ合いは無しだ、ときに厳しい言葉をぶつけ合う結果になろうと互いに妥協はせず、もんのすげえ極上のドレスを作ろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_lun3225.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「以上だ。細かいことはおいおい詰めていくだろうが、ここまでで疑問点はあるか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj3177.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なぜ当然のようにルナが仕切っているのか、それが最大の疑問ですけど、まあ今日のところはいいですわ」
[p]
[cm]
[position layer=1 page=fore left=515 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[position layer=1 page=fore left=390 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_ufj3178.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「私がいま聞きたいのはひとつ。チーム内の役割分担ですの」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
小さな緊張が走った。ユルシュール様が確認したいのは、つまり服作りの要、デザイナーを誰が担当するのか。という点だろう。どのパートも重要なことに変わりはない。だけどやっぱりデザイナーは花形だし、誰もが一度は憧れるところだ。[ruby text="てら"]衒[/ruby]わずに考えれば、当然、学内でもっとも優秀な評価を得ているルナ様に白羽の矢が立つ。もしここで当人が自ら立候補したなら、クワルツ賞一次審査通過という実績もあるし、ユルシュール様でさえ現実的な反論はできないだろう。しかしルナ様は言った。
[p]
[voice storage="data1/ボイス/v_lun3226.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「民主的に決めようじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_lun3227.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「各自、フィリアコレクションでモデルに着せるためのデザイン画を実際に起こしてみよう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_lun3228.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「一点に限るとは言わないが、数ばかり多くても弊害がある……そうだな、一人三点にしようか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[voice storage="data1/ボイス/v_lun3229.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「一週間後、その三点を持ちよって集合。メンバー全員で審査する。最終的には多数決になるかもしれないが、他に適切な選考手段が思いつかない。どうだ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_ufj3179.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それで構いませんわ。要はその場の全員に、このデザインこそナンバーワンだと唸らせるようなものを描きあげてくれば良いのでしょう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_lun3230.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そういうことだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
これ以上ないシンプルな決着方法だ。それだけに白黒がはっきり付く。付きすぎる。破れた者は言い訳ができない。それなら僕は──
[p]
[voice storage="data1/ボイス/v_lun3231.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。もちろん君もこのコンペに参加するだろうな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa1371.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=7 page=fore storage="data9/立ち絵/朝日/asa_s_1_0_01.png"]
無意識のうちに返答が一瞬遅れた。
[p]
[voice storage="data11/ボイス/v_asa1372.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……よろしいのですか」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_09.png"]
[voice storage="data1/ボイス/v_lun3232.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「無論だ。全力でかかってこい、悔いの残らないようにな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
重い言葉だった。余裕とも違うその頬笑みには、絶対王者の貫録があった。優しくて厳しい、そんな頬笑みだった。
[p]
[voice storage="data11/ボイス/v_asa1373.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun3233.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「悔いの残らないようにな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_min3123.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんでみんな二回言うの？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_0_08"]
[cm]
[stopbgm]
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

*SecneBack
[jump target="*RouteBunki" storage="scenario/select.ks"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C07_BAD01.ks" target="*MAIN"]
