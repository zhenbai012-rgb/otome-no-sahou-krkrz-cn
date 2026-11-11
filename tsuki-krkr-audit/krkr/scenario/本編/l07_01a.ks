; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"僕の夢\"|\"７月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[qjump from="ResultStr[0]" root="_RouteFile"]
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
初めてのデザイン画は、どこへしまったか忘れてしまった。
[p]
[playbgm storage="data1/音楽/bgm40.ogg"]
兄の見様見真似で描いてみたことがある。もちろんいま見れば、子どもの落書きに毛が生えた程度のものだと思う。それでも一生の宝物にしようと大切にファイリングした。でも学校に入って一枚、十枚、百枚と描いていくうちに、最初の一枚がどのデザインかわからなくなった。見失うと美化されるのはお約束だ。兄に見向きもされなかったそのデザイン画は、僕の中では割とよくできていたことになっている。全然思いだせないくせに、今の僕には想像もできない斬新なアイデアを生みだしていたんじゃないか、とか。日に日に服の仕組みを身に付けていくと、デザインが窮屈になっていく。その自覚はあるから、こうして時間がなくなると、初めの一枚を見たくなるのが常だった。実際に見つかると、存外大したことなくて、苦笑いするだけなのはわかってるんだけどね。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
そんな過去の栄光にすがらなければならないほど、今の僕には時間がなかった。この一週間で百枚のデザイン画を描いたけど、これというのは一枚だけで、残りの二枚は「この中で選ぶなら」だ。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
先週決めたことの一つ。「無駄に数だけあっても意味がない、デザイン画は一人三点までにしよう」。ルナ様が言いだしたことだけど、反対する人は誰もいなかった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
だから、あと二枚。そのうち、せめて一枚は納得のいくものを描きたい。もしかしたらギリギリになったこの時間に、奇跡的なデザインが生まれるかもしれない。人間、為せば成る。火事場のクソ力。死なばもろとも。この疲れきった頭に思考力が残ってるとも思えないけど、脳から液が出て覚醒することもあるらしい。最後まで諦めちゃいけない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[playse storage="data5/効果音/se768.ogg" channel="1" loop="true"]
リミットは、登校する支度を考えたらせいぜい８時。あとどのくらい時間が残って……あれ、鳥の声？　わ、もう４時半だ。それでも残り３時間半の間に自分の夢が残っているのかと思うと諦めきれない。ショーの衣装製作が始まれば、僕はパターンを任せてもらえるかもしれない。でもそうなると、デザインに掛けられる時間はぐんと減るはずだ。だからここが分岐点だ。夢だったデザイナーを目指すか、現実として期待されているパタンナーに集中するか。今日は遠慮のない意見を全員から得られるだろうから、そこでこれから先を見極めよう。
[p]
[stopse channel="1"]
もし、天才と思っていいルナ様やユルシュール様を僅かでも唸らせるような作品を描けたなら、デザイナーの勉強を続けよう。だけどまるで可能性を見いだせなかったら、その時は……。描こう。メランコリックになったら想像力に気付きが生じた感覚を覚えた。今なら思い出のデザインに近いものが描けるんじゃないかと、根拠のない自信が湧いてきた。
[p]
[stopbgm]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[position layer=2 page=fore left=808 top=740]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_00.png"]
[position layer=3 page=fore left=1129 top=740]
[image layer=3 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun3234.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、朝日か。おはよう」
[p]
[playbgm storage="data1/音楽/bgm10.ogg"]
[voice storage="data11/ボイス/v_asa2355.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おはようございます……朝食に遅れて、申し訳ありません」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_miz3168.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日がこんなにゆっくり起きてくるなんて珍しい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_07.png"]
[voice storage="data1/ボイス/v_hok3008.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「いえ、起きてくるというよりも……もしかすると寝ていないのでは？　小倉さん、せっかくの美しい肌が荒れていますよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
この人は女性なのに、自然な言葉で口説こうとしてくるなあ……。
[p]
[voice storage="data11/ボイス/v_asa2356.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お気遣いありがとうございます。でも仮眠は取りましたので……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3235.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いかにも仮眠といった感じだな。朝日が私よりも後から朝食の場へ来るなんて初めてだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data11/ボイス/v_asa2357.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「面目ありません……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3236.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「別に面目ないこともないが。普段は大人しい朝日が必死になっているところなんて、見て楽しみたいじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
今週はルナ様が便宜を計ってくれて、クワルツ賞の時と同じく家事一切は免除してもらっていた。自分のデザインをショーに使ってもらえるチャンスだし、僕も今回は素直に甘えていた。
[p]
[voice storage="data1/ボイス/v_miz3169.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でもこの時間に起きてくるということは、朝日のデザインは完成したんだ？　わあ、楽しみ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_1_04.png"]
[voice storage="data11/ボイス/v_asa2358.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい……一応は。ルナ様と瑞穂様は……聞くまでもないみたいですね。湊様とユルシュール様は？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3237.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェは教室だ。彼女は今回のことを真剣勝負だと捉えているみたいだからな、今朝は一緒に食事などできなかったんだろう。見かけたメイドの話によると、６時には制服を着て学校へ向かったみたいだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
さすがユルシュール様。プライドが高いというか、普段は明るく接していても、デザインのことになると良い意味で神経が過敏になるみたいだ。
[p]
[voice storage="data1/ボイス/v_miz3170.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「湊はまだ寝てるって。先ほど名波さんが来て『もう少しだけ寝かせてあげてください』って言ってた。きっと夜遅くまでデザイン画を描いてたんじゃないかと思う」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_00.png"]
そっか、湊も……デザインに関しては一番経験が浅いけど、手を抜こうとしない真っ直ぐさは昔のままだ。
[p]
[voice storage="data1/ボイス/v_lun3238.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「気分は優れないのかもしれないが、朝日も朝食を口にした方がいい。いま運ばせる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2359.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いえ、自分で用意いたします。先輩方の手を煩わせるわけにはいきません」
[p]
[voice storage="data1/ボイス/v_hok3009.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「では私が用意しましょうか？　いつもご馳走になっていますから、たまには小倉さんに手料理を振る舞うのも楽しそうですね。肉と魚、どちらが良いですか？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa2360.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、お米か……せめてパンを」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok3010.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ハハハ、大地の民はトウモロコシ！　それとアピオスを食べれば元気充分。ポゥ！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
うん、やっぱり口説く、口説かないなんて話とは別次元に住んでいる人だった。美形なのに勿体ないなあ。でも緊張感はほぐれて助かったかもしれない。
[p]
[cm]
[cm]
[position layer=0 page=back left=0 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
[layopt layer=1 page=fore visible=false]
[position layer=2 page=fore left=390 top=0]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_01.png"]
[layopt layer=3 page=fore visible=false]
[position layer=4 page=fore left=$c_right top=0]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_03.png"]
[stopbgm]
[voice storage="data1/ボイス/v_min3124a.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んー、緊張するねぃ。いや私、見せるの恥ずかしいくらいだから、むしろ観客側として緊張してるんだけどさ」
[p]
[playbgm storage="data1/音楽/bgm12.ogg"]
[voice storage="data1/ボイス/v_nan3009.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「そのようなことはありません……七愛はお嬢様のデザイン画を見て、三跪九叩頭の礼を行うところでした。まだまだ死んではいけないと思うことができました……『生きようと七愛は思った』」
[p]
[faceimg file="名波七愛/NAN_F_0_0_02"]
[voice storage="data1/ボイス/v_min3125a.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やー、もちろん全力で頑張ってはみたけどさ。でもやっぱり、なんかこー、どっかで見たものしか出てこないんだよね。たはー」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[voice storage="data1/ボイス/v_miz3171.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私も洋裁には自信がないから、ルナとユーシェのデザインを見るのが楽しみ。あとは……朝日はどう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data11/ボイス/v_asa2361.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　私ですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min3126.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、そう！　私も聞きたい。自信の方はどうだい朝日」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2362.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええと……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
当然、自信作のつもりだ。それこそ過去に描いたものから、ずっと温めていたデザインまで、頭にある全てを出して三点を選んできた。だけどこの場で「絶対選ばれると思いますよ！」とまで言えないのは、心のどこかで自信がないからなのか、僕の性格によるものなのか。そう思うと、いつでも自信が揺るがないルナ様とユルシュール様って凄いな。それともああいう性格だからこそ、良いデザインが描けるのかな。ちょっと不安になってきた……。
[p]
[voice storage="data1/ボイス/v_min3127.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日が即答しないのも珍しいけど、キリッとして悩んで落ちこんだ？　これは？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
[voice storage="data1/ボイス/v_miz3172.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「自分の全力は出せたけど、これから挑む相手に不安があるといったところでしょうか」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_2_00.png"]
正解です。頷きはしないけど、否定もできなかった。
[p]
[voice storage="data1/ボイス/v_nan3010.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「見事な散り際を期待してる」
[p]
[faceimg file="名波七愛/NAN_F_0_0_06"]
[voice storage="data11/ボイス/v_asa2363.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「見事……だといいのですが。無様でなければ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min3128.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、朝日、弱気になっちゃ駄目！　七愛もそゆことゆわない！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_03.png"]
ルナ様もユルシュール様も、登校は別というところがまた。決戦場は教室だ。
[p]
[cm]
[cm]
[position layer=0 page=back left=640 top=360]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[playse storage="data5/効果音/se307.ogg" channel="1"]
[voice storage="data1/ボイス/v_min3129.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「頼もう！」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_0_05"]
夏休みの教室に他の生徒の姿はなかった。いたのは二人、天然のブロンドを頭の両脇で結わえた自信家のお嬢様とその従者――
[p]
[layopt layer=2 page=fore visible=false]
[stopse channel="1"]
――あれ？　普段の自信満々を浮かべた表情じゃ……ない？
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_min3130.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ごめんねユーシェ、遅くなって。結構早くから来てたんだよね？」
[p]
[cm]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_2_00.png"]
[voice storage="data1/ボイス/v_ufj3180.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「デザイン画を描いていたから問題ありませんわ。時間なんていくらあっても足りませんもの」
[p]
[position layer=2 page=fore left=890 top=0]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_2_00.png"]
え？普段は余裕を見せているユルシュール様なのに、いくら時間があっても足りない？　そんな言葉が出てくるとは思わなかった。本人も自らの失言に気付いたみたいだ。難しい顔で次の言葉を探してるように見える。
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_1_2_00.png"]
そして無言のまま数秒が過ぎたあたりで、ルナ様が入ってきた。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[stopbgm]
[playse storage="data5/効果音/se307.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3239.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「悪い、待たせた。他のみんなと同時に家を出たんだが、忘れ物をして、一度屋敷へ戻っていた」
[p]
[playbgm storage="data1/音楽/bgm13.ogg"]
僕の主人の側には、車の運転をしてくれた北斗さんが付いている。普段なら付き人の僕が運転できないことを申し訳なく思う。ただ、今日ばかりは別行動で良かった。今だけはルナ様の従者ではなく、大蔵遊星として向きあいたい。大蔵遊星としてということは、女装してることになるけど。うん。そこは、いい。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3240.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では早速始めようか。この中でデザインを出さない者は……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[layopt layer=1 page=fore visible=false]
ルナ様の目が向けられたのは僕たちより年齢の高い二人の従者。
[p]
[voice storage="data1/ボイス/v_sbj3013.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「僕はデザイナー志望でも、趣味でデザインをしているわけでもないから。皆様の補佐に徹させてもらうよ」
[p]
[position layer=5 page=fore left=890 top=0]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[position layer=6 page=fore left=390 top=0]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data1/ボイス/v_hok3011.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「私も同じですね。自分が前に出るつもりもありませんし、瑞穂お嬢様のお手伝いさえできれば構いませんので」二人は最初からこのスタンスだった。クワルツ賞の時も、ルナ様の手伝いをするわけではなく、自分の主人の補佐に回っていた。
[p]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
それと名波さん。
[p]
[image layer=1 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data1/ボイス/v_nan3011.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「七愛はお嬢様の付属品であって自分じゃないから。お嬢様が金閣だとすれば七愛はその手前の雑草。金閣を写真に収める人はいても、雑草を撮る人はいない……七愛という存在は概念」
[p]
[voice storage="data1/ボイス/v_min3131a.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そっかそっか！　じゃあ次は七愛も一緒に描こうね！」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_0_04"]
名波さんの言っていることはほとんど理解できないけど、一番気の毒なのは、他の誰よりも湊が彼女の言葉の意味を理解していないところだ。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_min3132a.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあ七愛は描いてないみたいだし、描いてきたのはこの五人か。一番期待感の薄い私からいく？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_0_00"]
[voice storage="data1/ボイス/v_ufj3181.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どんな理由ですの。ここへ来た順なら公平ですわよね。私のものから出しますわ」
[p]
[position layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut020.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[position layer=12 page=fore left=640 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut020.png"]
[playbgm storage="data1/音楽/bgm03.ogg"]
これは……さすがユルシュール様。三点ともレベルが高い。どれもショー用の衣装として、全く問題ないものばかりだ。
[p]
[layopt layer=12 page=fore visible=false]
でも意外だったのはユルシュール様の表情。これだけよくできたものを出してきたなら、もっと自信満々に解説を始めそうなものだけど、黙って僕たちの反応を見守ってる。
[p]
[layopt layer=12 page=fore visible=false]
全員、一度は感心の息を漏らした。この三枚の内の一枚が選ばれるかもしれないと、全員が一度は考えたと思う。
[p]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_min3133.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んじゃ次、私！」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_1_0_04.png"]
[playbgm storage="data1/音楽/bgm02.ogg"]
二番手は湊だった。本人が自信はないと言ってるだけあって、その表情はユルシュール様と対照的なほど明るい。
[p]
[cm]
[image layer=12 page=fore storage="data2/画像/cutin/cut024.png"]
[position layer=12 page=fore left=640 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut024.png"]
[voice storage="data1/ボイス/v_min3134a.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃじゃん！　どーん！　ずばーっ！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_05.png"]
……なるほど。僕は「普通によくできてるね」って作品を見たときのリアクションが下手だ。というより上手い人がいるなら見てみたい。成績は優秀でも、コンテストにはまるで縁がなかった僕のデザイン画を見るときに、きっと先生が同じ思いをしていたはず。
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_lun3241.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊らしいな。普通にかわいいじゃないか」
[p]
[layopt layer=12 page=fore visible=false]
[faceimg file="ルナ/LUN_F_1_2_00"]
さすがルナ様、ナチュラルに上から目線。でも見せる側としては一番わかりやすい反応だろうし、この対応は正しいのかもしれない。
[p]
[voice storage="data1/ボイス/v_min3135a.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ、そうかな。けっこう頑張ったからね。この学校入ってから、今回が一番頑張ったかも。たははは」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_13.png"]
湊も喜んでる。ルナ様は感想を聞く相手として向いてるのかな……あ、でも、意見を求めたらとても辛辣な言葉が待ってる気もする。
[p]
[image layer=12 page=fore storage="data2/画像/cutin/cut023.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_miz3173.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「次は私のものを。どうぞ、お願いします」
[p]
[playbgm storage="data1/音楽/bgm04.ogg"]
[layopt layer=12 page=fore visible=false]
瑞穂様は……あれ、普通の洋服？というより、洋服ですらない？　アイドルのステージ衣装みたいな……てっきり和裁を絡めたものか、それを元にしたデザインだと思ってたけど、これはええと……。
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_lun3242.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「瑞穂。これはその、本気か？」
[p]
[faceimg file="ルナ/LUN_F_1_0_03"]
[voice storage="data1/ボイス/v_miz3174.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん。せっかくだから、ここでしかできないことをしてみようと思って描いたんだけど、どう？　それと、私のデザインが選ばれた場合、モデルは朝日がいい」
[p]
[image layer=3 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
僕がこのひらひらを着るんですか……。
[p]
[layopt layer=12 page=fore visible=false]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data1/ボイス/v_min3136.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あははははは！　朝日が着たらまるでアイドルだこれ！」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_0_04"]
[voice storage="data1/ボイス/v_ufj3182.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「日本人の感覚と違うことを前提に、私としてはないですわ」
[p]
[faceimg file="ユルシュール/UFJ_F_1_1_00"]
[voice storage="data1/ボイス/v_miz3175.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい、欧州の方には受けいれづらい衣装かもしれませんね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
いえ日本人でも首を傾げるレベルです。というか、衣装って言っちゃってるし……。でも少しほっとしたような残念なような。瑞穂様が自分の土俵でデザインをしたら、僕より実力が勝ってることは確かなんだし。だけど純粋に、彼女の着物のデザインを見てみたかった気もする。
[p]
[layopt layer=3 page=fore visible=false]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj3183.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「では来た順番ですと、次に見せてもらうデザイン画は……朝日のものですわね」
[p]
[stopbgm]
あ。人のことを考えてる場合じゃなかった。次は僕だ。
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
瑞穂様のやや場違い感のあるデザイン画で一旦は空気が和らいだ。実際、湊と瑞穂様はにこにこしてるし、付き人の三人の立ち方もリラックスしてる。
[p]
[playse storage="data5/効果音/se134a.ogg" channel="1" loop="true"]
だけど僕の番になった瞬間、ルナ様とユルシュール様の目は鋭くなった。僕が本気でショーに作品を出したがってることは隠してないし、その点では主人と使用人の間柄を気にしなくていいとルナ様も言ってくれてる。本命の二人にライバルとして認めてもらえている。それが却って自分の自信に繋がった。
[p]
[cm]
[image layer=12 page=fore storage="data2/画像/cutin/cut022.png"]
[voice storage="data11/ボイス/v_asa2364.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「お願いします」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopse channel="1"]
[layopt layer=12 page=fore visible=false]
結局「どのコンテストに出しても通用する自信があります」と言えるデザインが描けたのは一枚だけだ。後はどう見ても数合わせ。自分でも通ると思ってない。
[p]
[playbgm storage="data1/音楽/bgm31.ogg"]
それでもこの一枚を最後まで磨いて、手を加えては戻し、戻しては新しいディテールを加えて完成させた会心の一作。この作品を描いた以上、遠慮しようなんてことは思わない。お兄様が昔、コンテストの場ではアピールも作品の一部だと言っていた。今回は相手が身内だから説明は口でするしかない。本気でショーに作品を出すつもりなら、堂々と図々しくならなくちゃいけないんだ。
[p]
[voice storage="data11/ボイス/v_asa2365.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「この服は『人と人との繋がり』をテーマに作成しました。よく街中で同じ服を着ている人を見掛けたり、友人と被ったりして気まずい思いをすることがあると思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2366.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんな場合のために、着こなしだけで何通りもの顔を見せられる服というものを考えました。ショーに出せるデザイン性を保ちつつ、その上で、大勢の人が購入することのできる生産力を目指した……」無言でいたユルシュール様と違い、僕は聞かれてもいない内から話しはじめ、長々と説明を続けた。三分間は喋っていたと思う。少なくとも、これで本気なんだということは伝わるはずだ。
[p]
[voice storage="data11/ボイス/v_asa2367.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……と、ここまでです。私たちの作品として、ショーに出せるデザインであると信じています」
[p]
[layopt layer=12 page=fore visible=false]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
その時点で僕の喉は乾き気味になっていたけど、なんとか事前に用意していたアピールポイントは言いきった。それ以上言葉が続かないとわかったのか、数秒経ってからルナ様がうんと頷いた。
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_lun3243.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。いいと思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[stopbgm]
[voice storage="data11/ボイス/v_asa2368.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3244.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん、ショーの衣装としての見た目もいいし、学校のイベントとして考えた場合『一般の客に売れそうなもの』という部分は評価の対象になると思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2369.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
初めてデザインでルナ様に誉めてもらえた。というよりも彼女に評価してもらったこと自体が初めてだけど。入学してから、ずっとルナ様の隣の席でデザイン画を描いてきたけど、彼女が僕の握るペンの先に興味を持ったことは一度もなかった。だけどこうして感想を口にしてもらえると、本当に嬉しい。できればこれから先も、ルナ様が気にしてしまうくらいのデザインを描きたい。
[p]
[voice storage="data1/ボイス/v_lun3245.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「で、他の二作品については？　説明を加えておきたい箇所があれば」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data11/ボイス/v_asa2370.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　あ、次のデザインは……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
他の二作品に関しては、それほど期待をしていなかったから、どういうテーマを持って描いたのかも記憶が薄い。
[p]
[layopt layer=1 page=fore visible=false]
かと言って「こっちはそれほど深いテーマはありません」なんてことは言えない。描いた時は、確かこんなことを考えていたというその記憶を頼りに、なんとか残りのアピールも終えた。
[p]
[voice storage="data1/ボイス/v_lun3246.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん」
[p]
[faceimg file="ルナ/LUN_F_1_0_00"]
ルナ様は、そんな中身の軽い説明も真面目な顔で聞いてくれた。デザイン画を描いたときに自分のやりたかったことを、しっかり覚えておけば良かったと申し訳なくなるくらいだ。ユルシュール様は真顔のまま。湊と瑞穂は驚きながら僕の描いたものを見てくれていた。とりあえず自分にできることは終えた。後はルナ様のデザインを見て、みんなに選んでもらうだけだ。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_lun3247.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それじゃ最後は私か。今回は特に力を入れてみた」
[p]
[image layer=12 page=fore storage="data2/画像/cutin/cut019.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[layopt layer=12 page=fore visible=false]
ルナ様が机の上に出したデザイン画は、やはり相当にレベルの高いものだ。すぐ僕の頭に、どうすればこのイメージを現実の世界で衣服として再現できるか、その型紙の引き方と生地選びが浮かびはじめた。いや、それじゃ駄目だ。みんなの選考が終わるまでは、自分の作品が選ばれた場面を想像しなきゃ。それにしても、ようやく一つのデザインを仕上げた僕と違って、ルナ様は三作品ともショーに出せるようなものを描いてきた……それが才能のあるルナ様と、無いものを無理に絞った僕との差なんだ。それでも、この三つの作品と比べられる段階まで行けば、もしかするかも……。
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_min3137.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「今回はクワルツ賞のときみたいに、なんかこういかにもコンテストーって感じの愉快デザインじゃないんだね」
[p]
[layopt layer=12 page=fore visible=false]
[faceimg file="柳ヶ瀬湊/MIN_F_1_2_07"]
[voice storage="data1/ボイス/v_lun3248.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「普通に失礼だな、なんだ愉快デザインって。今回の対象は前衛的なデザイナー様たちじゃない。観客にキャッチーな印象を与える必要がある」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data1/ボイス/v_lun3249.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「出展する作品をショーのカラーに合わせることは能力として必須だ。このドレスなら縫製の面でも講師たちから評価を得られるだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data1/ボイス/v_min3138.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「すごいね、ほんと気合い入ってるのがビシビシ伝わってくる。最優秀賞とか冗談じゃなく本気で狙えそう」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_0_07"]
[voice storage="data1/ボイス/v_lun3250.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ最優秀賞を狙うことだけに意識を向けたわけじゃないんだがな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data11/ボイス/v_asa2371.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3251.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「業界関係者も大勢来るみたいじゃないか。絶好の機会だと思ったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
あ……。クワルツ賞のときのルナ様を思いだした。あの時も一次選考通過には喜ばず、その上の受賞も超えて、さらに先のデザイナーへの道が拓けることを考えていた。
[p]
[voice storage="data1/ボイス/v_lun3252.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もし小さな囲み記事でも、雑誌に載ればモアベターだ。見る人間は必ずいる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
以前にもルナ様から同じ話をされたはずなのに、すっかり目の前のことだけに頭の中が染まっていた。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
そうだった。あくまでここは通過点で、僕は、その先を見ないといけないんだ。ルナ様は一つ上のステップに進めば、またすぐその三歩先を考えるだろう。
[p]
[cm]
[position layer=11 page=fore left=0 top=720]
[image layer=11 page=fore storage="data2/画像/bg/bg12a.png"]
しまったあ……最優秀賞どころか、僕の作品はショーに「出る」だけで目標が完結してた。ルナ様やユルシュール様と作品を競うことばかり考えて、その先のことは想像をしようともしなかった。
[p]
[position layer=1 page=fore left=465 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
迂闊なんてものじゃない。目の前の一歩をゴール地点としていた作品が、三歩先まで見据えた作品より優れているわけがない。それも実力が競っているならともかく、最初の段階から僕が劣っているんだ。一つのデザインを磨けばいい、なんて問題じゃなかった。その時間で、もっと幾つもの作品を描くべきだった。
[p]
[cm]
[position layer=11 page=fore left=0 top=360]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_lun3253.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「さて、選考に入ろう。意見を聞くのは、デザインを出した五人でいいな？」
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
この時点で選ばれるものは決まっていた。ユルシュール様も黙って目を閉じている。
[p]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_min3139.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んー……ルナの、かな」
[p]
[voice storage="data1/ボイス/v_miz3176.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私もルナの作品を選びます。他の皆さんのデザインも素晴らしかったですけど、その中でも一際輝いて見えます」
[p]
[voice storage="data11/ボイス/v_asa2372.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私も、ルナ様のものを選びます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
僕は認めた。そしてこれからは、服飾に携わるためにデザインではない道を探そうと決めた。
[p]
[layopt layer=2 page=fore visible=false]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
ユルシュール様だけは選ばない。全員、どう切り出すべきか迷っている表情だった。あの、ルナ様でさえも、一瞬だけ言葉を選ぶ仕草を見せた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[image layer=3 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_13.png"]
その隙を突いて、ユルシュール様の従者は主人に恥をかかせまいと前へ出た。
[p]
[voice storage="data1/ボイス/v_sbj3014.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お嬢様、貴族に必要なものは？」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_01"]
[voice storage="data1/ボイス/v_ufj3184.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……っ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
美しいスイスの貴族は、一度だけその口の端を悔しそうに歪めた。けどそれも一瞬のこと。
[p]
[voice storage="data1/ボイス/v_ufj3185.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナのもので構いません。他に、ありませんわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
その誇りにかけて、丁寧な口調で選考を終えた。
[p]
[voice storage="data1/ボイス/v_lun3254.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は当然、自分のデザインを選ぶ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data1/ボイス/v_lun3255.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「全員一致で選ばれたことを誇りに思う。この衣装を私たちのため、必ず良いものに仕上げよう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[image layer=3 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_13.png"]
才能のある人も無い人も頷いた。もちろん僕も。たとえ今は悔しくても、全員のために力を尽くそう。それがきっと何よりも、自分のためになるから。おめでとうございます、ルナ様。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
その後は、短い時間で役割分担を行った。全体の指揮はルナ様。他のメンバーは縫製やアクセサリー作り。手が空けば何かできることは必ずある。その中で、僕だけは特別な役目を授かった。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_lun3256.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「[ruby text="パターン"]型紙[/ruby]は朝日だ」
[p]
[voice storage="data11/ボイス/v_asa2373.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3257.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「[ruby text="パターン"]型紙[/ruby]がなければ、衣装を縫うどころか裁断すらできない。今回は特殊な生地を使う予定もないから、その分の手間もない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data1/ボイス/v_lun3258.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日が作業を終えるまで、私たちにできるのは、せいぜいが生地を選ぶか装飾品を作る程度だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data11/ボイス/v_asa2374.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[voice storage="data1/ボイス/v_lun3259.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何が言いたいかわかるな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data11/ボイス/v_asa2375.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。重要な部署を任されたことに対して自覚を持てと」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3260.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もちろんそこも大切だが、それだけじゃない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
ルナ様の指が僕の手を撫でる。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data1/ボイス/v_lun3261.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君に期待してる、と言ってるんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
この手の場面でいつも思う。ルナ様は人をその気にさせるときの笑顔が、優しすぎてずるい。触れられた場所に視線を向け、再びルナ様の顔を見たときは既に主人が微笑んでいた。手のひらで転がされるように体が熱くなる。
[p]
[voice storage="data11/ボイス/v_asa2376.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。必ずやご期待に添えるよう、誠意を込めて尽くします」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
デザイナーを諦めたばかりなのに、もう自分が活躍できることを期待して胸が昂ってる。また認められたいと願ってる。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
だけど不純だとしても、いい。僕の才能をルナ様が保証してくれた。この人たちと同じ世界へ足を踏みいれられる。今日は徹夜に近い状態の人もいるから、明日からの製作に備えようとルナ様が提案した。
[p]
[layopt layer=1 page=fore visible=false]
みんなは楽しそうにしていたけど、僕は新しい服を作る期待感に満たされて、気持ちが全然落ちつかなかった。少しでも早く製作に取りかかりたい。夢は破れた。でもこんなにわくわくしてるのも初めてなんだ。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_lun3262.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……あ、そうだ。大切なことを忘れていたが、モデルは今回も瑞穂でいいな？」
[p]
[voice storage="data1/ボイス/v_min3140.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日じゃないんだ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_01.png"]
[voice storage="data1/ボイス/v_lun3263.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「仮縫いの衣装を確かめるときも、ボディより人間に着せた方がいいからな。製作のメインとなる朝日とは別にモデルを立てたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data1/ボイス/v_lun3264.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「前回と同じく、瑞穂がモデルとして適任だろう。胸が大きすぎるのだけは、相変わらずの欠点だが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data1/ボイス/v_miz3177.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「実はあれから、サイズが１ｃｍ大きくなったみたいで」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_10.png"]
[voice storage="data1/ボイス/v_lun3265.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data1/ボイス/v_ufj3186.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私も１ｃｍ増えましたの。夏は痩せるはずなのに、おかしいですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"]
[voice storage="data1/ボイス/v_min3141.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、私もなんだよ。なんだろ、お屋敷の料理が体を成長させる栄養分で満ちてるのかな？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj3187.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナはどうですの？　成長しまして？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_09.png"]
[voice storage="data1/ボイス/v_lun3266.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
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
[qjump from="ResultStr[0]" root="_RouteFile"]
