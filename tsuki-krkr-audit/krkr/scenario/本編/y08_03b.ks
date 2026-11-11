; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"おらが町のプリンセス（なんちゃって）\"|\"８月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/Y08_04A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg22b.png"]
[stopbgm]
そして辿りついた先は、さながら柳ヶ瀬さん家の湊ちゃん凱旋パレードだった。
[p]
[playbgm storage="data1/音楽/bgm53.ogg"]
[voice storage="data1/ボイス/v_x026001.ogg"]
[cm]
[font color="#99ccff"]精肉店の主人[/font][r]「よう、湊！　帰ってきたのかい。どうだ都会の暮らしは、ええ？　合コンやるときはおっちゃんも呼んでくれよ」商店街では昔から顔なじみだって聞いてたけど、本当だ。湊が通りがかるだけで、みんな嬉しそうに店先から声をかけてくる。
[p]
[voice storage="data1/ボイス/v_y116001.ogg"]
[cm]
[font color="#99ccff"]鮮魚店のおかみ[/font][r]「あら湊ちゃん、お帰りなさい！　寂しかったわあ、元気？　合コンやるときはおばちゃんも呼んでね」そんな湊を誇らしく思った。周囲のみんなを笑顔にする、それが僕の幼馴染みだ。
[p]
[voice storage="data1/ボイス/v_x146001.ogg"]
[cm]
[font color="#99ccff"]青果店の隠居[/font][r]「ほう、柳ヶ瀬んトコの末っ子か。ちょっと見ない間に綺麗ンなったのう。合コンするならワシも呼ぶんじゃぞ」湊も両手を振ったり、ひょこっと跳ねたり、ひとと話す嬉しさを騒々しいぐらいに全身で表現する。
[p]
[voice storage="data1/ボイス/v_min6196.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ただいま、おじさーん！　おばちゃん、元気だよー！　おっちゃん、ありがとー！　あとみんな合コン合コンうるせー！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
これが湊だ。僕は懐かしさを覚えた。そうだ。フィリ学では狭量な同級生たちの目を気にして、柄にもなく教室の隅で小さく息をしているけれど、これが生来の柳ヶ瀬湊だ。かつて僕が追いかけた、あの可愛くて格好いい背中だ。
[p]
[voice storage="data1/ボイス/v_nan6073.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「大蔵遊星……なにを見てるの」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_00.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[voice storage="data11/ボイス/v_asa4362.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、やっぱり湊はすごいなって。こんな大勢のひとに愛されてる。湊も歩けば知人に当たる、って感じだよね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_nan6074.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あ？　うちのお嬢様を犬扱いしてんじゃねえよ、このオス犬が。てめえのチワワ並みの短小包茎ソーセージもぎり取ってドーベルマンに喰わせたろかコラァ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_08.png"]
[voice storage="data1/ボイス/v_min6197.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なないー？　どーしたのー？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_02.png"]
[voice storage="data1/ボイス/v_nan6075.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「いえ、お嬢様を性的な目で見る不審な男がいたので、少々釘を刺しておきました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_00.png"]
だ、誰のことだろう。
[p]
[voice storage="data1/ボイス/v_min6198.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょ、今日なに食べたい？　希望あれば材料買ってくけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_04.png"]
[voice storage="data11/ボイス/v_asa4363.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？　なんでもいいけど」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
ソーセージ以外なら。
[p]
[voice storage="data11/ボイス/v_asa4364.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……あれ？　もしかして、湊が作ってくれるの？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_min6199.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「せっかくの実家キッチンだからね。ここでやらなきゃ、いつ女を上げるんだって話じゃん？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[voice storage="data11/ボイス/v_asa4365.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わあ、楽しみだなあ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_nan6076.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「すみません。ブタください」
[p]
[voice storage="data1/ボイス/v_x026002.ogg"]
[cm]
[font color="#99ccff"]精肉店の主人[/font][r]「あ、おお、柳ヶ瀬さん家のお手伝いさん。何に使うんだい、焼き肉？　カレー？」
[p]
[voice storage="data1/ボイス/v_nan6077.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「儀式」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_08.png"]
名波さん、そんな名前の料理はありません。
[p]
[voice storage="data1/ボイス/v_y116002.ogg"]
[cm]
[font color="#99ccff"]鮮魚店のおかみ[/font][r]「ところで湊ちゃん、その人は彼氏？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa4366.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data1/ボイス/v_min6200.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「こ、この人は……前に話した幼馴染みの……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_10.png"]
[voice storage="data1/ボイス/v_y116003.ogg"]
[cm]
[font color="#99ccff"]鮮魚店のおかみ[/font][r]「ああ！　この子があの？　初恋の？」
[p]
[voice storage="data1/ボイス/v_min6201.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お、おばっ、おばちゃん声っ！　声、大きい大きい！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_17.png"]
[voice storage="data1/ボイス/v_x146002.ogg"]
[cm]
[font color="#99ccff"]青果店の隠居[/font][r]「なんんじゃい、この坊主が柳ヶ瀬の跡取りだって？」
[p]
[voice storage="data1/ボイス/v_min6202.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ち、ちがうって！　ちがうの、まだそんなんじゃないの！
[p]
[voice storage="data1/ボイス/v_min6202a.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちょ、待って、やめて、騒ぎ大きくしないで！　今が大事な時期なの！　温かく見守ってえええ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_15.png"]
ばたばた走ったり、わたわた振りまわされたり。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
ご年配とも友達みたいに接している湊は、折目正しい作法に捕われた僕らなんかより、よほど大人びて見えた。
[p]
[voice storage="data1/ボイス/v_y166001.ogg"]
[cm]
[font color="#99ccff"]女子学生[/font][r]「え……？　みな、と……？」その騒ぎを新たに聞きつけたのは、スカートの膝丈が東京の子たちより十センチほど長い、地元の学生グループだった。
[p]
[voice storage="data1/ボイス/v_y166002.ogg"]
[cm]
[font color="#99ccff"]女子学生[/font][r]「えええ！　うっそ、マジ湊じゃん！　帰ってきてたの！？」
[p]
[voice storage="data1/ボイス/v_min6203.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おおお、キヨちゃーん！　あ、カイホー！　わああ雨森もいるー！　え、なにソレみんな真っ黒ー！　ってか、めっちゃ部活ルックなんですけど、えー、なに部なに部？　軟式なに部？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_3_0_04"]
[voice storage="data1/ボイス/v_y166003.ogg"]
[cm]
[font color="#99ccff"]女子学生[/font][r]「軟式とかねーし、つかクロス持ってんじゃん、ラクロス以外ありえなくね？」
[p]
[voice storage="data1/ボイス/v_min6204.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「知ってるー！　ラクロスこーゆーんでしょ！　こーで、こんなで、すぽーんってやつでしょ！」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_3_2_04"]
[voice storage="data1/ボイス/v_y166004.ogg"]
[cm]
[font color="#99ccff"]女子学生[/font][r]「湊、相変わらず雑ー。つか、いつまでいんの？　みんな呼んでどっか行こうよ。あと合コンしようよ」なぜこの街のひとたちは老若男女問わず合コンにがっつくのか問題はさておき。湊の腕に抱きついてはしゃぐ、あの同窓生のきらきらした目を見れば分かる。素朴な田舎町の賑やかな教室が容易に想像できる。
[p]
[voice storage="data11/ボイス/v_asa4367.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊はこっちの学校でも人気者だったんですね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_nan6078.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「こっちの学校『では』」
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_05.png"]
[stopbgm]
[voice storage="data11/ボイス/v_asa4368.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
名波さんは独り言みたいにつぶやいた。独り言みたいだったから、僕は返事をしなかった。いまの学校では微妙に浮いてしまった感のある湊を、この旧友たちが知ったらどう思うだろう。もし僕の影を追いかけていなかったら、湊は今でもこの街で、誰からも愛されながら伸び伸びと輝いていたのだろうか。
[p]
[voice storage="data1/ボイス/v_nan6079.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「その脳天気な頭でも少しは理解してもらえた？」
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_00.png"]
[playbgm storage="data1/音楽/bgm32.ogg" time="5000"]
[voice storage="data11/ボイス/v_asa4369.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
不意の問いかけだった。いま名波さんははっきり僕を見上げていた。独り言ではなかった。
[p]
[voice storage="data1/ボイス/v_nan6080.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「なぜ私が、大蔵遊星という存在を快く思えないのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_04.png"]
[voice storage="data11/ボイス/v_asa4370.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_11"]
分かった。理解した。この街にいれば嫌でも気付く。僕自身、いま近しい考えに至っていたのだから。
[p]
[voice storage="data1/ボイス/v_nan6081.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「本当は逆恨みだってことぐらい分かってる。正直に言えば、湊お嬢様が慕うほどの相手がひどい人間であるはずないことだって、頭では理解してる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
[voice storage="data1/ボイス/v_nan6082.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「でも納得できない、口惜しい。もし大蔵遊星という偶像に惑わされてなければ、お嬢様はいまでもくだらない嫉妬や蔑視に晒されることなく、心穏やかでいられたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_05.png"]
[voice storage="data1/ボイス/v_nan6083.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あの浅ましいドカス共……！　ハッ、上流階級なんて糞くらえだよ。湊お嬢様はずっとここにいるべきだった。ずっと私たちの灰かぶり姫でいてほしかった」
[p]
[voice storage="data1/ボイス/v_nan6084.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「大蔵遊星のためにガラスの靴なんか履いて、お城の社交界へ飛びこんだのがいけなかったんだ」
[p]
[voice storage="data11/ボイス/v_asa4371.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「名波さん……僕は……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[voice storage="data1/ボイス/v_nan6085.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「謝ンじゃねえぞ？　オトコ女のインポテンツ野郎。おまえが謝ったら、お嬢様の必死な願いがいよいよ空虚で惨めなものになる。それだけは絶対に許さない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_08.png"]
[voice storage="data1/ボイス/v_nan6086.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「七愛は大蔵遊星が大嫌い。七回殺しても足りないぐらい。だけど──」
[p]
[voice storage="data1/ボイス/v_nan6087.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「──もう分かってる。本当はずっと前から分かってた」
[p]
[voice storage="data1/ボイス/v_nan6088.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あなたのことを想ってるときのお嬢様が、いちばん輝いてる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_04.png"]
その言葉を、名波さんは歯噛みするように絞りだした。
[p]
[voice storage="data1/ボイス/v_nan6089.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ダボが！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_09.png"]
そしてやり場のない憤りを片足に込めて、砕かんばかりに石畳をひと踏みした。
[p]
[voice storage="data11/ボイス/v_asa4372.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……同感です」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
謝ることを禁じられた僕は、せめて湊の美しさを讃えた。
[p]
[voice storage="data1/ボイス/v_nan6090.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「そう、奇遇……あなたも大蔵遊星が嫌いなの……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_08.png"]
[voice storage="data11/ボイス/v_asa4373.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[stopbgm]
[voice storage="data11/ボイス/v_asa4374.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いや、違いますよ？　僕が同意したのはそっちじゃなくて、湊がいちばん輝いてるのくだりですよ？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[voice storage="data1/ボイス/v_nan6091.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ハア～ア？　テメエごとき新参の脳天気チワワ野郎に、うちのお嬢様の何が分かるんだよ、あ？　チョーシくれてンじゃねえぞコラ。いわすぞコラ。ケツの穴にシジミ詰めて琵琶湖の底に沈めンぞコラ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_09.png"]
[playbgm storage="data1/音楽/bgm22.ogg"]
[voice storage="data11/ボイス/v_asa4375.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お、お手柔らかにお願いします、先輩」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_14"]
[voice storage="data1/ボイス/v_min6205.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お待たせー！　いやあ、ラクロスって難しいんだねえ……」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_09.png"]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[voice storage="data1/ボイス/v_min6206.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……うん？　どうしたの、ふたり。何この空気」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]
問われて、僕と名波さんは一瞬互いを確認した。それは世にいうアイコンタクトの一種だったかもしれない。
[p]
[voice storage="data11/ボイス/v_asa4376.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なんでもないよ。ちょっと湊の話をしてただけ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[voice storage="data1/ボイス/v_min6207.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え？　え？　どんな話？　私、なんか付いてる？」
[p]
[voice storage="data1/ボイス/v_nan6092.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お伝えするほどのことではありません。さあ、お嬢様、参りましょう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_00.png"]
[voice storage="data1/ボイス/v_min6208.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ええええっ、ちょっと待ってよ！　どこ？　ねえ、どこに付いてんの！　七愛ー！　ゆうちょー！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_07.png"]
黄昏どきの商店街を歩きながら、僕はあらためて来てよかったと思った。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
湊のことも、名波さんのことも、前よりずっと好きになれたから。
[p]
[voice storage="data1/ボイス/v_nan6093.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「うわーきめえ。なんかあの短小包茎の童貞野郎、こっち見てんだけど。なんか勘違いしてねえかアイツ。やっべ、見てる見てるムネ見てるキモいキモいキモい。あー肌腐るわぁー、あー通報してぇー」
[p]
[font size="5:5"]
[faceimg file="名波七愛/NAN_F_1_0_08"]
うん、まあ、相手はそうでもなかったみたいだけど。
[p]
[font size="24:24"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg22c.png"]
[stopbgm]
そのあと病院へ赴き、柳ヶ瀬の主人──湊のおじさんと数年来の再会を果たした。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
僕らは大いに歓迎され、面会時間ぎりぎりまで、二時間ぐらい話しこんだと思う。一升瓶が出てきたり、名波さんをメイド服に着替えさせたり、父の痴態を憂う湊の悲鳴が飛びかったり、およそ病室とは思えない賑やかな空間だった。
[p]
[voice storage="data11/ボイス/v_asa4377.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おじさん、すごく元気だったね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_min6209.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「思いだしたくない……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]
過労と心労と聞いていたけど、健常な湊の方がよほど憔悴していた。
[p]
[voice storage="data1/ボイス/v_nan6094.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「湊様の笑顔は、化学物質にも優る極上の向精神薬です。湊様が笑えば、泣く子もヘヴンです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_17.png"]
[voice storage="data1/ボイス/v_min6210.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私、ほとんど笑ってなかったけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_08.png"]
[voice storage="data11/ボイス/v_asa4378.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_08"]
そういえば湊はずっと振りまわされていた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[stopbgm]
[voice storage="data1/ボイス/v_x156001.ogg"]
[font color="#99ccff"]湊の父[/font][r]「おおお、遊星君！　久しぶりだなあ、本当に来てくれるとは！　いや、これはめでたい、酒を開けよう」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30c.png"]
[playbgm storage="data1/音楽/bgm20.ogg"]
おじさんは病床にありながら存外顔色もよく、比較的壮健そうに見えた。
[p]
[voice storage="data1/ボイス/v_x156002.ogg"]
[cm]
[font color="#99ccff"]湊の父[/font][r]「いやあ、娘が大蔵さん家のご子息に再会したという話を聞いてね。こりゃあ是が非でも好い仲になってもらおうと思ったわけだよ。めでたいめでたい、酒を開けよう」むしろ普通に元気だった。
[p]
[voice storage="data1/ボイス/v_x156003.ogg"]
[cm]
[font color="#99ccff"]湊の父[/font][r]「だはは、病人の頼みというのは断りにくいものだからな。君を連れてきてほしいと無茶を言って良かったかもだ。さあ、酒を開けよう」むしろ元気を持てあましていた。
[p]
[voice storage="data1/ボイス/v_x156004.ogg"]
[cm]
[font color="#99ccff"]湊の父[/font][r]「もしもし、母さんはいるか？　今日は大蔵さん家の坊っちゃんがそっちに泊まる、みんなで盛大なパーテーの準備をしてお迎えしなさい。せっかくだからこっちでも酒を開けよう」むしろ飲みたかっただけかもしれない。
[p]
[voice storage="data1/ボイス/v_min6211.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あああもう恥ずかしいなあ！　ゆうちょ、いいよ帰ろう。お父さん、明日は私ひとりで来るから！」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_3_0_15"]
湊はおじさんの一升瓶を奪ったり、僕の腕を引っ張ったりと、終始てんやわんやだった。
[p]
[voice storage="data1/ボイス/v_x156005.ogg"]
[cm]
[font color="#99ccff"]湊の父[/font][r]「はあ……うちは娘ばかり三人だから、一緒に朝まで酒を注ぎあえるような[ruby text="せがれ"]倅[/ruby]が欲しかったなあ。ちらっ？」おじさんは酒瓶を抱きながら、なぜか時折こちらを見ていた。
[p]
[voice storage="data1/ボイス/v_x156006.ogg"]
[cm]
[font color="#99ccff"]湊の父[/font][r]「ところで遊星君。話は変わるんだが、君は将来結婚したら、妻の父親をなんと呼ぶつもりだね。パパ？　ダディ？　ムサシ？　アッいけね、武蔵って俺の名前じゃん、だはは！」
[p]
[voice storage="data1/ボイス/v_min6212.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「七愛、あのおっちゃん黙らせて」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_3_1_05"]
[voice storage="data1/ボイス/v_nan6095.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「心の七愛はいつだって湊お嬢様のしもべ……だけど書面上の七愛は旦那様のしもべ。旦那様に解雇されたら、七愛はもうお嬢様のそばにいられない……」
[p]
[faceimg file="名波七愛/NAN_F_0_0_01"]
[voice storage="data1/ボイス/v_nan6096.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ああ旦那様、旦那様。晩酌でしたら、この卑しい雌犬めにお供させてください。煙草の吸殻はツーフィンガーで頂けばよろしいでしょうか」
[p]
[faceimg file="名波七愛/NAN_F_0_0_07"]
名波さんは手を擦りあわせて大いなる権力に迎合していた。
[p]
[voice storage="data1/ボイス/v_x156007.ogg"]
[cm]
[font color="#99ccff"]湊の父[/font][r]「ところで遊星君、娘とはどの程度まで進んだのかね」
[p]
[voice storage="data1/ボイス/v_min6213.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「コラ！」
[p]
[font size="30:30"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[faceimg file="柳ヶ瀬湊/MIN_F_3_1_05"]
[playse storage="data5/効果音/se105.ogg" channel="1"]
[voice storage="data1/ボイス/v_x156008.ogg"]
[cm]
[font color="#99ccff"]湊の父[/font][r]「ところで遊星君、湊の部屋の合鍵を渡しておこう」
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_min6214.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「オラ！」
[p]
[font size="30:30"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[faceimg file="柳ヶ瀬湊/MIN_F_3_0_05"]
[playse storage="data5/効果音/se105.ogg" channel="1"]
[voice storage="data1/ボイス/v_x156009.ogg"]
[cm]
[font color="#99ccff"]湊の父[/font][r]「ところで遊星君、合コンの予定があったら呼んでくれ」
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_min6215.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「オンドルァ！」
[p]
[font size="30:30"]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[faceimg file="柳ヶ瀬湊/MIN_F_3_2_05"]
[playse storage="data5/効果音/se106.ogg" channel="1"]
そして僕らは静かにしなさいと看護士さんに怒られた。
[p]
[font size="24:24"]
[fx kind="effect" motion="def"]
だけどいっぱい笑った。
[p]
[stopbgm]
あんなひとがお義父さんになったら、毎日家に帰るのが楽しくなりそうだ。いつか僕が大人になったら、ボーヌのワインで乾杯したいと思った。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/min05a.png"]
[voice storage="data11/ボイス/v_asa4379.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「でも、うん、この部屋はないね」
[p]
[playbgm storage="data1/音楽/bgm23.ogg"]
[voice storage="data1/ボイス/v_nan6097.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ないです」
[p]
[voice storage="data1/ボイス/v_min6216.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ごめんなさい」
[p]
[image layer=0 page=back storage="data2/画像/ev/min05b.png"]
柳ヶ瀬の家の湊の部屋には、とても子宝に恵まれそうなインテリアがいたるところに配置されていた。どう見てもおじさんの手引きによるルームメイクだった。
[p]
[voice storage="data1/ボイス/v_nan6098.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「旦那様の過保護にも困ったものです」待ってください名波さん。保護が過ぎると書いて過保護です。然るに「保護」と呼べるのでしょうか、これは。
[p]
[voice storage="data1/ボイス/v_min6217.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私、こんなの触りたくない。七愛、悪いけど片しちゃって」
[p]
[image layer=0 page=back storage="data2/画像/ev/min05b.png"]
[voice storage="data1/ボイス/v_nan6099.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ぎりぎりぎりぎり……！」名波さんは歯を噛みしめ、肌に爪を立て、必死の抵抗力で湊からの指示を無視していた。ああ、なるほど……柳ヶ瀬の旦那様から、片付けるなって命令されているのですね……。
[p]
[voice storage="data1/ボイス/v_min6218.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うわあーん、ムサシ最低やあああ！　多感な年ごろの娘の部屋に、こんなん撒きちらすなやあああ」
[p]
[image layer=0 page=back storage="data2/画像/ev/min05d.png"]
[voice storage="data11/ボイス/v_asa4380.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……愉快なお父さんだとは思うけどね」
[p]
[voice storage="data1/ボイス/v_min6219.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それはキミ、傍で見てるだけだから言えるんだって。一度アレの子になってみーって」
[p]
[voice storage="data1/ボイス/v_min6220.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あっ！　や！　べつにそんな、深い意味はないよ！　パパとかダディとかムサシ的な意味じゃなくてね！」僕は何も言ってないのに、湊は勝手に弁解を始めた。
[p]
[voice storage="data1/ボイス/v_min6221.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも、うん……ゆうちょとお父さんが一緒に並んでる朝食とか、ちょっと想像すると笑えるかもだね。ちらっ」
[p]
[image layer=0 page=back storage="data2/画像/ev/min05a.png"]
[voice storage="data11/ボイス/v_asa4381.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「や、そんな、見られても……」
[p]
[voice storage="data1/ボイス/v_nan6100.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ぎりぎりぎりぎりぎり！」名波さんの激しい噛み締めが、矛先とそのニュアンスを変えたような気がする。異なる種類の視線を双方向から浴びせられ、いろんな意味で居たたまれなかった。
[p]
[voice storage="data1/ボイス/v_nan6101.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「なに赤くなってんだテメエ。意識してんのか？　あ？　不能のくせに色気付いてんじゃねえよ童貞。んーだ、そのモジモジ。おまえ自分のこと可愛いと思ってんだろ。図々しいんだよ、ブサイク国のブサイク王子が」
[p]
[font size="5:5"]
[voice storage="data11/ボイス/v_asa4382.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「で、でも真面目な話、いいお父さんだと思うよ」
[p]
[font size="24:24"]
僕には実質的な意味での父がいないから、評価できる立場ではないかもしれないけど。
[p]
[voice storage="data1/ボイス/v_min6222.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そう？　じゃあ、ゆうちょがそう言うならそうなのかな」僕のしつこさに観念した態で、ようやく湊は認めた。本当はそんな面倒な手続きを踏まなくても、彼女がいま帰郷しているこ自体、親を大事に思っているいる何よりの証拠なのに。
[p]
[voice storage="data1/ボイス/v_min6223.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん……ありがと……」
[p]
[image layer=0 page=back storage="data2/画像/ev/min05b.png"]
[stopbgm]
[voice storage="data1/ボイス/v_min6224.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ありがとね、ゆうちょ。なんか……そう言ってもらって嬉しいな……」
[p]
[image layer=0 page=back storage="data2/画像/ev/min05c.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[voice storage="data11/ボイス/v_asa4383.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……湊？」なんだろう。家族が誉められれば嬉しいのは、それは、たぶん、誰だってそうだろうけど。いま疲れたように俯いてしまった湊の、この「嬉しいな」は、ごく一般的なそれと何かが違う気がした。
[p]
[voice storage="data1/ボイス/v_nan6102.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……！　……！」
[p]
[font size="30:30"]
名波さんは事情を分かってるみたいだ。左右非対称に歪めた不良少年みたいな顔で僕をにらみ、しきりに顎で命じていた。
[p]
[font size="24:24"]
[msgshow]
マンチェスター時代に少しだけ齧った、ハドラー先生の読唇術を試してみる。（行け。行けよオラ。おめえだよ。ボケッとしてんじゃねえよ、使えねえカスだな。とっとと湊様をお慰めしろや、クソが）慰めろ？　はて……どういうことだろう。よく分からないまま、僕は湊に声をかけた。
[p]
[voice storage="data11/ボイス/v_asa4384.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「元気ないね。なにかあった？」
[p]
[voice storage="data1/ボイス/v_min6225.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、なにが？　なにも？」
[p]
[image layer=0 page=back storage="data2/画像/ev/min05a.png"]
湊は顔を上げながら否定した。
[p]
[voice storage="data1/ボイス/v_nan6103.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ッ！　ッ！　ッ！　ッ！」
[p]
[font size="30:30"]
その後ろではいよいよ名波さんが玉の汗を飛ばして、激しく頭をモッシュ＆シェイキングしていた。
[p]
[font size="24:24"]
[msgshow]
（行け！　行け童貞！　私はもうさんざん慰めてる、あまりに慰めすぎて正直もはや新鮮味がねえ。今日はおまえの番だ、行け童貞！）
[p]
[voice storage="data11/ボイス/v_asa4385.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、っと……」
[p]
[voice storage="data11/ボイス/v_asa4386.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊……ひょっとして、おじさん元気に見えたけど……本当は、危ない状態、とか……？」
[p]
[voice storage="data1/ボイス/v_nan6104.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「（訳：慰めろッつってんだよ！　ムサシ殺してどーすんだダボが！）」
[p]
[playse storage="data5/効果音/se023.ogg" channel="1"]
[fx kind="effect" file="effect/effect01" motion="横衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se105.ogg" channel="1"]
名波さん方面からティッシュの箱が飛んできた。不正解だったらしい。
[p]
[voice storage="data1/ボイス/v_min6226.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「違う違う違う！　それはほんと違う！」
[p]
[image layer=0 page=back storage="data2/画像/ev/min05d.png"]
いつの間にかまた俯いていた湊が、ふたたび顔を上げて否定した。
[p]
[voice storage="data1/ボイス/v_min6227.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たはは、紛らわしかったね、ごめんごめん」
[p]
[image layer=0 page=back storage="data2/画像/ev/min05c.png"]
[voice storage="data1/ボイス/v_min6228.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そーゆんじゃなくてさ、んーとね、んー……」
[p]
[image layer=0 page=back storage="data2/画像/ev/min05b.png"]
湊は微笑を絶やさず、深刻にならない言葉を探しているみたいだった。
[p]
[voice storage="data1/ボイス/v_min6229.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うちのムサシ、最近ちょっとディスられ気味だったからさ。そういうの耳に入ってくるたび、なんかこう、もにょっとした気分になってたんだよね」
[p]
[voice storage="data1/ボイス/v_nan6105.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……」名波さんがむっつり頷いた。正解。これが湊の懸案事項らしい。そういえば、近ごろ柳ヶ瀬運輸の経営が芳しくなく、徐々に内外からの突き上げが増してきたという噂には覚えがあった。
[p]
[voice storage="data1/ボイス/v_min6230.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ああいう気性のひとだから心労なんて無縁だと思ってたけど、意外と繊細だったのかなあ。それか──」──それか、あるいは、彼ほど豪胆の者でさえ胃を痛めるほど、柳ヶ瀬運輸は危機的状況に追いこまれているのか。とは、誰も口に出さなかった。久しぶりに会ったおじさん、だいぶ痩せてたもんね。それも言えなかった。
[p]
[voice storage="data1/ボイス/v_min6231.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「景気がどーとか、株価がこーとか、そういう難しいことは正直ぜんぜん分かンないんだけどさ」みんなで黙っていたら、ぽつりぽつりと湊が喋りはじめた。
[p]
[voice storage="data1/ボイス/v_min6232.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私の知ってるお父さんは、毎日朝早くから夜遅くまで仕事して会社おっきくして、地域活性がどーこーで地元のひとたちに愛されて……っていう、そういうひとなんだよね」
[p]
[voice storage="data1/ボイス/v_min6233.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そりゃさ、私の知らないとこでは、お父さんのせいで損しちゃったひととか、大変な目に遭っちゃったひととか、いるとは思うんだあ」
[p]
[voice storage="data1/ボイス/v_min6234.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そういうひとらが怒ったり文句言ったりするのは、まあ、仕方ないんだろうなーって思うよ？　でもさ」
[p]
[voice storage="data1/ボイス/v_min6235.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんも関係ないうちのクラスの子とかがさ、私のことはまだしも、お父さんの会社を面白半分に悪く言ったりするのはさ……」湊はそこで言葉を切って、代わりにたっぷり溜息を吐いた。ちょっとコミカルに肩を落として、すっくと立ちあがる。
[p]
[voice storage="data1/ボイス/v_min6236.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まーいいや、湿っぽい話は。ね、なんかお腹すかない？」
[p]
[image layer=0 page=back storage="data2/画像/ev/min05a.png"]
それで彼女は終わろうとしていた。
[p]
[voice storage="data1/ボイス/v_min6237.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お姉ちゃんたち、下でまだ食べてると思うから──」
[p]
[voice storage="data11/ボイス/v_asa4387.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊は立派なひとになるよ」だから僕が終わらせなかった。
[p]
[voice storage="data11/ボイス/v_asa4388.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「『不幸も不条理も、いずれはその大きさに比例して自らの糧となる』。だから、立ちはだかる障害や困難が大きいほど、僕らは成長できるんだ」古い友人の受け売りだけど。かつて彼が僕へ贈ったように、僕も誰かへ贈りたかったのかもしれない。
[p]
[voice storage="data11/ボイス/v_asa4389.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「立派なひとになる湊を、僕はいつもそばで見守っていたい」
[p]
[voice storage="data1/ボイス/v_min6238.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」
[p]
[voice storage="data1/ボイス/v_min6239.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……うん。見てて。がんばる」
[p]
[image layer=0 page=back storage="data2/画像/ev/min05c.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=0 page=back storage="data2/画像/bg/bg22d.png"]
それからほどなくして、僕たちは眠りに就いた。新鮮な感動や興奮が次々と訪れた、めくるめく一日。旅の疲れは結構溜まっている。眠るのが惜しくてまだまだ夜更かししたい気持ちもあったけれど、早く眠ればその分、明日は長くなるから────おやすみなさい、夜の向こうの立派なひとびと。
[p]
[stopbgm]
[voice storage="data1/ボイス/v_nan6106.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ぎりぎりぎりぎり……！」
[p]
[faceimg file="名波七愛/NAN_F_0_0_09"]
[playse storage="data5/効果音/se124.ogg" channel="1"]
ちなみにこれは、名波さんが寝ていた僕の首を絞める音です。
[p]
[cm]
[cm]
[layopt layer=13 page=fore visible=false]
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
[jump storage="scenario/本編/Y08_04A.ks" target="*MAIN"]
