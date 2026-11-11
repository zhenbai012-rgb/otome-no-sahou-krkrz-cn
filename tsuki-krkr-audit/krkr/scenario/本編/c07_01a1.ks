; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"服の上からじゃ測れない君のセクシー\"|\"７月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/C07_01A2.ks" target="*MAIN"]
[endif]
[eval exp="1"]
[endif]
[if exp="Q.AVG_SceneOnSkip==1"]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
[layopt layer=1 page=fore visible=false]
[position layer=2 page=fore left=465 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[position layer=3 page=fore left=1140 top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
[position layer=5 page=fore left=815 top=740]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]
[position layer=6 page=fore left=140 top=740]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_01.png"]
[layopt layer=7 page=fore visible=false]
[playbgm storage="data1/音楽/bgm13.ogg"]
[endif]
[eval exp="0"]
[voice storage="data11/ボイス/v_asa1238.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「はい、かしこまりました。皆様に同行してプールへ向かいます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
それがルナ様のためにもなると考え、丁寧に返事をした。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
[image layer=5 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
[voice storage="data1/ボイス/v_lun3128.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そこまで堅苦しくなくていい。君は普段からみんなと仲がいいのだから、普通に楽しんできてくれればいいんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa1239.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、かしこまりました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun3129.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「理解してくれたのか、判断が難しい返事だな……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
言葉通り、ううんと唸りながらルナ様は難しい顔をしていた。そんな僕の主人とは逆に、他の三人のお嬢様方は顔を明るくしてくれた。
[p]
[voice storage="data1/ボイス/v_ufj3101.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「オホホホ。ルナの許可も出たことですし、今日は一日、朝日を私がお借りしますわ。なんならそのまま、スイスへ連れてかえってもよろしくてよ」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=3 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_3_1_04.png"]
[playse storage="data5/効果音/se122.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz3127.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「駄目ですよ、ユーシェ。私の大切な友人が、そんな遠くへ行ってしまうなんて我慢できません。滅多に会えなくなってしまいます」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=6 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_m_3_2_05.png"]
[playse storage="data5/効果音/se122.ogg" channel="2"]
[voice storage="data11/ボイス/v_asa1240.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、ユルシュール様、瑞穂様、両腕を奪われては電話が掛けられません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
お国柄ってわけじゃないだろうけど、ユルシュール様は、気に入った相手とのスキンシップを図るのがお好きみたいだ。
[p]
[stopse channel="1"]
昔は隣に並ぶ程度だった瑞穂様も、いつの間にかユルシュール様に影響されてくっつくように。筋肉や身体つきに違和感を持たれて、性別バレしないかとても怖い……。
[p]
[stopse channel="2"]
[voice storage="data1/ボイス/v_min3045.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「水着。水着。わ、私も新しいの買おうかな。去年買ったやつだから形は古くないと思うけど、うううぅー。ううぅー。うううぅー！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
唯一の味方の湊はなにか葛藤してる。後でこっそり、プールでのフォローを頼めると……いいなあ。
[p]
[cm]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_05.png"]
[voice storage="data1/ボイス/v_min3046.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うう、緊張してきた。よぅしやるぞー！　やったんぞー！」
[p]
[voice storage="data1/ボイス/v_lun3130.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はは、妙に張り切ってるな。まあ他に客がいるとすれば、それなりの資産家の連中だ。新しい出会いでも期待してるのか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data1/ボイス/v_min3047.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そんなの、イラネ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_08.png"]
じゃあどうして気合い入ってるのか、という説明は特になかった。
[p]
[stopbgm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg27a.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[position layer=3 page=fore left=$right top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_03.png"]
[position layer=5 page=fore left=$center top=0]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_02.png"]
[position layer=6 page=fore left=$left top=0]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_01.png"]
[voice storage="data1/ボイス/v_ufj3102.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「新宿を見た時も思いましたけど、渋谷の人の多さには驚きを超えて呆れを覚えますわ」
[p]
[playbgm storage="data1/音楽/bgm51.ogg"]
今日も歩いて目的地まで散策。そんな中、ユルシュール様は顔を顰めていた。
[p]
[voice storage="data1/ボイス/v_ufj3103.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「チューリッヒもジュネーヴも、道路には多くの人が行き交い、毎日賑やかです。だけど、どうしてでしょう、品位というものが感じられませんわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_03.png"]
[voice storage="data11/ボイス/v_asa1241.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「旧市街のような建物がないからでしょうか。この地域が発展し始めてからの歴史は、まだ５０年程度しかありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3128.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そういえばユーシェは京都贔屓でしたね。地元の人間としては嬉しいです」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_04.png"]
[voice storage="data1/ボイス/v_ufj3104.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「ですわ！　京都に比べて、風情が感じられないのですわ！　発展の中にも、歴史を感じられてこその風情ですわ！　瑞穂もそう思いますわよね？」
[p]
[voice storage="data1/ボイス/v_miz3129.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私は故郷の町並みを愛しているけど、東京の景色も嫌いではないんです。この近代的な風景の中にも、学ぶべきところは沢山あるでしょう？」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_04.png"]
[voice storage="data1/ボイス/v_ufj3105.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうかもしれませんけど、それでも覚えるこの違和感はなんですの？　んー……あ、わかりましたわ。景色とそこを歩く人々が融合していないことにちぐはぐさを覚えたのですわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_03.png"]
[voice storage="data1/ボイス/v_ufj3106.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今も人とすれ違う度に視線を感じるのですけど、どうして日本人は海外の人間を珍しそうに見るんですの？　それと私たちが話しかけた時もすぐに緊張します。世界的な都市という自覚を持って欲しいですわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_02.png"]
[voice storage="data1/ボイス/v_ufj3107.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「世界の色々な都市を回りましたけど、日本ほど外国人慣れしていない国も珍しいですわ。私たちの地元と、それほど外国人の歩いている比率は変わらないはずなのに」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
周囲を日本人に囲まれて、ユルシュール様は度胸があるなあ。万が一、絡まれた場合のことを考えて、周囲の目線には気を使った。
[p]
[voice storage="data1/ボイス/v_ufj3108.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それとこの街は臭いですわ。この臭いだけは、恐らく一生慣れませんわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_05.png"]
あー、と僕も瑞穂様も湊も頷いた。それぞれ思うところがあったらしい。
[p]
[image layer=5 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_00.png"]
[voice storage="data1/ボイス/v_miz3130.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ユーシェは鼻が特に良いですからね」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_02.png"]
[voice storage="data11/ボイス/v_asa1242.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうでしたか。では地下鉄などは特に……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_ufj3109.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですわ。臭いのせいで、私は地下鉄に絶対乗らないことにしましたの。そうですわ、帰ったらルナに臭いのことで文句を言ってやりますわ。普段好きなように言われている借りを返さなくてはなりませんもの」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
ユルシュール様が張りきってる。ルナ様も容赦ないから、返り討ちにあわないといいけど。でもユルシュール様が話題を振ってくれたお陰で、もうすぐ目的地だ。あまり皆様に時間を感じさせずに辿りつけたと思う。だけどあと少しのところで、それまで無口だった湊が突然声を出した。
[p]
[voice storage="data1/ボイス/v_min3048.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、布屋さんだ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[voice storage="data1/ボイス/v_ufj3110.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「布？　生地ですの？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_00.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_0_00.png"]
生地と聞くと、目を輝かせてしまうのが僕たち服飾生だ。ここは以前、湊と出会った布屋。
[p]
[voice storage="data1/ボイス/v_min3049.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ね、テキスタイルで生地集める授業あったよね？　私まだ全然調べてないし、ちょっとだけ寄らせてもらってもいい？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]
[voice storage="data1/ボイス/v_miz3131.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「もちろん構いません。私は、生地の名称や種類に関する知識が、まだまだ浅いですから」
[p]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
[voice storage="data1/ボイス/v_ufj3111.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私も構いませんわ。逆に長居しすぎないよう、注意しなくていけませんわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_04.png"]
お嬢様方が頷いたなら、当然僕に異論はない。プールで遊ぶ前に、軽く趣味と実益を兼ねた買い物をする形になった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg29a.png"]
でも実際に行ってみれば、他のお嬢様方より僕の方がよほど楽しんでいた。
[p]
[playbgm storage="data1/音楽/bgm12.ogg"]
ユルシュール様は珍しそうに一フロア毎にゆっくり回っている。瑞穂様は店員さんに生地のことを尋ねたりしていた。そんな中、僕は一人でルナ様のデザインを思いだして、それに合う生地を探していた。このフロアには、ベルベットもシルクサテンもシルクのタフタもある。どれも品質が良くて、肌触りがとてもいい。ああー……この上品なサテンでルナ様がデザインしたドレスを作ったらぴったりだろうなあ……色も豊富だしこの質感たまらないなあ……接着芯もいいのを選ばないと……そうだ、裏地も見に行こう。
[p]
[voice storage="data1/ボイス/v_min3050.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょ？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_01.png"]
[voice storage="data11/ボイス/v_asa1243.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「きゃっ！」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
自分の世界へ入りこんでいたところに声を掛けられて、思わずびくっと震えた。というよりも、いま一番落ちこむべきところは、またしても女用の声で自然に悲鳴を出してしまったことで……ああ。
[p]
[playse storage="data5/効果音/se826.ogg" channel="2"]
[voice storage="data1/ボイス/v_min3051.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょ？　どうしたの？　いま横から見てたら、警官が見たら不審に思われる表情浮かべてたけど」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
今まで気付かなかったけど、どうやら僕は生地を見てると陶酔してしまう、悪い癖があるみたいだ。人前で恥ずかしい顔を晒さないように気を付けよう。
[p]
[voice storage="data11/ボイス/v_asa1244.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめん、なんでもないよ。なに？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3052.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、てかここだと、普通に話した方がいっか。ごめんね、私がゆうちょって呼んだから。敬語の方がいいよね」
[p]
[image layer=5 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[voice storage="data11/ボイス/v_asa1245.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んー、ユルシュール様と瑞穂様に見つかる可能性を考えたら、その方がいいかも。ごめんね、気を使わせて。ああ違う、申し訳ありません、湊様に気を使わせてしまって」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3053.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、逆だってば。朝日に気を使ってあげられなくて、ずっと謝らなくちゃと思ってて。私、事情を知ってて助けてあげなくちゃいけない立場なのに、つい一緒に泳げるのを楽しみにしちゃって……」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_03.png"]
[stopse channel="1"]
あれ、そんなこと気にしてたんだ。もしかして、屋敷を出てから無口だったのは、それで落ちこんでたのかな。
[p]
[stopse channel="2"]
[voice storage="data1/ボイス/v_min3054.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ごめんね。朝日からメールを貰わなかったら、今でも浮かれてたかもしれない。水着なんて、やだよね心配だよね怖いよね。い、今からでも、私が強引に行き先変えちゃおうか？」
[p]
[image layer=5 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]
[voice storage="data11/ボイス/v_asa1246.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうしていただけると、大変助かるのですが……水着だとバレる危険性は高いですし。ただ予約はしてしまいましたし、予定を変えるとルナ様やユルシュール様がなんというか……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3055.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まあ私と瑞穂は朝日が全裸でもゆうちょだって気付かなかったし、腰にパレオさえ巻いとけばバレないとは思うけど」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_02.png"]
[voice storage="data11/ボイス/v_asa1247.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それはさすがに。体に違和感があると思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3056.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いや違和感なかった。全然気付かなかった。素で疑わなかった」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_01.png"]
あれ、そうなの？　それじゃ僕大丈夫なの？　それはそれで問題があるけど、バレることに比べたら目はつぶれる。
[p]
[playse storage="data5/効果音/se1010.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1248.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「では大人しくしていれば、意外と大丈夫だったりするのでしょうか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3057.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「意外とっていうかぜんぜん大丈夫だと思うけど。だけどそれでも、私が気を使ってあげられなかったことは謝らなくちゃと思って」
[p]
[image layer=5 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]
[voice storage="data11/ボイス/v_asa1249.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことで謝らないでください。元々は自分の勝手で女性のふりをしているのですし」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
湊の顔の角度がやや俯きがちになったから、自分のことで落ちこませてはいけないと思い彼女を慰めた。
[p]
[stopse channel="1"]
でも湊はまだ顔を上げられずに戸惑っていた。それなら話題を別のものに変えて、喜ばせてあげる方向にシフトしたいけど……湊が喜ぶことって言うと？朝日として対応してもらうことを湊から提案してもらった手前、周りに聞こえないよう、彼女の耳元までそっと口を近づける。
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_3_0_06.png"]
[voice storage="data11/ボイス/v_asa1250.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕も湊とプールに行くの、久しぶりだから楽しみだよ」
[p]
[font size="18:18"]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3058.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えっ」
[p]
[font size="24:24"]
[image layer=5 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_07.png"]
湊が顔を上げてくれた。それで充分。僕は自分の口元を湊の耳元から遠ざけた。
[p]
[image layer=5 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_17.png"]
[voice storage="data11/ボイス/v_asa1251.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「少し不安でしたけど、湊様が外見上は大丈夫だと言ってくれました。何より味方として居てくれるから、もう心配はしていません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min3059.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆう……ううん、朝日。ありがとう」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_00.png"]
[image layer=6 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_3_2_04.png"]
[voice storage="data1/ボイス/v_miz3132.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ……どうしました？　なんだか二人で楽しそうに話して……」
[p]
[voice storage="data1/ボイス/v_ufj3112.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あらなんですの？　湊も朝日を自分のメイドにしようと狙っていたんですの？」
[p]
[cm]
[image layer=5 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
[voice storage="data1/ボイス/v_min3060.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そのとおりじゃあああー！」
[p]
[cm]
[position layer=5 page=fore left=690 top=0]
[image layer=5 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
[playse storage="data5/効果音/se114.ogg" channel="1" loop="true"]
[position layer=5 page=fore left=-640 top=0]
[image layer=5 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_3_0_14.png"]
[image layer=5 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_s_3_2_14.png"]
[position layer=5 page=fore left=390 top=0]
[image layer=5 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_s_3_2_14.png"]
[playse storage="data5/効果音/se108.ogg" channel="1"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data1/ボイス/v_miz3133.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「きゃーっ」
[p]
[image layer=6 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_s_3_2_09.png"]
[cm]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_14.png"]
[playse storage="data5/効果音/se114.ogg" channel="1" loop="true"]
[position layer=5 page=fore left=840 top=0]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_14.png"]
[position layer=6 page=fore left=640 top=0]
[image layer=6 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_s_3_2_09.png"]
[playse storage="data5/効果音/se108.ogg" channel="1"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data1/ボイス/v_ufj3113.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「なんですのーっ！？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_08.png"]
[cm]
[position layer=3 page=fore left=940 top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_08.png"]
[position layer=5 page=fore left=740 top=0]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_14.png"]
[position layer=6 page=fore left=540 top=0]
[image layer=6 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_s_3_2_09.png"]
[position layer=3 page=fore left=840 top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_08.png"]
[position layer=5 page=fore left=640 top=0]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_14.png"]
[position layer=6 page=fore left=440 top=0]
[image layer=6 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_s_3_2_09.png"]
二人の首に腕を回して、湊はエレベーターへの移動を促した。もう元気いっぱいだ。
[p]
[cm]
[image layer=5 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_s_3_0_18.png"]
[voice storage="data1/ボイス/v_min3061.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「よーし、やる気出てきた！　今日はいっぱい泳ぐぞー！　１０ｋｍ泳ぐ！」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj3114.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そういう本格的なのは他所でやって欲しいですの」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
[voice storage="data1/ボイス/v_min3062.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「へへ、フォローしてもらっちゃった。えへへへ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_19.png"]
[voice storage="data1/ボイス/v_ufj3115.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そして今度はどうしてにやにやしているんですの？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_08.png"]
これで全員、心置きなく楽しめると思う。あとは水着選びと、更衣室に注意かな。
[p]
[cm]
[stopbgm]
[image layer=11 page=fore storage="data2/画像/ev/ufj04a.png"]
[layopt layer=3 page=fore visible=false]
[facehide]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj3116.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「朝日ー。喉が乾きましたわ。ジュースをいただきたいですわー」
[p]
[playbgm storage="data1/音楽/bgm52.ogg"]
[voice storage="data11/ボイス/v_asa1252.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ただいま」
[p]
[playse storage="data5/効果音/se102.ogg" channel="2"]
[voice storage="data1/ボイス/v_ufj3117.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日ー。体が固くなっていますわー。肩を揉んでいただきたいですわー」
[p]
[voice storage="data11/ボイス/v_asa1253.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「かしこまりました。それでは失礼いたします」
[p]
[playse storage="data5/効果音/se102.ogg" channel="2"]
[voice storage="data1/ボイス/v_ufj3118.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日ー。今すぐジャンメール家へ仕えていただきたいですわー」
[p]
[voice storage="data11/ボイス/v_asa1254.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「駄目です」
[p]
[playse storage="data5/効果音/se156.ogg" channel="1"]
[stopse channel="2"]
肩を揉みながら毅然と拒否した。ユルシュール様は残念でもなさそうに、ふうと小さなため息をついた。
[p]
[voice storage="data1/ボイス/v_ufj3119.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「たとえノリでも、朝日の承諾を得たという既成事実ができれば無理やり連れて帰りましたのに。残念ですなあ」
[p]
[voice storage="data11/ボイス/v_asa1255.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ユルシュール様なら、日本語を間違えながらそうおっしゃるだろうと思っていました。ですからもったいないお話であっても、お断りさせていただきます」
[p]
[voice storage="data1/ボイス/v_ufj3120.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「まあいいですの。そのくらい素っ気ない方が、落とした時の喜びは大きいですわ。まるであのモンブランを踏破したかのように」
[p]
[voice storage="data1/ボイス/v_ufj3121.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その忠誠心が私に注がれると思えば、今はどんなに頑なであろうと許してあげますわ。卒業後が楽しみですわ、オーッホッホッホ」
[p]
[stopse channel="1"]
申し訳ありません、卒業後にお会いする時は男として別人になっていると思います。仲良くしてください。
[p]
[voice storage="data1/ボイス/v_ufj3122.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日がパートナーになってくれるのなら、使用人ではなく、対等な立場でも構いませんわよ？」
[p]
[voice storage="data11/ボイス/v_asa1256.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……それはまた私には過ぎたご提案ですが、いち使用人と対等に付き合うのは、ご実家の皆様から色々と言われてしまうのでは？」
[p]
[voice storage="data1/ボイス/v_ufj3123.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「問題ありませんわ。朝日が私のお兄様と結婚すればいいのですわ」
[p]
[fx kind="effect" motion="フラッシュ点滅2"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj3124.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですわっ！？」
[p]
[font size="29:29"]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[voice storage="data11/ボイス/v_asa1257.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「も、申し訳ありません……驚きのあまり、肩を揉む力が入りすぎてしまいました」
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_ufj3125.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「よ、よろしくてよ……話題が唐突すぎて、今のは私にも非がありましたから……」
[p]
[voice storage="data1/ボイス/v_ufj3126.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも悪い話ではないと思いますわよ。伯爵家である我がジャンメール家の一員となれるんですのよ？　朝日が家族になるのでしたら、私も大歓迎ですわ」
[p]
[voice storage="data11/ボイス/v_asa1258.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえあの、あまりに現実味がなさすぎて、どう返答すれば良いものか非常に困っているのですが」
[p]
[voice storage="data1/ボイス/v_ufj3127.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「困る必要ありませんわ。それともジャンメール家の一員となることに抵抗でも？」
[p]
[stopse channel="1"]
いえ、家柄ではなく性別の問題です。
[p]
[voice storage="data11/ボイス/v_asa1259.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええと、ユルシュール様に紹介していただいたとしても、私の素性が明らかになれば、ご家族がお許しになられないのでは？」
[p]
[voice storage="data1/ボイス/v_ufj3128.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「お兄様は私と同程度に日本贔屓なのですわ。清楚で貞淑で夫に従い家に尽くす大和撫子を妻に迎えたいと常々から口にしてるのですわ」思わずプールで泳ぐ瑞穂様に視線を向けてしまった。僕より彼女を勧めるべきだと思う。
[p]
[voice storage="data1/ボイス/v_ufj3129.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「瑞穂を見ているのでしたら、あの子は男性が苦手ですわよ？　お互いの顔を潰さないためにも、兄に紹介なんてできませんわ」あ、それもそうか……だからって僕を紹介されても困るけど。
[p]
[voice storage="data1/ボイス/v_ufj3130.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日なら条件に合致すると思いますの。美人で、清楚で、家事もこなして……そして私の仕事のパートナーになってくれるのでしたら言うことなしですわ」
[p]
[voice storage="data11/ボイス/v_asa1260.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「せ、せっかくのお話ですが、まだ恋人のことは考えたことがありませんので……」
[p]
[voice storage="data1/ボイス/v_ufj3131.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうですの。少し残念ですけど、その気になったらいつでも言えばいいですわ。今日の夜、家族の写真を見せるから私の部屋へ来なさい」
[p]
[voice storage="data11/ボイス/v_asa1261.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」まるでその気はないけど、呼びつけられたら拒否はできない。とりあえず頷くだけ頷いておいた。
[p]
[voice storage="data1/ボイス/v_ufj3132.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もしそれが現実になれば、家族の中に朝日という味方ができるのですけど……」
[p]
[voice storage="data11/ボイス/v_asa1262.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」ご家族の仲がよろしくないのですか？なんて聞けない。危ない危ない。せめてもう少し遠まわしに「味方とはどういうことですか？」「ご家族のお話を聞いてもいいですか？」。このあたりで……ううでも、図々しいかなあ。
[p]
[voice storage="data1/ボイス/v_min3063.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おーい、湖の妖精！」
[p]
[font size="36:36"]
そして考えがまとまらない内に、湊から声を掛けられてしまった。ユルシュール様の意識もそっちへ向いた。
[p]
[font size="24:24"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_min3064.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「泳がないのー？　妖精と対戦したいんだけどー！」
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/zzz04a.png"]
湖の妖か……湊はここへ来た時から、ずっと泳いでるのにも関わらず元気だった。
[p]
[voice storage="data1/ボイス/v_ufj3133.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「妖怪相手に戦うほど馬鹿ではありませんの。沈められてしまいますわ」
[p]
[voice storage="data1/ボイス/v_min3065.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ヘイヘイ！　ピクシー、びびってるー！」
[p]
[voice storage="data1/ボイス/v_ufj3134.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うるさいですわ半魚人」湊なりに僕とユルシュール様を離して、性別がバレないように少しでも気を使ってくれたのかな？　いや、あれは単に遊び相手が欲しいだけかも。本当は僕も湊と泳ぎたい気持ちはあるんだけど、パレオが濡れて体のラインが出たら本末転倒だからそれはできない。ていうかあの……そうじゃないと困るんだけど、未だに誰からも疑いを掛けられないのは……いやこれは現状を考えれば喜ぶべきだ。ヘコんだりしたら罰が当たる。変装完璧。超嬉しい。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/zzz04b.png"]
[voice storage="data1/ボイス/v_miz3134.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日もまだプールへ入っていないけど、泳がない……それとも泳げない？」
[p]
[cm]
[voice storage="data11/ボイス/v_asa1263.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「あ……は、はい。泳げません。ですからプールは……はい、遠慮させてください。申し訳ありません」いっそのことプール恐怖症くらいにしたいけど、それだと桜屋敷の浴槽だって似たようなものだしなあ。水嫌いってわけにもいかない。
[p]
[voice storage="data1/ボイス/v_miz3135.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「泳ぎなら教えてあげようか？　私、距離を泳ぐのは自信ないけど、速さならそこそこ出せるから」
[p]
[voice storage="data1/ボイス/v_min3066.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、うん。水の抵抗がなければ私と互角に泳げたかもだね！　あ、でもあの、朝日は、うん、無理はしない方がいいかも。ほらあの、私たちレベル高いから。朝日も気を使っちゃうしね」
[p]
[voice storage="data1/ボイス/v_miz3136.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう？」必死になってフォローしてくれてる……ありがとう湊。冗談でも水を浴びせられないようにしないと。
[p]
[voice storage="data1/ボイス/v_miz3137.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日と一緒に泳ぎたかったから、少し残念……だけど、選んだ水着が朝日に似合って良かった。とってもかわいい」
[p]
[voice storage="data11/ボイス/v_asa1264.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます。湊様も瑞穂様もよくお似合いですよ」
[p]
[voice storage="data1/ボイス/v_min3067.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そっ！　そおかな？　あは、あははは似合ってるかな。お世辞でも嬉しいや！」
[p]
[voice storage="data1/ボイス/v_miz3138.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私も朝日と同じ水着を買って、おそろいにすればよかった……」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg30a.png"]
いま着ている水着は、瑞穂様が選んでくれたものだった。引っかかりがないからとても心配だったけど、最後の手段とばかりに、肌へ直接瞬間接着的なものでパッドをくっつけた。後で僕は痛い思いをするはずだ。
[p]
[cm]
正直、試着の時は泣きそうだったけど、長めのパレオだけは絶対条件として断固譲らなかったのと、途中で覗こうとする瑞穂様を湊が防御してくれたから、意外とあっさり乗りきることができた。むしろ問題だったのは更衣室……こっちは湊が恥ずかしがって、僕はトイレに行く振りをして、お嬢様方と時間をずらした。ついでにトイレで着替えを済ませた。だけど帰りにもう一度着替えはあるわけで……ああ気が重い。お嬢様方より先に居なくなるわけにはいかないし。早くこの修羅場から脱出したい……ここは地獄だ。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_ufj3135.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「はあー、今日は楽しいですわ。ここは楽園ですわあ」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/ufj04b.png"]
[voice storage="data11/ボイス/v_asa1265.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「はい……とても楽しいです」
[p]
[voice storage="data1/ボイス/v_ufj3136.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「これで朝日が私と一緒にスイスへ来てくれれば、もっと楽しいですわあ」
[p]
[voice storage="data11/ボイス/v_asa1266.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません、それは無理です」プールに入れないからユルシュール様と一緒にいる。そうしたら勧誘されて断りつづける。その繰りかえしだ。
[p]
[voice storage="data1/ボイス/v_min3068.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うー。てか朝日さ。ずっとユーシェの体触って……てか揉んでるよね」
[p]
[voice storage="data1/ボイス/v_miz3139.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうだ！　私もプールサイドで一休みしようかなあ！」
[p]
[voice storage="data1/ボイス/v_ufj3137.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「こういう日が続くと優雅で良いですわね。次は海にも行きたいものですわ」夏は僕にとって辛い季節だなあ。特に今年は色々と神経を削られそうだ。
[p]
[cm]
[stopbgm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=11 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[layopt layer=0 page=back visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C07_01A2.ks" target="*MAIN"]
