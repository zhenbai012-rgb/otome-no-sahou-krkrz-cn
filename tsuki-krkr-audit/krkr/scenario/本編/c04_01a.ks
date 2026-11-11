; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"午前のお茶会ストレートティー編\"|\"４月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C04_01B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="bg/月切り替わり画面_04月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[playbgm storage="data1/音楽/bgm10.ogg"]
[voice storage="data1/ボイス/v_y120006.ogg"]
[font color="#99ccff"]メイドＡ[/font][r]「朝日ー！　お嬢様から何も言いつけられてなければ、ちょっと庭の植木鉢の移動手伝って！　朝日は細いのに不思議と力あるから」
[p]
[voice storage="data1/ボイス/v_y130001.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「あ、鍋島さん。朝日はほら、明日から……」
[p]
[voice storage="data1/ボイス/v_y120007.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「えっ、明日が入学式だっけ？　それなら家事どころじゃないわね。ごめんね、学校の準備してて」
[p]
[voice storage="data11/ボイス/v_asa0343.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、準備はもう済ませておきました。お手伝いいたします」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_y120008.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「でも今日はゆっくり休んだ方がいいんじゃない？　緊張とかしてないの？」
[p]
[voice storage="data11/ボイス/v_asa0344.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「多少の緊張はありますけど、入学するのはルナ様で、私は付き人ですから。仕事に支障は出ないようにします」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
嘘です。男性だとバレないかという面で、非常に緊張してます。緊張してる理由は言えませんが、何かに没頭してた方が気が楽なので、むしろ仕事をください。
[p]
[voice storage="data1/ボイス/v_y120009.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「んー、とは言っても、朝日をクタクタにさせたら、お嬢様から怒られるかもしれないしねえ。それに応援してあげたい気持ちもあるし」
[p]
[voice storage="data1/ボイス/v_y120010.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「じゃあ植木鉢の移動だけやっといてくれる？　はいこれ、配置図」
[p]
[voice storage="data11/ボイス/v_asa0345.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます。この作業が済んでも明日のことは気にせず、なんなりとご指示ください」
[p]
[faceimg file="朝日/ASA_F_5_0_08"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
そう言って頭を下げたけど、二人には笑って見送られた。本当に休ませてくれるつもりみたいだ。申し訳ないなあ、なんて思いつつ、本日の作業場である庭園へ向かった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg02a.png"]
[position layer=1 page=fore left=240 top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_04.png"]
[position layer=2 page=fore left=1040 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[playbgm storage="data1/音楽/bgm13.ogg"]
[voice storage="data1/ボイス/v_min0160.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あっ、朝日！」
[p]
[cm]
[position layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut017.png"]
庭園では、三人のお嬢様方とその付き人たちが、お茶会を開いている真っ最中だった。
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_miz0066.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日さん。私たちのお茶会へ参加しに来てくれたのですね」
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data11/ボイス/v_asa0346.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません、植木鉢を配置する仕事を言いつけられております」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
僕が配置図を見せると、湊は「なんだー」と椅子の背もたれに寄りかかった。
[p]
[layopt layer=12 page=fore visible=false]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_03.png"]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_03.png"]
このままだと話しかけられて手が止まる恐れがある。皆様とお話したい気持ちはあるけど、まずは自分の仕事を終えてからだ。一つ目の植木鉢のある場所へ移動して、それをよいしょと持ちあげた。
[p]
[voice storage="data1/ボイス/v_min0161.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、それでさっきの話の続きだけど、この家すごいよね。なんかお屋敷みたいな？　しかもここ、都心の真ん中ー……どころか港区だよ？　この一等地にこんな広い敷地を持ってる時点で、とんでもないよ」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data1/ボイス/v_min0162.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うちなんて普通に二階建ての家だよ。この家、地下とか３階まであるからびっくりした」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data1/ボイス/v_miz0067.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「階数だけで判断するのなら、我が家は平屋ですからお屋敷と呼べないことになりますが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_01.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_07.png"]
[voice storage="data1/ボイス/v_min0163.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お屋敷だよ！　だって瑞穂さんの家、竹生島くらい広かったよね？　初めて見た時は驚いたよ！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_07.png"]
竹生島って琵琶湖に浮かぶ島だっけ。滋賀県民の湊らしいたとえだなあ……うっ、二個目の植木鉢重い！
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[voice storage="data1/ボイス/v_min0164.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「てかさ、この家さ、ヨーロッパの貴族の家みたいだよね！　最初見た時、どこかの観光名所かと思ってぽかんとしたもん」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data1/ボイス/v_ufj0124.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「オホホホ、この程度で観光名所？　それは聞き捨てなりませんわ。私の実家は城を持っていますわよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_07.png"]
[playse storage="data5/効果音/se814.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0165.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「しろっ！？　城ってあのお城？　本物？　すごーい、ほんとすごーい。憧れちゃうなあ、一度でいいから行ってみたい！」
[p]
[voice storage="data1/ボイス/v_ufj0125.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「湊は清々しいほどに私を気持ち良くしてくださいますわね。ええもちろん、事前に連絡をいただければ、休館日にして一日自由に見学させてさしあげますわ。今は美術館として開放していますの、オホホホ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_04.png"]
[voice storage="data1/ボイス/v_ufj0126.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……まあ、場所が本国ではなくフランス領ですから、ルナには愛国心がないなどと嫌味を言われましたのよ。あの女の前で、この話はしないようにしているのですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_06.png"]
[voice storage="data1/ボイス/v_min0166.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「フランスもスイスも同じくらい憧れるよ？　それにフランスと言えばパリ。パリなんて服飾業界を目指す私たちからすれば、聖地の一つみたいなものだと思うよ？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data1/ボイス/v_ufj0127.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「オホホホ、私もパリはファッションの中心地だと考えていますわ。まあ、我が家のお城はパリから自動車で５時間程度の場所にありますの。フランスの中でも、田舎であることは否定できませんわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
[voice storage="data1/ボイス/v_ufj0128.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だからと言って、あの女に田舎の城呼ばわりされる筋合いはありませんわ。全く、思い出すだけで腹立たしいですわ。ルナの使用人に八つ当たりでもしようかしら」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_05.png"]
み、三つ目の植木鉢に早く取りかからないと。他のことを気にしてる余裕はないよーっと。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz0068.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ルナも素直ではありませんね。私の前では、ユーシェの実家のお屋敷も、調度品も、全て誉めていたのに」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_min0167.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えー……あれ？　瑞穂さんの前でしか言わないってことは、それもしかして、ルナは本人に言って欲しくないんじゃない？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_03.png"]
[voice storage="data1/ボイス/v_ufj0129.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、あらそうでしたの？　それならそうとルナも素直に言ってくれれば、この屋敷に似合う調度品も贈ってあげますのに」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_07.png"]
[voice storage="data1/ボイス/v_min0168.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「このお屋敷を買ったのは四年ほど前だっけ？　こんなお屋敷選んだのも、ユーシェの家に憧れたからだったりして」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_02.png"]
[voice storage="data1/ボイス/v_ufj0130.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、それは……ありませんわね。ここは元々桜小路家の別荘ですから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_03.png"]
[voice storage="data1/ボイス/v_min0169.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「へ？　ここ、ルナが買ったんじゃないの？　私、そう聞いてたけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_07.png"]
[voice storage="data1/ボイス/v_ufj0131.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええと、ルナの実家が手放したくないと考えつつも売却に出そうとしていたものを、ルナの私財で桜小路家から買ったと申しますか……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_08.png"]
[voice storage="data1/ボイス/v_min0170.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え？　じゃあ親孝行のためだけに、こんな豪邸買ったの？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_07.png"]
[voice storage="data1/ボイス/v_ufj0132.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ま、まあそれは、本人から聞いてくださらない？　ただ、ルナが本当のことを話すかわかりませんけど……先ほどの、私の実家を田舎扱いしたことといい、本当にあの子は素直じゃありませんわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_09.png"]
ユルシュール様は少し強引に、話題を自分の実家のものへ戻した。なんだろう、この屋敷をルナ様が購入した辺りの話は気になるな。でも僕は植木鉢を運んでいて質問ができないので、結局、話の流れは変わってしまった。
[p]
[voice storage="data1/ボイス/v_ufj0133.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「誉める時は誉めてくれれば良いのに、あの女のツンデレぶりには、こっちが恥ずかしい思いをいたしますわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_06.png"]
[voice storage="data1/ボイス/v_min0171.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ツンデレってなに？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_02.png"]
[voice storage="data1/ボイス/v_ufj0134.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、あら、一般的な言葉ではありませんの？　この言葉は確か……瑞穂から教えられた覚えがありますわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_07.png"]
[voice storage="data1/ボイス/v_miz0069.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「本当は好きなことでも、意地を張って素直に認めようとしない感情のことですね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_min0172.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうなんだ？　知らなかった、今度使ってみるよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data1/ボイス/v_miz0070.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、ええと……あまり一般的ではなかったというか、テレビの番組や楽曲のタイトルで限定的に使われる言葉と申しますか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_03.png"]
[cm]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data1/ボイス/v_min0173.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ああ、そうだ！　言われて思いだしたよ、ＫＹＴ４８の曲であったね。『ツンデレなチュニック』だっけ？」
[p]
[voice storage="data1/ボイス/v_miz0071a.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「アルバム曲なのによく御存知ですね。タイアップ等もないし、テレビでもほとんど使われたことがなく残念です……せっかく『南部いくら』のソロパートがある珍しい曲なのに」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_04.png"]
[voice storage="data1/ボイス/v_min0174.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「へー、詳しいんだ？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data1/ボイス/v_miz0072.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ、いえ……お友達から聞いた話を、たまたま覚えていただけです。あの、偶然です」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_03.png"]
[voice storage="data1/ボイス/v_min0175.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふうん？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_01.png"]
瑞穂様が口ごもってしまい、三人のお嬢様方の会話は一時中断した。ユルシュール様も紅茶を片手に何か考えてる。湊は新しい話題を考えてる感じだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_02.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_02.png"]
僕はと言えば、ちょうど植木鉢を運び終えたところだった。
[p]
[voice storage="data11/ボイス/v_asa0347.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「皆様は自然とお集まりになられたのですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
新しい会話の出だしが欲しいみたいだし、ちょっと輪の中へ加わってみよう。と思ったら、三人とも嬉しそうな表情を向けてくれた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data1/ボイス/v_min0176.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んー、最初は私が『あした入学式だよ。緊張するから落ち着かない』って七愛に話したら、二人で気晴らしに桜でもどうですかって言われて、ここから眺めてたんだけど」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data1/ボイス/v_miz0073.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そこへ私が通りがかって『観桜も良いですね』と話しかけたんです」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_ufj0135.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私は優雅に紅茶を飲もうとお庭へ来たのですけど、お二人が居らしたから、せっかくなのでお茶会を開きましょうと提案したのですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[voice storage="data1/ボイス/v_nan0027.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「小倉朝日は要らなかったのに……どうして来たのか……大人しく仕事だけをしていればいいのに……」
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_min0177.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「な、七愛？　もしかして朝日にまた酷いこと言ってない？　駄目だよ？　メ！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_05.png"]
[layopt layer=4 page=fore visible=false]
相変わらず僕は名波さんに嫌われてるみたいだ。そして湊には聞こえないよう、上手く音量を調節してるのも相変わらずだ。でもここで引きさがったら、それこそ名波さんが僕に酷いことを言った証明になるし、そうなれば湊に怒られるはずだ。なんとかして話題を繋ごう。
[p]
[voice storage="data11/ボイス/v_asa0348.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊様が緊張されているのは、明日の入学式のことを考えて、でしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_min0178.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ん？　うん、そうだね、私は今まで普通の学校にしか通ってなかったから。瑞穂やユーシェたちの入る特別クラスなんて初めてだし……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data1/ボイス/v_min0179.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふ、二人はどうかな？　緊張してる？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_02.png"]
[voice storage="data1/ボイス/v_ufj0136.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いいえ、全く」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_02.png"]
その否定が虚勢ではないと示すように、ユルシュール様は手にしたカップを静かに口元へ付けた。
[p]
[voice storage="data1/ボイス/v_ufj0137.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私はデザイナーの本場、欧州で学んできた自負がありますの。その学校には、本国では王位継承権を持つ王侯貴族の留学生もいましたが、そのレベルの女性たちにも臆せず、対等に渡りあってきたつもりですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[voice storage="data1/ボイス/v_ufj0138.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「お二人には申し訳ないのですけど、たとえ由緒ある家柄の方と聞いても、東洋の島国から外へ出たことのないお嬢様方のお相手をするのに、緊張を覚える道理がございませんな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_04.png"]
[voice storage="data1/ボイス/v_sbj0013.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お嬢様『ございませんわ』でございますわ。語尾が男らしくなってるわよん」
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_min0180.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はー……すごー、堂々としてる……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_07.png"]
湊はキラキラした目でユルシュール様のことを見つめていた。その輝きを浴びせられた側は、気持ち良さそうに鼻を高くしていた。
[p]
[voice storage="data1/ボイス/v_miz0074.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私も胸が昂ぶってはいるのですけど、これは緊張と言うよりも、新しい環境に期待していると言った方が良いのでしょうね。とても楽しみです」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_2_00.png"]
[cm]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data1/ボイス/v_min0181.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「す、すごいねー！　二人ともすごいねー！　いいな、いいなー！」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
羨ましがることなのかな？　湊は子どもみたいに純粋な目を二人に向けている。
[p]
[voice storage="data1/ボイス/v_min0182.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「てことは緊張してるのは私だけなのかな？　サーシャさんや北斗さんも緊張してないですよね？　七愛も？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_03.png"]
三人三様に頷く付き人たち。湊の目は彼女たちを撫でつつ、最後は僕の正面でぴたりと止まった。
[p]
[voice storage="data1/ボイス/v_min0183.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日は？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_01.png"]
[voice storage="data11/ボイス/v_asa0349.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「多少の緊張はあります。講師も、元々の上司にあたる八千代さんですし」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
嘘だ。超緊張してる。女子校へ通うのは人生で初めてだから。
[p]
[cm]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"]
[voice storage="data1/ボイス/v_min0184.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、そっか！　良かったあ、私以外に緊張してる人がいて！」
[p]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_2_04.png"]
湊は走り寄ってきて僕の手を握ってくれた。でも名波さんの視線が鋭くなったから、できれば彼女の見てる場所でのスキンシップは避けたい……。
[p]
[voice storage="data1/ボイス/v_min0185.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「仲間が居て良かったあ。自分だけじゃないと思ったら、少しだけ気が楽になったよ。そうだ、ルナはどうかな？　緊張してないかな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_04.png"]
[voice storage="data1/ボイス/v_ufj0139.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ぷふっ。ルナが緊張？　彼女から一番縁遠い感情ですわよ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_09.png"]
[voice storage="data1/ボイス/v_min0186.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、そんなことないと思うよ？　ルナだって服飾の学校へ通うのは初めてだって言ってたし、きっと少しは緊張してるよ。瑞穂さんはどう思う？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_03.png"]
[voice storage="data1/ボイス/v_miz0075.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「どうでしょう……ただ昨日、アトリエから出てきた時に偶然鉢合わせたのですが、毎日のデザイン画は欠かしていないようですね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_01.png"]
[voice storage="data1/ボイス/v_min0187.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「毎日……え、それって普通？　私、出かけた日なんか、一枚も描かずに寝ちゃうこともあるけどなー……なんて。疲れてるときとか、どうしても出来ない日とかあったりしない？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_03.png"]
[voice storage="data1/ボイス/v_ufj0140.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「プロのスポーツ選手なら、オフの日でも多かれ少なかれトレーニングをしますわよね？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_08.png"]
[voice storage="data1/ボイス/v_min0188.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あー！　私も前の学校の最後のマラソン大会は、思い出作ろうと思って一ヵ月間、毎日１５ｋｍ走りこみしてた！」
[p]
[voice storage="data1/ボイス/v_ufj0141.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ま、まあ、それとプロのたとえを同じにするのもどうかと思いますけど、モチベーションが高いという意味ではそれでもいいですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_06.png"]
[voice storage="data1/ボイス/v_ufj0142.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナは目標を遥か先に持ち、そこへ辿りつくまでのモチベーションを保ちつづけられる子なんですの。あの子の意識の高さは、まさにプロのそれですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[voice storage="data11/ボイス/v_asa0350.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それにしても毎日欠かさずというのはすごいですね……私も、その、家事が忙しくて時間が作れない日もあるので、まるで描けない日がどうしても出てきてしまって……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[voice storage="data1/ボイス/v_miz0076.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「昨日会ったときは５０枚描いたと言っていました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_01.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_2_05.png"]
[playse storage="data5/効果音/se814.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0189.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「５０！　それって普通なの！？　私は頑張って一日に５枚とかが限界だけど、私がヘンなの？　駄目な子なの？」
[p]
[voice storage="data11/ボイス/v_asa0351.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いえ……５０枚は普通ではないと思います。毎日その数は無理ですし、特に多く仕上げた一日なのだと思います」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
湊みたいに声は出さなかったけど、こっちもそうとう驚いた。僕はこの一ヵ月で２０枚も仕上げていないのに……家事があったから、仕方ないのかもしれないけど。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
……いや、家事を言い訳にするのはよくない。時間は自分で作るものだ。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0190.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「というかそんなに描いてどうするの？　練習用？　コンテストとかの応募用？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_2_03.png"]
[voice storage="data11/ボイス/v_asa0352.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「全て応募用に本気で描いているものだと思います。一枚に全力を込めれば良いものができるとも限らないので、色々なアイデアを出して、その中から良いものを選んで……という気持ちで私も描いていました」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[voice storage="data1/ボイス/v_min0191.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やー……私、今月は引っ越しがあるから、あんまりデザイン画、描いてなかったよ。ルナが特別で良かったあ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_03.png"]
[voice storage="data1/ボイス/v_ufj0143.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「枚数だけで良ければ、私もその程度は余裕ですわよ？　ただ朝日は『色々なアイデアを出して』と言っていましたけど、下手な鉄砲を打てばいいというものでもありませんわ。数と質のバランスが大切なのですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[voice storage="data1/ボイス/v_ufj0144.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それでも才能の無い人は、こつこつと地味な努力を重ねるしかありませんわね。お茶の時間すら取らずに大変なことですわ、オーッホッホッホ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
ユルシュール様は笑っているけど、僕は不器用な愛想笑いを浮かべることしかできなかった。ルナ様は凄いな……自信の塊みたいな人なのに、才能で劣る僕よりも努力を欠かさない。彼女の側にいるのだから、こっちだって頑張らなくちゃ。
[p]
[voice storage="data1/ボイス/v_min0192.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「う、ううー。私、大丈夫かなあ。授業に付いていけるかな。なんだか不安が増してきた」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_06.png"]
[voice storage="data1/ボイス/v_nan0028.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「大丈夫です湊お嬢様……七愛が付いています。七愛は、懐コミ前日に白紙の状態から４０Ｐのコピー本を間に合わせました……その時の苦労を考えれば、一日に１０枚のデザイン画なんて比べ物になりません……」
[p]
[layopt layer=4 page=fore visible=false]
漫画を描いたことがないからわからないけど、そういうものなのかな……。
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_min0193.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ありがとう七愛。でもまだ不安だな。あまりに付いていけなくて、みんなに迷惑掛けたくないし……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_1_03.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_04.png"]
[voice storage="data1/ボイス/v_min0194.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、そうだ！　それならルナにコツとか教えてもらえばいいんじゃないかな！　友達なんだし！」
[p]
[voice storage="data1/ボイス/v_ufj0145.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それは……無理だと思いますわよ。あの子ほど、人にものを教えるのが下手そうな人も中々いないですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_06.png"]
素で湊を心配してることが伝わってくる、嫌味っ気の全くない本気トーンの声だった。ユルシュール様はお優しいのですね。しかも言ってることは尤もだと思う。できる人はできない人の気持ちがわからないと言うけど、ルナ様は明らかに天才肌で、自分の言葉が理解できない他人を理解できるタイプじゃない。
[p]
[voice storage="data1/ボイス/v_min0195.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んーでも、話を聞くだけでも違うと思うんだ。そだ！　ルナが退屈してるかもしれないし、お茶会へ呼んであげようよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_2_04.png"]
[voice storage="data1/ボイス/v_ufj0146.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナを？　瑞穂の話を聞くに、今もアトリエでデザイン画を描いているのではないかしら？　邪魔をしない方が良いと思いますわ。デザインに集中している時は、私も自分だけの世界へ入りこみたいものですから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
[voice storage="data11/ボイス/v_asa0353.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私もそう思います。以前、許可を得ずアトリエにいるルナ様へ声を掛け、こっ酷く叱られた記憶がございます」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[voice storage="data1/ボイス/v_min0196.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあ軽ーく声だけ掛けてくるよ。それで嫌だったら来ないだろうし。ちょうど休憩しようとしてた、って場合もあるわけじゃん？　ね？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_04.png"]
[cm]
[position layer=3 page=fore left=790 top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_04.png"]
[position layer=3 page=fore left=0 top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_2_0_04.png" opacity=$00]
[playse storage="data5/効果音/se112.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0077.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「いえ、そうではなく集中している意識を途切れさせることが……あ、行ってしまいました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_03.png"]
[voice storage="data1/ボイス/v_ufj0147.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「心配ですわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
[layopt layer=3 page=fore visible=false]
[voice storage="data11/ボイス/v_asa0354.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そうですね。私、湊様のフォローができるように、後を追いかけてきます」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_5_0_04.png"]
[stopse channel="1"]
ここで本来なら付いてきそうな名波さんは、口端をにやりと歪めながら僕を見つめていた。ど、どうして僕と湊を二人きりにして許しているんだろう。
[p]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[stopbgm]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C04_01B.ks" target="*MAIN"]
