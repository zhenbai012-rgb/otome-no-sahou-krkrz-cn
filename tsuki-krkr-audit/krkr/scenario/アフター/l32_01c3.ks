; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"立てば王子様、座ればメイド\"|\"２月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/L33_01A.ks" target="*MAIN"]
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
[playbgm storage="data1/音楽/bgm41.ogg"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
とりあえず自分がしたかったように、ルナのベッドへ横たえてみた。その目の前に同じように身体を横にして寝転がる。ルナの顔が近くに見える。
[p]
[voice storage="data13/ボイス/v_lun31779.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう。上から覆いかぶさってくるような形を想像していたが、これだと対等っぽくていいな」
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data13/ボイス/v_asa31923.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そんなこと考えてないよ。ただ二人で寝転がりたいなと思っていたから」
[p]
[layopt layer=6 page=fore visible=false]
[voice storage="data13/ボイス/v_lun31780.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほほう」
[p]
[image layer=1 page=fore storage="data12/立ち絵/ルナ/lun_m_2_0_19.png"]
[voice storage="data13/ボイス/v_asa31924.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「このまままったりと話しつつ、見つめあっている内に自然と寝てしまうのもいいかもね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31781.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そういうのも憧れるな。だが私は良くても君が身体の交わりを我慢できないだろう？　全く仕方のない夫だな」
[p]
[image layer=1 page=fore storage="data12/立ち絵/ルナ/lun_m_2_0_19.png"]
今日のルナは積極的だね。喜ぶべきことなんだろうけど。
[p]
[voice storage="data13/ボイス/v_asa31925.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナの顔は見ていて綺麗で……神秘的な雰囲気すらあるね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31782.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、なんだ藪から棒に」
[p]
[image layer=1 page=fore storage="data12/立ち絵/ルナ/lun_m_2_0_19.png"]
[voice storage="data13/ボイス/v_asa31926.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「藪から棒でもないよ。雰囲気を作ろうと思って」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31783.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。邪魔してすまない、そういえば君は英国紳士だったな。歯の浮く言葉はお手のものか」
[p]
[image layer=1 page=fore storage="data12/立ち絵/ルナ/lun_m_2_0_19.png"]
[voice storage="data13/ボイス/v_asa31927.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それでも八千代さんの月の王子様はなかったと思うけどね。でもルナを月のお嬢様というのはアリかな」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31784.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「変わらないじゃないか」
[p]
[image layer=1 page=fore storage="data12/立ち絵/ルナ/lun_m_2_0_19.png"]
[voice storage="data13/ボイス/v_asa31928.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だってルナには月が似合うから。名前も月が絡んでるし、あとショーの前のエレベーターで、係員の子たちが『月の妖精みたい』って言ってた」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31785.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう。それは初耳だ。なるほど、気分は悪くないじゃないか」
[p]
[image layer=1 page=fore storage="data12/立ち絵/ルナ/lun_m_2_0_19.png"]
[voice storage="data13/ボイス/v_asa31929.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕も大変に気分がいいよ。そんなひととお付き合いしているんだから」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_lun31786.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「やめろ。気持ちが止まらなくなる」
[p]
[image layer=1 page=fore storage="data12/立ち絵/ルナ/lun_m_2_0_19.png"]
[voice storage="data13/ボイス/v_asa31930.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「この状態で止める必要がある気持ちなんてあるの？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[cm]
[facehide]
[qlie tag="savefilter" arg="1"]
[image layer=0 page=back storage="data12/画像/ev_after/lun32b.png"]
[playbgm storage="data1/音楽/bgm42.ogg" vol="100"]
その言葉に自分が止まらなくなり、唇を重ねてしまった。ルナも自然に受けいれてくれた。自分のしたかった通りにできるのは、とても嬉しいことだ。それもこんな素敵なひとと唇を重ねあわせてる。
[p]
[voice storage="data13/ボイス/v_lun31787.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……」
[p]
[voice storage="data13/ボイス/v_asa31931.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「んっ」よく考えたらすごいことだなあ。あの日、桜屋敷で出会った時は、この人とこんな風に結ばれるとは思ってなかった。凛々しくて堂々とした僕のご主人様。それが男性として接した時には恋人になるなんて。今でも少し信じがたい。本当、運命のようなものがあるなら感謝したい。こんな素敵な人を恋人にもってしまった以上、これから先、このひと以外を愛することなどできないのだろうなと思う。
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun32a.png"]
[voice storage="data13/ボイス/v_lun31788.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふ……」一度唇を話した。切なげな声が漏れ、目の前のひとは少し意地悪さが加わった微笑みで僕を見つめる。
[p]
[voice storage="data13/ボイス/v_lun31789.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それだけか？」
[p]
[voice storage="data13/ボイス/v_asa31932.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ううん。ちょっとはしたないこともしようと思ってた」
[p]
[voice storage="data13/ボイス/v_lun31790.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いいじゃないか。今なら受けいれる。さあ来い」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/lun32b.png"]
これも先ほどしたいと思ったことだ。もう一度唇を重ね、その上下の隙間から舌を差しこむ。
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun32c.png"]
[voice storage="data13/ボイス/v_lun31791.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「んっ……」
[p]
[voice storage="data13/ボイス/v_asa31933.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ちゅ……ちゅっ、んちゅ、ちゅっ……ちゅっ……」
[p]
[voice storage="data13/ボイス/v_lun31792.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んむ……れろっ、はぁ……れろ、れろっ、んむ……んむむ……」
[p]
[voice storage="data13/ボイス/v_lun31793.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んちゅっ……ふ、はッ……は、ちゅっ……んむ、れろぉ……はっ、れろっ……」口の中がくすぐったいのか、舌で弄る度にルナの身体は小さく震えた。そういえば彼女は、感じやすい体質だった。
[p]
[voice storage="data13/ボイス/v_lun31794.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はっ……んっ、ちゅ……うっ、んんっ……！　んっ、ちゅっ……はっ、はあっ……んちゅっ」
[p]
[voice storage="data13/ボイス/v_lun31795.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちゅ……れろっ、んむ……ちゅっ、ふふっ……んっ！　れろぉ……はッ、はあっ、んむっ……ちゅっ」
[p]
[voice storage="data13/ボイス/v_lun31796.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちゅう、ちゅっ……れろ、れろぉ……れろっ、ちゅっ、はッ、はあっ、んちゅう……ちゅっ」楽しい。こうして舌を絡みあわせているのも、なんだかルナと遊んでいるような気持ちになる。それも、まだ子どもの男女でも、ギリギリ起こり得る範囲の遊びだったためだ。好きな男子と戯れに唇を重ねあわせ、その延長で舌を軽く伸ばしてみれば、相手もそれに乗ってきれくれたような。その結果、行為の内容も知らないままに求め合う遊びに興じてしまったかのような、そんな背徳感はあるものの、それでも遊びだと言いはることができる。だけどここから先は……はっきりとした「行為」だ。
[p]
[voice storage="data13/ボイス/v_asa31934.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ……服を脱がせるね」
[p]
[voice storage="data13/ボイス/v_lun31797.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……私の夫が積極的な姿勢だ。とても気分がいい」
[p]
[voice storage="data13/ボイス/v_asa31935.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「気分がいいんだ。拒否されなくて良かった」
[p]
[voice storage="data13/ボイス/v_lun31798.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が求める場合が多いからな。たまには我慢できずに荒ぶる君を見てみたい」ごめんなさい、あまり荒ぶってません。というより、今この時も、ルナを喜ばせるにはどうすればいいだろうと考える僕は、彼女の期待に添えていないのかな。
[p]
[playse storage="data5/効果音/se132.ogg" channel="1"]
はっ！　今の内から、最後までできるようにイメージ作りをしておかなくちゃ。また以前のようなことになれば、ルナの身体に魅力がないかのように思われて、恥をかかせることになってしまう。
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun32d.png"]
[voice storage="data13/ボイス/v_lun31799.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「はっ……ふふ、君にこうして肌を見せるのも何度目だろうな。恥じらいは忘れたくないものだが」
[p]
[stopse channel="1"]
[voice storage="data13/ボイス/v_asa31936.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「綺麗だと思う……本当に、僕はルナのその体が大好きなんだ。とても綺麗で、神聖だと思えるほどだから」僕は事実にかこつけて、今の内から予防線を張っておいた。
[p]
[voice storage="data13/ボイス/v_lun31800.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「光栄じゃないか……それほど私の体に興奮を覚えるとはな。それが普段、性的な部分をあまり見せない君だから尚さらだ」神聖だって言ってるのに。
[p]
[voice storage="data13/ボイス/v_lun31801.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こういっては何だが、君と体を重ねてから、我ながら女性らしい身体つきになったのではないかと、昨日も脱衣所で思ったんだ」
[p]
[voice storage="data13/ボイス/v_lun31802.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうだろう、男子としての君の期待に応えられているだろうか」
[p]
[voice storage="data13/ボイス/v_asa31937.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。とても魅力的だと思います、お美しいルナ様」
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun32e.png"]
[playse storage="data5/効果音/se132.ogg" channel="1"]
はっ！　いけない、ついうっかり女子として答えてしまった！
[p]
[voice storage="data13/ボイス/v_lun31803.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は。ジョークとしては笑えないな。英国紳士は時と場面を選ぶものだと思っていたが？」
[p]
[voice storage="data13/ボイス/v_asa31938.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナの体は魅力的だよ。それは間違ってないんだ」
[p]
[voice storage="data13/ボイス/v_lun31804.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まさか君も、たかだか胸の膨らみの大小で人間を決めつけるんじゃないだろうな。そんな低俗な夫に従うつもりはないぞ？」
[p]
[stopse channel="1"]
[voice storage="data13/ボイス/v_asa31939.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だけど胸は小さい方がいいよ。モデルに胸の大きな人なんていないよね。服のラインがとても綺麗に見えるからだよ」
[p]
[voice storage="data13/ボイス/v_lun31805.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「真顔で言うな。むしろそのレベルなら、もう少し女性の身体に興味を持てと言うべきだった。少しでも大きい方がいいのだろうかと、気にした私が馬鹿だった」
[p]
[voice storage="data13/ボイス/v_asa31940.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「というよりも、ルナはどうしてそんなこと気にするの？　大きいと何かいいことあるの？」
[p]
[voice storage="data13/ボイス/v_lun31806.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君はもう、全世界の豊胸手術を受けた人間に謝れ。私はこの身体の都合で手術はしないが、その気持ちは察するに余りある」
[p]
[voice storage="data13/ボイス/v_asa31941.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「さっぱりわからない。ルナは今のままで素敵なのに。世間的に大きい方が良いみたいな風潮がなくもないことは理解してるけど」
[p]
[voice storage="data13/ボイス/v_lun31807.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「成長期を過ぎてから、丸シュールがやたら身長だのバストだのウエストだの数値の話をしたがり始めたからな。他のことでは何一つ劣ることなどないだけに、あの女がはしゃいでるだけで非常に腹立たしい」さすがルナ、大人気ないね。
[p]
[voice storage="data13/ボイス/v_lun31808.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私がうっかり自分の数字を口にしたら、電話口の向こうで頭を壁にぶつけるほどはしゃいでいたからな。頭に来たから、彼女の覚えた『喋る』という動詞を『しゃぶる』に矯正したやった」
[p]
[voice storage="data13/ボイス/v_lun31809.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それ以来、この手の話はしないことにした。私の気持ちがわかるだろうか」
[p]
[voice storage="data13/ボイス/v_asa31942.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ふうん。僕はいま以上、身体的な特徴に対して、特別ななにかの感情を抱くことはないと思うよ」
[p]
[voice storage="data13/ボイス/v_lun31810.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。まあそれならいいんだ。では当然、君は今から何の不自由もなく私と繋がることができるはずだな？」きたっ！
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
ちなみに現状、ルナの望む身体の状態には全くなっていない。というよりも、こんな会話をした後で、興奮していろという話がそもそも無茶だ。
[p]
[voice storage="data13/ボイス/v_lun31811.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君になら身体を許そう。さ、この私の誇りに懸けて、何の問題もなく愛していただけるのだろうな、夫？」しかもちょっぴり僕の心を読まれている。まあ外見上でわかるのかもしれないけど、それにしても「ほんの少しも興奮していません」とは言い辛い状況だ。なんとかその前に自分の身体を反応させたい……そのためだと思い、ルナの服を大胆に剥いてみた。
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun33a.png"]
[voice storage="data13/ボイス/v_lun31812.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほ、ほう……これは、中々に大胆じゃないか。なるほど、君もなんだかんだ言いつつ、やはりこういうセクシーな格好を望むわけだな」さあ頑張ろう。さあここから興奮するぞ。それもルナは僕の心を読む天才だ。今は羞恥の方が勝ってるからそっちに気を取られているみたいだけど、落ちついてしまう前に勝負を決めたい。
[p]
[voice storage="data13/ボイス/v_lun31813.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はっきり言って相当恥ずかしい格好だと思うし、この身体の全てを晒している。君だから許しているんだと理解してもらいたい」
[p]
[voice storage="data13/ボイス/v_asa31943.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「もちろん。光栄だよ」
[p]
[voice storage="data13/ボイス/v_lun31814.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そしていつか朝日にも同じ格好をしてもらいたい」
[p]
[voice storage="data13/ボイス/v_asa31944.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それは朝日の時に聞いて」というよりも、いまそんなことを言われると、せっかくの気持ちが薄れていくからやめて。
[p]
[voice storage="data13/ボイス/v_asa31945.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ところでルナ、あれから僕も研究したんだ」
[p]
[voice storage="data13/ボイス/v_lun31815.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「研究？」
[p]
[voice storage="data13/ボイス/v_asa31946.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。ルナに喜んでもらうため、どうすればいいのか、何をすればいいのか勉強したんだ」
[p]
[voice storage="data13/ボイス/v_asa31947.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「力尽くってのも嫌だから、本当にこれはやだと思ったら言ってね。だけどできればルナを喜ばせるために尽くしたい」
[p]
[voice storage="data13/ボイス/v_lun31816.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私を喜ばせるために、とは？」
[p]
[voice storage="data13/ボイス/v_asa31948.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「舌で」ルナの大切な場所へ顔を近付けた。頭を押さえつけられるようなことはなかった。
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun33b.png"]
[voice storage="data13/ボイス/v_asa31949.ogg"]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナの感じやすい場所を愛撫する」
[p]
[voice storage="data13/ボイス/v_lun31817.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ひうっ」舌を這わせると、ルナは早速甘い息を漏らした。そういえば感じやすい体質だった。だけどここで止めるわけにはいかないから、舌を差しこむようにしてルナの中へ侵入していった。
[p]
[voice storage="data13/ボイス/v_lun31818.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ひゃうっ！？　やっ、はっ、ぬ、ぬめっとした……なんか、いま、ぬめっとした……」何か言われているけど返事はできない。そのまま愛撫を続行した。
[p]
[voice storage="data13/ボイス/v_lun31819.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はっ、ふあっ、あっ、やっ……ま、まま、待て、待て待て、こういうのは何事も順番があるだろ……ひうっ！」あのルナのわかりやすい弱点の一つ。それでも彼女の一番苦手な、全身を撫でまわすことをしないだけでも優しいと思って欲しい。
[p]
[voice storage="data13/ボイス/v_lun31820.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はッ、ああぅ、んっ……！　ううっ、はッ、やあっ……に、苦手だっ……」
[p]
[voice storage="data13/ボイス/v_lun31821.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あああッ！　あっ、はっ……ふッ、こういう、未知の感覚は、苦手だ……んっ、くっ……あっ、やっ……！」
[p]
[voice storage="data13/ボイス/v_lun31822.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ひっ、ううッ、うっ……あ、やっ……！　んッ！　なん、でッ……私がこんな声……うう、無理ぃ……」ぶるりとルナが大きく震えた。恥ずかしいのか、本当に耐えられないのか、普段の彼女の強さはない。僕の手がしっかり押さえて、逃げ場がないというのもあるだろうけど……甘い息を漏らして悶えている。
[p]
[voice storage="data13/ボイス/v_lun31823.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あっ、ふあっ、あっ……やっ！　くぅ……ひっ！　ああッ、あっ、耐えられ……んっ！　はあっ、ふっ……」
[p]
[voice storage="data13/ボイス/v_lun31824.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はッ、はあっ……ひゃんっ！　あっ、はっ……ひっ、くっ……あ、ああッ、あっ……うう、やっ……こ、こんなのは……うう、こんなことをされるつもりは……」
[p]
[voice storage="data13/ボイス/v_lun31825.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そっ、それに……未来の夫に、そんなことまでさせて、いいのかと思っている自分もいる……」今は喋れない。だからそこにあった手を握って答えとした。僕は全然構わないんだ。元々がメイドで良かったと思う。こういった奉仕の心は充分に根付いてる。舌を動かして、動かして、くだびれるくらいになるまで舐めつづけよう。
[p]
[voice storage="data13/ボイス/v_lun31826.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まっ、待て待て待て、まさか君、こんな時にメイド心を発揮して……んっ！　この行為にまで、君のあの愚直な奉仕の心で尽くすつもりじゃないだろうな！？」
[p]
[voice storage="data13/ボイス/v_lun31827.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「やっ、ままま待っ……あんな、丁寧で、几帳面で、一切の妥協がなくて、ひたすら一途な朝日の心でこんなことされたら……ひああっ！」
[p]
[voice storage="data13/ボイス/v_lun31828.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ま、待て、話せばわかっ……ひぁんっ！　本当にやだって言ったらやめてくれるって言ったじゃないかっ……ふあぁ、ひあっ！　やっ、やだ、だめだだめだだめだ……ひああああっ！」
[p]
[voice storage="data13/ボイス/v_lun31829.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、ああーっ！　朝日たすけっ……やああああーっ！」残念だけど朝日はここにはいないよ。彼女は星になったんだ。それから彼女の体内と入り口を丹念に舐め、その反応の強い箇所へ刺激を与え続け、その尽くすための身体が何度も震える中、３０分以上は奉仕を続けた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/lun33c.png"]
[voice storage="data13/ボイス/v_lun31830.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「も……わかった……君が私を大切に想う気持ちは痛いほど伝わった……」
[p]
[voice storage="data13/ボイス/v_lun31831.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから、舌でするのは……一旦やめよう……も、もう……身体が動かな……」やりすぎた。ルナはぐったりとしていた。彼女を愛する気持ちが強くなりすぎて、ついつい奉仕に没頭してしまった。
[p]
[voice storage="data13/ボイス/v_asa31950.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ……ごめんね、愛しい気持ちが溢れすぎちゃって」だけど奉仕の心でルナに尽くしていたら、徐々に自分の気持ちが昂ってきた。愛する人のために尽くせてるという実感が、胸に愛情と興奮をもたらしてくれた。僕の行為で、こんなに息絶え絶えになってくれたルナを見ていると、愛しくこの心が締めつけられる。
[p]
[voice storage="data13/ボイス/v_lun31832.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君……愛情が暴走すると病んでしまう気質があるから、気を付けるように……」
[p]
[voice storage="data13/ボイス/v_asa31951.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そんな時は『デザイン画を描きたい』と言えば、ぴたりと止まると思う」
[p]
[voice storage="data13/ボイス/v_lun31833.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なるほど、そんな手が……」
[p]
[voice storage="data13/ボイス/v_asa31952.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それと今ならひとつに繋がれると思う。ちょっとしんどいかもしれないけど付きあってもらってもいいかな」
[p]
[voice storage="data13/ボイス/v_lun31834.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ……むしろその方がいい、私も君の顔を見て楽しめるからな……ここまでは、私が一方的に奉仕されるだけで、物足りない感は否めなかった……」
[p]
[voice storage="data13/ボイス/v_lun31835.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「やはり私は、君が感じて戸惑っている姿を見ていなければ、満足できないんだ……さ、その顔をよく見せてほしい……」
[p]
[voice storage="data13/ボイス/v_asa31953.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ありがとう、そんなに僕のことを愛してくれて」ズボンを下ろすと、自分の身体の準備はできていた。少し恥ずかしいけど、やっぱり僕はルナのことが好きなんだ。
[p]
[voice storage="data13/ボイス/v_lun31836.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君、いま、絶対なにか間違ったこと考えてるだろう……これは愛情とは、少し違うベクトルの行為だからな……？」
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun33d.png"]
[voice storage="data13/ボイス/v_lun31837.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「んッ……！」３０分尽くし続けたルナの身体は、受けいれ体勢が出来ていた。彼女の入り口へ当てて押しこむと、その体内へ僕の身体の一部がずるりと埋没していった。
[p]
[voice storage="data13/ボイス/v_lun31838.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んっ、ふあっ……くっ、あれだけされた後では……こんなっ……！」ルナが僕の体へしがみついてきた。こんな行為に夢中になる自分を見せるような人ではないのに。
[p]
[voice storage="data13/ボイス/v_lun31839.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああっ、はッ、あああっ……やっ、んっ、くふッ……んっ！　んんッ、はっ、ああああっ！」
[p]
[voice storage="data13/ボイス/v_lun31840.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あっ、やっ！　んんっ、はっ、ああっ、うううっ……んくッ、んっ！　はッ、はああ……」
[p]
[voice storage="data13/ボイス/v_lun31841.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うくっ、くッ……くうっ……うう、旦那め……気持ちいい、じゃないかっ……！」
[p]
[voice storage="data13/ボイス/v_asa31954.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「本当っ……？　すごく嬉しいっ……」
[p]
[voice storage="data13/ボイス/v_lun31842.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んっ、ふッ、はっ……んんっ！　はっ、あっ……ううっ、んっ、ああぅ……ふあっ……」
[p]
[voice storage="data13/ボイス/v_lun31843.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はあっ！　あっ、やっ、くぅ……んっ！　は、ははッ……う、ううっ……こんな……こんなことを毎日していたら……」
[p]
[voice storage="data13/ボイス/v_asa31955.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「えっ……？」
[p]
[voice storage="data13/ボイス/v_lun31844.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君と二人で暮らし始めたら……しばらくの間は、毎日、こんなことをしてしまう……のかな……」
[p]
[voice storage="data13/ボイス/v_lun31845.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そういうのも君とならいいかもしれない……しばらくは恋愛にうつつを抜かすのも……それはそれで楽しそうだ……ははっ」
[p]
[voice storage="data13/ボイス/v_lun31846.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何よりも、純粋な君が私に没頭するところが見たい……ふふっ、今もいい顔をしてる……んっ」
[p]
[voice storage="data13/ボイス/v_asa31956.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「もう……僕の顔なんて見なくていいのに……ふッ、はっ……でもルナが僕の顔が見えるってことは、その逆も当然ってことだよ……？」
[p]
[voice storage="data13/ボイス/v_lun31847.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もう諦めた……君の達する瞬間の表情が見られれば、それでいい……ふふっ……」
[p]
[voice storage="data13/ボイス/v_asa31957.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それは……謝っても許してくれないよね……」とても恥ずかしい。だけどもうすぐその顔を見られることになる。今にでも達してしまいそうなんだ。ルナの身体の中はとてもきつい。奉仕していたと思ったら、今では締めつけられて、自分の快感のタイミングすら支配されてるみたいだ。
[p]
[voice storage="data13/ボイス/v_lun31848.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はッ……はっ、んっ、はあっ……うっ、ああっ……んッ！　くっ、はあっ……」
[p]
[voice storage="data13/ボイス/v_lun31849.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うううっ、くっ……んっ！　んくっ！　はッ、ああっ……あっ！　あああっ、ふあっ……」
[p]
[voice storage="data13/ボイス/v_lun31850.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はあっ、はッ、あああっ……んっ！　くっ、はっ……ううっ、もっ……ああっ、はッ、ああああっ……！」
[p]
[voice storage="data13/ボイス/v_asa31958.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はっ、はあっ……んっ、くっ……ルナ……はっ、ああっ、僕、もうっ……」
[p]
[voice storage="data13/ボイス/v_lun31851.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んっ、くっ……ははっ、いいぞ……その切なそうな顔が溜まらなく愛しい……もっと私との行為で必死になってほしい……んっ、んんっ、はっ……」ちらりと横目で僕の顔を覗いている。ルナはこの顔を愛してくれているみたいだ。果てる僕の顔がルナの望みだと知り、自分が迸る瞬間に向けて、最後の往復を開始した。体液の混ざりあう音がここまで聞こえる。
[p]
[voice storage="data13/ボイス/v_asa31959.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はっ、ああっ、はッ……あっ、んっ……くうっ、んっ、ふっ……はッ……」
[p]
[voice storage="data13/ボイス/v_lun31852.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はあっ、はっ……はあっ、あっ、ふっ……はあっ、あっ、んんんっ……いッ……んっ、んんっ！」
[p]
[voice storage="data13/ボイス/v_lun31853.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んんんッ……はっ、はあっ……！　んっ！　はっ、もっと……いいって……はッ、あああっ、あっ、んっ、くうっ……！」
[p]
[voice storage="data13/ボイス/v_lun31854.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あうっ……！　くっ、も、ちょっとで……はっ、ああっ、んっ……その顔……こっちに向け……んっ！　はっ、あああっ、あっ！　はあっ……！」本当はキスをして隠したかったけど、どうしても彼女が望むならと、抱きあっていた身体を離して、ルナの頭の両脇に腕を立て、その正面へ自分の顔を据えた。
[p]
[voice storage="data13/ボイス/v_asa31960.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はっ、はあっ……ふっ、はッ……ルナ……あっ、はあっ……んっ」
[p]
[voice storage="data13/ボイス/v_lun31855.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふあっ、くっ……ううっ、んっ、はッ……んっ！　くっ……んんっ！　はッ、はあっ……！」
[p]
[voice storage="data13/ボイス/v_lun31856.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はッ、んっ……ああっ！　あっ、んっ、ああっ……！　うあっ、くっ、はあっ、んんんっ……んっ！　ひうっ！」
[p]
[voice storage="data13/ボイス/v_lun31857.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はあっ、はっ、あああっ……あっ！　ああっ、はッ……ああっ、君の……一番愛しい顔を……！」
[p]
[voice storage="data13/ボイス/v_asa31961.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はっ、ああっ、ルナっ……ごめん、出るねっ……！」抱きつきたい衝動をこらえ、彼女の一番奥から今にも爆発しそうな自分のものを引きぬいた。
[p]
[fx kind="effect" motion="フラッシュ点滅"]
[voice storage="data13/ボイス/v_lun31858.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あっ、この流れで抜くやつがいるか――あっ、あああっ、あっ、やっ、ああっ……！　ああああああっ！」
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/lun33e.png"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data13/ボイス/v_lun31859.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「あッ！　あああああっ！　あっ……あああああぁぁぁ――っ！」
[p]
[voice storage="data13/ボイス/v_asa31962.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「んッ、くうっ……！　んっ、はあっ、あっ……はあっ、ふうううぅっ……」その白い肌よりも遥かに汚れた欲望を彼女の身体へふりかけ、僕はぶるりと身体を大きく震わせた。
[p]
[voice storage="data13/ボイス/v_lun31860.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あっ……ああっ……君が我慢できずに吐きだしてしまったものを自分の身体で受けとめたいと、以前言ったのに……」
[p]
[voice storage="data13/ボイス/v_asa31963.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……だけどお互いの将来のために、その時は結ばれてからにしようねって僕も言ったよね……？」
[p]
[voice storage="data13/ボイス/v_lun31861.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「し、しかも……」
[p]
[voice storage="data13/ボイス/v_asa31964.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ん？」
[p]
[voice storage="data13/ボイス/v_lun31862.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「下半身に気を取られてしまったから、果てて瞬間の最高の君の顔を見られなかったじゃないかっ……！　ふざけるな馬鹿っ……今ここでその顔を私に見せてもらいたいっ……！」
[p]
[voice storage="data13/ボイス/v_asa31965.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……明日は面接だし、また今度だね」
[p]
[voice storage="data13/ボイス/v_lun31863.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、そうか……ふふ、だが君という人が面接のことも忘れて、私の身体を望んでくれるとは……お互いに反省はしなければならないが、気分は悪くないな……」結局最後まで僕からこの行為を望んだことになっていた。やっぱり腑に落ちない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[fx kind="effect" file="none"]
[qlie tag="savefilter" arg="0"]
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[return]
[endif]
[image layer=0 page=back storage="data2/画像/bg/bg15a.png"]
[image layer=9 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
後日譚。りそなは兄の前で堂々とした態度で面接をやり抜き、彼曰く「強盗のような１点だ」と笑って与えられた加点を勝ち取り、四月から女子部の一年生としてフィリア学院へ通うことになった。僕も無事合格し「もし万が一のことがあれば、私のせいだろうか」と珍しく不安がっていたルナを安心させることもできた。めでたしめでたし。
[p]
[cm]
[layopt layer=9 page=fore visible=false]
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
[jump storage="scenario/アフター/L33_01A.ks" target="*MAIN"]
