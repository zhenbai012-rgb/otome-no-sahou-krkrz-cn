; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"僕は女の子\"|\"１月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/L31_03A.ks" target="*MAIN"]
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
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_08.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[voice storage="data13/ボイス/v_asa31185.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ということがありました」
[p]
[layopt layer=6 page=fore visible=false]
[voice storage="data12/ボイス/v_lun31122.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「馬鹿だろう、君」報告したら当然だけど怒られた。ルナ様はデザイン画を描いて待っていてくれた。本人いわく、時間など感じないに等しかった、とのことだ。
[p]
[voice storage="data12/ボイス/v_lun31123.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは君、きちんと謝ってきたんだろうな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_06.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa31186.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「はい。どう謝ったものか部屋で悩んでいたら、八千代さんの方から私の部屋を訪ねてきてくれました」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31187.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「『かわいいお尻でした』という前置きから始まり、二度風呂は使用人の規則では本来なら認められていないこと、今回は自分がそれを破ったことを告げられ、完全無罪とまでは言わないものの許していただきました」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data13/ボイス/v_asa31188.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「バスローブを着て浴室を出ていく私を見ていたらしく、覗いてみたら掃除を済ませていなかったので、てっきり順番は私が先でも、掃除は八十島さんにやらせるものと考えたらしいです」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa31189.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「着替えも置いておいたし、八十島さんも気付くだろうと思っていたら、後は自分しかいないと考えた私が何も考えずに入ってきて……という状態です」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_08.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=7 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data13/ボイス/v_asa31190.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ただ、性別の問題があるのだから、小倉さんにも充分注意していただかないと、と怒られました」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31124.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代は寛大だな。私なら全裸でモデルをやらせる程度の罰は与えるが」
[p]
[voice storage="data13/ボイス/v_asa31191.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、終始頬はひくついていました。屋敷を追いだされ、今後は外から通いになるくらいの沙汰は覚悟していました」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31192.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「反省しなくてはいけないと思う反面、この一年間で、八千代さんとの信頼関係を築けたのかなと少し嬉しくもなりました」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31125.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あまり楽観的には考えすぎるなよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_05.png"]
[voice storage="data13/ボイス/v_asa31193.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。申し訳ありません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31126.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ、あとは君と八千代との問題だ。双方で話しあって解決したのならそれでいい。それで朝日」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
こいこいと手招きされたので、椅子に座るルナ様の側へ一歩近付く。
[p]
[voice storage="data12/ボイス/v_lun31127.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まだ遠い。もっと手の届くところまで来てほしい」
[p]
[voice storage="data13/ボイス/v_asa31194.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
彼女の望むとおり、その手の届く位置まで歩みよった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_01.png"]
[voice storage="data12/ボイス/v_lun31128.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今から叱る。しゃがめ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data13/ボイス/v_asa31195.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
主人を下から仰ぎ見る位置まで頭を低くする。絨毯に両膝をつけ、手を前に重ねて頭を下げた。
[p]
[voice storage="data13/ボイス/v_asa31196.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様の言葉に従わず、樅山さんに料理をさせて申し訳ありませんでした」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31129.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、それもあったな。というよりそれが本題か。だけどいま私が君を叱りたい件はそれじゃない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_02.png"]
[voice storage="data13/ボイス/v_asa31197.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「と、言いますと？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31130.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「よくも私以外の人間に、その身体を見せたな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_05.png"]
むにりとほっぺたをつねられた。
[p]
[camera gmode1="square" gtarget1="position" gfade1="out" gtime1="100" gcycle1="100" gx1="-50" gy1="0" gz1="0"]
[playse storage="data5/効果音/se103.ogg" channel="1"]
でもルナ様の言いたいことはわかる気がしたから、黙ってそのままつねられた。僕の抗議がないとわかると、主人の指の力は徐々に弱まっていった。
[p]
[voice storage="data12/ボイス/v_lun31131.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　仕方ありませんとか、無理を言わないでくださいとか言わないのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_08.png"]
[voice storage="data13/ボイス/v_asa31198.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私もルナ様のお怒りの内容と同じ反省をしていました。ルナ様に捧げると誓ったこの身体を勝手に晒してしまい申し訳ありませんでした、と……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31132.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大変に気分がいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_00.png"]
それまで頬をつねっていた主人の指が、撫でるような仕草に変わった。耳に触れられるとくすぐったい。
[p]
[voice storage="data12/ボイス/v_lun31133.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ、言うまでもなく、私の気持ちを理解していたのか。それならただの事故でしかない。許す」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_04.png"]
[voice storage="data13/ボイス/v_asa31199.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ありがとうございます、お優しいルナ様」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31134.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふふ、愛い奴。というよりも、朝日のまま私の部屋へ来てくれて嬉しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data13/ボイス/v_asa31200.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それが私とルナ様の望んだ形でしたから」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31135.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「この上なく気分がいい。朝日、もっと近くまできて欲しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_14.png"]
[voice storage="data13/ボイス/v_asa31201.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？　もっと……？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
すでに彼女の手の届く位置にいる。これ以上近付くというのなら……。
[p]
[voice storage="data13/ボイス/v_asa31202.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こ、こうでしょうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_14.png"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
膝を床に擦ってにじり寄る。だけど優しくなりかけたルナ様の目は、拗ねるような色を浮かべつつ眇められた。
[p]
[voice storage="data12/ボイス/v_lun31136.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は以前と変わらず鈍いな。それともわざと焦らしてるのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_16.png"]
[voice storage="data13/ボイス/v_asa31203.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「焦らし……たつもりはありませんが」
[p]
[voice storage="data12/ボイス/v_lun31137.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は気分がいいと言っている。その上、恋人が至誠と愛情を示してくれているんだ。まだ恋愛を知ったばかりの私が、もっと触れあいたいと思うのは当然のことだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_08.png"]
[voice storage="data13/ボイス/v_asa31204.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31138.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちちち違う！　なな、何も極端な想像をしなくてもいい。普通だ。普通に触れあいたいだけだ。可愛い生き物を愛でたいという感情だ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/ルナ/lun_l_5_0_15.png"]
[voice storage="data12/ボイス/v_lun31139.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「全く、大人しい顔をして、意外と大胆だな朝日は。少し節度が乱れているんじゃないか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_16.png"]
主人然とした態度でそう仰るルナ様は、ご自分の肌がその羞恥を如実に表してしまうことなど忘れてしまっているのだろうなあと、少し気の毒に思った。
[p]
[voice storage="data13/ボイス/v_asa31205.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません、ルナ様。それではあくまで親愛の情を表す範囲で触れさせていただきます」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31140.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、わかればいい。私たちの関係は美しくなくてはいけないからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_11.png"]
一番最初にそれを破ったのはルナ様なのに。そんなことも忘れてしまっているのだろうなと、自らの正気を保とうとする主人を微笑ましく思った。彼女の膝に両手を重ね、その上へ頬を載せるような姿勢で寄りそう。主人の手が僕の頭を優しく撫でた。
[p]
[voice storage="data12/ボイス/v_lun31141.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふふ、こういうのは好きだ。よく懐いた仔犬を膝に載せているみたいだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_14.png"]
[voice storage="data13/ボイス/v_asa31206.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私も好きです。ルナ様の香り、温かさ、柔らかさ、全てを近くに感じることができます」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31142.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。感じてほしい。この場所は君にしか許すつもりはない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_01.png"]
[voice storage="data13/ボイス/v_asa31207.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます、お優しいルナ様。ですから私は、その」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31143.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_07.png"]
[voice storage="data13/ボイス/v_asa31208.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません。私の事情でそうなったにも関わらず、やはり一時とはいえあなたの側を離れるのは辛いと思います」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
悪戯のようなじゃれ合いに心を乱され、僕はつい、自分の立場を忘れた。自分の職務と立場を考えれば、言ってはいけないことなのに。感謝をしなくてはいけない自分を忘れて、夜明けを嫌う恋人のように甘えてしまった。「寂しさを打ちあければきっと喜ぶ」と教えてくれた湊に、逆恨みのような感情を抱いた。その言葉が頭を過ぎったせいで、主人を困らせるような言葉を口にしてしまったんだと言い訳したい気持ちになる。だけど縋るような体勢も相まって、一度吐きだした気持ちは止まらず、今まで触れていただけだった手を彼女の腰へ巻きつける。
[p]
[voice storage="data13/ボイス/v_asa31209.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「嫉妬ではありません。そんな気持ちはなかったつもりです。ですが、それが出てはいけないと意識するからこそ、職務に厳しく臨まなければならないと気負ってしまったのかもしれません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_2_01.png"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31210.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あのアトリエも、二人だけの時間も、あなたの側という居場所も、全てが今の私を作りあげている大切な要因です。それらを失う寂しさを隠すための手段が自らの職務であったのなら……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
驚くほどに細い身体を強く抱きしめる。痛いくらいに自らの頬を押しあてた。
[p]
[voice storage="data13/ボイス/v_asa31211.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もし職務に忠実でいられず、普段の自分でいられなかったのだとすれば……仕事に私情を挟んだことになります。私は不純です」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
いま心の中にある全てを打ちあけた。主人に告白するべきではないことを。もしこれで誰かの職務に僅かでも変更があれば、全て僕の勝手な感情によるものだ。そのことを情けなく思いつつも抑えきれなかった。僕の主人は声を発しない。その手も僕の後頭部へ当てたまま、ぴくりとも動いていなかった。やがて告白が止み、部屋の中の音が僕の頬とそれを当てた衣服が擦れる音だけになると、鈍い重みが頭へ加わった。僕を挟んでいたルナ様の手と身体に力が入ったんだ。彼女はその体を前のめりに倒し、手にも握るような力が加わっていた。押さえつけられる頭。のしかかってくる体。呼吸がしづらくなるほど圧迫されてきた。だけどそれは攻撃の意思を伴うものではなかった。
[p]
[voice storage="data13/ボイス/v_asa31212.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ル、ルナ様？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31144.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「くくっ、はは……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_2_04.png"]
[voice storage="data12/ボイス/v_lun31145.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あはっ、あはは……あははははははは！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_14.png"]
それまで片手で撫でるだけだったルナ様が、抱きしめるように僕の頭を抱えた。思わず僕も腕にも力がこもる。しばらく楽しそうな笑い声が続いたけど、やがてそれは熱のこもった吐息に変わった。
[p]
[voice storage="data12/ボイス/v_lun31146.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はあ……驚いた。八千代のことと言い、君は意外と嫉妬が強いな」
[p]
[image layer=1 page=fore storage="data12/立ち絵/ルナ/lun_l_5_0_13.png"]
[voice storage="data13/ボイス/v_asa31213.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
指摘をされて、言い返したいのに反論が思いつかなかった。そんなつもりはなかったのに、客観的事実を見ると僕に弁解の余地はない。
[p]
[voice storage="data13/ボイス/v_asa31214.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえその」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31147.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、いいんだ。君がそれで邪な感情を持つような人間ではないと、私はよく知っている。愛の定義は難しいが、恋という気持ちが人間の心にある限り、嫉妬は免れないものなんだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_14.png"]
[voice storage="data12/ボイス/v_lun31148.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「つまり、それだけ君は私が好きだということだ。それも充分に知っているつもりだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_10.png"]
[voice storage="data13/ボイス/v_asa31215.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ルナ様に認められることは、私にとって至上の喜びです。それが、仕える身としても、恋人としてであっても」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31149.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「我慢できるか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_01.png"]
[voice storage="data13/ボイス/v_asa31216.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31150.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「我慢できるかと聞いている。私は君が好きだ。私の求める全ての将来のパートナーは君であって欲しいと願っている。そのために今を我慢できるかと聞いたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_2_01.png"]
[voice storage="data13/ボイス/v_asa31217.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もちろんです。いえ、それどころか我慢できていたんです。ただ、ルナ様に触れていたら、小さな寂しさが途端に口から溢れだしてしまい……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31151.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それでいい。ひとには言えない心の中も含めて、君の全てが私のものであって欲しい。私の知らない君の気持ちなどないと言えるほどに自分を捧げてもらいたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_2_00.png"]
[voice storage="data12/ボイス/v_lun31152.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうすればこんなに愛しい気持ちになれる。私のために嫉妬する朝日を見ていると、悪いが、くすぐったくて、とてもこそばゆい気持ちになれるんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_14.png"]
ああ。楽しそうに笑うルナ様の顔を見て、なんて幸せな瞬間だろうと心にじんと来るものがあった。僕はやはりこのひとに仕えるのが好きなんだ。そしてこのひとも僕のことを愛してくれているんだと伝わってきた。ありがとうございます、お優しいルナ様。
[p]
[voice storage="data13/ボイス/v_asa31218.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「まだ恥ずかしい気持ちもありますが……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31153.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_07.png"]
[voice storage="data13/ボイス/v_asa31219.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「この切ない胸のうちを聞いていただいてよかったと思います。もう大丈夫です。また気負いすぎてつんのめることもあると思いますが、その時はこうしてルナ様にお叱りいただければ、それで」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31154.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「子どもか。何度も叱ってもらえると思うな。私だって忙しいんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_08.png"]
[voice storage="data13/ボイス/v_asa31220.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいえ、ルナ様はお優しい方なので、きっと私のためにお時間を割いてくれるのだと思います」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31155.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「フン」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_2_00.png"]
鼻を突かれた。でも気持ちがいいので、僕は微笑んだ。
[p]
[camera gmode1="square" gtarget1="position" gfade1="out" gtime1="500" gcycle1="25" gx1="4" gy1="0" gz1="0"]
[playse storage="data5/効果音/se103.ogg" channel="1"]
[voice storage="data12/ボイス/v_lun31156.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあその分なら本当に大丈夫そうだな。実は今日、試しに私のデザインの型紙を引かせるようなこともしていたんだが、それも気にならないレベルだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_01.png"]
[voice storage="data13/ボイス/v_asa31221.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええええええーっ！」
[p]
[camera gmode1="square" gtarget1="position" gfade1="out" gtime1="500" gcycle1="25" gx1="20" gy1="20" gz1="0"]
[cm]
[font size="48:48"]
[fx kind="effect" file="effect/effect01" motion="振動" shake="1" shake="1"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[playse storage="data5/効果音/se158.ogg" channel="1" loop="infinity"]
僕はぜんぜん大丈夫じゃなかった。自分でもどうかと思ったけど、ルナ様に至っては見事なまでにドン引きしていた。
[p]
[font size="none:none"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_lun31157.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「え、ええー……」
[p]
[fx kind="effect" show="false"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_08.png"]
[voice storage="data13/ボイス/v_asa31222.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「待ってください、違うんです。その、従者としての立場も大切なのですが、パタンナーとしては切実というか、私の将来がかかっているというか、あの」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31158.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「せっかくちょっといい話でまとまりかけていたのに、君の嫉妬は私が思っていたよりも底なしだったようだ。この分だと、浮気と見做される行為をしようものなら、私もその相手も刺されそうだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_03.png"]
[voice storage="data13/ボイス/v_asa31223.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「違います、今のは恋じゃないんです。人間、恋はしなくても夢がなくては生きていけません。そういうことなんです」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31159.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、今の言葉は嫌いじゃない。そうだな、私たちは常に夢を抱えていなければいけない。大きなことを成し遂げたければ、楽しいことを後回しにしても、茨の道を歩むべきだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
[voice storage="data13/ボイス/v_asa31224.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。ですから少し不安になってしまっただけなんです。嫉妬じゃないです」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31160.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、私はそんなことを言っていない。恋の同情などしないから、パタンナーとして成長するためにもっと苦労をしろと言ってるんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data12/ボイス/v_lun31161.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そもそも他人など気にしなくても良いほどに、君が実力をつければ済む話だった。私の期待を裏切らないでくれよ、朝日」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_00.png"]
[voice storage="data13/ボイス/v_asa31225.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
厳しい。ルナ様はとても厳しい。多少くらい恋愛脳になっても、服飾の面で妥協を覚えるひとじゃなかった。でもその面で考えると、樅山さんの存在は、ショーで最優秀賞をとったことで天狗にならないための危機感として、僕に良い影響を与えてくれるに違いないんだ。これで樅山さんに対する嫉妬のような気持ちは微塵もなくなった。後は自分を高めるだけだ。努力しよう。
[p]
[voice storage="data12/ボイス/v_lun31162.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さて、それじゃ今度こそ話がまとまったところで、罰を与えなければな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_09.png"]
[voice storage="data13/ボイス/v_asa31226.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31163.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なにをきょとんとした顔をしてる。もともと私は『叱るから部屋へ来い』と言っただろう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_01.png"]
[voice storage="data12/ボイス/v_lun31164.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「反省をして、解決はしたのかもしれないが、罰は罰として与えておかなければいけない。何故なら私は朝日の困った顔が大好きだからだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_09.png"]
わあ……今日見たルナ様の顔の中で一番生き生きしてる。さてどうしよう。どうしようっていうか、ルナ様が望むなら僕の選択肢はひとつしかないんだけど。ただ、ちょっと今は事情が……。
[p]
[voice storage="data13/ボイス/v_asa31227.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31165.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_07.png"]
[voice storage="data13/ボイス/v_asa31228.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その、どの程度の罰でしょうか？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31166.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どの程度というと？　具体的に言ってもらわなければわからないが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_04.png"]
[voice storage="data13/ボイス/v_asa31229.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「マンチェスターでの夜も、その……色々と激しかったので」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31167.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ。あの夜はあまりに雰囲気が良かったからな。どうしても君を抱きたくなった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_2_10.png"]
[voice storage="data13/ボイス/v_asa31230.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「抱くという表現を使うのは、ふつう男女逆です。ただ、それはさておき、私の体がまだ回復していないというか……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31168.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「回復？　体力的にか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_07.png"]
[voice storage="data13/ボイス/v_asa31231.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、その。ちょっと痛くて」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
恥ずかしさのあまり僕が視線を逸らすと、ルナ様は困ったように眉を寄せた。
[p]
[voice storage="data12/ボイス/v_lun31169.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あー……もしかして私はやりすぎたのか。すまない、まだ加減がわからないせいで調子に乗った」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_08.png"]
[voice storage="data13/ボイス/v_asa31232.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、いいんです。私はルナ様の望まれることなら、できるだけ期待に応えたいというか、全てを愛おしく思えます」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31233.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「今も多分、一時的なものです。ただ、あまり日が開いていないので、今日はご遠慮願えればと思います。申し訳ありません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31170.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「謝らなくていい。いや、謝るのは私の方だ。朝日、すまない。いつも言っているつもりだが、嫌なことや無理だと思ったことは拒否していいからな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_06.png"]
[voice storage="data13/ボイス/v_asa31234.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「話を大げさにしてしまい申し訳ありません。大好きです、ルナ様」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
反省か、照れてくれたのか、ルナ様は額に手を当てて、ひとつ大きな息を吐いた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_16.png"]
そして背後にある机まで歩いていった。引き出しから財布とハガキ大の紙を一枚取りだすと、さらに財布を開いて、一番高価な紙幣を差しだしてきた。
[p]
[voice storage="data12/ボイス/v_lun31171.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が嫌じゃなければ病院へ行くように。治療費は渡しておく」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_02.png"]
[voice storage="data13/ボイス/v_asa31235.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ、本当に、そこまで深刻な話ではないんです。ご心配をお掛けして申し訳ありません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31172.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今日はもう、朝日に困った顔をさせようなんて気持ちはなくなった。キスだけさせて欲しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_5_0_01.png"]
[voice storage="data13/ボイス/v_asa31236.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。喜んでお受けいたします、ルナ様」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
僕たちは唇を重ねて、少しだけ舌を絡めた。
[p]
[layopt layer=1 page=fore visible=false]
このままだと朝まで側にいたくなるからいけない。ルナ様は僕と違って、明日から授業なんだ。
[p]
[voice storage="data13/ボイス/v_asa31237.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そろそろ程よい時間です。明日に備えてお休みください、ルナ様」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31173.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだな、そんな時間だ。それでは寝る前に大切なことだけ話しておこう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data13/ボイス/v_asa31238.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31174.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_01.png"]
ルナ様が僕に渡すお金と共に取りだした一枚の葉書。見てもいいものかと迷ったけど、こうして僕に向かって見せているのは内容を読めということだろう。
[p]
[voice storage="data13/ボイス/v_asa31239.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「桜小路家……観桜会？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31175.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだ。毎年、三月末に本家で行われてる。私は外見を父に疎まれている都合で、参加をしたことはないが」
[p]
[image layer=11 page=fore storage="data13/画像/bg/bg57as.png"]
[layopt layer=1 page=fore visible=false]
[voice storage="data12/ボイス/v_lun31176.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただ、形式的なものなのだろうが、招待状だけは毎年届くんだ。こちらも子どもじゃないからな。自分の立場は弁えて、桜小路家が主催する公の場には顔を出さずにいた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_02.png"]
[voice storage="data12/ボイス/v_lun31177.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それを今年は参加に印を付けて送りかえそうと思う」
[p]
[layopt layer=11 page=fore visible=false]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_01.png"]
[voice storage="data13/ボイス/v_asa31240.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは何故でしょう？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
ルナ様は自らのお母様を悲しませるつもりはないはずだ。だから縁を切ることで、自分の姿を彼女の前へ出すことを諦めた。
[p]
[voice storage="data12/ボイス/v_lun31178.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の恋人……いや、婚約者を両親に紹介しておきたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data12/ボイス/v_lun31179.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それが一般の桜小路と関わりのない人ならともかく、君の兄の話を聞く限り、大蔵家と私の実家の縁は浅からぬもののようだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_01.png"]
[voice storage="data12/ボイス/v_lun31180.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君との交際は、いつか大蔵家へ正式に申しこまなければならないだろう。その際に、私の父が君の家族の耳へ余計なことを吹きこむような事態は避けたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_01.png"]
[voice storage="data12/ボイス/v_lun31181.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だからあの両親と話をつけておかなくてはと思ったんだ。そんなことに気を揉むとは、情けない話だが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_00.png"]
[voice storage="data13/ボイス/v_asa31241.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいえ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
葉書を持つルナ様の手を両手で強く包んだ。この熱い体温が伝わるだろうか。
[p]
[voice storage="data13/ボイス/v_asa31242.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それほど私との将来を真剣に考えていてくれたことに、感動こそすれ、情けないなどと思う理由がありません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa31243.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私もルナ様にお供いたします。使用人としてではなく、あなたが誇れるような恋人として」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31182.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は自分の旦那様をいつでも最高のひとだと思ってるよ。特別なことをする必要は何もないからな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_00.png"]
[voice storage="data13/ボイス/v_asa31244.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます、お優しいルナ様。大蔵の家にも招待状は届いているでしょうから、私の方でお兄様に話を通しておきます」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_lun31183.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「フフ、付きあい始めて一ヵ月で、両親に将来のひとだと紹介するのか。私たちは世間の恋人たちより、よほど展開が速いのだろうな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_04.png"]
[voice storage="data12/ボイス/v_lun31184.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だけど、とても素敵なことだ。ああ、その日が楽しみだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_04.png"]
ええ、とても楽しみです。だからこそ今が辛いです。こんな話をした後では、ますます朝まで同じベッドで夢を見られたらなと焦がれてしまう。でもそれは叶わないことだから、今夜は辛い思いをして眠ることになるだろう。別れ際にこんな想いをさせるなんて、あなたは酷い人です。せめて夢の中でこの気持ちを届けさせてください、お優しいルナ様。
[p]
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
[jump storage="scenario/アフター/L31_03A.ks" target="*MAIN"]
