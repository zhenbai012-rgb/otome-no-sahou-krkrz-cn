; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"俺のものは俺のもの。おまえのものは？\"|\"８月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U08_02A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg01c.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
うう、型紙を引くことすらまだ終わってない……。八月頭、僕はルナ様からの要望に応えられず苦しんでいた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg05a.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
せっかくルナ様が僕にアトリエを開放して、夏休みでも作業できる環境を整えてくれたのに。僕がアトリエを占拠してしまっているため、ルナ様は自分の部屋でデザイン画を描かざるを得なくなっている。早く終わらせてお返ししなければ。
[p]
[layopt layer=1 page=fore visible=false]
そのルナ様からの希望は、九月末までに衣装を完成させることだった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
今から二ヵ月あるし、クワルツ賞のときよりも仕事を振れる人数が多い。期間的には充分なんだけど……出だしの僕が躓いていては、みんなに縫製を始めてもらうこともできない。もう八月に入って一週間が過ぎようとしているのに、湊や瑞穂様が何もできずに待ちぼうけを食らっている。本人たちは「ゆっくりでいいよ」と言ってくれるけど、序盤は比較的モチベーションの高い段階だ。その時期を無駄に消費していくのが自分の責任だと思うと……ああああプレッシャーが。プレッシャーを覚える機会すらなかった時期に比べれば、目の前にやるべきことがある今は、なんて幸せなんだろう。だけどルナ様には申し訳ないことに、今はこの時間帯になると、もう一つの為すべきことがある。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg10c.png"]
[voice storage="data11/ボイス/v_asa3764.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「こんばんは、お邪魔します」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3678.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日」
[p]
[layopt layer=1 page=fore visible=false]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[playbgm storage="data1/音楽/bgm03.ogg"]
ユルシュール様の部屋へ入ると、スイス貴族とその従者が準備万端で迎えてくれた。
[p]
[voice storage="data1/ボイス/v_ufj3679.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「おまちしていました。いつもありがとう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
最近「ですわ」がなくなった。そのぶん探り探りのぎこちない日本語だけど、方言（ですわ弁）一本で育ってきたひとが[ruby text="なま"]訛[/ruby]りを落とすっていうのは大変なことなんだろう。だけどユルシュール様は努力のひとだから、きっとすぐにでも綺麗な日本語を習得してしまうだろう。たぶん。
[p]
[voice storage="data1/ボイス/v_ufj3680.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「きょうもふたりでデザイン画を描くのがたのしみです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa3765.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。よろしくお願いします」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3681.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ささ、座っていただきたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
「座っていただきたいですわ」と言いそうになったのを途中でぶった切ったものと推測。
[p]
[voice storage="data1/ボイス/v_ufj3682.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日が来るまでにも、いくつか描きためていたんです。これなんて、どうです？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa3766.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わ、珍しくカジュアルですね。ああ、ユルシュール様は山がお好きだから登山服……はい、面白いと思います」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3683.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「本当ですか。うれしいです。こんなのもあります。どうですか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
次々とデザイン画を持ってくるユルシュール様は、子供のようにあどけなく愛らしい。だけど最近は毎日こうだ。気持ちはすごくわかる。自分の描いたものを気兼ねなく見せられる相手というものは本当にありがたく、親しみも生まれてしまう。それだけに冷たい対応だととても悲しくなる。僕もよくできたと思ったデザインを、期待して兄のもとへ持っていったとき、返答代わりに返ってきた無関心な目は今でもトラウマになってる。それもユルシュール様と学んでいて楽しいと思えることの一つだ。彼女は自分だけではなく、僕の描いたものをいちいち丁寧に見てくれる。きっと認めてくれているんだ。あまりデザインを評価されたことのない僕にとって、それも仄かな感動になっていた。
[p]
[voice storage="data1/ボイス/v_sbj3121.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「今日は中々いい雰囲気だなあ。これは僕がいなくなればキスなんてしちゃうんじゃないかなあ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_05.png"]
[voice storage="data1/ボイス/v_ufj3684.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「冷やかしは、やめなさいと、言ってるでしょう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[playse storage="data9/効果音/se040.ogg" channel="1" loop="3"]
色鉛筆が三本サーシャさんの頭に突きささった。ユルシュール様はダーツが得意らしい。
[p]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュ.png"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_08.png"]
[playse storage="data5/効果音/se135.ogg" channel="1" loop="3"]
[voice storage="data1/ボイス/v_ufj3685.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「きょうは何時までいられますか？　わたく……[ruby text="わたし"]私[/ruby]は明日のよていもないし、おそくまでやるつもりです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa3767.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですね、日が変わるまでくらいは……」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3686.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「一時くらいまで付きあってもらえません？　今日は最初から誉めてもらえたから、このまま続けていればよいデザインが生まれそうな気がするんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa3768.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕もお付きあいしたいのですが……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_sbj3122.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「そうそう。彼女には本業の衣装製作もあるんだから。無理を言っちゃ駄目だよ、お嬢様」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
サーシャさんがノンノンと指を振ると、ユルシュール様はわかりやすいほどの拗ね方をした。頬がぷうと膨らんでる。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
この拗ねる表現って世界共通だったんだ。
[p]
[voice storage="data1/ボイス/v_ufj3687.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日の本業はいまやこちらです。朝日だって[ruby text="パターン"]型紙[/ruby]を引くよりデザイン画を描いていた方がたのしいでしょう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa3769.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、デザインをするのはとても楽しいです。ですがルナ様の衣装作りにも、最近は楽しさを見出していて、その……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3688.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日はデザイナーを目指しているんじゃなかったの？　まあ、その……パタンナーとしての腕前は私も評価しているし、欲しいと思っている才能ですけど、でも朝日自身はデザインの方が好きでしょう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa3770.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それでも最近は、ユルシュール様のデザインを見ていても、こんな形にしたら面白いな、とか、僕が服にするならこうするな、なんて考えてしまうんです」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3689.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「嬉しいです！　ううーん、それなら型紙を楽しんでもらうのもありですね。こうして一緒にデザインをしている時間も、本当に楽しいのでなくしたくないですけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data1/ボイス/v_ufj3690.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「同じ悩みを抱えていて、同じ程度の実力を持っている相手なんて、今までいませんでしたから。朝日との時間は本当に有意義です」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa3771.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんな、ユルシュール様と同じ実力だなんて買いかぶりすぎです」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_ufj3691.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも私は朝日からアドバイスを受けると、自分の描いたものがぐんと良くなる実感を得ていますから。それもひとつのデザインの才能だと思います」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
う、ううーん、正直嬉しすぎて歯がゆいなあ。僕がデザインの才能を誉めてもらえる日が来るなんて。
[p]
[voice storage="data1/ボイス/v_ufj3692.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私の才能を伸ばすという行為は、世界の宝物を作りあげることです。ルナの衣装製作より優先されるべきです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data1/ボイス/v_ufj3693.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そもそも十二月まで時間があるんだから、急いでやらなくてもいいんです。ルナは何をそんなに急いでるのですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data11/ボイス/v_asa3772.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、それは僕もわかりませんが……でも進捗状況は常に気にしているみたいですね。最近ちょっと胃が痛いです」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_sbj3123.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「遅れてるもんね、予定より」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3694.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そ、それは、無茶な予定を組んだルナが悪いんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
サーシャさんが苦味の混じった笑顔を僕に向けた。「遠慮を知らないお姫様でごめんね」という言葉が暗に伝わってくる。
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_03.png"]
ユルシュール様は気が利かないひとではないし、ルナ様が普段言うほど我儘なひとでもない。でも僕との時間を譲らないのは、この夜の勉強会をよほど楽しいと思ってくれているからだと思う。それは嬉しかったり、やっぱり少しは困っていたり。だけど自分が楽しい気持ちもあって、結局は毎日通ってしまっていた。元々は「来たいときに」という条件だったのに、いつしかユルシュール様が「来てくれるもの」と錯覚するのも無理はない。だって楽しいし、普段とは違うユルシュール様も見てて飽きないし……罪悪感もあるし、いつかはルナ様の衣装製作に全力を傾けなくちゃいけないとわかってはいるんだけど。
[p]
[voice storage="data11/ボイス/v_asa3773.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様は夏休みの間にご実家へは戻られないのですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
なんて、できるだけ当たり障りなく予定を聞いてみたり。
[p]
[voice storage="data1/ボイス/v_ufj3695.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ。お祖父様には会いたいと思いますけど、他の家族とはあまり仲が良くないんです。日本にいた方が気が楽ですから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
[voice storage="data1/ボイス/v_ufj3696.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だから夏休みの間はずっとこうしてデザインの勉強ができますね。楽しみです！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
彼女が帰ってる間に、衣装製作の方はガッと集中して進めてしまおう。なんて計画も見事に頓挫。この勉強会を楽しんでる僕自身の問題と言えばその通りなんだけど……困ったな。楽しいけど困ったなあ。
[p]
[cm]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[stopbgm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
そして部屋へ戻ったときに絶望を味わう。今日もあまり進まなかった。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
明日もルナ様に進展具合を聞かれるだろうな。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
本当に申し訳ないし、もう少し必死になってもいいと自分でも思う。ルナ様をおざなりにしてるんじゃなくて、ユルシュール様との時間を大切にしているだけだ。だけどそれも……もう少しなんとかしないと。明日はユルシュール様に話して、衣装製作を優先させてもらおうかな。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg04a.png"]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[stopbgm]
[voice storage="data1/ボイス/v_lun5010.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「進み具合が良くないな」
[p]
[playbgm storage="data1/音楽/bgm01.ogg"]
やっぱり言われた。
[p]
[voice storage="data1/ボイス/v_lun5011.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君一人に負担を掛けて申し訳ないとは思っている。だがもう少し時間を気にしてもらいたいのも事実だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_05.png"]
[voice storage="data11/ボイス/v_asa3774.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun5012.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その為に家事一切はみなくていいことにしているわけだしな。あまりに作業が遅いまま放置していたのでは、他のメイドにも示しがつかない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data11/ボイス/v_asa3775.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_lun5013.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ君のことだ。私の作品だからと完成度を意識しすぎるあまりに、手が遅れてしまっているんだろう。その気持ちは大切にしてもらいたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
ああっ、ルナ様の信用が針のように心へ刺さる。もちろん良い物を作りたいという気持ちは大いにあるけど、ではそのために全てを捧げているかと問われれば反省する点も沢山ある。
[p]
[voice storage="data11/ボイス/v_asa3776.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません。手を尽くします」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_lun5014.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「すまない、頼む」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_00.png"]
本当、頑張らないとな……あとでユルシュール様に、今日の夜は部屋へ行けない旨を伝えよう。
[p]
[voice storage="data1/ボイス/v_ufj3697.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、どうしたんですか？」
[p]
[faceimg file="ユルシュール/UFJ_F_3_1_07"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
その矢先に本人が通りがかったから、僕も少し慌てた。
[p]
[position layer=1 page=fore left=390 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_ufj3698.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日……と、ルナ？　何の話ですか？」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_s_3_1_07.png"]
[voice storage="data1/ボイス/v_lun5015.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああユーシェ。最近『ですわ』と『ですの』が聞けなくて寂しいな……また面白い日本語を喋ってほしいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_09.png"]
[voice storage="data1/ボイス/v_ufj3699.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですの。それで何の話をしていたんですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_01.png"]
[voice storage="data1/ボイス/v_lun5016.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日の型紙が遅れているだろう。その件について話していた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data11/ボイス/v_asa3777.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません。ルナ様だけではなく、他の皆様の予定にも関わってくるというのに……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3700.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日は朝起きてから入浴まで一日中やっているでしょう？　彼女で駄目なら、私たちの誰がやっても無理です。元々の予定組みに問題があるんじゃありません？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_05.png"]
[voice storage="data1/ボイス/v_lun5017.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、つまり総指揮の私に問題があると」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_08.png"]
[voice storage="data1/ボイス/v_ufj3701.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"]
ん？
[p]
[playbgm storage="data1/音楽/bgm22.ogg" time="2000"]
あ、あれ？　僕のことを庇ってくれるのは嬉しいけど、話がおかしな方へ向かっているような？でも規定の時間内で全力を出している、それを責めるべきじゃないというユルシュール様の言葉にも筋は通ってるし、庇われている側なのもあって、宥めるための上手い言葉が思いつかない。でもルナ様に問題があるということだけはないような？
[p]
[voice storage="data1/ボイス/v_ufj3702.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「責めるどころか朝日の功を労うべきじゃありません？　ルナは厳しすぎます」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_05.png"]
[voice storage="data1/ボイス/v_lun5018.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日の献身は理解も感謝もしているつもりだが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_ufj3703.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でしょう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_00.png"]
[voice storage="data1/ボイス/v_lun5019.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それにしても随分とうちの使用人に優しくなったものだな。何があった？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_01.png"]
ルナ様は数秒考えたあとに「ああ」と声を漏らした。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_02.png"]
[voice storage="data1/ボイス/v_lun5020.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんとなくユーシェの気持ちはわかったが、それでも甘やかされては困る」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
[voice storage="data1/ボイス/v_lun5021.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こう言っては何だが、たとえ私のスケジューリングに無理があるとしても、言うべきときに注意をしなければ進行が遅れるだけだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
[voice storage="data1/ボイス/v_ufj3704.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日がかわいそうです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_05.png"]
[voice storage="data1/ボイス/v_lun5022.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もちろん朝日の努力とかかっている負担は認めている。それは理解していると説明した上で注意をしているつもりだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_ufj3705.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日がかわいそうです」正論に対して真っ向から感情論で反論するユルシュール様。
[p]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュ.png"]
[playse storage="data5/効果音/se145.ogg" channel="1"]
フォローしたいけど、遅れている原因の自分が「まあまあ」なんて言葉を口にできるわけもなく。
[p]
[voice storage="data11/ボイス/v_asa3778.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございますユルシュール様。これからも一層の努力をいたします」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_ufj3706.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日は日頃から充分努力をしています」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_05.png"]
僕のフォローすらも感情論で真っ二つのユルシュール様だった。
[p]
[voice storage="data1/ボイス/v_lun5023.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「埒が明かないな。こうなったら朝日に決めさせよう。君はどちらの支持をする？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_05.png"]
[voice storage="data11/ボイス/v_asa3779.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は！？」
[p]
[faceimg file="朝日/ASA_F_5_0_15"]
なんて惨いことを言いだすんだろう。結果のわかりきったこの状況で。
[p]
[voice storage="data1/ボイス/v_lun5024.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日が今後どういう対応をするかで決着をつけようじゃないか。その方がユーシェもわかりやすいだろう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_05.png"]
ルナ様は軽くお怒りのご様子だ。そうでなければ、こんな残酷な決着のつけ方を選ばないはずだ。しかもユルシュール様は（何故か）自分が選ばれると信じているに違いないきらっきらした目で僕を見てる。勝利を確信しきっている目だ。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_08.png"]
[voice storage="data11/ボイス/v_asa3780.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぃぇそのどちらが、ではなくルナ様のお言葉を重く受けとめ、ユルシュール様の優しさを胸に抱いて今後は製作に臨みたいと……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun5025.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「玉虫色の答えはいい。私とユーシェはいま、意地を譲れない状態にある。どちらの味方をするのかと聞いている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
酷い。こんな純粋な目をしたユルシュール様に現実を見せろと。蒼い瞳が美しすぎる。しかし鮮烈の紅い瞳はだんまりさえも許さなかった。
[p]
[voice storage="data1/ボイス/v_lun5026.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君がいま学院へ通えているのは誰のお陰だ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_08.png"]
[voice storage="data11/ボイス/v_asa3781.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様です」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_lun5027.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ではどちらの味方をするべきかわかるな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_09.png"]
[voice storage="data11/ボイス/v_asa3782.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様です」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
僕が頭を下げながら告げた瞬間、ユルシュール様の表情がぴきりと固まった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_07.png"]
[voice storage="data1/ボイス/v_lun5028.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大変に気分がいい。というわけで決着はついた。失せろ負け猿」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_ufj3707.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うっ、ううっ……負けてなんていませんわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_05.png"]
[voice storage="data1/ボイス/v_lun5029.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ではもう一度聞こう。朝日、君は誰の味方だ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_09.png"]
[voice storage="data11/ボイス/v_asa3783.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様です」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3708.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日の臆病者！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_0_05.png"]
ごめんなさい。でもルナ様には逆らえません。
[p]
[voice storage="data1/ボイス/v_lun5030.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まだ醜態を晒すつもりか？　さっさと去るがいい。猿だけにだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_09.png"]
[voice storage="data1/ボイス/v_ufj3709.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「上手くもなんともありませんわ、この馬鹿主従！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_3_1_09.png"]
大きな声を残して、ユルシュール様は怒って行ってしまった。
[p]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se112.ogg" channel="1"]
申し訳ありません、ユルシュール様……後で部屋に顔を出してフォローしておかないと。
[p]
[voice storage="data1/ボイス/v_lun5031.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「馬と鹿だと、身長差で考えれば君が馬で私が鹿だな。ん？　鹿ってどう鳴くんだ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_02.png"]
[voice storage="data1/ボイス/v_lun5032.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、今日の夕飯は鹿鍋にしよう。鳴き声を確認したあとで君が捌いて……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa3784.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「嫌ですよ！」
[p]
[faceimg file="朝日/ASA_F_5_0_17"]
[stopbgm]
[playse storage="data5/効果音/se149.ogg" channel="1"]
いくらルナ様には逆らえないと言っても、従えない命令もあることにはあった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg05a.png"]
[layopt layer=1 page=fore visible=false]
ルナ様と別れたあとは、これ以上遅らせるわけにはいかないので型紙に集中した。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
でも、今夜はユルシュール様のお手伝いが出来ないことだけは伝えておかなくては……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
夕食のときは機会を作れなかった（ちなみに鹿鍋も作ってません）。仕方ないから、謝罪のために彼女の部屋を訪れよう。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
まさか会ってくれない、なんてことはないと思いたい。
[p]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3785.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様、朝日です。よろしいでしょうか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[playse storage="data5/効果音/se234.ogg" channel="1"]
ドアは内側から開いた。とりあえず会ったら謝ろう。部屋の中へ足を踏みいれると、ドアのすぐ側にひとが立っていた。
[p]
[layopt layer=1 page=fore visible=false]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg10c.png"]
わっ。
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
怒って……はいないみたいだけど頬を膨らませてる。１００％拗ねている。
[p]
[voice storage="data11/ボイス/v_asa3786.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様……が自らドアを？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
こくん。と一度うなずく。拗ねてはいても自ら出迎えてくれたらしい。
[p]
[voice storage="data1/ボイス/v_ufj3710.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今日は来ないつもりかと思いました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa3787.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いえ実は……今日は衣装製作をしようと思います。デザイン画を描くことはできないので、謝りにきました」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
わあ。ほっぺた膨らんだ。どころか少し涙ぐんでる？
[p]
[voice storage="data1/ボイス/v_sbj3124.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「はは、お嬢様が甘えてる。まるで大旦那様に洋服を買ってもらえなかったときみたいだよ」
[p]
[faceimg file="サーシャ/SBJ_F_1_0_04"]
[voice storage="data11/ボイス/v_asa3788.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうなんですか？　大旦那様……ということはユルシュール様のお祖父様でしょうか。ユルシュール様がよく甘えていらしたと伺っていたので、お召し物などはいくらでも買ってもらえたのかと……」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_sbj3125.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お祖父様は孫娘を溺愛はしていても、要所では厳しいひとだったよ。理由もなくただ欲しいとねだっただけじゃ、何も与えてはくれないひとだったな」
[p]
[faceimg file="サーシャ/SBJ_F_1_0_05"]
[voice storage="data1/ボイス/v_sbj3126.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「そんなときはいつもその顔になってたよ。でも僕も直に見るのは久しぶりだな。スイスを出て以来かな？」
[p]
[faceimg file="サーシャ/SBJ_F_1_0_00"]
[voice storage="data1/ボイス/v_ufj3711.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「デザイン画を描かないということはもう来ないんですか？　今日で終わりですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa3789.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「違います、また一緒に学びたいと思います。ただルナ様から怒られなくなる段階まで進めさせてください」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3712.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ある程度まで製作が進めば、また私の部屋へ来るんですね？　それならいいですけど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
ユルシュール様は聞き分けがないわけじゃなかった。残念そうにはしているけど。
[p]
[voice storage="data1/ボイス/v_ufj3713.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わかりました、その件はお待ちしていることにします。ですが朝日に言いたいことはもう一つあります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
じろりと睨まれた。う、来たか。
[p]
[voice storage="data1/ボイス/v_ufj3714.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どうしてルナの味方をしたんですか？　てっきり私のことを選んでくれると思っていたのに」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa3790.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……申し訳ありません。僕のお仕えしている方はルナ様ですからご容赦ください」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_ufj3715.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それはわかりますけど、それでも私を選んで欲しかったんです。朝日とはデザイン画を通して親密になれたと思っていたんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa3791.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕もそう思っています。この一週間でユルシュール様には自分の内側を晒し、ユルシュール様からも今までに見たことのない多くの表情を見せていただいたと思っています。とても光栄に思っています」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
目の前の顔がぱあっと明るくなった。本当、そのときの感情がわかりやすいなこのひと。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_ufj3716.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それならルナが無茶を言えば少しくらい逆らってもいいのです。そもそも遊星さんは大蔵家の人間でしょう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa3792.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい」
[p]
[faceimg file="朝日/ASA_F_5_0_34"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
本名を呼ばれてどきりとした。湊は僕をあだ名で呼ぶし、りそなも「兄」と呼ぶから、久しぶりだったせいだ。
[p]
[voice storage="data1/ボイス/v_ufj3717.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「本当の使用人ではないのですから、あまりに理不尽なことを言われたら言いかえしてください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_ufj3718.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私と仲良くしている方が困らされているのを黙って見ているなんてできません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa3793.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それはきっと僕の正体をしっているからです。もし僕を元の使用人のままの立場で考えていただければ、ルナ様の態度は当たり前のことばかりです」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data11/ボイス/v_asa3794.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様がいなければ、僕は今の学院へ通うこともできません」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3719.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ぅ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
学院から居なくなられては困ると思ったんだろう。ユルシュール様が口ごもった。
[p]
[voice storage="data11/ボイス/v_asa3795.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですから今日のことはお許しください。それでもユルシュール様のお気持ちは嬉しかったです」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3719a.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
ユルシュール様はそれでもしばらく納得いかなそうに目を逸らしていた。
[p]
[voice storage="data11/ボイス/v_asa3796.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめんなさい、お気持ちに添えなくて」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
それでももう一度謝った。すると彼女も目は逸らしたまま照れくさそうにして……。
[p]
[voice storage="data1/ボイス/v_ufj3720.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わ、わがまま言ってごめんなさい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
僕の言い分を認めてくれた。やっぱり根は素直なひとなんだ。
[p]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_ufj3721.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「な、なんだかこういうときは」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa3797.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3722.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですわを付けたくなりますわ。ごめんなさいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data11/ボイス/v_asa3798.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは。はい、バランス的にはちょうどいいのかもしれませんね」
[p]
[faceimg file="朝日/ASA_F_5_0_08"]
なんだかんだで半年近く「ですわ」を聞いてたから、それでこそユルシュール様って気もするし。
[p]
[voice storage="data11/ボイス/v_asa3799.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「では、ユルシュール様にもご理解いただけたようですし、今日のところは……」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3723.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そ、そうですね。むしろ製作を終わらせて、早くこちらを優先できるようにしてもらいたいものです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
そうすれば二人のひとに角が立たない。これでめでたしめでたしだ。
[p]
[playse storage="data5/効果音/se227.ogg" channel="1"]
そんな時に、突然鳴ったドアの音。その位置は比較的下の方だった。この屋敷で一番身長が低いひとを考えると、もしかして……？
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_ufj3724.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「どなた？　鍵なら開いていますからどうぞ？」
[p]
[position layer=1 page=fore left=890 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_lun5033.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では失礼する」
[p]
[faceimg file="ルナ/LUN_F_5_0_01"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[playse storage="data5/効果音/se234.ogg" channel="1"]
やっぱりルナ様だった。
[p]
[voice storage="data1/ボイス/v_lun5034.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日の部屋へ行ったらいなかったから、ここかと思ったんだ。正解だったな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data11/ボイス/v_asa3800.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……申し訳ありません。製作は今からしようと……」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_lun5035.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、いい。昼間のことがあったからな。君の性格を考えれば、ユーシェのフォローへ来るのは当然だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
うんうんとルナ様は頷いた。その仕草が僕を責めるためのものではなく、むしろ感心している様子だったから安心した。
[p]
[voice storage="data1/ボイス/v_lun5036.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だがユーシェが朝日を我が物顔で扱っているのは気に入らない。部屋へ入る前に聞こえたぞ。早くこちらを優先しろだと？　私の使用人をなんだと思っている？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_05.png"]
うっ。聞こえちゃったんだ。「デザイン画のことです」と説明したいけど、ユルシュール様は陰で必死に努力していることを、誰よりもルナ様に知られたくないのだから言えるわけがない。ルナ様が現れてから、ユルシュール様は普段の態度に戻っていた。フンと鼻を鳴らして正面から相対する。
[p]
[voice storage="data1/ボイス/v_ufj3725.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「言ったとおりの意味です。あなたのように有能な人間を雑に扱う主人より、私のような心優しい人間のもとへ来た方が、朝日の為だということです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_lun5037.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう。私のメイドをそれほど気に入ったのか。だがもう昼間のことを忘れているようだな。朝日は私の命令に逆らえない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_09.png"]
ルナ様の口端がにやりと邪悪に曲がった。はいこれから朝日に無茶ぶりしますよというサインだ。
[p]
[voice storage="data1/ボイス/v_lun5038.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。腕立て伏せ３０回。この場で」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data11/ボイス/v_asa3801.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_lun5039.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私に何度も同じ命令を言わせるな。腕立て伏せをしろ。一度聞きかえしたから難易度を上げる。指立て伏せ５０回だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[voice storage="data11/ボイス/v_asa3802.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「か、かしこまりました！」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
[playse storage="data5/効果音/se215.ogg" channel="1"]
僕が両手を床に付けてうつ伏せになると、ユルシュール様の顔はみるみる赤くなっていった。
[p]
[voice storage="data11/ボイス/v_asa3803.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いっち、にーぃ、さーん……」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[playse storage="data5/効果音/se208.ogg" channel="1" loop="2"]
[voice storage="data1/ボイス/v_sbj3127.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「[ruby text="おや"]美[/ruby]？　実に美しいユ美立て伏せだ。私も負けてられないな」
[p]
[faceimg file="サーシャ/SBJ_F_1_0_17"]
[playse storage="data5/効果音/se208.ogg" channel="1" loop="2"]
何故か僕とサーシャさんは横に並んで指立て伏せを始めた。常日頃から鍛えているサーシャさんのペースは早かった。
[p]
[playse storage="data5/効果音/se208.ogg" channel="2" loop="infinity"]
[voice storage="data1/ボイス/v_ufj3726.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「好きでやっているサーシャはともかく、朝日に理由もなくこんなことをさせるなんて許せません！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[voice storage="data1/ボイス/v_lun5040.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それも私の気分ひとつだ。朝日、それが終わったらスクワットだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_09.png"]
[voice storage="data11/ボイス/v_asa3804.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。かしこまりました……十七、回っ……！」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_sbj3128.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「迸る汗すら『美・サマーアゲイン』……」
[p]
[faceimg file="サーシャ/SBJ_F_1_0_14"]
[playse storage="data5/効果音/se153.ogg" channel="2"]
[voice storage="data1/ボイス/v_ufj3727.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「やめさせないと許しませんわーっ！」
[p]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_3_2_00.png"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun5041.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お、久しぶりにですわが出たな。いいぞユーシェ、私はそっちの君の方が好きだな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_09.png"]
結局、ユルシュール様がルナ様の体を揺らしはじめたのでスクワットは許してもらった。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[playse storage="data9/効果音/se013.ogg" channel="1"]
だけど、僕とユルシュール様が仲良くなっていることをルナ様に知られてしまった。デザイン画のことまでバレないといいけど。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data1/ボイス/v_lun5042.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「だいぶ気に入られてるな」部屋から出て二人で廊下を歩いていたら、ルナ様から指摘された。
[p]
[voice storage="data11/ボイス/v_asa3805.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その……ようですね。ありがたいことだと思います」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun5043.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「きっとデザインを決めた日に、君がユーシェに一票を入れたからだな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[voice storage="data11/ボイス/v_asa3806.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_lun5044.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その瞬間に彼女がどう思ったのかはわからないが、自分のデザインを認めてくれた相手に好意を持たない人間などいない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
[voice storage="data1/ボイス/v_lun5045.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しばらく経って思いだしたら、嬉しくて仕方なくなったんだろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data1/ボイス/v_lun5046.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ま、その点で私は残念だったわけだが、君の本音はユーシェの心に届いたんだ。よかったな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
実際は仲良くしてもらってる理由の中の色々な要因の一つなんだと思う。でもあのとき一人で主張したことも、いま考えると、とても大切だったのかもしれない。
[p]
[voice storage="data11/ボイス/v_asa3807.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、仰るとおりかもしれません。嬉しく思います」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
あの時は自分の感情だけでものを言って……と悔いたりもしたけど、ユルシュール様のデザインが好きだと言えて良かった。
[p]
[voice storage="data1/ボイス/v_lun5047.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それもあって少し妬いたから意地悪をした。悪かったな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_00.png"]
[voice storage="data11/ボイス/v_asa3808.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いえ。自分の[ruby text="もの"]占有[/ruby]だと妬いていただけたことを嬉しく思います」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_lun5048.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それと昼間のこともだ。ユーシェの言うことにも一理ある。私の段取りには無理があったのかもしれない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[voice storage="data11/ボイス/v_asa3809.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
意外だった。ルナ様が自分の決めたことに疑問を覚えるなんて。それも、本来口にしてはいけない僕の前で。
[p]
[voice storage="data1/ボイス/v_lun5049.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ、それでも……九月末までを目標とすることは、今のところ変えずに進める。よろしく頼む」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data11/ボイス/v_asa3810.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
ショーの衣装製作と、ユルシュール様の応援、どちらも同じくらい頑張れればいいなと思った。
[p]
[cm]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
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
[jump storage="scenario/本編/U08_02A.ks" target="*MAIN"]
