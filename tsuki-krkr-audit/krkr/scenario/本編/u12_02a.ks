; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"いざ華やかな舞台へ\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U12_02B.ks" target="*MAIN"]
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
[position layer=0 page=back left=0 top=720]
[image layer=0 page=back storage="data2/画像/bg/bg12f.png"]
[playbgm storage="data1/音楽/bgm22.ogg"]
焦った。焦ってる。焦りまくってる。どうしてこんな日に、と我ながら思う。りそなから聞いた担当者さんの携帯電話に、朝から何度も何度も連絡した。謝りつづける彼に言っても仕方がないのだけど、焦る僕にあまり正常な判断はできなかった。今朝到着するはずの飛行機が遅れているらしい。なんで。よりにもよって。こんなときに。緊張してる生徒はいるけど、焦ってる生徒は僕くらいかもしれない。控え室の中で溢れだしそうな焦燥感に耐えている。本当は意味もなくうろうろと歩きまわりたい。でも他の参加者に悪いから我慢した。なんだってこんな素敵な日に、こんな思いをしなくちゃいけないんだろう。今日はずっと楽しみにしていた――
[p]
[cm]
[position layer=0 page=back left=0 top=360]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[position layer=0 page=back left=0 top=540]
[image layer=0 page=back storage="data2/画像/bg/bg17g.png"]
[stopbgm]
――フィリア・クリスマス・コレクション
[p]
[playbgm storage="data1/音楽/bgm51.ogg"]
ジャンが理事を務める学院ということで、フィリア女学院は設立当初から評判にはなっていた。だけどその観客数は学院関係者の想像以上には集まったらしい。初年度にしては多すぎる程の来場者が訪れた。目的は「スタンレーの学院で開かれるコレクションショーを見に行った」という部分なんだけど、出てくるものは見られるわけで。
[p]
[cm]
[position layer=0 page=back left=0 top=360]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[position layer=0 page=back left=360 top=360]
[image layer=0 page=back storage="data2/画像/bg/bg16a.png"]
かわいそうなのは、一年目から大勢の観客の目に晒される生徒たちで――ぶっちゃけ一年目から、そんな大層な衣装は作れません。さすがにこれではと思ったのか、学生のショーの後でお兄様のプチコレクションみたいなものもやるらしい。兄もいよいよ学院長として色々大変だなと思う。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[stopbgm]
[voice storage="data1/ボイス/v_ufj4200.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら……パンフレットを見る限り、スタンレーも衣装を見せるんですね。これなら観客は喜ぶと思います」
[p]
[playbgm storage="data1/音楽/bgm03.ogg"]
[voice storage="data11/ボイス/v_asa4098.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本当ですか！？」
[p]
[layopt layer=1 page=fore visible=false]
わああ、ほんとだ、いつの間に決まったんだろう。お兄様のプチコレクションと一緒にやるんだ。すごい！
[p]
[voice storage="data11/ボイス/v_asa4099.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「楽しみですね……ああ、早く終わらないかな前半のショー。きっと先月行われたコレクションの服ですよね。写真では何度も見たけど、本物が見られるなんて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj4201.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ナチュラルに失礼ですね、このメイド……それより今日は一日側にいてもらいます」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[voice storage="data1/ボイス/v_ufj4202.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今日に限っては、サーシャではなく朝日が私の付き人なのですから、きちんとサポートしてほしいです。さっきからそわそわしてどうしたんですか？」
[p]
[voice storage="data11/ボイス/v_asa4100.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい……申し訳ありません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
はしゃいだら一瞬だけ焦りを忘れることができたけど、もう時間が押していた。開演は１１時。今はもうリハも終えて９時。時間がない。
[p]
[voice storage="data1/ボイス/v_ufj4203.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日、飲み物を……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa4101.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ははははい。えと、何がよろしいですか？　カレーパンですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj4204.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なぜ食べ物……はあ。あんなに優秀な朝日が、今日はどうしてしまったんです？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
[position layer=3 page=fore left=$c_left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_lun5244.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「やあ。朝日がいないから朝から不便だ。そろそろ返せ」
[p]
[cm]
[position layer=2 page=fore left=890 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_04.png"]
[voice storage="data1/ボイス/v_ufj4205.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「返すわけないでしょう。衣装を作ったのが朝日なんですから、サポートしてもらわなくてはなりません」
[p]
[voice storage="data1/ボイス/v_lun5245.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こちらも元々は朝日が作っていたんだが……まあグループも違うし仕方ないか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
ルナ様の視線がちらりと僕に向けられた。悪いことはしてないけど、何故か僕は目を逸らしつつ髪をいじった。
[p]
[voice storage="data1/ボイス/v_lun5246.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その朝日といえば調子が悪そうだな。大丈夫か……なんだか焦ってるように見える」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_ufj4206.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「明らかに焦っているんですけど、何度理由を聞いても『ユルシュール様はお綺麗です』と意味のわからないことしか言いません。日本語が不自由になったのか心配です」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
[voice storage="data1/ボイス/v_lun5247.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェにそこまで言われるとは、朝日が気の毒だ」
[p]
[voice storage="data1/ボイス/v_ufj4207.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、私の日本語力を馬鹿にしないでいただきたいです。ルナは普段から話す相手がいませんし、私の方が上手になってしまったかもしれません。オーッホホホホ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
[voice storage="data1/ボイス/v_lun5248.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「半年くらい前までは、レストランで会計をするときは『さわるだけならタダよ』だと教えたら、素直に言ってくれたのに……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[voice storage="data1/ボイス/v_ufj4208.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ああ、そんなこともありましたね。その件も含めて、今日は過去の借りを全て返します」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_04.png"]
[voice storage="data1/ボイス/v_lun5249.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなに自信作なのか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_ufj4209.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、自信作ですとも」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
ルナ様の真面目なトーンの声に、ユーシェの周囲にも緊張感が走った。
[p]
[voice storage="data1/ボイス/v_ufj4210.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「きっとその目を見開かせて感嘆の声をあげさせたあとに、同じ口で完敗だと言わせてみせます」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_04.png"]
[voice storage="data1/ボイス/v_ufj4211.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナは今まで負けたことがあまりないでしょう？　先達としてアドバイスいたしますけど、傷付いた心には、冬なら温かいココアがいいですよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
[voice storage="data1/ボイス/v_lun5250.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは為になるご助言をいただき痛みいる。だが今日は家にシャンパンしか用意していないからな。家の者にスイス製のココアを注文しておこう」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_09.png"]
一般の生徒たちは二人のことを知らないせいか、そのやり取りを聞いて驚いた顔を浮かべていた。顔を引きつらせながら笑みを浮かべるユーシェ、腕を組みながら余裕を見せるルナ様。普段通りの二人の構図だった。
[p]
[voice storage="data1/ボイス/v_lun5251.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……どうやら手心を加える必要はなさそうだ。まあ最初からそんなつもりもないが」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4212.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら負けた時の言い訳用ですか？　今の内にせいぜいスケールダウンをさせる改造をしておくといいんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[voice storage="data1/ボイス/v_lun5252.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「この段階で衣装に手を加えるやつがいるか。今から瑞穂に着替えさせる。あとは仕上げを御覧じろだ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_lun5253.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……とはいえ、ユーシェの出番は私たちの後だから、舞台そのものは見られないか。悪いが順番にはこちらが恵まれたな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_09.png"]
[voice storage="data1/ボイス/v_ufj4213.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ぅ……じゅ、順番など関係ありません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
ユーシェは強がっているものの、今回で言えば順番は先がよかった。同級生たちの衣装は正直、ルナ様のものと比較になる出来ではないから、その後に彼女の衣装が出てくれば、相当のインパクトになるはずだ。そして一度観客が沸いた次の順だと、どうしても印象は前のものに持っていかれる。それを引っくり返すにはルナ様の衣装よりも強いインパクトが必要だけど、以前の湊の反応を思いだしてもそれは難しい。印象点ではルナ様のグループにアドバンテージがある。この順番は事前にくじで決めたから、覆りようもない。
[p]
[voice storage="data1/ボイス/v_lun5254.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ではこちらは瑞穂の準備があるからこれで失礼させてもらう。ユーシェは自らモデルを務めるんだろう？　そろそろ支度をした方がいいんじゃあないか？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj4214.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「い、言われなくてもっ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
[layopt layer=3 page=fore visible=false]
ルナ様はユーシェの顔を数秒見つめたあと、嬉しそうにこの場を去っていった。その先には、椅子に座って化粧を始めた瑞穂様と湊の姿がある。
[p]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj4215.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「くっ、余裕を見せて……負けてられません！　朝日、こちらも始めます！」
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa4102.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、バイクは用意しました！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj4216.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いえ、バイクは乗りません。それよりも朝日、少し落ちついてほしいです。どうしたんですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa4103.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「も、申し訳ありません。私の方がユルシュール様より焦っているなんて……すぐに落ちつきます。ごめんなさい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj4217.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……朝日、少し廊下へ出てもらっていいですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa4104.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
メイクを始めなくていいのかな、と思ったけど、今は彼女の言うことを何でも聞いてあげたいから、共に廊下へ向かった。
[p]
[cm]
[cm]
[position layer=0 page=back left=640 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[stopbgm]
[voice storage="data11/ボイス/v_asa4105.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「廊下に出ましたが――」
[p]
[voice storage="data11/ボイス/v_asa4106.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「――わっ！？」
[p]
[fx kind="effect" file="effect/effect01" motion="振動" value1="30" value2="30" shake="1" shake="1"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_1_03.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[playse storage="data5/効果音/se215.ogg" channel="1"]
いきなり抱きつかれた。確かに女同士だから騒ぎになるほどおかしくはないけど、でもどうして？
[p]
[voice storage="data11/ボイス/v_asa4107.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユーシェ？」
[p]
[voice storage="data1/ボイス/v_ufj4218.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わ、私の安心の一つは、朝日……が側にいてくれるからです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_1_13.png"]
本当は「遊星さん」と呼びたい心をユーシェは必死に抑えて我慢してくれた。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj4219.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナと話していた間も不安だったんです。あの子の自信は全く揺るがなくて、言いかえすのにも私は精一杯で……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_1_16.png"]
[voice storage="data1/ボイス/v_ufj4220.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それでも朝日の顔を見る度に、私は自信を持ちなおして気持ちを前向きにしているんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_1_12.png"]
[voice storage="data1/ボイス/v_ufj4221.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんな時に朝日が焦っていたのでは……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_1_13.png"]
[voice storage="data11/ボイス/v_asa4108.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユーシェ……ごめん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
自分の策に囚われすぎて、目の前の大切な基本を忘れるところだった。
[p]
[voice storage="data1/ボイス/v_ufj4222.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ユ、ユーシェと呼んでは駄目です。中に聞こえてしまいます」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_1_18.png"]
[voice storage="data11/ボイス/v_asa4109.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、そうでした。じゃあ改めて、申し訳ありませんユルシュール様。勝利に拘りすぎるあまり、きのう自分が言ったことも忘れていました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data11/ボイス/v_asa4110.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「今度こそ大丈夫です。たとえ触れていなくても、いつも私が手を握っていると思い、安心してください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj4223.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はい。お願いします、今は朝日が一番の頼りです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_1_16.png"]
ほんの少し前まで、ルナ様と言い争っていたひととは思えないな。唇で額に触れたかったけど、さすがにそれは我慢した。
[p]
[voice storage="data1/ボイス/v_ufj4224.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……ところで、何をそんなに焦っていたんです？　何度も携帯電話を取りだしていましたけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_01.png"]
[voice storage="data11/ボイス/v_asa4111.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい……実は、もし間に合わなければ落胆させてしまうと思い言わなかったのですが、ユルシュール様の自信と輝きを増すために、用意したものがあります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj4225.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私の輝きを？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_07.png"]
[voice storage="data11/ボイス/v_asa4112.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。先ほどルナ様との会話を聞いていて……あのルナ様にも、一つだけ隙があることに気付きました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj4226.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え？　ルナに隙？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_0_07.png"]
[voice storage="data11/ボイス/v_asa4113.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ルナ様は『この段階で衣装に手を加える奴がいるか』と仰いました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data11/ボイス/v_asa4114.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は昨日まで衣装をより良くする方法を考えていたようですが、ここまで来てようやくその考えを止めました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data11/ボイス/v_asa4115.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも、私たちはもう一つだけアクセントを加えられるんです。きっと良い形に作用します」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data11/ボイス/v_asa4116.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様より一歩上をいけるんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj4227.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナよりも……一歩上に？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_0_05.png"]
ユーシェの目に期待の炎が燃えた。勝利への野心と言っていいかもしれない。ただしこれは恐ろしい諸刃の剣だ。間に合わなかったら大変なことになる。ここで封印しなければならない。
[p]
[voice storage="data11/ボイス/v_asa4117.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですが、その頼んだものの到着が遅れていて……届き次第、バイク便で持ってきてくれるらしいのですが、確実ではありません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data11/ボイス/v_asa4118.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だから一旦忘れてください！　今のままでも勝てる気持ちでいましょう！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj4228.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「は、はい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_05.png"]
洗脳するかのように強く言った。ユーシェが落胆してしまったら、全てが台無しだ。話すべきではなかったかも、と少し焦りを覚えるけど、頷いている以上、ユーシェを信じるしかない。
[p]
[voice storage="data11/ボイス/v_asa4119.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……では、控え室に戻りましょうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj4229.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そ、そうですね……あ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_00.png"]
[voice storage="data1/ボイス/v_sbj3209.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「二人とも、衣装を搬入してきたわよん。さ、お着替えをしましょうか――」
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_sbj3210.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「――ええっ！？　まさかの公開百合プレイ！？　それはさすがに……私も混ぜてえっ！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[position layer=5 page=fore left=$right top=0]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_03.png"]
[voice storage="data1/ボイス/v_yat3210.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「緊張しているからと言って、騒ぎすぎないでください　もうすぐ来賓客も見えられるんです！」
[p]
[layopt layer=5 page=fore visible=false]
これからショーへ出るのに叱られた。こんな生徒他にいないと思う。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_0_1_06.png"]
[cm]
[stopbgm]
[position layer=0 page=back left=360 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg16a.png"]
[layopt layer=2 page=fore visible=false]
やがて開場時間になり、大ホールから声が聞こえはじめた。
[p]
[playse storage="data5/効果音/se_喧騒02.ogg" channel="1" loop="true"]
その声は徐々に大きくなり、多くのひとが来ていることを予感させた。もう残り時間は、あまりない。時計を見る。リハーサルでは僕たちの出番は開演から３０分後で、出番の１０分前までに舞台袖へ向かうこととなっている。もちろん早く行ってもいいけど、まだ飾りつけが終っていない僕たちは当然動けない。
[p]
[stopse channel="1"]
もしここに残っていても、時間になれば教師が呼びに来る。それが本当のタイムリミットだ。できれば飾りつけにも１０分は時間が欲しい……早く到着して欲しい。そんな心の焦りはあったけど、二度とユーシェを不安にさせないよう表面は笑顔を浮かべていた。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
だけど、とうとう華やかな音楽が鳴り、フィリア・クリスマス・コレクションは開演を迎えた。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[playbgm storage="data1/音楽/bgm13.ogg"]
最初に舞台へ立つ生徒はもういない。どころか、控え室にいた半数の生徒が舞台袖へ向かってしまっていた。ユーシェは椅子に座り沈黙している。サーシャさんは彼女の隣へ座り、穏やかな微笑を浮かべていた。まだ動けない。そんな僕たちのもとへやってきた影が三つ――
[p]
[voice storage="data1/ボイス/v_lun5255.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェ」
[p]
[layopt layer=3 page=fore visible=false]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/miz21b.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_lun5256.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「私たちは先に舞台袖へ行っている」――ルナ様に湊、それとルナ様の衣装を着た瑞穂様……が立っていた。三人ともが余裕のある表情を浮かべている。モデルであるはずの瑞穂様も、まるで散歩にでも出るような穏やかさで微笑んでいた。
[p]
[voice storage="data1/ボイス/v_miz3388.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「舞台へ立つのが楽しみです」ルナ様の衣装を信じているからなのか、天性の性格なのか、瑞穂様の所作に乱れは全くない。昨日の夜に緊張していたなんて、とても信じられなかった。
[p]
[voice storage="data1/ボイス/v_lun5257.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君たちの出番は私たちの次だ。そろそろ準備をした方がいいと思うが……」
[p]
[voice storage="data1/ボイス/v_lun5258.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、余計なお節介だな。それじゃあユーシェ、楽しみにしてる」ルナ様は舞台袖まで付きそうのだろうか、瑞穂様と共に控え室の出口へ向かおうとした。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
だけど瑞穂様とルナ様が振りかえろうとした瞬間……。
[p]
[voice storage="data1/ボイス/v_ufj4230.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナ。それと湊、瑞穂」
[p]
[layopt layer=1 page=fore visible=false]
それまで沈黙していたユーシェが顔を上げた。微笑んでいる。
[p]
[voice storage="data1/ボイス/v_lun5259.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうした？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj4231.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「最高のショーにしましょう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
その言葉を聞いて、ルナ様は目を軽く見開いた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_07.png"]
瑞穂様と湊はそれほど気にせずに軽口で返事をしたけど、ルナ様だけは深く、しっかりと頷いた。
[p]
[voice storage="data1/ボイス/v_lun5260.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ。まだ私たちのことを知らない観客たちの度肝を抜いてやろう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_09.png"]
そして彼女たちは、振りかえらずに控え室を出ていった。
[p]
[layopt layer=2 page=fore visible=false]
やはりあの衣装は目立つらしく、控え室からいなくなると同時に小さな声が聞こえはじめた。「すごい衣装だったね」「あんなの優勝に決まってるじゃん」「観客席から見たかったな」。その評価に対して、当然だけど嬉しい気持ちもある。だけど一方で、負けていないという自負がある。それはいま目の前に座っている、僕の恋人の着た衣装。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
だけど彼女は、その華やかな衣装に似つかわしくない顔をしていた。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/ufj22a.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
ルナ様たちがいたときは、まだ堂々とした表情を浮かべていた。それが今は……。これは僕が、余計な希望を口にしてしまったからなんだろうか。「まだ勝つための手がある」と言われたら、期待してしまって当然だ。その手がいつまでも届かない不安は、ユーシェの自信を削り、奪っていったんだろう。僕のせいだ……でも自分が不安そうな顔をすることだけはできない。もう彼女を脅えさせないと約束したから。サーシャさんは子どもを寝かしつけるような顔で微笑んでいる。彼女はきっと、今回でユーシェが最優秀賞を取っても取れなくても、その成長に繋がると思っているんだろう。確かに、それは素晴らしいことだ。でも、僕は彼女を勝たせてあげたかった。何度も見た悔し涙の代わりに、恋人の満開の笑顔を見たかった。時計を見ると、ルナ様が控え室を出てから５分経過している。もしショーがスムーズに進んでいて、教師が予定より早く迎えに来たら、この不安なままのユーシェを舞台へ立たせなくちゃいけないことになる。僕は意を決して、ユーシェの手を握った。
[p]
[voice storage="data11/ボイス/v_asa4120.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様」
[p]
[voice storage="data1/ボイス/v_ufj4232.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、もう……向かいますか？」彼女の声は気丈にも明るかった。ただ、表情だけが気持ちに付いてきていない。
[p]
[voice storage="data1/ボイス/v_ufj4233.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうですね、そろそろ時間……ですね」
[p]
[voice storage="data11/ボイス/v_asa4121.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ですが、まだ座っていて構いません」
[p]
[voice storage="data1/ボイス/v_ufj4234.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え？」
[p]
[voice storage="data11/ボイス/v_asa4122.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「これからユルシュール様に度胸を付けて差しあげます」
[p]
[voice storage="data1/ボイス/v_ufj4235.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ど、度胸？」そんなものを今ここで？　という表情だった。もしかしたら、自分の不安な表情に気付いてないのかもしれない。本当は、優しい言葉がいい。だけど今は時間がない。手を握るのじゃ足りない。抱きしめただけじゃ言葉を掛ける時間が足りない。
[p]
[voice storage="data11/ボイス/v_asa4123.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユーシェ」彼女にだけ届く声で言った。そしてその戸惑う顔を確かめてから、僕は一歩踏みこんだ。
[p]
[voice storage="data1/ボイス/v_ufj4236.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「えっ……」
[p]
[stopbgm]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/ufj22b.png"]
この格好のまま、ひとの見てる前でユーシェの唇にキスをした。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/ufj22c.png"]
もちろんそれは一瞬のこと。すぐにキスする前の位置に戻った。
[p]
[voice storage="data1/ボイス/v_ufj4237.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いき、なり何を……」
[p]
[playbgm storage="data1/音楽/bgm14.ogg"]
[voice storage="data11/ボイス/v_asa4124.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私の元気を全て込めました」できることがこれしかなかった。それはこんな大切な場面では、相手によっては逆効果になるかもしれないけれど……。
[p]
[voice storage="data11/ボイス/v_asa4125.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「これが私からユルシュール様にお渡ししようと思ったものです。私からの贈り物です」
[p]
[voice storage="data11/ボイス/v_asa4126.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「より良くするアクセントと言っても、たったこれだけのことです。こんなつまらないものだったんです」
[p]
[voice storage="data11/ボイス/v_asa4127.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめんなさい」僕はこのキスが最初からの予定だったと嘘を付くことにした。本物はいま運んでいる最中だと説明したから、少し考えればすぐにバレる酷い嘘だ。だけどこんなチープな嘘で、ユーシェの気持ちが少しでも安心できるならと思ったんだ。
[p]
[voice storage="data11/ボイス/v_asa4128.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「これで、ユルシュール様の笑顔を見せてください」届けたものは嘘だけど、いま胸の中にある気持ちだけは本当のことを伝えた。
[p]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」しばらくユーシェは驚いた顔のまま僕を見つめていた。でもその瞳に力がこもる。明るい光が戻ってくる。
[p]
[voice storage="data1/ボイス/v_ufj4238.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もうっ」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/ufj22d.png"]
[voice storage="data1/ボイス/v_ufj4239.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「恥ずかしいです……もうっ」ユーシェはこんな土壇場でも笑ってくれた。ショーの直前の緊張して仕方ないときに、普段僕に向けてくれる、恋人に見せる為の笑顔を浮かべてくれた。この笑顔があれば大丈夫。この素敵な笑顔を見せられて落ちない男なんていない。ちょっと他のひとに見せるのは悔しい気持ちもあるけど、自分のミスがあるから今日だけはこの会場に来ている全てのひとに、この天使の笑顔を与えてあげることにした。
[p]
[voice storage="data1/ボイス/v_ufj4240.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日」
[p]
[voice storage="data11/ボイス/v_asa4129.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[voice storage="data1/ボイス/v_ufj4241.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日はいま、私の笑顔が見たいと言いましたけど……」
[p]
[voice storage="data11/ボイス/v_asa4130.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はいっ」みるみるユーシェの顔が明るくなっていく。みるみるユーシェが輝いていく。恋するユーシェが一番輝いてる。やっぱりユーシェは甘えっ子なんだ。キスが大好きで、恋が大好きで、それとちょっと照れるけど、僕のことを大好きでいてくれるとても素敵な女の子だ。そのユーシェが握っていた手にぎゅっと力を込めてくれた。
[p]
[voice storage="data1/ボイス/v_ufj4242.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日は私の笑顔が見たいと言いましたけど――これから最優秀賞を取って、最高の笑顔を見せてあげます！」
[p]
[voice storage="data11/ボイス/v_asa4131.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい！」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg16a.png"]
[layopt layer=11 page=fore visible=false]
いきましょう！　舞台へ！口にしなくても、僕たちはお互いの言いたいことがわかった。二人同時に席を立つ。
[p]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[voice storage="data1/ボイス/v_x103007.ogg"]
[cm]
[font color="#99ccff"]青年男性＠バイク便[/font][r]「すみませーん！　小倉朝日さんいらっしゃいますか！」
[p]
[stopbgm]
[voice storage="data11/ボイス/v_asa4132.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_16.png"]
僕の本物の贈り物が届いたのはそんなときだった。
[p]
[stopse channel="1"]
思わず時計を見る。まだ予定の時刻にはなってない。間に合う。
[p]
[voice storage="data1/ボイス/v_x103008.ogg"]
[cm]
[font color="#99ccff"]青年男性＠バイク便[/font][r]「うわ、なんだここ。かわいい子だらけだし、みんなすごい服着てるし……あ、小倉さん、いますー！？」
[p]
[voice storage="data11/ボイス/v_asa4133.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わ、私です！　私が頼んだ者です！　サーシャさん、ユルシュール様の衣装に飾りつけの用意をしてください！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_15.png"]
[playbgm storage="data1/音楽/bgm03.ogg"]
[voice storage="data1/ボイス/v_sbj3211.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ウィ」
[p]
[image layer=4 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
サーシャさんも立ちあがる。もう時間がないことはわかりきっていた。会計を済ませ、直ちにその荷物を机の上へ運んだ。丁寧に厳重に、冷たく梱包されたそれは、僕が思っていたよりもずしりと重い。その包み紙を急いで、でも慎重に開く。その包み紙の中を見たユーシェは、口に手を当てて驚いた。
[p]
[voice storage="data1/ボイス/v_ufj4243.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ……これはっ？」
[p]
[layopt layer=2 page=fore visible=false]
[voice storage="data11/ボイス/v_asa4134.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様、お座りください！　今からお着けいたします！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/朝日/asa_s_0_0_09.png"]
髪にも靴にも衣装にも、飾りつけをしなくてはいけない。慌てて最後の準備をする僕たちを周りの生徒たちは何事かと見つめていた。だけどその仕上げの意味を知り、ユーシェが飾られていくにつれ、彼女たちは歓声をあげ――観客席よりも前に、控え室を感動で包んでくれた。
[p]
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
[jump storage="scenario/本編/U12_02B.ks" target="*MAIN"]
