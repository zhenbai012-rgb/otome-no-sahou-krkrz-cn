; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"メイド・イン・アイドル\"|\"７月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H07_01C.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg30a.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
[playse storage="data5/効果音/虫・セミ02（複数）.ogg" channel="1" loop="true"]
青い空にセミの声が響く。夏も盛りで、日焼け止めをせずに外に出られないほど日差しが強い。夏服とはいえ、さすがに暑いなあ……あまり汗はかかない方だけど、胸パッドから汗がにじんで、お腹の方まで伝ってしまう感じがする。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopse channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
この一夏で、かなり体重が落ちそうだな……と思いながら歩いていると、外出していた八千代さんが帰ってきた。
[p]
[voice storage="data1/ボイス/v_yat0184.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「お疲れ様です、小倉さん」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa1389.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お帰りなさい、八千代さん。食事は外でとられたんですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_yat0185.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「いえ、学院の食堂は夏休みは閉まっていますから。厨房を借りてもいいかしら？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa1390.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、そんなこともあろうかといつでも作れるように準備しておきました。少しお時間をいただけますか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_yat0186.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「お言葉に甘えたいところだけれど、あなたが仕えているのはルナ様なのですから。私のために、小倉さんの時間を使うのは……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data11/ボイス/v_asa1391.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は大丈夫です、みんなと協力してお仕事は終わっていますから」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
桜小路のメイドさんたちは、言うまでもなく優秀だ。八千代さんの教育が行き届いている……彼女は根っから先生に向いてるんだと思う。
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_07.png"]
[voice storage="data1/ボイス/v_yat0187.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……じゃあ、お願いね。その前に、シャワーを浴びさせてもらってもいいですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa1392.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「今日は暑いですからね。私はそのあいだに、お食事を準備しておきます」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_yat0188.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「少し見ていない内に、見違えていくものですね……お尻を叩いていた頃が懐かしいです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_04.png"]
八千代さんは自分の手を見つめる。僕は叩かれてもいないのに、お尻がひりひりするみたいな感覚に襲われる……って、そんな性癖に目覚めちゃいけない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=7 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
[playse storage="data5/効果音/se649a.ogg" channel="1"]
八千代さんの昼食を用意したあと、僕もシャワーを浴びようかと考えていると……ポケットの中の携帯電話が震えた。
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1393.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、朝日です」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun0727.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今、瑞穂との話が終わった。部屋に戻ってきてくれるか」
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data11/ボイス/v_asa1394.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「かしこまりました。あの、シャワーを浴びてからで良いでしょうか？」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_lun0728.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が見ていないあいだに、そんなに汗だくになるようなことをしたのか？　破廉恥だな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1395.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、掃除をしてたんですっ！」
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_19"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
そして、八千代さんの食事を作ってた……とは言わなかった。八千代さんは遠慮がちにしていたから。
[p]
[voice storage="data1/ボイス/v_lun0729.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「電話口で大きい声を出すな、きんきんする。シャワーを浴びるなどというから、からかってみたくなっただけだ。じゃあ３０分待つから来い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[stopse channel="1"]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
電話が切れる。ルナ様もほんとにイタズラ好きだな……あんなこと言われたら、初心な女の子みたいにあたふたしてしまう。
[p]
[stopse channel="1"]
……シャワーか。僕も、シャワー浴びてきたら？　なんて言う日が来るのかな……メイド服を着てるとまるで現実味がないけれど。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopbgm]
３０分と言われたので、急いでシャワーを浴びることにした。ただでさえ、他の人に見られるわけにはいかない。暑くてもかつらは気にならないけど、伸ばした分の髪が汗で首に張り付いてしまっていたから……さっと流すと、物凄く気持ちよかった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg08a.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
二階に上がって、ルナ様の部屋にお邪魔する。ルナ様はこの短い空き時間にも、デザイン画を一枚描き終えていた。
[p]
[voice storage="data1/ボイス/v_lun0730.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「時間通りに来たな。その辺りは、君の美徳と言っていいところだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1396.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます、ルナ様。瑞穂様とは、どんなお話をされていたんですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_lun0731.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「端的に言うなら、君はやたら瑞穂に気に入られているらしい。モデルとして借りたいと言われた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1397.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……私をですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_lun0732.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私からすれば、瑞穂のデザインする服は和の意匠を取り入れているから、本人が着るのが一番良いと思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun0733.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だが、瑞穂は朝日に着せることをイメージすると作業が捗ると言ってきた。それで、君を借りたいと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1398.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はあ……そ、それは光栄ですが。私はルナ様のお世話をするためにここにいるのですから、ここを離れるわけにはいきません」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
ルナ様には恩がある。僕が瑞穂様を尊敬しているのは確かだけど……借りたい、といわれて簡単に頷くわけにはいかない。
[p]
[voice storage="data1/ボイス/v_lun0734.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君もいっぱしのメイドらしいことを口にするようになったものだ。初めはどうなるものかと思ったが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun0735.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかしユーシェならともかく、瑞穂から頼まれてはな。一考もせずに突っぱねるわけにいかない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1399.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ということは……ルナ様は、私が瑞穂様の所に行った方が良いとお考えなのですか」
[p]
[faceimg file="朝日/ASA_F_5_0_11"]
[voice storage="data1/ボイス/v_lun0736.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「デザインの仕上げまでの期間だけだ。君が足りない要素だと言うなら、それを欠いた瑞穂のデザインに勝ってもあまり嬉しくない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun0737.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それに……実際に、瑞穂が持ってきた絵を見て分かった。初めはふざけているのかと思ったが、実に面白い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
ルナ様は机の上にある絵……おそらく、瑞穂様の置いていったデザイン画を見やって笑う。そこには雲を掴もうとする者が持つ、鋭い光が宿っていた。……瑞穂様の絵を評価しながら、同時に対抗心を燃やしている。その微笑みを見ると、僕の心まで震わされるような気がした。
[p]
[voice storage="data1/ボイス/v_lun0738.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「一応君の意志を聞いてからということで、返事は保留したが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun0739.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「瑞穂のデザインが私より良かったときは、君をモデルにする。ショーの舞台に立ってもらうぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1400.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですか、私がモデル……ありがとうございます、そのような大任を……って」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[stopbgm]
[voice storage="data11/ボイス/v_asa1401.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えぇーーーっ！」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_15"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
限界まで振り絞った声が出る。ルナ様はそれを予想していたようで、耳を塞いで涼しい顔をしていた。
[p]
[playbgm storage="data1/音楽/bgm20.ogg"]
[voice storage="data1/ボイス/v_lun0740.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あまり大きな声を上げるな、誰かが心配してやってきたらどうする。まあ、私は君が狼藉を働いたと言うがな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[stopse channel="1"]
それは立場が逆じゃないかと思ったけれど、全然それどころじゃない……思考がまとまらない。瑞穂様が、デザイン画のモデルとして僕を……という話だったのに。もしデザインが通ったら、僕がショーに……ぶっちゃけありえない。
[p]
[voice storage="data1/ボイス/v_lun0741.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「和を現代風にアレンジ……などという前衛的な発想は、原宿系の一つのジャンルとして存在していた。今は廃れてしまっているがな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
ルナ様はそういう服装もちゃんとチェックしてるんだ……だからこそ、今のモードを意識したものが自然に作れるんだろう。
[p]
[voice storage="data1/ボイス/v_lun0742.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかしトラディショナルな和の要素は、ワンポイントならトップデザイナーも取り入れている。瑞穂が作ろうとしているものもそれに近い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun0743.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちゃんと計算して、勝ちに行けるデザインを考えている。その周到さには、私も感じるものがある」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun0744.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何より私のメイドに目を付けて、アイドルに仕立て上げようという不敵な発想が気に入った」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
あ、アイドル……やっぱりそうなんだ。僕はそこで、どうしてこんなことになったのか合点がいった。瑞穂様はアイドル衣装の要素を取り入れた斬新な着物で賞を取ったことがある……つまり、一番の得意分野で勝負をかけようとしているんだ。
[p]
[voice storage="data11/ボイス/v_asa1402.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いいんですか？　今までのルナ様なら、簡単に許可を出されるとは思えませんが……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_lun0745.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が嫌がりながらアイドルになる過程を見てみたいからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1403.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「これ以上無く単刀直入に言われた！」
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_17"]
[playse storage="data5/効果音/se136.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0746.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから精一杯嫌がれ。恥辱にのたうち回りながら日本一のアイドルに上り詰めてみせろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1404.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「話が大きくなりすぎですっ！　ぼぼっ、ぼっ……」
[p]
[faceimg file="朝日/ASA_F_5_0_33"]
[stopse channel="1"]
動揺のあまり、『僕にはそんなの無理』と言いかけてしまった……久しぶりに自分が男だと思い出す。
[p]
[voice storage="data1/ボイス/v_lun0747.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「暴君？　名君と言ってもらおう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1405.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぼ、暴君だなんて……私は、そ、そうです。冒険と言おうとしたんです」
[p]
[voice storage="data1/ボイス/v_lun0748.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「冒険などはしていない。私は勝つ見込みがあると思ったから、瑞穂の意見を聞いてやることにしただけだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
ショーに勝ち負けはないけど、ファッション業界の関係者が多く訪れる以上は、良い物を出して注目を浴びるに越したことはない。学院の生徒たちの中で一番の注目を得ようとするくらいの気持ちがあってこそ、デザイナーという職業が現実味を帯びてくる……そう思えてくる。
[p]
[voice storage="data1/ボイス/v_lun0749.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェと湊のデザインは……まあ、君が関わらなければ大化けはないだろうしな。その辺りはシビアに見ているつもりだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1406.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私が……ですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_lun0750.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君にはそういうところがある。人に影響を与えて、感化させるところが……瑞穂もそうだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun0751.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……私も君を雇ってから、丸くなったと言われる。主人と従者は価値観が似ることもあるが、私はそうはならないと思っていたのにな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
何だかすごく褒められてる……ルナ様がこんなに僕に甘いなんて、もしかして午後からは雷雨だろうか。
[p]
[voice storage="data1/ボイス/v_lun0752.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何か実に失礼なことを思い浮かべただろう……罰を与えたいところだが、まあいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun0753.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「瑞穂に私と話した内容を伝えてやれ。部屋を訪問することを許可する」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa1407.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……ありがとうございます、ルナ様」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_lun0754.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いいから早く行け。私の気が変わらないうちにな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
ルナ様は意地悪そうに笑うと、軽く手を振って退室を命じる。僕は深く一礼して、主人の部屋を辞した。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[playse storage="data5/効果音/se246.ogg" channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg06a.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
[stopse channel="1"]
ルナ様の部屋から廊下に出てくると、そこには北斗さんの姿があった。
[p]
[voice storage="data11/ボイス/v_asa1408.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「北斗さん、ごきげんよう。瑞穂様はお部屋にいらっしゃいますか？」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_hok0038.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ええ、部屋でデザインを描かれています」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data1/ボイス/v_hok0039.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「お嬢様に何か御用でしたら、お訪ねになって良いと思いますよ。朝日なら大歓迎でしょう」
[p]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa1409.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます。北斗さんは何をなさってるんですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_hok0040.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「私ですか。先程までは廊下の窓から見える、空を流れる雲を眺めておりました」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
[voice storage="data1/ボイス/v_hok0041.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ある部族に、雲の形を見て吉凶を占う方法を学んだのです。私はその部族から『闘う鳥』と呼ばれていました」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_02.png"]
北斗さんの好きなインディアンの話かな……闘う鳥って、闘鶏だろうか。ちょっと違うか。
[p]
[voice storage="data1/ボイス/v_hok0042.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ちなみに雲は、幸運の訪れを予兆していました。我が主人に朗報が訪れるやもしれないと」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data1/ボイス/v_hok0043.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「その運び手は、朝日……もしや、あなたですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa1410.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい……朗報ということになるでしょうか。凄いですね、北斗さん」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_hok0044.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「私はウソをつきません。というより、私が占いを学んだ部族がウソをつかないのですが」
[p]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
静かに微笑みつつ、誇らしげに言う北斗さん。僕には彼女と同じくらい誇りに思えるルーツがないから、うらやましいと感じる。
[p]
[voice storage="data1/ボイス/v_hok0045.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「それでは……私は少し外に出てきます。お嬢様に会ったらよろしくお伝えください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
北斗さんは一礼すると、コツコツと靴音を立てて歩いていった。
[p]
[layopt layer=2 page=fore visible=false]
僕も機会を見つけて、男の格好をしなきゃな……と思う。北斗さんと服装を交換したってことにしたら、男のかっこうでも言い訳が立つだろうか。でもそれがルナ様たちに受け入れられたら、僕は男の格好してても、女の子にしか見えないってことになるんじゃ……。
[p]
[voice storage="data11/ボイス/v_asa1411.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……深く考えないことにしよう」
[p]
[faceimg file="朝日/ASA_F_5_0_31"]
どうやったら男らしくなれるんだろう、と真剣に悩み始める。卒業した後に、僕はちゃんとメイド服を脱げるんだろうか……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg06a.png"]
瑞穂様の部屋の前に行く前に、身なりをちゃんと整える。エプロンもおかしくないし、かつらもずれてないよね……よし。
[p]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0239.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい。朝日ですか？　そのノックのしかたは」
[p]
[layopt layer=3 page=fore visible=false]
[voice storage="data11/ボイス/v_asa1412.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、は、はい……朝日です。瑞穂様、入ってもよろしいですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[stopse channel="1"]
[playse storage="data5/効果音/se245.ogg" channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg11a.png"]
[playbgm storage="data1/音楽/bgm04.ogg"]
[stopse channel="1"]
瑞穂様が答える前にドアを開けて、僕を部屋に招き入れてくれた。彼女の部屋は先月から、要望通りの和風の内装に変えられている……畳敷きの床の間は、僕の目には新鮮に映った。
[p]
[voice storage="data1/ボイス/v_miz0240.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私と朝日の仲で、今さら何を言っているのですか。都合が悪いことなど、あるわけがないでしょう？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa1413.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「すみません、瑞穂様。でしたら、次からはお伺いを立てず……というわけにもいきませんし」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_miz0241.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふっ……相変わらず真面目ですね、朝日は。私も人のことは言えませんが……似たもの同士ですね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
ぎゅっ、と両手で僕の手を握ってくる瑞穂さま。あったかいなぁ……それに、いい匂いがする。
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
これは僕も使ったことがあるシャンプー、『紅椿姫』の香りだ。彼女の艶のある長い黒髪には、一番適していると思う。
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa1414.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂様は、デザイン画を描かれていたんですよね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_miz0242.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい、かなり煮詰まってきました。もう少しなのですが、決め手が足りなくて」
[p]
[voice storage="data1/ボイス/v_miz0243.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ですから、あなたの顔が見たいと思っていたんです。朝日の姿を見ると想像がふくらみますから」
[p]
[image layer=3 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
だから嬉しそうなのか……そんな顔を見せられると、僕まで嬉しくなってしまう。瑞穂様は僕の顔を見て、視線を下げて足下までを見る。その目は真剣そのものだった。
[p]
[image layer=3 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa1415.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの……ルナ様から聞きました。瑞穂様が、私をモデルにデザインをしたいって言ってくれていること」
[p]
[faceimg file="朝日/ASA_F_5_0_23"]
[voice storage="data1/ボイス/v_miz0244.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……そ、そうだったの。そうよね、ルナの性格なら後回しにはしないわね」
[p]
[image layer=3 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa1416.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は初め思ってもみないことで驚きましたが……ルナ様は面白いとおっしゃっていました」
[p]
[faceimg file="朝日/ASA_F_5_0_20"]
[voice storage="data1/ボイス/v_miz0245.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう言ってもらえると嬉しいけれど……ルナの絵には、私のデザインはまだまだ及ばないと思っています」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
僕から見てもルナ様のセンスはひとつ抜けている。瑞穂様は洋裁が専門ではないのに、努力で差を縮めているとは思うけど……一歩届かないという印象だ。けれど、洋装を基準にしたらという話になる。和装についての造詣の深さ、創作のセンスは、瑞穂様に追随する人はフィリア学院にはいないだろう。
[p]
[voice storage="data1/ボイス/v_miz0246.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私は……正直なことを言うと、笑われてしまいそうなのですが……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa1417.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「遠慮なさらずおっしゃってください。私は絶対に笑ったりはしません」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_miz0247.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありがとう。私は……実を言うと……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
いつも凛としている瑞穂様が、今日は一段と恥ずかしそうにしてる……不謹慎だけど、それを可愛いと思ってしまう自分がいる。
[p]
[voice storage="data1/ボイス/v_miz0248.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日はアイドルになる素質がある。だから、私自身の手でプロデュースしたいって思っているの」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa1418.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですか、私をアイドルに……プロデュース……」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[stopbgm]
[voice storage="data1/ボイス/v_miz0249.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「具体的には私の作った衣装を着て欲しいんです。あなたを見ているとインスピレーションが泉のように湧いてしまって……もう、止められないんです」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[cm]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1419.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「むむ無理ですっ！　わ、私はアイドルなんて全然その、あの、ほら大根足ですしっ」
[p]
[faceimg file="朝日/ASA_F_5_0_33"]
[playbgm storage="data1/音楽/bgm22.ogg"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz0250.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「いいえ、あなたは完璧よ。出会ってから数ヶ月、私はずっと朝日を見てきたからわかるわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz0251.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「もしＫＹＴ４８に入ったとしても、２年はセンターを維持できる……それくらいの逸材だと、私は確信している」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
だんだん、瑞穂様の目が……据わっているというか、何というか。乙女なんだけど、ちょっと行き過ぎた乙女というか……。
[p]
[playse storage="data5/効果音/se153.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0252.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ちなみに私が応援している南部いくらさんは、順位的には二桁後半だったんだけれど、前回の人気投票では大きく票数を伸ばしたのよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz0253.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「自分で言うのもなんだけど、私には先見の明があると思う。もちろん、朝日を多くの男性の視線に晒すことには抵抗はあるけれど……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz0254.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「アイドルには女性ファンも居る。そう、例えば私。私を朝日の最初のファンにして欲しいの」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[stopse channel="1"]
瑞穂様は僕の肩に手を置いて、きらきらした目で見つめてくる……睫毛がすっごく長いし、透き通った瞳だけど、ほんのちょっぴり怖かったりもする。
[p]
[voice storage="data1/ボイス/v_miz0255.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……はっ。ご、ごめんなさい……つい、熱が入ってしまって……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[playbgm storage="data1/音楽/bgm04.ogg"]
[voice storage="data11/ボイス/v_asa1420.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ……瑞穂様は、本当にアイドルがお好きなんですね」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_miz0256.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「言い訳の言葉もないわ。どう見ても、好き以外の何でもないものね……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
すっかり瑞穂様はしゅんとしてしまう。そして、僕の目を気にするように、控えめに見やってきた。
[p]
[voice storage="data1/ボイス/v_miz0257.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……率直に言って、朝日はアイドルが好きな人をどう思う？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa1421.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は……そうですね。特定の芸能人を追いかけたりはしないですけど」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
[voice storage="data11/ボイス/v_asa1422.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも、好きなものには深く入り込んで、それしか見えなくなることがあります。そういうものがあった方が、楽しいですよね」
[p]
[faceimg file="朝日/ASA_F_5_0_08"]
僕だってそれこそ、瑞穂様がアイドルグッズを集めるのと同じくらい熱心に、有名デザイナーの情報やデザインを蒐集していた。
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
そして憧れを抱いて、自分もデザイナーになりたいと考えて……壁にぶつかった。初めて見つかった自分の好きなことにおいては、僕は凡才だった。
[p]
[voice storage="data1/ボイス/v_miz0258.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
つい、自分のことを考えてしまった。僕は本当にデザイナーに近づけているんだろうか……そんな考えが、頭の隅を過ぎったから。
[p]
[voice storage="data11/ボイス/v_asa1423.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「弱気はいけないと分かっています。でも、好きなことを職業にするのは難しいなと思ってしまって」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_miz0259.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうね……本当に難しい。時々、辛くなることもあるわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz0260.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それでも、一度夢に見てしまったから。夢を捨てれば、私が私で無くなってしまうわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa1424.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[stopbgm]
ここに来る前に、りそなと話したことを思い出す。夢を見てしまったから、夢のためにここに来た。……瑞穂様も、皆も同じだ。持てる力をすべて一つの場所に傾けて、夢を実現させようと努力している。
[p]
[playbgm storage="data1/音楽/bgm41.ogg"]
[voice storage="data11/ボイス/v_asa1425.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ありがとうございます、瑞穂様。今の話を聞いて、初心を思い出すことが出来ました」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_miz0261.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「い、いいえ……そんなこと。私の動機には、少し不純なところもあるから……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa1426.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「不純なんてことありません。アイドルの衣装を作るなんて、凄いじゃないですか」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data11/ボイス/v_asa1427.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂様が作った服なら、私は着てみたいです」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_miz0262.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……本当に？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
最初は想像も出来なかったけど、瑞穂様に協力したい気持ちはある。ルナ様も認めた彼女の実力なら、素晴らしいものが出来るはずだ。
[p]
[voice storage="data11/ボイス/v_asa1428.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「メイドに二言はございません。それに拒否したら、ルナ様に叱られてしまいますし」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_miz0263.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありがとう……朝日。ルナにもお礼を言わないといけないわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz0264.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「アイドルをイメージした衣装というだけでは、学校のコンテストに出せないと思っていたから……可能性を認めてくれただけで、十分に嬉しいわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa1429.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私はルナ様のメイドですが、同時に瑞穂様のお友達です。心ゆくまで、デザインの仕上げにお付き合いします」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_miz0265.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ああ……幸せです。この感激を今すぐデザインにしたいのだけど、その前に……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz0266.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、楽に出来る服装に着替えてきてくれる？　長丁場になりそうだから」
[p]
[image layer=3 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
これから、僕に着せることを想定したアイドル衣装がデザインされるのか……何かドキドキしてきた。衣装を着ることになったら、完璧に演じきらなければいけない。瑞穂様の考える、アイドルの理想像を。そして、瑞穂様がデザインをする過程を見ることで学ぶことも多いはずだ。それが僕の夢に近づくことでもあると思うと、迷いが晴れていくように感じた。
[p]
[cm]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" clear="def"]
[layopt layer=3 page=fore visible=false]
[stopbgm]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/H07_01C.ks" target="*MAIN"]
