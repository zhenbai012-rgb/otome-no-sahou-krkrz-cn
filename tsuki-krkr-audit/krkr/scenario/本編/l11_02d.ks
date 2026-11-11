; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"僕と兄と主人の事情\"|\"１１月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L11_02E.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
学院長室へ入る前に、いっそのことウィッグは取ってしまおうか考えた。僕が性別を隠していると知って、あの兄が黙っていてくれるとは思えない。だけどもしかすると、男だと明かす前に、何かしらの要求をしてくる可能性はある。
[p]
[playbgm storage="data1/音楽/bgm30.ogg"]
負荷を掛けて楽しむだけか、何らかの役割をさせようとするか、それか別のパターンだとしても、ある程度の要求を飲めばこの場をやり過ごせるというのなら、屋敷へ戻ったときに自分でみんなに打ちあけたい。肉親の前にこの姿で出るということ。羞恥ではなく情けなさと惨めさが伴ったけど、この引け目を抱えたまま兄と会えば、話を始めた時点で主導権を握られてしまうから、いっそのこと開きなおった。声も朝日のままでいい。行こう。ドアの前にあるインターホンを鳴らすと、兄から一言「入れ」と返事があった。
[p]
[voice storage="data11/ボイス/v_asa3260.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「失礼します」
[p]
[layopt layer=7 page=fore visible=false]
[stopbgm]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg15a.png"]
[position layer=1 page=fore left=$left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_07.png"]
[position layer=2 page=fore left=$right top=0]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
ドアを開けると、僕の視線の直線上にいる二人の顔が目に映った。振りかえるルナ様と、座りながら机に肘をかける兄だ。机からルナ様の立つ位置までは割と距離があるはずなのに、何故か二人は並んでいるように見える。僕の信仰の対象と畏怖の対象。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun4272.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日……！」
[p]
[playbgm storage="data1/音楽/bgm31.ogg"]
[voice storage="data1/ボイス/v_aeo3067.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ふん……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
僕が来ることを聞かされてなかったのか、ルナ様は目を見開いて僕を見つめていた。他のお嬢様方もルナ様の周りに立っている。だけどどうしても僕の目は、ルナ様と兄の二人を見てしまう。
[p]
[voice storage="data1/ボイス/v_lun4273.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうしてここへ来た？　君は来なくてもいいと言ったはずだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3068.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺が呼んだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4274.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あなたが呼んだのですか？　なぜ朝日を？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
兄の言葉にルナ様は驚きを継続させた。ただしその視線の先にいるのは、質問を投げた相手ではなく、あくまで僕だ。
[p]
[voice storage="data1/ボイス/v_aeo3069.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「そこに立っている者が俺のスパイだったとしたらどうする？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa3261.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
ドキリとした。まさか兄の狙いはそんなことだったのか。ルナ様の側にいる僕は彼女の情報を一番抱えている。その上、元は大蔵家の使用人。条件は充分だった。現に、ユルシュール様と瑞穂様の目には戸惑いの色が生まれた。当然だ。ルナ様は過去に一度、使用人に裏切られて苦い経験をしている。ルナ様の過去を知っている二人にとっては、デザインを奪われた今の状況からすれば、スパイという言葉はどれほど親しい人間でも疑うに足る。罪を被せて苦しませる。そんなことのために僕をここへ呼んだのだろうか。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_aeo3070.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「そいつは俺の言うことを何でも聞く傀儡だとすれば――」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4275.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ありえません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
違う、と僕が口にするよりも早く、ルナ様が兄を見てはっきりと言った。
[p]
[voice storage="data1/ボイス/v_lun4276.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「りそなを疑うつもりも最初からありませんが、何より私は朝日を信頼しています。裏切りなどはありえません」
[p]
[voice storage="data1/ボイス/v_aeo3071.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ふん。才能はあるが、おまえには利口さが足りないようだ。感情に流されて現実を見誤るのは愚か者だ。良いことを教えてやろう、スパイというものは――」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_lun4277.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「戯言は結構！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
ルナ様が兄を一喝した。顔が見えなくても、その声を聞けば僅かばかりの戸惑いもないとわかる。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data1/ボイス/v_lun4278.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自分が賢いなどと誇るつもりはありませんが、現実を見誤るのが愚か者だとすれば、胸を張ってあなたよりも自分が優れていると言いましょう。私は正しい！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun4279.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なぜならば、疑う要素が少しでもあるのならともかく、朝日の潔白を示すのに対して、私が躊躇する理由は微塵もないからです！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data11/ボイス/v_asa3262.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
過去にあれほど手酷い傷つき方をさせられたというのに、同じ付き人という立場の僕をそれでも信じていただけるのですか。
[p]
[voice storage="data1/ボイス/v_aeo3072.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「どうやら情に絆されているようだが、裏切り者が取り入るときは、まず対象の情を得ることに腐心するものだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3073.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「確かめてみれば片がつく。貴様は俺のスパイか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
「わかっているな？」という笑みが向けられた。魔女狩りに遭った犠牲者に、焼きゴテを突きつける異端審問官のように。だけどそれなら迷うまでもない。彼女に二度と裏切りを味わわせない誠意は、僕の何よりも優先するべき位置にある。
[p]
[voice storage="data11/ボイス/v_asa3263.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「違います、あなたのスパイではありません。私は桜小路ルナ様を裏切りはしません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
僕は主人を見習い、毅然として立ちむかった。
[p]
[voice storage="data1/ボイス/v_aeo3074.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ならば誰がユダだ？　まさか桜小路家のメイドを全員庇うわけにはいかないだろう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_lun4280.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「手遅れでしょう。あなたの失敗は、朝日を真っ先に疑ったことです。あなたが出鱈目を言っていると彼女が示した以上、最早あなたの言は信用するに値しません。その手の揺さぶりは私に通じないと思ってください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_lun4281.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それよりも朝日に疑いをかけようとしたことで、あなたは一つの事実を明確にしました。昨日のコレクションに使われた一部の服は、私のデザインの盗作だと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_aeo3075.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺はスパイだと言っただけで、何の情報を得ようとしたかは言及していないが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun4282.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは、私のデザイン画と今の言質を照らしあわせれば誰でもわかることでしょう。この会話はすべて録音しています」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
名波さん、サーシャさん、北斗さんが、録音機を取りだして手に掲げた。ルナ様は兄に対して、一歩も遅れをとっていない。しかしその不利だと思われる状況でも、兄はその笑みを消さなかった。
[p]
[voice storage="data1/ボイス/v_aeo3076.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「青い連中が勇ましいな。全てを明るみに出せば、世間においては全て正しいものが勝つと思いこんでいる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo3077.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だが余興が過ぎたのは事実だ。今の騙りは、そこに立っている人間が、どの程度の信頼をされているのか確かめようとしただけだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data1/ボイス/v_aeo3078.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「なるほど、これほどの信頼を得ていれば、俺に対する畏怖を抑えうるのかもしれないな。少々自信は折られたものの合点がいった。では本題に入ろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data1/ボイス/v_lun4283.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言質を取った以上、私たちには用がありません。こちらは引きあげさせてもらいます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[voice storage="data1/ボイス/v_aeo3079.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「今回の件に、桜小路の本家が関係しているとしてもか？　当主だけではなく、おまえの母親もな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
体を翻そうとしたルナ様が動きを止めた。他のお嬢様方は、驚いて兄を見るばかり。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_02.png"]
[voice storage="data1/ボイス/v_aeo3080.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「遅れてきた人間のために説明をしてやる。俺は招いた客が来るまで話を待てと言ったが、桜小路家のご息女は従う理由がないと言い、ここで勝手に話を始めた」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_aeo3081.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「曰く、俺のコレクションの作品に自分のデザインした服があると。つまり盗作である、場合によっては訴えると言ってきた」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3082.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「こちらとしても否定するつもりはない。良いデザイン、実に好評だったよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_lun4284.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「最低だな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
ルナ様が放つ侮蔑の言葉に対して、否定する人間はこの場にいなかった。何しろ、僕だって未だに信じられない。プライドの高い兄が、ひとの作品を自分のものと偽って世に出すことが、逆に信じられなかった。
[p]
[voice storage="data1/ボイス/v_lun4285.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「このことをスタンレーは知っているのでしょうか？　だとすればこの学院の評価は地に落ちるでしょう。一年での閉校を覚悟してください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_aeo3083.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「おまえたちが事を明るみに出せばな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4286.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「出さない理由がありません。あなたの独断であり、社会的責任を取るというのなら、和解の可能性も考慮しますが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_ufj3367.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それと謝罪も必要ですわね。犬のようにですわ」
[p]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_aeo3084.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ジャンメール家の息女か。大人しくヨーロッパの学校へ進学していれば、才能を埋もれさせずに済んだかもしれないが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data1/ボイス/v_ufj3368.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「負け惜しみですの？　ルナの言うとおり、私だって引くつもりはありませんわよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_aeo3085.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それは桜小路家の息女に判断を委ねた方がいいだろう。何せ事が公になれば、俺も説明せざるを得ない。今回の件を依頼してきたのが桜小路家であることをな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj3369.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なっ！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」桜小路家の関与を知り、動揺したのはルナ様以外の三人だった。当人は予想でもしていたのか、まっすぐに兄を睨んでいる。
[p]
[voice storage="data1/ボイス/v_aeo3086.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「今回のショーの招待状は、当然ながら生徒の家族にも送る。スタンレーが来ると一部で情報が流れたこともあり、注目度は比較的高くなった」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
ジャンが来る？こんなときなのに、僕の胸に興奮が湧いた。ジャンに、僕が型紙を引いた衣装を見てもらえるかもしれないんだ……。いや……何を考えてるんだ。今はルナ様のことに集中するべきだ。眼前の敵から目を逸らしてはいけない。
[p]
[voice storage="data1/ボイス/v_aeo3087.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「さて、ショーの注目度の高さに気付いた桜小路家の当主は、クワルツ賞のときと同じく、娘の作品が出展されることを嫌ったようだ。それは実力を認めているという一面もあるだろうが……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
その目が舐るようにルナ様の全身をなぞっていった。それでも僕の主人は、兄を睨みつけたまま微動だにしない。
[p]
[voice storage="data1/ボイス/v_aeo3088.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ただし、桜小路家の思惑があったとしても、こちら側におまえの参加を拒否できる理由はなかった」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo3089.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「成績を見ても優秀で、生活態度を見ても文句を付けられる点はほとんどない。強いていえば外出を伴う授業の参加をしていない点だが、それは使用人を代理とすることを学院側が許可している」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3090.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クワルツ賞のときとは違い、俺は明確に断るつもりだった」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_aeo3091.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だが当主だけでなく、その妻――つまりおまえの母親だ。彼女からも泣きながら懇願された」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz3291.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「やめなさっ――」
[p]
[layopt layer=4 page=fore visible=false]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
[voice storage="data1/ボイス/v_aeo3092.ogg"]
[font color="#99ccff"]大蔵衣遠[/font][r]「出しゃばるな花之宮の息女！　調べたところ、おまえは男性が苦手だとわかった」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
[voice storage="data1/ボイス/v_aeo3093.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「いいのか？　男の声で大喝されても！　無様に尻をつき、はしたない姿を晒すことになるぞ、クハハハハ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_05.png"]
[voice storage="data1/ボイス/v_miz3292.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ひっ……！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
兄は、生徒の盗作という、生涯の汚点に成りうるほどの事をするに当たっては、ルナ様の集められるだけの情報は集めたのだろう。その同居人のことも。その身内をルナ様は手を広げて庇う。北斗さんと共に瑞穂様の前へ立ち、兄の目を遮った。
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
だが僕は目にしてしまった。気丈に立つルナ様の広げた手に、爪の食いこんだ痕がある。それは母親の話を出された彼女が、怒りを抑えるために拳を握った証左。
[p]
[voice storage="data1/ボイス/v_lun4287.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の母の話だったはずですが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[voice storage="data1/ボイス/v_aeo3094.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「その通りだ。二度と覚悟のない女を俺の目の前に出すな、不愉快だ。そこの柳ヶ瀬の女、貴様もだ。柳ヶ瀬の家など、俺が当主となった暁には、どうとでもできることを覚えておけ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
[voice storage="data1/ボイス/v_min3333.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わ、私の家は関係ないっ……」
[p]
[layopt layer=5 page=fore visible=false]
[voice storage="data1/ボイス/v_aeo3095.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「口答えするのか？　この場で俺の力を見せてやろうか！　なんなら潰すのではなく、父親に言いつけて貴様を愛人にしてやろうか。男というものを教えながら、たっぷりと躾けてやる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_05.png"]
[voice storage="data1/ボイス/v_min3334.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やっ……」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
たじろいだ瞬間を兄の目で睨まれ、湊は気力を奪われてしまった。たった数度の言葉だけで、ルナ様の味方は半分にまで減らされた。主人を攻撃されるわけにいかないのでは、その付き人たちも動けない。ほんの一瞬前まではこちらが主導権を握っていたはずなのに。まるで体のあらゆる部位に毒牙を埋めこみ、獲物の全身が弱るのを待っている蛇のように、ルナ様に隙が生まれる瞬間を狙っている。
[p]
[voice storage="data1/ボイス/v_aeo3096.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「さて、おまえの母親だが……電話口の向こうで泣きながら懇願してきた。おまえが表に出ては『かわいそう』だから許してくれと」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
ルナ様……。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_aeo3097.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「人目に付いては憐れまれるから救ってやってくれと。我が娘をどうか、人前に出さないでやってくれと！　惨めな声でこの俺に縋ってきた。クク、クハハ……クハハハハハハ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_05.png"]
ルナ様！
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
本当なら、今すぐ側へ駆けつけて、その手を握って差しあげたい。だけどその行為は、彼女が弱っていることを兄に知らせるようなものだ。だから動けない。その悔しさを共に耐えることしかできることがない。ルナ様……僕は、常にあなたの側にいます。どうかそのことを忘れないでください。
[p]
[voice storage="data1/ボイス/v_aeo3098.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「桜小路家の当主夫婦からそのように願い、請われ、その憐れさに同情した俺は一案を思いついた」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo3099.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それが、事前におまえたちの衣装をこの俺が使ってやることだ。そうすれば自分のデザインが世界で認められたことにもなるだろう？　誰も悲しまない方法で、だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3100.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「おまえのデザインを手に入れるのは簡単だ。学院で何度も製作をしていたようだし、[ruby text="山吹"]教員[/ruby]に提出されたショー用のデザイン画を見るのは、学院長の立場なら容易い。あとは俺の会社にて製作をすればいい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo3101.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「この話を聞いて、おまえの母親は俺を救世主のように扱ったぞ。何度も何度も礼を言っていた。先ほどのおまえではないが、その声も録音してある。聞かせてやろうか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data1/ボイス/v_lun4288.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「必要ない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
拒否しなければ、兄は本気で娘を否定する母の声を聞かせるつもりだろう。それを悟ったルナ様は首を横に振って断った。
[p]
[voice storage="data1/ボイス/v_aeo3102.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺が捕まれば、このことも明るみに出るだろうな。桜小路家の家庭内の確執だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo3103.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「娘を蔑んだと世間に知られれば、教育者としてのおまえの父親の信頼は崩れ、母親が恐れたように娘は笑いものとなるだろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
もはや兄の目はルナ様の一挙手一投足を見守っている。少しでも弱みを見せれば即座に噛みついてくるつもりだ。それでもルナ様は、その小さな体をまっすぐに伸ばして主張した。
[p]
[voice storage="data1/ボイス/v_lun4289.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「構わない。あの人たちとは縁を切った。今後どんな苦難に立たされようと、自分たちだけで乗りきってもらうしかない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[cm]
[cm]
[layopt layer=0 page=back visible=false]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[fx kind="effect" motion="def"]
[layopt layer=0 page=back visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
だけどやはり心の動揺は隠しきれなかった。兄の目が汚い喜悦に染まった色でどろりと濁る。
[p]
[voice storage="data1/ボイス/v_aeo3104.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「敬語が取れたぞ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4290.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もはや使う必要がないからだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3105.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「そう意地を張らない方がいい。俺を訴えるのを諦め、ショーには通常の授業で作成した服で参加すると約束しろ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3106.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それと今後は、院内にいる限り、学院長である俺の言葉には逆らうな。これができれば、ここまでの無礼を許してやろう。おっと、ただし――」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
にたりと笑った目は、ユルシュール様に向けられた。あまりの品の無さに、清廉な彼女が思わず半歩後ずさるほどだった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3107.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「――無礼を許すには、おまえら全員の謝罪は必要だがなあ？　犬のように、だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[position layer=3 page=fore left=140 top=0]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_ufj3370.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「くっ、この下衆っ……！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_aeo3108.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺は下衆ではないよ、ユルシュール＝フルール＝ジャンメール。その証拠に先日スイスへ赴き、貴様の実家を訪ねてきた」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
ユルシュール様の目が大きく見開かれた。本当に、嫌になるほど、この兄はひとの心が動揺した隙を見逃さずにカードを切る。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_aeo3109.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ジャンメール家の医療機関で使用する、新しい看護服を提案してきた。貴様の祖父には大変気に入ってもらえたぞ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3110.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「どうやら随分と末の孫を可愛がっているようだったな。俺の学院の生徒だと伝えたら、手を握ってよろしく頼むと言われたよ。これからは良いビジネスパートナーになりそうだ――」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj3371.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ……」
[p]
[voice storage="data1/ボイス/v_aeo3111.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「――その俺を下衆と？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
自分の知らない間に実家へ踏みこまれ、侵食するための種子を蒔かれていたと知ったら、どんな気分になるだろう。ユルシュール様は、その白い肌を見てわかるくらい青くしてしまった。気の強い彼女が絶句してしまっている。とうとうルナ様は丸裸で兄の前へ立たされた。
[p]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_aeo3112.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「どうやら他の三人は俺との和解に否定的ではなさそうだが……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
彼は仕上げとばかりに優しく微笑を浮かべる。
[p]
[voice storage="data1/ボイス/v_aeo3113.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「桜小路ルナ。おまえはどうする？　今ならまだ屈服するための条件は緩やかな方だと思うが？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4291.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「断る。盗作など、断じて許すわけにはいかない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3114.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「なら次は、丸目とかいう女から買ったおまえの過去の話をしようか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
この兄は……どこまで情報を握っているんだろう。愕然とするしかなかった。現に湊、ユルシュール様、瑞穂様の顔にはありありと絶望の色が表れている。
[p]
[voice storage="data1/ボイス/v_lun4292.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「広めたければ勝手にするといい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
それでも僕の主人は不正と理不尽に抗った。
[p]
[voice storage="data1/ボイス/v_lun4293.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の家の話というから最後まで聞いてみたが、どうやら持ち札はそれで終わりのようだな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3115.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ふん……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4294.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「交渉は決裂だ。私の過去をあらゆる知人、関係者たちに話したければ話せ。それはもはや私にとって、恐れるだけの理由にならない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4295.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私には支えがある。信頼できるひとがいる。そのひとは私の過去の全てを受けとめてくれた」
[p]
[voice storage="data1/ボイス/v_lun4296.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それならば私も受けいれることができる！　信頼できるひとが今までの私を認めてくれたのなら、どこに私が自分を否定する理由がある」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4297.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「彼女が側にいてくれる限り、私は何者からも逃げるつもりはない！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
ルナ様……そこまで僕を必要としてくれるのですか。それも、僕をまるで必要としなかった兄の前で。涙が出るほど嬉しかった。僕はここにいてもいい。不安定で今にも崩れそうな立場で立っている人間にとって、どれほど心強い言葉だろう。そして僕も、彼女がいる限り何者にも立ちむかいたい。その覚悟で兄を見据える。彼は机に顔を向けて笑っていた。
[p]
[voice storage="data1/ボイス/v_aeo3116.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クハハ……なるほど、よくわかった。以前のクワルツ賞のときは弱かったおまえが、どうしてここまで耐えられているのかがな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3117.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「一人では耐えられる強さがないから、依存することで弱さを隠していたのか。そして奴も、自らの才能の無さを補うため、寄生することで宿主の実力を自らの腕だと錯覚し、喜んでいるといったところか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3118.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「確かに身を寄せあえば、多少のことには耐えられるかもしれないなあ？　だがそれでは何の解決にもならない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3119.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「今ここでそれを確かめてやろう。おまえたちの関係は、片方が潰されればおしまいだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
ようやくおまえの出番が来た。そう告げるかのように兄の目が向けられた。今の話から想像するに、彼は僕とルナ様の信頼に気が付いた。となれば、それをへし折る方法を用いてくるはずだ。
[p]
[voice storage="data1/ボイス/v_lun4298.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「一人でぶつぶつと気持ちが悪い。交渉が決裂した以上、私は失礼させてもらう。みんなもいこう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3120.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「桜小路。おまえは最も信頼している使用人が自分を裏切らないと言った。それはそこに立っている気色の悪いメイドのようだが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3121.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だがやつは、おまえに明かしていない秘密を持っているぞ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4299.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なに？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
不穏な声だった。今までの中でも、特に苛立ちが前面へ出た声だ。それだけ聞き捨てならなかったんだろう。それがハッタリであるかも検討せず、ルナ様は足を止めた。
[p]
[voice storage="data1/ボイス/v_lun4300.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日のことだろうか？　まだ揺さぶりをかけようというなら無駄だ。私は彼女を疑うことはしない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3122.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「教えてやろう。そこにいるのは、おまえの使用人『小倉朝日』ではない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[stopbgm]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
ばくんと胸が鳴る。僕はこの時点で、兄が何を言うのかすぐに察しがついた。
[p]
[voice storage="data1/ボイス/v_lun4301.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「とうとう精神や概念の話で逃げるつもりか？　そんな漫画や小説のような話に付きあうつもりはない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa3264.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
[voice storage="data1/ボイス/v_lun4302.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
いっそのこと自分で打ちあけてしまいたい――そうは思ったものの、僕が兄より先に事実を告げたところで、ルナ様の心の準備ができていないことには変わりがない。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[stopse channel="1"]
ルナ様自身が受けいれるのに時間が欲しいと言った僕の秘密。それを今ここで、丸裸のルナ様が聞かされて耐えられるかどうか。
[p]
[voice storage="data11/ボイス/v_asa3265.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様！　手を――」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
だからせめて手を握ろうとした。いつもそうしてお互いを支えてきたように。
[p]
[voice storage="data1/ボイス/v_aeo3123.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「その男は――俺の弟『大蔵遊星』だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[stopbgm]
ルナ様の手はすぐそこにあった。だけど僕はその手を握れなかった。肌が触れようとした瞬間「男の子が女の子の手を握っていいのか」なんて子どものような迷いが頭をよぎり、自分から手を引いてしまった。だけどそれが全てだ。僕はいま、同居人たちの前で男だと曝されてしまったんだ。
[p]
[voice storage="data1/ボイス/v_lun4303.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何を馬鹿な」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[playbgm storage="data1/音楽/bgm34.ogg"]
ルナ様はその事実を一笑に付した。その明るい声は、自分で打ち明けようと決めていた僕の心を怯ませるには充分だった。
[p]
[voice storage="data1/ボイス/v_lun4304.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お伽話が過ぎる。あなたは私が男だと言われて、それはびっくりですねと驚くのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3124.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ならば本人に確かめるのが一番わかりやすい。遊星、おまえの性別をここで明かせ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa3266.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ルナ様は信じていない。もしかして、ここでとぼければ隠し通せるんだろうか。いや、全く現実味がない。今まで隠せていたのは、彼女たちが最初から僕を「女性」だという前提条件で見ていたからだ。今の一言で、何気ない行動の一つ一つを監視されれば、あらゆるところからボロは出る。僕は一度もみんなの前で着替えたことがないんだ。ルナ様の心を傷付ける……それだけが今はとても怖い。
[p]
[voice storage="data1/ボイス/v_lun4305.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
ようやくルナ様の目が僕の顔を見た。そして恐らく、この時点で血の気が引いた僕を見て不審に思っただろう。湊は俯いている。ユルシュール様はルナ様と同じく、真顔で僕を見ている。瑞穂様だけは、何の冗談かという顔でまだ笑っていた。
[p]
[voice storage="data1/ボイス/v_miz3293.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そんな……荒唐無稽な話をなぜ朝日に……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3125.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ではその長い髪を思いきり引きずりおろしてみろ。制服を脱がせて胸の膨らみを確かめた方が面白いか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz3294.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「なんてふざけたことをっ……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3126.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ここまで言われて否定するような真似はできないだろう？　愚かなる弟よ、俺がその気色悪い服を力づくで脱がせる前に自らの口で明かせ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
兄が席を立った。実力行為に出ても、こちらにはサーシャさんと北斗さんがいる。僕が必死に逃げれば、表には出られるかもしれない。
[p]
[playse storage="data5/効果音/se310.ogg" channel="1"]
せめてこの兄のいない場所でルナ様に打ち明けるべきだ。そう思い、ドアに向かって走ろうとした。
[p]
[voice storage="data1/ボイス/v_aeo3127.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「逃げれば、この女を裏切ったと見做していいな？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
それは兄が決めた何の強制力もない規則。だけどその言葉に僕は逆らえなかった。
[p]
[stopse channel="1"]
逃げれば兄は僕が裏切ったとルナ様を責めるだろう。残されたルナ様は、僕のいないこの部屋で兄と戦えるだろうか。不可能だ。僕はルナ様を置いて、この部屋からいなくなることができない。
[p]
[voice storage="data11/ボイス/v_asa3267.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は――」
[p]
[voice storage="data1/ボイス/v_miz3295.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「え？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
全員の視線が僕に集まった。その中で一際目に付いたルナ様の瞳は、何の濁りもなく澄みきっていた。
[p]
[voice storage="data14/ボイス/v_yuu0396.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「――僕は、男です」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
僕は告白した。ルナ様を裏切りたくない一心で。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz3296.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「嘘、でしょう？　だってどう見ても女の子だし、胸だって……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0397.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「申し訳ありません、事実です。兄が知った以上、隠すことはできません。僕は皆さんを騙していたことになります」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_miz3297.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うそ……信じない」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[voice storage="data1/ボイス/v_miz3298.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だって私は今まで……あなたとどれだけ触れあってきたと思ってるの？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
胸がずきんと痛んだ。瑞穂様の顔も……今では、ルナ様の顔も見られない。
[p]
[voice storage="data1/ボイス/v_miz3299.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日が男だったなんてことになったら、私……過去のことを思いだすだけで……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[voice storage="data1/ボイス/v_min3335.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「瑞穂待って！　朝日は……ううん、ゆうちょの話を聞いてあげて……！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_ufj3372.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「『話を聞いて』ということは、朝日が男性だというのは事実なのですわね」
[p]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_min3336.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ……」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[layopt layer=4 page=fore visible=false]
[playse storage="data5/効果音/se018.ogg" channel="1"]
[voice storage="data1/ボイス/v_hok3018.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「お嬢様！」
[p]
[layopt layer=6 page=fore visible=false]
湊が驚いた顔を浮かべたときには、瑞穂様が体を支える力をなくして崩れおちていた。その体を北斗さんが抱きしめる。その目には怒りの色が表れていた。その光景を兄は愉快そうに眺めている。もっと荒れろと次の火薬を探しているようにも見える。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_aeo3128.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「桜小路。おまえが裏切らないと言った人間は、こんな基本的なことすら話していなかったようだ。信頼が聞いて呆れる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
ルナ様はいま、心の中でどのような顔をしているだろう。願わくば、兄の言葉に耐えるだけの強さを宿していますように。たった一人にさせてしまい、申し訳ありません。今すぐその手を握りたいのに、あなたにだけは拒否されるのが怖い。
[p]
[voice storage="data1/ボイス/v_aeo3129.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「今までにどんな会話をしてきたのか知らないが、この男は腹の中で、常に正体がバレることを恐れながらおまえと話していたことになる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3130.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「卑怯な心を抱えて交わした言葉の中から、信頼は生まれない。おまえたちの関係は実に惨めだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
そう、惨めだ。今の僕を表すのにこれほど適した言葉はない。
[p]
[voice storage="data1/ボイス/v_aeo3131.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「その証拠を何度でも叩きつけてやろう！　遊星、もう一度おまえの性別を言え」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
兄の命令ではあった。だけど二度目は口に出せそうもない。これ以上ルナ様を追いこむ手助けはしたくない。
[p]
[voice storage="data1/ボイス/v_aeo3132.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「どうした！　まだ未練があるのか！？　上手く誤魔化してきたのだろうが……その心こそが、この女への裏切りだと知れ！　どんなに取り繕おうと、貴様は[ruby text="おとこ"]偽物[/ruby]だ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4306.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だからなんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[stopbgm]
僕の手をルナ様が握った。
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
思わず顔を上げた。ルナ様は普段通りの顔で兄を睨みつけている。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4307.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「学院長代理、あなたは滑稽だ。『彼』と私の会話の一つも知らずに、何を指して卑怯だと言うんだ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
彼……ルナ様が、僕のことを「彼」？
[p]
[voice storage="data1/ボイス/v_aeo3133.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「滑稽？　俺が？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4308.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「先ほど、彼が正体を明かすことに恐れを抱いていると言ったな。お生憎様だ。彼は私に性別を明かそうとした。逃げたのは私の方だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4309.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が受けとめてさえいれば、瑞穂を脅えさせることもなく、あなたに付けこまれることもなかっただろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4310.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「彼は最初に私を騙し、私は後になって彼から逃げた。そのことで周囲に迷惑を掛けたことは認める」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4311.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だが二人が認めあってからは、私たち自身が交わす言葉の中に、お互いを卑怯だと感じる気持ちは欠片もなかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4312.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「彼は打ちあけることを決めていたし、私もいずれ受けとめるつもりでいた。全ては前向きな感情だ。そこに信頼を疑う余地はない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
ルナ様は、表情も声も普段のままだった。そこに強がっている様子は感じられない。
[p]
[voice storage="data1/ボイス/v_lun4313.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私たちは心が弱い。だから個々の強さを手に入れるまでは、二人で支えあっていくつもりだ。私がデザインをし、彼がそれを[ruby text="パターン"]型紙[/ruby]にしたように」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3134.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ほう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4314.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もっと恐ろしいことだって考えたんだ。本人が否定しても、不治の病や、それに伴って余命が僅か……あるいは将来は記憶がなくなる、逆に過去のものがない。その他、多分に空想的なことも考えた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4315.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それに比べれば、たかだか性別が違う程度の事情は受けいれてやる。彼は彼だ。私が信頼したその人のままでいてくれるなら、心だけでなく体を裸にして見せても構わない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4316.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の大切なひとだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
彼女の手に力が入った。握られた箇所が痛いくらいだ。
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
だから僕も同じだけの力で握りかえした。もう大丈夫。顔をまっすぐに上げてルナ様の隣へ並んだ。彼女が認めてくれるなら、兄はもう怖くない。これから全世界にだって謝罪しにいける。
[p]
[voice storage="data14/ボイス/v_yuu0398.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ありがとうございます、お優しいルナ様。僕の口から打ちあけられず申し訳ありません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4317.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は自分のことを『僕』というのか。個人的には朝日のままの『私』がいいな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0399.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「性別が明かされた今となってはお許しください」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4318.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それと『朝日』と呼べばいいのか『大蔵さん』と呼べばいいのかも判断しかねる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0400.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「屋敷へ戻ればお好きな呼び方で構いません。でも今は本名でお呼びください。一応、肉親の前ですし」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
その肉親は、まだ薄く笑ったままの目で僕たちを見ている。
[p]
[voice storage="data1/ボイス/v_lun4319.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか、君の兄の前だったな。だがすまない、その兄は近々裁判沙汰に巻きこまれるかもしれないぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4320.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君の肉親だから容赦をしてやりたいが、ここまでされてはさすがに腹が立った。君と瑞穂の間に信頼関係を取りもどすのも時間が掛かりそうだしな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
彼女はまだ、怒りの表情が消えていない北斗さんの腕の中で眠っている。
[p]
[voice storage="data11/ボイス/v_asa3268.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。お許しをいただけるまで、瑞穂様には何度でも謝罪をしたいと思います」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4321.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだな、それが最優先事項だ。北斗、瑞穂は……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
ルナ様は僕の手を離して、彼女に触れようとした。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
しかし北斗さんは首を振った。彼女の怒りは相当深いみたいだ。ルナ様を相手にしても怯む気配はない。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4322.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……すまない。一度、意識が戻ってからゆっくり話そう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
瑞穂様の他に事情を知らなかった他の同居人たち……ユルシュール様は、あまり反応を示していなかった。名波さんは珍しく表情を驚いたものに変えているけど、怒っている様子は見受けられない。
[p]
[voice storage="data1/ボイス/v_lun4323.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうやら午後は授業どころじゃなくなりそうだ。全員で屋敷へ戻ろう、それが最優先事項だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4324.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「学園長代理も、君の性別を明かすことが目的だったようだ。それが私たちの仲を裂き、混乱させ、そのどさくさに紛れることが、盗作を認めさせるための最後の手段だったとすれば、残念だが当てが外れたな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
ルナ様は淡々と言いはなった。彼女の中では既に、兄の盗作に関しては決着がついた話なんだろう。
[p]
[stopbgm]
だけど兄の笑みは消えてなかった。むしろ、より嫌らしくなったと言っていい。程度が悪くなることはあっても、兄は一貫してこの種の目を浮かべていた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
[voice storage="data1/ボイス/v_aeo3135.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺の目的がその男の性別を明かすことだと誰が言った？」
[p]
[voice storage="data1/ボイス/v_lun4325.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3136.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「余興が済み、本題へ入るとは言ったが、今はまだ前座のようなものだ。まあ気味の悪い格好をした男が、泣きながら主人に許しを乞う場面は見たかったが……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3137.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「では改めて本題に入ろう。桜小路、おまえも知っての通り我が学院は女子の入学しか許されていない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[stopse channel="1"]
あ……。
[p]
[playse storage="data5/効果音/se134a.ogg" channel="2"]
そんな大切なことが頭からすっぽり抜けていた。ルナ様に拒否されないことを恐れるあまり、現実に振りかかるだろう諸問題への対策がまるでできていなかった。瑞穂様のこともそうだ。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
女子校……ということは退学か。とても残念だけど。
[p]
[position layer=11 page=fore left=0 top=720]
[image layer=11 page=fore storage="data2/画像/bg/bg12f.png"]
ルナ様に才能を見出してもらって、衣装の製作だって寝る間も休んで、出来たものが認められて、僕の人生はこれからだと思っていたのに、全てがなくなった。
[p]
[stopse channel="2"]
[cm]
[position layer=11 page=fore left=0 top=360]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
でも仕方ない……服飾の道は、他の進路を選ぶしかないんだ。
[p]
[layopt layer=11 page=fore visible=false]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
[voice storage="data1/ボイス/v_aeo3138.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「院則には、付き人と言えど男子は認められないことが規定されている。もっとも、付き人を認めているのは信用ある生徒にのみ限っていたため、審査などは行わなかったがな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3139.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「そこに同じような真似をしている男もいるが、奴は本国において戸籍上、女だと判決が出ている。我が国の法に照らしあわせれば認められないが、海外の判決が絡んだ場合、騒がれると人権団体が厄介だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_sbj3034.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あら、昔と違って今日は優しいじゃない」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_aeo3140.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「……おまえに関しては、スタンレーからの口添えもある。俺に逆らわないことを条件にな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3141.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だが！　愚かなる弟よ、貴様は正真正銘の男だ。まったく駄目だ。認められない。当然のことだが……この学院から出ていけ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data14/ボイス/v_yuu0401.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい」こればかりはどうしようもない。どんな言い逃れを考えようと、規則として決められている以上は動かしようがない。
[p]
[voice storage="data1/ボイス/v_lun4326.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……もしかして、それが取り引きか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3142.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ん？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4327.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「彼の退学を取り消す代わりに、盗作の件を黙っていろということか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0402.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ様？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
そんな訳はないと思ったけれど、彼女は真顔で兄を睨んでいた。僕の主人は堂々と交渉をするつもりでいる。
[p]
[voice storage="data14/ボイス/v_yuu0403.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ様、それは……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4328.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「学院の規定を変えさせるほどの大事だ。今年の十二月のショーを諦め、そこの男にデザインを三つばかり売ってやったと思えば安いものだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4329.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ここにいる全員の許可は必要だが、君と共に卒業までいられるのなら、その話に乗ってやってもいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
今まで盗作の件だけは譲る気配のなかったルナ様が、初めて兄に対して譲歩する姿勢を見せた。それも僕のために。ルナ様……は、僕のためと言えど、自分の正義に反することのためなら意見を曲げないと思っていた。それほど僕を必要としてくれているということだ。それと同時に、兄が依存といい、彼女も自分のたちの心が弱いと認めたように、今の僕たちはお互いに寄りかかる部分が大きくなっていた。僕はルナ様を弱くしたのかもしれない。だけどこうして彼女が優しさを表に出すようになったのも、二人で支えあうようになってからだ。本当なら折れるべきじゃないと言いたい。けど、悔しくても、僕は彼女に身を任せるしかなかった。
[p]
[voice storage="data1/ボイス/v_min3337.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わ、私はもちろんいいよ！　ゆうちょといられるなら、その……一年くらい、我慢したって……」
[p]
[layopt layer=5 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj3373.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「随分と自分の使用人には甘いことですわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_min3338.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ユーシェ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_ufj3374.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わかっていますわ。ただ、瑞穂がなんと言うかまではわかりませんわよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_aeo3143.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クク……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
瑞穂様を見守る僕たちのことを兄は嘲るように笑った。
[p]
[voice storage="data1/ボイス/v_lun4330.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3144.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「早とちりが過ぎる。その条件ではまるで、俺がおまえのデザインを使いたいがために話を持ちかけているみたいじゃあないか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3145.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「自惚れるな小娘。俺が望んでいるのは、そこにいる愚かなる弟の追放だ。それもただの追放では生温い。才能無き人間が俺の理想郷に紛れこんだこと、後悔させなければ気が済まん」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
兄の表情から笑みが消えた。その鋭い視線が僕を正面から射抜く。
[p]
[voice storage="data1/ボイス/v_aeo3146.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺が話しているのは遊星、貴様だ。この学院は元より、貴様がここで関わった全ての人間の才能を穢した罪……その浅はかな夢を失うことで、悔いて詫びろ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3147.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「才能無き凡石の貴様が世の邪魔にならないよう自らを戒めるか、藍田より生じた玉をその愚かな額に叩きつけて割り共に朽ちるか。このどちらかが貴様の取るべき選択だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3148.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「つまり黙ってこの学院から去り――この学院だけではなく、生徒に関わる全ての事柄から手を引き、海外で暮らせ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data14/ボイス/v_yuu0404.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_aeo3149.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「当然、桜小路家からも去れ。この女には才能がある。その類まれなる性質を貴様の凡庸さで濁らされ、汚されては人類の損失だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4331.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「彼を手放すつもりはない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
僕が答えるより先に、ルナ様が兄の言葉を遮った。しかし、それでも彼は宣告をやめない。
[p]
[voice storage="data1/ボイス/v_aeo3150.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「貴様が黙って日本を去ること、それが一つ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3151.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「もう一つの選択肢は、遊星、貴様が恥を知らず世の中の才能を一つ潰したいというのなら――この女と共に俺の学院を去れ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data14/ボイス/v_yuu0405.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「えっ……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ルナ様と、共に？
[p]
[stopbgm]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
その言葉に目の前が真っ暗になった。兄の目に漂っていた澱みが頭の上から降りかかり、僕の視界を覆う。声が出ない。それは、ルナ様を退学にするということですか？他人から見れば決して特別ではないのかもしれない学院生活。
[p]
[image layer=11 page=fore storage="data2/画像/bg/bg13a.png"]
[image layer=12 page=fore storage="data2/画像/effect/回想_白枠.png"]
だけど僕にとっては初めての充実した八ヵ月間。それはきっとルナ様も。友人たちに囲まれ、己の夢を掴むために才能を磨く華やかな毎日。
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun04c.png"]
ルナ様の入学してからの八ヵ月間を……これから先の輝かしい日々を奪われたくない。
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun06b.png"]
そのとき、僕の心にじくりと何かが刺さった。
[p]
[layopt layer=12 page=fore visible=false]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
ルナ様に、ルナ様の未来のために、酷いことを考えるひとを僅かながらでも憎いと思った。敬愛するべき肉親を。誰かの為になりたいと願ったこの心が、こんなひとなんていなくなればいいのにと思ってしまった。
[p]
[voice storage="data1/ボイス/v_aeo3152.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「たとえこの後に盗作をしたと叫んだとしても、現時点での学院長は俺であることには変わりがない。おまえを退学にする権利を現段階で有している」
[p]
[layopt layer=11 page=fore visible=false]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[playbgm storage="data1/音楽/bgm31.ogg"]
[voice storage="data1/ボイス/v_aeo3153.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「無論、理由がなければ、俺の独断で退学を決定するのは無理だ。だが見ろ、この不届き者を！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
兄に指でさされても、僕はたじろぐことすらできなかった。
[p]
[voice storage="data1/ボイス/v_aeo3154.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「なぜ使用人たちに審査をしなかったか？　それは生徒じゃあないからだ。彼女たちは持ち物だ。おまえたちの授業道具の一環だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3155.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だが授業の道具と言えど、規定で禁止されているものを持ちこんではいけない。当然だろう？　どの学校にも同じ規定がある。知らなかったでは済まされない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3156.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「特にこの男の犯した罪は重い！　見ろ、そこで目を閉じて気を失っている可哀想な生徒を！　同級生の中には、事実を知れば、彼女と同じく気絶するほどのトラウマを抱えてしまう生徒がいるかもしれない！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
弁解も言い訳も通用しない。というよりもできない。現実に瑞穂様は倒れ、北斗さんは怒りを顕にしているんだ。
[p]
[cm]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
兄の澱みが、骨を軋ませるほどの重量となってのしかかる。どうかルナさまだけはまもらせてください……。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[voice storage="data1/ボイス/v_aeo3157.ogg"]
[font color="#99ccff"]大蔵衣遠[/font][r]「桜小路。責任は全ておまえにある。意思のない道具に責任は問わない、罰を受けるべきは主であるおまえだ。床に手を付き、己の友人たちに詫びるがいい……」それまで鋭い言葉で僕たちを責めたてていた兄は、そこでふとルナ様に穏やかな目を向けた。いつかルナ様のデザインを見たときに、その才能を慈しんだ優しい目だ。
[p]
[voice storage="data1/ボイス/v_aeo3158.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「……と言いたいところだが、おまえの才能は惜しい。俺が自ら鍛えてやりたい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3159.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「また、この愚かなる弟を野放しにした点については俺にも責任があり、またこの程度の男に関わりおまえの才能が失われるのは不憫だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3160.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だから俺は救いを与える。今回だけは特別に、遊星、貴様が罪を被ることで許そう。桜小路ルナの才能を評価するのなら、貴様が出ていけ！　二度とこの至宝の石座になろうなどと過ぎた夢を見るな！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj3375.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんて……残酷な決断を朝日に迫るんですの」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_min3339.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「酷いよ……」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
そう。このひとは酷いひとだ。だけど。今ならまだ、兄はルナ様を許してくれる。退学などと過度な処分はせずにいてくれる。ルナ様に会えなくなるなんて嫌だ。彼女も僕がいなければ、と言ってくれた。
[p]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[image layer=11 page=fore storage="data2/画像/ev/lun05c.png"]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
だけど僕には、この八ヵ月間が眩しすぎる。自分のことなら耐えられた。でもルナ様が笑っていた日々だけは。
[p]
[layopt layer=11 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4332.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「図々しいにも程がある」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0406.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4333.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「盗作をした男が長の座にいる学院に私が固執するとでも？　そちらこそ、こちらの譲歩を無碍にしたこと、後悔させてやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4334.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「後からあなたを追う私という才能に脅え、今は傲岸不遜に笑っているがいい。道はひとつじゃない。挫折しようと、頓挫しようと、私は必ずあなたのいる場所へ昇ってみせる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3161.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ほう……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
駄目です、いけません。兄はやると口にしたことはやるひとです。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
次にルナ様が言葉を発したときが最後だ。そう考えたとき、すでに僕の思考回路はひとつの場所へ向かっていた。あなたは僕の太陽なのです。
[p]
[voice storage="data1/ボイス/v_aeo3162.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ではこの石ころに躓き、坂道を転げおちるといい。クワルツ賞の審査も辞退したおまえだ。これで俺までも敵に回せば、もはやこの業界で生きのこる術はない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4335.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「くどい――」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0407.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お許しください……」
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[stopbgm]
か細くはあったけど、僕の声は室内によく響きわたった。懸命に声を絞りだした。ごきゅりと唾が喉をくだっていった。ルナ様が、驚いた顔で僕を見ている。湊も、ユルシュール様も。驚いていないのは兄だけだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data14/ボイス/v_yuu0408.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お兄様の命に従います……海外にでもどこへでも移りすみます……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playbgm storage="data1/音楽/bgm34.ogg"]
[voice storage="data1/ボイス/v_aeo3163.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クハッ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4336.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
ルナ様は僕を使用人だった頃の名前で呼んだ。もしかすると、そうすることで自分の命に従うのではないかと思ったのかもしれない。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[position layer=11 page=fore left=0 top=270]
[image layer=11 page=fore storage="data2/画像/bg/bg33a.png"]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[fx kind="effect" motion="def"]
[position layer=11 page=fore left=0 top=360]
[image layer=11 page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=11 page=fore visible=false]
だけど申し訳ありません。今の僕は、大蔵遊星です。
[p]
[voice storage="data14/ボイス/v_yuu0409.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お許しください……お兄様の仰るとおり、この身で出過ぎた夢を追いました……皆様には二度とご迷惑をお掛けしません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data14/ボイス/v_yuu0410.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ですからルナ様をこの学院から追うことだけは……どうか、どうかお許しください」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4337.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日っ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3164.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クハッ、クハハハハハハ！　クハハハァ、アアァーハハハハハァ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
涙も出てこない。涙を流すことも許されないからだ。この兄は、泣けば許されると思っている人間を嫌う。それどころか僕の表情には笑顔が浮かんできた。誰にも責められないための、ひどく汚い笑顔だ。
[p]
[voice storage="data1/ボイス/v_aeo3165.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「いいぞ愚弟！　イギリスで見かけて以来、久方ぶりに貴様と再開した気分だ！　そうだ、貴様はそういうやつだった！　殴られながら礼を口にする、卑屈で下品な子どもだった！」
[p]
[voice storage="data1/ボイス/v_aeo3166.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ならばそれ相応の態度を取れ！　今までの兄に対する無礼を詫びろ、貴様の頭の位置はそこじゃない！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data14/ボイス/v_yuu0411.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
もはや憎しみも消えてなくなった。あれは一瞬の錯覚だったのか、懇願して縋ることしか頭に浮かばない。
[p]
[voice storage="data14/ボイス/v_yuu0412.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「おゆるしください……おゆるしください」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
僕は膝を付いて頭を垂れた。恐らくすぐに両手も床へつくだろう。
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se020.ogg" channel="1"]
だけど頭の中にはルナ様の姿だけが浮かんでいた。卒業式に、輝かしい友人たちに囲まれ、栄光の未来へ進む美しき僕の主人が――
[p]
[voice storage="data1/ボイス/v_lun4338.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日っ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[stopbgm]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[playbgm storage="data1/音楽/bgm33.ogg"]
[image layer=11 page=fore storage="data2/画像/ev/lun08a.png"]
[voice storage="data1/ボイス/v_lun4339.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふざけるな！」
[p]
[font size="29:29"]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[facehide]
[stopse channel="1"]
――僕の主人は、目の前にいた。
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_lun4340.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君はいつまでも私の側にいると言った。その約束を違えるのか！？」
[p]
[voice storage="data1/ボイス/v_lun4341.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「目を覚ませ！　君は頭を下げなくていい。今すぐ立ちあがり、私の隣へ並べ！」その小さな体躯をまっすぐに伸ばし、下から仰ぎみる姿は本当に凛々しい。このひとに仕えていたことを心から誇りに思う。だけど、このひとを……大好きなひとの将来を盾にされては。
[p]
[voice storage="data14/ボイス/v_yuu0413.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いけません……ルナ様のこれからを潰してはいけません。そのためなら何だってします」
[p]
[voice storage="data1/ボイス/v_lun4342.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自己犠牲に浸るな、それで私のためになると考えているのか？　未来を選ぶというのなら、君が側にいることは私が栄光を掴むための絶対条件だ！」
[p]
[voice storage="data14/ボイス/v_yuu0414.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「わかっています。側にいたいと思います。必要としてくれていることも感じています。私は、ルナ様と共にいなくてはいけません」
[p]
[voice storage="data14/ボイス/v_yuu0415.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ですが、どうしても……ルナ様に、この学院を共に辞めてくださいとだけは、この身が裂けても言えないんです！」
[p]
[voice storage="data14/ボイス/v_yuu0416.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕の口から、未来を諦めてくれとだけは言えませんっ……」たとえそれが自分の意志ではなく、何かに操られて言葉にしたとしても。この口から僕の声で発せられた言葉だとすれば、その罪過に耐えられるとは思えなかった。これまで何度も壁に行く道を塞がれてきたルナ様の道を……せっかく階段に足をかけていたのに、やり直してくれと自分の口からはとても言えない。僕はいつの間にか、兄ではなくルナ様に向けて頭を垂れていた。これから先の道を違えてしまう可能性があることを……約束を守れなかったときのことを思い詫びていた。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun08b.png"]
[voice storage="data1/ボイス/v_lun4343.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日……違うだろう？」
[p]
[stopbgm]
そんな僕にも、ルナ様は激情を抑えて語りかけてくれた。
[p]
[voice storage="data1/ボイス/v_lun4344.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「共に進むとはそういうことじゃないだろう？　易しい道に一人分の幅しかないのであれば、私は喜んで茨の道でも歩んでみせる」
[p]
[playbgm storage="data1/音楽/bgm32.ogg"]
[voice storage="data1/ボイス/v_lun4345.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうして私を頼らない。なぜ私に無茶を言ってくれないんだ。君を信頼していると言っただろう？」
[p]
[voice storage="data1/ボイス/v_lun4346.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「間違えば教えあい、苦しければ寄りかかり、許せなければ叩きあい、それでも共に歩くのが私たちの関係なんだろう？」
[p]
[voice storage="data1/ボイス/v_lun4347.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君となら構わないんだ。学院など辞めろと言ってほしい。二人で別の道を探して、長い時間が掛かっても、必ず最後には成功しようと言ってくれ」
[p]
[voice storage="data1/ボイス/v_lun4348.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「頼む……いや」切なくも悲痛な声だった。子と別れる母の声はこういうものだっただろうか。
[p]
[voice storage="data1/ボイス/v_lun4349.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お願いだから……謝るのではなく、一緒にいてほしいと言ってくれ」嬉しかった。このひとの、僕をどこまでも求めてくれる優しさが。愛しています。心からお慕いしています。もっと、千の、万の言葉を重ねて伝えておけばよかったと悔いるほどに。今の僕にはあなたさえいれば何もいりません。今この言葉を一つでも、いや、ルナ様を愛するための表情の一つでも見せれば、彼女は即断するだろう。だから、その優しさが――これほど彼女の苦しさがわかっていても、やはり僕には彼女から制服を奪うことができなかった。
[p]
[voice storage="data14/ボイス/v_yuu0417.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ごめん、なさい……」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun08c.png"]
もはや彼女の顔は見られなかった。
[p]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」願いが叶わないと知ったのか、ルナ様はとうとう声を発する力をなくした。
[p]
[voice storage="data1/ボイス/v_aeo3167.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クク……」それを事の終焉と悟ったのか、断罪人がゆっくりとやってきた。
[p]
[voice storage="data1/ボイス/v_aeo3168.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「中々に良い見せ物だった。納得いかない点は多少あるが、この女なら才能を優先すると期待した俺の買い被りだろう」
[p]
[voice storage="data1/ボイス/v_aeo3169.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それでも遊星、貴様の面は非常に良かった。そうして這いつくばっていろ。貴様は雌犬の子なのだ。二本足で立つな。さて……」兄がルナ様の様子を窺う。彼女は腕をだらりと下ろしていた。
[p]
[voice storage="data1/ボイス/v_aeo3170.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「これでおまえからの辞退がない限り、今回の処分は、大蔵遊星を学院からの追放の一点のみとする。桜小路ルナは関与していなかった被害者として、明日も通常通りの通学を許可する」
[p]
[voice storage="data1/ボイス/v_aeo3171.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「十二月のショーだが、今回は授業で作成した服を着用しろ。おまえならそこそこの作品には仕上がっているだろう？　他の生徒のデザイン画なども見ているが、あれなら通常の提出物でも充分だ」
[p]
[voice storage="data1/ボイス/v_aeo3172.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それと、俺のコレクションにおまえのデザインを使用したことは他言無用だ。迂闊に口を開けば、そうだな……そこの愚かなる弟に罪を被せるか」
[p]
[voice storage="data1/ボイス/v_ufj3376.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どこまで……彼を追いこむつもりですの」
[p]
[voice storage="data1/ボイス/v_aeo3173.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「充分に寛大な処置だと思うがな。あとは桜小路。おまえが余計な真似をしなければ……ん？」
[p]
[layopt layer=1 page=fore visible=false]
ルナ様は兄に一言も返事をしなかった。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
いや何も聞こえていないかのように、脱力している。やがてゆっくりと僕のもとへ近付いてきた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[image layer=0 page=back storage="data2/画像/bg/bg15a.png"]
[faceimg show="true"]
ルナ様はそれでもまだ……優しい顔をしていた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4350.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は……行くあてがあるのか？」もちろん僕にはわからない。答えられなかった。
[p]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_aeo3174.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「元々住んでいた部屋へ連れていく。そのあとはすぐに海外へ移住だ。行き先は教えない」
[p]
[voice storage="data1/ボイス/v_lun4351.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「体は大切にすること」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
ルナ様は、まるで兄の声など聞こえていないかのように話しかけてくれた。
[p]
[voice storage="data1/ボイス/v_lun4352.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「きっと、また会うんだ。君がいないと、私は本当に駄目だからな。だけど、次に会うときは、もう少し私が強くなっていると思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_lun4353.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だからそのときは、もっと私を頼ってくれ。力のない主人ですまない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_aeo3175.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「……ちっ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
僕たちがこの部屋へ来てから、初めて兄が不快そうな顔をした。怒りや嫌悪はあっても、いま起こったことに対して不満めいたものを見せたのは初めてだった。己の決めた筋とは違う展開に、納得がいかなかったんだろうか。ルナ様は、兄を相手に最後の一矢を報いた。
[p]
[voice storage="data1/ボイス/v_aeo3176.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ここまで精神が弱かったとは計算外だ。桜小路ルナ、おまえは才能がずば抜けているものの、まずは心の強さを手に入れることが肝心だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3177.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「これも全て、そこの愚物の影響かと思うと腹立たしい……だが遊星、貴様はここに残れ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3178.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「そして他の者は全員出ていけ。この男との別れには挨拶も許さん。ちっ、忌々しい……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_min3340.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ルナ……」
[p]
[position layer=5 page=fore left=390 top=0]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_ufj3377.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナ？」
[p]
[position layer=3 page=fore left=890 top=0]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
ルナ様は動かない。まだじっと僕を見てくれている。彼女と目を合わせられず、僕は下を向いているのに。この顔を見るまで動かないといった覚悟すら感じる。
[p]
[voice storage="data1/ボイス/v_aeo3179.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「煩わしい、ひとを呼んで、無理やり連れだしてやるか……それが嫌なら出ていけ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj3378.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナ……いきますわよ。動けないなら、腕を引いてでも歩かせますわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_ufj3379.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「これ以上は二人とも辛いだけですわよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_min3341.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ルナ……ゆうちょも、ごめんね……」
[p]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
ルナ様は二人の友人に肩を支えられて部屋から去っていった。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
兄はしばらく窓の外を見ていた。みんながいるときは余裕を崩さなかった彼が、今は苛立っているようにも見える。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3180.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ちっ、愚かなる弟よ……いい加減、その気色の悪い格好をやめたらどうだ。まるであの雌犬を見ているかのようだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data1/ボイス/v_aeo3181.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「いや、替えの服がないのか……遊星、ここを動くなよ。準備ができ次第、貴様は元居た部屋へ連れていく」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[layopt layer=2 page=fore visible=false]
やがて兄も去った。部屋に残ったのは僕だけだ。僕は両手をついて、まだ地面を見つめつづけていた。でも顔を上げるわけにはいかなかったんだ。あの聡い兄は、僕の顔を見れば気付いてしまう。まだ希望を捨ててないことに。
[p]
[stopbgm]
だからルナ様の顔も見られなかった。きっとこの目を見れば彼女には伝わる。僕はまだあなたとこの国に残ることを諦めていません。この学院で共に学ぶ夢を捨てていません。
[p]
[playbgm storage="data1/音楽/bgm14.ogg"]
そのためには、兄に気付かれてはいけませんでした。ルナ様を退学にさせるわけにはいかなかったからです。あなたがそれでいいと言ってしまえば、この学院で学ぶ夢が絶たれてしまうからです。僕がひざをついてから、あなたが掛けてくれた言葉の一つ一つが嬉しくて、ずっとお礼を言いたかった。まだ夢は捨てていません。僕が毎日笑って過ごすためにはあなたが必要です。この一ヵ月の間だけ待っていてください。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
最後まで信じてくれていてありがとうございます！　僕はきっとあなたのもとへ行きます！
[p]
[cm]
[position layer=11 page=fore left=0 top=720]
[image layer=11 page=fore storage="data2/画像/bg/bg12a.png"]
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
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/L11_02E.ks" target="*MAIN"]
