; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"いなくならないという約束\"|\"９月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L09_02F.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
と、勢いで廊下へ飛びだしたものの、考えなしに走りまわっても、この広い学院内で見つかるはずがない。
[p]
[playbgm storage="data1/音楽/bgm50.ogg"]
冷静になって考えよう。ルナ様がどこにいるか。あの女性と話すために、どこへ行ったのか。まず、学院の外には出てないと思う。ルナ様は太陽光を嫌いだから。日傘も持っていかなかったし、相手が運転できたとしても、話の流れ次第では帰りがどうなるかわからないのに、車に乗るはずがない。範囲を狭めてこのビル内。階数が相当多いから、下から上まで探すとなるとかなりの手間だ。僕も行ったことのないフロアがほとんどだし。だけどそれはルナ様も同じのはず。彼女はその外見を知らない人間の前へ晒して、目立つことを好まない。普段から行動範囲はこのフロアに限られてる。二人きりで話すならサロンが理想的だけど、いま確かめられるドアは全て開いている。てことはここでもない……。
[p]
[cm]
[position layer=11 page=fore left=0 top=720]
[image layer=11 page=fore storage="data2/画像/bg/bg12a.png"]
そのとき、ふと目に入った窓の外の景色。こっちの廊下は混雑してるのに、ビルの間の高架連絡通路には人影がまるでない。そういえば向こうの棟ってあまり行かない。作りはこっちと同じだって聞いてるけど……。来年の一年生が使うと聞いたような？　まだ向こう側を使うだけの人数が学院に集まってないんだ。ということは文化祭でも使ってない……。
[p]
[cm]
[cm]
[layopt layer=11 page=fore visible=false]
[voice storage="data11/ボイス/v_asa2779.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「すみません、ちょっと通してください」
[p]
[layopt layer=7 page=fore visible=false]
何人かの男子に声を掛けられたけど、全て無視して廊下を突きすすんだ。ルナ様が向こう側にいるかもしれない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
連絡通路に着いてからは一気に人が少なくなった。教師もいないんだから構わない。全力で突っぱしった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
なるほど、作りが変わらないから勝手もわかる。教室、サロンの位置まで同じだ。しらみ潰しに探すつもりではあるけど、最初に向かったのは僕たちの教室。ゆっくり話すつもりがあるならサロンへ行く可能性もあるけど、相手は招かれざる客だ。ルナ様の性格を考えれば、立ったままで充分だと考えるんじゃないか。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg19f.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_02.png"]
[playse storage="data5/効果音/se307.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2780.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3651.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_07.png"]
果たして彼女はそこに居た。椅子と机のないがらんどうの教室の中、ぽつんと一人で窓の外を眺めていた。
[p]
[playbgm storage="data1/音楽/bgm01.ogg"]
[stopse channel="1"]
ルナ様はその場から動こうとしない。仕方なく、僕の方から彼女のいる窓際へ歩みよった。
[p]
[voice storage="data1/ボイス/v_lun3652.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「一人か？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2781.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……ルナ様を探していました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3653.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうして？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_08.png"]
[voice storage="data11/ボイス/v_asa2782.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「心配だったので」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3654.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代から連れていってくれと頼まれたとき、断ったのに」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_06.png"]
[voice storage="data11/ボイス/v_asa2783.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様の幼少時になにがあったのかを聞きました……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3655.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「みんなが勝手に話したのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_02.png"]
[voice storage="data11/ボイス/v_asa2784.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3656.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「謝らなくてもいい。朝日からねだったわけじゃないだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
ルナ様は普段の態度で接してくれる。手遅れだったんだろうか。もう誰も頼らずに生きていくと決めてしまったのかもしれない。その表情の奥を読みとろうとしても、僕の目には判別がつかない。ルナ様の瞳は澱みがなく、濁りもない。
[p]
[voice storage="data11/ボイス/v_asa2785.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、話の内容は……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3657.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「話すほどのことでもない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2786.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですが、やはり心配です。過去のお話を聞いたあとでは、なおさらです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3658.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「不快感が増すだけだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2787.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そのためにここへ来ました。ルナ様がどのような思いをしたか、知っておきたいんです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2788.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本当は、ルナ様と共にその場にいたかったんです。せめてお気持ちだけでも共にさせてください」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3659.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は真面目だな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_02.png"]
ルナ様はふいと目を逸らした。空しかない窓の外を見つめていた。あれ？　いや、見ているのは空ではなく……窓に写っている自分？
[p]
[voice storage="data1/ボイス/v_lun3660.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「金の無心だった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2789.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3661.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今は日銭にも事欠く生活らしい。その上、借金まであるとのことだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun3662.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もはやどの金融会社からも相手にされず、３００万を貸して欲しいと頼まれた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
開いた口が塞がらなかった。そのあとすぐに体が震えた。そんなことができるなんて、もはや最低の人間どころじゃない。悪魔だ。
[p]
[voice storage="data1/ボイス/v_lun3663.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうやら非合法の金融会社にも手を出したようだ。今日なら確実に用意できると話を付け、文化祭の日まで支払いを待たせていたらしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_06.png"]
[voice storage="data1/ボイス/v_lun3664.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「平日では、私に近付くことすらできないからな、この日を待っていたんだろう。私がこの学院の生徒だと、どこで聞いたのかは知らないが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
[voice storage="data11/ボイス/v_asa2790.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは、つまり……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3665.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「藁にも縋る思い、という類のものではないだろうな。私なら頼みこめば借りられるとタカをくくっていたんだろう。実際、土下座もされた。情にも訴えかけてきた。無論、断ったが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_03.png"]
[voice storage="data11/ボイス/v_asa2791.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「断ったのですか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3666.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まさか情に絆されて『はいどうぞ』と貸すだなんて思ったのか？　過去の話を聞いたんだろう？　情に絆されるどころか、積年の借りを返せて多少なりともすっきりした気分だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2792.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3667.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうやら彼女は、今の私を知らなかったようだな。昔とは違う。今ははっきりと断ることができる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2793.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「よく、頑張ったんですね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3668.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何がだ？　私は頑張ってない、普通のことをしただけだ。盗人に金を貸せと言われて渡す馬鹿がどこにいる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
[voice storage="data11/ボイス/v_asa2794.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「辛かったですよね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopbgm]
ルナ様は今でもお優しい方だ。昔の話を聞くに、相手にどれだけ苦渋を舐めさせられようと、哀れな面を見せられた上で頼まれれば、どうしても見捨てられない心を植えつけられてしまっている。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_07.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
ルナ様が企業や屋敷でひとを使うため、非情であろうとするには、どれだけその身が切りさかれるような思いをしてきたことだろう。その身体に鋼鉄の鎧をまとうため、ルナ様は自らの身体に釘を打って鉄片を固定した。一度でも甘い心を見せれば、それ以降は耐えられないんだ。だから駄目だと思えばすぐにでも人を切ったし、悪びれないのも、全て自分を守るためだ。そんな彼女が、どれだけ手酷い裏切りを受けているとしても、一度でも心を開いたひとを見捨てられるはずがない。それも一度は母親代わりとも言えるひとを相手に。それを知られた上で、ルナ様は、自分の一番弱い、特に思い出の深い部分を、何度も何度も突かれたんだと思う。相手はルナ様にそういう甘さを植えつけて育てた側だ。弱点なんていくらでも知っている。悪魔のような呼びかけで、甘さ、弱さを引きずりだそうとしたに違いない。それをルナ様はたった一人で、鞭で打たれるよりも辛い思いをして耐えきった。たとえ大げさな嘘でも、見捨てられれば殺されてしまうと相手が言えば、優しい僕の主人は、その嘘と同等の恐怖を味わい、今にも泣きたい気持ちで立っていたはずだ。
[p]
[voice storage="data11/ボイス/v_asa2795.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「相手を突きはなしたときのルナ様は、とても辛かったはずです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3669.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いくらなんでも私を過小評価し過ぎだ。それとも聖人のようだと過大評価しているのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
[voice storage="data11/ボイス/v_asa2796.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は、今まで何度もルナ様に助けられてきました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
思えば僕は、一番最初から助けられていた。
[p]
[cm]
[position layer=11 page=fore left=0 top=180]
[image layer=11 page=fore storage="data2/画像/bg/bg17a.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
入学式の日にどうしようもなく弱っている僕を見て、ルナ様は耐えきれずに、信頼を裏切られれば自分が傷付くのを覚悟してでも守ってくれていた。あのとき手を握ってくれたルナ様は、いつか裏切られるだろうという恐怖で、隣で震えている僕と同じほどに脅えていただろう。その心をほんの欠片も表へ出さずに。己を愚かだと罵りながら、それでも出会ってたった一ヵ月の僕を見過ごせなかった。
[p]
[cm]
[cm]
[position layer=11 page=fore left=0 top=360]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data11/ボイス/v_asa2797.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「入学式の日も、クワルツ賞のときもです。ルナ様の優しさはよく知っているつもりです」
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_08.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3670.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「主人としての務めだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2798.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「初めて作ったアクセサリーも、与えてくださいました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3671.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「欲しいと言われたから渡しただけだ。他意はない」
[p]
[voice storage="data11/ボイス/v_asa2799.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですがあの日、渡す前に一瞬だけ迷っていました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2800.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あのブレスレットは、ルナ様が裏切りを受けた象徴そのものです。そのアイテムを渡してしまうことで過去を繰りかえし、私をどこまでも信じてしまうことが、ルナ様は怖かったのだと思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2801.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その意味に気付いたとき、嬉しさのあまり涙が出るかと思いました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_08.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3672.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんのつもりだ。私を決めつけるな。不愉快だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data11/ボイス/v_asa2802.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は喜んでくれていたんです。あのときは、初めての作品を見抜いたことで感心してくれたんだと思っていました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2803.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも違います。ルナ様は、自分の部屋に私が踏みこんできたことを喜んでくれていたんです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2804.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私物を持ちだされ、荒らされて一人きりになった部屋で佇んでいたルナ様は、私が扉を開けて迎えにきたことを歓迎してくれたんです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3673.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「気持ちが悪い。浸るな、私の過去を自分好みの話に脚色するな。抽象的な表現をすれば私が感動するとでも思ったか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[voice storage="data1/ボイス/v_lun3674.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「事実はもっとシンプルだ。何故こんなものが欲しいのか不思議に思ったが、君が想像以上に喜んでくれたから可愛いやつだと思っただけだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data11/ボイス/v_asa2805.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は、ルナ様を裏切りません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3675.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだその陳腐な言葉は」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
[voice storage="data11/ボイス/v_asa2806.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「裏切りません。今までに二度も守っていただきました。そのときの言葉を今も忘れていません。『自分を捧げて私に尽くせ』と言われました」
[p]
[voice storage="data11/ボイス/v_asa2807.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「たった半年間ですが、ルナ様のために尽くしました。それは自分の夢のためでもありましたが、その才能にも、人柄にも、愛らしいお顔にも憧れました。このひとのためにと心から思いました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3676.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「違う。それは利己的な感情だ。私の才能が君の役に立つという損得勘定の計算だ」
[p]
[voice storage="data11/ボイス/v_asa2808.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様が本気でそう思っているなら、あのとき、浴室に二人きりで遊んだ日の笑顔はありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[voice storage="data11/ボイス/v_asa2809.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様の……一度きりの油断で生まれた微笑みは、これほどまでに愛らしいと思った表情はありませんでした」
[p]
[image layer=11 page=fore storage="data2/画像/ev/lun03b.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_lun3677.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんな、たった一日のことなんて、覚えてるわけがないだろう」
[p]
[layopt layer=11 page=fore visible=false]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data11/ボイス/v_asa2810.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいえ。ルナ様が忘れるはずがありません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3678.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私を決めつけるな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
ルナ様は目を逸らした。唇を小さく噛んで、戸惑うように睫毛を伏せる。
[p]
[voice storage="data1/ボイス/v_lun3679.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君と出逢ってから半年だ。その間のたった一日のことなど覚えてない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
その瞳が目蓋に覆われる寸前、その輝く朱色が僅かに澱んだ。
[p]
[voice storage="data1/ボイス/v_lun3680.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……そうだ覚えてない……ただ、君が余計なことをいうから、この半年間の出来事は色々と思いだした」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[voice storage="data11/ボイス/v_asa2811.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3681.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が尽くしてくれたのは確かだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
普段なら「そんなことはありません」と謙遜していただろう。だけど今は、主人の言葉を黙って受けとめた。
[p]
[voice storage="data1/ボイス/v_lun3682.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかった。その誠実さに報いるため、一つだけ本音を話そう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[stopbgm]
[voice storage="data11/ボイス/v_asa2812.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様の本音、ですか？」小さな頭がこくりと頷く。それまで動こうとしなかったルナ様は、ようやく自分から僕のもとへ歩みよってきてくれた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3683.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「昔の使用人と再会して、私は悔しかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_05.png"]
[playbgm storage="data1/音楽/bgm31.ogg"]
[voice storage="data1/ボイス/v_lun3684.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ずっと昔に終わったと思っていた過去だったのに、今でも侮られていた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3685.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あの日のことを教訓に、誰も頼らずに一人で生きてきたと思っていた私が、未だに縋れば逆らわずに甘い顔をすると思われていたことがとても悔しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_06.png"]
[voice storage="data11/ボイス/v_asa2813.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
鉄壁の甲冑を固定するため、彼女の体へ打ちこんだ釘の一つが抜ける。その穴から漏れた赤い血液には体温が通っていた。今こそ言葉を掛けるべきだ。ルナ様がようやく見せてくれた小さな心の隙。それを埋めるために僕はここへ来た。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg19f.png"]
[layopt layer=1 page=fore visible=false]
だけど頭に浮かぶのは、ルナ様が口にしたものと同じ、悔しいという感情だった。当然だ。ルナ様の苦労をまるで無視されたんだ。慈愛を封じこみ、尊大さを身につけ、鋭利な言葉で相手と共に自らを傷付けてきた彼女の数年間が冒涜されたんだ。悔しい。ルナ様と同じほどに悔しい。だけどいま必要なのは、負の感情を込めた言葉じゃない。かといって、彼女の悔しさを慰撫するための言葉でもない。もっと前向きな未来を語るべき言葉であるはずなのに。それなのに、僕は悔しさを消すことができない。これほど自分の心の未熟さを恨んだこともなかった。彼女の、彼女のための、彼女の心に触れるための言葉を……。
[p]
[voice storage="data1/ボイス/v_lun3686.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3687.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これで……わかったな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_2_01.png"]
[cm]
[cm]
[layopt layer=0 page=back visible=false]
[voice storage="data11/ボイス/v_asa2814.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「え？」必要な言葉は思いつかなかった。僕は悔しさを消せなかった。それより前に心を落ちつけたルナ様は、もう穏やかな口調に戻っていた。
[p]
[voice storage="data1/ボイス/v_lun3688.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私はこんな思いをしたくない。そのために、誰かを心から信頼することは二度とない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_2_05.png"]
[voice storage="data1/ボイス/v_lun3689.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しばらく忘れかけていたが、私はそうすることを決めたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_01.png"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=11 page=fore storage="data2/画像/ev/lun01a.png"]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
嫌だ。
[p]
[layopt layer=11 page=fore visible=false]
[playse storage="data5/効果音/se134.ogg" channel="1"]
そんなのは嫌だ。まるで無関係な他人への悔しさのせいで、僕とルナ様の半年間が否定されるなんて嫌だ。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=11 page=fore storage="data2/画像/ev/lun03b.png"]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[stopse channel="1"]
僕とルナ様の関係は、お互いだけのものであるべきだ。僕がいま秘めている彼女への想いは、自分の中で何よりも優先されるべきものなんだ。ぶつけたい。この心の奥にある熱さの、ありのままを目の前のひとに知ってほしい。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=11 page=fore storage="data2/画像/ev/lun05a.png"]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
もっと熱さを。滾るように火を求める。もっと熱さを。この想いを。
[p]
[layopt layer=11 page=fore visible=false]
たとえルナ様に否定されても、僕はどこまでも追いかける。拒否されるのは怖くない。いま恐れるべきことは彼女を見失うことだ。
[p]
[voice storage="data1/ボイス/v_lun3690.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代だってユーシェだって、彼女たちのあの掛け値のない優しさを心のどこかで穿って見ている。私はそういう程度の低い人間だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_06.png"]
[voice storage="data11/ボイス/v_asa2815.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3691.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だからすまない。今まであれほど尽くしてくれた君のことだって、信頼なんかしてないんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2816.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でもいま、話してくれたじゃないですか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3692.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なに？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_08.png"]
[voice storage="data11/ボイス/v_asa2817.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様の本音を話してくれました。その気持ちを聞かせていただきました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3693.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「気まぐれだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_02.png"]
[voice storage="data11/ボイス/v_asa2818.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もっと全てを教えてください。一つきりではなく、ルナ様の本音を幾つも聞かせてください」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3694.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「嫌だ。私は君を信じたわけじゃない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3695.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「明日、私の前から君がいなくならない保証なんてどこにもないんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_06.png"]
たった今まで、ルナ様を敬愛しつつも、どこか手の届かない気持ちがあった。それは僕が男で、卒業すればルナ様の前からいなくならなくてはいけないせいだ。卒業すれば男としてもう一度出会うしかないと思っていた。一から関係をやり直すしかないと思っていた。その未来をなくそう。目の前のひとは僕を拒否しない。卒業しても僕はこのひとと共にいる。彼女の側から離れない。そう思えばこそ改めて言える。躊躇わずにはっきりと言おう。心を込めて。大切なひとは手の届く場所にいる。僕は両腕を伸ばしてその心の鎧ごと彼女の身体を抱きとめた。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[stopbgm]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[image layer=11 page=fore storage="data2/画像/ev/lun07a.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
[voice storage="data11/ボイス/v_asa2819.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「裏切りません！」何度か繰りかえして、陳腐だと言われた言葉。だけど今の彼女には否定されなかった。
[p]
[voice storage="data11/ボイス/v_asa2820.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私はルナ様のことを裏切りません。置いていただける限り側にいます。今後は、もう……」
[p]
[voice storage="data1/ボイス/v_lun3696.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もう？」
[p]
[voice storage="data11/ボイス/v_asa2821.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私には、身体上の理由があって、卒業後まで一緒にいられるかわからなかったんです」
[p]
[voice storage="data1/ボイス/v_lun3697.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「な……」
[p]
[voice storage="data11/ボイス/v_asa2822.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません。だけど、卒業後も側にいたいと言っていた気持ちは嘘じゃありません。どうすればいいかわからなかったんです。ただ、お側にいたいと願っていただけで」
[p]
[voice storage="data11/ボイス/v_asa2823.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だけどルナ様に必要だと言っていただけるなら、これから先、いつまでもお仕えいたします。一生、使用人で構いません。あなたの側にいるためなら、どんな努力だってします」小さな身体を強く抱きしめる。怖いくらいに胸が熱い。図々しくもこの身体をずっと抱きしめていたいと願う。どうしてひとが愛情を示すときに抱きしめるのか。こうしているとよくわかる、僕は自分の主人が愛しい。この小さく細すぎる身体を自分の腕で抱きしめられているのかと思うと、たまらない情動が湧きあがる。
[p]
[voice storage="data1/ボイス/v_lun3698.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日は……」
[p]
[voice storage="data11/ボイス/v_asa2824.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[voice storage="data1/ボイス/v_lun3699.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日は、いつも痛いくらいに尽くしてくれて……それは、よく知ってる」より強く抱きしめる。胸に当たっていたルナ様の手が拳に変わった。
[p]
[voice storage="data1/ボイス/v_lun3700.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは、知ってるんだ。でも私は、君のことを信頼しないと決めて……」
[p]
[voice storage="data11/ボイス/v_asa2825.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「信頼できないのなら用いてください」
[p]
[voice storage="data11/ボイス/v_asa2826.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私のことを好きに使ってください。道具の動きを信じずに用いるひとはいません。信頼ではなく、信用だって構いません。今はそれで充分です」単純な言葉遊び。それでもルナ様は笑わない。真剣な力で僕の制服を鎖骨の上で握る。
[p]
[voice storage="data11/ボイス/v_asa2827.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「この二ヵ月間……」
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
自分のデザイナーとしての夢を賭けたデザインを描いてからちょうど二ヵ月。この夏休み、今から僕のしてきたことが評価されると言っていい。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[voice storage="data11/ボイス/v_asa2828.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「この二ヵ月間、ルナ様の想像した衣装を形にすることだけを考えていました」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[voice storage="data11/ボイス/v_asa2829.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「そのためだけに思考と身体を費やしました。ルナ様と共に衣装を製作し、共に過ごした二ヵ月間は、本当に心から楽しいと感じた毎日でした」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[voice storage="data11/ボイス/v_asa2830.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「この二ヵ月間まで信じられないというのなら、その目で私たちの衣装をもう一度見てから否定してください。針の穴の一つ一つを確かめて、裏切ったと思う数だけ私を針で刺してください」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg05a.png"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data11/ボイス/v_asa2831.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「私を道具として使っていただくだけで構いません。どうか私を信じてください」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun07a.png"]
[layopt layer=0 page=back visible=false]
本当に、それでもいいと思ったんだ。このひとが本気で針を刺すというなら、そう思わせた自分の作業の不実を恥じたい。僕の言っていることは大げさなんだろうか。そのとき、それまで僕の制服を固く握っていたルナ様の手から力が抜けた。
[p]
[voice storage="data1/ボイス/v_lun3701.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[voice storage="data11/ボイス/v_asa2832.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_lun3702.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふざけるな……」一度目はぼんやりと。まるで自分に向けて呟くように。
[p]
[voice storage="data1/ボイス/v_lun3703.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふざけるな、馬鹿」そして今度ははっきりと僕を見据えて。彼女は僕を罵った。
[p]
[voice storage="data1/ボイス/v_lun3704.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何度、確かめたと思ってる」
[p]
[voice storage="data1/ボイス/v_lun3705.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何度も、何度も確かめたんだ。君が一日進めるたびに確かめた。縫い目も、皺の付き方も、シルエットも」
[p]
[voice storage="data1/ボイス/v_lun3706.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのたびに……何度、君の仕事に感激したと思ってる。君は一度だって手抜きしなかった。毎日続けていても、少しの妥協も見せなかった。その誠実さに、何度感謝したと思ってる」
[p]
[voice storage="data1/ボイス/v_lun3706a.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「怖かった。君のことを信じてしまう自分が心から怖かった。だから私を裏切ってくれと祈り、何度も何度も確かめたんだ」
[p]
[voice storage="data1/ボイス/v_lun3706b.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だが、そのたびに私の祈りは、君の誠実さに敗れさった。私が叱りつけた日でさえ、君は丁寧な仕事をしてくれた」
[p]
[voice storage="data1/ボイス/v_lun3706d.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「手にした衣装越しにその愛情が伝わってきた。いつしか私は思うようになった。このひとは美しいひとだと」
[p]
[voice storage="data1/ボイス/v_lun3706c.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「夏休みの最後の日、私は君の部屋の前までは行ったが、作業の進行具合を確認しなかった。もう疑う必要はないと引きかえした」
[p]
[voice storage="data1/ボイス/v_lun3707.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は本当に尽くしてくれた。私の……契約上の主人でしかない、赤の他人の私の衣装を、本当に自分の夢が詰まっているかのように扱ってくれた」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun07b.png"]
[voice storage="data1/ボイス/v_lun3708.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「今さら確かめるまでもなく、君が裏切らないことなんて、私が一番よく知っているんだ」
[p]
[cm]
ぐずりと鼻の音が鳴った。それは勿体なくもいま目の前で涙を流してくれているルナ様の音かもしれないし、気付いてないだけで僕も泣いているのかもしれない。良かった。真面目なだけが取り柄だと思っていた僕が、ルナ様に才能を認められて、その役に立てて本当に良かった。ルナ様を抱きしめて体の感触を確かめる。温かくて、柔らかい。その心を守っていた鉄の鎧なんて、もうどこにもなかった。
[p]
[voice storage="data1/ボイス/v_lun3709.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「泣くな」
[p]
[voice storage="data11/ボイス/v_asa2833.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「泣いてません」
[p]
[voice storage="data1/ボイス/v_lun3710.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「泣いてるだろう。私を元気付けるために追ってきた君が泣いてどうする」
[p]
[voice storage="data11/ボイス/v_asa2834.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「泣いてません」
[p]
[voice storage="data1/ボイス/v_lun3711.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかった、恥ずかしいんだな。よし、君は泣いてない。それじゃ遠慮なく大切なことを言うからよく聞け」
[p]
[voice storage="data11/ボイス/v_asa2835.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_lun3712.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は誰も信じないつもりでいた。これから先、ずっと一人で生きていくつもりでいた。もう誰にも裏切られたくなかったんだ。だけど――」ルナ様の手が僕の頬に触れる。天使のように美しい指だった。
[p]
[voice storage="data1/ボイス/v_lun3713.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今まで尽くしてくれた君のことすら信じられなければ、私は私の知る他の誰よりも最低の人間だ」
[p]
[voice storage="data1/ボイス/v_lun3714.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ここへ来てくれてありがとう。こうして話さなければ、私は君を二度と信じようとせず、私が軽蔑する人間に成りさがるところだった」
[p]
[voice storage="data1/ボイス/v_lun3715.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ありがとう、朝日」
[p]
[voice storage="data11/ボイス/v_asa2836.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナさまっ……！」駄目だ、こらえきれそうにない。どんなに強がっても、涙が溢れて止まりそうもない。このままじゃ大泣きしてしまう。その前に言わないと。ルナ様がその心の奥深くを晒してくれたんだから、僕も自分の秘密を打ちあけないと。ごめんなさいルナ様、僕は男――
[p]
[voice storage="data1/ボイス/v_lun3716.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日……」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun07c.png"]
[stopbgm]
[voice storage="data1/ボイス/v_lun3717.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「んっ」ん？唇になにか柔らかいものが触れた。それは天使のような指や、いま抱きしめている身体よりも柔らかいものだった。たとえるなら女性の唇。違う。これはたとえじゃなく、本物の女性の唇だ。ルナ様の唇はとても柔らかいんだ。それで、その唇が僕のどこに触れているのかっていうと……。
[p]
[voice storage="data1/ボイス/v_lun3718.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……」
[p]
[playbgm storage="data1/音楽/bgm14.ogg"]
キスしてる！
[p]
[playse storage="data5/効果音/se809.ogg" channel="1"]
え、えええ？　あれ？　僕いまルナ様とキスしてる？　嘘？　だってルナ様？　主人であるはずのルナ様が？　僕とキス？実は僕、外国育ちだけど初めてで……というかルナ様もきっと初めてですよね？だけど最大の問題はそこじゃなくて！　たったいま「男」だと告白しようとはしてたけど、僕まだ言ってないよね？　うっかり漏らしちゃったりしてないよね！？
[p]
[stopse channel="1"]
僕はいま「朝日」で、まだ「女」なんだけど……え？　えええ？
[p]
[voice storage="data1/ボイス/v_lun3719.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふッ……」
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg19f.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_01.png"]
[faceimg show="true"]
なんて混乱を僕がしている間に、ルナ様はそっと唇を離していった。その目蓋の伏せった顔に色気がある。頬に触れる指先がくすぐったい。ルナ様はもう落ちついてる。だというのに、僕はいま正に混乱真っ只中で、もはや何を言っていいかもわからないような脳の状態に……ああーああーあああー。
[p]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」ルナ様、なにも言ってくれないし……頭の中がまだめちゃくちゃだけど、僕から聞いた方がいいのかな。
[p]
[voice storage="data11/ボイス/v_asa2837.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぇ、えぇとルナ様。ぁの――」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_30.png"]
[playse storage="data5/効果音/se649a.ogg" channel="1" loop="true"]
[voice storage="data11/ボイス/v_asa2838.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「――わっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_07.png"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_15.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_12.png"]
話の邪魔になるほどケータイが震えはじめた。発信者を見ると八千代さん。
[p]
[voice storage="data1/ボイス/v_yat3154.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「連絡がないけど、お嬢様とはまだ――え、合流できた？」
[p]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
そういえば空メールでもいいから連絡をするように言われてた。僕はひとしきり謝りたおし、話が済んだら戻ってくるように言われてしまった。
[p]
[voice storage="data11/ボイス/v_asa2839.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「怒られてしまいました……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_13.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3720.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。シフトに長いこと穴を開けてしまったからな。そろそろ戻ろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2840.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_16.png"]
キスについてなんの説明もないんだけど……戻るの？と思ってルナ様を見たけど、じろりと睨みかえされただけだった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_2_05.png"]
[voice storage="data1/ボイス/v_lun3721.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ？」
[p]
[voice storage="data11/ボイス/v_asa2841.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえその」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_22.png"]
[voice storage="data1/ボイス/v_lun3722.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「おかしなやつだな。先に歩いてる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_2_02.png"]
[voice storage="data11/ボイス/v_asa2842.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ま、待ってください！」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_15.png"]
[voice storage="data1/ボイス/v_lun3723.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「断る」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_2_01.png"]
[layopt layer=1 page=fore visible=false]
[voice storage="data11/ボイス/v_asa2843.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……ええっ！？」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_15.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
ルナ様はどんどん先に歩いていってしまう。気のせいか、普段よりも歩みが速かった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_2_05.png"]
[voice storage="data11/ボイス/v_asa2844.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ル、ルナ様お待ちください」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_15.png"]
[voice storage="data1/ボイス/v_lun3724.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ？」
[p]
[voice storage="data11/ボイス/v_asa2845.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、ええと……色々なことを話しましたが、一番大切なことを確認させてください。私はこれからもルナ様の側にいても良いのでしょうか」
[p]
[image layer=7 page=fore storage="data9/立ち絵/朝日/asa_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3725.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「当然だ。君から一生私に仕えるといってきたんだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_2_00.png"]
[voice storage="data11/ボイス/v_asa2846.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[image layer=7 page=fore storage="data9/立ち絵/朝日/asa_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2847.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい！　ありがとうございます、お優しいルナ様」
[p]
[image layer=7 page=fore storage="data9/立ち絵/朝日/asa_s_1_0_08.png"]
[voice storage="data1/ボイス/v_lun3726.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私のパタンナーになれば、使用人なんて立場はなくして対等な関係でも良かったんだ。勿体ないことをしたな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2848.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ。またこうして、近くにおいていただけるだけで満足です」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_00.png"]
[voice storage="data1/ボイス/v_lun3727.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。じゃあ二度と朝日は離さないつもりだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_04.png"]
[voice storage="data11/ボイス/v_asa2849.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_11.png"]
そこまでの信頼をしていただけて、本当に嬉しく思います。
[p]
[voice storage="data11/ボイス/v_asa2850.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ところでさっきの……最後の……ですが」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3728.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだ。気分がとてもいいから、今すぐユーシェの髪の毛を掴んで振りまわしたくなった。朝日、先に戻ってる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_1_0_12.png"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se112.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2851.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……ルナ様、廊下を走ってはいけません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
走るルナ様なんてのもレアだ。その姿も今は、ただただ自分の主人が愛しく見えた。
[p]
[cm]
[stopbgm]
[stopse channel="1"]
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
[jump storage="scenario/本編/L09_02F.ks" target="*MAIN"]
