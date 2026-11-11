; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"青春は存在意義を自問する季節\"|\"８月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/Y08_02A.ks" target="*MAIN"]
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
[position layer=0 page=back left=$centerx top=600]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
八月に入っていた。
[p]
[playse storage="data5/効果音/se765.ogg" channel="2"]
十二月のショーに向けた皆さまお集まりでの服作りは、すっかり夏休みの日課となっていた。
[p]
[playbgm storage="data1/音楽/bgm10.ogg"]
まだまだ完成には遠いけど、いまのところ万事が予定通り……いや、予定よりも順調に進んでいるぐらいだ。当初の意欲が日ごと形となってゆくにつれ、僕らの士気も目に見えて高まっているのだった。しかし、もちろん、ときには挫折や苦悩だってある。
[p]
[stopse channel="2"]
[cm]
[cm]
[position layer=0 page=back left=0 top=$centery]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
[image layer=13 page=fore storage="effect/集中線1"]
[image layer=2 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_l_1_0_05.png"]
[faceimg show="true"]
[playbgm storage="data1/音楽/bgm02.ogg"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[voice storage="data1/ボイス/v_min6082.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あーーーーもーーーー！」
[p]
[font size="36:36"]
たとえば今日は湊が爆発した。
[p]
[font size="24:24"]
[layopt layer=13 page=fore visible=false]
[voice storage="data1/ボイス/v_min6083.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「消えてしまいたい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_1_0_06.png"]
[playse storage="data5/効果音/se826.ogg" channel="1"]
そして落ちこんだ。
[p]
[voice storage="data11/ボイス/v_asa4242.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうかなさいましたか、湊お嬢様？」
[p]
[position layer=1 page=fore left=$left top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_01.png"]
[position layer=3 page=fore left=$right top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[faceimg file="朝日/ASA_F_1_0_04"]
[voice storage="data1/ボイス/v_min6084.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どうもしない」
[p]
[image layer=2 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_m_1_1_09.png"]
どうもしないとは思えない声が返ってきた。
[p]
[voice storage="data1/ボイス/v_min6085.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「むしろ、どうもしない自分に軽く凹む」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_1_1_08.png"]
[voice storage="data1/ボイス/v_min6086.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ていうか、どうでもいい存在でしかない自分に激しく凹む」
[p]
[image layer=2 page=fore storage="data9/立ち絵/柳ヶ瀬湊/min_s_1_1_08.png"]
湊は作業を続けながらも、器用に体を斜めに倒していた。
[p]
[voice storage="data1/ボイス/v_lun6445.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「随分と抽象的な愚痴だな」
[p]
[faceimg file="ルナ/LUN_F_1_2_01"]
ふだん手を動かすと口が動かなくなるルナ様が、ちょうど区切りのいいところだったみたいだ、ティータイムの語調で入ってきた。
[p]
[voice storage="data1/ボイス/v_lun6446.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「聞いてやろう。論旨を明確にして、さあもう一度話せ」
[p]
[faceimg file="ルナ/LUN_F_1_0_09"]
[voice storage="data1/ボイス/v_min6087.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_07.png"]
湊は「作業中の私語は慎め」などの反論を想定していたようだ。一同の視線を集めると、急に口が重くなった。
[p]
[voice storage="data1/ボイス/v_min6088.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、その、べつに、改まってメーカクに語るほど深刻なこっちゃないんですけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_13.png"]
なぜ敬語。
[p]
[voice storage="data1/ボイス/v_min6089.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ただ、その、みんなすごいなあ……って」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_03.png"]
[voice storage="data1/ボイス/v_ufj6412.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、私がすごいことは知ってますけど。なんですの、今更」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data1/ボイス/v_lun6447.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今度は抽象的な嫉妬か？」
[p]
[faceimg file="ルナ/LUN_F_1_2_01"]
[voice storage="data1/ボイス/v_min6090.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちゃうねん。そもそもワテ、嫉妬できる土俵にすら立ってないねん」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
なぜいんちき方言。
[p]
[voice storage="data1/ボイス/v_miz6020.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お相撲の話？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_02.png"]
[voice storage="data1/ボイス/v_min6091.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちゃうでゴワス！　ちゃうでゴワス！」
[p]
[fx kind="effect" file="effect/effect01" motion="振動" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[playse storage="data5/効果音/se007.ogg" channel="1" loop="4"]
[voice storage="data1/ボイス/v_miz6021.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「い、痛っ……肩を叩かないでください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_09.png"]
[position layer=7 page=fore left=$left top=0]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
でも湊が落ちこんでるのは確かみたいだ。いつもなら軽く十ツッパリは続く張り手が、わずか四ツッパリしか続かなかった。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
かと言って、悩みを相談したいわけでもなさそうだけど。
[p]
[qop name="file4" arg=":1_,file5:09"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
気分転換にでもなればと思い、僕は作業を止めて席を立った。
[p]
[playse storage="data5/効果音/se632.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4243.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「皆さま、新しいお茶をお淹れしますね」
[p]
[faceimg file="朝日/ASA_F_1_0_07"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
今日は名波さん北斗さんサーシャさんがそれぞれの事情で留守。この場にメイドは一人しかいないから、僕が皆さまの分までお世話することになっていた。
[p]
[voice storage="data1/ボイス/v_min6092.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日いいよ、私がやるよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[voice storage="data11/ボイス/v_asa4244.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
予期せぬ申し出と共に湊が駆けよってきて、結果、僕らは体をぶつけるようにしてドアノブを同時に掴んでしまった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[playse storage="data5/効果音/se221.ogg" channel="1"]
[voice storage="data1/ボイス/v_min6093.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ひゃっ」
[p]
[font size="24:36"]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4245.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うわっ」
[p]
[fx kind="effect" motion="ぴょこ" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_1_0_33"]
ふたり、弾けたように手を離す。思わず素の声が漏れてしまった。
[p]
[font size="24:24"]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun6448.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いちいち手が触れあったぐらいで過剰反応するな。意識し始めの男女か」
[p]
[position layer=1 page=fore left=$left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[voice storage="data11/ボイス/v_asa4246.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ち、違います、ぶつかったことにびっくりしたんです」
[p]
[faceimg file="朝日/ASA_F_1_0_19"]
たぶん。
[p]
[voice storage="data1/ボイス/v_ufj6413.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんなことより、朝日の悲鳴はまるで殿方みたいでしたわ。良家に仕える子女としてアルマジロ行いですわよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
日本語の慣用句には疎いけれど、洞察力には秀でているユルシュール様だった。
[p]
[voice storage="data11/ボイス/v_asa4247.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ま、まさかそんな、そそ、それを言うならセンザンコウでございますわよ」
[p]
[fx kind="effect" motion="サイン振動" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_1_0_17"]
僕は混乱してわけの分からないことを口走っていた。
[p]
[voice storage="data1/ボイス/v_lun6449.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……そういえばたしかに朝日は、ときどき妙に男らしい声をあげることがあるな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_08.png"]
ぎくぎくっ！
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[playse storage="data5/効果音/se135.ogg" channel="1" loop="2"]
[voice storage="data11/ボイス/v_asa4248.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ、そんなことはございませんですわホーホホホ」
[p]
[fx kind="effect" motion="サイン振動" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_1_0_17"]
[voice storage="data1/ボイス/v_min6094.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あー、それ私のせいかも」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
混乱してスイス的な女性らしさをアピールしていると、僕の素性を知る幼馴染みから助け舟が出された。
[p]
[voice storage="data1/ボイス/v_min6095.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日にはよくカラオケの練習に付きあってもらってるんだけどさ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[voice storage="data1/ボイス/v_min6096.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「男子パートの駆け声とか合いの手も極力リアルにやってもらってるんだよ。へいへいダミ声出してこー、とか結構スパルタでムチ飛ばして」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[voice storage="data11/ボイス/v_asa4249.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そう！　それなんですよ！　湊お嬢様ありがとうございます！　ありがとうございます！」
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_1_0_07"]
[playse storage="data5/効果音/se155.ogg" channel="1"]
湊の素晴らしい機転に、思わず感謝が口をついてしまった。
[p]
[voice storage="data1/ボイス/v_lun6450.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君はなぜムチを飛ばされて礼を言うのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[voice storage="data1/ボイス/v_ufj6414.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「しかも気持ち悪いほど感激して……そんなにムチが嬉しいのかしら……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_03.png"]
おかげで別方向の疑惑が生じた気もするけれど、それはそれとして最大の危機は去った。
[p]
[voice storage="data1/ボイス/v_miz6022.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「湊、ずるい。そんな楽しそうなカラオケ、私も入れてほしい」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_1_2_03"]
[voice storage="data1/ボイス/v_min6097.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いいのかい、うちのダミ部は厳しいぜ。遊びじゃなく本気で全国を目指してる猛者揃いだからな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[playse storage="data5/効果音/se206.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz6023.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん、これから毎晩ダミ声のボイトレがんばる。あめんぼ・あかいな・あいうえおー！」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_03.png"]
[faceimg file="花之宮瑞穂/MIZ_F_1_2_05"]
やがて紅白ダミ声歌合戦が始まり、僕にかけられた嫌疑は気付けば雲散霧消していた。
[p]
[playse storage="data9/効果音/se165.ogg" channel="1"]
[playse storage="data5/効果音/se204a.ogg" channel="2"]
湊のおかげだ。湊、ありがとう。
[p]
[voice storage="data1/ボイス/v_ufj6415.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ちょっと貴女たち！　なんて野蛮な声を出してますの、良家の子女としてセンザンコウ行いですわよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
[stopse channel="2"]
あっ、ユルシュール様がまた日本語を間違えていらっしゃる。またルナ様が嘘を教えたのかな。いたずら好きで困った主人です。
[p]
[voice storage="data1/ボイス/v_lun6451.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「で、湊。結局君は何をぼやいてたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_min6098.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え？　あー」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
え、私ぼやいてたっけ？　あー、ぼやいてたか。みたいな顔。
[p]
[voice storage="data1/ボイス/v_min6099.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、私この班で、一番いらん子だなーて思って」
[p]
[layopt layer=1 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[layopt layer=3 page=fore visible=false]
あっさり風味の自虐だった。
[p]
[voice storage="data1/ボイス/v_min6100.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「要のルナは当然として、朝日も瑞穂もユーシェも、誰一人欠けたら駄目って面子じゃん？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[voice storage="data1/ボイス/v_ufj6416.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、そうね。要の私は当然として、朝日も瑞穂もルナも、誰一人欠けてはならない存在ですわね」
[p]
[faceimg file="ユルシュール/UFJ_F_1_1_00"]
[voice storage="data1/ボイス/v_min6101.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それに引き換え、湊さんのおミソっぷりったらもう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
湊にはいつも地味なパートに当たってもらっている。黙々と単調な作業を繰りかえすうち、ナーバスになってしまったのかもしれない。
[p]
[voice storage="data11/ボイス/v_asa4250.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことありません。湊お嬢様だって大事なチームの一員です」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
僕は偽りなく告げた。皆さまも同意して頷いた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_0_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_00.png"]
[voice storage="data1/ボイス/v_miz6024.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうだよ。私たち、湊がいてすごく助かってるよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[voice storage="data1/ボイス/v_min6102.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「すごく……助けてるか、私？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_1_02"]
湊は懐疑的になっていた。
[p]
[voice storage="data1/ボイス/v_min6103.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たとえば？　具体的に」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_1_05"]
[voice storage="data1/ボイス/v_miz6025.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ぐ、具体的に言うと……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
瑞穂様は目を逸らした。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_02.png"]
[stopbgm]
[voice storage="data1/ボイス/v_miz6026.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……いろいろ」
[p]
[font size="16:16"]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_1_06.png"]
[playse storage="data5/効果音/se1010.ogg" channel="1"]
しかも具体的に言えなかった。
[p]
[font size="24:24"]
[stopbgm]
[voice storage="data1/ボイス/v_lun6452.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何を言いだすかと思えば……案ずるな、湊」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
そこで助け舟を出してきたのがチームの要ルナ様だ。
[p]
[voice storage="data1/ボイス/v_lun6453.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「気負わなくていいんだ。君の戦力など最初からまったく当てにしてない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_1_09.png"]
[stopbgm]
[playse storage="data5/効果音/se224.ogg" channel="1" vol="200"]
[voice storage="data1/ボイス/v_min6104.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ザ・ショック！」
[p]
[font size="30:50"]
[layopt layer=0 page=back visible=false]
[faceimg file="柳ヶ瀬湊/MIN_F_1_1_07"]
[playse storage="data5/効果音/se137.ogg" channel="1"]
善意の伝え方がびっくりするほど不器用なルナ様だった（しかも何故かエエコト言うたった顔だった）。
[p]
[font size="24:24"]
[layopt layer=0 page=back visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[stopbgm]
[voice storage="data1/ボイス/v_ufj6417.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「湊、あなたの存在は本当に助かっていますわよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[playse storage="data5/効果音/se224.ogg" channel="1" vol="200"]
ああ、いよいよユルシュール様さえもが、見兼ねて慰めの言葉を。
[p]
[voice storage="data1/ボイス/v_ufj6418.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今日のようにサーシャたちが不在の日は、とくに重宝しますわ。よく働いてくれますものね。コピーとか、お茶汲みとか、買い出しとか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[stopbgm]
[voice storage="data1/ボイス/v_min6105.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「結婚までの腰掛けＯＬか！」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_1_2_05"]
わあ、西洋の貴族のご息女が、ハリセンで後頭部ひっぱたかれてる。
[p]
[fx kind="effect" motion="フラッシュ" speed="100"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[playse storage="data5/効果音/se107.ogg" channel="1"]
[voice storage="data1/ボイス/v_min6106.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おまえら、もっとマシな慰め方はできんのかー！　はい、次！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_1_0_05.png"]
[stopbgm]
それから僕たちは「湊がいてくれて良かった１００の理由」を議題に小休止した。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg01c.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[stopbgm]
その夜。
[p]
[playse storage="data5/効果音/se769.ogg" channel="2"]
服作りもメイド仕事も終え、ひとり部屋でまったりしていた時間帯。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
入浴仕度を整えながら、そういえば湊の悩みって何だったのかなあ、なんて昼間の件を思いだしていたら。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[stopse channel="2"]
扉が叩かれた。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
出張（自称）から帰ってきたサーシャさんだった
[p]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[voice storage="data1/ボイス/v_sbj6020.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「やあ仔犬ちゃん、素敵な夜をお過ごしのところ済まないね。今日はうちのお姫さまが世話になってありがとう」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_05.png"]
わざわざお礼を言いに来てくれるなんて、意外と律儀なひとだ。
[p]
[voice storage="data11/ボイス/v_asa4251.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえいえ、こちらこそ楽しくお仕事させていただきました」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_sbj6021.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「そのお礼というわけではないけれど、これは今日の旅のお美やげだよ。どうか受けとっておくれ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa4252.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ、そんな！　結構ですよ、気を遣っていただかなくても」
[p]
[faceimg file="朝日/ASA_F_5_0_15"]
[voice storage="data1/ボイス/v_sbj6022.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「なあに、遠慮はノーサンクス。ほんのつまらない物さ。それじゃグッナイ、夢で待ってる」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_04.png"]
ウィンクと投げキッスを残して彼？　彼女？　は去った。
[p]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se_キラキラ.ogg" channel="2"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
部屋に戻って、いただいた紙袋を開けてみると、古き良き観光地名物・三角ペナントだった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[playse storage="data5/効果音/se628.ogg" channel="1"]
閑雅な寺社をバックに、サーシャさんが艶めかしい半裸姿で女豹のポーズをきめている図案。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[playse storage="data5/効果音/se1010.ogg" channel="2" delay="1000"]
つまらない物という言葉がよみがえって、思わず「ほんとだあ」って言いそうになったけど言いません。ひとの価値観は多様です。ところでこれ、いったいどこのお土産なんだろう。肝心の地名に、あられもないサーシャさんが被ってて判読不能……
[p]
[playse storage="data5/効果音/se227.ogg" channel="1"]
そしてまたノックの音。僕はペナントを紙袋に戻してドアを開けた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_00.png"]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[voice storage="data1/ボイス/v_hok6011.ogg"]
[font color="#99ccff"]杉村北斗[/font][r]「夜分に失礼いたします」今度は北斗さんだった。
[p]
[voice storage="data1/ボイス/v_hok6012.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「小倉さんに置かれましては、本日わたくし共の主人が世話になりましたこと、深くお礼申しあげます」
[p]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_s_1_0_04.png"]
彼女は言葉どおり深々と頭を下げた。
[p]
[voice storage="data11/ボイス/v_asa4253.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえいえ、こちらこそ楽しくお仕事させていただきました」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_hok6013.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「それはそれといたしまして」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa4254.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_hok6014.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ときにお尋ねします。清楚可憐で知られる瑞穂お嬢様が今宵、北欧系デスメタルバンドのデスＰＶをご覧になりながら熱心にデスボイスの発声練習をデスなさっているのですが、なにか心当たりはございませんデスか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_05.png"]
[playse storage="data5/効果音/se148.ogg" channel="1"]
あります。デスあります。だけど北斗さんの手に大振りの戦斧が握られていたから、僕は桜屋敷がデスＣＤのジャケットアートよろしく血の惨劇に染まる事態を恐れて、首をぶるんぶるん横に振った。
[p]
[playse storage="data5/効果音/se125.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4255.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「知りません。デス知りません」
[p]
[faceimg file="朝日/ASA_F_5_0_17"]
[voice storage="data1/ボイス/v_hok6015.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「そうデスか、では良い夜を。汝に精霊の加護デスあらんことを」
[p]
[image layer=2 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
そして罪人には血の裁きあれ。などとデス呟きながら北斗さんはデス去った。
[p]
[layopt layer=2 page=fore visible=false]
禍々しい戦斧を死体のように引きずるその背中を、僕はしばらく見送った。ごろごろと重く響くその低音は、まるで不吉な雷鳴のようだった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
チェアーに戻って生あることを大地の神に感謝していると、また扉が叩かれた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
サーシャさん、北斗さん、と来たから次は彼女だろう。
[p]
[playse storage="data5/効果音/se227.ogg" channel="1"]
三人とも普段は、自由というか奔放というか好き勝手というか……な生き方だけど、流石はプロ。仕事のこととなると後輩の僕なんかにも、きちんと礼儀を通されるのですね。そういうところ、かっこいいなあって思う。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[faceimg file="none"]
[playse storage="data5/効果音/se235.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4256.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「はいはい、お待ちしておりました名波さん」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_min6107.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「どっこい柳ヶ瀬さんだ！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_04.png"]
[playbgm storage="data1/音楽/bgm02.ogg"]
[playse storage="data5/効果音/se814.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4257.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あれ？　なんだ、湊か」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
言葉選びを間違えたら、湊が険しい顔になった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
[playse storage="data5/効果音/se148.ogg" channel="1" vol="200"]
[voice storage="data1/ボイス/v_min6108.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんだ湊か！？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_0_05.png"]
[voice storage="data11/ボイス/v_asa4258.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ！　いや！　違っ……うんですよ、湊お嬢様。てっきり名波さんだと思いましたので……」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_15"]
[voice storage="data1/ボイス/v_min6109.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「こ、こんな夜更けに……部屋で七愛を待っていた……？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_m_5_2_08.png"]
険しさが増していった。
[p]
[voice storage="data11/ボイス/v_asa4259.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あわわわわ」
[p]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_17"]
僕は彼女を部屋へ引きいれて「なんだ湊か」に至る経緯を説明した。
[p]
[fx kind="effect" motion="def"]
[layopt layer=2 page=fore visible=false]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[playbgm storage="data1/音楽/bgm11.ogg" time="2000"]
[voice storage="data1/ボイス/v_min6110.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「やっぱりサーシャさんも北斗さんも来たんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_04.png"]
説明したら嫌疑はあっさり晴れた。証拠物件として提出した三角ペナントが効を奏したのかもしれない。
[p]
[voice storage="data1/ボイス/v_min6111.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「同じ同じ。私も七愛の代理で来たから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_04.png"]
[voice storage="data11/ボイス/v_asa4260.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「代理？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_min6112.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、あの子から伝言。『きょう一日、主人が世話になりました』だって」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_00.png"]
[voice storage="data11/ボイス/v_asa4261.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、なるほど。でしたら名波さんには、こちらこそ楽しくお仕事させていただきましたとお伝えください」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
なぜ当人が直接いらっしゃってくれないのかは……うん、聞くまでもないか。
[p]
[voice storage="data1/ボイス/v_min6113.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ああっ！　違うよっ？　べつに七愛が『朝日』のこと嫌ってるわけじゃないよ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_09.png"]
[voice storage="data11/ボイス/v_asa4262.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そうなんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
これが世にいう、優しい嘘というものですね。
[p]
[playse storage="data9/効果音/se02_04.ogg" channel="2"]
[voice storage="data1/ボイス/v_min6114.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たぶん七愛は気を利かせてくれたんだよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_00.png"]
[stopse channel="2"]
[voice storage="data11/ボイス/v_asa4263.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どういうこと？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_min6115.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だから、その、口実をくれたって言うか……私がゆうちょの部屋へ行きやすいように……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_12.png"]
湊は下を向いて不明瞭に呟きながら、サーシャさんの三角ペナントをふにゃふにゃと弄んでいた。
[p]
[voice storage="data11/ボイス/v_asa4264.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、もしよかったら、それあげるけど」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_min6116.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いらない」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_04.png"]
そこだけは正面きって明瞭だった。僕はあははと笑って、彼女もくすっと吹いて、穏やかな一瞬が流れた。そして静寂。
[p]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_min6117.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん。それだけなんだけど」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_1_04"]
湊は座ったまま、背筋を反らし気味に伸ばした。「さて帰るか」とも「さて別の話でもしようか」とも言いだせる曖昧な姿勢で一瞬止まる。しかし彼女がどちらを望んでるかは伝わってきた。僕は立ちあがった。
[p]
[playse storage="data5/効果音/布～すれる音.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4265.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちょっと待ってて。お茶淹れてくる」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_min6118.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わあい、さんくー」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_5_0_08"]
湊は尾てい骨を支点に、体をゆったり後ろへ傾け……ようとして急停止。
[p]
[voice storage="data1/ボイス/v_min6119.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃなくて！　だから逆！　ゆうちょ座っててよ、そういうのはフツー女子の仕事でしょーが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_05.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4266.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええー？　そういう考え、前時代的じゃない？　いまは男女同権の世の中だよ」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min6120.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうかもだけど、今はそういう思想的な話じゃなくて。なけなしの女子力見せたいっていう、恋する乙女的な話だから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_05.png"]
恋する、なんて臆面もなく言われて、頬に血が集まるのを感じた。
[p]
[voice storage="data11/ボイス/v_asa4267.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いいの！　僕だって、お茶を淹れるのは単なる趣味なんだから」
[p]
[faceimg file="朝日/ASA_F_5_0_28"]
赤くなった顔を見られたくなくて、逃げるようにキッチンへ駆けだした。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
というわけで、紅茶を囲んで深夜のおもてなし。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[voice storage="data1/ボイス/v_min6121.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……あ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_07.png"]
ひと口ふた口含んでから、湊がカップを止めた。
[p]
[voice storage="data1/ボイス/v_min6122.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「こないだ淹れてもらったのと違う」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_07.png"]
[voice storage="data11/ボイス/v_asa4268.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「分かる？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
感想を求めて淹れたわけじゃないけど、やっぱり気付いてもらえると嬉しくなる。お茶を淹れるのが趣味、なんて言って飛びだした手前、適当なものは出せないと思ったから。
[p]
[voice storage="data1/ボイス/v_min6123.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんて言うか、ほら、香りが……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_02.png"]
くんくん、と湯気を鼻腔に刺す湊。
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_00.png"]
[voice storage="data1/ボイス/v_min6124.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……うん、なんて言うかだよね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_04.png"]
香りを表す語彙というものは、あらかじめ意識して会得しておかないと、なかなか咄嗟には出てこないものだ。
[p]
[voice storage="data11/ボイス/v_asa4269.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「果樹園のほとりに吹く風のような、優しい土の香り？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_min6125.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おー、そんなだ！　ゆうちょ、すごい」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_04.png"]
ティーブレンダーのハミルトン先生が口にした形容を拝借しただけなのだけど。
[p]
[voice storage="data1/ボイス/v_min6126.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「こないだのと違う茶葉なん？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_00.png"]
[voice storage="data11/ボイス/v_asa4270.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「[ruby text="ファーム"]農園[/ruby]は違うけど、基本的には同じものだよ。差が感じられたなら、それは淹れ方のせいだと思う」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data11/ボイス/v_asa4271.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湯温と蒸らし時間に気を遣って、香りが立つように淹れてみたんだ。でも寝る前だから、味は薄目にしてあるよ」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_min6127.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はー……すごいね、本格的なんだね……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_07.png"]
[voice storage="data11/ボイス/v_asa4272.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「全然だよ。僕はプロから教わったレシピをマニュアル通りに実践してるだけだもん」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
もし本格的と謳うならば、より高度なセンスや経験を便りに、素材や環境に合致した細やかな微調整が為されるべきだろう。
[p]
[voice storage="data1/ボイス/v_min6128.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いやいや、そんなことを簡単に言えちゃう時点で十分すごいやって話さ、要は」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_04.png"]
[voice storage="data11/ボイス/v_asa4273.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことないってば。僕の場合、調理の基礎が一通り身についてるから、ちょっと他人よりアドバンテージがあるだけだよ」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_min6129.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、だから、そういうところがさ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_02.png"]
彼女は左腕を伸ばし、僕の前に手のひらをかざしながら言った。なんの身ぶりだろう。
[p]
[voice storage="data1/ボイス/v_min6130.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はぁー」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_00.png"]
脱力して、腕もぶらり。
[p]
[voice storage="data1/ボイス/v_min6131.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「昔は木登りだって魚獲りだって、私の方が上手かったのになあ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_04.png"]
[voice storage="data11/ボイス/v_asa4274.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わあ、懐かしい！　そうそう、缶蹴りもドッジボールもウイクエごっこも湊は最強だったよね」
[p]
[faceimg file="朝日/ASA_F_5_0_08"]
[voice storage="data1/ボイス/v_min6132.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たはは……あれはあれで、実は子供なりに必死だった部分もあったんだけどさ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_03.png"]
[voice storage="data1/ボイス/v_min6133.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほら、都会の学校でしょ？　田舎からやってきた転校生、っていうキャラに望まれる役どころがあるんだろーなーとか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_02.png"]
[voice storage="data11/ボイス/v_asa4275.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうなんだ……でも格好よかったよ」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
そうだ。日本に来るまでずっと籠の中の鳥だったぼくに、みんなと笑いながら走る楽しさを教えてくれたのは彼女だった。外の世界を知らなかった青白い僕に、いろんなことを教えてくれたのは湊なんだ。だから。
[p]
[voice storage="data1/ボイス/v_min6134.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんだか弟に身長を越された姉の気分だなあ。ゆうちょはいつの間に私より出来る子になっちゃったんだよ、もう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_05.png"]
だから、僕の頼もしい幼馴染みがそんなことを言うから、びっくりしてしまった。
[p]
[voice storage="data11/ボイス/v_asa4276.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なに言ってるの？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
思わず真顔で訊いてしまった。さっぱり意味が分からない。
[p]
[voice storage="data1/ボイス/v_min6135.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だーってさ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_09.png"]
湊はおどけて唇を尖らせてみせた。
[p]
[voice storage="data1/ボイス/v_min6136.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんか遠いなあって思うじゃん」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_02.png"]
[voice storage="data1/ボイス/v_min6137.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そりゃーゆうちょは昔から出来る子だったけど、今よりはもうちょっと届きそうな距離だった気がするんだよなあ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_03.png"]
ふたたび手のひらを突きだし、ぱくぱく開いて、また下げた。
[p]
[voice storage="data1/ボイス/v_min6138.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「昼間だって私、ぜんぜん役に立ってなかったし」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_5_0_06.png"]
[voice storage="data11/ボイス/v_asa4277.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だから、そんなことないって言ったじゃない」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
サロンでの雑談を思いだす。被服の勉強を始めて間もない湊が、一日の長がある僕らに対して劣等意識を感じるのは仕方ないのかもしれない。だけど。
[p]
[voice storage="data11/ボイス/v_asa4278.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕の方こそ、湊にはさんざん助けられっぱなしなのに」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_min6139.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ええ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_04.png"]
疑わしげに苦笑しながら、彼女はカップを口元へ運ぶ。
[p]
[voice storage="data11/ボイス/v_asa4279.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうだよ。今日だって、ルナ様やユルシュール様に僕の秘密がばれそうになったとき、咄嗟に助けてくれたのは湊だよ」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data11/ボイス/v_asa4280.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「今日だけじゃなくて、今までにも同じようなこと何度かあったけど、そのたび湊が助けてくれたんだよ」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_min6140.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうだっけ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_02.png"]
ずずー、と音を立て啜る無作法は、彼女なりの照れ隠しに聞こえた。
[p]
[voice storage="data1/ボイス/v_min6141.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも、そんなのは、たまたま私がゆうちょの事情を知ってるからじゃん」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_2_00.png"]
[voice storage="data11/ボイス/v_asa4281.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。湊でよかった」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data11/ボイス/v_asa4282.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いつも信頼できる湊がそばにいて、いざというとき助けてくれる。そんな安心感が、僕の支えになってるんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data11/ボイス/v_asa4283.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だからすごく有難い。いてもらわなくちゃやだ、困る」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
僕は相手を正面から見据えて断言した。
[p]
[voice storage="data1/ボイス/v_min6142.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_17.png"]
彼女は一瞬、呆けたように固まった。
[p]
[voice storage="data1/ボイス/v_min6143.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……お、おう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_1_12.png"]
しかしすぐに頬が赤くなった。声はひっくり返っていた。
[p]
[voice storage="data1/ボイス/v_min6144.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わか、わかった。助けてやる。どんと来い」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_12.png"]
言葉のわりに目を合わせようとしない、湊のどぎまぎした反応で気が付いた。冷静に考えると、僕はいま結構恥ずかしいことを口走ってしまった気がする。
[p]
[voice storage="data11/ボイス/v_asa4284.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの……」
[p]
[faceimg file="朝日/ASA_F_5_0_19"]
[voice storage="data11/ボイス/v_asa4285.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そういうわけで……僕は湊が必要だと思ってるから……」
[p]
[faceimg file="朝日/ASA_F_5_0_20"]
[voice storage="data1/ボイス/v_min6145.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いいヨいいヨ！　木登りも魚獲りもじゃんじゃん助けてあげるヨ！　たははは！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_5_0_13.png"]
僕らは互いの紅潮した表情を隠すように、正反対の壁へ向かって話しかけていた。
[p]
[layopt layer=2 page=fore visible=false]
だって──“僕には湊が必要”──声に出してみると、なんとも言えない実感が胸の奥をくすぐったんだ。この甘くてこそばゆい感覚はなんだろう。マンチェスターのどの先生にも習ったことがなかった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg01c.png"]
それから紅茶一杯ぶんのぎこちない静寂を経たものの。二杯目を淹れるころには、僕らの幼い冒険譚を語りあってけらけら大声で笑っていた。その夜の僕は、他の誰でもない大蔵遊星だった。
[p]
[cm]
[cm]
[layopt layer=13 page=fore visible=false]
[stopbgm]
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
[jump storage="scenario/本編/Y08_02A.ks" target="*MAIN"]
