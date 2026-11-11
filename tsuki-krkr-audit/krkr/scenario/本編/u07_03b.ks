; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"敗者の美学\"|\"７月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U08_01A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
ああ……。自己嫌悪。その自己嫌悪にも自己嫌悪。現在、精神的に負のスパイラル真っ最中。どうしてあの時、決まったことを覆すような発言を……や、それは間違ってないから、考えが何周もしてるんだ。ユルシュール様の──いや、僕たちの──デザイン画が、ルナ様のものより優れていると本気で思ったのなら、それを口にして悪いことはないはずだ。だけど正直な気持ちなら何でも口にしていいのかと言えば、世の中はそれほど真っ平にできているわけじゃない。感情とタイミングが複雑な起伏を作り、削れて、盛りあがって、複雑な地形ができあがる。今回の僕はユルシュール様のボコボコの岩礁みたいになった心情の海へ、全速力で猛突進したようなもので……見事なまでに座礁した。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
教室での多数決の後、ルナ様ならすぐにでも作業を始めたいと思っているはずなのに、湊がほぼ徹夜で作業していたのもあって、今日は休養日になった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30c.png"]
その後の昼食にはユルシュール様も参加した。本当は傷付いているはずなのに、微笑みさえ浮かべて気丈さを見せる彼女を見ているのは心が痛んだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_1_0_09.png" opacity=$80]
だけど普段より言葉数が少ないのは明らかで、さらに僕とはほとんど目を合わせることはなかった。たまに視線がぶつかっても、すぐに逸らされた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_1_1_06.png"]
もうすぐ夕食。このままだと、話もしないままもう一度顔を合わせることになる。そこでまた胸に靄のかかったような思いをするくらいなら、直接会って話した方がすっきりするはずだ。
[p]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se234.ogg" channel="1"]
よし行こう。もしかしたら会ってもらえないかもしれないけど、部屋の中にいて一人で悩んでるよりマシだ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg03c.png"]
だけどその前に、どうしても話を聞いておきたい相手がいた。目的の場所へ辿りつく前に、ユルシュール様と鉢合わせしなければいいのだけど……と思いつつ階段を上がる。
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png" opacity=$FF]
[voice storage="data1/ボイス/v_sbj3115.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「[ruby text="おや"]美[/ruby]」
[p]
[voice storage="data11/ボイス/v_asa3704.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、サーシャさん？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
彼が主人と一緒でないことに、僕は安堵する。その指先でくるくる踊る銀色の鍵。愛車・トレ美ああ～ん号のイグニッション・キーだ。
[p]
[playse storage="data5/効果音/se503.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3705.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お出かけですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_sbj3116.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「うん。買い物へ行こうと思ってね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa3706.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「今からですか？　もうすぐ夕食ですし、言いつけてくだされば、僕か当家の使用人が――」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_sbj3117.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ノン」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_05.png"]
まだ言い終えてない内に、サーシャさんの指が僕の言葉を遮った。クルマの鍵ごと、人差し指が揺れる。
[p]
[playse storage="data5/効果音/se503.ogg" channel="1"]
[voice storage="data1/ボイス/v_sbj3118.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「他の人にはわからないものなんだ。僕じゃないとね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa3707.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですか？　でも、目的のお店とお品を教えていただければ……」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_sbj3119.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ノン。お嬢様が故郷で好きだった味に、一番近いお菓子を選んであげたいんだ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_04.png"]
[voice storage="data11/ボイス/v_asa3708.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　お菓子ですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_sbj3120.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「そう、スイスのお菓子。早くしないと夕食が始まっちゃうから、急いで行ってくるよ。[ruby text="サリュ"]またね[/ruby]」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[layopt layer=1 page=fore visible=false]
あ……もしかして、ユルシュール様を慰めるために？きっと、言葉は尽くしたのかもしれない。そして慰めの次は彼女を喜ばせるために、言葉とは別のものを探しに行ったんだ。彼女の好きなお菓子は、この屋敷ではサーシャさんしかわからない。たとえばルナ様が落ちこんでいたとして、彼女の好みをそこまで把握してない僕には真似できない行動だ。付き添ってきた期間の長さは、何物にも代えがたい武器だ。羨ましい。ただ、羨んでいても何も起こらない。僕は僕の考えた今すべきことを為すために、二階の北側奥の部屋へ向かった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg09c.png"]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]
[voice storage="data1/ボイス/v_min3379.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ルナの衣装を選んだ理由？」
[p]
[voice storage="data11/ボイス/v_asa3709.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
最初に訪れたのは湊の部屋。どうしても聞いておきたかった。
[p]
[voice storage="data11/ボイス/v_asa3710.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その、正直、二人のデザインにそれほど差があったとは思えなくて。湊がどうしてルナ様の方が良いと思ったか、その理由だけでも知りたい」
[p]
[faceimg file="朝日/ASA_F_5_0_11"]
[voice storage="data11/ボイス/v_asa3711.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「自分でもしつこいとはわかってるんだけど、ルナ様の衣装製作に、何の迷いもなく没頭するために」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min3380.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「よっぽどユーシェの衣装が気に入ったんだね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_01.png"]
[voice storage="data11/ボイス/v_asa3712.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん、まあ……ああまで一つに票が集中しちゃうと、僕の美的感覚はおかしいのかなーとか不安になって」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
僕自身が関わっていたから、とは言わないでおいた。湊はふうんと呟いてから、デザイン画を見たときの気持ちを振りかえった。
[p]
[voice storage="data1/ボイス/v_min3381.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うーん、私は一番素人だから、衣装にしたときおもしろそうとか、技術がどの程度いるかとか、その手のことはわからなかったんだけどさ。たはは」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
となると直感かな……それはもう個人の好みだから、偶然としか言いようがない。
[p]
[voice storage="data1/ボイス/v_min3382.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んー、なんか私がこんなこと偉そうに言うのもなんなんだけどさ。いつものユーシェより、ルナっぽいデザインに見えた気がした」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[voice storage="data11/ボイス/v_asa3713.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_min3383.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんだろ、少し意識したのかな？　全然そんなことないのかもしれないけど、私はそう感じちゃったんだよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_02.png"]
[voice storage="data1/ボイス/v_min3384.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちょっと普段のユーシェっぽくないなー……って。素敵なデザインだなと思った。でも純正ユーシェじゃない気がした。ほんと、ちょっとだけだったけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_07.png"]
あ……それは気付かなかった。だけどユルシュール様が誰よりも実力を認めているのは、ライバルとして見なしているルナ様のはずだ。影響を受けているなら、今で言えば僕もそうだ。二人で無意識の内に、ルナ様のデザインに寄せてしまっていたんだろうか。だとすれば、僕にも責任はある。少し安心した。それなら、きちんと謝る理由がある。ユルシュール様に対して、訳もなくただ頭を下げることにはならない。湊の選んだ理由を聞きにきてよかった。
[p]
[voice storage="data1/ボイス/v_min3385.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、ゆうちょだから話したけど、こんなこと絶対他の人に言わないでね？　ルナかユーシェに言おうものなら、久方ぶりのローリング・クレイドルするよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_08.png"]
幼い頃に自分の部屋の絨毯で苦しんだ思い出が蘇った。
[p]
[voice storage="data11/ボイス/v_asa3714.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん。絶対言わない。というかプロレス技はもう永久封印しようよ」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_min3386.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わかってるよ。わかってはいるんだけど、時々体が無性に技を掛けたがってる時があって。ゆうちょは？　私とプロレスしたくなる時ない？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[voice storage="data11/ボイス/v_asa3715.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ない。絶対。ダメ。絶対」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se111.ogg" channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
これ以上いると体が危ない。時間もないし、次の人の部屋へ向かうことにした。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg11c.png"]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_07.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3336.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ルナの衣装を選んだ理由？」
[p]
[voice storage="data11/ボイス/v_asa3716.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。他言いたしませんので、理由を聞かせていただけないかと思いまして」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
次に訪れたのは瑞穂様の部屋。彼女の側には北斗さんがいた。それにしても瑞穂様の部屋は来るたびに和式に改造されていくなあ……僕の一存で許可しちゃったけど、本当にいいのかな。
[p]
[voice storage="data1/ボイス/v_miz3337.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「票を入れたときにも言ったけど、個人的な好みじゃ駄目？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa3717.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは色使いやディテールの面でしょうか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_miz3338.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん、そうだと思う。感覚的な部分だから、言葉で表すのは難しいけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_02.png"]
今度こそユルシュール様の実力とは別の問題かな。それなら、ただ運が悪かったと言える。そう思った時に、北斗さんが「私の所感ですが」と言葉を挟んできた。
[p]
[voice storage="data1/ボイス/v_hok3053.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「今回ユルシュール様がテーマにされたものは故郷のジュネーヴでした。お嬢様も旅行された経験があり、掛け値なしに素晴らしい街だと仰られていましたが」
[p]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
ユルシュール様のテーマを否定しないよう、北斗さんは前置きをしつつ。
[p]
[voice storage="data1/ボイス/v_hok3054.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「和の文化をこよなく愛する瑞穂お嬢様の好みを考えれば、マイナスとまでは申しませんが、同程度に良いと感じたデザインのどちらかを選ぶことになった場合は、不利に働くことになるかと思われます」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
それがどこまで瑞穂様の感覚を捉えているかはわからないけれど、いかにも説得力のある指摘をした。
[p]
[voice storage="data1/ボイス/v_hok3055.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「もし、どうしてもそのテーマで勝負をするのであれば、この国で発表する場合に多かれ少なかれ関わってくる問題かと」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data1/ボイス/v_hok3056.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「実際の衣装にしたときは、スイスをまったく知らない相手にすら、かの国の景色を連想させるほどのアイデアが必要になってくるものと思います」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
これも説得力がある……僕もユルシュール様と同じく育ちが海外だから、国民性という課題にはまるで無頓着だった。
[p]
[voice storage="data11/ボイス/v_asa3718.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私もマンチェスターの生まれで、海外で暮らした経験が多く……想像が及びませんでした」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_hok3057.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「申し訳ありません。我が国は海外の皆様から驚かれるほど、未だに鎖国時代の気質が抜けていないのです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data1/ボイス/v_miz3339.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私の親戚には、未だに横文字すら使わない人もいるくらいだから。ユーシェには悪いことをしたのかも」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_01.png"]
[voice storage="data11/ボイス/v_asa3719.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いえ、そんなことは。全てを踏まえた上で、多数決という形なのですから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_01.png"]
[faceimg file="朝日/ASA_F_5_0_05"]
瑞穂様は少しほっとした顔をした。自ら力不足と認めていた湊と違い、選ばれなかったのは瑞穂様も同じ。ユルシュール様の悔しさは想像できるはずだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_1_00.png"]
[voice storage="data1/ボイス/v_miz3340.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でも北斗は割と開放的かも。海外で暮らしていた経験があるから？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_01.png"]
[voice storage="data1/ボイス/v_hok3058.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「大地の民は全てが平等で差別はありません。ポゥ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
瑞穂様と北斗さんからも貴重な意見が聞けた。感謝しないといけない。よし。これで気になっていたことは解決した。ユルシュール様の部屋へ行こう。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
瑞穂様の部屋とユルシュール様の部屋は、お互いの使用人の部屋を挟んで並んでいる。いま訪ねて部屋を出て、数歩も進めば目的地の前に着いた。会うのを拒否された場合はどうしよう。そんな想像が頭に浮かぶと、ノックをする手に躊躇いが生じる。だけど夕食までそれほど時間があるわけじゃないし、今ここで声を掛けないと、食事中が気まずくなる。今後のためにもいくぞ――あ、あれ？いざノブを掴もうと手を伸ばしたら、ドアが少し開いていることに気が付いた。その上、隙間から僅かに声が聞こえる。誰かが部屋にいるわけでもなく、電話というわけでもない――というよりも、そもそも会話をしていない。
[p]
[voice storage="data1/ボイス/v_ufj3620.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「………………」
[p]
[stopbgm]
ユルシュール様は、ドアが開いていることに気付かないまま、声を漏らしてしまっている？ドアを閉じれば、誰かがいたと気付くだろう。その相手がわからないままだと、夕食に来られないかもしれない。何事もなければ、ノックの後で返事を待たずにドアを開けたことにすればいい。それなら僕が非礼を謝れば済む。だけどもし、僕が考えている通りだったなら……どうしよう。サーシャさんを呼びたいところだけど、彼はいま出かけてしまっている。部屋の中を覗くという行為に抵抗はあったけど、このままでは他の誰かに聞かれてしまうかもしれない。そっと隙間に目を当ててみた。電気は点けてないみたいだ。暗くて、目をこらさなければよく見えない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=0 page=back storage="data2/画像/ev/ufj05a.png"]
あ……。
[p]
[playbgm storage="data1/音楽/bgm31.ogg"]
[voice storage="data1/ボイス/v_ufj3621.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ううっ、うっく……くっ、ううっ……」ユルシュール様は、ベッドに載せた肘の上へ顔を被せて泣いていた。いや、泣いている……んだと思う。もし声が外へ漏れたらと、必死に堪えようとしている。だけど彼女の意思とは裏腹に、人間のすすり泣く声は、どんなに我慢しても想像以上に大きい。さらに、きっと彼女の想定外だろうことに、ドアが閉まりきっていなかった。だから僕が気付いたんだ。そして彼女は、まだこちらの気配を露程も感じとっていない。
[p]
[voice storage="data1/ボイス/v_ufj3622.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うぐっ……くっ、んううっ……！」その証拠に、大きな波が来たのか、袖を噛むように声を殺しながら顔をより深く埋めた。あの高貴で品性を重んじるスイスの貴族が、僕の前で鼻を啜っている。これ以上、自分の存在を隠して見ているわけにはいかない。それに、廊下を誰が通らないとも限らない。叱られるのを覚悟して、彼女の部屋へ足を踏みいれた。その時点でも、まだ人が入ってきたことに気付いていないようだった。
[p]
[playse storage="data5/効果音/se235.ogg" channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/ev/ufj05b.png"]
だけどドアを閉め、鍵をかける音で、ようやく人の気配を感じとった。その蒼い瞳がひときわ大きく見開かれる。
[p]
[voice storage="data1/ボイス/v_ufj3623.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「[ruby text="ＭｏｎＤｉｅｕ"]神さま…[/ruby]…」他領に入りては他領に従うが貴族、という誇り高きジャンメール伯の教えを遵守するユルシュール様が、いまこの遥か異邦にあって人知れず故郷の言葉を漏らした。神よ──天に乞うほど彼女は[ruby text="おのの"]慄[/ruby]いていた。泣き顔をひとに見られてしまったことを。僕は一瞬、我を忘れた。蒼い目をみはった彼女の[ruby text="いとけな"]稚[/ruby]い表情、そしてその輪郭をなぞる涙の輝きが、あまりに神々しく、美しかったから。しかし、僕が呆けたのは一瞬だった。細かく震える唇は、恐慌の前兆。まずい。闇の中、速やかに彼女のもとへ滑りこむ。
[p]
[voice storage="data1/ボイス/v_ufj3624.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ひっ」
[p]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30c.png"]
[voice storage="data1/ボイス/v_ufj3625.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「ぃいいやああっ――むぐっ！？」
[p]
[fx kind="effect" file="effect/effect01" motion="振動" shake="1" shake="1"]
[image layer=0 page=back storage="data2/画像/bg/bg10d.png"]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_15.png"]
ユルシュール様が雷よりも大きな悲鳴をあげそうになった瞬間、僕は彼女の口を両手で押さえていた。
[p]
[voice storage="data1/ボイス/v_ufj3626.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「むっ、むぐっ、むぐぐっ……！」
[p]
[voice storage="data11/ボイス/v_asa3720.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません。ですが大声を出しては人が来てしまいます、事情はこれから説明いたしますので、どうかお静かに」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
僕は咄嗟に錆びついた記憶を掘りおこし、彼女の故郷の公用語であるフランス語で囁いた。
[p]
[voice storage="data1/ボイス/v_ufj3627.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「むっ、むぐ……んぐ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_13.png"]
ユルシュール様は納得してくれたみたいだ。手をゆっくりと離し、彼女の体を自由にする。さぞかし怒っているだろう……と思いきや。ユルシュール様はその場にぺたんと座りこみ、目蓋を伏せがちにした表情で俯くだけだった。
[p]
[voice storage="data11/ボイス/v_asa3721.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3628.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「怒っては……いませんわ。なぜ、朝日がここに……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_06.png"]
返ってきたのは日本語だった。誇り高きジャンメールの教え。しかし、声にも体にもまるで力がない。普段の騒々しさが嘘のように、いま目の前の彼女はか弱かった。元気付けてあげたい……でも今はまず、自分の不誠実な行動の弁解をしないと。
[p]
[voice storage="data11/ボイス/v_asa3722.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません。僕がここにいる理由を聞いても許せないようなら、いくらでもお叱りください。先ほどユルシュール様の部屋を訪ねようとしたら、ドアが開いていて、部屋の中から声が聞こえたもので……」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3629.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ……私、そんな迂闊なことを？　他の誰かに聞かれていたら、自殺ものですわね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_16.png"]
[voice storage="data11/ボイス/v_asa3723.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんな、自殺なんて恐ろしいことを言わないでください」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
肩へ手を当て、気力を注入するかのように彼女の体を揺する。さすがに大げさな冗談だったのか、彼女も自嘲した笑みを浮かべて、ごめんなさいと謝った。……だけど謝りつつ、彼女の大切な言葉は聞きのがさなかった。ユルシュール様は「他の誰かに聞かれていたら」と言ってくれたけど、それは僕になら聞かれてもいいとも捉えられる。
[p]
[voice storage="data11/ボイス/v_asa3724.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様、どうして泣いていたのですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_06.png"]
[voice storage="data11/ボイス/v_asa3725.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もし僕で良ければ打ち明けてください。地面に穴を掘って叫ぶよりは、お力になれると思います」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3630.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「王様の耳はロバの耳ですの？　地面に穴なんて掘るわけにはいきませんの。だってあの物語の最後は王様に……いえ、この屋敷で言えば、お姫様に全てを聞かれてしまいますわよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_1_06.png"]
[voice storage="data1/ボイス/v_ufj3631.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「泣いている理由なんて、この姿を見られた朝日以外の人には話せませんわ。朝日は……ええ、朝日だけは、最後まで協力してくれたから、求められれば話しますけど……」
[p]
[voice storage="data11/ボイス/v_asa3726.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「聞きます。いえ、聞かせてください。きっと、ユルシュール様と同じ悔しさを味わえるのは、僕だけですから」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
一週間、僕たちはデザイン画を見せあって意見も言いあった。だから今回のことに関しては、彼女の気持ちを僅かでも理解できるのは僕しかいないという自負がある。先ほど肩へ触れた手に力を込めると、ユルシュール様の体が密着した。今の彼女には、このくらいの強い支えが必要だ。
[p]
[voice storage="data1/ボイス/v_ufj3632.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_06.png"]
[voice storage="data1/ボイス/v_ufj3633.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そう、朝日だけ……私も、貴方だけが理解できると思いますわ。その貴方が聞かせてくれと言ってくれるのなら、話したいと思っていますの……誰かに、聞いてほしいと思っていたんですの」
[p]
[voice storage="data1/ボイス/v_ufj3634.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私は今日の多数決で……湊と、瑞穂がルナの衣装に票を入れた瞬間、平静を装って、自分を保とうとしましたけど、本音では」ユルシュール様が僕の手に触れる。今度はこちらが支える形ではなく、彼女の方が僕を引きよせた。
[p]
[voice storage="data1/ボイス/v_ufj3635.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「本音では……私たちの作品が選ばれなくて、心から悔しかったですわ」その言葉を口にするのも悔しかったのか、ユルシュール様は小さく震えはじめた。それと同時に、僕の胸の中へその顔を深く埋めた。
[p]
[voice storage="data1/ボイス/v_ufj3636.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「こんなに悔しかったのは初めてですわ。クワルツ賞の時よりも悔しかったですわよ。せっかく、朝日と二人で、本当に良いデザインができたと喜んでいたのに……」
[p]
[voice storage="data11/ボイス/v_asa3727.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。とても良いデザインでした」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3637.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「毎日、楽しかったのに……本当に、頑張りましたのに。朝日も、今回のものが選ばれれば、デザインを諦めないと言ってくれましたわよね。来年の、その先について話したことも、無駄になってしまいましたわ」
[p]
[voice storage="data1/ボイス/v_ufj3638.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「自分が滑稽で、とても惨めですわ。きっと選ばれると信じて疑わなかった自分が……情けないですわ」
[p]
[voice storage="data11/ボイス/v_asa3728.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことはありません。何も恥じることはない作品でした」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_ufj3639.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも、選ばれなければ意味がありませんわ。作品を世に出すことも、今以上の誰かに見てもらうこともできませんもの」一度選ばれなかったデザインを他のコンテストに回したりすることは、彼女のプライドが許さないんだろう。つまりあの作品は二度と陽の目を浴びることはない。
[p]
[voice storage="data1/ボイス/v_ufj3640.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だからこそ悔しいですわっ……共に努力した人と手を叩いて成功を喜んで、華やかな舞台へ上がることを一瞬でも夢見ることができたのに……！」感情が昂ったのか、再びユルシュール様の目に涙が溢れだしてきた。ユルシュール様は今とても弱っている。この人は弱くはないけど、決して強くもない、精神的には普通の女の子だ。強がることはできても、打たれることには慣れてない。完全に弱ってしまっている。ここに追い打ちを一撃でも加えれば、デザインの道を諦めてしまいかねない予感すらする。なんとか彼女を慰めてあげたい。その細い身体を抱きしめながら、どうすれば元気を取りもどせるか考えた。ユルシュール様は感情の揺れ幅が大きい人だ。今もこうして泣いているし、楽しいときは笑い、喜んだときは素直にはしゃぐ。喜怒哀楽の喜楽が駄目で、力に変えられる感情を起こさせるなら……。
[p]
[voice storage="data11/ボイス/v_asa3729.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕は、本当に良いデザインだと思いました」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_ufj3641.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はい。私もそう思いますわ。だからこそ、このまま世に出ず眠ってしまうことが悲しいのですわ」僕は今から確実に怒られることを言う。ごくんと喉が鳴るほど唾を呑みこんだ。
[p]
[voice storage="data11/ボイス/v_asa3730.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だから僕はユルシュール様のデザインに一票入れました。どうしてユルシュール様は票を入れてくれなかったんですか」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_ufj3642.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんッ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_07.png"]
逃げられたり、引っぱたかれたりしないよう、腕の中の体を拘束するみたいにがっしりと抱きしめる。ユルシュール様の目は驚いたように僕を見上げていた。
[p]
[voice storage="data11/ボイス/v_asa3731.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様は諦めないものと信じていました。だから僕たちのデザインへの票を入れて欲しかったのに」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_ufj3643.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なっ、なにを言っているんですの？」
[p]
[voice storage="data11/ボイス/v_asa3732.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「同じ投票をして他の人がルナ様の作品に何票入れても、僕は今でもユルシュール様のデザインに一票を入れます」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_ufj3644.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あなたはっ！」
[p]
[font size="29:29"]
[fx kind="effect" file="effect/effect01" motion="振動" value1="30" value2="30" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_15.png"]
至近距離からのユルシュール様の怒声。鼓膜が破れるかと思った。
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_ufj3645.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あなたは何を言っているんですの？　まだ私のことを馬鹿にしたいんですのっ！？」じたばたとユルシュール様が僕の腕の中でもがく。エネルギッシュなユルシュール様が復活した。
[p]
[font size="24:24"]
今はこれでいい。デザインを辞めるなんて言いだすよりよほどマシだ。これから、爆発したエネルギーを別の感情に転換させてあげればいい。
[p]
[voice storage="data11/ボイス/v_asa3733.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも僕は本当に良いデザインだと思うんです。たとえ一人でも票を入れたかったんです」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_ufj3646.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「しつこいですわ！　それに、往生際まで悪いですわ！　大体あの時だって、既に票決が決まって済んでいた話をぶり返して……！」
[p]
[voice storage="data1/ボイス/v_ufj3647.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私たちがルナのデザインに票を入れなければ、みんなが困るだけだと考えなかったんですの？　潔く負けを認めることは敗者の責務、プライドですわ！」力ではこちらに分があるといっても、怒ったユルシュール様はじたばたとがむしゃらに暴れつづける。疲れを知らないかのように、動かない腕に力を入れ、戒めから必死に逃れようとする。
[p]
[voice storage="data1/ボイス/v_ufj3648.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それにあんな状況では、まるで私のために票を入れたみたいで……あれでは、余計に惨めですわ！」
[p]
[voice storage="data11/ボイス/v_asa3734.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「思い入れがあったことは否めません。個人的な感情があったことも否めません」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_ufj3649.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「やっぱり……！」腕を解放させようと、ぐぐぐと限界まで力が入りはじめた。足もエビのように跳ねて、遠心力を使って僕の力を跳ねのけようとしてる。さすがに限界を感じた僕は、彼女を押さえつけて動きを封じるため、抱きしめたまま床の上へ押したおした。
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_17.png"]
[playse storage="data5/効果音/se018.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj3650.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「きゃっ！」
[p]
[voice storage="data11/ボイス/v_asa3735.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だけど僕も諦められないくらい好きだったんです」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
ほとんど鼻の頭はくっついていた。至近距離からの告白に、ユルシュール様は言葉をなくした。
[p]
[voice storage="data11/ボイス/v_asa3736.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕はあのデザインについて、充分なプレゼンテーションを受けています」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_ufj3651.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え？　あ……あ、ああ、好きって、デザインのことですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_06.png"]
[voice storage="data11/ボイス/v_asa3737.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕は間近でよく見ていたし、ユルシュール様がどういう気持ちで、どのようなテーマを込めていたか知っているから、作品を他のみんなより理解できていたんです」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data11/ボイス/v_asa3738.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それなら票を入れてしまうのも、仕方ありません。だってどこが優れていて、衣装にしたときにどうすればより輝くか、僕は知っているんですから」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_ufj3652.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも……そんな、個人的感情で」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_05.png"]
[voice storage="data11/ボイス/v_asa3739.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂様は、和の文化をこよなく愛する人です。だから今回のテーマは、彼女が感応し辛いものだったのではないかと北斗さんが分析していました」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3653.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_07.png"]
[voice storage="data11/ボイス/v_asa3740.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕はマンチェスターの生まれで、海外を転々として暮らしていました。欧州に住んでいた時期もあります。だから気付けませんでした」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
僕が納得したのと同様、ユルシュール様にも思う部分があったみたいだ。その表情から怒気が抜けていく。
[p]
[voice storage="data11/ボイス/v_asa3741.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですから作品としては悪くなかったんです。後は、僕に思い入れがあったのと同様、投票した人が受けた個人的な感覚の差だけで」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
そしてごめんなさい湊。今から黙ってろと言われたことを話そうと思う。あとでプロレス技受けるから。
[p]
[voice storage="data11/ボイス/v_asa3742.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊には、今回のユルシュール様のデザインは、ルナ様の影響が僅かながら入っているように感じたと言われました」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data11/ボイス/v_asa3743.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「良い影響ならともかく、同じ土俵に上がっては、オリジナルであるルナ様に分があります。もしかすると僕が参加したことで悪い影響があったのかもしれません」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_ufj3654.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんなことありませんわ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_05.png"]
全力で否定された。だけど怒っているわけではなく、僕を否定しないための強く、優しい意思だ。
[p]
[voice storage="data1/ボイス/v_ufj3655.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日に手伝ってもらったことで、悪い影響が出たなんて考えもしませんわ。貴方がいなければ、私は行き詰った末のデザインしか生みだせなかったはずですわ」
[p]
[voice storage="data11/ボイス/v_asa3744.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます、お優しいユルシュール様」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_18.png"]
ユルシュール様の吐息がほうっと漏れた。密着している胸の辺りで、とくんと脈の鳴る音が聞こえた気がした。
[p]
[stopbgm]
[voice storage="data11/ボイス/v_asa3745.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本当は、僕もチームのためを考えるなら、ルナ様に投票するべきだと思いました。だけどその理性が働いても、僕たちのデザインに票を入れたかったんです」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_12.png"]
ユルシュール様は困ったように目を逸らした。子どものような、僅かに口を尖らせた顔をしている。でも最後には受けいれてくれたみたいで、今度は暴れるのではなく、僕の胸を手できゅっと握ってくれた。
[p]
[voice storage="data1/ボイス/v_ufj3656.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そこまで言われると……嬉しいですわ。私の作品を愛してもらえて、二人で描いた甲斐がありましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_19.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[voice storage="data1/ボイス/v_ufj3657.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その、さっきは選ばれなければ意味がないなどと言って、申し訳ありませんわ。ここまで愛してもらえたなら、あのデザイン画を描いた意味は充分にあったと思いますの」
[p]
[voice storage="data11/ボイス/v_asa3746.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。大切にファイリングしてください。元気が欲しいときに見せていただきたいです」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3658.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私も、弱りそうだったり、迷ったときに見れば、力が湧いてきそうな気がいたしますわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_18.png"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_08.png"]
ふふっと二人で微笑みあう。もう大丈夫そうだと思い、僕は彼女から体を離した。
[p]
[voice storage="data1/ボイス/v_ufj3659.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……もう少し、くっついていても良かったのですわよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_12.png"]
[voice storage="data11/ボイス/v_asa3747.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　あ、でも苦しくありませんでしたか？　というより申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3660.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「苦しくはありませんでした……あ、いえ、重かったですわ！　私に苦しい思いをさせた責任を取っていただきたいですわ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_05.png"]
[voice storage="data11/ボイス/v_asa3748.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……はい。叱られる覚悟はしていました。何なりと罰をお与えください」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
正座をしてユルシュール様と向かいあう。僕の真似をしたのか、彼女もしばらく正座のまま考えて、やがて呟くような声を出した。
[p]
[voice storage="data1/ボイス/v_ufj3661.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「これからも私に協力していただきたいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_12.png"]
[voice storage="data11/ボイス/v_asa3749.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「協力？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3662.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですわ。今まではショー用のデザインを描くためという目的がありましたけど……今後は良いデザインを生みだすために協力していただきたいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_10.png"]
[voice storage="data11/ボイス/v_asa3750.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは、呼ばれたときにユルシュール様のお部屋へ来れば良いのですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3663.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私が部屋にいるときはいつでもデザイン画を描いていますから、来たいときに来てくれれば良いですわ」
[p]
[voice storage="data11/ボイス/v_asa3751.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。承りました。今後ともよろしくお願いいたします、ユルシュール様。また毎日が楽しくなりそうで、嬉しいです」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3664.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「楽しまれては困りますわ。これは罰ですのよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_13.png"]
[voice storage="data11/ボイス/v_asa3752.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。誠心誠意を込めてお手伝いいたします」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3665.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「当然ですわ。それとあと一つ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_10.png"]
[voice storage="data11/ボイス/v_asa3753.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あと一つ？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
ユルシュール様に指でくいくいと引きよせられ、正座のままで姿勢でにじり寄った。今度はなんだろう？
[p]
[voice storage="data1/ボイス/v_ufj3666.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「やっぱり安心するから……もう少し触れていたいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_12.png"]
[voice storage="data11/ボイス/v_asa3754.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……は？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_ufj3667.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わ、私が人前で泣いたことなんて、本当に久しぶりなんですのよ。朝日にはそれを見せたのですわ。もっと感激していただきたいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_15.png"]
[voice storage="data1/ボイス/v_ufj3668.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「こんなにありのままの自分を見せたのなんて……初めてですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_13.png"]
[voice storage="data11/ボイス/v_asa3755.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……は、はい。嬉しく思います」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_ufj3669.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「で、では、どうするんですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_16.png"]
[voice storage="data11/ボイス/v_asa3756.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「この、くらいでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_21"]
控えめに手を握る。だけどそれは逆に恥ずかしかったみたいで、顔を真っ赤にしたユルシュール様にぶんぶんと首を横に振られた。手では駄目みたいだ。肩が触れるように、その隣へ座る。
[p]
[voice storage="data11/ボイス/v_asa3757.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「では、このくらいでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_20"]
[voice storage="data1/ボイス/v_ufj3670.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「足りませんわ」
[p]
[voice storage="data11/ボイス/v_asa3758.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ではこのくらいでしょうか？」
[p]
[faceimg file="朝日/ASA_F_5_0_20"]
数ｃｍほど体を寄せてみた。だけどユルシュール様は納得していないように首を振った。
[p]
[voice storage="data1/ボイス/v_ufj3671.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……だっこ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_12.png"]
[voice storage="data11/ボイス/v_asa3759.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[faceimg file="朝日/ASA_F_5_0_34"]
[voice storage="data1/ボイス/v_ufj3672.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だっこ。していただきたいですわ」よほど恥ずかしかったのか、希望を出した瞬間、高速で反対側を向かれてしまった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_1_12.png"]
その動作があまりにかわいかったので、少し吹き出した後に、彼女の身体を抱きかかえた。
[p]
[voice storage="data1/ボイス/v_ufj3673.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「きゃっ」
[p]
[fx kind="effect" motion="頷き"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_17.png"]
[voice storage="data11/ボイス/v_asa3760.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「軽いです。さすがユルシュール様、見た目通りですね」
[p]
[faceimg file="朝日/ASA_F_5_0_25"]
[voice storage="data1/ボイス/v_ufj3674.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ま、まあ軽くて当然ですわ。それより先ほど、息を吹きだしたように聞こえましたわよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_18.png"]
[voice storage="data11/ボイス/v_asa3761.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_ufj3675.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「認めてしまいますのね……朝日は意外と意地が悪いですわ」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_0_13.png"]
ユルシュール様は僕の膝の上で気持ちよさそうにしていた。そのまま夕食まで、二人きりでくっつきながら時間を過ごした。
[p]
[voice storage="data11/ボイス/v_asa3762.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、それと……そろそろユルシュール様に、正しい日本語をお教えしたいのですが」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3676.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですの？」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_0_11.png"]
[stopbgm]
[voice storage="data11/ボイス/v_asa3763.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ほとんどの現代日本人は、言葉の最後に『ですの』『ですわ』を付けて使いません」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_ufj3677.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですのーっ！？」
[p]
[font size="36:36"]
[msgshow]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_07.png"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[font size="24:24"]
[msgshow]
[cm]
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
[jump storage="scenario/本編/U08_01A.ks" target="*MAIN"]
