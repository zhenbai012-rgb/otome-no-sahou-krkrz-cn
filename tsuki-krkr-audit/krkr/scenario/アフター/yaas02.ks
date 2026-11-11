; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"愛しさと切なさと心苦しさと\"|\"１月７日\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/YAAS03.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg24a.png"]
[playbgm storage="data1/音楽/bgm10.ogg"]
日曜日は目まぐるしい忙しさだったけれど、何とか無事に乗り切った。そして迎えた月曜日……フィリア女学院で授業が開始される日。ルナ様たちからメールが届き、その旨を伝えてくれた。『今日から授業が始まるが、新しいメイドがまだ慣れなくて困っている。一度、君がどうやっていたかを指導してもらいたい。休みが取れる時に知らせてくれ』そうか、名波さんが僕の代わりにお付きをしていたけど、新しい人に変わったんだ。休みは平日しか取れないけど、桜屋敷はぜひ訪問したい。都合が合うときに連絡します……近いうちに、と返信しておく。『遊星さん、当家からサーシャが勝手に伺ったりしていませんこと？　様子を見て来いなんて言ってませんわよ。くれぐれも勘違いなさいませんように、ごめんあばずれ』サーシャさんはふらりと遊びに来てる体だったけど、そういうことだったのか……ユルシュールお嬢様はやっぱり、嘘がつけないお方だ。『朝日（別名：大蔵遊星さん）、元気にしていますか？　湊とはときどき連絡を取っていて、状況は聞いています。私のほうも、そろそろ心の整理がついてきました』別名……なるほど、そういう考え方もあるか。瑞穂お嬢様にとっては、遊星が従で、朝日が主なのだから。『メイド喫茶の店長を女性として務めているあなたは、私が知っている朝日であって、決して別の人に変わってしまったわけじゃないと、落ち着いて受け止められるようになりました』『私、あなたとゆっくりお話がしてみたいです。できることなら、あなたが初めての男性の友人になってくれたらと思っています。親友になるまでは、時間がかかるかもしれないけれど』瑞穂お嬢様……男の人が苦手って言っていたのに。友達どころか、親友になる可能性まで与えてくれるなんて……。友達って何だろう、どんな存在だろうとすら思ってしまう僕には、その言葉がとても嬉しかった。今の気持ちをそのままメールにして返そう。本当に、ありのままの僕で。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg24g.png"]
平日の営業は、どちらかというと物見遊山に来るお客さん、ふらりと立ち寄ったお客さんが中心になる。そこから定着してくれるケースもあるけど、大事なのは仕事帰りの時間帯だ。
[p]
[playse storage="data5/効果音/se_都会の喧騒01.ogg" channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg61bs.png"]
学校が終わったあと、１８：００からのシフトで宝井さんたちが来てくれる。三人はお店の立ち上げ時期なので、休日を含めて週に４回以上勤務してくれていた。
[p]
[stopse channel="1"]
[playse storage="data5/効果音/se615.ogg" channel="2"]
[voice storage="data12/ボイス/v_y4232031.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「お帰りなさいませ、ご主人様。どうぞ、おくつろぎになってください。コートをお預かりします」
[p]
[voice storage="data12/ボイス/v_y4332030.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「今日はお仕事の途中で帰ってきてくださったんですね。お忙しい中ありがとうございます、ご主人様」
[p]
[voice storage="data13/ボイス/v_y4432027.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「ほらぁー、クリームついてるぞ☆　こんなで外歩いたら笑われちゃうよ～？　このうっかりさん♪」一人だけ糖度の違う接客をしているけど、天王寺さんのファンなので問題ない。宝井さんと小泉さんも、普段はメイド喫茶のルールを理解して、ご主人様とメイドの関係を順守している。
[p]
[stopse channel="2"]
[voice storage="data13/ボイス/v_min32079.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お帰りなさいませ、ご主人様！　やーやー、疲れたっしょ？　まあ靴でも脱いで楽にしなよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data13/ボイス/v_x3232001.ogg"]
[cm]
[font color="#99ccff"]サラリーマンＡ[/font][r]「いや～、ミナトちゃんの顔を見に来ると、仕事の疲れが一気に取れるよ。メイド長のいたわりディナー一つね」
[p]
[voice storage="data13/ボイス/v_min32080.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あいよー！　メイド長、山鳩サブシェフ、いたわりー！　いたわり入りましたー！　みんないくよー！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
湊が手を叩いて、四人のメイドがいたわりディナーを注文した男性に向き直る。そして、決めポーズと共にぴったり合わせて唱和する（僕も含めて）。
[p]
[layopt layer=2 page=fore visible=false]
[voice storage="data12/ボイス/v_y4232032.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「お疲れ様です、ご主人様！」
[p]
[voice storage="data12/ボイス/v_y4332031.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「お疲れ様です、ご主人様！」
[p]
[voice storage="data13/ボイス/v_y4432028.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「お疲れ様です、ご主人様！」
[p]
[voice storage="data13/ボイス/v_asa32063.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お疲れ様です、ご主人様！」
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data13/ボイス/v_x3232002.ogg"]
[cm]
[font color="#99ccff"]サラリーマンＡ[/font][r]「クゥ～、このために来てるって感じだよねえ」お客さんの顔がつやっとする。ふだんのジュエリーティアーズは癒し系メイド喫茶と呼ばれたりもするけど、それはだいたい湊と、統率されたみんなのおかげだ。
[p]
[voice storage="data13/ボイス/v_y4432029.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「メイド長、こちらのご主人様もいたわりでーす♪」
[p]
[voice storage="data12/ボイス/v_y4232033.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「こちらのお客様おふたりも、いたわり入りまーす！　いたわりダブル入りました！」
[p]
[voice storage="data12/ボイス/v_y4332032.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「こちらのお客様は……せつなさです！　小倉メイド長、ご指名入りました！」
[p]
[voice storage="data13/ボイス/v_asa32064.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はーい！　えーと……せつないメイドの乙女心、受け取ってください、ご主人様♪」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[playse storage="data5/効果音/se203.ogg" channel="1"]
とても恥ずかしい決め台詞のあとに、名波さんが特製ソーダフロートを作って持ってきてくれて、僕はアイスクリームに刺さったプレッツェルを引きぬく。それを食べさせてあげたあと、物欲しそうな顔で上目遣いで見つめるというのが『せつなさスペシャルフロート』である。もはや僕も何を言っているかわからない。
[p]
[voice storage="data13/ボイス/v_x3332001.ogg"]
[cm]
[font color="#99ccff"]サラリーマンＢ[/font][r]「フゥ……このために生きてるって感じ。朝日ちゃん、またよろしく（キリッ）」
[p]
[voice storage="data13/ボイス/v_asa32065.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あはは……またご指名くださいね、ご主人様……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
男性に朝日ちゃんと言われると、未だにちょっとぞわぞわしてしまう。こんなことではいけないと思うけど、男性に女の子として見られるのは、色々と葛藤があった。『上目遣いは秒単位でお金になる』と広橋さんは言っていたけど、僕がそんなことしても……いや、実際に千二百円がお支払いされるわけだけど。
[p]
[voice storage="data13/ボイス/v_min32081.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日、キャロルがテンパってるから手伝ってあげたら？　あの子、キッチンで奇声あげてたよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_07.png"]
[voice storage="data13/ボイス/v_asa32066.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いけない……っ、すぐ行きます。山鳩さん、気を確かに！　いたわりが４つです！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32066.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ご主人君。君に本当のせつなさを教えてあげようか？」
[p]
[layopt layer=2 page=fore visible=false]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_03.png"]
[stopbgm]
[stopse channel="1"]
[voice storage="data13/ボイス/v_x3332002.ogg"]
[cm]
[font color="#99ccff"]サラリーマンＢ[/font][r]「な、七愛様……あなたが噂の七愛様ですね。本当のせつなさって……？」
[p]
[voice storage="data12/ボイス/v_nan32067.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「近寄らないけど小声で言うから、しっかり聞くといい。実はうちのメイド長は人妻」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_07.png"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playbgm storage="data1/音楽/bgm20.ogg"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[voice storage="data13/ボイス/v_x3332003.ogg"]
[cm]
[font color="#99ccff"]サラリーマンＢ[/font][r]「嘘ぉぉぉぉーーーーん！？」
[p]
後ろの方で絶叫が聞こえたけれど、今はそれどころじゃなかった。名波さんのささやき戦術は破壊力が高いからな……僕の指名が減らないといいけど。
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data13/ボイス/v_x3332004.ogg"]
[cm]
[font color="#99ccff"]サラリーマンＢ[/font][r]「でも好きだぁぁぁ！　朝日ちゃん、いや朝日さーん！」お客さんは減らずに済んだけど、名波さんはつまらなそうな顔をしていた。全てを理解しないでおくのも、メイド喫茶で楽しく仕事をする秘訣のひとつだ。
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=4 page=fore visible=false]
[stopbgm]
[stopse channel="1"]
[image layer=0 page=back storage="data12/画像/bg/bg62as.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
いたわりランチは、身体に優しい魚を使ったハンバーグにエシャロットを使った酸味のあるソースをかけ、付け合わせにクレソンと茹で野菜を乗せて提供する。スープとライスはいつでも提供できるよう準備してあるので、前日から仕込んだハンバーグを焼いて出すだけだ。
[p]
[voice storage="data13/ボイス/v_y4532014.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「メイド長、サンクスです。私は３つ以上のオーダーを受けると、やはりオバキャパです」
[p]
[voice storage="data13/ボイス/v_asa32067.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……ふたつまで大丈夫なら、十分マルチタスクと言えると思いますよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_y4532015.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「ＯＨ……慰めは日本人だけの文化ではない。ジュエリーティアーズがドロップしそうです」
[p]
[voice storage="data13/ボイス/v_asa32068.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「順序良くこなしていけばいいですよ。平日に来てくれるだけでも、とても助かっていますから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_y4532016.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「ダケデモ！　そこはかとないバッドニュアンスですね。メイド長、私にもっと身体で払えとデマンドされますか！」
[p]
[voice storage="data13/ボイス/v_asa32069.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ああっ、そういう間違え方はダメです……とても人聞きが悪いので」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_y4232034.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「が、ガチだ……店長が百合関係を山鳩に迫ってる……ふ、副店長ー！」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa32070.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ああっ、待って！　ものすごくタイミングの悪いところだけ聞き取らないでくださいっ！　完全に誤解です！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_y4532017.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「店長、私のボディでペイかどうか、ディサイドの後にランナウェイしてください！」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg61as.png"]
[stopbgm]
[stopse channel="1"]
僕は宝井さんの誤解を解くために、休憩を早く切り上げてフロアに出た。
[p]
[playse storage="data5/効果音/se615.ogg" channel="1"]
すると、ちょうどお店の扉が開いて、新しいお客さんが入ってくるところだった。小柄な人影。彼女は外を歩くあいだに差していたのだろう日傘を閉じて、こちらに歩いてくる。その後ろには、懐かしい方々の顔があった。
[p]
[voice storage="data12/ボイス/v_lun32001.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「久しぶりというか、数週間ぶりだな。元気にしていたか？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[playbgm storage="data1/音楽/bgm13.ogg"]
[stopse channel="1"]
[voice storage="data13/ボイス/v_asa32071.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……お、お帰りなさいませ、ル……いえ、ご主人様！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_lun32002.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何だと？　あ、ああ……そうか、ここってそういう店だものな。そうだ、君が私の呼び方を忘れるわけがない」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_0_07.png"]
[voice storage="data13/ボイス/v_min32082.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おかえり、ルナ。結構来るまでに時間かかったね、いろいろ忙しかった？」
[p]
[position layer=5 page=fore left=$center top=0]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_00.png"]
[position layer=6 page=fore left=$right top=0]
[image layer=6 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_4_0_00.png"]
[position layer=7 page=fore left=$left top=0]
[image layer=7 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_4_0_00.png"]
[voice storage="data12/ボイス/v_ufj32001.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「空気を読んだ結果ですわ。ルナは意地っ張りですから、あなたたちが頑張っているのなら、遠くから……」
[p]
[voice storage="data12/ボイス/v_lun32003.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の気持ちを君が代弁するな。行きたがっていたのはユーシェも同じだろう」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_05.png"]
[voice storage="data12/ボイス/v_miz32001.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、久しぶりね。私達には言ってくれないの？　こうやって、スカートをちょんってつまんで……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_1_04.png"]
[voice storage="data13/ボイス/v_asa32072.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええ、もちろんです。お帰りなさいませ、ご主人様方」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
ふたりのお嬢様方にも、僕は挨拶をする。瑞穂お嬢様もそうだけど、ユルシュールお嬢様がすごく喜んでいる。
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_00.png"]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_1_09.png"]
[voice storage="data12/ボイス/v_ufj32002.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「このお店に来れば、ルナから朝日を奪った気分を味わえますわね。大変に気分がいいですわ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_4_0_04.png"]
[voice storage="data12/ボイス/v_miz32002.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、とっても可愛い……いえ、[ruby text="遊星さん"]中の人[/ruby]のことは分かっているから、素直に目を輝かせられないのだけど……」
[p]
[voice storage="data13/ボイス/v_min32083.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「めっちゃキラキラしてる気がするんだけど、それは私の見間違い？　ＹＯＵ、素直に萌えちゃいなよ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[voice storage="data12/ボイス/v_miz32003.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええと……そうね……そうよね……前にメールした通り、私は気持ちを整理して……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_1_10.png"]
瑞穂お嬢様は呟きながら、僕の目の前にやってくる。そして、握手を求めるように手を差し出して……、
[p]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_l_4_1_13.png"]
ちょん、と触れただけで顔を真っ赤にして、お店の隅に逃げ去ってしまった。
[p]
[voice storage="data12/ボイス/v_lun32004.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あー、まだ無理するな。そんな反応してたら、何も言わないうちからネタバレすることになるぞ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_0_06.png"]
ルナ様には、僕が女性として働いていることは伝えてある。メイド喫茶という職種の都合上、店長が女装してる男性だなんてなかなか言えない。
[p]
[voice storage="data12/ボイス/v_miz32004.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ご、ごめんなさい……朝日に迷惑がかかっちゃうよね。ちょっと仲直りの握手をしようとしただけで、こんな……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_0_13.png"]
[voice storage="data13/ボイス/v_min32084.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「瑞穂にはハードル高すぎだよ。草野球の選手が、大リーグのトライアウトを受けるくらいの感じ？」
[p]
[voice storage="data12/ボイス/v_ufj32003.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そこは、パリコレに出るために身一つでフランスに渡るようなもの……というくらいが、デザイナー志望らしい例えじゃありませんこと？」
[p]
[image layer=6 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_4_0_00.png"]
[voice storage="data12/ボイス/v_lun32005.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェが私に勝とうとするくらいが、身近で分かりやすいんじゃないか？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_03.png"]
[image layer=7 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_4_0_00.png"]
[voice storage="data12/ボイス/v_ufj32004.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「千里の道も一歩からと言いますわ。誰が千里も離れてるんですの？　１マイルくらいですわよね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_05.png"]
[voice storage="data12/ボイス/v_lun32006.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「離れてることは認めるんだな。潔いぞユーシェ、それでこそスイス貴族だ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_0_09.png"]
そうだ、ユルシュール様は仏語圏のスイス出身だ。山鳩さんが敵視してしまったりしないだろうか。
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_1_09.png"]
[voice storage="data13/ボイス/v_y4532018.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「ノープロブレム。スイスは永世中立国です。不干渉であれば、向こうも兵器のスイッチを押したりはしません」
[p]
[voice storage="data12/ボイス/v_ufj32005.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「当然ですわ、攻められたら攻め返しますけれど。あなた、イギリスの方ですの？」
[p]
[image layer=6 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_4_0_00.png"]
[voice storage="data13/ボイス/v_y4532019.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「イエスです。ちょっと前にフランス人が来たかと思いましたが、もしや彼女もスイス人だったのですか？」
[p]
[voice storage="data12/ボイス/v_ufj32006.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ。ライミーだなんだとぷりぷり怒っていましたけれど、自分の素性を明かさなかったんですの？　早とちりだったんですのね」
[p]
[image layer=6 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_4_0_00.png"]
[voice storage="data12/ボイス/v_lun32007.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　もしや君もこの店に密偵を……いや、何でもない」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_02.png"]
二人共語るに落ちているな……八千代さんとサーシャさんが、二人の命で来ていることは何となく察していたけれど。
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_1_02.png"]
[voice storage="data12/ボイス/v_lun32008.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、久しぶりに君の紅茶が飲みたい。淹れてくれるか」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_asa32073.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、かしこまりました。紅茶と一緒にケーキはいかがですか？　一口、あーんして差し上げるサービスも……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_1_01.png"]
[voice storage="data12/ボイス/v_lun32009.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、あぁん？　何を言ってるんだ君は、恥ずかしい。例え私の元メイドとはいえ、人前であーんとか……」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_0_11.png"]
[voice storage="data13/ボイス/v_min32085.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それがメイド喫茶の流儀だから。でもルナは本物のご主人様だからねえ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data13/ボイス/v_y4432030.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「えっ……な、なにこれ？　うち、アニメの世界に入り込んでしもたん？　何この美少女、ちょっとみんな来てー！　この子マジきゃわたん！」
[p]
[voice storage="data12/ボイス/v_y4232035.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「言われなくても来てますし。きゃわたんって無理して言わなくても……あ、これは仕方ない。審美眼に自信のある私も、見事にストライクを持っていかれた」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_0_07.png"]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_07.png"]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_1_04.png"]
[voice storage="data12/ボイス/v_y4332033.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「これは……まさか伝説の……？　日傘を差して、過去の従者に会いに来た……物語が始まる予感がしますね。メモしておきます」
[p]
[voice storage="data13/ボイス/v_y4532020.ogg"]
[cm]
[font color="#99ccff"]山鳩キャロル[/font][r]「ミス桜小路、ベリービューティフル。うちのお店でワーキングしてみませんか」
[p]
[voice storage="data13/ボイス/v_asa32074.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「る、ルナ様はそんな……彼女にはするべきことがあるんです。ここにも、多忙の合間を縫って来ていただいただけで……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_lun32010.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなに珍しいのか？　分かってはいたが、人を見た目で判断されても困る」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_03.png"]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_1_00.png"]
[voice storage="data13/ボイス/v_x2832002.ogg"]
[cm]
[font color="#99ccff"]男性客Ａ[/font][r]「だ、誰だ……あのちょっと見ないくらいのカリスマを持つ美少女は。ま、まさか新しいメイド……？」
[p]
[voice storage="data13/ボイス/v_x2932002.ogg"]
[cm]
[font color="#99ccff"]男性客Ｂ[/font][r]「朝日ちゃんの元主人だってさ。あれが本当のご主人様のオーラ……悔しいが俺たちには真似できない、『凄み』を感じる」
[p]
[voice storage="data13/ボイス/v_min32086.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほっ……良かった。ルナと私達の目指してるジャンルが違ってて」
[p]
[voice storage="data12/ボイス/v_lun32011.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何の話だ……そろそろ足が疲れたから座りたいんだが。そこの席でいいか？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_02.png"]
[voice storage="data12/ボイス/v_ufj32007.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「このお店は日光が入らなくて良いですわね。あ、私の優しい気遣いに感謝しなくてもいいんですのよ？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_1_00.png"]
[voice storage="data13/ボイス/v_min32087.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「窓なら見えないところにあるよ。ちゃんとそういうの無いと、建築基準的なのに違反しちゃうからね。私、デザインする時ちゃんと勉強したし」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_07.png"]
湊が言うと、みんなが目を見開いて固まる。そうだよね……オーナーが『内装は任せる』と言ってくれて、湊がやってしまうとは僕も思っていなかった。
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_0_07.png"]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_07.png"]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_1_07.png"]
[voice storage="data12/ボイス/v_miz32005.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「湊がお店を……？　このアイドルセンスに満ち溢れた内装を、貴女が作ったっていうの？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_1_00.png"]
[voice storage="data13/ボイス/v_min32088.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん。色彩設計して業者さんに塗ってもらって、椅子とか小物とかもちょこちょこ。予算決まってたから大変だったけど、足りない部分は自分でやったよ。そこの看板も」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data12/ボイス/v_ufj32008.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「服飾学校に来る人が、なぜこんなオブジェを作れるんですの？　入る学校を間違えたんじゃありませんこと？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_1_07.png"]
[voice storage="data13/ボイス/v_min32089.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「日曜大工をお父さんの手伝いでやってたことがあったから。うちのムサシがまた不器用でさー」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
ユルシュールお嬢様は本気で感心してるみたいで、店内の内装をじっくり見て回る。そして、こっちを気にしている店員の女の子たちを見やった。
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_01.png"]
[voice storage="data12/ボイス/v_lun32012.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「このメイドたちを、君が面接して選び出したのか？　基準がよくわからないな」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_03.png"]
[voice storage="data13/ボイス/v_asa32075.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、個性が同じひとは一人もいませんから。それぞれに、素晴らしいところのある子たちです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_y4232036.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「もしもし店長？　いきなり褒められると、黙っていられないくらいこそばゆいんですけども」
[p]
[voice storage="data12/ボイス/v_y4332034.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「素晴らしいって、生涯に何回言われる褒め言葉でしょうね……ああ、口癖みたいに言う人がひとりいましたね」
[p]
[voice storage="data13/ボイス/v_y4432031.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「リア充発言慎めー？　うち、今日も一人鍋なんやから。こっちに来てからずっとやけどな！」三人が僕にツッコミを入れるところを見て、ルナ様は何か思案なされているようだった。
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_02.png"]
[voice storage="data12/ボイス/v_lun32013.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は……ああ、いい。話は後だ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_15.png"]
[voice storage="data13/ボイス/v_asa32076.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、どうぞこちらへ……椅子をお引きしますね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
湊、名波さん、宝井さんが手伝ってくれて、テーブルの準備をする。他のお客さんたちは、突然訪れたハイソサエティの令嬢たちに見とれてしまっていた。
[p]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data12/画像/bg/bg61bs.png"]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_00.png"]
[image layer=6 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_4_0_00.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
ルナ様たちがいらしている間は、他の子たちが接客を担当してくれて、僕はずっとテーブルに付いていることが出来た。お嬢様のカップが空になると、僕は様子を見てお代わりが必要かどうかを伺う。ルナ様はもう少し飲みたいと、空気でわかる。
[p]
[voice storage="data12/ボイス/v_lun32014.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん、ありがとう」短いお礼の言葉。それだけで僕の胸は満たされ、桜屋敷に居た頃の感情が蘇ってくる。
[p]
[voice storage="data12/ボイス/v_miz32006.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「言ったら怒られそうだけど、ルナ、すごく嬉しそう。最近は少し、元気がないなって思っていたから」
[p]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_2_04.png"]
[voice storage="data12/ボイス/v_ufj32009.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「花は水を与えなければしおれてしまいますもの。この場合はお日様ですわね」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_12.png"]
[image layer=6 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_4_0_04.png"]
[voice storage="data12/ボイス/v_nan32068.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「うまいことを思いついたけれど、シャクだから言わない」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[voice storage="data13/ボイス/v_min32090.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「何となく分かっちゃうんだなぁ、こういう時ばっかり勘が働いちゃって。ルナはお日様苦手だけど、朝日なら大丈夫っていうんでしょ。うりうり」
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data12/ボイス/v_nan32069.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様……友情に生きるあなたを見て、私は真実の愛に目覚めました。ずっと前からですが」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_17.png"]
[voice storage="data12/ボイス/v_lun32015.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……葉も、いいものを使ってるな。コストの低減に追われているものだとばかり思っていた」
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_00.png"]
ルナ様は、お嬢様方のやりとりには触れない。かすかに苦笑して、湊の方を見ただけだった。
[p]
[voice storage="data12/ボイス/v_miz32007.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うぅ……見ているだけで切ない。ルナ、我慢しなくてもいいのよ。後で私の胸で泣いてもいいから」
[p]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_2_05.png"]
[voice storage="data12/ボイス/v_lun32016.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「み、瑞穂の胸なんかで泣いたら……いろいろ残念な気持ちになるだろう。私は気にしてないけどな」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_08.png"]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_1_00.png"]
[voice storage="data12/ボイス/v_miz32008.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ざ、残念……やっぱりそうなのね。友情と主従の絆には、超えられない壁があるのね……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_1_06.png"]
[voice storage="data12/ボイス/v_ufj32010.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「よくわかりませんけど、私の膝小僧くらいなら貸してあげてもいいですわよ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_1_04.png"]
[voice storage="data12/ボイス/v_lun32017.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「は？　何言ってるんだおまえ、ヒザを抱きかかえろっていうのか？　馬鹿も休み休み言え、バカシュール」
[p]
[voice storage="data12/ボイス/v_ufj32011.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ばっ……ふ、ふぅ……いつもの調子で大声を出すところでしたわ。庶民の方々に、ジャンメール家が騒がしいと思われては困りますし」
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_12.png"]
[voice storage="data12/ボイス/v_nan32070.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ここは私と湊お嬢様のテリトリーだから、気にしなくていい。ジャンメール家など取るに足らぬ存在」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_03.png"]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_1_00.png"]
[voice storage="data12/ボイス/v_ufj32012.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「七愛は相変わらずですわね……どうしたら私が高貴な存在だと認めてくれますの？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_06.png"]
[voice storage="data12/ボイス/v_nan32071.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「髪の先端のドリルをストレートにさせてくれたら、ちょっと格上げする」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data12/ボイス/v_ufj32013.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なっ……わ、私の高貴な巻き髪を……そんなことをしたら、私が私でなくなってしまいますわ！」
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_05.png"]
[voice storage="data12/ボイス/v_lun32018.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いいんじゃないか？　私と被るようなストレートじゃなければ。いっそポニテにでもしたらどうだ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_09.png"]
[voice storage="data12/ボイス/v_ufj32014.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、それは良いアイデアですわね。私でしたら何でも似合ってしまいますし……ですが、この巻き髪だけは譲れませんわ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_4_0_04.png"]
[voice storage="data13/ボイス/v_asa32077.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お母様に巻いていただいたとか、心あたたまるエピソードがおありになるんですね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_ufj32015.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いいえ？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_01.png"]
[voice storage="data13/ボイス/v_min32091.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わっ、ものすごくシュールな会話してる。ユルシュールってそういう意味だったの？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[voice storage="data12/ボイス/v_lun32019.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふふっ……私もちょっと期待したのにな、肩透かしを食らった気分だ。ユーシェは実に残念な女だな」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_00.png"]
[voice storage="data12/ボイス/v_ufj32016.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「な、何ですの嬉しそうに……そんな顔で言われると言い返しづらいですが、頑張らせていただきますことよ。あなたは実に高飛車な女です」
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_05.png"]
[voice storage="data12/ボイス/v_miz32009.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「まあまあ、二人共仲良く。ね？　今日は久しぶりに、すごく和やかな雰囲気なんだから。やっぱり朝日がいないと、私たちは……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_2_04.png"]
瑞穂お嬢様が言いかけて、お嬢様方の表情が寂しそうに陰る。それを見て、湊は少し無理に笑って、みんなを元気づけようとする。
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_02.png"]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_06.png"]
[voice storage="data13/ボイス/v_min32092.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「た、たまには……私が頑張って仕事するから、朝日のこと、桜屋敷に……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_01.png"]
[stopbgm]
[voice storage="data12/ボイス/v_lun32020.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何を言ってる。定休日くらいあるだろう？　二人揃って来ないとだめだ。それ以外は許さない」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_0_09.png"]
[image layer=6 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_4_0_00.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[voice storage="data13/ボイス/v_min32093.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ルナ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_07.png"]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_2_00.png"]
[voice storage="data12/ボイス/v_ufj32017.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「この若さで社会に出て働くというのは、私にはとても真似は出来ませんが……何というか、偉いと思いますわ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_08.png"]
[voice storage="data12/ボイス/v_ufj32018.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですが、やりたいことをやりたいようにしなければ、つまらないと思うのです。湊も朝日も、自分に正直になさってはいかがですか？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_01.png"]
[image layer=7 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_4_0_00.png"]
自分に正直に。それが意味するところは、僕らがまだ、本当の意味でそうすることは出来ていないということ。湊が学院を出るきっかけになった人々は、学院から放逐されてしまった。だから僕らは、元の場所には戻ることをしない――そうは出来ない。ジャンの元で学ぶという目標は潰えた。けれど兄様の元を離れ、ここで日々を過ごしている間も、決して夢を忘れてはいない。
[p]
[voice storage="data13/ボイス/v_asa32078.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュールお嬢様のおっしゃるとおりです。千里の道も一歩から……難しいことかもしれませんが、私も湊も夢を忘れてはいません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_ufj32019.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ふぅん……そうでしたら、私もボヤは起こしませんわ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_4_0_00.png"]
[voice storage="data12/ボイス/v_lun32021.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「説明が必要なボケをするな……ボヤじゃなくて野暮な。野暮は言わない、と言いたかったんだな。ああ疲れた」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_0_06.png"]
ルナ様が律儀にユルシュール様の日本語を訂正される。ユルシュール様は今ばかりは、何も言い返さずに照れ笑いしていた。
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_19.png"]
[voice storage="data12/ボイス/v_miz32010.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「今度、私も北斗と一緒にお店を手伝いたいな……そうだ、面接を受けないといけないわね」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_02.png"]
[image layer=6 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_4_0_00.png"]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_2_04.png"]
[voice storage="data13/ボイス/v_asa32079.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、お嬢様方の手をわずらわせるわけには参りません。服飾の道は、脇目もふらず前を見たものだけに扉を開けると、兄も言っていました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_asa32080.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂お嬢様のお気持ちは、とても嬉しく思います。また近いうちにこちらからお伺いします、湊と二人で」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_miz32011.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あぅ……やっぱり見ぬかれちゃったのね、メイド服を、自然に着られるチャンスだって思ってること……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_2_12.png"]
[voice storage="data13/ボイス/v_min32094.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「着るだけならいつでも着せてあげられるよ？　ただ、なかなか親には見せられない格好だよね」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[voice storage="data12/ボイス/v_nan32072.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「おいたわしい……いくら世界で一番メイド服が似合う湊お嬢様といっても、日常的に着ることになるなどと、誰が想像したでしょうか」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data12/ボイス/v_lun32022.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もうすぐ社長令嬢として復帰するのは分かってるんだが……確かに似合うといえば似合うな」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_0_09.png"]
[voice storage="data12/ボイス/v_ufj32020.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私たちには無いフィット感というのでしょうか。何なのでしょう、この……ああ、なるほど」
[p]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_01.png"]
[voice storage="data13/ボイス/v_min32095.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「メイド服は庶民が着てこそ映えるものっていうのは、私も思うよ。ねえ、ゆうちょ……じゃなかった、朝日」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data13/ボイス/v_asa32081.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうだね、私も……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_lun32023.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大蔵の人間が聞いたらどんな顔をするか……いや、それも君らしいか。身分を感じさせないというところも」
[p]
[voice storage="data13/ボイス/v_min32096.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ああ、そっか……私、朝日のそういうところが好きになったのかもね」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_10.png"]
[voice storage="data12/ボイス/v_ufj32021.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「んっ……けほっ、けほっ。な、何を突然告白なさってるんですの？　営業中ではないのですか？」
[p]
[image layer=5 page=fore storage="data12/立ち絵/ルナ/lun_s_4_2_18.png"]
[image layer=6 page=fore storage="data12/立ち絵/ユルシュール/ufj_s_4_0_17.png"]
[voice storage="data12/ボイス/v_miz32012.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そんなに自然に言えるのが、ちょっとだけ羨ましい。私、そんなふうに思える人が見つかるのかな……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_4_1_16.png"]
[voice storage="data13/ボイス/v_min32097.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あっ……わ、私、ついあっさりと……朝日、私大丈夫？　致命的なこと言っちゃってない？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_13.png"]
[voice storage="data13/ボイス/v_asa32082.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「危うい感じはするけど、大丈夫だよ。みんなと一緒だから、安心しちゃったんだね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
慌てる湊を落ち着かせようと、肩に手を置く。それを最も興味深く見ているのは、宝井さんを始めとする三人娘だった。
[p]
[stopbgm]
[voice storage="data12/ボイス/v_y4232037.ogg"]
[cm]
[font color="#99ccff"]宝井明日菜[/font][r]「小泉、どう思う？　山鳩はフェイクで、店長の本命はやっぱり副店長？」
[p]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[playbgm storage="data1/音楽/bgm23.ogg"]
[voice storage="data12/ボイス/v_y4332035.ogg"]
[cm]
[font color="#99ccff"]小泉多摩子[/font][r]「普通に考えたらそうですね、百合の方々という感じはしないんですけど……でもどう見ても百合ですよね」
[p]
[voice storage="data13/ボイス/v_x2832003.ogg"]
[cm]
[font color="#99ccff"]男性客Ａ[/font][r]「あの、ちょっといい？　コーヒーのお代わりくれるかな」
[p]
[voice storage="data13/ボイス/v_y4432032.ogg"]
[cm]
[font color="#99ccff"]天王寺メイ[/font][r]「はーいかしこまりました、ご主人様♪」天王寺さんが朗らかに接客をしてるのを見て、僕も湊も、そろそろ仕事に復帰しようと考える。それを察して、ルナ様は紅茶のカップを空にして、静かに席を立たれた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data12/画像/bg/bg61cs.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
クローズの時間になって、僕は湊と一緒に店の片付けをして、最後の点検を終える。今日は名波さんも、他のみんなと一緒に上がっている。いつも湊が帰るまで残っていくんだけど、今日はどうしても２０時に閉まるラポーレの本屋さんに行きたいとのことだった。ラポーレには色んな洋服が売ってるから、僕もたまに湊と一緒に見に行く。カップルを見ると、いまだに湊が顔を赤らめたりするのが可愛くて……、
[p]
[voice storage="data13/ボイス/v_min32098.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「こら、何ぼーっとしてんの。１００円合わないから、見つけてって言ったのに」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[voice storage="data13/ボイス/v_asa32083.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、うん、カウンターの内側に落ちてた。１００円を笑うものは、百円に泣いちゃうからね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32099.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うぅ……ゆうちょにそんなこと言わせるなんて。庶民の生活にどっぷり引き込んじゃってごめんね」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[voice storage="data13/ボイス/v_asa32084.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「小銭をちょうど払った時の満足感は、クレジットカードで生活してたらありえないよね。滋賀に行ってから、毎日が新鮮だよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32100.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほ、ほんとにいいの？　今さらこんなこと言うの、ずるいかもしれないけど……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]
[voice storage="data13/ボイス/v_asa32085.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32101.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だって……瑞穂は朝日がいないとだめだって言ってたし、ルナだって……朝日が楽しそうにしてたら、ちょっとさみしそうだったよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_12.png"]
気が付かなかったわけじゃない。僕はそれだけ、ルナ様のことを見てきたつもりでいる。
[p]
[layopt layer=2 page=fore visible=false]
[stopbgm]
けれどそれが胸を締め付ける痛みを生んだかといえば、そうじゃなかった。そのことを、意外にさえ思わなかった。それは僕が、時間と一緒に薄情になったということでもなく、とても単純で、明解な理由があってのことだった。
[p]
[voice storage="data13/ボイス/v_asa32086.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕らは、フィリア女学院に戻ることは出来ない。春が来たら、別の服飾学校に入ろうと思う……だけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_07.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data13/ボイス/v_asa32087.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様が見ていた夢を、それを支えようとしたことは忘れてない。それは他の誰かを好きになっても、変わらないことなんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_asa32088.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「久しぶりに皆様とお会いすることが出来て、とても嬉しかった。ルナ様が、湊と一緒に来て欲しいと言ってくれたこともすごく感激した」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_asa32089.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「今の僕にとって一番大切なのは湊だから。絶対に、寂しい想いはさせない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
彼女がもし不安に思うことがあるなら、その全てを取り除いてあげたかった。僕がルナ様に手紙を書いたりするのが、彼女をどんな気持ちにするか……それを僕は深く考えられていなかった。
[p]
[voice storage="data13/ボイス/v_asa32090.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめん、僕は今まで、湊に甘え過ぎてたみたいだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32102.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、そんな……ゆうちょは謝ることなんてなんにも無いよ。私の方が毎日、感謝してばかりで……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_13.png"]
[voice storage="data13/ボイス/v_min32103.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……時々、考えたりはするけど。東京に戻ってきたんだから、ゆうちょはルナのところに居た方が……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_16.png"]
[voice storage="data13/ボイス/v_asa32091.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そういう気持ちにさせてること、全然気が付いてなかった。名波さんの言うとおり、僕はよくルナ様のことを考えてるから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_asa32092.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「女性として好きなのは湊で、主人として仕えたいのはルナ様。それは、やっぱり甘えてるってことだよね……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32104.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んーん、私ゆうちょは浮気はしないんだろうなって凄く思う。ルナもそんなことしたら、見たこと無いくらい怖い怒り方しそう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data13/ボイス/v_min32105.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でもそれって、ゆうちょが真面目だからだよ。それに甘えてるだけだと、私は駄目になっちゃいそうな気がする」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_01.png"]
[voice storage="data13/ボイス/v_asa32093.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32106.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はあ、私に才能があったら良かったのに。そしたら、ゆうちょにキラキラした目で見てもらえてたのかな」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]
いつかは話さなきゃいけないことだったと思う。けれど先送りにしていたことを、僕は痛烈に後悔した。
[p]
[voice storage="data13/ボイス/v_min32107.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ……ごめんね、こういうの私らしくないよね。せっかく二人で居るのに、こんな……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[voice storage="data13/ボイス/v_asa32094.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「キラキラした目……僕、湊を見る時にそういう目をしてないかな？　そんなことないと思うんだけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32108.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほんとに？　ルナのこと見る時は、もっと……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]
[voice storage="data13/ボイス/v_asa32095.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことないよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32109.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ゆうちょ、綺麗な目してる。子供の頃とおんなじ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_17.png"]
僕はこんな格好をしていながら、未だに女性の気持ちを半分も理解できてないと思い知る。いつも天真爛漫に、気丈に振る舞う彼女が抱えている思いに、今になって気がついた。桜屋敷のお嬢様方は、心の成熟が早いほうだと思う。湊もそうだ……けれどそれは、そうせざるを得なかったから、大人に近づいただけで。本当は、僕も湊もまだ子供のままだ。感情を完璧に整えることなんて出来ない。
[p]
[voice storage="data13/ボイス/v_min32110.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょ、私の所に居ても後悔しない？　今日、ルナと一緒に行ったほうが良かったって思わない？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_16.png"]
[voice storage="data13/ボイス/v_asa32096.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん。僕は、僕がここで元気にやっているところを、みんなに見せられて良かったと思ってる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_asa32097.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「名波さんが、湊と一緒なら毎日がドラマだって言ってた。恥ずかしくて言えなかったけど、僕も同じ気持ちだったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32111.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほ、ほんとに？　七愛がまた大げさなこと言ってるって、呆れてたわけじゃなくて？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_13.png"]
[voice storage="data13/ボイス/v_asa32098.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん。名波さんに負けないくらい、湊が好きだって伝えるにはどうしようかなって思ってた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32112.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_17.png"]
[stopbgm]
言葉はもう十分に伝えた。けれどまだ足りないと感じたから、湊の身体を抱き寄せた。華奢な肩に手を置いて、額を合わせる。そうして間近で見つめ合い、どちらともなく気恥ずかしくて笑う。
[p]
[voice storage="data13/ボイス/v_min32113.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お店でゆうちょのこと意識したら、それだけでルール違反だと思ってたけど。実際にそうなると、引き返せないっていうか……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_16.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[voice storage="data13/ボイス/v_asa32099.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「引き返せないっていうと？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32114.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わ、この人分かってない。雰囲気作って抱きしめといてアレか、生殺しか」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_15.png"]
[voice storage="data13/ボイス/v_asa32100.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いいのかな？　お店の中で……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32115.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「昨日は疲れてすぐ寝ちゃったから、今日も帰ったらそうならないか心配。もう一週間もおあずけだよ？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_16.png"]
そ、そっか……うーん、去年は週に一回は絶対していたし、毎日ということもあった。年始からは気持ちを改めて自重していたんだけど……。
[p]
[voice storage="data13/ボイス/v_min32116.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ……や、やっぱりいい。帰ってお風呂入って寝ちゃお、明日も早いから」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_13.png"]
そう、こうやって、恋人同士は愛を育む時間を奪われていくのだった。こっちに来てから忙しくて、肌にも気を使わないといけないので、睡眠は削れない。
[p]
[voice storage="data13/ボイス/v_asa32101.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「明日も早いけど、少しだけならいいよね？　帰ったら、湊の言うとおり寝ちゃいそうだし」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32117.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「本気で？　い、いいの……？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_17.png"]
湊だって期待してくれている。それがわかれば、僕はもはやためらうことはなかった。
[p]
[voice storage="data13/ボイス/v_min32118.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私が欲求不満だってこと、わかってた……？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_13.png"]
[voice storage="data13/ボイス/v_asa32102.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「一緒にお風呂に入ってて、落ち着かないみたいだなとは思ってたけど……僕、お風呂で船を漕いじゃってたから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32119.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そう、だから私も遠慮して……って、誘導尋問すんな。誰が欲求不満か」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_15.png"]
[voice storage="data13/ボイス/v_asa32103.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「自分で言ったのに……じゃないね、今日は僕がしたいから。湊の可愛いところを、しばらくぶりに見せて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32120.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「か、可愛いとか言うな。どっちが可愛いんだか、そんなかっこして。ウィッグ取るぞ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_11.png"]
湊が僕の頭に手を伸ばしても、抵抗はしなかった。すると彼女はふっと笑って、僕の頬に触れてふにっと引っ張る。
[p]
[voice storage="data13/ボイス/v_min32121.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「悔しいくらい可愛いな、チクショウ。早くゆうちょに戻って欲しいと思ってたのになぁ。どこで道を間違えたのかな、私」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_19.png"]
[voice storage="data13/ボイス/v_asa32104.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「戻って欲しいのなら、ここでウィッグは外すけど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32122.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、そういう問題でもなくてね。女装したゆうちょを女の子だと思ってたころの私が、逆に凄いなって」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_13.png"]
[voice storage="data13/ボイス/v_min32123.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ということは、今すると、女の子とえっちするような……いけない気分も、多少はあったり……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_16.png"]
[voice storage="data13/ボイス/v_asa32105.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それでもいい、って思ってくれてる？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32124.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん。朝日のままでもいい……って、やっぱり普通に考えたら、ヘンだよね？　目覚めちゃってるよね……？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_19.png"]
[voice storage="data13/ボイス/v_asa32106.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕も昔なら、湊と同じ事を考えて迷ったと思うよ。だけど今は、純粋に嬉しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
こういうのを、カミングアウトっていうんだろうか。僕はもう、女装をすることに何の抵抗も感じてない。この服もウィッグも、身体の一部になりつつある。
[p]
[voice storage="data13/ボイス/v_min32125.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だんな様のすることなら、なんでも許しちゃうのかな。私って、意外に尽くすタイプなのかも……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_14.png"]
[voice storage="data13/ボイス/v_asa32107.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「時には焼き餅を焼いてもいいよ。そのときは、僕はこうするだけだから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32126.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ん……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_11.png"]
湊が全て言い終える前に、その唇をふさいだ。僕らも終電があるから、あまり遅くはなれない。
[p]
[voice storage="data13/ボイス/v_min32127.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んん。朝日、はちみつの味がする。パンケーキ作る時、舐めちゃった？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_10.png"]
うちのメニューの主力の一つ、『乙女のフルーツパンケーキ』。夜にオーダーされるのは珍しいけど、甘いものが不意に食べたくなる人もいる。
[p]
[voice storage="data13/ボイス/v_asa32108.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちょっと手についちゃって……駄目だね、ぼーっとしてたら」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32128.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「今度みんなに会ったら、ゆうちょとのキスははちみつの味がするって言っちゃおうかな」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_14.png"]
[voice storage="data13/ボイス/v_asa32109.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。恥ずかしいけど、湊がそうしたいなら」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32129.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「今の、ちょっと嬉しかった。ルナには言っちゃだめ、って焦ると思ってたから。えへへ、照れりこ♪」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_18.png"]
[voice storage="data13/ボイス/v_asa32110.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わっ……ど、どうしたの湊。照れりこ？　天王寺さんみたいだね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32130.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たまには気持ちを現役に戻したいしね。私たち、あの子たちと同年代なわけだし……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_10.png"]
[voice storage="data13/ボイス/v_min32131.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「天王寺とか、特に宝井には言わないでね。宝井はこういう私を見たら、幻滅しそうだから」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_13.png"]
宝井さんは『自分が絶対やりそうにないバイトを、あえてしたくて来ました』と言ってたくらいの、媚びない人だ。天王寺さんのアイドルノリとは真逆に位置している。
[p]
[voice storage="data13/ボイス/v_asa32111.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「というか……僕と湊が、女の子同士の愛情を育んでるって勘違いしちゃったら。それは、ちょっと困るね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32132.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どっちも育めばいいよ。別に減るものじゃないし。それに、滋賀でもメイドさんごっこしてるし。もう前科一犯のうえに共犯だよ？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_10.png"]
[voice storage="data13/ボイス/v_asa32112.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あはは……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32133.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「こんなので終電逃しちゃったら、近くの満喫でシャワー浴びてこないといけないし……ちょ、ちょっと待っててね」やっぱりそのままするのは気になるみたいで、湊はいったん更衣室に行ってしまった。
[p]
[layopt layer=2 page=fore visible=false]
一人にされると、途端に静まり返った室内で居場所が無くなってしまう。何のために待ってるのか、それを考えるとひとりでに顔が熱くなってしまう。
[p]
[voice storage="data13/ボイス/v_asa32113.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お、落ち着かない……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
ひとりで待っているとそわそわして仕方なかった。僕はとりあえずお手洗いに行って、自分の身だしなみも確認することにした。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg61ds.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
しばらく待っていると、更衣室から湊が出てきた。
[p]
[voice storage="data13/ボイス/v_min32134.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「て、店長。ほんとにいいの？　神聖なお店の中で」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_10.png"]
[voice storage="data13/ボイス/v_asa32114.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「営業時間はもう終わったから。神聖なのは営業中だけだよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32135.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょが私に気を遣ってる。今だったら、お姫様抱っことかしてくれそう」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_17.png"]
[voice storage="data13/ボイス/v_asa32115.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕、みんなが思ってるよりは力仕事は得意だと思うよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32136.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私が持てないのとか、ひょいひょい持っちゃうもんね。ばれないか心配になるくらい」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[voice storage="data13/ボイス/v_asa32116.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……そ、そうかな？　僕、もっと気をつけないといけないかな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data13/ボイス/v_min32137.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ううん、それでうちの子たちが慕ってるってこともあるし。店長は頼りになるってよく言ってるよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
そうだったのか……知らない所で褒めてもらうのって嬉しいな。
[p]
[voice storage="data13/ボイス/v_min32138.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「今は、私だけのゆうちょでいいんだよね？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_19.png"]
[voice storage="data13/ボイス/v_asa32117.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いつでもそうだよ。これからは……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
僕は名波さんに怒られるまでは、今日ルナ様たちがお店に来るまでは、まだどこかで桜屋敷を想っていた。――いつか道が交わる時が来るまでは。僕は脇目も振らず、お店を良くすること、湊を幸せにすることを考えるべきだ。
[p]
[voice storage="data13/ボイス/v_min32139.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「こっちからキスしていい？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_10.png"]
答えの代わりに、僕は湊の肩に手を置いて目を閉じる。湊は僕の首の後ろに手を回して、ゆっくりと唇を重ねてきた。
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_11.png"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=2 page=fore visible=false]

*REPLAY01
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr!=\"\""]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[font size="24"]
[image layer=0 page=back storage="data12/画像/bg/bg61ds.png"]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[playbgm storage="data1/音楽/bgm42.ogg"]
[stopse channel="1"]
[stopse channel="2"]
[endif]
[qlie tag="savefilter" arg="1"]
[cm]
[image layer=11 page=fore storage="data12/画像/ev_after/min32a.png"]
[image layer=0 page=back storage="data12/画像/bg/bg61ds.png"]
長いキスのあとで、湊に机に座ってもらう。すると湊は、恥じらいつつもスカートの裾をめくって、その中にある下着を見せてくれた。けれど、今日の朝湊がタンスから出していた下着とは違う。彼女が更衣室で何をしていたのか、そこで僕はようやくぴんと来た。
[p]
[voice storage="data13/ボイス/v_min32140.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そんなにじっと見られると、カニバサミしたくなるからやめて」
[p]
[facehide]
[voice storage="data13/ボイス/v_asa32118.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「朝の下着と違うなと思って」
[p]
[voice storage="data13/ボイス/v_min32141.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ち、違うに決まってるじゃん、替えたんだから。せめてそれくらいはと思って……」
[p]
[voice storage="data13/ボイス/v_asa32119.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……ありがとう。でも湊、いい匂いがするよ」
[p]
[voice storage="data13/ボイス/v_min32142.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「一日動きまわってたから、すっぱい匂いとかしない？」
[p]
[voice storage="data13/ボイス/v_asa32120.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん、爽やかな柑橘系の……言うなればみかんの匂いがするね」
[p]
[voice storage="data13/ボイス/v_min32143.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「み、みかん……そっちの方にはつけてないよ、デオドラント」スプレーにしてもロールオンにしても、スカートの中にするのは大胆だ。更衣室の中なら、メイドのみんなもスカートをばたばたしたりしてるけど。
[p]
[voice storage="data13/ボイス/v_min32144.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あっ……ちょ、ちょっと待ったゆうちょ。もう一回替えさせて」
[p]
[voice storage="data13/ボイス/v_asa32121.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……あ、そ、そっか……」湊は見られているうちに、濡れてきてしまうのを気にしてるみたいだった。見た目には分からないけど、本人は湿ってるように感じてるんだと思う。
[p]
[voice storage="data13/ボイス/v_asa32122.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あとで穿き替えたほうがいいんじゃないかな？」
[p]
[voice storage="data13/ボイス/v_min32145.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あっ、ま、待って、やっぱり帰ってからしよう、お店の中は変な感じが……ふぁっ……」ふぅ、と僕は湊の太腿に息を吹きかけて、すりすりとさすった。湊は切なそうな吐息を漏らして、逃げようとするのをやめる。
[p]
[voice storage="data13/ボイス/v_min32146.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「い、息だけで感じるとかどうなの……はぅっ……く、くすぐったい……何だそのエッチな手つき、どこで覚えた……っ、くぅぅっ……」僕は優しく湊の内ももを指圧しながら、だんだんショーツのほうに指を近づけていく。下着の布越しに、彼女の恥丘のふくらみがはっきりと見て取れる。
[p]
[voice storage="data13/ボイス/v_min32147.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なに、焦らしてるの？　そんなことされたら、ゆうちょはＳだって言いふらすよ」
[p]
[voice storage="data13/ボイス/v_asa32123.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……誰も信じないんじゃないかな」
[p]
[voice storage="data13/ボイス/v_min32148.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わっ、自分がどういうイメージを持たれてるか把握してる。そんな計算高いのは、私のゆうちょじゃ……」湊は恥ずかしい部分から、僕の注意をそらそうとしてる。僕はそんな湊を上目遣いに見上げながら、指をそろそろとクロッチに近づけていく。
[p]
[voice storage="data13/ボイス/v_asa32124.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「今だけはちょっとＳかもしれない」
[p]
[voice storage="data13/ボイス/v_min32149.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あひゃぅっ……！」クロッチの後ろの方の横線から、前の線までをつなぐように、二つの指を這わせていく。すると、湊は愛らしい声を上げて、太ももをわななかせる。
[p]
[voice storage="data13/ボイス/v_min32150.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「す、すごい変な声出た……今のは忘れて。忘れないと、あとで……んぅっ……ちょ、待っ……はぅっ……」ふぅっと息を吹きかけてから、もう一度中指で上からなぞる。ここだと感じた部分をそっと押すと、かすかな湿り気が指に伝わった。
[p]
[voice storage="data13/ボイス/v_min32151.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、あの……そんなふうにされてたら、私すぐいっちゃうんだけど……っ、や、そ、そこは待って、本気で待って」湊の穿いている下着はクロッチがしっかりしてるから、中がどうなってるかは分からない。だけど、僕はもう彼女の形をしっかりと覚えていた。
[p]
[voice storage="data13/ボイス/v_asa32125.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊が一番気持ちいいところって、ここだよね？　だったら、いっぱい触ってあげないと」
[p]
[voice storage="data13/ボイス/v_min32152.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「い、いっぱい……ゆうちょ、気持ちは嬉しいけど、ほんとそれはちょっ、ん、んぁ……ほんとにＳかっ……い、いくっ、いくっ……！」
[p]
[voice storage="data13/ボイス/v_asa32126.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「まだ大丈夫そうだよ？」左手の人差し指でクリトリスの位置を探り、優しくつまむ。同時にクレバスを痛くさせないようにそっとなぞると、湊はおさげを振って必死に我慢する。
[p]
[voice storage="data13/ボイス/v_min32153.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はっ……ぁ……あぁ……くっ……うぅ……な、なんで……いくって言ってるのに……ひゃぅぅっ……」びくん、と湊が身体を大きく震わせる。足がぴんと伸びそうになったので、僕は一度愛撫の手を止めた。……さっきより、甘酸っぱいような匂いをはっきり感じる。ショーツを脱がせたらどうなっているかは、今の彼女を見れば明白だった。
[p]
[voice storage="data13/ボイス/v_min32154.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んっ……ぁぁ……こ、今度は寸止めか……あんまりあっさりいきそうだから……？」
[p]
[voice storage="data13/ボイス/v_asa32127.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そろそろ脱いでもらった方がいいかなと思って。僕が脱がせてもいいの？」
[p]
[voice storage="data13/ボイス/v_min32155.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ぬ……脱がせてさしあげます、お嬢様って言ってみて」
[p]
[voice storage="data13/ボイス/v_asa32128.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……あ、そっか。僕、今メイドさんの格好してたんだ」
[p]
[voice storage="data13/ボイス/v_asa32129.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それじゃ……こほん。脱がせてさしあげますね、湊お嬢様」
[p]
[voice storage="data13/ボイス/v_min32156.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「う、うん……お願い。だけど、どっちかというと、執事の格好で言って欲しいかも……」
[p]
[cm]
[image layer=11 page=fore storage="data12/画像/ev_after/min32b.png"]
湊に腰を浮かせてもらって、下着を引き下ろす。触っていた部分は十分に濡れていて、透明な糸がつうっと伸びる。
[p]
[voice storage="data13/ボイス/v_min32157.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぁぁ……糸ひいちゃってる。ゆうちょがあんまりぐりぐりするから……」
[p]
[voice storage="data13/ボイス/v_asa32130.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ごめん……ぐりぐりっていう感じだった？　少し強くしすぎたかな」
[p]
[voice storage="data13/ボイス/v_min32158.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちょうどいい感じだったけど、あんまりそこを押されると、ゆうちょの頭を鷲掴みにしたくなるね。こんなに感じさせて楽しいの？　って聞きたい」
[p]
[voice storage="data13/ボイス/v_asa32131.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「正直言って、ものすごく楽しいよ」
[p]
[voice storage="data13/ボイス/v_min32159.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほんとかなぁ……いつもエッチに興味ないって顔してるのに。女の子なんてそんなに興味ないでしょ？」
[p]
[voice storage="data13/ボイス/v_asa32132.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「かといって男の人に興味もないからね……湊に疑われたら、僕はどうしていいのか……」
[p]
[voice storage="data13/ボイス/v_min32160.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だ、だってここ見ても落ち着いてるじゃん。私は死ぬほど恥ずかしいのに」
[p]
[voice storage="data13/ボイス/v_asa32133.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「落ち着いてないよ？　溢れてきそうだから、そろそろ舐めてあげようかなと思ってたんだけど」
[p]
[voice storage="data13/ボイス/v_min32161.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えっ、そこまで？　いきなり舐めるとか、その……心の準備が……えぇー……」湊は恥ずかしがっているけど、僕もそろそろ焦らすほど落ち着いていられなかった。湊に足を広げてもらって、隠すものの無くなったそこを間近で見つめる。
[p]
[voice storage="data13/ボイス/v_asa32134.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いっぱい濡れてる。ちょっとごめんね……ちゅっ……」
[p]
[voice storage="data13/ボイス/v_min32162.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はぁっ……ン……んんっ、ご、ごめんってことないけど……うわ……うわうわ……」陰裂の下に溜まった愛液を舐め取る。彼女の気遣いからか、塩味はほとんど感じなかった。
[p]
[voice storage="data13/ボイス/v_asa32135.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちゅっ……ちゅるっ……あむ……れろっ。もうとろとろになってる……また垂れてきそうだ」
[p]
[voice storage="data13/ボイス/v_min32163.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ぜ、ぜんぜん……あっ……そこ……ひぃぃ……何でこんなに上手いの、うちの店長さまは……」
[p]
[voice storage="data13/ボイス/v_asa32136.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「副店長は、ちょっと我慢が足りないんじゃない？　感じすぎだよ」
[p]
[voice storage="data13/ボイス/v_min32164.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「か、感じないより１００倍いいと思うんですけど……っ、お、おおっと……？」湊の身体が震えはじめたので、僕は愛撫を緩めて、ゆっくり舐めながら上を見上げる。彼女は白い顎を見せてのけぞっていたけれど、視線に気づいて辛うじてこっちを向いた。
[p]
[voice storage="data13/ボイス/v_asa32137.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうしたの？　もういきそう？」
[p]
[voice storage="data13/ボイス/v_min32165.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、そうなんだけど……感じ過ぎって言われたから、我慢して……や、やば……喋ったらいきそう……」湊のお腹に力が入って、少し開いた花弁のあいだでピンク色の秘肉が呼吸するように喘ぐ。感じすぎて、彼女の意思に関係なく動いてるみたいだ。
[p]
[voice storage="data13/ボイス/v_asa32138.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「我慢しなくてもいいよ……でも、ちょっとでも長く見てたいな。湊が感じてるところ……ちゅっ……れろっ……」
[p]
[voice storage="data13/ボイス/v_min32166.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、そんなに見てたいの……？　じゃあ頑張るしか……くぅっ……い、いくっ、いくっ……！」何度かクレバスを下から上に舐めて、クリトリスの皮を剥く。そして舌先で転がし、吸い付いた瞬間、湊は机の上でびくん、びくんとのけぞった。
[p]
[voice storage="data13/ボイス/v_min32167.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はぁ……もう我慢とかいい……ゆうちょ、ありがと……気持ちよかった……」
[p]
[voice storage="data13/ボイス/v_asa32139.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　まだ一回しかいってないけど、いいの？　終わっちゃっても」
[p]
[voice storage="data13/ボイス/v_min32168.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私は精神的に男の人っぽいから、一回いっちゃうとしばらくクールになっちゃうんだよ」
[p]
[voice storage="data13/ボイス/v_asa32140.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうなの？　まだ、ここは欲しそうにしてるけど……」
[p]
[voice storage="data13/ボイス/v_min32169.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だ、だめ。もう一回いったら、その……放物線を描きそう……」
[p]
[voice storage="data13/ボイス/v_asa32141.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……トイレに行きたいの？　ごめん、やり方がまずかったかな……」
[p]
[voice storage="data13/ボイス/v_min32170.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ま、まあいいや……今度こそ我慢するから。かわりに声を出すけど、笑わないでね」やっぱり押さえてたんだ……このテナントは上下の防音がしっかりしてるから、気にしなくても良いのに。
[p]
[voice storage="data13/ボイス/v_asa32142.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「じゃあ、もう一回いかせてあげるね……んん。あむ……れろっ……」
[p]
[voice storage="data13/ボイス/v_min32171.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ひ、ひぃ……いったばっかりだと結構つらい……けど……あっ……あぁ……ンっ……ふぁっ……」女の子がいったばかりの時は、触られてもすぐには感じないと分かってる。だけど、今日は欲求不満というだけあって、感覚が戻るのが早かった。
[p]
[voice storage="data13/ボイス/v_min32172.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぅぅっ……んぁ……ゆ、指……指入れて……っ、ふぁぁっ……！」湊の求めに応じて、僕は傷つけないように中に指を入れる。一度達した後の膣内は、僕の指を抵抗なく、ぬるぬると奥まで受け入れてくれる。
[p]
[voice storage="data13/ボイス/v_min32173.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ぬるぬるっと入っちゃうね……ゆうちょの指、すべすべだからかな」
[p]
[voice storage="data13/ボイス/v_asa32143.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊が慣れてきたんじゃないかな。最初は怖がってる感じだったから」
[p]
[voice storage="data13/ボイス/v_min32174.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、それは……初めての時は、ほんとに何も入れたことなかったし……」
[p]
[voice storage="data13/ボイス/v_min32175.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「今は私より、ゆうちょの方がよくわかってるよ。私の身体のこと」それは……照れるけど、凄く嬉しいことだ。世界で僕だけが、湊のことを独占している……僕しか知らない湊がいる。僕は人を好きになることがどういうことか、まだ学んでいる最中だと思う。こうして触れることの意味を、幸福の形を、手探りで確かめ続けている……彼女と一緒に。
[p]
[voice storage="data13/ボイス/v_asa32144.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「二本までは、楽に入るようになってきたね」
[p]
[voice storage="data13/ボイス/v_min32176.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「う、うん……ほんとは３本でもいけそうなんだけど……だって、ゆうちょの……おっきいし……」
[p]
[voice storage="data13/ボイス/v_asa32145.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やっぱり、そうなのかな？」標準がどれくらいか分からないけど、女装する時に一番ネックになったのはそこだった。お手洗いに行く度に、開放感を感じてたものだ。今もそうなんだけど。お手洗いと言う名の白亜の壁に囲まれた空間は、僕をこれ以上無く安心させてくれる。
[p]
[voice storage="data13/ボイス/v_min32177.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「も、もうちょっと慣らしてもらったら……入れてもらいたいなー……なんて……」僕もちょうど同じことを考えてた。湊の可愛いところをいっぱい見せられて、しっかりと反応してる。理性というものに形があるなら、もう溶けかけてるみたいに感じる……性欲が衝動的に起こることなんて無かったのに、湊を抱きたいって気持ちが押さえられない。
[p]
[voice storage="data13/ボイス/v_min32178.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぁぁっ……ぁっ……あぁ……ゆうちょ……してくれるの……？」
[p]
[voice storage="data13/ボイス/v_asa32146.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……したい。このままじゃ、僕も帰れない……」湊の愛液で潤った膣内に、指を二本揃えて差し入れていく。湊の中はひくつきながら、指の根元まで僕のものを受け入れた。そのままゆっくり抜き差しすると、粘膜と指がこすれあって淫らな水音が立つ。熱情を煽る音色が耳から浸透して、下半身の拘束をわずらわしく感じてくる。火がついてしまえば、愛撫も止められなくなる。僕は指を動かしながら、再び彼女の一番感じる部分にキスをして、舌先でつつき始めた。
[p]
[cm]
[image layer=11 page=fore storage="data12/画像/ev_after/min32c.png"]
[voice storage="data13/ボイス/v_min32179.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あっ、ぁ……だめ……ま、まだ……入れてもらってないのに……また……またいっちゃう……」湊の中が限界を訴えるように、指を不規則に締め付け始める。それでも僕は愛撫の手を緩めなかった。
[p]
[voice storage="data13/ボイス/v_min32180.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぁぁ……い、いってもいいの……？　いっちゃうよ……ほんとに……いったら復活に時間かかるよ……？」僕は返事をせずに攻め続ける。泣きそうなくらい感じてる湊を見てると、愛おしくて仕方がなかった。この姿勢でひざまずいて愛撫をしていると、僕は女の子に奉仕するほうが合ってるんだと分かる。今の僕は、まったく彼女の言うことを聞いてあげられていないけれど。
[p]
[voice storage="data13/ボイス/v_min32181.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「くぅ……く、くたくたになってもするつもりなんだ……私にだけスパルタ店長なんだ……んぁぁっ……！」指の抜き差しを続けるうちに、白っぽい色になった愛液が溢れてくる。一度指を抜いてそれを舐めとったあと、再び子犬のように舐め始める。
[p]
[voice storage="data13/ボイス/v_min32182.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぅぅっ……な、なんにも言わずにこっち見るのやめて……可愛すぎ……っ、あぁっ……！」
[p]
[voice storage="data13/ボイス/v_asa32147.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん……湊の方がずっと可愛いよ？　ここの辺り、凄く感じてるよね……」
[p]
[voice storage="data13/ボイス/v_min32183.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、そうじゃなくて……っ、あっ、も、もういい……いきそう……っ、ふぁっ……あぁぁぁっ……！」
[p]
[cm]
[fx kind="ef01" file="effect/フラッシュH"]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[fx kind="ef01" file="none"]
[image layer=11 page=fore storage="data12/画像/ev_after/min32c.png"]
[voice storage="data13/ボイス/v_min32184.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はぁぁっ……ぁぁ……あ、あの……私でも、いちおう体力にも限界というものがあってね……」
[p]
[voice storage="data13/ボイス/v_asa32148.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だ、大丈夫？　湊……」幾ら愛おしいからと言って、夢中になってしまった……ちょっとやりすぎてしまったかな、時間もないのに。
[p]
[voice storage="data13/ボイス/v_min32185.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふぅ……何とか……絶対ゆうちょにも可愛い声出させるから……待ってて……」湊はまだ頑張れると言ってくれてる。そういうことなら、僕も準備をしないと。
[p]
[voice storage="data13/ボイス/v_asa32149.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んしょっ……と」スカートの中に手を入れて、タイツを降ろし始める。そして膝の辺りまで降ろしたところで、僕は虫の知らせのようなものを感じて動きを止めた。
[p]
[image layer=11 page=fore storage="data12/画像/ev_after/min32d.png"]
[voice storage="data13/ボイス/v_min32186.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……へ？」
[p]
[stopbgm]
[voice storage="data13/ボイス/v_asa32150.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……！？」お店の入り口の方から物音が聞こえる。ドアに施錠していないから、ノブをひねれば簡単に開いてしまう。
[p]
[playse storage="data5/効果音/se615.ogg" channel="1"]
[voice storage="data13/ボイス/v_min32187.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆ、ゆうちょ、どうしよう、誰か戻って……」
[p]
[playbgm storage="data1/音楽/bgm22.ogg"]
[voice storage="data13/ボイス/v_asa32151.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、えええっ、ええとっ……み、湊、とにかく隠れて！　更衣室の方でも、お手洗いでもいいからっ」
[p]
[voice storage="data13/ボイス/v_min32188.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えっ、ちょっ、下着はいてないっ……」
[p]
[voice storage="data13/ボイス/v_asa32152.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ああっ、もうダメだ、来ちゃう……！」
[p]
[stopse channel="1"]
[voice storage="data13/ボイス/v_min32189.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「――っ！！」
[p]
[cm]
[cm]
[layopt layer=11 page=fore visible=false]
[fx kind="effect" file="effect/effect01" motion="フラッシュ" speed="300"]
[qlie tag="savefilter" arg="0"]
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[return]
[endif]
[layopt layer=0 page=back visible=false]
[image layer=0 page=back storage="data12/画像/bg/bg61cs.png"]
[playse storage="data5/効果音/se_電灯スイッチ.ogg" channel="1"]
[image layer=0 page=back storage="data12/画像/bg/bg61cs.png"]
とにかく隠れなきゃいけない、その一心だった。湊は足音を殺して更衣室に飛び込み、僕は急いでタイツを引き上げる。
[p]
[voice storage="data12/ボイス/v_nan32073.ogg"]
[cm]
[font color="#99ccff"]名波七愛＠？[/font][r]「湊お嬢様、店長？　まだ、残ってるんですか？」
[p]
[layopt layer=4 page=fore visible=false]
[faceimg show="true"]
名波さん……もしかしたら、本を買ったら戻ってくるかなと思っていたけど。どうしたんだろう。僕は張り裂けそうな心臓を落ち着けて、つとめて平静を装う。僕にはそれが無理じゃない、やり通せるはずだ。
[p]
[voice storage="data13/ボイス/v_asa32153.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「名波さん、どうしたんですか？　忘れ物でも……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[position layer=4 page=fore left=$center top=0]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data12/ボイス/v_nan32074.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「スマホを忘れたことに、電車に乗るところで気づいた。持って帰らないと、お嬢様に就寝の挨拶が出来ない」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data13/ボイス/v_asa32154.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そうですか……更衣室にあると思いますよ、僕らは片付けの時に見ていないので」
[p]
[voice storage="data12/ボイス/v_nan32075.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「片付け……店長はやはり詰めが甘い。こんなに目立つものが落ちているのに、見逃すなんて」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[voice storage="data13/ボイス/v_asa32155.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
僕の横を通りすぎて、名波さんが、さっき湊が座っていた机の近くの床に屈みこむ。そして、落ちていたものを拾い上げた。
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data12/ボイス/v_nan32076.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「これは……お嬢様が去年の５月頃、[ruby text="たかじまや"]鷹縞屋[/ruby]で買われたパンツ……？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_04.png"]
[stopbgm]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data12/効果音/se505.ogg" channel="1"]
人生は時に過酷で、人を絶望の淵に叩き落とす。少なくとも東京に戻ってきてから最大の絶望を、僕はこの瞬間に味わっていた。
[p]
[fx kind="effect" motion="def"]
[playbgm storage="data1/音楽/bgm20.ogg"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_nan32077.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「どうしてこれが落ちてる？　し、しかも……こ、これは……言葉に出来ないほどの、これは……」僕は湊の下着を適当に放り出すなんてことはしてない。椅子の端に乗せておいたはずだ。それが、僕がスカートをたくしあげた時の風で落下して、今は名波さんの手のうちにある。なんて明解かつ、残酷な答えだろう。しかも、穿いたままで愛撫をしたから、そのショーツは……ああ、なんてことだろう。
[p]
[voice storage="data12/ボイス/v_nan32078.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「し、シミが……こんな……ひ、ひとりでにこんな状態になるなんて、お嬢様に何が……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_15.png"]
もちろん名波さんは僕と湊が仲良くしていたなんて思いもしていなかった。彼女にとってはあまりに過酷な現実だ。あくまでも誤魔化すか、それとも……僕は幾らも迷わなかった。必要なのは、ショックを受けている名波さんを納得させるだけの誠意……！
[p]
[voice storage="data13/ボイス/v_asa32156.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「な、名波さん。実は、掃除の途中で、偶然そこだけが濡れてしまった……というのは駄目でしょうか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32079.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「大股開きで転んだりしない限り、こんな濡れ方はしない。尻餅をついたら後ろ側が濡れるはず」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
明解な推理で僕はあっさり追い詰められる。名波さんは冷め切った目で僕を見ると、唇の横の筋肉をひくつかせた。
[p]
[voice storage="data12/ボイス/v_nan32080.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「店長、何か知ってる？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_08.png"]
[voice storage="data13/ボイス/v_asa32157.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえっ、私は何も……後片付けをしていただけですよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
説得力もなく、落ち着きもない。そして名波さんはふっと乾いた微笑みを浮かべると、親指を立てて自分の首元に当てた。
[p]
[voice storage="data12/ボイス/v_nan32081.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「知ってた？　[ruby text="ひと"]人間[/ruby]は嘘をつくときは、意識しないと首を縦に振る」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data13/ボイス/v_asa32158.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……！？」
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[stopbgm]
[voice storage="data12/ボイス/v_nan32082.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「エッチしてた？　ここで」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_08.png"]
[voice storage="data13/ボイス/v_asa32159.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……………………はい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32083.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「明かりがついてる時点でおかしいと思ったんだ、公衆電話からお嬢様にかけても全然出ないし。留守電に突入して何回コイン飲まれたと思ってんだよ。１０円が尽きたから１００円も全部入れちまった……せっかく貯金箱に一気に入れようと思ってたのに。それもこれも下水道のせいだ。男はやっぱりみんなゴミクズだ」
[p]
[font size="18:18"]
[playbgm storage="data1/音楽/bgm22.ogg"]
耳を澄ますと、名波さんに百円貯金っていう可愛い趣味があることはわかった。けれど全体的には、僕はけちょんけちょんになじられている。
[p]
[font size="24:24"]
[voice storage="data13/ボイス/v_asa32160.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ごめんなさい……そういう雰囲気になると、引き返せない時もあって……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
名波さんの動きがぴたりと止まる。そして、顔に濃い陰を落としたまま、親指が水平に横に移動した。
[p]
[voice storage="data12/ボイス/v_nan32084.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「もう一度聞く。ここで、してた？　お嬢様と」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_m_0_0_08.png"]
[voice storage="data13/ボイス/v_asa32161.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい……途中でしたけど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32085.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「途中も何もあるか……今ここで死ね。私に黙って首を絞められろ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_l_0_0_08.png"]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[playse storage="data5/効果音/se124.ogg" channel="1" loop="infinity"]
[voice storage="data13/ボイス/v_asa32162.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あぁっ……そんなご無体な……な、名波さん、湊が……湊が来ますよっ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32086.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「湊お嬢様には、店長が錯乱して自分で首を吊ったと伝える……ふふっ、もっと早くこうしていたら……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_l_0_0_17.png"]
[voice storage="data13/ボイス/v_min32190.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「す、すたーーーっぷ！　七愛、殺人はだめ、絶対！」
[p]
[layopt layer=2 page=fore visible=false]
[voice storage="data12/ボイス/v_nan32087.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「きゃっ……お、お嬢様……お放しください、この薄汚い害虫に、ここで止めを刺させてください……っ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_l_0_0_09.png"]
[voice storage="data13/ボイス/v_min32191.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ひ、ひとのパンツ握りしめて何いってんの！　恥ずかしいから返してっ！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_l_6_0_13.png"]
[voice storage="data12/ボイス/v_nan32088.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あっ……」
[p]
[fx kind="effect" motion="def"]
[image layer=4 page=fore storage="data12/立ち絵/名波七愛/nan_l_0_0_06.png"]
[stopbgm]
[stopse channel="1"]
湊は名波さんの手の中にあった下着を取り返す。名波さんは目が覚めたみたいにぱちぱちと瞬きをして、しゅんとおとなしくなった。
[p]
[voice storage="data12/ボイス/v_nan32089.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「も、申し訳ありません、お嬢様……お嬢様のお召し物を放すなど、私には考えられず……」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_11.png"]
[position layer=4 page=fore left=$c_left top=0]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[playbgm storage="data1/音楽/bgm23.ogg"]
[voice storage="data13/ボイス/v_min32192.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ううん、七愛が怒るのももっともだし。私も隠れようとしてたし……ごめんね、いっぱい電話してくれたのに」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_13.png"]
[voice storage="data12/ボイス/v_nan32090.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様が無事であれば、私は満足です。ですが……この店長には、それなりの誠意を見せてもらいたいです」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[voice storage="data13/ボイス/v_min32193.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、それは……私も共同責任だし、ゆうちょだけに押し付けるわけには……」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_16.png"]
[voice storage="data12/ボイス/v_nan32091.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「私の気分を晴らしたいだけです。いい？　店長」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa32163.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええと……名波さんが、それで気が済むのであれば……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_4_0_00.png"]
[voice storage="data12/ボイス/v_nan32092.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「晴れるかどうかは、やってみないとわからない。私の怒りと悲しみを知り、その身に刻め」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_05.png"]
[voice storage="data13/ボイス/v_min32194.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、ええと……七愛、お手柔らかにね？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_13.png"]
下着を拾われてしまった以上、湊も名波さんに強くは言えない。名波さんは薄く冷たい微笑みを浮かべつつ、何事かを小さな声で呟き続けていた。
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_08.png"]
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
[jump storage="scenario/アフター/YAAS03.ks" target="*MAIN"]
