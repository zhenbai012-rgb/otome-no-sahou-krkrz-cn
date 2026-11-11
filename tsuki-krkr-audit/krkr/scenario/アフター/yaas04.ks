; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"スマイルは時価になります\"|\"１月１２日\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/YAAS05.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data12/画像/bg/bg24f.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
木曜定休をはさんで、週末の土曜日。今日は開店前の時間に、早めに来てもらってミーティングを行うことにした。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[voice storage="data13/ボイス/v_min32216.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「今日はまた、新しい接客スタイルを取り入れようと思います。前とは百八十度違った方向で」
[p]
[cm]
[image layer=0 page=back storage="data12/画像/bg/bg61as.png"]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data13/ボイス/v_asa32221.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「チーフは少し苦手そうですが、みんなで頑張って練習しましょう」
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data12/ボイス/v_nan32153.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……何となく分かる。客に媚びを売る系統なら、私はもれなく苦手」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data12/ボイス/v_y4232044.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「私もどっちかと言えば苦手です。表面上ならいくらでも演技できますけど。や、表面上って言っても真面目にやらないわけじゃないっす」
[p]
[voice storage="data12/ボイス/v_y4332041.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「口調が既にぞんざいじゃないですか。ないっすとか、どこの野球少年ですか。野球萌えですか」
[p]
[voice storage="data13/ボイス/v_min32217.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「小泉、野球好きなんだ。地元の高校が甲子園出たりするとワクワクするよね。普段聞かないラジオとか聞いちゃうよね」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[voice storage="data12/ボイス/v_y4332042.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「そこはつっこまないでもらった方が、円滑に進むと思います。天王寺さんは休みなんですか？　媚びるというか、ご主人様への対応は一番甘いと思うんですが」
[p]
[voice storage="data13/ボイス/v_asa32222.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「さっき連絡が来たんですが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32218.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あー、あのメールね。天王寺はみんなに見せて欲しいと思ってるはずだから、公開しちゃえ」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
湊に言われて、僕はスマートフォンを操作して天王寺さんから送られてきたメールを表示し、皆に見せた。
[p]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
『メイゎ……がんばった……でも……もぅつかれちゃった……ヒール……折れて……イタイょ……ゴメン……ぉくれます……でも……メイとミナトンゎ……ズッ友だょ……！！』
[p]
[voice storage="data12/ボイス/v_y4232045.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「あー……こういう方向か。天王寺、社会をなめてますね」
[p]
[voice storage="data12/ボイス/v_y4332043.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「こういうこと本当にする人、初めて見ました。ある意味で感動してます」
[p]
[voice storage="data12/ボイス/v_nan32154.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「勝手にミナトンとか言い出す女は、私の後輩にふさわしくない。私と副店長こそがズッ友」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_17.png"]
[voice storage="data13/ボイス/v_min32219.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そーだ、なんでミナトンって呼ばれてんの私。別にいいんだけど、恥ずかしいよね。子供の頃のアダ名って」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_15.png"]
ゆうちょは恥ずかしいっていうか、もう慣れたよ。と僕は顔だけで返事をする。湊はたはは、と頬をかいていた。
[p]
[voice storage="data13/ボイス/v_asa32223.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええと、天王寺さんが見本を見せてくれると一番良かったんですけど。今日はですね、みんなにアイドルみたいに振る舞ってもらおうと思います」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data12/ボイス/v_y4232046.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「すみません、急に家の玄関の鍵を閉めたかどうかと、日頃疎遠にしている母の体調が心配になってきたんで帰ってもいいですか？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data12/ボイス/v_y4332044.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「ツンツンの時だけ参加してると、そういう人だと思われますよ。ここは自分を捨てたらどうですか？　私もプロとして覚悟は出来てますよ」
[p]
[voice storage="data13/ボイス/v_asa32224.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「写真を撮るサービスの時に、今まではみんな普通に撮っていましたけど、今回はある筋から教えてもらった決めポーズを導入します。副店長、チーフ、お手本をお願いします」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32220.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私の親友がアイドル大好きで、うちの店を良くするためのアイデアを山ほど出してくれたんだけど、一番無難なアイデアだったんだよね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data12/ボイス/v_nan32155.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「副店長と一緒なら、私はどんなことでもやります」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_10.png"]
名波さんはこういう時はとても頼もしい。瑞穂お嬢様、あなたのアイデアが今生かされようとしています。
[p]
[voice storage="data12/ボイス/v_y4232047.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「はー……自分が絶対しそうもないバイトがしたいって言って入ったの、今まで忘れてました」
[p]
[voice storage="data12/ボイス/v_y4332045.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「ちゃんと黙っててあげますし、同じ学校の人が万が一来たりしたら、一緒に隠れましょう。私と宝井先輩は、今日だけ運命共同体です」
[p]
[voice storage="data13/ボイス/v_min32221.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃ、じゃあ……行くよ、七愛。えーと、こういう感じ。わかった？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_15.png"]
[voice storage="data12/ボイス/v_nan32156.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「頭では理解できましたが、有効性はあまり……いえ、出来る限りのことはします」
[p]
[image layer=4 page=fore storage="data12/立ち絵/名波七愛/nan_s_0_0_16.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
湊と名波さんが打ち合わせをする。写真を撮るときのリハーサルとして、僕はカメラを準備して二人に向けた。
[p]
[voice storage="data13/ボイス/v_asa32225.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こっちに向かってお願いします、二人共。とびきりの笑顔で」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32222.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「う、うん……七愛、いくよ！　いっせーのーでっ！」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_11.png"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=11 page=fore storage="data12/画像/ev_after/min36a.png"]
[playbgm storage="data1/音楽/bgm23.ogg"]
[playse storage="data5/効果音/se_キラキラ.ogg" channel="1"]
[voice storage="data13/ボイス/v_min32223.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「横ぴぃーーーーす！」
[p]
[fx kind="ef01" file="effect/カメラフラッシュ1"]
[facehide]
[voice storage="data12/ボイス/v_nan32157.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「横ぴーす！」湊と名波さんが振り返ってポーズを決めた瞬間、僕たちの頭上に審議のランプがともった。とても可愛いと思うし、絵になると思う。スタンプを集めないと辿り着けない写真撮影が、唯一メイドがフレンドリーかつ、快活に振る舞う瞬間として印象づけられる。けれど、どうしてだろう。何かが足りない、と思ってしまうのは。
[p]
[voice storage="data12/ボイス/v_y4232048.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「まずポーズ自体にツッコミを入れたいですけど、うちのお店のポップな雰囲気には合ってますね」
[p]
[fx kind="ef01" file="none"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_y4332046.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「あの冷静なチーフが満面の笑みを浮かべていると、私もそんなふうに笑えるかどうかが不安になります」
[p]
[voice storage="data13/ボイス/v_y4532022.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「そのスマイルを見ていると、一抹の保安官がパスアウェイします」山鳩さんの言っていることはよく分からないけど、宝井さんのように好意的な評価もある……と思ったんだけど。
[p]
[cm]
[image layer=11 page=fore storage="data12/画像/ev_after/min36b.png"]
[voice storage="data13/ボイス/v_min32224.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私たちって、こういうノリが致命的に合ってなくない？　薄々と気づいてはいたけど」
[p]
[voice storage="data12/ボイス/v_nan32158.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「私も無理をしている感がどうしても滲み出てしまいます……こんなことでは逆に、指名が減少するのでは……」
[p]
[voice storage="data13/ボイス/v_asa32226.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんなことないですよ？　可愛かったですよ、すごく」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_y4232049.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「店長、これは一朝一夕で身につくものじゃないですよ。私は一日中やっても慣れない自信があります」
[p]
[voice storage="data12/ボイス/v_y4332047.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「スタンプが溜まるお客さんは、一日に数人いるか居ないかですが……決めポーズ、練習する意味ありますか？」
[p]
[voice storage="data13/ボイス/v_asa32227.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、今日はキャンペーン中ですから、お客様が来店なさる度に全員『横ピース』でお迎えします」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32225.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「アイドルってこんなに過酷だったんだ……天王寺のことなめてた。あの子、ものすごい逸材だ」
[p]
[voice storage="data12/ボイス/v_nan32159.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ある人からメールで勧められたのですが、私はメイドを辞めてＳＭクラブに転職した方がいいのかもしれません……」
[p]
[voice storage="data13/ボイス/v_y4532023.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「確かにあなたのキャラクターにはボンデージがフィットしそうですね、ミス七愛」
[p]
[voice storage="data12/ボイス/v_y4232050.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「ハロワとかで紹介されなさそうな職業だよね、ＳＭクラブの女王様って」
[p]
[voice storage="data12/ボイス/v_y4332048.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「チーフには、いつも媚びないでいてもらいたいんですけど……私も媚びない女を目指していますから」それでメイド喫茶に入ってきてしまうというのも、一種のツンデレだろうか。けれど意外にそういう人の方がお客さんに受けたりするから、この業界は奥が深い。
[p]
[voice storage="data13/ボイス/v_min32226.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ねえゆうちょ、可愛げってどこに売ってるの？　私今から１ダース買ってくる。ほんとごめんなさい」
[p]
[voice storage="data12/ボイス/v_nan32160.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「横ピースで写真に写ったら、魂が抜けてしまうかもしれない……」
[p]
[voice storage="data13/ボイス/v_asa32228.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「最初からうまくいくわけじゃないし、そういう恥じらいも受けると思うので……何事も練習ですよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32227.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、そうだよね……逃げちゃいけないよね。戦わなきゃ、現実と」
[p]
[voice storage="data12/ボイス/v_nan32161.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様は何もしなくても可愛いので問題ありませんが……私の現実は過酷過ぎます」
[p]
[voice storage="data12/ボイス/v_y4232051.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「そんなことないのにねえ。私こそあとで吐血することになるよね、横ピースとか」
[p]
[voice storage="data12/ボイス/v_y4332049.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「本当のアイドルはこんなものじゃないですよ、独自の自己紹介とかありますしね」
[p]
[voice storage="data13/ボイス/v_y4532024.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「セクシー・アンド・バイオレンス。イギリスから来たリーサルウェポン、キャロル山鳩です」
[p]
[voice storage="data12/ボイス/v_y4232052.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「ねえ、日本暮らし長いよね？　今年から留学してるって嘘だよね？」
[p]
[voice storage="data13/ボイス/v_asa32229.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私もそんな気がしてきました……それより、湊、七愛さん。笑顔で戦っていきましょう、現実と」
[p]
[voice storage="data13/ボイス/v_min32228.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「よ、よっしゃぁ～……行くよー、七愛ー」
[p]
[voice storage="data12/ボイス/v_y4232053.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「ファイトでーす」
[p]
[voice storage="data12/ボイス/v_y4332050.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「頑張ってください」
[p]
[voice storage="data13/ボイス/v_y4532025.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「[ruby text="熱くなれよ！"]ＮＥＶＥＲＧＩＶＥＵＰ！[/ruby]」
[p]
[fx kind="effect" motion="フラッシュ点滅"]
[playse storage="data5/効果音/se128.ogg" channel="1"]
みんなの励ましを受けても湊と名波さんはまだ吹っ切れていないようだった……と思ったんだけれど。
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min36c.png"]
[playse storage="data5/効果音/se_キラキラ.ogg" channel="1"]
[voice storage="data13/ボイス/v_min32229.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「横ぴぃーーーーす！」
[p]
[voice storage="data12/ボイス/v_nan32162.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「横ぴぃーーーーす！」少しやけになっているようにも見えるけれど、二人の声は大きく、恥じらいを力で押し切っていて新鮮に感じた。
[p]
[voice storage="data12/ボイス/v_y4232054.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「なんだ、やれば出来るほうじゃないですか、副店長も。私は絶対無理。顔がひきつります」
[p]
[stopse channel="1"]
[voice storage="data12/ボイス/v_y4332051.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「そんなこと言って、先輩はいつも本番に強いじゃないですか。あ、二人共良かったですよ。恥じらいがスパイスとして効いてます」
[p]
[voice storage="data13/ボイス/v_y4532026.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「ニュービーのテイストを残したガールズスマイル、プライスレスです」初々しい感じが良いということかな……キャロルさんはやはり、どう考えても日本にいる期間が長いけれど。
[p]
[voice storage="data13/ボイス/v_min32230.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「この感じだったら何だかいけそうな気がする！　七愛、一緒にアイドルデビューしよう！」
[p]
[voice storage="data12/ボイス/v_nan32163.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「こんな私でも変われるでしょうか……」
[p]
[voice storage="data13/ボイス/v_min32231.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、あとは歌って踊れば完璧！　私に歌えとかちょっと拷問入ってるけど、実は結構自信あるよ！」湊のテンションが壊れているけど、恥ずかしさを通り越して開き直ってきたようだ。アイドルらしい振る舞いを身につけて、さらに人気が出るに違いない。
[p]
[voice storage="data13/ボイス/v_asa32230.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私もうかうかしてられないですね……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_y4232055.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「店長もお手本見せてくださいよ。うちの店のラスボスなんですから」
[p]
[voice storage="data12/ボイス/v_y4332052.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「何か展開が読めてきましたが……確かに、店長もお手本を見せるのが筋ですよね」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[image layer=0 page=back storage="data12/画像/bg/bg61as.png"]
[faceimg show="true"]
みんなに視線を向けられ、僕はお手本というか、湊たちと同じことをしないわけにいかなくなる。だ、大丈夫かな……アイドルなんて僕には向いてない。ツンツンＤＡＹの時も、僕はまともにツンツン出来なかったし……。
[p]
[voice storage="data13/ボイス/v_min32232.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「メイド長、私たちも吹っ切れたんだから、ガツンと行っちゃって。どうせなら綺麗に引導を渡して」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa32231.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんなことないですよ。二人の方が可愛いです、絶対に」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32164.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「どのみち全員がやることになるから、店長の順番になったというだけ。やって見せて」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
みんなに見せた二人の手前、『恥ずかしいので本番のときだけにしたいです』とは言えない。瑞穂お嬢様、あなたのアイデアが今私を苦しめています……でも頑張ります。僕は湊にカメラを渡して、すぅ、と息を吸い込む。そして、恥というものをこの瞬間だけは完全に捨て去るように努めた。
[p]
[voice storage="data13/ボイス/v_asa32232.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「横ぴぃーーーす！」
[p]
[fx kind="effect" file="effect/effect01" motion="フラッシュ"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_07.png"]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_01.png"]
[stopbgm]
[playse storage="data5/効果音/se126.ogg" channel="1"]
[fx kind="effect" motion="def"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg30a.png"]
『土曜スペシャル☆アイドルＤＡＹ』が始まる。やはりＷＥＢとつぶやきによる告知が効いて、朝から常連さんが代わるがわる来店してくれた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg61as.png"]
[playbgm storage="data1/音楽/bgm20.ogg"]
[stopse channel="1"]
[voice storage="data13/ボイス/v_asa32233.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「お帰りなさいませご主人様！　横ぴぃーす☆」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_x2832004.ogg"]
[cm]
[font color="#99ccff"]男性客Ａ[/font][r]「わっ……こ、これがアイドルＤＡＹか……想像以上だ……」
[p]
[voice storage="data13/ボイス/v_x2932003.ogg"]
[cm]
[font color="#99ccff"]男性客Ｂ[/font][r]「朝日ちゃん可愛い！　というか朝日さんだって噂を聞いたけど、ますますファンになりました！」
[p]
[voice storage="data13/ボイス/v_asa32234.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、えっと……それは噂なので信じちゃ駄目ですよ、じゃなくて、信じちゃ駄目だぞ☆」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_x2832005.ogg"]
[cm]
[font color="#99ccff"]男性客Ａ[/font][r]「うわぁぁぁぁ！　いたわり！　いたわりとせつなさください、山盛りで！」
[p]
[voice storage="data13/ボイス/v_x2932004.ogg"]
[cm]
[font color="#99ccff"]男性客Ｂ[/font][r]「可愛ぃぃぃぃ！　僕はどうすればいいんだぁぁぁぁぁ！　この胸の高鳴りを抑えきれない！　ときめきとロマンチックください！」
[p]
[voice storage="data13/ボイス/v_asa32235.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、ありがとうございます……ロマンチックは五千円になりますけど、良いんですか？　じゃなくて、良いんですかっ？☆」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_x2932005.ogg"]
[cm]
[font color="#99ccff"]男性客Ｂ[/font][r]「良いんです！　感激したっていうことなんです、震えたんです、心が！」お店にお客さんが来る度に、テンションが一気に高まって高額メニューを注文してくれる……なぜだろう、僕はアイドル口調っぽいものを真似ているだけなのに。
[p]
[voice storage="data13/ボイス/v_min32233.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「オーダーが多すぎて既にキャロルがパンクしてるよ。メイド長、さすがエースの貫禄だわ。私とか必要なかったね」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_01.png"]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_01.png"]
[voice storage="data12/ボイス/v_nan32165.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「だいたいこの結果は予想出来ていた。女として屈辱を感じたりはしない。私は媚びられない女」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data13/ボイス/v_asa32236.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことないです、みんな喜んでくれてますよ？　自信を持ってください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32234.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうかなあ……あ、新しいご主人様だ。せーの、」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_07.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[facehide]
[cm]
[image layer=11 page=fore storage="data12/画像/ev_after/min36a.png"]
[voice storage="data13/ボイス/v_min32235.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お帰りなさいませ、横ぴーす☆」
[p]
[voice storage="data12/ボイス/v_nan32166.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お帰りなさいませ、横ぴーす☆」
[p]
[fx kind="effect" file="effect/effect01" motion="フラッシュ"]
[playse storage="data5/効果音/se_キラキラ.ogg" channel="1"]
[fx kind="effect" motion="def"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[image layer=0 page=back storage="data12/画像/bg/bg61as.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[faceimg show="true"]
[stopse channel="1"]
[voice storage="data13/ボイス/v_x3432001.ogg"]
[font color="#99ccff"]男性客Ｃ[/font][r]「お、おぉっ？　た、ただいま……湊ちゃん、そんなスマイルを隠してたんだね」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[voice storage="data13/ボイス/v_min32236.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たはは……ま、まあねえ。私だってやれば出来るっていうかねえ」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
湊の常連さんにも受けが良い。同時にやってきた名波さんの信者……もとい常連の人達は、望外の感激に打ち震えていた。
[p]
[voice storage="data13/ボイス/v_x3032007.ogg"]
[cm]
[font color="#99ccff"]ドＭな客Ａ[/font][r]「な、七愛様が初めからデレられてる……俺、入店した瞬間からゴールしてる……！」
[p]
[voice storage="data12/ボイス/v_x3132007.ogg"]
[cm]
[font color="#99ccff"]ドＭな客Ｂ[/font][r]「これが一日限りの夢だとしても、この瞬間のキセキを忘れない！」
[p]
[voice storage="data12/ボイス/v_nan32167.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「君たち……奇跡はそんなに安売りされるものじゃない。ええと……さ、さあ早く座って。ご主人様」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_07.png"]
[voice storage="data13/ボイス/v_x3032008.ogg"]
[cm]
[font color="#99ccff"]ドＭな客Ａ[/font][r]「ゴールっていうかもう死んでもいい……七愛様、俺の保険金はあなたを受取人に……」
[p]
[voice storage="data12/ボイス/v_x3132008.ogg"]
[cm]
[font color="#99ccff"]ドＭな客Ｂ[/font][r]「む、胸が張り裂けそうだ……例え明日踏みにじられようと、今日のことがあれば１５年は戦える気がする……！」名波さんはアイドルらしく振る舞おうとしているみたいだけど、それこそが普通の接客だった。普通の名波さんも、お客さんにとって違う魅力があるみたいだ。
[p]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[voice storage="data13/ボイス/v_min32237.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぃー……一回ごとに肩こりと眼精疲労になるんだけど。メイド長、栄養ドリンクちょうだい」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data12/ボイス/v_nan32168.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「私なんて身体が拒絶しています……見てください、この鳥肌」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
じんましんが出ないだけ、アレルギー的なものではなさそうだけど……二人共苦労しているな。
[p]
[voice storage="data13/ボイス/v_x3432002.ogg"]
[cm]
[font color="#99ccff"]男性客Ｃ[/font][r]「お、オーダーお願いしていいかな……よ、横ぴーす！」
[p]
[voice storage="data12/ボイス/v_y4232056.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「きたー！　ご主人様からピース入りましたー！　さあ皆さんご一緒に、１、２、３、アレキサンダー！」
[p]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[playse storage="data5/効果音/se204a.ogg" channel="1"]
[voice storage="data12/ボイス/v_y4332053.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「わぁー。って、どうしてアレキサンダーなんですか。アレクサンドロス大王萌えですか。歴女ですか」
[p]
[voice storage="data13/ボイス/v_asa32237.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「メイド喫茶とは違うんですけど、制服が可愛いことで伝説的になったお店があるんです。アレキサンダーはそのお店のアイドル店員の口癖だそうです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_y4232057.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「歴女っていうか、マケドニアの王様だからマケ女じゃない？　うわ、絶対呼ばれたくない感じになった」
[p]
[stopse channel="1"]
[playse storage="data5/効果音/se615.ogg" channel="1"]
[voice storage="data13/ボイス/v_y4432040.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「はーっ、はーっ……もう信じられへん、ヒール両方共折れるとかなんなん？　うちを殺しにかかってるん？」
[p]
[voice storage="data12/ボイス/v_y4232058.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「あ、負け女だ」
[p]
[voice storage="data12/ボイス/v_y4332054.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「負け女ですね」
[p]
[voice storage="data13/ボイス/v_y4432041.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「ま、まだ負けてへんわ！　四捨五入してもアラサーちゃうからな！　ほんと失礼しちゃうよねぇ～、ねえご主人様」
[p]
[voice storage="data13/ボイス/v_asa32238.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「天王寺さん、ストッキングが伝線してますけど……あと、裸足も何なので早く着替えてきてくださいね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32238.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「アイドルみたいに接客する日なのに、肝心の天王寺が全然だめだね。減給しちゃっていい？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_07.png"]
[stopse channel="1"]
[voice storage="data13/ボイス/v_y4432042.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「ひどっ！　ズッ友やって言うたやん！　ヒール折れたらまともに走れへんやん！」
[p]
[voice storage="data12/ボイス/v_nan32169.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「いいから。さっさと着替えて来い」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[voice storage="data13/ボイス/v_y4432043.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「ひっ……！　い、行ってきまーす！」天王寺さんは名波さんに睨まれて、更衣室に入っていった。大阪で教えてもらったけれど、こういうのは『メンチを切る』っていうらしい。
[p]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
数分が経過して、更衣室の扉が開いた。そして、出てきた天王寺さんは見事にメイドに切り替わっていた。
[p]
[voice storage="data13/ボイス/v_y4432044.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「遅れて申し訳ありません、ご主人様！　今から全開フルパワーで行くから、メイのこと許してくれますか！？」
[p]
[playse storage="data5/効果音/se204a.ogg" channel="1"]
[voice storage="data13/ボイス/v_y4432045.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「ありがとーございまーす！　これからご挨拶に回らせてもらいますね☆　横ぴぃーーす！」
[p]
[playse storage="data5/効果音/se126.ogg" channel="1"]
天王寺さんは何も教えていないのに、自分の中にあるアイドル性を出してくれた。うん、遅刻さえしなければトップを取れていたかもしれない。
[p]
[voice storage="data12/ボイス/v_y4232059.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「今はっきりと分かりましたけど、天王寺は賑やかしポジですね」
[p]
[voice storage="data12/ボイス/v_y4332055.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「私たちの方がセンターの適性はありそうですね。メイド長を引きずり降ろさない限り、椅子が空きませんけど」みんながアイドルとして競争意識を燃やし始める。これでお店にますます活気が……と考えて、僕は重大なことを忘れていると気がついた。
[p]
[voice storage="data13/ボイス/v_x2832006.ogg"]
[cm]
[font color="#99ccff"]男性客Ａ[/font][r]「メイド長、メニューまだ？　もう、頼んでから結構経ってるんだけど。幾らでも待つけどね」
[p]
[voice storage="data13/ボイス/v_asa32239.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……すみませんご主人様、少々お待ちください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[stopse channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopbgm]
キッチンに入った僕は、仕事に追われるキャロルさん……ではなく、オーバーキャパシティで逆に何もしなくなった彼女を目の当たりにした。
[p]
[voice storage="data13/ボイス/v_y4532027.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「言ったはずです、メイド長。私はマルチタスクではないと」
[p]
[playbgm storage="data1/音楽/bgm21.ogg"]
冷静に言い返す彼女を見て、血の気が音を立てて引いていく。今から作ったら何分かかるか……いや、やるしかない。
[p]
[voice storage="data13/ボイス/v_asa32240.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「山鳩さん、手伝ってください！　今日は私が厨房を……」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg61as.png"]
[voice storage="data13/ボイス/v_min32239.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「メイド長ー、またご主人様がいらっしゃったよ。みんなでお迎えだよー」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data12/ボイス/v_nan32170.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「既にかなりの列ができてる。４５分制に切り替えて、なんとか……」
[p]
[voice storage="data13/ボイス/v_asa32241.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「（……ひゃぁぁぁぁぁ！）」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[playse storage="data5/効果音/se029.ogg" channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopse channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg30g.png"]
いつも混雑していても、ここまで混むことはなかった……アイドル接客は予想以上の反響だ。僕は新しいご主人様が来店されるたびにフロアでお迎えして、厨房にとんぼ帰りして無我夢中でフードを提供し続けた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
結局、お店の前に並ぶお客さんの列はほとんど途切れることなく、クローズまで僕はフル回転でご主人様をお迎えし続けた。途中からはもう、何をしていたのか覚えていない。キャロルさんの上がりの時間が来ると忙しさの最後のピークが訪れ、僕は思考を完全にやめていた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg61cs.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
[playse storage="data5/効果音/se615.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa32242.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「行ってらっしゃいませ、ご主人様っ……☆」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
最後の気力で、アイドルらしさを意識した口調でお客様を送り出す。終わった……のかな。しばらく呆然と立ちすくんでいると、後ろからぽん、と肩に手を置かれる。
[p]
[voice storage="data12/ボイス/v_nan32171.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……お疲れ。私はもう、手が上がらない……明日に備えて、帰って寝る」
[p]
[position layer=4 page=fore left=$center top=0]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
[stopse channel="1"]
[voice storage="data13/ボイス/v_asa32243.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お、お疲れ様です……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
頑張って仕事をしたから、名波さんが僕のことを認めて……いや、違う。僕はきっと、それだけかわいそうなほど焦燥しているということだ。
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data13/ボイス/v_asa32244.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[image layer=11 page=fore storage="data12/画像/bg/bg61cs.png"]
[stopbgm]
不意に視界がぼやけて、自分がどうやって立っているのか分からなくなる。これはいけない……貧血を起こしたんだ。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[layopt layer=11 page=fore visible=false]
その場に倒れ伏すと、冷たい床の感触が心地よかった。少し休んだら回復するだろうし……今ははしたないけど、このまま……。…………。……。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
短い微睡みのなかで、僕は湊と一緒に過ごした滋賀でのことを思い返していた。
[p]
[image layer=0 page=back storage="data2/画像/ev/min10b.png"]
[playbgm storage="data1/音楽/bgm40.ogg"]
どんなことがあっても、二人なら大丈夫だ。いつか僕らは、お互いにそんな安心感を覚えるようになっていた。湊がいるから、僕はこうやって頑張っていられる。湊と一緒に桜屋敷を出ることを選んだとき、僕は自分で、何が大切なのかを選んだ。彼女と一緒に歩く道を、僕は何をしてでも守りたいと思う。
[p]
[image layer=0 page=back storage="data2/画像/ev/min10d.png"]
そういう夢の形もある。だから僕は、ユルシュール様に胸を張って言うことが出来る。僕は自分に正直に生きている。本当に何も辛くはなく、希望を持って、笑いながら過ごしている。店の人たちと、贔屓にしてくれるお客さんたち。名波さん……みんなが居てくれることに感謝している。――なんて、走馬灯を見てるみたいだけれど。僕はもう、半分ほどは現実感を取り戻していた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg62as.png"]
[stopbgm]
僕の頭は、柔らかいものに支えられている。薄く目を開けると、そこには優しく笑う湊の顔があった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=11 page=fore storage="data12/画像/ev_after/min34a.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data13/ボイス/v_min32240.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おはよう、ゆうちょ。よく寝てたね、すやすやと」
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min34a.png"]
[facehide]
[voice storage="data13/ボイス/v_asa32245.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そうなんだ……立ちくらみがして倒れたところまで覚えてるんだけど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
湊に膝枕をしてもらってる。そう分かると、僕は泣きたくなるほどの安堵に包まれる。
[p]
[voice storage="data13/ボイス/v_min32241.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……私ね、ゆうちょは無敵なんじゃないかと思ってた。疲れたとか、休みたいとか絶対言わないし」
[p]
[voice storage="data13/ボイス/v_min32242.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だからちょっと安心した……っていうのはひどいけど。疲れてるところを見せてくれたから、みんな、ゆうちょを支えなきゃって顔になってたよ」
[p]
[voice storage="data13/ボイス/v_asa32246.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そっか……ごめんね、頼りない店長で……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32243.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「頼りがいがありすぎて困っちゃうってこともあるんだよ。私だって、ゆうちょを支えてるって気持ちになりたいよ」
[p]
[voice storage="data13/ボイス/v_min32244.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たまには弱いところを見せてもいいんだぞ。君は無理をしすぎるところが玉に瑕だ」
[p]
[voice storage="data13/ボイス/v_asa32247.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
湊がルナ様の口調を真似てることはすぐわかった。それを笑う僕を怒らずに、湊は僕の頬をつまむ。
[p]
[voice storage="data13/ボイス/v_min32245.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「もー、何だかなあ。学費は溜まってきてるけど、ここは恥を偲んで、ルナのお世話になってでも復学した方がいいんじゃない？　ゆうちょだけでも」
[p]
[voice storage="data13/ボイス/v_asa32248.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もし、それが許されるとしたら……絶対、湊も一緒だよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32246.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私、あんまり才能ないのに？」
[p]
[voice storage="data13/ボイス/v_asa32249.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「服飾という意味だと、埋没してしまうかもしれないけど……湊は別の分野で才能を持ってる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_asa32250.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも、服作りがしたいと思って来たはずだよ。布地を買う時の湊、すごく目がきらきらしてた……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32247.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それは……うん。向いてないし、天才でもないけど、服作るのは好きだよ。でも、それはフィリア女学院じゃなくても……」
[p]
[voice storage="data13/ボイス/v_asa32251.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あんなことがあったから、戻れない……っていうこと？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32248.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ううん、それはもう気にしてない。いや、本当は気にしなきゃいけないんだろうけど、私はそういうの向いてないから」
[p]
[voice storage="data13/ボイス/v_min32249.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「何ていうか、私って結構甘えてたと思うんだよね。お父さんが成功して、会社が大きくなって、お嬢様って言われるようになって。それを当たり前のことみたいに受け入れてた」
[p]
[voice storage="data13/ボイス/v_min32250.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「元の私は、小さい会社の娘だから。身分相応っていうの、やっぱりあるよね」
[p]
[voice storage="data13/ボイス/v_asa32252.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……僕が身分なんて関係ないって言ったら、それも甘えなのかな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32251.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そう思ってくれてるだけで嬉しいよ。ゆうちょも桜屋敷のみんなも、私のこと、フィルターをかけずに見てくれた」
[p]
[voice storage="data13/ボイス/v_min32252.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「地元に戻るとほっとしたりもするけど……私もね、ゆうちょと同じで、桜屋敷のこと思い出してばっかだよ。贅沢がしみついちゃったんだね」湊が桜屋敷への想いを正直に口にしたのは、これが初めてだった。それがどうしてなのか、僕は自分で何となく理解している。
[p]
[voice storage="data13/ボイス/v_asa32253.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕に気を使って、遠慮してたの？　桜屋敷のことを口に出すのを」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32253.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「っていうより……二人で一緒に暮らしてる今が、すごく幸せだから。私、ゆうちょが居たら何もいらないって気がついた」
[p]
[voice storage="data13/ボイス/v_min32254.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「会えると思ってなかったうちは、ほんとに服のことしか考えてなかったのにね。私、どれだけゆうちょのこと好きだったんだろうって、自分で恥ずかしいくらい」他人ごとみたいに言って笑う。僕は湊と再会することで、彼女の未来を変えてしまった……それくらいのことを言っているのに。僕は湊の手を取って、きゅっと握りしめた。キスよりも何よりも、今はこうしたほうが気持ちが伝わる気がしたから。
[p]
[voice storage="data13/ボイス/v_min32255.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私はもう、ゆうちょに夢を叶えてもらったから。次は、私がゆうちょの夢のために何かしたい」
[p]
[voice storage="data13/ボイス/v_asa32254.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……湊」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32256.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「こうやって膝枕してるだけでも、笑えてきちゃうくらい幸せ。もう帰らないで、ずっとこうしてよっか」
[p]
[voice storage="data13/ボイス/v_asa32255.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。僕も……湊、足がしびれたりしてない？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32257.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「結構しんどくなってきたけど、旦那さまが起きるまでじっとしてるのも、奥さんって感じするよね」
[p]
[voice storage="data13/ボイス/v_asa32256.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……湊は凄いなぁ。さっきから、僕のことが好きだとしか言ってないよ？」
[p]
[voice storage="data13/ボイス/v_min32258.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ま、まあ……そりゃそうでしょ、実際好きなんだし。私の恋はまだ始まったばっかだぜ、十数年めにして」僕の頭を撫でながら、湊は言う。眠ってしまいそうな心地よさを感じていると、湊の顔が少しずつ近づいてくる。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
[voice storage="data13/ボイス/v_min32259.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……んっ」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_4_0_01.png"]
[cm]
[image layer=11 page=fore storage="data12/画像/ev_after/min34a.png"]
唇に重ねられる柔らかい感触。僕は微笑みを返して、今の気持ちを表す。
[p]
[voice storage="data13/ボイス/v_min32260.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「好きっていうか、愛しちゃってる。ゆうちょは？」
[p]
[voice storage="data13/ボイス/v_asa32257.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕は……湊を好きになって、初めて恋をしてる。今もその最中だよ」
[p]
[voice storage="data13/ボイス/v_min32261.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はぁ～……そう言ってもらえると、ほんと安心する。ゆうちょ、本気出したらモテそうだし」
[p]
[voice storage="data13/ボイス/v_asa32258.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊のほうだって……あ」僕も滋賀県では、別の意味で人気を集めてしまっていた。あの町の男性たちには、僕は男ですと今でも主張せずには居られない。
[p]
[voice storage="data13/ボイス/v_min32262.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あはは……面白かったよね、もう男の子の格好してても関係ないの。ゆうちょ、メイドがしみついてるから」
[p]
[voice storage="data13/ボイス/v_asa32259.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ますます染み付いちゃったね……こんなところ、お兄様に見られたら何て言われるか……」
[p]
[voice storage="data13/ボイス/v_min32263.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そのときは、いつもと同じように接してあげたらいいよ。お兄ちゃんも、朝日をメイドにしたいって言い出すかもね」
[p]
[voice storage="data13/ボイス/v_asa32260.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「このままいくと、二度とお会いすることは無いかもしれないけど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32264.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そんなことないっしょ、あれだけゆうちょに厳しい人が、居なくなってじっとしてるわけないじゃん。今頃、血眼になって探してるよ」そうなのかな……そうしたら、僕はお兄さまに何から話せばいいんだろう。まず蹴りが飛んできそうだけど、甘んじて罰は受けなきゃいけない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[image layer=0 page=back storage="data12/画像/bg/bg62as.png"]
[position layer=3 page=fore left=$center top=0]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_m_4_0_00.png"]
[faceimg show="true"]
体調が戻ってきたので、湊は僕に店のキッチンを使って賄いを作ってくれた。しばらくすると、香ばしいバターの匂いがしてくる。
[p]
[voice storage="data13/ボイス/v_min32265.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ごめん、オムレツの材料しか残ってなかった。明日の朝、ちゃんと届けてもらえるかな？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_m_4_0_03.png"]
[voice storage="data13/ボイス/v_asa32261.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、夕方６時くらいに発注した覚えがあるから大丈夫。七愛さんに確認してもらっておいたよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32266.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あの忙しさの中で、その指示を出せるのが凄いよね。やっぱり超人か。はい、あーん」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_m_4_0_00.png"]
[voice storage="data13/ボイス/v_asa32262.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あーん……ん。うん、美味しい」
[p]
[voice storage="data13/ボイス/v_min32267.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私も食べよ……あ、あれ、フォーク貸してよ。手で食べろっていうの？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_m_4_0_07.png"]
[voice storage="data13/ボイス/v_asa32263.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕が食べさせてあげようと思って。はい、あーん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32268.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぁっ……あ、あふっ、あふい……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_m_4_1_17.png"]
[voice storage="data13/ボイス/v_asa32264.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……ごめん、中の方はまだ熱いんだね。ふー、ふー……はい、ちょうど良くなった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32269.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んん……はむ。んくっ……あー、私もメイド欲しくなってきた。一時間千円でどう？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_m_4_1_00.png"]
[voice storage="data13/ボイス/v_asa32265.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いつでもしてあげるよ、お嬢様」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32270.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ま、待って、ささやき系はやめて。そういう色気がある感じだったら、メイドじゃなくて執事の方が……あ……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_m_4_2_19.png"]
[voice storage="data13/ボイス/v_asa32266.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「み、湊？　鼻血、鼻血出てる！　じっとしてて！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[layopt layer=3 page=fore visible=false]
[voice storage="data13/ボイス/v_min32271.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぁっ……あ、ありがと……鼻血出たのはゆうちょのせいだけど……」僕が執事になったら、湊はそんなに嬉しいのか。フィリア女学院が男子禁制じゃなかったら、僕は変装して執事になっていたのかな。と少しだけ想像してしまった。
[p]
[cm]
[fx kind="ef02" file="motion/シャッター縦" show="false" pri="950" rep0="bg/EC02"]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[fx kind="ef02" show="true"]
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
[jump storage="scenario/アフター/YAAS05.ks" target="*MAIN"]
