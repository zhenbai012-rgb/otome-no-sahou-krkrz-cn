; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"今日は渋谷で１５時\"|\"４月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C04_03B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg27a.png"]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
[playbgm storage="data1/音楽/bgm51.ogg"]
[voice storage="data1/ボイス/v_min0349.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「大都会に到着ぅー」
[p]
[cm]
大都会までは歩いて１５分。都会は割と身近にあった。
[p]
[voice storage="data11/ボイス/v_asa0524.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊お嬢様のご出身は滋賀でしたよね？」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_min0350.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん湖」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0525.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「買い物などは地元でされていたのですか？」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_min0351.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、うちの地元はホント何もないからね。湖とシジミしかないよ。あ、ぺいわ堂っていうスーパーならあるけど。朝日も一度来るといいよ。何もないから」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_nan0047.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「そんなことはありません……古刹、名刹や立派なお城があります……そこには有名なゆるキャラも……それとバームクーヘンもおいしいです……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_06.png"]
[voice storage="data1/ボイス/v_min0352.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも全部、京都か大阪にあるよね！」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
地元溢れる名波さんの滋賀紹介を、湊は一刀の下に斬りすてた。
[p]
[playse storage="data5/効果音/se518.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0353.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「服を買う時は大阪まで出ちゃうんだ。一時間くらいだけど、そんな遠くもないでしょ？　片道で１５００円くらいかな。月に一回って感じで」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0526.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは地元のお友達と？」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[cm]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data1/ボイス/v_min0354.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うんそう！　地元の子はみんな仲良くしてくれたから大好きなんだ。今でも全然電話とかメールもするし」
[p]
[voice storage="data1/ボイス/v_nan0048.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「湊お嬢様の地元での人気は、まるでアイドルみたいな……七愛も憧れてました」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_00.png"]
[stopse channel="1"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_08.png"]
[voice storage="data1/ボイス/v_min0355.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ぶははははアイドルて！　あ、ごめん、あんまりテンション高いとどこの田舎学生だと思われるよね。うんまあ私、滋賀の中でも山の奥の方の出身だから間違ってないんだけどね」
[p]
[voice storage="data1/ボイス/v_min0356.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でも七愛、憧れてたは言い過ぎだと思うよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data1/ボイス/v_nan0049.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「そんなことありません……！　七愛のような暗くて読書しか趣味のない女まで、いつも遊びに誘ってくれて……柳ヶ瀬の旦那様、奥様は、七愛の両親が蒸発した時に柳ヶ瀬家に置いてくださって……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_06.png"]
[voice storage="data1/ボイス/v_nan0050.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「それもお嬢様が、親戚にも煙たがられて行き場のない七愛の相談を根気良く聞き、柳ヶ瀬のご両親に相談してくださったからで……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
[cm]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[position layer=1 page=fore left=790 top=0]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data1/ボイス/v_min0357.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「たーははは。それはまあ、私じゃなくてお父さんたちに感謝してもらうってことで。ねー、同級生スタートなんだから、お嬢様なんて呼ばなくていいって、いつも言ってるんだけどね」
[p]
[position layer=1 page=fore left=890 top=0]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data1/ボイス/v_nan0051.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「いえそこはけじめです……蔑ろにしてよいことではありませんから……他のお嬢様方に舐められないためにも……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_01.png"]
さらりと知っちゃったけど、名波さんにはそんな家庭の事情があったんだ。それなら湊に対して過剰な愛情を持っても仕方ないかも。
[p]
[voice storage="data1/ボイス/v_nan0052.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「七愛は一生、湊お嬢様の側に居たいです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_00.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_04.png"]
[voice storage="data1/ボイス/v_min0358.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「違うよ七愛！　私にずっと構ってないで、七愛もいつかは素敵な相手を見つけて幸せになるんだよ？」
[p]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_17.png"]
[voice storage="data1/ボイス/v_nan0053.ogg"]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様ぁ、私のことをそこまで考えて……私のような者の幸せを願って……ああああ、お嬢様ああああ……」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data1/ボイス/v_min0359.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、信号青ンなった。行こっ！」
[p]
[layopt layer=1 page=fore visible=false]
湊の悪い所は、とっても優しいくせに、相手の心を打ちっぱなしにして放置するところかも。でも今回の場合は、交差点で思い出話を始めた名波さんに問題があるから、湊は悪くない。
[p]
[voice storage="data1/ボイス/v_nan0054.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ああ、お嬢様が素敵すぎて、未来を考えるのが怖い……大蔵遊星、奴にお嬢様を渡してなるものか。怨敵退散、盛者必滅、奴にだけは、奴にだけはお嬢様のファーストキスを奪わせたくない……怨！　滅！」
[p]
[font size="4:4"]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_08.png"]
僕が大蔵遊星として湊に会える日は来るんだろうか。不安になるほど嫌われてる。
[p]
[font size="24:24"]
[voice storage="data11/ボイス/v_asa0527.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、でも今の話からすると、名波さんが服飾の勉強を始めたのは、湊お嬢様と同じ時期なんですか？　授業に付いていくのは大変じゃないですか？」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
[voice storage="data1/ボイス/v_nan0055.ogg"]
[font color="#99ccff"]名波七愛[/font][r]「大変じゃな……くもない。お嬢様のために死に物狂いで勉強した……から」
[p]
[position layer=2 page=fore left=640 top=0]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
名波さんの死に物狂いは、単語を構成する文字の一つ一つが比喩表現じゃなさそうだから怖い。
[p]
[voice storage="data1/ボイス/v_nan0056.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「服なんて興味なかったし、本当は今でも、自分が着飾ることのために大切なお給料を使うなんて、お金の無駄だと思ってる……でも、湊お嬢様が進む道なら七愛はどこまでも付きあうから……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_06.png"]
[voice storage="data11/ボイス/v_asa0528.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「名波さんの服はよく似合ってると思います」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_nan0057.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「誉めても七愛は懐柔されない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_03.png"]
うーん、手強い。仲良くなるきっかけになればと思ったけど駄目だった。
[p]
[voice storage="data11/ボイス/v_asa0529.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うーん、本当に似合ってると思うから言ったんだけど」
[p]
[faceimg file="朝日/ASA_F_0_0_02"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_11.png"]
[voice storage="data1/ボイス/v_nan0058.ogg"]
[font color="#99ccff"]名波七愛[/font][r]「……っ！」
[p]
あれ？　うっかり口にした僕の独り言で赤くなってる？　どんな奇跡？
[p]
[voice storage="data1/ボイス/v_min0360.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「二人とも遅い……もう赤になっちゃったよ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_05.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
[voice storage="data1/ボイス/v_nan0059.ogg"]
[font color="#99ccff"]名波七愛[/font][r]「赤くはないです……」
[p]
[position layer=2 page=fore left=390 top=0]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
[voice storage="data1/ボイス/v_min0361.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、信号の話ね？　あれ、てか、七愛の顔が赤い？　なんで？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_01.png"]
[voice storage="data1/ボイス/v_nan0060.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「はい……小倉さんが、七愛が初めてお嬢様に着ている服を誉められたときと、同じ言葉を口にしたから……そのときのことを思いだして」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_10.png"]
あ、そういう……「本当に似合ってると思うから」って部分か。
[p]
[voice storage="data1/ボイス/v_min0362.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふーん？　ま、二人が仲良くしてくれるならいいや。じゃあ青になったら、今度こそお店行こーっ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_02.png"]
[voice storage="data1/ボイス/v_min0363.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まずは『１１０』から？　今まで一人じゃ近付けなかったけど、有名だから一度行ってみたかったんだ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0530.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ギャル系ですか……名波さんは、湊お嬢様がこんがり褐色肌の派手派手金髪になっても付いていくんですか？」
[p]
[faceimg file="朝日/ASA_F_0_0_05"]
[voice storage="data1/ボイス/v_nan0061.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「無理……その前にお嬢様をお止めする……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_05.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg28a.png"]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
[voice storage="data1/ボイス/v_min0364.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ギャルの子たちは、みーんなかわいかったけど、私が同じ格好するのは――ないな！」
[p]
[cm]
「ちょっと早く終わっちゃったね」と湊が言いだし、１０分ほどお茶して帰ることにした。その矢先の言葉に、名波さんは額の汗を拭いつつ、安堵の吐息を漏らした。『１１０』の中で、あの服かわいい、あの子かわいい、あの店員さんかわいいと話していたから、湊がギャル服やギャルメイクに興味が湧いてしまったのかと、冷や冷やしていたらしい。そんな悲しげな心情を敵である僕に話すほど、戦々恐々としてたんだ……。一番名波さんが硬直したのは、黒ギャルと呼ばれる子たちが集まるお店。銀髪カラコンで目の周り真っ白の女の子と湊が話してるのを見た時だ。
[p]
[voice storage="data1/ボイス/v_min0365.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「てかみんな細っそいよね。何あれ？　ここ日本？　ルナとかユーシェとか、それ以上のものを見てるからそれほど動じなかったけど、自信なくすってーの。あんなに細い子ばっかじゃ、同じ格好できないよ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_03.png"]
僕と名波さんは「湊お嬢様も一般基準から見て充分に細いです」という言葉を飲みこんだ。わざわざギャルの格好をさせる理由はないから。
[p]
[voice storage="data1/ボイス/v_min0366.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うちのクラスにも居たよね、ギャルっぽい子たち。えっと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_02.png"]
[voice storage="data1/ボイス/v_nan0062.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「龍造寺化粧品と円城寺コーポレーションのお嬢様です。メイドのお二人は真面目な方なのですが、大分こき使われたり、我儘も酷いようで……」
[p]
[voice storage="data1/ボイス/v_min0367.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うう、私も七愛にはたくさん助けてもらってるねえ。いつもありがとう。みんなに七愛のこと自慢したいよ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_nan0063.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「いえそんな……七愛はお嬢様の付き人で幸せ者です……ずっと、ずっとお側に……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_17.png"]
[cm]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data1/ボイス/v_min0368.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「早くゆうちょにも紹介したいな！　ゆうちょと七愛も、会えばきっと仲良くなれると思うんだ！」
[p]
[voice storage="data1/ボイス/v_nan0064.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ちくしょぅ……ちくしょうっ！　ちくしょう、ちくしょぅ……ちくしょうっ！　大蔵っ……大蔵ぁぁあ！」
[p]
[font size="3:3"]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_08.png"]
湊が期待してくれてるのに申し訳ないけど、大蔵遊星として名波さんと仲良くできる自信は……ないなあ。いやもちろん努力はするけども！
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_min0369.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょが七愛に『湊と一緒にいるということは、俺とも一緒だってことですよね。だって湊は一生俺の側におきますから』なんて言ったらどーしよー！　ん？　ゆうちょなら俺じゃなくて僕？　うん僕かも！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_08.png"]
[voice storage="data1/ボイス/v_min0370.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「『僕の嫁の湊とこれからも仲良くしてあげてください』なんて照れるー！　言うかなあ！　ゆうちょもこんなこと言ってくれるかなあ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_14.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_09.png"]
[voice storage="data1/ボイス/v_nan0065.ogg"]
[font color="#99ccff"]名波七愛[/font][r]「ぐおおおおっ！　おおっ、おおおおおぉぉ……ごおおッ……私の心を苦しみを……奴に味わわせるにはどうすればッ……！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_09.png"]
辛いなあ、この三角関係……。
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_05.png"]
[voice storage="data1/ボイス/v_min0371.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、でもどうしよう。もしかしてゆうちょがギャル系の子好きだったりしたら？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[voice storage="data11/ボイス/v_asa0531.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは無いと思います」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_min0372.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お、朝日ってば断言したよ？　なんでそこまでわかるの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_07.png"]
[voice storage="data11/ボイス/v_asa0532.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ。ええとあの、それは……春休み前までに、何度かお会いしていたので……」
[p]
[faceimg file="朝日/ASA_F_0_0_05"]
[voice storage="data1/ボイス/v_min0373.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えっ、ゆうちょと！？　じゃあ女の子の好みとか聞いたことある？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
目をキラキラさせながら尋ねられた。隣の名波さんからはギラギラした目で睨まれた。「おまえわかってんだろうな？」と目は口ほどにものを言っていた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_05.png"]
特にタイプなんて考えたこともない僕は、名波さんの迫力に負けて事実を捏造することにした。ええと、湊と逆のタイプを教えればいいのかな……。
[p]
[voice storage="data11/ボイス/v_asa0533.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっと……大人しめな方とか、物静かな方とか……好みだった気がします」
[p]
[faceimg file="朝日/ASA_F_0_0_02"]
名波さん大満足。初めて僕に好感を持ってもらえた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_00.png"]
[voice storage="data1/ボイス/v_min0374.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そっかー。じゃあ髪切っちゃおうかな。瑞穂みたいにまっすぐで綺麗な髪ならいいけど、私ちょっと癖あるし。それならショートの方が清楚な感じするなって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_06.png"]
名波さん大慌て。口パクで「髪を切っちゃうのはやめさせて」と訴えてきた。
[p]
[voice storage="data11/ボイス/v_asa0534.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ポ、ポニテは好き……だった気がします。ていうかあの、元気な女の子も大好きでした。今のままの湊様で問題ないです」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_min0375.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほんとにぃ～？　気休めじゃなくて？　なんか私に気を使って、後出しで言った感じだよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_09.png"]
[voice storage="data11/ボイス/v_asa0535.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「マジです、天地神明に誓ってもいいです。本人と会った時に湊様に確かめていただき、私の言葉が嘘だった場合は、琵琶湖を泳いで横断します」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_min0376.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「マジで？　うん、そこまで朝日が言うなら信じる。たは、嬉しいな。ゆうちょに会うまでこの髪型でいよっと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_04.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_07.png"]
とうとう名波さんが、僕に向けて笑顔で親指を立ててきた。どうやらスーパーファインプレーだったらしい。
[p]
[playse storage="data5/効果音/se108.ogg" channel="1"]
あとは大蔵遊星の姿で湊と会ったときに、いま言ったことを忘れないようしなくちゃ。
[p]
[voice storage="data1/ボイス/v_min0377.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ねえねえ他には？　他にはゆうちょ情報ない？　好きなブランドとか、好きな色とか。好きな芸能人のタイプでもいいよ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
[stopse channel="1"]
うーん、好きなブランドを教えるのは簡単だけど、大蔵遊星の話題は名波さんの機嫌を悪くさせるだけの気がする。彼女は無表情を保ってるけど、僕の話題なんて聞きたくないだろうし。よし、論点をすり替えてごまかしてしまおう。
[p]
[voice storage="data11/ボイス/v_asa0536.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「遊星様の好みはある程度知っていますが、その内容に湊様が影響を受けすぎるのはいかがなものでしょう」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data11/ボイス/v_asa0537.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊様は今のままで充分に魅力的だと思います。相手の好みを気にし過ぎるよりも、ありのままのご自分を見ていただいた方がよいのではないでしょうか」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_min0378.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うんそうかもね。でもだけど、ゆうちょからかわいいって言ってもらうために、今の私の全力を注ぎたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_00.png"]
湊は本当に一途だ……。
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_08.png"]
[voice storage="data1/ボイス/v_min0379.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「少しくらいわざとらしくてもいいよ。だって再会一発目の印象で、ゆうちょの気持ちが決まっちゃうかもしれないでしょ？　だから次に会う瞬間は大切にするんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_04.png"]
[voice storage="data1/ボイス/v_min0380.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「てかさ、自他共に認める恋愛脳だよね。恋は人を馬鹿にするね。あー、やばいやばい、恥ずかしいこと言いそうになってきた」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
ここまでにするねと言下に含んではいるものの、湊自身はまだ話したりなそうにしてる。そうなると、湊に優しい名波さんは茨の道を歩まざるをえなかった。
[p]
[voice storage="data1/ボイス/v_nan0066.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「お嬢様が言いたいのでしたら、七愛はあえて聞きます……どうぞ我慢せず、湊お嬢様の気持ちを聞かせてください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_06.png"]
[voice storage="data1/ボイス/v_min0381.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあ言っちゃう。ゆうちょ大好き。超抱きしめられたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_09.png"]
うわぁー……。
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_08.png"]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0382.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「もう大好き。ゆうちょのこと考えてると毎日楽しい」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
これは僕が聞くべきじゃなかった。乙女の領域を侵害してごめんなさい。
[p]
[voice storage="data1/ボイス/v_nan0067.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「なぜ小倉さんが……照れる？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_06.png"]
[voice storage="data11/ボイス/v_asa0538.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、あの……血縁関係にある方なので。身近な人の恋愛話は、聞いていると恥ずかしいものです」
[p]
[faceimg file="朝日/ASA_F_0_0_05"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_nan0068.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「キメエよ馬鹿。おまえは恥ずかしいだけかもしんないけど、こっちは不快で不愉快で理解不能なんだよ馬鹿阿呆タコカス死ね。ここが海外だったら、間違いなく拳銃ぶっぱなしてるわ」
[p]
[font size="2:10"]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_08.png"]
[voice storage="data1/ボイス/v_nan0069.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……でも小学校三年生から四年生への移り変わりの時期の湊お嬢様は、硬い種から芽が出てきたかのような、初々しくも鮮やかな輝きに溢れていて……その点で、恋がお嬢様を女性らしく育てたのは確かです……」
[p]
[font size="24:24"]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
[voice storage="data1/ボイス/v_nan0070.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ですがそろそろ、恋愛は一時の思いこみだと割りきって……将来の違う目標を作っても良いのではないでしょうか……七愛がお手伝いいたします」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min0383.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ありがと。でも恋愛にエネルギーの全てを費やせるのも、今だけだよね？　七愛にはもう少しだけ付きあってもらってもいい？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data1/ボイス/v_min0384.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私は特にやりたいこともないし、いま目標を持って動けてるのも、ゆうちょを好きな力がエネルギーになってるからだよ。毎日がモチベ高いんだ。お願い七愛、も少し私の頭悪い話を聞いてあげて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_04.png"]
[voice storage="data1/ボイス/v_nan0071.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「そんな風に見上げ目線で頼られてしまうと、七愛はお嬢様に逆らえません……うううぅ、悔しいけれどお助けします。ああでも……これほどに可愛いらしい湊お嬢様の処女が、大蔵遊星なんかに……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_06.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_17.png"]
[playse storage="data5/効果音/se814.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0385.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なななななあ――い！？　ははは恥ずかしっ、恥ずかしいこと言わない！　だって処女って……」
[p]
名波さんの言葉に湊が過剰に反応した。でも最初は勢いが良かったものの「処女」の辺りで周りに人がいることを思いだしたらしい。急速に音量が下がっていった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_13.png"]
[voice storage="data1/ボイス/v_min0386.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「恥ずかしぃょぅ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_16.png"]
湊は顔を真っ赤にして俯いてしまった。名波さんも歯ぎしりしながら俯いてる。僕も湊の顔を正面から見られずに俯いてる。周りから見たら、さぞかし変な学生に見えたと思う。
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_08.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0387.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_13.png"]
[voice storage="data1/ボイス/v_min0388.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、あの、朝日さ。朝日は、初めての時ってどんな感じか想像したことある？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_11.png"]
んぶっ。間をもたせるため口に含んだアイスティーを危うく噴きだすところだった。
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[voice storage="data1/ボイス/v_min0389.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「い、痛いって言うよね？　耐えられると思う？　いやその、好きな人が目の前に居れば、大抵のことは平気だと思うけどさ。想像するともう、全身熱くなっちゃって、痛みより恥ずかしさの方に耐えられるかなって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_15.png"]
ややややめて。名波さんの歯ぎしりが激しくなってきたし、何より僕もいま相当困ってる。
[p]
何これ。何だろうこれ。感謝とも感動とも違う、むず痒さ。それも湊相手に。
[p]
[voice storage="data1/ボイス/v_min0390.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「その日のための下着って、準備とかしてる？　わたし一応、いま持ってるやつの中ならこれかな？ってのは決めてあるんだけど。やや、やっぱり男の子には白だよね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_19.png"]
ななななにこれえ？　なんかもう顔上げられない。名波さんの歯ぎしりだけが清涼剤。もう耐えきれなくて、走ってここから逃げだしそう。
[p]
[voice storage="data1/ボイス/v_min0391.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ルナや瑞穂にはこの手の話できないし、ユーシェはお国柄が違うし、他の人は大人すぎるし、朝日と七愛しか話す人いないんだよ。相談乗ってよー」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_13.png"]
[voice storage="data1/ボイス/v_nan0072.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「いっそのこと七愛が湊お嬢様の初めてを奪いたい……下着は白です。白しかないです。お嬢様との初夜は神聖な儀式なので白です……うぐぐぐぐぐおのれ大蔵ぁ……！」
[p]
[font size="2:2"]
なんか色々間違ってるけど名波さんは湊の質問に答えた。これは僕も答えなくちゃいけない流れなのかな……でもそれは、男として間違ってる気がする。
[p]
[font size="24:24"]
ああもういっそのこと、誰かこの話を中断させてくれないかな！
[p]
[voice storage="data1/ボイス/v_y040003.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「つか教室出る時見た？　桜小路のやつ、先生の前座って一人で勉強始めてんの」
[p]
[stopbgm]
[voice storage="data1/ボイス/v_y050003.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「うっわ空気読めないよねあの子。もう挨拶の時から『私はあなたたちと違います』オーラ出しまくってたもんね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_02.png"]
レジに並ぶ列から聞こえてきた声が、僕たちのテーブルの空気を一瞬で凍らせた。
[p]
[voice storage="data1/ボイス/v_y040004.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「せっかく外へ出られる授業なら、フツー好きに遊ぶっしょ。なんか一人でがっつかれると、こっちがやりずらいっつか」
[p]
[playbgm storage="data1/音楽/bgm30.ogg"]
[voice storage="data1/ボイス/v_y050004.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「ね、足並み揃えないよね。まあ自分が金持ってるから、私が一番ですみたいに思ってスタンドプレーしてんだろうけど。そういう子って才能あるのかもしれないけど、人間としてレベル低いよね」
[p]
[voice storage="data1/ボイス/v_y040005.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「ま、馬鹿に触れて癇癪起こされても面倒だし、適当に相手するしかないよ。ほら言うじゃん？　ほんとに頭いいやつは、頭危ないやつに近寄らないみたいなの」
[p]
[voice storage="data1/ボイス/v_y050005.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「あはは！」
[p]
[voice storage="data1/ボイス/v_min0392.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うちのクラス……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_02.png"]
[voice storage="data1/ボイス/v_nan0073.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「龍造寺と円城寺のお嬢様です、湊お嬢様」
[p]
[image layer=2 page=fore storage="data3/立ち絵/名波七愛/nan_s_1_0_06.png"]
あらかじめ用意していたのか、彼女たちは私服に着替えていた。さっき見てきたお店に売っているような、いかにもギャルって系統の服だ。二人だけのところを見ると、レポートは完全にメイド任せみたいだ。
[p]
[voice storage="data1/ボイス/v_min0393.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んー……私たち制服着てるし、あの子たちが席に着いたら、同じ学校の生徒だって気付くよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data1/ボイス/v_min0394.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うん、そだ。そろそろ帰ろっか。ルナも教室で待ってるしね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0539.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。レポートの作成もありますし、学校へ戻りましょう」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
本当はトレイを下げたかったけど、お店の人に片付けてもらうことにした。三人で言葉少なに席を立つ。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se309.ogg" channel="1"]
もしかして、誰か話の邪魔をして欲しいと、僕がつまらないことを願ったせいかな。だとしたら、ごめんね湊。名波さんも。
[p]
[voice storage="data1/ボイス/v_y040006.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「てかさー」
[p]
[stopse channel="1"]
都会の雑踏の中、背後からの声はよく聞こえた。
[p]
[voice storage="data1/ボイス/v_y040007.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「実家の大きさで偉そうにしていいなら、桜小路と一緒にいるあの子。柳ヶ瀬？　あいつ一番底辺じゃん？　なにカネモの集団にへこへこしてんの？　見苦しいよねあいつ」
[p]
[voice storage="data1/ボイス/v_y050006.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「そうしないと実家が生き残れないんでしょ。いいじゃん、気にしない方がいいよ。下手につっついて、保護者面した桜小路が出てきても困んじゃん？」
[p]
[voice storage="data1/ボイス/v_y040008.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｄ[/font][r]「ほんと。あの子が桜小路のメイドやればいいのにね」
[p]
[voice storage="data1/ボイス/v_y050007.ogg"]
[cm]
[font color="#99ccff"]女生徒Ｅ[/font][r]「きゃはは！」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data1/ボイス/v_min0395.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「東京は人が多いよね。地元の商店街とは大違いだなあ」湊は終始、快活な笑顔を崩さなかった。最後に大きく聞こえてきた笑い声は、この幼なじみの耳に届かなかったんだろうか。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
悔しいとも寂しいとも違う感情に襲われた。ルナ様や湊、それに名波さんと早く屋敷へ戻って楽しい話がしたい。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
空に雲が出てきた。今まで上天気だったのに、少し肌寒くなったなと感じた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30a.png"]
[playse storage="data5/効果音/se745.ogg" channel="1"]
[cm]
[stopbgm]
[stopse channel="1"]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C04_03B.ks" target="*MAIN"]
