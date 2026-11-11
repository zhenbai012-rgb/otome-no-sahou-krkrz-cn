; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"僕たちの三年間は入学式の席順で決まる\"|\"４月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.copy(Q, "sys", "\\lk,0")']
[qlie tag="syssub" name="Avg_Create"]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[eval exp="1"]
[jump target="*SecneBack"]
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
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[position layer=7 page=fore left=$c_right top=0]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[playbgm storage="data1/音楽/bgm13.ogg"]
[voice storage="data1/ボイス/v_min0315.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「怒った！」教室へ戻ってくるなり、湊は憤慨していた。珍しく本気でご立腹みたいだ。
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_05.png"]
[voice storage="data1/ボイス/v_min0316.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「好きな人を悪く言われると、これほどお腹が起立するとは。七愛、塩！　塩撒いてきて！」
[p]
[voice storage="data1/ボイス/v_nan0030.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様、塩がありません……それと、どこへ撒けばいいのやら。無能な七愛を許してください……」
[p]
[position layer=7 page=fore left=$c_right top=0]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_07.png"]
[voice storage="data1/ボイス/v_min0317.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、いやいや言葉のあやだよ？　でもそれだけ私は怒ってるってことだよ」
[p]
[voice storage="data1/ボイス/v_miz0108.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「確かに変わった学院長でした……私は洋服の世界に詳しくないのですが、有名なデザイナーなのでしょう？」
[p]
[position layer=2 page=fore left=1040 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_03.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[position layer=1 page=fore left=315 top=0]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[position layer=1 page=fore left=240 top=0]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[voice storage="data1/ボイス/v_ufj0161.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「今や世界的ブランドであるＪＰスタンレーの創設に関わり、資金面だけでなく、デザインも共同で行なっているようですわね。もっとも彼は実業家が本業で、デザインはその合間に行っているようですけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_02.png"]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj0162.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「前衛的かつ耽美なデザインには男女同衾ありますけれど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[voice storage="data1/ボイス/v_min0318.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「賛否両論って言いたかったんだと思うよ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_05.png"]
[voice storage="data1/ボイス/v_ufj0163.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「賛否同衾ありますけれど、私も嫌いではありませんわ。日本国内よりもヨーロッパで人気のあるデザイナーですわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
[voice storage="data1/ボイス/v_ufj0164.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ただし今日わかったことは、デザインの腕は認めても、デザイナー本人の性格は到底受けいれられないということですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_05.png"]
[voice storage="data1/ボイス/v_min0319.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「同感！」
[p]
お兄様は散々な言われようだった。彼女たちに限らず、教室内の他の生徒たちの会話からも似たような感想が聞きとれる。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_y010001.ogg"]
[cm]
[font color="#99ccff"]女生徒Ａ[/font][r]「世界的デザイナーの下で勉強ができると聞いたから、高いお金を払って入学させていただいたのに、年に一度しか来ないとは何なの？　我が江里口金属を馬鹿にしているのならお父様に言い付けてやります！」
[p]
[voice storage="data1/ボイス/v_y020001.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｂ[/font][r]「江里口様が言い付けるのでしたら、私も父上に言い付けておきます。我が成松重工と江里口金属の社長から苦情が来たとなれば、あの生意気な学院長も少しは考えを改めるのではないかしら？」江里口金属に成松重工……確かに大企業ではあるけど、両社とも大蔵家に背いたら零細企業に成り下がってもおかしくない経営状態だ。お兄様に逆らうなんてことはできないだろう。それにあの二人とも、お兄様の誕生日に着飾ってお祝いの言葉を述べに来て、声すら掛けられずに帰っていくのを見た記憶がある。彼女たちの文句は実現し得ないただの愚痴であって、湊やユルシュール様とは出所が違う。どっちにしてもお兄様の評判が最悪であることに変わりはないけど。
[p]
[voice storage="data1/ボイス/v_miz0109.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日は？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0414.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_miz0110.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「式の最中はずっと顔を伏せていたでしょう？　朝日にも思うところがあったのでは？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_03.png"]
そういえば隣の席に座っていたのは瑞穂様だった。呆然としていたことに気付かれてたんだ。優しい瑞穂様のことだから、ずっと心配してくれていたのかもしれない。申し訳ありませんと心の中で謝りつつ、その心遣いに感謝した。
[p]
[voice storage="data11/ボイス/v_asa0415.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご心配いただきありがとうございます。体調が思わしくなかったもので、しばらく顔を伏せていました。ですがもう大丈夫です。先ほど水を飲んだら回復しました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_miz0111.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう、良かった。あまり無理はしないようにね」
[p]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_0_04.png"]
兄のことでショックを受けたり、落ちこんだりするのも顔に出さないよう気を付けなくちゃ。今は周りから小倉朝日として見られてることを忘れないようにしないと。あ、そうだ……そういえばルナ様にも支えていただいたお礼を言いたい。手を握られて安心するなんて子どもみたいだけど、そのお陰で心を落ちつかせることが出来たのは事実だから。
[p]
[voice storage="data11/ボイス/v_asa0416.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、少しお話が……ルナ様？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
ルナ様が居ない。そういえばこの教室へ入ってから、桜屋敷の面子の中にルナ様は居なかった気がする。
[p]
[voice storage="data11/ボイス/v_asa0417.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様――」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[cm]
[position layer=11 page=fore left=1920 top=0]
[image layer=11 page=fore storage="data2/画像/bg/bg13a.png"]
[position layer=4 page=fore left=1920 top=0]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[position layer=1 page=fore left=-1040 top=0]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[position layer=2 page=fore left=-240 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[position layer=3 page=fore left=-640 top=0]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_0_04.png"]
[position layer=4 page=fore left=640 top=0]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[voice storage="data1/ボイス/v_y010002.ogg"]
[font color="#99ccff"]女生徒Ａ[/font][r]「ルナ様、今年から当家の甥が、桜小路のお父様が理事長を務められる小学校へ通うことになりました。何卒ご贔屓にしていただけますよう、お願い申し上げます。江里口金属です」
[p]
[voice storage="data1/ボイス/v_lun0340.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、はい、わかった。覚えておく。お父様に会った時は伝えておくよ」
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_y020002.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｂ[/font][r]「ルナ様、成松重工です。桜小路家主催で行われた先日の観桜会は、大変素晴らしいものでございました。父上だけではなく、私までお誘いいただき、真にありがとうございます。感謝いたします、ルナ様」
[p]
[voice storage="data1/ボイス/v_lun0341.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか、うん、どうも。今年の桜は時期が少し遅れたせいで七分咲きだったから、客人に楽しんでもらえたか心配だったんだ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[voice storage="data1/ボイス/v_lun0342.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「喜んでいただけたのなら幸いだ。とは言っても、私は所用で参加できなかったから、両親にそのような言葉があったと伝えておこう。来年もよろしく頼む」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_y020003a.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｂ[/font][r]「は、はい！　ありがとうございます、成松重工でございます！　あ、あの、ただ、桜小路のご実家だけではなく、ルナ様のご記憶にお留め置きいただければと……」
[p]
[voice storage="data1/ボイス/v_lun0343.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なるほど、わかった、覚えた。二人ともせっかく同じクラスになったんだ。一年間よろしく」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_y010003.ogg"]
[cm]
[font color="#99ccff"]女生徒Ａ[/font][r]「はい！　ルナ様と同じ教室で学べるとは光栄です！　江里口金属です！」
[p]
[playse storage="data5/効果音/se153.ogg" channel="1"]
[voice storage="data1/ボイス/v_y020004.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｂ[/font][r]「私どもにできることがあれば、何なりと仰ってください！　成松重工でございます！」
[p]
[playse storage="data5/効果音/se153.ogg" channel="2"]
[voice storage="data1/ボイス/v_y030001.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｃ[/font][r]「江里口金属さんに成松重工さん……そろそろ代わっていただけて？　私は以前からルナさんと楽しくお話させていただいてるから。お久しぶり、ルナさん。成富ホールディングスのケメ子よ。お元気？」
[p]
[stopse channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_lun0344.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「悪い、誰だ、わからない」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
[voice storage="data1/ボイス/v_y030002.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｃ[/font][r]「い、以前にルナさんのお兄様の誕生会でご挨拶させていただいたでしょう？　覚えてない？」
[p]
[voice storage="data1/ボイス/v_lun0345.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「覚えてない。本当にすまない。できれば、私とどこでどんな話をしたのか教えて欲しい。それだけ聞けば思いだせると思う」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_06.png"]
[voice storage="data1/ボイス/v_y030003.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｃ[/font][r]「し、失礼いたしました！　あの、ご挨拶した折に、お召し物が素敵ですねと声を掛けて、そのぅ、それきり……ル、ルナ様、私は成富ホールディングスの一人娘、ケメ子と申します」
[p]
[voice storage="data1/ボイス/v_lun0346.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それはもう聞いた。とりあえず一年間よろしく頼む」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[cm]
[layopt layer=11 page=fore visible=false]
[layopt layer=0 page=back visible=false]
[position layer=4 page=fore left=1920 top=0]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
わあ、ルナ様大人気だ。兄への不満を口にしていた江里口金属や成松重工の二人を始めとして、一度は耳にしたことがある企業名ばかり聞こえてくる。だけどルナ様の個人資産と釣りあうほどの家となると……瑞穂様、それかユルシュール様くらいかもしれない。あ、それと大蔵家。瑞穂様の実家の地盤は関西だし、ユルシュール様も海外の貴族だから、彼女たちがどれほどの人なのか、まだ気付いてる人は居ないみたいだ。ルナ様に挨拶するなら、こっちにも来た方がいいと思うんだけどな。
[p]
[voice storage="data1/ボイス/v_lun0347.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日！　さっきから何してる、私が挨拶を受けているのだから君も来い！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa0418.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あああそうでしたああーっ！　もももも申し訳ありません！」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
遠くから見てる場合じゃなかった！　慌ててルナ様のもとへ駆けよる僕を見て、名波さんがほくそ笑んでいた。
[p]
[layopt layer=11 page=fore visible=false]
[layopt layer=0 page=back visible=false]
[position layer=4 page=fore left=640 top=0]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
取り次ぎも僕の大切な役目の一つだ。何をぼーっと突っ立っていたんだろう。
[p]
[voice storage="data11/ボイス/v_asa0419.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「も、申し訳ありません、ルナ様」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_lun0348.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、式の途中から様子がおかしいのには気付いていた。調子が悪い日は誰にでもある。それよりも、あまり教室の中でぺこぺこするな。式の前にも言ったが、朝日は私の自慢のメイドだ。自信を持て」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data11/ボイス/v_asa0420.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ル……」
[p]
[layopt layer=0 page=back visible=false]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[stopse channel="1"]
ルナ様……いつの間にそんなお優しく……。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj0165.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あらルナ、屋敷の中と違って、教室では随分と朝日に優しいですわね？」
[p]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun0349.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「人前だからな」
[p]
[position layer=4 page=fore left=465 top=0]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
そういう……ことですか……でもいいんです。軽くぬか喜びしちゃいましたが、気を使っていただけたことに変わりはないので。
[p]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0112.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でもルナは、式の最中に心配して朝日に声を掛けたりしていましたよ？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_0_04.png"]
[voice storage="data1/ボイス/v_lun0350.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、体調が悪ければ心配はする。それは優しい優しくないではなく、人として当然の感情だろう。なんだ私は。心がないのか」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0351.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「むしろ式が始まってすぐに顔色が悪くなったから、壇上に居た大蔵家の跡継ぎのせいかと腹を立てていたくらいだ。朝日の気分を悪くさせるとは……私の持ちメイドに、許さん」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_ufj0166.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、朝日もあの男に不快感を催したんですの？　気分を悪くしても仕方ない男でしたわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[voice storage="data1/ボイス/v_min0320.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うんうん！　あのひと相変わらずゆうちょのことを酷く言って！　酷く言ってーっ！　石投げたい！」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun0352.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、中々に忌々しい男だったな。実力が全てだというなら、私の才能を認めさせてやる」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_05.png"]
[voice storage="data1/ボイス/v_lun0353.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「提出した作品は必ず見るような口ぶりだったからな。チャンスじゃないか。奴を唸らせて『この学校へ居てください』と私に言わせてやる」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
自信満々にそんなことを言うルナ様の声が響いて、教室の中が静かになった。いまこの場で交わされている会話のほとんどが、兄に関することだったから。ほぼ文句か諦めの声しかなかったけど、初めてルナ様が前向きな打倒宣言をした。その自信がよほど意外だったのか、みんな一様に黙ってしまっていた。
[p]
[voice storage="data1/ボイス/v_ufj0167.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……ま、そういうことでしたわね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[voice storage="data1/ボイス/v_ufj0168.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そう。よく考えれば、才能のある私には何の問題もないことでしたわ。オーッホッホッホ！　私のセンスであの男をばふんと言わせてあげますわ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
教室のそこかしこから「ですわ？」「オホホ？」「ばふん？」というひそひそ声が聞こえてきた。以前は「ぎょふん」だったのに、どうして悪化したんでしょう。
[p]
[voice storage="data1/ボイス/v_lun0354.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「入学式の総代にもなれなかった女が何を偉そうに。いいことを教えてやろう、あれは受験時の成績で決まるんだ。つまりユーシェは一番じゃない」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_08.png"]
[voice storage="data1/ボイス/v_ufj0169.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「自分のことを棚にあげて何を言ってるんですの？　あなたも総代ではなかったでしょう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[voice storage="data1/ボイス/v_lun0355.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は……面接でちょっと余計なことを口走っただけだ。もしかしたら無礼だったかもしれない」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
ルナ様……明らかに成績優秀のはずが総代になれないって、面接で一体どれだけ減点されたんですか。何を言ってしまったんですか。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0421.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は八千代さんと引き換えに無条件で入学したのではないのですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_lun0355a.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今回を逃せば、今後受験をする機会はそうそうなくなるだろう。一度くらいは経験しておきたかったんだ、受験というものをな」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_lun0355b.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それと総代になって、ユーシェを悔しがらせたかったんだ。ああ力及ばず残念だ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_ufj0170.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わ、私も日本語の成績が多分ちょっとアレだっただけで、デザイン画はきちんと評価されているはずですわーっ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[voice storage="data1/ボイス/v_min0321.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうだね！　ルナとユーシェと瑞穂ならやってくれるよ！　私ちょっとその、自信ないけど、みんなならいいデザイン描ける！　そんでゆうちょを馬鹿にしたあの人をみんなでぎゃふんとか言わせて！　ぎゃふんて！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[voice storage="data1/ボイス/v_ufj0171.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「湊、それを言うなら『ばふん』ですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[voice storage="data1/ボイス/v_min0322.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょを馬鹿にしたあの人をばふんとか言わせて！　ばふんて！　ばふんばふんて！」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj0172.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「言われなくても私の才能を以てすれば当然のことですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[voice storage="data1/ボイス/v_miz0113.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい。私も精進いたします」
[p]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_0_04.png"]
周りから声が聞こえなくなったので教室内を見回してみれば、他の生徒たちはみな沈黙していた。前向きな宣言があまり気に入らなかったのかな。空気はあまり読めてないかもしれない。でもこれがお寒いならともかく、ルナ様には充分な発言力があった。この人が前向きな発言をすれば、挨拶に来た他の生徒たちも前向きにならざるを得ないみたいだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
出だしでやる気をなくすよりよっぽどいいと思う。自分もさっきルナ様に助けてもらったから、尚更そう思う。
[p]
[cm]
[playse storage="data5/効果音/se305.ogg" channel="1"]
[voice storage="data1/ボイス/v_yat0085.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「はい皆さん、喋るのを止めてください。オリエンテーションを始めます」
[p]
[layopt layer=6 page=fore visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
やがて八千代さんがやって来て、僕たちも所定の席へ着いた。付き人の僕は、当然ルナ様の隣だ。
[p]
[voice storage="data11/ボイス/v_asa0422.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ていうか本当に八千代さんが担任なんですね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_lun0356.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「当たり前だろう。ところで、教室では山吹先生と呼んだ方がいいと思うぞ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[stopse channel="1"]
[cm]
[layopt layer=11 page=fore visible=false]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_2_01.png"]
[layopt layer=4 page=fore visible=false]
[stopbgm]
[voice storage="data1/ボイス/v_lun0357.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「桜小路家次女、ルナだ。いま確認できるこの教室の全員に挨拶をされたから自己紹介は省く。目標は自分のブランドを持ち四大都市に路面店を持つこと。好きなデザイナーはオシャネル。最近買った服はヴェルカン」
[p]
[msgshow]
[playbgm storage="data1/音楽/bgm50.ogg"]
[voice storage="data1/ボイス/v_lun0358.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「次にこちらが当家のメイドの小倉だ。朝日、挨拶を」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_2_02.png"]
[voice storage="data11/ボイス/v_asa0423.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「皆様、は、はじめまして。小倉朝日と申します、以後お見知りおきを」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
しまった、忘れてたあ……新しい学校に期待したり、式で脅えさせられたり、朝から色々あって感覚が麻痺してたけど、よく考えなくても僕は女装してるんだった。教室中の視線が僕に集まってる。いつ誰に「男じゃない？」と言われてもおかしくない状況だ。女の子だけのクラスで女装しながら立ってるのも恥ずかしいし、性別が露見した場合の恐怖でひやりとする。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_y010004.ogg"]
[cm]
[font color="#99ccff"]女生徒Ａ[/font][r]「さすがルナ様、素敵なメイドをお抱えね。なんてかわいらしい」
[p]
[voice storage="data1/ボイス/v_y020005.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｂ[/font][r]「本当。品があって、この階級の中での立ち振る舞いに慣れているように見えるわ。きっとあの子自身も、それなりの良家で育ったのでしょうね」聞こえてくる会話や視線を確かめている限り、性別バレはしてないみたいで良かった……。いや良くない？　これだけの人数に男性だとバレない僕って、そんなに女の子顔だった？　男として大丈夫？
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_04.png"]
[layopt layer=2 page=fore visible=false]
[image layer=3 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
そんな風に自問自答してる間にも「ですのですのですわ」「ポゥ！　ポゥ！」と同居人を何度か挟みつつ自己紹介は進んでいった。ユルシュール様も瑞穂様も、身元がわかれば憧れの目を向けられる対象だ。
[p]
[layopt layer=3 page=fore visible=false]
順番は出席番号の後半「や」行まで来ていた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
次は湊の番だ。またいつもみたいに「ものを運ぶのが得意です！」とでも言って笑わせてくれるのかな。でも最初の挨拶で外すと後が辛いから、適度に抑えた方がいいってハウススクーリングの郭先生が言ってた。
[p]
[voice storage="data1/ボイス/v_min0323.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「滋賀県から来ました、柳ヶ瀬湊です。実家は運送会社を営んでいます」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
あれ、シンプルだ。さすがの湊も最初の印象を大切にしたのかな。それがいいと思う。湊もようやく大人になったんだ。
[p]
[voice storage="data1/ボイス/v_lun0359.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=4 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
なんて安心したもの束の間、隣に座るルナ様の鋭い視線が視界へ入り、ふと教室内の空気がおかしいことに気が付いた。
[p]
[layopt layer=4 page=fore visible=false]
今までの自己紹介の時と比べて、生徒の態度が冷ややかだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
ここにいるのは、それなりに名前の知れた両親や実家を持つ生徒ばかり。だから一人が名前と生い立ちを語る度に、羨望だったり興味だったり、中には警戒の視線が集まった。それが今に限ってまるで熱がない。熱どころか温度がない。誰も湊の自己紹介を聞いてない。目を明後日の方へ向けたり、自分の鞄の中を確かめたり。中には露骨な人もいて、ケータイを開いていじり始めた生徒もいる。ルナ様はそんな表情を一通り眺めて、小さく眉をひそめていた。
[p]
[cm]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_min0324.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「メイドの名波です。好きな作家は三島由紀夫です」
[p]
[position layer=1 page=fore left=390 top=0]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data1/ボイス/v_nan0031.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「七愛です」
[p]
名波さんもわかっているのか、普段より大人しい。それでもどこかでプッと噴きだす声が聞こえた。湊の家は最近まで……いや、ここ一、二年と言っていい。この教室へ入ることができる対象ではなかった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
歴史も由緒もない「成金」と見做されてる。それも柳ヶ瀬運輸は仕事を取るためなら牛にでも頭を下げる、先輩に当たる同業者に義理もないとの悪評もちらほら聞こえる。湊の実家のある地域を戦国時代に領地としていた武将にちなんで、一部では「猿ヶ瀬運輸」なんて言われてるらしい。猿ってのは秀吉のことだ。あまりいい気持ちはしなかった。それはルナ様も同じだろうけど、挨拶を受ける側とは言え、露骨に敵を作る必要はない。だからあえて気付かないことにして、喧嘩を買うような真似はしないんだろう。ユルシュール様が知れば叱りだしそうなものだけど、彼女はルナ様とは逆に素で気付いてないみたいだ。席に着いた湊と目が合った。いっそユルシュール様と同じタイプなら良かったんだろうけど、残念ながら自覚はあるみたいで、その表情はいつも通り「たはは」と笑っていた。
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_yat0086.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「それでは自己紹介も済んだので、授業の説明に入ります。この時間割表を回してください」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_00.png"]
湊のことに気付いてるのか、気付いてても無関心なのか、八千代さんは担任として粛々とＨＲを続けていく。
[p]
[voice storage="data1/ボイス/v_yat0087.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「見ての通り、大半は服飾の授業となります。パターンメーキングを学び、基礎縫製を実習し、デザイン画や画力を学ぶ美術の授業が基本となります」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_00.png"]
[voice storage="data1/ボイス/v_yat0088.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「他には外へ出て、実際の店舗を見て回るマーケティングや、素材を集めに総合服飾材料店へ向かってもらうテキスタイル等の授業があります」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_00.png"]
マーケティングの授業は、その時間中は外を歩いて回ることになるのかな。だとすれば、外を歩くのが嫌いなルナ様には厳しいかもしれない。元々は一人で全ての授業をこなすつもりだったみたいだけど、僕がいて良かった。
[p]
[voice storage="data1/ボイス/v_yat0089.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「差しあたって、明日からは時間割の通り、パターンメーキングの授業を行います。教材を運んでもらうので荷物を取りに――このクラスでは、使用人の皆さんですね。私と一緒に来てください」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_00.png"]
そういう力仕事も僕の役目だ。サーシャさんや北斗さんと一緒に立ちあがった。
[p]
[playse storage="data5/効果音/se309.ogg" channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[playse storage="data5/効果音/se306.ogg" channel="2"]
……それにしても、やはりというか、実家の格にも繋がるのか、綺麗なメイドさんが多い。サーシャさんや北斗さんは言わずもがな、名波さんもぶつぶつ言わなければ人形みたいに可愛いし……あ。
[p]
[cm]
そういえば名波さんは……最後尾にいる。少し距離を空けてぽつんと付いてきてる。教室の空気に疎外感を覚えているのかもしれない。落ちこんでるなら、同居人として話相手になってあげたい。歩くスピードを落として、さりげなく合流……。
[p]
[layopt layer=4 page=fore visible=false]
[stopse channel="1"]
[voice storage="data1/ボイス/v_nan0032.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「くそビッチどもが。お嬢様の挨拶を無視するなんて七愛許せない。オメーらだって大して家筋変わんねえじゃねーか、この家畜人どもが。宇宙帝国に誘拐されてハゲろ」
[p]
[font size="2:2"]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_08.png"]
[stopse channel="2"]
近付くにつれて、なぜ離れていたのかがわかってきた。小声で罵倒してたんだ。
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_nan0033.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ん……小倉朝日。七愛の隣に並んで何の用。もしお嬢様の教材を運んで点数を稼ぎたいのなら、七愛は譲らない……何故なら私はお嬢様へのご奉仕にこの上ない悦びを覚えるから……ヤプー」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data11/ボイス/v_asa0424.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、邪魔はしません。話相手になってもらえればと思って」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_nan0034.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「じゃあ世界で行きたい場所についての話。七愛はバンコクへ行きたい。暁の寺を見るために」
[p]
[image layer=4 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
名波さんはタフだから、僕が心配なんてしなくてもいいのかな。声を掛けるとすれば、湊の方なのかも。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=4 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
[voice storage="data1/ボイス/v_yat0090.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「それではこの教材を運んでください……あ、それと、今は教材置き場にしていましたが、この場所はサロンと言う名で呼ばれていて、特別生徒のお嬢様方は自由に使用して良いこととなっています」
[p]
[cm]
はっきりとは口にしないけど「一般生徒はもちろん、メイドのみで使用するのはいけませんよ」と言っている。
[p]
[voice storage="data1/ボイス/v_yat0091.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「内側から鍵も掛けられますので、昼食や相談事がある際に使ってください。ただし後片付けは使用したお嬢様方のメイドたちが必ずすること」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_1_0_00.png"]
はい。と僕たちは返事をした。その後ぐるりと部屋の中を見回してみる。新設だけあって綺麗で、居心地も良さそうだ。さすがお兄様、その辺りは納得いくようにしたんだろうな。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=6 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
そして荷物を持ってサロンを出たところで、廊下の窓から隣の校舎を見上げつつ、八千代さんが軽く解説をしてくれた。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
二つある棟のうち、僕たちがいるこちら側とは別の棟は、来年度の新入生が使うらしい。作りも基本的に同じとのことだ。
[p]
[cm]
[cm]
[position layer=11 page=fore left=0 top=720]
[image layer=11 page=fore storage="data2/画像/bg/bg12a.png"]
来年、りそなが入学するとしたら向こうの建物で勉強するのかな……う。他のメイドたちはまっすぐな姿勢で八千代さんの説明を聞いていたけど、その中で僕一人だけが猫背になりかけていた。うぅ……お腹に嫌な予感。これは、屋敷へ戻るまでに悲劇を避けられるといいなあ……。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[layopt layer=11 page=fore visible=false]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_yat0092.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「――と、このパターンノートが、皆さんが卒業する頃には教科書になるわけです。いま渡した教材についての説明は、ここで終わります」
[p]
[msgshow]
[voice storage="data1/ボイス/v_yat0093.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「初日の授業に必要なものはパターンノートと縮尺定規、それと筆記用具です。そして二週間後には基礎ソーイングも行うため、ミシンが必要になります」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat0094.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「授業中は備え付けの職業用ミシンを使用してもらいますが、家でも縫製をする人は各自で購入をしてください」
[p]
[voice storage="data1/ボイス/v_yat0095.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「もちろん自分の好きなメーカーのものを選んでもらっても構いませんが、学院を通せば二割引で安く買えます。今からカタログを回します」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
ミシンの名前が出ると、教室内が軽く賑わった。数ある教科の中でも、実際に服を作る授業は一番楽しい。
[p]
[layopt layer=6 page=fore visible=false]
[playse storage="data5/効果音/se729.ogg" channel="1"]
他の道具と違って高価な分、ミシンは三年間の相方になるから選ぶのも慎重になる（この教室にいる生徒はすぐに買いかえられるひとばかりだけど）。長く使えば愛着が湧く。それがわかってるから、カタログを見るだけで胸が膨らむ。僕は部屋に備えつけてもらっていたし、ルナ様もアトリエに三種類以上のものを用意してるから、自分たちのミシンを選ぶことはない。
[p]
[stopse channel="1"]
でも他のお嬢様方とみんなでわいわい話しながら選ぶのは、ちょっと楽しみ。
[p]
[voice storage="data1/ボイス/v_min0325.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えっ！　一台１５万もするの！？」
[p]
[layopt layer=1 page=fore visible=false]
そんな中、湊の出した声に同級生たちの視線が集中した。
[p]
[voice storage="data1/ボイス/v_min0326.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あっ……」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
小さなくすくすとした笑い声があらゆる角度から生まれた。愛嬌を含んだ音ではなく、場違いの者を圧迫する失笑。あの元気な湊が小さくなってしまっていた。柳ヶ瀬の家は娘の教材に１５万程度の額をぽんと出せる家庭だ。だけど湊は、まだそれほど家が大きくなかった頃の生活を覚えていて、金額面で両親に甘えられる今の立場でも節度を守れているんだ。
[p]
[voice storage="data1/ボイス/v_y010005.ogg"]
[cm]
[font color="#99ccff"]女生徒Ａ[/font][r]「１５万が出せないんですって」
[p]
[voice storage="data1/ボイス/v_y020006.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｂ[/font][r]「恵んであげようかしら」家庭のことを考えられる湊が笑われるのは悔しい。でも今の僕は何もできない。
[p]
[voice storage="data11/ボイス/v_asa0425.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
縋るしかない。隣の席に座る主人は、失笑が聞こえているはずなのに沈黙していた。
[p]
[voice storage="data1/ボイス/v_ufj0173.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナ、あなたは新しいミシンを買うんですの？」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
そんな中、周囲の空気をまるで気にしていないかのような、脳天気な声が掛けられた。ルナ様の後ろの席、ユルシュール様だ。
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
自分の言いたいことだけを言えるユルシュール様は本当に強い方だと思います。今は良悪両方の意味ですが。
[p]
[voice storage="data1/ボイス/v_ufj0174.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「せっかくですから、一番いいものを選びたいものですわね。ま、ミシンなど知識があるわけでもありませんし、値段の高いものを選べばいいのですわよね？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
最後にオホホホと笑うユルシュール様。なんの邪気もない純真素材天真爛漫の顔だった。
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_04.png"]
それに釣られた同級生たちも、そうですね、やはり値段の良いものがいいのでしょうねと笑いはじめた。みんなが笑っていた。お日様も笑っていた。ルナ様も邪気満面で笑っていた。え、邪気？　ニヤリどころか、ルナ様がニタリと笑っていらっしゃる？
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
その時の僕の主人は、米を荒らしに来ていた雀が、鳥もちに足を絡めとられているのを発見したような、そんな喜びに満ちあふれていた。ああ。鬱憤が溜まっていらしたのですね。友人を馬鹿にされつつも、その怒りの捌け口が見つからないもどかしさのせいで。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
[voice storage="data1/ボイス/v_lun0360.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「　ユ　ウ　シェ　」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
ルナ様は、ユルシュール様のあだ名を一文字ずつ丁寧に呼んだ。それはまるで「あくまであなた個人に言っているのであって、他の人は誰も関係ありませんよ？」と念を押しているようだった。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj0175.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんですの？　ルナはもう決まりましたの？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[voice storage="data1/ボイス/v_lun0361.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「心配しなくても、ユーシェには私からミシンをプレゼントしよう。最新の機体で、職業用ミシンよりさらに上の工場にしか無い特注品だ。一台２００万のものだ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj0176.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、あら、よろしいんですの？　それほどの製品だと、さすがに少しだけ気が引けますけど、ルナから贈っていただけるというのでしたら喜んで受けとりますわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_07.png"]
[voice storage="data1/ボイス/v_lun0362.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、喜んで受けとって欲しい。所在地は中国だ。とてものどかで、車で３０分も走れば地平線が見える、景色が自慢の良い場所だ。私の傘下にある企業の工場だから、気兼ねなく就職してくれ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj0177.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「オホホホ、ルナったら何をおっしゃいますの？　私はこれから三年間学院で学ぶのに、それではまるで明日から、縫製の工場へ務めるみたいな口振りですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_04.png"]
[voice storage="data1/ボイス/v_lun0363.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「一言一句違わずにそう言ってる。高くて良いミシンを買って縫製の勉強をするんだろう？　縫製のプロフェッショナルを目指すユーシェのために、私が腕によりをかけて作りあげた最高の工場を紹介しよう」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_lun0364.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「我が工場に勤めている女性スタッフは、みな勤勉で優秀で、尊敬できる人たちだ。ユーシェは私の友人だし、工場長見習いのポジションから始めてほしい。肉体労働は大変だと思うが」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_08.png"]
[voice storage="data1/ボイス/v_ufj0178.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「なっ、ななっ、縫製の勉強のみをしたいわけではありませんのよ！？　肉体労働は苦手ですし……私はそういう意味で、高いミシンが良いと言ったわけではありませんわっ！」
[p]
[voice storage="data1/ボイス/v_lun0365.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が目指すのはデザイナーだ。直線縫いできるミシンがあればそれでいい。ちょうど優秀な管理者を探していたんだ。なあ、副工場長シュール」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj0179.ogg"]
[font color="#99ccff"]ユルシュール＠副工場長[/font][r]「ユルシュール＝フルール＝ジャンメールですわっ！」
[p]
興奮しつつ髪を振り乱すユルシュール様の迫力に、湊を笑っていたクラスメイト一同は黙りこんでしまった。建前上はユルシュール様のみに言っているわけだから、彼女たちは知らんぷりをしていればそれでいい。相手がルナ様ということもあり、湊の経済観念を笑う人はいなくなった。
[p]
[voice storage="data11/ボイス/v_asa0426.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、協調性を大切にするのではなかったのですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_lun0366.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　ああ忘れてた。初日からこれではいけないな。ユーシェ、悪かった。クープ・デュ・モンドへ出場した有名店のスイーツをごちそうするから許して欲しい」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj0180.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、そうなんですの？　それなら許しますわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
甘いケーキにつられて、ユルシュール様はルナ様をあっさり許してしまった。
[p]
[voice storage="data1/ボイス/v_yat0096.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ルナさ……桜小路さん、一流の縫製技術を持つオートクチュールの職人は、世界中のアトリエから引き抜きが掛けられるほど貴重な存在です」
[p]
[layopt layer=6 page=fore visible=false]
[voice storage="data1/ボイス/v_yat0097.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「また、我が国の工場の縫製技術は世界に誇れるものであり、相応の知識と経験が必要となるのですから、簡単に工場長を務められると考えてもらっては困ります」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_lun0367.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「迂闊でした。反省します」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
しかもルナ様は謝った。ユルシュール様が許してルナ様が謝ったんじゃ、他の生徒たちは何も言えない。みんな湊を失笑したことは忘れて、カタログへ目を移していた。すぐにルナ様の携帯電話へ、同じ教室にいる湊からメールがあった。内容は「ありがとう。ルナの気持ちがとっても嬉しかった！」。
[p]
[playse storage="data5/効果音/se649a.ogg" channel="1"]
これでしばらくは、湊への露骨な面当ても減ると思う。とりあえず良かった。ただ、八千代さんだけはげんなりしていた。ルナ様へ敬意を払いつつ、一生徒として接しなければならない彼女の立場は極めて微妙だ。
[p]
[voice storage="data1/ボイス/v_yat0098.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はあ。桜小路さん……一年間お手柔らかにお願いします」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_lun0368.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こちらこそ。山吹教諭」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
八千代さんにとってはどんな不良生徒よりも、ルナ様の存在が一番の悩みの種かもしれない。それでも彼女は気丈にＨＲを再開した。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_yat0099.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はい。それでは皆さん、カタログは一旦閉まって。ミシンの注文がある人はいつでも私の所まで持ってきてください。今日は明日の授業の前に、あと一つだけ済ませておくことがあります」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
一瞬でげんなりモードから立ち直った八千代さんは、教室の端から何かを運んできた。それもミシンと同じく、服飾学校へ通っていた僕には馴染みのある教材の一つ。
[p]
[position layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut005.png"]
[voice storage="data1/ボイス/v_yat0100.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「この『ボディ』……『トルソー』とも言います。これを一人一台用意します。このクラスにはメイドがヘルプとして付いていますが、お嬢様方に一人一台です」
[p]
[layopt layer=12 page=fore visible=false]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
人間扱いしてないわけじゃないだろうけど、生徒と使用人の立場をはっきりと分ける厳しい言い方だった。
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_yat0101.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ボディもミシンと同じく学校側から貸しだすことも出来ますが、自分でサイズを提出して専用のものを購入することもできます」
[p]
[layopt layer=12 page=fore visible=false]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
自分サイズの専用ボディ。値段を聞くまでもなく、このクラスの生徒なら全員が購入するだろう。今度は湊も黙っていた。節約するにしても、とりあえず今は周りと空気を合わせるようにしたみたいだ。きっと、柳ヶ瀬のお父さんに話したら買ってくれると思う。実のところを言うと羨ましい。僕も自分のサイズの専用ボディが欲しかったな。八千代さんが用意したボディには１４０ｃｍ、１５０ｃｍと１０ｃｍ刻みのものが１７０ｃｍまで用意してあった。さらに各身長のものが三つのサイズに分けてある。
[p]
[voice storage="data1/ボイス/v_yat0102.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「学校から貸与するボディにもＳ、Ｍ、Ｌがありますので、各人のサイズを知っておく必要があります。というわけで、これから採寸を行います」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
そのために採寸もするんだ……それなら本当に自分専用のボディが出来る。いいなあ――
[p]
[image layer=0 page=back storage="data2/画像/bg/bg13f.png"]
[position layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut018.png"]
[playse storage="data5/効果音/se207.ogg" channel="2"]
――えっ、採寸？
[p]
[layopt layer=12 page=fore visible=false]
[stopbgm]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_yat0103.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「今からメジャーと採寸表を配ります。バスト、ウエスト、ヒップだけでなく、袖丈や首回り、肩幅なども測ります」
[p]
[layopt layer=12 page=fore visible=false]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[playbgm storage="data1/音楽/bgm23.ogg"]
[voice storage="data1/ボイス/v_yat0104.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「採寸表の空欄を全て埋めて、各自で大切に保管しておくこと。うっかり落として他の人に見られたら恥ずかしい思いをしますよ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
八千代さんのジョークに、周囲がくすりと微笑んだ。僕はその中で、ぐすりと涙ぐんでいた。
[p]
[layopt layer=12 page=fore visible=false]
採寸って、だって、下着姿になるわけで。しかもメジャーで測るから、胸とか、腰とか隠せないわけで、ごまかせるわけがない。終わった……今度こそ完膚なきまでに、僕の人生きりもみ回転気味にコースアウトだ……ガードレールに当たって自動車ずどーん！
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[stopse channel="2"]
こうなったら、体調崩れた振りして医務室へ逃げるしかない。どのタイミング言いだそう……最悪、わざと転んで額を机にぶつけ、出血する程度の覚悟は……。
[p]
[voice storage="data1/ボイス/v_yat0105.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「メイドの皆さんにメジャーと採寸表を渡している間、生徒の皆さんは下着になってください。あ、メイドの皆さんは脱がなくてもいいです。今回計るのはお嬢様方だけです」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[playbgm storage="data1/音楽/bgm50.ogg"]
[playse storage="data5/効果音/se152.ogg" channel="1"]
八千代さん、ありがとうございまあああああ――す！！　事情を知ってたわけじゃないだろうけど、助かりましたうわあああああああ――ん！！
[p]
[voice storage="data11/ボイス/v_asa0427.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うう、ありがとうございます……ありがとうございます」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_yat0106.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「こ、小倉さん？　袖を掴みながら泣かれても困るんだけど、いま忙しいから後にしてくれる？」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
八千代さんには理解してもらえなかったけど、本当に、心から感謝します。あなたは一人の人間の命を救うという、とても尊い行いをしました。天使です。いえ、神です。ゴッド・八千代。
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_yat0107.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……というわけでサーシャさん。貴方も脱がなくていいです。いえむしろ自主的に脱がないでください」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_sbj0014.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あら、そうなの？　せっかく私の美ューティフル・ワンダフル・バディを見せられる時だと思っていたのにぃ？」
[p]
[position layer=5 page=fore left=$c_left top=0]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
サーシャさんはスカートを下ろしかけるところまで来ていた。普通、上から脱ぐと思うんだ。
[p]
[position layer=6 page=fore left=$c_right top=0]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_sbj0015.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ま、うら若き乙女たちの前で私の美しいＢＯＤＹは刺激が強すぎるわね。わかったわ、美しく廊下で立っているから、終わったら呼んでもらっていい？」
[p]
[image layer=5 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa0428.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　出ていくって、ユルシュール様の採寸はどうされるのですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_sbj0016.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「だって私、肉体的には美しい男だもの。さすがに下着姿の女性の中には混じれないわん」
[p]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0429.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_lun0369.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ、知らなかったのか……サーシャは美しい服を着た、自分が大好きな元・男だぞ。美の追求に性別は邪魔だと考えているから、正確には男でも女でもないんだが」
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_sbj0017.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「この学院内での心は女よん。ま、美しいものの前に、性別なんて些細な問題だものねえ？」
[p]
[image layer=5 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj0181.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「肉体的に男ではあっても、自分の美しさにしか興味がないから、女性には害がないんですの。女性服が美しいと思っているから女装してるだけで、男性服も美しければ普通に着ますものね？」
[p]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_sbj0018.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「でも如何に美しい私と言えど、下着姿を見られては嫌な思いをする女性がいるじゃない？　だから外に出て待ってるわよん。オ・ルヴォワァール！」
[p]
[image layer=5 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[voice storage="data11/ボイス/v_asa0430.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ、ええええ、サーシャさん男だったんですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[playse storage="data5/効果音/se305.ogg" channel="1"]
付き人は女性じゃなきゃ駄目なんじゃ……。
[p]
[voice storage="data1/ボイス/v_lun0370.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は何を言っているんだ。サーシャは女性だろう。本国で『女性』として認められているんだぞ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_ufj0182.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャは戸籍を変更していますの。スイスでは法律でこそ認められていませんけど、そういった実例もあるのですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
確かにお国が認めたんじゃ、反論できる人はいませんけど……。
[p]
[voice storage="data1/ボイス/v_lun0371.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　じゃあユーシェは誰に採寸してもらうんだ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj0183.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、言われてみればその通りですわね。困りましたわ。朝日を貸していただきたいですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa0431.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、私ですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_lun0372.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何故だ。朝日は私のメイドだ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj0184.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「八千代がいるじゃありませんの」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_yat0108.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ごもっともですね。小倉さんが他の人の手伝いをするのなら、桜小路さんの採寸は先生がしてあげます」
[p]
[image layer=6 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[layopt layer=6 page=fore visible=false]
[voice storage="data1/ボイス/v_lun0373.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「え、なんだ……ちょ、待て山吹教ゅ……こら八千代っ！　ひゃっ！」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
うきうきした顔の八千代さんが、メジャーを片手に、ルナ様を目立たない教室の隅へ追いつめて剥きはじめた。合法的にルナ様の成長を確かめられるから嬉しいんですね。
[p]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se207.ogg" channel="1" loop="2"]
[voice storage="data1/ボイス/v_miz0114.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「え、なにがあったのですか。皆さん楽しそうですね、私も混ぜてください。朝日が採寸してくれるの？」
[p]
[position layer=3 page=fore left=$c_left top=0]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0432.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私が……と言いますか、サーシャさんが居なくなってしまったので代わりに……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_miz0115.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それならユーシェには北斗を付かせるから。朝日は私とやりましょう？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_04.png"]
[voice storage="data11/ボイス/v_asa0433.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_miz0116.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「駄目？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_03.png"]
[voice storage="data11/ボイス/v_asa0434.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様と北斗さんの希望はいかがでしょう？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_ufj0185.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私は別にどちらでも構いませんわよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_hok0022.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「私もお嬢様の仰せとあらば」
[p]
[layopt layer=4 page=fore visible=false]
あれ、どうしよう。選択権は僕にあるみたいだ。
[p]

*SecneBack
[msgshow]
[link target="*Qsel1_0"]ユルシュールと採寸[endlink]
[link target="*Qsel1_1"]瑞穂と採寸[endlink]
[p]
*Qseldone_1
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
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C04_02C1.ks" target="*MAIN"]

*Qsel1_0
[call storage="scenario/select.ks" target="*C04_02C0_sel1_0"]
[jump target="*Qseldone_1"]

*Qsel1_1
[call storage="scenario/select.ks" target="*C04_02C0_sel1_1"]
[jump target="*Qseldone_1"]
