; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"ショウほど素敵な商売はない\"|\"８月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/U31_02B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="bg/月切り替わり画面_08月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/ufj31a.png"]
[facehide]
[voice storage="data12/ボイス/v_ufj33047.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「やる気出ませんわー……」ユーシェは今日もベッドでぐったりとしていた。これは……どう励ましたものだろう。何も言葉が思い浮かばない。
[p]
[voice storage="data12/ボイス/v_ufj33048.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「やる気ー……」
[p]
[voice storage="data12/ボイス/v_ufj33049.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「出ませんわー……」同じ言葉を二度繰りかえすほどやる気が出ないんだ。
[p]
[playbgm storage="data1/音楽/bgm03.ogg"]
だけどその気持ちはわかる。理解できてしまう。今回ばかりは仕方ないと思ってしまう。先週、コンクールに落選したときもぐったりしていた。でも今回はぐったりの性質が違う。傍から見れば同じに見えるかもしれないけど、ユーシェと付きあって、なおかつぐーたら好きのりそなを見てきた僕だからわかることがある。前回は「やってられませんわー」のぐったりだった。それは自分自身というよりも、外的な何かに向けて放つ抗議であり、悔しいというよりもやるせなさが前面に出ているものだった。今回は「コテンパンにやられましたわー」のぐったりだ。ダメージの主原因が自身にあることを認めている。今まで私は何をやってきたんでしょうという悔恨の念が見える。……確かにスイス旅行だったり、僕に愛情をねだったり、ルナ様ほどに真剣だったかと聞かれれば、多分に反省すべき点はあるかもしれない。じゃあさぼっていたのかと聞かれれば、そんなわけでもない。過剰に愛をねだる日はあっても、その次の日は普段の倍のデザインを描いたし、スイスにいてさえ、昔の私室を使ってデザイン画を描いていた。それでも形としてこう、結果が出てしまうと……なんとも声を掛けづらい。僕は丁寧に言葉を選ぶ必要があった。つまりは、今日の昼に起こったのはこんな出来事だ。
[p]
[stopbgm]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
[position layer=2 page=fore left=$right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
[position layer=3 page=fore left=465 top=0]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_2_04.png"]
[faceimg show="true"]
[position layer=7 page=fore left=140 top=0]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_1_02.png"]
[voice storage="data12/ボイス/v_min33017.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ユーシェー」
[p]
[playbgm storage="data1/音楽/bgm10.ogg"]
声を掛けてきたのは湊だった。りそなと二人だ。
[p]
[voice storage="data12/ボイス/v_ufj33050.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんです？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"]
[voice storage="data12/ボイス/v_min33018.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「デザインの方はどう？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_2_02.png"]
[voice storage="data12/ボイス/v_ufj33051.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「まだ……テーマすら決まっていません……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
[voice storage="data12/ボイス/v_min33019.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、あ。ごめ、別に急かしてるわけじゃないんだ。たは、たはははは。ごめんね、私、無神経で」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
いいえ、とユーシェは首を横に振った。何故なら湊たちは、この夏休みの終盤まで、尋ねてこないのが不思議なほど見守っていてくれたから。
[p]
[voice storage="data12/ボイス/v_min33020.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「デザインなんてビカーッと降りてこないと、そうそう描けるもんじゃないよね。いや私、その辺は得意な分野じゃないし、わかってあげられなくて申し訳ないんだけどさ」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
[voice storage="data12/ボイス/v_ufj33052.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「気を使わなくても構いません。とはいえ、湊のそんな優しさに救われるのも確かですけど……遅れているのは事実ですから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_03.png"]
[voice storage="data12/ボイス/v_res33004.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「じゃあ私は優しくないこと言いますね。やることなくて暇なんですけど」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_09.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_05.png"]
[voice storage="data12/ボイス/v_ufj33053.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「モンデュッ」
[p]
[font size="30:30"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
りそな、なんてことを……ユーシェが思わず、オーマイガ的な自国語を口にしちゃうレベルだ。
[p]
[font size="24:24"]
[voice storage="data12/ボイス/v_sbj33005.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お嬢様、しっかり。水を飲めば落ちつくでしょう。さ、かぶせますよ」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[faceimg file="サーシャ/SBJ_F_0_0_05"]
[voice storage="data13/ボイス/v_asa33022.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「サーシャさん、やめてあげてください。ユルシュール様が風邪を引いてしまいます」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data12/ボイス/v_res33005.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「今までミナトンとアイス食べてたんですけど『そういえば夏休みの間、ぜんぜん製作やってないけど大丈夫かね？』という話になりまして」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_03.png"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_res33006.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「聞けばルナちょむの班は、型紙も引いて、もう仮縫いまで進んでるらしいじゃないですか。来週には縫製に入るみたいですよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_06.png"]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_08.png"]
[voice storage="data13/ボイス/v_asa33023.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「仮縫いまで……型紙はどなたが担当したのでしょう？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data12/ボイス/v_res33007.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ルナちょむが自分で引いたと言ってました。他の班員の手伝いやアドバイスを受けつつ、みたいですが」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_01.png"]
出来を見ていないからなんとも言えないけど、もし自分で納得のいく型紙を引けたのなら、さすがはルナ様と言いたい。苦手分野だろうと挑戦を怠らない、勇敢なひとだ。
[p]
[voice storage="data12/ボイス/v_res33008.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それと比べて、私たちはいつまで待機してればいいんですか。いや別に、やることならいくらでもあるんですが、夏休みも製作するものだと思っていたので、肩透かしを食ったと言いますか」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_09.png"]
[voice storage="data12/ボイス/v_res33009.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「打倒ルナちょむなのですから、いい作品でなければ意味がないのは理解できます。でも授業が始まってからでは時間の制限も生まれるし、夏休みを有効活用した方が、丁寧な縫製ができたんじゃありませんかね」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_03.png"]
[voice storage="data12/ボイス/v_sbj33006.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あらやだ、なんて真っ当な製作進行。この子、何一つ間違ったこと言ってないわ」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_07"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_05.png"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data12/ボイス/v_ufj33054.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「あうっ！　ああうっ！」
[p]
[playse storage="data5/効果音/se135.ogg" channel="2" delay="300"]
りそな、もうやめてあげて。正論すぎて、反論できる余地のないユーシェが、心のダメージで死んじゃう。そんな心配をする僕の目を見て、りそなはふうと溜息をついた。
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_08.png"]
[voice storage="data12/ボイス/v_res33010.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いえ、年下で経験も浅い私が何を言ってるんだというのはわかりますよ。だけど、ミナトンも朝日もあなたの従者さんも優しいじゃないですか」
[p]
[voice storage="data12/ボイス/v_res33011.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ゼロからものを創りだすことをするには、よりいいものを求めたらキリがないと思います。どこかで他人が線引をしないと」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_03.png"]
[stopse channel="1"]
[stopse channel="2"]
[voice storage="data13/ボイス/v_asa33024.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それはユルシュール様も重々承知のはずですが、昨年もそれで苦しんだもので……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data12/ボイス/v_min33021.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ルナに勝とうとして、一切の妥協を排除してたみたいだもんね。あの頃はユーシェがピリピリして大変だったよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]
[voice storage="data12/ボイス/v_sbj33007.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「そういえば湊お嬢様の親切を無碍にしたこともあったわね。あの時はごめんなさいね、時間がないと人間って余裕がなくなっちゃって」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_06.png"]
[faceimg file="サーシャ/SBJ_F_0_0_05"]
[voice storage="data12/ボイス/v_res33012.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「でもそれは、こっちにも降りかかってくることですよね？　デザインが遅れれば遅れるだけ、私たち縫製組の時間が圧迫されて、苦しむことになるんですよね？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_05.png"]
とうとうユーシェは近くにあった椅子に倒れこんだ。見るに偲びず、僕はりそなの口を押さえてしまった。
[p]
[layopt layer=2 page=fore visible=false]
[playse storage="data13/効果音/se034.ogg" channel="1"]
[cm]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_09.png"]
[voice storage="data12/ボイス/v_res33013.ogg"]
[font color="#99ccff"]大蔵りそな[/font][r]「ふごー」
[p]
[voice storage="data13/ボイス/v_asa33025.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そういった現実は、本人が一番自覚していると思います。まだ三ヵ月はありますし、どうか今日はここまででお許しください」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[cm]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_01.png"]
手の中の妹がこくこくと頷くので解放してあげた。その間、ユーシェはサーシャさんが介抱してあげていた。
[p]
[voice storage="data12/ボイス/v_res33014.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「言いすぎたみたいなので謝っておきます。まだ新米の一年生が生意気言ってすみませんでした」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_03.png"]
[voice storage="data12/ボイス/v_ufj33055.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いいえ、いいんです……りそなの言っていることは全て事実ですから……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
[voice storage="data12/ボイス/v_ufj33056.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですが来月中……いえ、来月末までは時間をください。本当に、迷惑をかけて申し訳ないのですけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_03.png"]
[voice storage="data12/ボイス/v_min33022.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「大丈夫だよ、いざとなれば、朝日が神業立体裁断で時間を短縮してくれるから」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
湊の言葉にそんな意味はないだろうけど、なるほど、ユーシェが苦労した分の時間の短縮は恋人の僕が、か。それはこちらのやる気に繋がるかもしれない。
[p]
[voice storage="data12/ボイス/v_min33023.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ま、産みの苦しみは一番辛いというし、ユーシェのデザインに希望を載せて待っていてあげよう」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_00.png"]
[voice storage="data12/ボイス/v_ufj33057.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うう、湊は本当に良い子……スイスへ来た時は、心ゆくまでチーズフォンデュを我が家で食べてください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
[voice storage="data12/ボイス/v_sbj33008.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ごめんなさいねえ。うちのお嬢様ったら、末っ子だから甘えん坊で」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_04"]
心のダメージは負ったけど、ユーシェ自身の口から締め切りを設定できたのは良かったのかもしれない。湊のフォローもあったから、チーム内が不和になったわけでもないし。このメンバーは意外と噛みあってる。
[p]
[voice storage="data12/ボイス/v_res33015.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「まあ本格的にヤバくなってきたら、私ではなく、ミナトンの従者に、締め切りまでの日数を一日ずつ数えさせますから」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_09.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_05.png"]
[voice storage="data12/ボイス/v_ufj33058.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「イヤああああーっ！」
[p]
[camera gmode1="square" gtarget1="position" gfade1="out" gtime1="infinity" gcycle1="25" gx1="10" gy1="0" gz1="0"]
[font size="36:36"]
[camera gmode1="square" gtarget1="position" gfade1="out" gtime1="0" gcycle1="25" gx1="10" gy1="0" gz1="0"]
[voice storage="data12/ボイス/v_min33024.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、それは、主人の私でも怖いなあ……たははは」
[p]
[font size="24:24"]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg31c.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[position layer=8 page=fore left=1240 top=0]
[image layer=8 page=fore storage="data3/立ち絵/名波七愛/nan_l_0_0_08.png"]
[layopt layer=7 page=fore visible=false]
[image layer=11 page=fore storage="data2/画像/bg/bg23a.png"]
僕も想像するだけで恐ろしかった。毎日、食事中、入浴中、寝る前に名波さんがやってきて「あと○日」と呟かれたら、どれだけの恐怖だろう。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg07d.png"]
あ、だからこの場に名波さんはいないんだ。湊が気を使ってくれたのかな。彼女は相手が主人と同格でも、たとえばりそなが正論を口にしたら、乗っかってきそうだから。
[p]
[cm]
[fx kind="effect" motion="def"]
[layopt layer=11 page=fore visible=false]
[layopt layer=8 page=fore visible=false]
ちなみにりそなの従者はお兄様が用意した女性なので、この場にはいない。彼女はむしろ監視の意味合いが強く、桜屋敷にも同居せず、学院には自宅から通いでやってくる。
[p]
[voice storage="data12/ボイス/v_ufj33059.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うう……自分のせいとはいえ、デザインでこれほど苦しむことになるなんて……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
[voice storage="data12/ボイス/v_min33025.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うーん、このままじゃ今日はデザインどころじゃなさそうだ。あ、それじゃ気分転換にカフェでも行こうよ」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_06.png"]
[voice storage="data12/ボイス/v_res33016.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それならいっそ私たちだけで遠出しますか？　朝日も自由な姿になれますし」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_00.png"]
[cm]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_s_3_1_07.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]
[voice storage="data13/ボイス/v_z0033001.ogg"]
[font color="#99ccff"]湊＆ユルシュール[/font][r]「えっ！」
[p]
[font size="36:36"]
りそなの提案は抜群の効果だった。今の今までどん底に落ちこんでた人間から、途端に明るい声が生まれた。
[p]
[font size="24:24"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_17.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_17.png"]
危険な部分はぼかしているけど、りそなの言ってることは僕にとっても嬉しい。思わぬところで男として外を歩ける。それはユーシェにとって何よりも喜ばしいことみたいだ。蛇に呑みこまれた蛙みたいな顔してたのに、自力で蛇のお腹から這いでてきて、しかも蛙から大黒天に進化したレベルの変化だ。
[p]
[voice storage="data12/ボイス/v_res33017.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「というかこの面子なら、離れたら普通に話していいんじゃないですか。敬語いりませんよ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_01.png"]
[voice storage="data13/ボイス/v_asa33026.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、はい、場所を変えたら……今はやめておきますが」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data12/ボイス/v_res33018.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「まあそれもそうですね。で、どうしま――」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_02.png"]
[cm]
[image layer=3 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_s_3_1_14.png"]
[voice storage="data12/ボイス/v_min33027.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いいこと言ったよりそな！」
[p]
[position layer=3 page=fore left=340 top=0]
[image layer=3 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_s_3_1_14.png"]
[playse storage="data5/効果音/se108.ogg" channel="1"]
りそなの提案は回答を聞くまでもなかった。喜色満面の湊がりそなの手を握った。
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_01.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_14.png"]
[voice storage="data12/ボイス/v_min33028.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いい！　それいい！　そうしよう！」
[p]
[voice storage="data12/ボイス/v_ufj33061.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私も賛成です！　なんて素敵なことでしょう、大変に気分がいいです！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_19.png"]
ああ。ライバル視してるルナ様の口癖を真似てしまうほどに嬉しかったんだね、ユーシェ。
[p]
[voice storage="data12/ボイス/v_res33019.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「私も普通の状態で会いたかったので。フフフ、誰ひとり異論はないようですね」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_04.png"]
[voice storage="data12/ボイス/v_sbj33009.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あら、それなら運転手が必要ね。メイド服のままじゃ目立つし、美替えてこようかしら」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_03"]
[voice storage="data12/ボイス/v_sbj33010.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「先に駐車場へ行って待ってるわね。美・メタモルフォース……」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_05"]
[voice storage="data12/ボイス/v_ufj33062.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャ、気が利きますね。あとでご褒美に『美しい日本の仏像百選‐今ここにある東方の輝き‐』を買ってあげます！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_04.png"]
ユーシェは少女に戻ったかのような声ではしゃいでいた。少しはしたないくらいだ。
[p]
[voice storage="data12/ボイス/v_min33029.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあさ、ユーシェのデザインの助けになるかもしれないし、美術館でも行こっか！　都内のギャラリー巡りでもいいけど！」
[p]
[image layer=3 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_s_3_2_14.png"]
[voice storage="data12/ボイス/v_ufj33063.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、気を使わなくても構いません。せっかくだし、もっと遠出したいでしょう？　普段会えない人と出かけられるのですし」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_14.png"]
[voice storage="data12/ボイス/v_res33020.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そういう意味では、その人に行き先を決めてもらってもいいですけどね。私たちに遠慮する必要もなくなりますし」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_00.png"]
このひとたちは遊星としての僕を大切にしてくれてるんだなあ。そのことがじんわり胸に染みて嬉しい。遠出するなら時間が早いに越したことはないので、僕たちはすぐに移動を始めることにした。
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[position layer=8 page=fore left=$c_right top=0]
[image layer=8 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data12/ボイス/v_min33030.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おっでかっけ、おっでかっけ……おっ？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_2_04.png"]
[voice storage="data12/ボイス/v_min33031.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、ルナー！　ちょっと朝日借りるよ、今から私たちの製作班で団結を深めるための決起集会してくる！」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_04.png"]
湊の冗談に、僕もりそなも笑っていた。が、一番はしゃいでいたユーシェだけが、ルナ様の手の中のものを見て真顔になっていた。
[p]
[voice storage="data12/ボイス/v_lun33013.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ出かけるのか、気を付けて行ってくるといい。瑞穂は誘わないのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data12/ボイス/v_min33032.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「た、たははは、ちょっと製作についての真面目な話もしようと思ってて……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[voice storage="data12/ボイス/v_lun33014.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。大好きな朝日と出かけるのに誘われなかったのでは、優しい瑞穂といえど拗ねるかもしれない。私がフォローしておくから、心置きなく楽しんでくるといい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data12/ボイス/v_res33021.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「くっ、ルナちょむが集団生活に必要な気遣いを……いつからそんなリア充みたいな心を身に付けたんですか」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_09.png"]
[voice storage="data12/ボイス/v_min33033.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「リア充ってなんぞや？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_07.png"]
[voice storage="data12/ボイス/v_lun33015.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊のことだ。友人が周りに多い、リアルで充実してる人間のことだよ。ま、一人でデザイン画を描いてばかりの私にはむしろ無縁の言葉だな。今もこれからアトリエに引きこもろうとしていたところだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data12/ボイス/v_ufj33064.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そのアトリエにこもる用事は、ルナが手にしている雑誌と関係あることですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
ユーシェが僕たちよりも一段低い声で尋ねた。ルナ様は少し驚いた顔をしたけど、そうだと頷いた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_07.png"]
ルナ様が雑誌を手にしているのはおかしなことではないと思うけど？　そう思いつつ、ユーシェの言うルナ様の手元に視線を向けてみた。だけどよく見れば違和感があった。表紙ではなく、とあるページを開いて手にしている。そこに載っている記事は……。全員の視線を受けて、ルナ様はやや苦笑い気味に告白した。
[p]
[voice storage="data12/ボイス/v_lun33016.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ。日本のコンクールでは、審査員の印象が悪くて埒があかないからな。海外の雑誌のコンクールに応募したんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_03.png"]
[voice storage="data13/ボイス/v_asa33027.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「海外！？」
[p]
[font size="36:36"]
[faceimg file="朝日/ASA_F_5_0_15"]
[playse storage="data5/効果音/se814.ogg" channel="2"]
[voice storage="data12/ボイス/v_lun33017.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「りそなの兄である学院長代理からも勧められていた。日本にいては実家が枷になる。それならばいっそ、何のしがらみもない世界へ舞台を移してはどうか、と」
[p]
[font size="24:24"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data12/ボイス/v_lun33018.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「基本的には虫の好かない男だが、言ってることはごもっともだ。私が、クワルツ賞審査員……まあ日本のファッション界で力のある連中だ。彼らから好かれていないことも教えられた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
お兄様はルナ様を相当認めているみたいだ。忙しいはずのあの人が、一人の生徒にこれだけ世話をするなんて、普段の彼からは想像できない。
[p]
[voice storage="data12/ボイス/v_lun33019.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さしあたって先月末に、フランスの雑誌が主催するコンクールに応募してみた。学院に所属する身だから、八千代を通して事前に許可は取ったが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data12/ボイス/v_lun33020.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その結果の連絡が、先ほど八千代の方に届いたらしい。一次審査を通過した」
[p]
[image layer=8 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_04.png"]
[voice storage="data12/ボイス/v_min33034.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どぅええええーっ！？」
[p]
[camera gmode1="square" gtarget1="position" gfade1="out" gtime1="500" gcycle1="25" gx1="10" gy1="0" gz1="0"]
[font size="36:36"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_07.png"]
と、上流階級には相応しくない大声を出してから、湊は自分の口を手で塞いだ。
[p]
[font size="24:24"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[image layer=8 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
昨年、クワルツ賞のときに、ルナ様は「一次審査程度で喜ぶつもりはない」と言っていたから、その段階で驚いちゃいけないと思ったんだろう。だけど凄いことだ。ルナ様が手にしている雑誌を僕は知っている。フランスで毎月刊行している雑誌。つまり、ファッション界に影響力を持っている。世界的に見れば、クワルツ賞よりも権威があるだろう。当然、欧州にいたユーシェがその雑誌を知らないはずはない。だからこそ、彼女はそれまでの喜色をなくして真顔になっていた。そして僕も、それまでの楽しかった気持ちが全くなくなった。ユーシェとは別の理由。だって、先月末に応募したということは……。
[p]
[voice storage="data12/ボイス/v_lun33021.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。君を必要としないから話さなかったわけじゃない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
落ちこみかけた僕の心は、すぐルナ様に看破された。
[p]
[voice storage="data12/ボイス/v_lun33022.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「コンクールに出す衣装を作るのには、九月いっぱいを使うことになる。君もユーシェも、フィリコレに向けての製作物があるだろう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[voice storage="data12/ボイス/v_lun33023.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「学院では私の側にいてもらっているが、君はユーシェのメイドだ。彼女の作る衣装が別にある限り、私個人で参加するコンクールの衣装を手伝わせるわけにはいかないと思ったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data12/ボイス/v_lun33024.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「型紙も縫製も自分でやる。学院内の衣装ならともかく、私個人の製作物を朝日に任せていてはいけないんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
胸が締めつけられるほどに痛くなった。そうだ。僕はもう、ルナ様の衣装を作ることは叶わないんだ。楽しかったクワルツ賞の製作のような時間は、二度と得られないんだ。だけどそれはユーシェと共に歩む道を選んだ以上、仕方ないんだ。僕の恋人はこの人で、どちらか一人しか選べないのであれば、愛する人を裏切るわけにはいかない。
[p]
[voice storage="data12/ボイス/v_lun33025.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ま、とはいえ、ユーシェと製作期間が被らない場合は、これからも朝日に手伝ってもらうつもりだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
ユーシェの手前、顔には出せないけれど、僕は心の中で安堵していた。ありがとうございます、お優しいルナ様。浮気ではないけど、少しだけ不誠実でごめんなさい、ユーシェ。
[p]
[voice storage="data12/ボイス/v_lun33026.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから君を必要としないわけじゃない。これからも助けて欲しい。ただ今回は、自分でやらなければと思っただけなんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_04.png"]
[voice storage="data12/ボイス/v_min33035.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ユーシェのデザイン、も少しかかりそうだし、それまでだけでも朝日に型紙を引いてもらうのは駄目なん？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_02.png"]
[voice storage="data12/ボイス/v_ufj33065.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だっ、駄目です！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_08.png"]
この拒否は、あとで彼女が、とても悔やむ類のものかもしれない。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[image layer=8 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_07.png"]
ライバルが夢を掴もうとしているのに、嫉妬と差を付けられる恐怖から、その協力を惜しもうとしたんだ。プライドの高いユーシェが悔やまないわけがない。彼女自身も失言に気付き、すぐに唇を噛んだ。小さく首を振りながら、搾りだした声でルナ様に告げる。
[p]
[voice storage="data12/ボイス/v_ufj33066.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いっ、いえ……朝日の腕が必要なら、手を貸してもらうべき……です。ルナの、一生に関わることかもしれません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
[voice storage="data12/ボイス/v_lun33027.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんな大げさなものでもないだろう。舞台を世界に広げたのなら、数多くあるコンクールの内のたった一つだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_04.png"]
[voice storage="data12/ボイス/v_lun33028.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もちろん全力で勝ちにいくし、グランプリをとるつもりでいるが、ここで受賞できなければ私のデザイナー生命が終わるわけでもない。また良い作品を描いて応募すればいいだけの話だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
[image layer=8 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
器が大きすぎる。僕たちが一生に一度の大事と受けとめていた出来事は、ルナ様にとって、その生涯の栄光の一端に過ぎなかった。
[p]
[voice storage="data12/ボイス/v_lun33029.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェと同じ賞の選考を通った場合のことを考えれば、私は朝日抜きで衣装を仕立てる想定をしておく必要がある。今回は、その実力を測るいい機会だと見做しているんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data12/ボイス/v_lun33030.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大体、朝日を私の手伝いに回すなんて、フィリコレで私に勝つ気持ちが薄いんじゃないか。私はそっちの衣装にも妥協をするつもりは一切ない。昨年の雪辱を果たすんだ。覚悟しておけ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_09.png"]
ルナ様にびしりと宣戦布告を受けたユーシェは、ただ呆然とした表情を浮かべていた。
[p]
[position layer=2 page=fore left=1140 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
[position layer=3 page=fore left=465 top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_1_02.png"]
[voice storage="data12/ボイス/v_lun33031.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それじゃ私はアトリエに向かう。何しろ苦手分野の型紙だからな。何度もやり直して、八千代に見てもらわなくてはいけない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data12/ボイス/v_yat33003.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ええ。頑張りましょう、ルナ様」
[p]
[image layer=8 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_04.png"]
[voice storage="data12/ボイス/v_lun33032.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日にもアドバイスは求めると思うから、その時は頼む。瑞穂のフォローだけはしておくよ。では、決起集会を楽しんできてくれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_04.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=8 page=fore visible=false]
そこに嫌味のようなものは一切なく、自分のやるべきことだけを見据えている若き野心家の姿があった。残された僕とユーシェは、馬鹿みたいに突っ立っていることしかできなかった。これから美術館？　行くの？
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_06.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_02.png"]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_0_03.png"]
その空気を察しているのは、湊やりそなも同じだった。
[p]
[voice storage="data12/ボイス/v_min33036.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あー、えっと……今から遠出……する？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_3_0_03.png"]
[voice storage="data13/ボイス/v_asa33028.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……そ、そうですね！　一度決めた予定を覆すのも、お二人に申し訳ありませんし」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data12/ボイス/v_res33022.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「彼女がデザインのできる心理状態にあるとは、とても思えませんしね……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_1_02.png"]
ユーシェは蜘蛛の糸を来られたカン陀多のように呆然としている。揺すったり突いたりと、おふざけの許される状態には見えなかった。なんとか元気付けなければ。僕は恋人の耳元で小さな声を出して囁いた。
[p]
[voice storage="data13/ボイス/v_asa33029.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユ、ユーシェ？　現地についたら、すぐに男の格好するからね！　スイス以来だから楽しみだなあ！」
[p]
[font size="18:18"]
[faceimg file="朝日/ASA_F_5_0_08"]
[voice storage="data12/ボイス/v_res33023.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そ、そうですよ。本日ばかりは、二人きりの時間も許します。どうぞ存分にいちゃついてください」
[p]
[font size="24:24"]
[image layer=7 page=fore storage="data12/立ち絵/大蔵りそな/res_s_3_1_00.png"]
[voice storage="data12/ボイス/v_min33037.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「みんなで楽しむ時間と、気を使ってあげるタイムの両方を用意したげるからね！　たくさん遊ぼうぜー！　ひゃっはー！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_3_0_08.png"]
僕たちは三人でユーシェを楽しませようとした。なんとかして元気を出させようとした。
[p]
[position layer=5 page=fore left=815 top=0]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_08.png"]
[voice storage="data12/ボイス/v_sbj33011.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「皆さん随分と遅いけど、何か……ん？　どうしたんだい、お嬢様？」
[p]
[image layer=5 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_04.png"]
[voice storage="data12/ボイス/v_sbj33012.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「なになに、世界の絵画ごっこ？　お嬢様上手いなあ、ムンクの『叫び』にそっくり！　でもそろそろ向かわないと帰りが遅くなるから、ほら目を覚まして」
[p]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_03.png"]
[cm]
[layopt layer=5 page=fore visible=false]
揺すられ、突かれ、しまいには抱えられて運ばれるユーシェは、サーシャさんの為すがままにされていた。手をダブルピースの形にさせて写真を取ろうとしていたから、それだけは阻止した。
[p]
[playse storage="data5/効果音/se105.ogg" channel="1"]
[playse storage="data5/効果音/se104.ogg" channel="2"]
[playse storage="data5/効果音/se820.ogg" channel="3"]
車の中で我に返ったものの、遊んでいてもふとした瞬間に真顔を浮かべていたのは、ルナ様のことを考えていたからだろう。
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[facehide]
[stopbgm]
[image layer=0 page=back storage="data12/画像/ev_after/ufj31a.png"]
[playbgm storage="data1/音楽/bgm03.ogg"]
だからユーシェがこんな状態になってしまうその気持ちは、わからないでもない。日本で結果を出せずに思いなやんでいたら、ライバルがさっさと世界へ進出してしまい、なにをどうすれば追いつけるのかわからなってしまったんだろう。僕もルナ様の行動は予想外だったから、せめてどうすれば、ユーシェを元気付けられるのかも浮かんでこない。すぐ目の前にあるフィリコレのデザインも決まってないのに。まずは片付けなくてはいけない目の前のことで手一杯だった。
[p]
[voice storage="data13/ボイス/v_asa33030.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ。ルナ様のことは一度忘れて、今はとりあえずフィリコレに集中しよう？」
[p]
[voice storage="data13/ボイス/v_asa33031.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「来月末までにデザインは完成させるって言っちゃったんだよ。実際、そのくらいにはデザインが出来てないと、縫製がどんどん間に合わなくなるし」
[p]
[voice storage="data12/ボイス/v_ufj33067.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うう。わかっているのに気力が出ません」
[p]
[voice storage="data13/ボイス/v_asa33032.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ……」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/ufj31b.png"]
[voice storage="data12/ボイス/v_ufj33068.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナが選考を通ったあのコンクールには、私も応募したことがあります。私の鼻が高かった頃に、色々な賞に応募して、ことごとく落選したと言いましたよね？　その内の一つです」
[p]
[voice storage="data12/ボイス/v_ufj33069.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「昔の自分を奪われたみたいで悔しい……とも違い、残念と言えばいいのか……あれでグランプリなんて取ってしまった日には……」
[p]
[voice storage="data12/ボイス/v_ufj33070.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「い、いいえ。友人とライバルの成長は己の糧だというのに。それを素直に認められない自分も情けないです。貴族の娘ともあろう私が、器の小さい真似を……情けない」
[p]
[voice storage="data13/ボイス/v_asa33033.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そんなルナ様に、ユーシェは一度勝ってるんだから自信を持って。その先にあるものを見よう？」
[p]
[voice storage="data12/ボイス/v_ufj33071.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナに勝利……それも遊星さんの発想の勝利と言えばいいのか、私の知らないところで仕掛けを用意してくれていたからです。あんな手が、あの才能の塊みたいな子に、二度通じるとは思えません」
[p]
[voice storage="data13/ボイス/v_asa33034.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、ごめん。今のは言い方が悪かったかも。僕は、ルナ様に勝つことだけが目的じゃないから、そこを間違えないようにしよう、って言いたかったんだ」
[p]
[voice storage="data12/ボイス/v_ufj33072.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「えっ……なんです？　それは？」
[p]
[voice storage="data13/ボイス/v_asa33035.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「何もルナ様と成長する速度まで張りあわずに、僕たちは僕たちのペースで進もうって意味だよ」
[p]
[voice storage="data13/ボイス/v_asa33036.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ふとしたきっかけで自分でも驚くほどぐんと成長する時もあるし、それとは逆に、大きなジャンプをするために一度しゃがんで溜めを作っている期間だって必要なんだよ」
[p]
[voice storage="data13/ボイス/v_asa33037.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕の場合はそれが型紙の才能だったのかもしれない。お兄様のもとでは全く芽が出なかったけど、その時にやっていたことはきっと無駄じゃなかったんだと思う。これが溜めの期間」
[p]
[voice storage="data13/ボイス/v_asa33038.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「その後でルナ様に必要とされた時は、彼女に認めてもらえるほどの実力を発揮できたんだ。そしてユーシェのデザインと共に大きくジャンプした僕は、ルナ様より高く跳ぶことができた」
[p]
[voice storage="data13/ボイス/v_asa33039.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ様はホラ、いつも空を高く飛んでいる鳥みたいなものだから。僕たちは、瞬間でしか空に届かない兎であっても、一番高くジャンプできたときだけは、誰よりも高く跳べればいいんだよ」なんとかユーシェに自信を取りもどしてもらえればと思い、僕は必死に思いつくだけの言葉を並べた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg10c.png"]
[faceimg show="true" imgfilter="none"]
最後に微笑むと、それが話の終わりと悟ったのか、それまで黙って聞いてくれていたユーシェがゆっくりと起きあがった。
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_1_05.png"]
[voice storage="data12/ボイス/v_ufj33073.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「誰が飛べない兎なんです、むきいいいいいいぃぃ！」
[p]
[camera gmode1="random" gtarget1="position" gfade1="out" gtime1="infinity" gcycle1="25" gx1="10" gy1="10" gz1="0"]
[font size="30:30"]
[voice storage="data13/ボイス/v_asa33040.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ごめええええええん！」
[p]
[faceimg file="朝日/ASA_F_5_0_14"]
ユーシェに両頬を引っ張られた。どうやらお気に召さなかったみたいだ。
[p]
[camera gmode1="random" gtarget1="position" gfade1="out" gtime1="0" gcycle1="25" gx1="10" gy1="10" gz1="0"]
[font size="24:24"]
しばらくそのまま、むにむにと頬をいじられた。でもようやくユーシェが元気を出してくれて良かった。気力のない状態なら「誰が兎なんですむきぃー」とぐったりしながら言うのが限界だったはずだ。やがて抵抗のないのが詰まらなかったのか、ユーシェはベッドへ戻って再びごろんと横になった。
[p]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se208.ogg" channel="1"]
[cm]
[facehide]
[image layer=0 page=back storage="data12/画像/ev_after/ufj31a.png"]
[voice storage="data12/ボイス/v_ufj33074.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「私を元気付けたいのなら、もっと過剰に誉めてくれてもいいんですよ」
[p]
[voice storage="data13/ボイス/v_asa33041.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うーん、今でも誉めていたつもりだったんだ。上手く伝えられなくてごめん」
[p]
[voice storage="data12/ボイス/v_ufj33075.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「結局のところ、ルナのデザインが素晴らしいと言っていたように聞こえました」
[p]
[voice storage="data13/ボイス/v_asa33042.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それならごめん。最高のパフォーマンスを見せたユーシェは、誰よりも輝いてたよと言いたかったんだ」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/ufj31d.png"]
[voice storage="data12/ボイス/v_ufj33076.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はい。あの日の私は、誰よりも輝くと遊星さんに約束しましたから」
[p]
[voice storage="data13/ボイス/v_asa33043.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「でもあまり過去に囚われすぎるのも良くないよ」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/ufj31c.png"]
[voice storage="data12/ボイス/v_ufj33077.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さんは私を元気付けたいのか、追いこみたいのか、どっちなんですか」
[p]
[voice storage="data13/ボイス/v_asa33044.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「元気付けるというよりは、何にも囚われないユーシェの、最高のデザインをまた見たいってだけだよ」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/ufj31a.png"]
[voice storage="data12/ボイス/v_ufj33078.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですからそれで悩んでいるのに……」
[p]
[voice storage="data13/ボイス/v_asa33045.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「『デザインができなくて』悩むのはいいんだ。『ルナ様に勝てなくて』悩んでる状況からは脱却したい」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/ufj31b.png"]
[voice storage="data12/ボイス/v_ufj33079.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、そういえば……いつの間にか悩む原因が元に戻っていました」
[p]
[voice storage="data13/ボイス/v_asa33046.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。それがいいよ」りそなにせっつかれたからデザインも急がなくちゃいけないけど、それはまた別の議題として後で悩もう。今はルナ様と比較してしまうユーシェからの脱却が優先だ。
[p]
[voice storage="data13/ボイス/v_asa33047.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ様は僕じゃどうしようもないけど、デザインを閃かせる手伝いならできそうだから。二人で解決できる範囲のことを考えよう？」
[p]
[voice storage="data12/ボイス/v_ufj33080.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「『二人で』というのは気に入りました」
[p]
[cm]
[faceimg show="true"]
[image layer=0 page=back storage="data2/画像/bg/bg10c.png"]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_08.png"]
ユーシェが再びむっくりと起きあがった。そして甘い息を吐きながら近付いてきた。
[p]
[voice storage="data12/ボイス/v_ufj33081.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「先ほどから聞いていて、遊星さんが何かと『二人で』という点を強調してくれたことも気に入りました。私と遊星さんは一進一退です。それを理解してくれているのは、とても好ましいです」恐らく「一心同体」って言いたかったんだろうけど、いまユーシェが、いいこと言ってますよ顔を浮かべているから黙っておこう。
[p]
[voice storage="data12/ボイス/v_ufj33082.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん、私を元気付けたいです？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_00.png"]
あ、だけど嫌な予感。
[p]
[voice storage="data13/ボイス/v_asa33048.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。元気は必要だと思う。たださっきも言ったけど、いま必要なのは元気よりもデザインについて考えることだよ」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data12/ボイス/v_ufj33083.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今回の衣装のテーマは『情熱』にしましょうか。ああそれなら、今すぐに私を燃えあがらせる情熱がないとデザインが浮かびません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_3_0_04.png"]
[voice storage="data13/ボイス/v_asa33049.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「待って。今日のデザイン画は？　他のことをしてる場合じゃないかも？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_3_0_04.png"]
[voice storage="data12/ボイス/v_ufj33084.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どのみちこの精神状態で、まともなものが描けるとは思いません。明日は朝から一日中机に向かいます。その為に恋人の時間がいま必要です。愛の力を充電させてください」
[p]
[voice storage="data13/ボイス/v_asa33050.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え、ええと。サーシャさん戻ってくるかもしれないよね？」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data12/ボイス/v_ufj33085.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ご褒美の仏像の本を買いに行かせています。販売しているのが本屋ではなくお寺ですから、しばらくは生の仏像に見惚れて帰ってこないでしょう。というより――」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_1_00.png"]
う。睨まれた。
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_1_05.png"]
[voice storage="data12/ボイス/v_ufj33086.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「この私が貴族の誇りと恥を忍んで、ここまでわかりやすく誘っているのに、喜ぶどころか否定的とはどういうことなんです？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/ユルシュール/ufj_l_3_1_15.png"]
うわあ。とうとうはっきり言われた。さすがのユーシェも顔が真っ赤だ。
[p]
[voice storage="data12/ボイス/v_ufj33087.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私の身体はそんなに魅力がありませんか？　普通男性なら喜ぶんじゃないんですか？　地元にいた頃は、すれ違い様に私を見ない男性はいないと言われたほどでしたよ？」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_0_13.png"]
[voice storage="data13/ボイス/v_asa33051.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん、ユーシェは女性として本当に素敵だと思う。そうじゃなくて、僕の事情で今日は避けたいなって」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data12/ボイス/v_ufj33088.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さんの事情？　それはなんですか？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/ユルシュール/ufj_l_3_0_01.png"]
う。言いたくないけど、これは言わずに許される空気じゃない。ユーシェから目を逸らしつつ、呟くように僕の本心を打ちあけた。
[p]
[voice storage="data13/ボイス/v_asa33052.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「スイスでは男性物だったから、今さら女性のものの下着を穿いてる自分を見られたくなくて」
[p]
[faceimg file="朝日/ASA_F_5_0_22"]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se122.ogg" channel="1" vol="50"]
[voice storage="data12/ボイス/v_ufj33089.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんな遊星さんを何度見たと思ってるんですか。全部脱いでしまえば同じです」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_1_04.png"]
[voice storage="data13/ボイス/v_asa33053.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「わーっ！」
[p]
[camera gmode1="random" gtarget1="position" gfade1="out" gtime1="1000" gcycle1="25" gx1="20" gy1="20" gz1="0"]
[font size="30:30"]
[faceimg file="朝日/ASA_F_5_0_15"]
[playse storage="data9/効果音/se212.ogg" channel="1"]
抵抗むなしく押したおされた。咄嗟に飛びかかられたから、支えることができなかった。
[p]
[font size="24:24"]
[voice storage="data12/ボイス/v_ufj33090.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「というよりも、それだと遊星さんが欲情していないことに変わりはありませんよね？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/ユルシュール/ufj_l_3_1_03.png"]
[stopse channel="1"]
[voice storage="data13/ボイス/v_asa33054.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「性欲より、羞恥心の方が勝って……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data12/ボイス/v_ufj33091.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「気に入りません。もっとおかしくなりそうなほどの愛情を私に向けてください」
[p]
[fx kind="effect" motion="def"]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_3_1_05.png"]
スカートの中に潜られた。うう、結局は女性ものの下着姿を見られてしまった。恥ずかしいよ。
[p]
[playse storage="data5/効果音/se207.ogg" channel="2"]
[cm]
[fx kind="ef02" file="motion/シャッター縦" show="false" pri="950" rep0="bg/EC01"]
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
[jump storage="scenario/アフター/U31_02B.ks" target="*MAIN"]
