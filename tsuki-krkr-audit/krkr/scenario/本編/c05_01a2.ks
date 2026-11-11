; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"僕の君\"|\"５月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/C05_02A.ks" target="*MAIN"]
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
[qlie tag="include" arg="fileend_nF"]
[cm]
[else]
[qlie tag="include" arg="dayend_nF"]
[endif]
[eval exp="0"]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[image layer=0 page=back storage="bg/月切り替わり画面_05月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
明日から世間は四連休。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
もちろん使用人の僕たちに祝日は関係なく、むしろお客様への気遣いが必要となり、忙しさは増すと言ってもいい。それが明日に限ってはその心配はなく。客人である三人のお嬢様方が日中出かけるから、やることは平日と変わらなくなる。その中でも僕だけは、一日を費やして重要な役目を担うことになっていた。お嬢様方に観光案内をする接待だ。ルナ様から直々に言いつけられたこの仕事、本来ならこの時間も、明日のコースの下調べをして僕は忙しいはずだ。だけど僕は今、明日の予定表も下調べしておくべき店のリストも持たず、ルナ様の部屋の前で立っていた。
[p]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0811.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……朝日です。相談したいことがございまして、少々お時間をいただけないでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_lun0489.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日か。ドアは開いてる。入れ」
[p]
[faceimg file="ルナ/LUN_F_5_0_01"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[playse storage="data5/効果音/se234.ogg" channel="1"]
ルナ様の許可を受けてドアを開くと、僕の主人はその作業を中断して、机に向けていた体を半分ほど捻った。デザイン画を描いていたみたいだ。
[p]
[cm]
[voice storage="data1/ボイス/v_lun0490.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「こんな時間にどうした？　明日は朝の１０時に出るんだったな。君のことだから問題ないとは思うが、万が一にも寝坊しないように早く寝た方がいいんじゃないか？」
[p]
[voice storage="data1/ボイス/v_lun0491.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もしかして明日の予定を報告しに来てくれたのかな。私は関知しないし、食事の店もどこを選んでも構わない。金額に糸目はつけないから、存分に持て成してきてやって欲しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_02.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa0812.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様。明日のことですが、私はこの屋敷に残って、ルナ様のお世話をさせていただけないでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun0492.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data11/ボイス/v_asa0813.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「他の皆様の了解は得て、警護は名波さん、サーシャさん、北斗さんが受け持っていただけることになりました」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data11/ボイス/v_asa0814.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「自分たちだけで適当に楽しんでくると仰っていただけました。どうか私を屋敷へ残してください」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
かなり勇気のいる、精一杯の告白だった。その紅い瞳から目を逸らさない。ルナ様もしばらく僕の目を見ていたけれど、やがて、ふっと寂しげに視線を脇へ逸らした。
[p]
[voice storage="data1/ボイス/v_lun0493.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は私に面倒なことを考えさせない人だと期待をしていたんだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_02.png"]
[voice storage="data11/ボイス/v_asa0815.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_lun0494.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「一応聞いておくが、それで私が喜ぶと思ったのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[voice storage="data11/ボイス/v_asa0816.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ。私がただ、ルナ様の側にいたいと思っただけです」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_lun0495.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか、わかってて言ったのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
ルナ様の目から温度が消えた。僕を頭の悪い奴と見下してるわけでもなく、話のわからない相手とがっかりしたわけでもなく、僕に期待を持った自分自身を蔑むような冷たさ。
[p]
[voice storage="data11/ボイス/v_asa0817.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
僕のせいにしてもらえればまだ良かった。けど、彼女が落胆の対象としたのは、自己の見る目の無さだった。奉仕しようとした相手から無視され、当人が自身を責めている姿を見せられるのは、罵倒されるより遥かに辛い。こちらを責めてくれれば謝れるものを、許されるための機会さえ彼女は与えてくれない。僕は主人から興味をなくされてしまった。
[p]
[voice storage="data1/ボイス/v_lun0496.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかった。彼女たちに案内を付けられないことは私から謝罪しておく。君は明日は普段通りに家事を頼む。私はアトリエにこもっているから、必要な時以外は呼びに来るな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[voice storage="data11/ボイス/v_asa0818.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_lun0497.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうして謝るんだ。君が希望を出して私はそれを受けた。間違ったことは言ってない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_02.png"]
[voice storage="data11/ボイス/v_asa0819.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様の指示に従わず、申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
[voice storage="data1/ボイス/v_lun0498.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「申し訳ないと思うのなら、最初から指示を違えるな。もしそれができないのに謝っているのなら、君は何がしたいんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_08.png"]
申し訳ありませんという言葉を飲みこんだ。これ以上謝れば、僕は本当にこの人から嫌われる。ルナ様の言うとおり、自分が面倒なことを言っていると理解した。そして彼女から嫌われたくなければ、今から僕がしなくてはいけないことはわかってる。退室だ。
[p]
[voice storage="data11/ボイス/v_asa0820.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私の希望を受けいれていただき、ありがとうございます。それでは失礼いたします」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_lun0499.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、おやすみ。また明日」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se235.ogg" channel="1"]
部屋を出るときに聞こえてきた声は、他のどの使用人にも等しく掛けるような、労りの色に満ちていた。優しい、人工的な声だった。
[p]
[cm]
僕の主人は、自分の使用人に対して叱責をしなかった。不快な顔の一つも見せなかった。それに気付くと、ドアの前から動けなくなった。本当は部屋へ戻らなくてはいけないのに、ドアが閉じていればルナ様から見えないと信じて、しばらくそのまま馬鹿みたいに突っ立っていた。そしてわかった。いつの間にか僕は、自分が謝れば、いつでもルナ様に叱ってもらえるものだと思っていた。ときにはからかってもらえた。この二ヵ月間がそうだったから。
[p]
[stopse channel="1"]
だけど今回は叱ってすらもらえなかった……どうしてだろう。その理由を考えてみよう……。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
今回は他のお嬢様と観光の話が出た際に、僕はルナ様が健康上の理由で出かけられないことに気付けなくて、それをとても悔いていた。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg04c.png"]
だから無神経な自分の発言をどうしても許されたかった。そのためには、ルナ様からなんらかの理由で叱られ、僕が謝れる状況を作る必要があった。だけど僕の謝りたかったことは、ルナ様からすれば、謝られる対象ではなかった。彼女が観光をしない理由は「デザイン画を描きたいから」で、健康上のことは問題じゃないと言ったんだ。それが事実じゃなくても、彼女がそう口にしてる以上、僕が謝罪したい事由は彼女からすれば的外れな想像以外の何者でもない。余計なお世話というやつだ。こちらの本意に気付いてるにしろ、そうでないにしろ、謝られたくない彼女に僕は独り善がりの謝罪をしようとした。自分がすっきりしないからといって、彼女を利用しようとしたんだ。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
それを今ようやく自覚した。顔から火が出るほど恥ずかしくなった。
[p]
[cm]
[cm]
[layopt layer=11 page=fore visible=false]
[voice storage="data11/ボイス/v_asa0821.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
もう一度頭を下げた。もしかしたら彼女は、僕という付き人を面倒だと思ってしまったのかもしれない。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_lun0494.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]『一応聞いておくが、それで私が喜ぶと思ったのか？』
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg08c.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
ルナ様の言葉が蘇る。本当はこの後に「いいから私の命令に従え」「客人を招いている立場の我が家に恥をかかせる気か」「罰としてスカートをめくれ」何でもいいから叱って欲しかった。
[p]
[cm]
[cm]
[layopt layer=11 page=fore visible=false]
だけど、いまここで彼女が出てきたら、こんな構ってちゃんと今後も付き合わなければならないのかと、余計に落胆させるだけだ。だからと言って、今さら「やっぱり明日は案内をします」なんて言おうものなら、それこそ解雇されても文句が言えない。部屋へ戻るしかない。今度こそ僕は彼女の部屋の前を去った。これから、お風呂の掃除もしなくちゃいけないなあ……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[stopbgm]
[playse storage="data5/効果音/se768.ogg" channel="1"]
朝だ……。いつ眠りに落ちたのかはわからないけど、あまり寝られなかった。こんなに悩んだのは、お兄様が学院長だと知って以来だ。あれ、結構最近かも。だけど僕が落ちこんでようと、寝不足だろうと、毎日のように家事はある。自分でやりたいと言ったんだから、普段以上に頑張らないと。
[p]
[stopse channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[position layer=1 page=fore left=1040 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
[position layer=2 page=fore left=$left top=0]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[position layer=3 page=fore left=$center top=0]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[playbgm storage="data1/音楽/bgm13.ogg"]
[voice storage="data1/ボイス/v_min0670.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃ、行ってきます！　ルナにお土産買ってくるからって伝えておいてください」
[p]
[faceimg file="山吹八千代/YAT_F_0_0_04"]
[voice storage="data1/ボイス/v_yat0131.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「かしこまりました。お嬢様へのお気遣いに感謝いたします」
[p]
[faceimg file="山吹八千代/YAT_F_0_0_04"]
[voice storage="data1/ボイス/v_ufj0389.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「まあ一人で寂しい思いをするでしょう彼女に、土産の一つも買って、かわいそうですわねと慰めてあげることに異論はありませんわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[voice storage="data1/ボイス/v_ufj0390.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですけど、本人が見送りはおろか、朝食の場にも現れないとはどういうことですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
[voice storage="data1/ボイス/v_yat0132.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「申し訳ございません。代わりに、当家のメイド全員でのお見送りをさせていただきます」
[p]
[faceimg file="山吹八千代/YAT_F_0_0_08"]
[voice storage="data1/ボイス/v_ufj0391.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はあ。嫌味もルナ相手に言わないと張りあいがありませんわね。メイド長、それも学校の担任が相手では、後が怖くなるだけですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_02.png"]
[voice storage="data1/ボイス/v_miz0199.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ルナはデザイン画に集中してると言っていたでしょう？　きっとアトリエで、今も机に向かっていると思うんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_03.png"]
[voice storage="data1/ボイス/v_yat0133.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「仰るとおりです。お声掛けはしたのですが、私たちに任せると言われ、それきり返事はいただけませんでした」
[p]
[faceimg file="山吹八千代/YAT_F_0_0_01"]
[voice storage="data1/ボイス/v_yat0134.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「お詫びとして、本日の夕食は腕によりを掛けてご用意いたします。また入浴の際には、当家で一番の入浴剤を使わせていただきますので、どうかご容赦ください」
[p]
[faceimg file="山吹八千代/YAT_F_0_0_00"]
[voice storage="data1/ボイス/v_min0671.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うあー、ユーシェの嫌味のせいで、桜小路家の謝りっぷりがどんどん本格的になってきちゃったあああ」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_03.png"]
[voice storage="data1/ボイス/v_ufj0392.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「悪かったですわ。私はルナに文句を言いたかっただけですの。だから……そこの朝日も、必要以上に落ちこまないでいただきたいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_06.png"]
[voice storage="data11/ボイス/v_asa0822.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
桜屋敷のメイド全員の顔が僕に向いた。ちょっぴり怖い。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_01.png"]
[voice storage="data11/ボイス/v_asa0823.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえそんな。私が落ちこむなんて、理由がありません」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_min0672.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、朝から明らかに生気がないけど、自分が落ちこんでないとでも思ってたの？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"]
[voice storage="data1/ボイス/v_ufj0393.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どうせルナから厳しいことを言われたのでしょう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_06.png"]
[voice storage="data1/ボイス/v_miz0200.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私たちからもフォローをしておくから元気を出してね。落ちこんでる朝日なんて見たくないから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[voice storage="data11/ボイス/v_asa0824.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「大丈夫です。確かに落ちこんだりしたことがあったかもしれませんが、私は元気です」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_miz0201.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日にもお土産買ってくるからね」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
瑞穂様の癒しの笑顔を最後に、三人のお嬢様たちは観光へ出かけた。本当に優しいお嬢様ばかりだなあ。だけど僕の主人だってすごく優しい人だから……。
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data1/ボイス/v_yat0135.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さん」一瞬だけ落ちこんでいたら、八千代さんに声を掛けられた。他の先輩たちは、もう自分の持ち場へ移動を始めてる。
[p]
[voice storage="data11/ボイス/v_asa0825.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「八千代さん。何か仕事を与えていただいても良いでしょうか。今日はルナ様がアトリエへこもりきりなので、手が空いています」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_yat0136.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「そうですか。では小倉さんは何がしたいですか？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0826.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
な、なんだろう、八千代さんからのこの質問は。もしかして何かのテストをされてる？　僕？
[p]
[voice storage="data11/ボイス/v_asa0827.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええと……はい。言いつけていただければ何でもやりますが、一番好きな仕事は料理です。特に本日は、皆様に喜んでいただきたいという使命感に燃えています。やる気マンゴスチンです」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_yat0137.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「返事をする時につまらないギャグは挟まないでください。それとごめんなさい、質問を理解してもらうために言葉が足りませんでした」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0828.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
確かに八千代さんの意図は掴みかねたけど……あとつまらないって言われた。
[p]
[voice storage="data1/ボイス/v_yat0138.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「話はお客様であるお嬢様方から聞きました。ルナ様のために、今日は観光案内を断って屋敷へ残ったそうですね」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0829.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい。そのつもりだったんですけど、ルナ様のご機嫌を損ねて……いえ、ご機嫌を損ねることすらなく、落胆されてしまったみたいで」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
しかも僕に対しての落胆ではなく、僕を選んでしまった自分の見る目に対して。
[p]
[voice storage="data1/ボイス/v_yat0139.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「確かに……大雑把にですが話の概要を聞く限り、ルナ様が落胆したと感じた小倉さんの受け止め方は間違っていないと思います」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0830.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
昨日の夜の会話は聞かれていないはずなのに。ルナ様に構ってもらおうとした自分の姿を見透かされた気がした。
[p]
[voice storage="data11/ボイス/v_asa0831.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様に迷惑を掛けてしまいました」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_yat0140.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ですがルナ様は、小倉さんが自分のことを気に掛けてくれていると気付いています」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0832.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_yat0141.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ルナ様は小倉さんのことを嫌っているわけではありません。それは自分でもわかっているでしょう？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0833.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ですが今回ルナ様に謝ろうとしたのは、相手のことを考えてというよりも、自分の我侭でと言うか……」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
[voice storage="data1/ボイス/v_yat0142.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「それでも、気に入っている相手が自分のことを考えていると知って、悪い気分になる人はそうそういません」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data1/ボイス/v_yat0143.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「お嬢様と小倉さんは、これから三年間を共にするんです。失敗もあれば、挽回する機会もあります。一度の失敗が全ての終わりだなどとは思わないでください」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0834.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……少し、そんな考えに近付いてしまっていたかもしれません」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_yat0144.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「仕方ありませんよ。お嬢様はあの通り、気難しい方ですから。そもそも雇う側と雇われている側では条件が違います」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data1/ボイス/v_yat0145.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「一度でも嫌われた場合に、今後の屋敷の中での生活が関わってくると思えば、今回のようなケースにおいては、雇われる側が通常の人間関係よりも深刻な悩みを持つのは当然です」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0146.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「私たちとお嬢様は、どんなに親しくなろうと友人ではありません。そこには主従関係があり、どれほど深くお互いを理解したと思っていても、常に私たちの側に微量の不安が存在することは否めません」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
そういえば八千代さんは、僕よりも長くルナ様と付きあってきた人だった。その間に、彼女の機嫌を一度も損ねなかったとは考えにくい。
[p]
[voice storage="data1/ボイス/v_yat0147.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……ですが、小倉さんは今までとは少し違うなと思っています」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0835.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_yat0148.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「どう言えばいいのでしょう。感覚的なものなので、私も上手い言葉が見つからないのですが……小倉さんのお嬢様に対する敬意と憧れは、確かなものです」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data1/ボイス/v_yat0149.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ただ、それとは別にどこか堂々としているというか……うーん、違う……対等に付きあっている……のも、違いますね。やはり上手く言えませんが」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0836.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「八千代さんからはそう見えるのでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
それは僕がより気難しい人の下で使われた経験があるせいだろうか。僕への期待を捨てたあの人に比べればルナ様はひどく温かい。
[p]
[voice storage="data1/ボイス/v_yat0150.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ですから私は、お嬢様が小倉さんとの関係を大切にしているように思えます。友情……とも違うのですが。ごめんなさい、やはり上手く説明できません」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data1/ボイス/v_yat0151.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ですから、一度くらい構ってほしかったのがバレた程度でなんですか。ただの雇用関係からの脱皮期間だと考えてください。きっと小倉さんとルナ様なら、それ以上の良い関係を築けます」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0837.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「八千代さんにそう言われると、自信が付いてきました」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_yat0152.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「自信を持ってください。そして挽回の機会を探してください」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
先輩の言葉は、僕の心を前向きにしてくれた。さすが屋敷のメイドの中で、お嬢様と一番付きあいの長い人だ。熟年の猛者は説得力の重さが違う。
[p]
[voice storage="data1/ボイス/v_yat0153.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「なんだかいま、失礼なことを考えませんでした？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0838.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「考えてません」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_yat0154.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「私はまだ２０代です」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
年長者扱いしたことが顔に出てしまったんだろうか。僕は曖昧に目を逸らした。
[p]
[voice storage="data1/ボイス/v_yat0155.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……私もお嬢様に対する感情は複雑です。雇用主であると同時に、自分の生徒でもあり、実の妹のように思っている面もあります」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_08.png"]
[voice storage="data1/ボイス/v_yat0156.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ですから、お嬢様のことを真面目すぎるほどに考えてくれる、小倉さんのことを頼もしく思っています。ありがとう」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0839.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい！」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
もし今回のことでルナ様が僕に興味をなくしても、解雇と言われるまでは卒業までここにいるんだ。居心地の悪い三年間になるとネガティブに捉えるより、挽回の機会が何度もあると前向きに考えよう。八千代さんから「ありがとう」と言われたけど、こちらこそお礼を言わなくちゃいけない。頭を下げて謝意を伝えると、年長者らしい柔和な微笑みを返してくれた。
[p]
[voice storage="data1/ボイス/v_yat0157.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「なにかいま、失礼なことを考えませんでした？　私はまだ２０代です」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0840.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「八千代さん、それでは仕事を与えてください。今ならどんなことでも気持ちよくこなせそうです」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_yat0158.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「それは良いことだと思いますが、私はまだ２０代です。そうですね、小倉さんが自分で一番好きだと言っていた料理をお願いしておきましょうか」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data1/ボイス/v_yat0159.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「もちろんお嬢様の昼食です。賄いはこちらで用意しますから、小倉さんは腕によりと時間を掛けて、喜んでいただけるものを作ってください」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0841.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい！」
[p]
[faceimg file="朝日/ASA_F_5_0_08"]
[layopt layer=4 page=fore visible=false]
初対面の時は、八千代さんのことを厳しくて怖い人だなと思っていたけど、その分、優しさと頼りがいも兼ねそなえている人だった。試作ですってことにして、ルナ様への料理とは別に、八千代さんにもデザートを作っちゃおう。もし怒られても後で挽回すればいい。だって八千代さんは優しいから。そしてルナ様には、とびきりおいしい料理を作って許してもらおう！
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg31a.png"]
[voice storage="data1/ボイス/v_y120011.ogg"]
[font color="#99ccff"]メイドＡ[/font][r]「あれ？　朝日？　こんなところで何してるの？」
[p]
[voice storage="data11/ボイス/v_asa0842.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
キッチンへ向かおうとしたら、先輩メイドの鍋島さんに声を掛けられた。少し急いでる風だった。
[p]
[voice storage="data11/ボイス/v_asa0843.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうしたんですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_y120012.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「さっきルナ様から、直接言われたのよ。いまからメイド全員で庭へ集まれって」
[p]
[voice storage="data11/ボイス/v_asa0844.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「庭へ？　全員で？　庭の手入れでしょうか……でも専属の庭師さんもいるのに、ですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
[voice storage="data1/ボイス/v_y120013.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「私たちだけでお茶会開くんだって。これから一時間は親睦会をするようにって言われた」アトリエでこもりきりだったはずなのに、どうしてそんなことを急に？　思いつきなのかな……。
[p]
[voice storage="data11/ボイス/v_asa0845.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は機嫌が悪そうだったんですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_y120014.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「んー、そんな風には見えなかったけどねえ？」
[p]
[voice storage="data11/ボイス/v_asa0846.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_y120015.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「むしろ機嫌は良さそうに見えたかも？　まあルナ様の場合、表情からは考えを読みにくいところがあるし、いつも通りだったのかもしれないけど」
[p]
[voice storage="data1/ボイス/v_y120016.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「あ、そういえば、普段より落ちつきがなかったような？　ちょっとそわそわしてる感じっていうの？　でも怒ってはいなかったと思うのよ」
[p]
[voice storage="data11/ボイス/v_asa0847.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですか」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_y120017.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「まあ、ルナ様から直接やれって言われたら、私たちはそうするしかないけどね。『全員』って言ってたから朝日も一緒にきなさい」
[p]
[voice storage="data11/ボイス/v_asa0848.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ。でも私、八千代さんから料理の支度をするように言われていて……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_y120018.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「あー、言われてみればもうそんな時間だっけ？　え、でもルナ様の言うことだからって、八千代さんのいうことを無視するのもまずいよねえ……」
[p]
[voice storage="data1/ボイス/v_y120019.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「本人に聞いてみた方がいいかもね。八千代さんが庭に来てたら、朝日が探してるって伝えとくから」
[p]
[voice storage="data11/ボイス/v_asa0849.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わかりました、私も屋敷内を探してみます。ありがとうございます」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
とは言うものの、割とシリアスめに励まされたあとだから、何もしていない内に八千代さんと会うのは余韻というかそんなものがなくて良くないな。なんて思いはするけど、仕事のことだからもたもたしてちゃいけない。八千代さんと別れた場所へ早足で向かった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[voice storage="data1/ボイス/v_yat0160.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「え？　お嬢様が使用人を全員庭へ？」
[p]
[voice storage="data11/ボイス/v_asa0850.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。そのように指示があったと、鍋島さんから聞きました」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_yat0161.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「まさか冗談だとは思いませんが、どういうことでしょう？　お嬢様に確認してきますから、小倉さんはここで待っていて……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
そこまで言いかけて、八千代さんは首を斜めに傾けた。あごに手を当てて何か考えてる。どうしたんだろう……というより、何を考えているんだろう。ルナ様の行動に思い当たる節があったのかな。そしてすぐに考える素振りをやめ、その表情を明るくさせた。
[p]
[voice storage="data1/ボイス/v_yat0162.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「いえ、やはり問題ありません。小倉さんはキッチンへ向かって料理を始めてください」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0851.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、よろしいのでしょうか？　ルナ様はメイド全員でと仰ったようですが」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_yat0163.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「問題ありません。もしそれで小倉さんがお嬢様に何か言われることがあれば、私がそのように指示を出したと伝えて構いません」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0852.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。かしこまりました」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[layopt layer=4 page=fore visible=false]
いいのかな？　ここまではっきり言うからには、八千代さんにも何かの確信があるんだろうけど。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
他の先輩メイドたちは、ルナ様の命令に従って全員庭に集まってるみたいだ。窓の外を見ると、大してすることもないみたいで、さっさとお茶の準備を始めてる。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg31a.png"]
[playse storage="data5/効果音/se245.ogg" channel="1"]
楽しそうだなあ……なんて思いつつ歩いていたから、注意力散漫のままドアを開けてしまった。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[stopse channel="1"]
あれっ……。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun02a.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
ルナ様？　えっ……本物？デザイン画を描くため、アトリエで机に向かってるはずのルナ様が、キッチンで包丁を握ってる……？僕がキッチンへ入ったのは、まな板の上のアボガドが不恰好に歪みながら切られる瞬間だった。ルナ様の手は、いかにも包丁に慣れてなさそうで「切る」というより「押し潰す」ように包丁を使っていた。ん？　動きを止める？　僕が入った時は動いていた手が、今は止まってるってことは……誰か入ってきたことに気付いてる？
[p]
[voice storage="data1/ボイス/v_lun0500.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「誰だ」
[p]
[voice storage="data11/ボイス/v_asa0853.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「朝日です。まさかルナ様がいらっしゃるとは思わなかったもので、声を掛けずに入ってしまいました」
[p]
[voice storage="data1/ボイス/v_lun0501.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「『入ったら死ぬ』とドアの前に張り紙をしておいたはずだが」
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[playse storage="data5/効果音/se234a.ogg" channel="1"]
即座にドアを開き、そこに何が書いてあるか確かめた。
[p]
[position layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut011.png"]
[layopt layer=12 page=fore visible=false]
ルナ様の字で『キッチン開けたら二分でギロチン』と書いてある。右下隅には「ルナ」の署名までしてあった。なるほど、深い。私の言うことに従わない者はギロチン＝首を切るの比喩表現とも受け取れるし、もっと単純に、リアルギロチンでリアル首を吹っ飛ばされる光景も想像できる。
[p]
[layopt layer=12 page=fore visible=false]
[stopse channel="1"]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun02a.png"]
[voice storage="data11/ボイス/v_asa0854.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません……庭の方に意識がいっていたもので、ドアの張り紙に気が付きませんでした」
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_lun0502.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、今すぐパリの工房にギロチンを一台注文してきてくれ。首を飛ばしたい相手ができた」
[p]
[voice storage="data11/ボイス/v_asa0855.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ももももも申し訳ありません。私の不注意でした。まだ生きたいです、この家に遺体ではない形で居たいです」
[p]
[fx kind="effect" motion="振動継続" value1="10" value2="0" value3="50" shake="1" shake="1"]
[fx kind="effect" motion="def"]
[playse storage="data5/効果音/se021.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0503.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言いたいことはそれだけか」
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se007.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0856.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「痛い！」頭にアボカドが飛んできた。でも小さいやつだから、大げさに叫んだほどは痛くない。
[p]
[voice storage="data1/ボイス/v_lun0504.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ギロチン云々は冗談だ。いくら金を積んでも、殺人だけは隠蔽できない」
[p]
[voice storage="data11/ボイス/v_asa0857.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お許しいただきありがとうございます、お優しいルナ様……」
[p]
[stopse channel="1"]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun02b.png"]
[voice storage="data1/ボイス/v_lun0505.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ま、主人に恥をかかせた罰だけは受けてもらうが。あとで私の作った不味い料理を残さず食べさせられるといい」
[p]
[cm]
[voice storage="data11/ボイス/v_asa0858.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「は？」僕の発した疑問を示す音に、ルナ様は返事をしなかった。私が作る不味い料理……ルナ様が手ずから作る？　しかもそれを僕に振るまってくれる？
[p]
[voice storage="data1/ボイス/v_lun0506.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ」
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun02a.png"]
しまった、というニュアンスの声をルナ様が漏らした。再び視線が料理に向けられた。
[p]
[voice storage="data1/ボイス/v_lun0507.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「不味いと言っても、わざと味の質を低くしようと作ってるわけじゃない。おいしくしようと努力はしてるんだ」
[p]
[voice storage="data11/ボイス/v_asa0859.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。それは手つきを見ればわかります。私も毎日のように料理をしていますから、ルナ様がどのような気持ちで手を動かしているのかは伝わってきます」不器用ながらも、なんとか丁寧に、少しでも見た目をよくしようとする努力が伝わってくる。
[p]
[voice storage="data11/ボイス/v_asa0860.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは何の料理を作ろうとしているのですか？」
[p]
[voice storage="data1/ボイス/v_lun0508.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「オムレツだ。私の唯一の得意料理なんだ。だから全てが上手くいけばおいしいかもしれない」
[p]
[voice storage="data11/ボイス/v_asa0861.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「アボカドとトマトを使ったオムレツですか。今から楽しみです」
[p]
[voice storage="data1/ボイス/v_lun0509.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の方の楽しみは半減だ。こっそり作って驚かせようと思っていたのに」ああ。そういう理由があったから、僕を含めて全員のメイドを庭へ回したんだ。
[p]
[voice storage="data1/ボイス/v_lun0510.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日が勝手にドアを開けるから台無しだ、反省しろ」
[p]
[voice storage="data11/ボイス/v_asa0862.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。反省いたします」どうしてルナ様が僕に料理を作ろうと思ったのかはわからない。でもその出来事は、この家に来てから初めてのことで、他の誰かがルナ様の料理を食べたという話も聞いたことがない。これがもし、死刑囚の最後の日に出すごちそうと同じ意味でなければ、僕はルナ様から興味をなくされてなかったことになる。
[p]
[voice storage="data1/ボイス/v_lun0511.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあそういうわけで、私は慣れない料理で忙しいんだ。種明かしをされた以上は隠すつもりもない。ここにいたければ別にいてもいいが、私は話相手になれないぞ」
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun02b.png"]
[voice storage="data11/ボイス/v_asa0863.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……」
[p]
[voice storage="data1/ボイス/v_lun0512.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[voice storage="data11/ボイス/v_asa0864.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「承知しております……うぅっ、ルナ様の邪魔はいたしませんので、どうかここに居させてください……んくっ」
[p]
[voice storage="data1/ボイス/v_lun0513.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「え、ええええええ……」ルナ様のドン引く声が聞こえた。僕も自分にちょっと引いてる。だって僕は全然、本当は使用人じゃないのにこんな……ルナ様からの施しに感謝はしても、涙が出るほどまでに喜ぶのはおかしい。
[p]
[voice storage="data1/ボイス/v_lun0514.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、朝日。まさか泣いて……る？　まさか、な？」
[p]
[voice storage="data11/ボイス/v_asa0865.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「泣いてません」
[p]
[playse storage="data5/効果音/se211.ogg" channel="1"]
僕は目元を袖でごしりと拭った。
[p]
[voice storage="data1/ボイス/v_lun0515.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いま何をした……ていうか潤目……」
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa0866.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様が玉ねぎを切るからです」
[p]
[voice storage="data1/ボイス/v_lun0516.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「切ってない……君のために今すぐ切ってあげたいくらいだが、残念なことに玉ねぎの買い置きがあるのかすら、私にはわからない」ハンカチを差しだされた。僕はありがとうございますと言いながら、それを受けとった。
[p]
[voice storage="data1/ボイス/v_lun0517.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これはその……どっちだ。私が君のために料理していることを喜んでいるのか。それとも、先ほどドアを開けてしまったことを叱ったから反省しているのか」
[p]
[voice storage="data11/ボイス/v_asa0867.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どちらでもありません……ただ、昨日の夜、私は本当にルナ様から興味をなくされてしまったのかと、不安になっていたので……」
[p]
[voice storage="data1/ボイス/v_lun0518.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん」
[p]
[cm]
[cm]
[layopt layer=11 page=fore visible=false]
[position layer=1 page=fore left=640 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_01.png"]
それまでの軽口から、ルナ様の声がシリアスなトーンに変化した。
[p]
[cm]
[voice storage="data1/ボイス/v_lun0519.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「観光案内をしなかったことか。そうだな。それについては今でも驚いてる。私の説明の仕方が悪かったのかと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_02.png"]
[voice storage="data11/ボイス/v_asa0868.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「違います。私がただ、ルナ様のお側にいたかっただけです。私情で言いつけを守らなかったことをお詫びいたします」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_lun0520.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「詫びなくてもいい。君が私のためになると判断して決めたことだ。その判断が常に私にとってベストであって欲しいと望むのは、自分の一番近くへ置く相手として君を選んだ私の我侭だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_01.png"]
[voice storage="data11/ボイス/v_asa0869.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは裏を返せば、期待を裏切った場合は、ルナ様の側にいる者として不適格ということではないでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun0521.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お互い人間だ。完璧に私の考えを把握しろというのは無理がある。君はこの二ヵ月間、充分に尽くしてくれている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_01.png"]
[voice storage="data11/ボイス/v_asa0870.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですが、悲しく思いました」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
一瞬だけ胸から込みあげるものがあったから、ぐしっと鼻を鳴らした。ルナ様がどん引いたときと同じ目をして僕を見ていた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_08.png"]
[voice storage="data11/ボイス/v_asa0871.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様を落胆させたこと、その期待に添えなかったことを悲しく思いました。『面倒だ』と言われた時に、ルナ様の心に不安の影を落としたことを申し訳なく思いました」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data11/ボイス/v_asa0872.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いつから自分は素直ではなくなったのだろうと確かめました。自分がルナ様を想う気持ちよりも、ルナ様が望まれたことを優先するべきだと、自然と考えていられた頃があったのに」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
[voice storage="data1/ボイス/v_lun0522.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「健気だな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
ルナ様の表情が不思議なほど柔らかくなった。一瞬、同じ人かと不安を抱くほどだ。
[p]
[playse storage="data5/効果音/se021.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0523.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「許す」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_01.png"]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se007.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0873.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「痛い！」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
でも次の瞬間には、普段通りのルナ様に戻っていた。小さなアボカドをぶつけられた。
[p]
[voice storage="data11/ボイス/v_asa0874.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……ルナ様、いまなんて？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun0524.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「アボカドに対してはコメントなしか。うん、まあ、言葉通りだ。だから、朝日を許す」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_02.png"]
[voice storage="data1/ボイス/v_lun0525.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いま朝日が言った通り、何が正しいかはさておき、君が昨日の夜に取った行動を私は快く思ってない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_01.png"]
[voice storage="data1/ボイス/v_lun0526.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そして私は君たちを選べる人間だ。たとえそれが労働法に反していようと、道徳的に非難されようと、私と合わなければ側にいる人間は替える。というよりそうしてきた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_01.png"]
僕が恐れたのはそういうことだ。ルナ様はミスをしても叱って許してくれるけど、面倒だったり、自分が気を使う必要のできた相手は、側にいて欲しくない人なんだ。大いに傲慢で、それが許される立場にいる。仲良くしてもらえているから忘れかけていたけど、ルナ様は最初からそういう方だった。それを知りながら僕はここにいる。
[p]
[voice storage="data1/ボイス/v_lun0527.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だが朝日が居なくなることを考えたら、一晩寝つけないほど胸がもやもやした」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_02.png"]
[voice storage="data11/ボイス/v_asa0875.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_lun0528.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こんなのは久しぶりだ。多少面倒でも、私の思い通りにならなくても、それでも側に置いておきたいと思った」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data1/ボイス/v_lun0529.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はっきり言うと、私は人間関係なんて自分に都合のいいものしか求めてないんだが、朝日はその都合を曲げてでも離したくないと思ったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_01.png"]
[voice storage="data1/ボイス/v_lun0530.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから、うん。ユーシェや瑞穂、湊と同じだ。人間と付きあうのは面倒だが、居なくなると思うと、胸がもっともやもやして面倒になる。それなら対等の相手として認めるしかなくなったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data1/ボイス/v_lun0531.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから昨日の夜のことは、朝日に限って許す。そのためにアメだって用意している。私が手料理を作るなんて滅多にないんだ。喜んでくれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_04.png"]
[voice storage="data11/ボイス/v_asa0876.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……それは、もちろん。感激しています」
[p]
[faceimg file="朝日/ASA_F_5_0_11"]
[voice storage="data1/ボイス/v_lun0532.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。じゃあ昨日、私が言いすぎたことも許してくれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_00.png"]
[voice storage="data11/ボイス/v_asa0877.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それはつまり、仲直りしようということでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_lun0533.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_04.png"]
少しだけその年齢に相応しい笑顔が見えた。それはほんの一瞬だった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_01.png"]
どうしよう。心臓と涙腺が直結した。血液が脳じゃなくて顔に集まる。
[p]
[voice storage="data1/ボイス/v_lun0534.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、返事は……って、どうして後ろを向く。ていうか震えはじめてるぞ。え、ええと、泣くなよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_08.png"]
[voice storage="data11/ボイス/v_asa0878.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「泣きません。でもルナ様と仲直りできて、嬉しく思います」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data11/ボイス/v_asa0879.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「我儘を言って申し訳ありませんでした。ルナ様に謝りたい気持ちが独り走りしてしまって……構ってちゃんになってしまいました」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_lun0535.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかったもういい。わかったからこそ、こうして構ってやってるんだ。もっと喜べ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_08.png"]
[voice storage="data11/ボイス/v_asa0880.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……すごく嬉しいです。ありがとうございます、お優しいルナ様……んくっ」
[p]
[faceimg file="朝日/ASA_F_5_0_11"]
[voice storage="data1/ボイス/v_lun0536.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「泣くなと言ってるのに。仕方ないな、フォローを入れておく。主人としてアメとムチを使いわけてるんだ。だから過剰に喜ぶな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_01.png"]
[voice storage="data11/ボイス/v_asa0881.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「無理です……嬉しいです。私もルナ様に、いま自分が用意できる一番の料理をお作りいたします」
[p]
[faceimg file="朝日/ASA_F_5_0_11"]
[voice storage="data1/ボイス/v_lun0537.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか、ありがとう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_04.png"]
もう、いい。今日はいい。心まで使用人になっちゃいけないと思ってたけど、今日だけはルナ様の使用人になっても構わない。ルナ様が対等の主従関係を望まれるなら、仲直りした今日はその関係で構わない。彼女の力になりたいと心から思った。
[p]
[voice storage="data1/ボイス/v_lun0538.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……でも本当に、あまり大げさに喜んだりしないように。私が他人に料理を作るのは、朝日が初めてというわけじゃないからな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[cm]
[layopt layer=0 page=back visible=false]
[fx kind="effect" motion="振動" value1="30" value2="30" shake="1" shake="1"]
[playse storage="data5/効果音/se149.ogg" channel="1"]
[layopt layer=0 page=back visible=false]
[layopt layer=1 page=fore visible=false]
[voice storage="data11/ボイス/v_asa0882.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「えええええ――っ！！」
[p]
[font size="29:29"]
[faceimg file="朝日/ASA_F_5_0_10"]
あまりのショックで涙が瞬時に蒸発した。ルナ様の手料理なんて、本人以外で口にできるのは僕だけだと思ってたのに。
[p]
[font size="24:24"]
精神的に近付けて、僕の中では大きな一歩だったのに……誰かに先を越されていたなんて。今日一番の悲しい出来事かもしれない。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun0539.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「悪い……今日、一番引いた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data11/ボイス/v_asa0883.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、ユルシュール様……ですか？　昔、料理の腕比べをしたとか……それとも瑞穂様？」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
[voice storage="data1/ボイス/v_lun0540.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや八千代」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
八千代さんもルナ様に手料理を振る舞ってもらえたんだ……だから、メイド全員を庭へ向かわせた時、彼女はすぐにピンと来たんだ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30a.png"]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_l_0_0_04.png" opacity=$80]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=4 page=fore visible=false]
[voice storage="data11/ボイス/v_asa0884.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「うう、ルナ様にとって、私は二番目の女でしかないんですね」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg31a.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[faceimg file="朝日/ASA_F_5_0_14"]
[voice storage="data1/ボイス/v_lun0541.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「面倒だからもうそれでいい。私の料理は処女じゃない。昔の女を認められないなら食べるな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data11/ボイス/v_asa0885.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「食べます」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
でも八千代さんには対抗心が芽生えました。長老にだって勝ってやる。
[p]
[playse storage="data5/効果音/se758.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0542.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何を考えているかわからないが、八千代はまだ２０代だぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data11/ボイス/v_asa0886.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、そこは重要ではありません」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[stopse channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg31a.png"]
[voice storage="data11/ボイス/v_asa0887.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様のオムレツはとてもおいしいです。私たちは、料理の腕が主人に劣るようではいけませんね」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_lun0543.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お世辞にも程がある。自分で味見をした時よりも、朝日のオムレツの方が数倍おいしい。私は包丁の使い方がまだまだ不器用なんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data11/ボイス/v_asa0888.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それではこれから、もっと成長されるということですね。もし期待して良いのでしたら、いつかまたルナ様の手料理を食べたいと思います」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_lun0544.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんな大層なものでもないし、気が向いたらな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
僕たちは先輩方に先駆けて、二人で昼食をとった。広い食堂が、まるで家族の食卓みたいに温かかった。雨が降ったけど地が固まって良かった。今日の夜も、ルナ様にとびきりの料理をごちそうしよう。
[p]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_yat0164.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ん、お二人でお食事ですか。ふふ、楽しそうですね」
[p]
[voice storage="data11/ボイス/v_asa0889.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「つーん」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[playse storage="data5/効果音/se131.ogg" channel="1"]
[voice storage="data1/ボイス/v_yat0165.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「え、何？　感じ悪」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_l_0_0_04.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data1/ボイス/v_lun0545.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日は器が狭いみたいだ。許してやれ」
[p]
[position layer=1 page=fore left=390 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[cm]
[stopbgm]
[stopse channel="1"]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C05_02A.ks" target="*MAIN"]
