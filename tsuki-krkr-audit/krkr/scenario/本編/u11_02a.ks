; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"二人が幸せでも世界は待ってくれない\"|\"１１月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U11_03A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg08a.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[cm]
[playbgm storage="data1/音楽/bgm10.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「おはようございます、ルナ様。そろそろ登校のお時間です」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_lun5198.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、もうそんな時間か。やはり朝から刺繍はよくないな。入りこめそうになった矢先に現実に引きもどされて不完全燃焼だ」
[p]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「さすがルナ様、刺繍もお上手ですね。今度ぜひご一緒したいです」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_lun5199.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大丈夫か……私はユーシェをからかうのは好きだし、色々な分野で競うあうことは大好きだが、恋愛面で嫉妬されるのだけは自分に経験がないから非常に困る」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえあの、ユーシェは二人で話していても嫉妬はしませんよ？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun5200.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは相手を信頼しているという名目の無神経にもなりかねないぞ？　たとえば自分に置きかえてみたらどうだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_lun5201.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェが他の女性と楽しげに言葉を交わしていたとすれば君はどう思う？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「微笑ましいと思います」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
女性同士で会話してるだけですから。
[p]
[voice storage="data1/ボイス/v_lun5202.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあこういう類のものは、概して自分の目で見るまで事の重大さに気付けないだろうしな。君も自分だけが特別だと思わない方がいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、気を付けます」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
女性相手ならなんの問題もないけど、とりあえず肯定の返事をしておいた。
[p]
[voice storage="data1/ボイス/v_lun5203.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「よし。それはいいとして……君、そろそろユーシェの衣装の型紙を終えて、縫製まで入ってるみたいじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。大変楽しみながら続けています。恐縮ですが、ルナ様のものより良い衣装を仕上げるつもりでいます」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_lun5204.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうでないと張りあいがないからな。楽しみにしてるよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
ここまでお膳立てまでしていただき、ありがとうございます、お優しいルナ様。ただここまでだ。衣装に関して、ルナ様は譲ったり手を抜いたりはしないだろう。つまりここからは本当の意味での真剣勝負だ。
[p]
[voice storage="data1/ボイス/v_lun5205.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さて、二体出す以上、観客の目に平等な映り方をする演出を考えなければいけないな。今日の昼休みにでも、ユーシェも交えて全員で話すか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
演出かあ……最近はまた、めっきりと明るくなったユーシェだから、ルナ様と喧嘩になりそうだ。
[p]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[voice storage="data1/ボイス/v_lun5206.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「私はポコポコした電子音が好きなんだ。ユーシェの選ぶ曲はエレクトロニカじゃない、テクノだ」
[p]
[playbgm storage="data1/音楽/bgm50.ogg"]
[voice storage="data1/ボイス/v_ufj4076.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いますね、何でもテクノにしたがるひと。音の違いがわかっていない証拠です。区別が付いてないのは日本だけで、音楽本場ヨーロッパではジャンル分けがはっきりされています」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
[voice storage="data1/ボイス/v_min3452.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えー……これどっちもあんまり区別つかない。てかずっと同じとこ繰りかえしてるだけだし……サビは？　Ａメロとかは？　歌とかないの？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_0_1_01"]
[voice storage="data1/ボイス/v_lun5207.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ……日本人はＡメロＢメロサビの定型パターンが好きだな。だけどそれがない音楽もあるんだよ湊」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_miz3374.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「思い切って日本のポップスとかどう？」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_0_2_04"]
[voice storage="data1/ボイス/v_lun5208.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もっとアンビエント寄りのものがいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_ufj4077.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナの選ぶ曲は本場ヨーロッパに済む私には合いません。皆さん、私の方が最先端です。私の選ぶ曲を使っておけば間違いはありません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_04.png"]
[voice storage="data1/ボイス/v_miz3375.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それなら同じくらい間違いのない、ジャパニーズポップスがいいと思う」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_0_2_00"]
[voice storage="data1/ボイス/v_lun5209.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェが持ってくる曲はどれも余計な音が入りすぎていてうるさい。あとボーカルなんてもちろん不用だ。そんなに声が欲しいなら、ユーシェがマイクを持って一人で歌っていればいいんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj4078.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「ムキー！　なんですって！」
[p]
ああ……ユーシェ、ムキーって口で言うのは直らないのかなやっぱりこの二人は喧嘩し始めたけど、それだけ仲がいいみたいだ。音楽に罪はないと言って、お互いのお気に入り曲を交換し合っていた。
[p]
[voice storage="data1/ボイス/v_miz3376.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私のジャパニーズポップスも誰か曲を交換しない？」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_0_2_04"]
誰も名乗り出ない。その分野については、ルナ様もユーシェも自ら入っていこうとはしなかった。
[p]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz3377.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「最近はまた素敵な曲が一段と増えて……あ」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_0_2_00"]
[position layer=1 page=fore left=$left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[position layer=3 page=fore left=$right top=0]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat3199.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「お食事中に失礼します。少し気になったことがあったもので」
[p]
[voice storage="data1/ボイス/v_lun5210.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「山吹教諭。いや、この場所なら八千代と呼んだ方がいいか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_yat3200.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「どちらでも構いません。それよりルナ様、大切なご相談が」
[p]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun5211.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　周りにひとがいてもいい話なのか？」
[p]
[voice storage="data1/ボイス/v_yat3201.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はい。というよりここにいる全員に関係することです」それまで楽しげに笑顔を浮かべていたひとも、八千代さんの真顔を崩さない様子を見て、徐々に顔付きを引きしめていった。
[p]
[voice storage="data1/ボイス/v_yat3202.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「確かこのグループは『朝日班』という名前だったと思いますが」
[p]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。恥ずかしながら、そう決められてしまいました」
[p]
[faceimg file="朝日/ASA_F_0_0_05"]
なんて自虐気味に愛想笑いを浮かべて空気を和ませようかと思ったものの、八千代さんは全く調子を崩さずにじっとルナ様を見た。
[p]
[voice storage="data1/ボイス/v_yat3203.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「朝日班では衣装を二着用意しようとしていましたね？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_lun5212.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ。まだ片方のデザイン画は提出していないが、私とユーシェ、二人の衣装を出そうと思っている。いまその演出について話しあっていたところだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_yat3204.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ルナ様。その件ですが、ルールを変えられました」
[p]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_03.png"]
[voice storage="data1/ボイス/v_lun5213.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ルール？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_yat3205.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「学院長から直々の指示がありました。ショーに出す衣装は、一つの班につきモデルは一人までとのことです」
[p]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj4079.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「えっ！？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_07.png"]
[stopbgm]
僕も驚いたけど、それより大きな反応をしたのはユーシェだった。大きな声を出してみんなの視線を集めたあと、眉間に大きな皺を作って八千代さんを見つめる。
[p]
[voice storage="data1/ボイス/v_ufj4080.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どういうことですか？　そんな決まりはなかったはずでしょう！？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
[voice storage="data1/ボイス/v_yat3206.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「それが、先ほどやってきた学院長から突然そのように言われて、私たちも戸惑っているんです」
[p]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_03.png"]
[voice storage="data1/ボイス/v_yat3207.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ただ、今のところ二着以上出そうとしているグループは、私たちが把握している中には朝日班しかなく、他の先生方は反対する理由が特にないんです」
[p]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat3208.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「学院長が強硬に出てしまうと、私も言いかえす理由に乏しく……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_ufj4081.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんな……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
ルナ様かユーシェのどちらかを選ばねばならないとすれば、舞台へ立つ権利があるのはもちろんルナ様だ。元々がルナ様の予定だったし、衣装も既に完成してる。ユーシェもそれはわかっているはずだし、そんなことでルナ様と争うつもりはないだろう。絶望的な宣告だった。ルール自体を変えられてはどうしようもない。大前提が通用しないことになる。文化祭から僕とユーシェのやってきたことが、全て茶番になってしまったような酷い話だった。
[p]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
本人も意識していないのか、ユーシェは膝を付いてしまっていた。力が入らないのか、そのままぺたんと尻餅をついた格好になる。
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[position layer=2 page=fore left=0 top=840]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
[voice storage="data1/ボイス/v_min3453.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ユーシェ、大丈夫！？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_0_0_05"]
[voice storage="data1/ボイス/v_lun5214.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「学院長代理はここへ来ているんだな？　八千代、案内しろ。私が交渉しに行ってやる」
[p]
[voice storage="data1/ボイス/v_lun5215.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日は……」
[p]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[faceimg file="朝日/ASA_F_0_0_16"]
学院長。つまり兄の前に僕が？問われるまでもなくそれは無理だ。兄に正体がバレてしまえば、フィリコレどころかその日を待たずして退学になる。だからと言って、こんな時に何もできないのは……。
[p]
[voice storage="data1/ボイス/v_lun5216.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、心配するな。君があの男に恐怖を覚えてしまうのはわかっている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_lun5217.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が単独で話を付けてきてやる。行くぞ八千代」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_yat3209.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はい」
[p]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
ルナ様は方針を定めると直ぐ様サロンから出ていった。相変わらず颯爽とした決断力だった。それに対して、僕はまだ呆然としていた。困難を覚悟して、対策を練って、それでも進んできたけど、予想もしないところからの天災には太刀打ちのしようがなかった。僕にできることは、落雷の一撃を受けたようにしゃがむユーシェを見て、学院長室へ飛びこみにいきたい本能を抑えることだけだった。
[p]
[stopbgm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg04c.png"]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_03.png"]
[layopt layer=2 page=fore visible=false]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
[voice storage="data1/ボイス/v_lun5218.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「すまない……！」学院から戻ったきたルナ様の一言目は、現状を打開できなかった無念の謝罪だった。昼休みが過ぎたあと、よほどショックが強かったのか、ユーシェはサーシャさんに付きそわれ、一人屋敷へ戻った。血の気の引いた顔は本人の意思を確認するまでもなく心配になるほど弱っていた。ルナ様はユーシェが帰った後から教室へ戻り、難しい顔をして、放課後に再度交渉へ出向いた。僕たちはユーシェの部屋でルナ様の帰りを待っていたけど、その結果が出たらしい。当然、製作なんてできる状態じゃなかった。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_min3454.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「すまないってことは駄目なんだ？　向こうはなんて言ってた？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
[position layer=4 page=fore left=$left top=0]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_03.png"]
[position layer=5 page=fore left=$right top=0]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"]
[voice storage="data1/ボイス/v_lun5219.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それが、まるで話が通じないんだ。私も驚いてる」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[layopt layer=2 page=fore visible=false]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_03.png"]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
そう話すルナ様は、まるで未知のものでも見たかのような目をしながら交渉を思いだしていた。
[p]
[voice storage="data1/ボイス/v_lun5220.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「以前はもう少し、少なくともこちらの話は理解できる相手だと思っていたが……何を聞いても一点張りなんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
[voice storage="data1/ボイス/v_lun5221.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「『朝日班の班長を連れてこい』と。私が代表でいいと話しても『グループ名が朝日というならその本人を連れてこい』としか言わなかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[voice storage="data1/ボイス/v_lun5222.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あまりに言葉が通じないから、八千代も話に参加して説得してもらったが駄目だった。とにかく『朝日という人間を呼べ』しか言わない。こちらが勝手に話を進めてもだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_03.png"]
[voice storage="data1/ボイス/v_lun5223a.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「挑発も交渉も何もかも通じなかった。とても取り引きができる相手とも思えなかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
百戦錬磨のルナ様でも、言葉の通じない相手との交渉はできなかったらしい。その異質さを思いだすかのように、あのルナ様が自分の腕を抱いて不気味がっていた。手の打ち様がない状態に全員が戸惑っている。ただ、一つだけ打てる手があるのもみんなわかっていた。
[p]
[voice storage="data1/ボイス/v_lun5224.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あの学院長は数日間、日本へ滞在するらしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_lun5225.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「昼の間は、しばらく学院長室にいるらしい。話があるならいつでも来いとこちらを拒否している風でもなかった」
[p]
[voice storage="data1/ボイス/v_lun5226.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だが他の人間が行ったところで、私と同じことになるのは目に見えているだろう。つまり……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
そう。向こうの要求がそれである以上、他に解決策の思いつきようがない。
[p]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私が行けばいいんですね」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
僕の声にユーシェがびくりと身体を震わせた。事情を知っている湊も不安そうな目を向けてくれている。でも、それしかないんだ。向こうが僕との対面を望んでいるなら、条件に乗って交渉するしかない。名指しをしている以上、朝日という生徒になんらかの確信めいた悪意があるはずだ。それもこのタイミング、この仕掛け方をしてきたということは、僕がユーシェの衣装を手伝っていることも知っていると考えていい。
[p]
[voice storage="data1/ボイス/v_lun5227.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私も同行しよう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_05.png"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ……その、お気持ちは嬉しいのですが、自分で決着を付けようと思います」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_lun5228.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　もしかして、今まで脅えていたのは生理的なものだと思っていたが、君はあの学院長と因縁でもあるのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、あのひとを恐れています。今回の要求も、私を自分の目の前に引きだすためなのだと思います」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_miz3378.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「酷い……」
[p]
[layopt layer=1 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_06.png"]
[layopt layer=3 page=fore visible=false]
[position layer=4 page=fore left=$left top=0]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_03.png"]
[position layer=5 page=fore left=$right top=0]
[image layer=5 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"]
瑞穂様が兄のやり様に不浄なものでも見るかのように嫌悪感を表した。
[p]
[voice storage="data1/ボイス/v_miz3379.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「きっと以前、朝日に交際を申しこみ、あなたがそれを断ったのでしょう？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_02.png"]
こんな時に勘違いも甚だしかった。
[p]
[voice storage="data1/ボイス/v_miz3380.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ずっと避けられ続けてきたからって、朝日ともう一度会うためだけにそのような策を弄して……なんて卑怯で狡猾な真似をするんでしょう」
[p]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_05.png"]
[voice storage="data1/ボイス/v_miz3381.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「好きな相手にちょっかいをかける……それがどれほど不快なことかわかっていないんだと思う。男性はすぐにそういう真似をするから」
[p]
[voice storage="data1/ボイス/v_miz3382.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日、負けちゃ駄目だからね？　交際を要求されたりしたら、セクハラで訴えてしまいましょう。今の時代ならきっと戦える。負けないで」
[p]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_05.png"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ご心配いただきありがたく思います。お心遣いに感謝します」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
瑞穂節にすっかり毒気を抜かれた僕は、兄に軽い同情すら覚えていた。こんなところで僕との交際を望んでいるという酷い扱いを受けているだなんて、夢にも思わないだろう。
[p]
[voice storage="data1/ボイス/v_lun5229.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……まあ。これからどうするか、大体の方針は決まったな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[layopt layer=2 page=fore visible=false]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
さすがにルナ様は瑞穂様の話を真に受けてはいないようで、今後の対応を考えてくれていた。
[p]
[voice storage="data1/ボイス/v_lun5230.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は今週中に学院長室を訪れ、あの男の要求がなんなのか聞いてこい。できるだけ早い方がいい。いつ状況が変わらないとも限らないからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[voice storage="data1/ボイス/v_lun5231.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その要求の内容によって、私たちにできることがあれば協力は惜しまない。ただし独断はしないこと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[voice storage="data1/ボイス/v_lun5232.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どんな因縁があるかはわからないが、どうしても交渉の場に立つのが不可能だと感じた場合は遠慮なく言ってほしい。同行するのは構わない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ありがとうございます」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[layopt layer=1 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
その決定がされた時点で僕たちは解散した。兄と僕の仲が良好ではないことを知っている湊は、無理はしないでねと言ってくれた。ありがたい。後で部屋へ戻ったら、りそなにも連絡しないといけないな。
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
[position layer=6 page=fore left=$c_left top=0]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_05.png"]
後に残ったのは僕の恋人とその従者。僕は明日、兄と会うつもりはなかった。ユーシェが一度落ちついた段階で話をしたかったからだ。だけどベッドの上へ腰掛けている今のユーシェは、放課後の時よりも顔に生気が戻っていた。
[p]
[voice storage="data1/ボイス/v_ufj4082.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_06.png"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj4083.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん。以前に聞いた話では、学院長はあなたのお兄さんなのでしょう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj4084.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ということは……彼と顔を合わせれば、遊星さんがどうなってしまうのかはわかります」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_03.png"]
[voice storage="data1/ボイス/v_ufj4085.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今回のショーは諦めましょう。遊星さんが学院からいなくなるよりもその方が良いです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_06.png"]
ユーシェは覚悟を決めているみたいだった。目を閉じて、首をゆっくりと横に振る。
[p]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「でも参加するために、ここまで努力してきたのに？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj4086.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さんとの学生生活には変えられません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「この勝負に勝って、自信を取りもどすと言っていたのに」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj4087.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さんが、この学院で学べなくなることの方が重要です」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_05.png"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「せっかく素晴らしいデザインが出来上がったのに」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_03.png"]
それだけは心残りだったらしい。ユーシェの表情が暗く曇った。
[p]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「本当は悔しいんだよね？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj4088.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はい……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_06.png"]
[voice storage="data1/ボイス/v_ufj4089.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「当然です……何度も悔しい思いをして、その度に励まされて、舞台上で挑める機会を経て……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_06.png"]
[voice storage="data1/ボイス/v_ufj4090.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「デザインもあんなに苦労して、ようやく二人共が認めるものを用意できたのに……あんなに喜びあったのに……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_03.png"]
[voice storage="data1/ボイス/v_ufj4091.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それが全て、たった一瞬の出来事でなくなってしまうなんて……！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_06.png"]
[layopt layer=6 page=fore visible=false]
[playse storage="data5/効果音/se235.ogg" channel="1"]
両手で顔を覆うユーシェの頭を抱きしめる。背中の方で、そっとドアの閉まる音がした。
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_2_0_06.png"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕もユーシェの為なら兄と戦う」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「名指しをされた時点で、正体がバレていることは覚悟したんだ。それならいま逃げても意味がないよ」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェの喜びを叶えてあげたい。その為に戦うのは怖くないんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
より強く抱きしめる。腕の中の少女は、もう泣き声を隠そうとはしていなかった。
[p]
[image layer=2 page=fore storage="data5/立ち絵/ユルシュール/ufj_l_2_0_06.png"]
[stopse channel="1"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「勝って、二人で前に進もう」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
ユーシェの泣き声は悔しさや悲しみから生まれたものじゃなかった。愛しいその頭が、何度も僕の言葉に頷いてくれた。
[p]
[image layer=2 page=fore storage="data5/立ち絵/ユルシュール/ufj_l_2_1_06.png"]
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
[jump storage="scenario/本編/U11_03A.ks" target="*MAIN"]
