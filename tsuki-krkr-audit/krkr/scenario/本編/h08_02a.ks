; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"注意一秒怪我一生\"|\"８月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H08_02B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg01c.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[playse storage="data5/効果音/se649a.ogg" channel="1" loop="true"]
[voice storage="data11/ボイス/v_asa1602.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「……ん。あ、あれ……」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
気がつくと、僕はベッドに寝転がっていた。そうだ……夕食の片付けをして戻ってきたところで、ちょっと休もうと思ったんだ。机の上で充電しておいた携帯電話が振動してる。僕は起き上がって、電話を手に取った。
[p]
[voice storage="data11/ボイス/v_asa1603.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、大蔵です」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_res0188.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「兄は気を抜きすぎ。妹は、正体が既にばれてないか心配になりました」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[voice storage="data11/ボイス/v_asa1604.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……だ、だってりそなだったから。りそなの前では、僕は大蔵遊星だよ」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_res0189.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「まあいいです。確認しておきたいことがあって電話しました。兄は、お盆休みはもらえるんですか？」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_02"]
[voice storage="data11/ボイス/v_asa1605.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様に聞いてないの？　数日だけそっちに戻れると思うよ」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
さっきの夕食の席で、瑞穂様が帰省の話をされたときに、ルナ様がそんなことをおっしゃっていた。
[p]
[voice storage="data1/ボイス/v_res0190.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ルナちょむはちょっと迷っている様子でした。だって兄がいないと、遊ぶ相手がいなくなりますから」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[voice storage="data11/ボイス/v_asa1606.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……遊ぶというか、僕が遊ばれてるというか」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_res0191.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「妹は友情と愛情の間で揺れ動いています。そこで妹、考えました。兄が帰ってくるのは１泊２日でいいです」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[voice storage="data1/ボイス/v_res0192.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「兄に他の女性の匂いがしないかどうかは、１日で確認できますし」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[voice storage="data11/ボイス/v_asa1607.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「な、なんにもないよ……僕、真面目にメイドをしてるから」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_res0193.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「兄は何ごとも真面目ですが、諦めも早い。カミングアウトした方が楽だとか考えたことはないですか？」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[voice storage="data11/ボイス/v_asa1608.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……はぁ。今日はちょっとだけ、考えさせられたよ……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_res0194.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そんなことだろうと思いました。何があったんですか？　洗いざらい説明して楽になるといいですよ」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
[voice storage="data11/ボイス/v_asa1609.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その……僕、えーと、その。笑わないでよ？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_res0195.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あはははははは。事前に笑っておきました。もう笑いませんから、さあどうぞ」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_04"]
[voice storage="data11/ボイス/v_asa1610.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「先笑いっていうのかなぁ、それ……まあいいや。僕、アイドルになることになったんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_res0196.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……は？　すみません、さっきの笑いを撤回させてください。そのギャグは笑えません」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
[playbgm storage="data1/音楽/bgm23.ogg"]
[voice storage="data11/ボイス/v_asa1611.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ごめん……いきなりそれだけ言ってもわけがわからないよね」
[p]
[faceimg file="朝日/ASA_F_5_0_14"]
[voice storage="data1/ボイス/v_res0197.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はい、桜屋敷での三ヶ月の暮らしが、兄を壊してしまったのかと後悔に震えました。ふるり」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_06"]
[voice storage="data11/ボイス/v_asa1612.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……りそなは大げさだなあ。僕は正気だから心配しないで」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_res0198.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「正気を失っていたら、兄を慕う妹の愛でなんとかしてあげます。奇跡とかが起きてなんとかなるでしょう」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_04"]
[voice storage="data1/ボイス/v_res0199.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「兄は本気でアイドルを目指しているんですか？　自分の可愛さに、鏡を見ていて気がついたんですか。ええ、今の兄は可愛いです」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[voice storage="data11/ボイス/v_asa1613.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……僕はそんなに自信ないよ。でも、友達が僕をアイドルにしたいって」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data11/ボイス/v_asa1614.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「正確には、１２月にある学院のショーに、和風アイドルの衣装で出るかもしれないっていうことなんだ」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_res0200.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「かもしれない……ですか。兄たちがグループを組むと聞いた時は、ルナちょむのデザインになるのかと何となく思っていたんですが」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[voice storage="data1/ボイス/v_res0201.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ルナちょむは私の友達で、同時に目標でもあります」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[voice storage="data11/ボイス/v_asa1615.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……僕も尊敬してる。すごいご主人様だよ」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_res0202.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あまり褒めすぎると妹は焼き餅を焼きます。それくらいの心の機微はわきまえてください。私ブラコンです」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
ブラコンって自分で言うのを躊躇しないのも、考えてみると凄いな……それを受け入れる僕も僕だけど。
[p]
[stopbgm]
[voice storage="data1/ボイス/v_res0203.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そういえばルナちょむが言っていました。兄はデザインはまだまだですが、パタンナーとしては光るものがあると」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[playbgm storage="data1/音楽/bgm12.ogg"]
[voice storage="data11/ボイス/v_asa1616.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……そんなこと言ってくれていたんだ。何だか照れるなあ」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_res0204.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「妹はデザイナー、兄はパタンナー。そして公私共にパートナーというのも悪くないですね。ふふっ」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_10"]
[voice storage="data11/ボイス/v_asa1617.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「りそなのデザインで服を作るのも面白そうだね。今度一緒に作ろうか」
[p]
[faceimg file="朝日/ASA_F_5_0_08"]
[voice storage="data1/ボイス/v_res0205.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……兄は相変わらず鈍いですね。妹は呆れ気味です。でも、服を作る約束はＴｏＤｏリストに書きこみました」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_08"]
[voice storage="data1/ボイス/v_res0206.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「学院のショーのモデルですか……兄は当初想定していなかった方向に向かっていますね」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[voice storage="data11/ボイス/v_asa1618.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様のデザインで出場する場合は、僕は出ないんだけどね。あくまで、瑞穂さんのモデルだから」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_res0207.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「専属モデル……妹、不穏な気配を感じ取りました。兄は瑞穂さんに好意を抱いたりしていませんか」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
女の子って、どうしてそういう勘が鋭いんだろう……僕はそういう素振りを見せたつもりは全然ないのに。
[p]
[fx kind="effect" file="effect/effect01" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data1/ボイス/v_res0208.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それに聞き流しかけましたが、ルナちょむと争ってるってどういうことですか。主人に噛み付くなんて、兄らしからぬ見上げた度胸ですね」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1619.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「グループの中でも競争があった方がいいってことになったんだ。瑞穂さんのデザインも素晴らしかったから」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_res0209.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……花之宮、瑞穂さん。金持ちの道楽学校かと思いきや、本物が集まるものですね」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[voice storage="data1/ボイス/v_res0210.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ちなみに、私も負けるつもりはありませんよ。兄たちより下の世代ではトップを取るつもりです」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[voice storage="data11/ボイス/v_asa1620.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……そうしたら、お兄様も僕らに対する見方を変えてくれるかもしれないね」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_res0211.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「私はそんなことは意識していません。下の兄と一緒に夢を追いかけているだけです」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[voice storage="data1/ボイス/v_res0212.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「今はまだ、私たちより前にあの人がいます。けれど下の兄が本気を出したら、絶対……」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
僕は……衣遠兄様に勝つなんてことは考えていなくて、ただデザイナーになりたいと思っていた。彼という成功者が全てにおいて正しいなら、僕は勝ちたいと思わなければならない。他人より上でありたい、その競争心が無ければ生き残れない。……けれど。僕がしたいことは……突き詰めれば、服を作ること。デザイナーになれなくても、その仕事の一部に携わることでも良いと気づいた。
[p]
[voice storage="data11/ボイス/v_asa1621.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……お兄様に勝ちたいとは、僕は初めから思わなかった。それが答えだったのかもしれない」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data11/ボイス/v_asa1622.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうだな……けれどもし、勝つっていうことがあるのなら。お兄様が僕に協力を求めてくれるくらい、立派なパタンナーになることなのかもしれないな」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_res0213.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……あの人がそんな頼みをするときには、確かに負けた気分になるでしょうね」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[voice storage="data1/ボイス/v_res0214.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「兄の気持ちは分かりました。私も今から一生懸命勉強します、コンテストへの出品も考えます」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[voice storage="data11/ボイス/v_asa1623.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、一緒に頑張ろう。入学してくるまで待ってるから」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_res0215.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……妹は、時々思います。女子校でなかったら、兄はもう、ミナトンあたりにかっさらわれていたのではないかと」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[voice storage="data11/ボイス/v_asa1624.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「か、かっさらうって……そんな言い方、女の子がしちゃダメだよ」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_res0216.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ですが兄が女装しているからといって、絶対安心とは言えません。兄はいつまでも中身が男ですから」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[voice storage="data11/ボイス/v_asa1625.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……それはそうだね。僕も、実感してるところだよ」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_res0217.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そんな兄が、女性だらけの屋敷と学院で生活して……やましいことを考えないわけないです」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
女の子たちと打ち解けていくほど、男としての苦しみは増す。僕はその都度、自分を戒めるしかない。
[p]
[voice storage="data1/ボイス/v_res0218.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あまり欲求不満になるようなら……いえ。妹、気の迷いを起こしました。今のは忘れてください」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_12"]
[voice storage="data1/ボイス/v_res0219.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「では、頑張ってください。ぐだぐだな締めで残念ですが、お盆は１泊２日でいいですから」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[voice storage="data11/ボイス/v_asa1626.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、ありがとう。それじゃ、また連絡するよ」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
りそなが何か言おうとしてたけど……兄としては気づかないふりをしないといけない部類のことだな。
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
……欲求不満か。それが数値で測れるものなら、僕は相当ひどいことになっていそうだ。
[p]
[stopse channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg04c.png"]
お風呂に入るのが、さらに遅くなってしまった。この時間じゃ消灯されているかと思ったけど、明かりは点けたままになっている。僕は急ぎ足でお風呂に向かった。それでもメイドさんらしく、スカートを翻さないように気を配る。中身が男だから仕方ない、なんて言ってられない。僕は今まで以上に女らしくならないといけないんだから。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
どうせなら誰か起こして欲しかったと思うけど、ぜいたくは言っていられない。この時間だからいいよねという油断が、ずっと頭に乗っているかつらに手をかけさせる。取っちゃっていいか、どうせお風呂に入るんだし。
[p]
[cm]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[stopse channel="1"]
[stopbgm]
――その一瞬の油断が、絶対のミスにつながる。僕の耳はちゃんと音を聞いていたけど、脳が事実を認めたがらない。
[p]
[playse storage="data5/効果音/se855.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1627.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……えっ？」
[p]
[stopse channel="1"]
僕は今脱衣所の扉を開けた。けれど中からも、カラカラと戸を開ける音が聞こえてくる。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/ev/zzz05a.png"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se137.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa1628.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「（……だっ……！）」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_33"]
[playbgm storage="data1/音楽/bgm21.ogg"]
駄目だ駄目だ駄目だ駄目だ駄目だ駄目だ駄目だ駄目だ駄目だ駄目だぁぁぁぁあっっぁぁぁっ！
[p]
[fx kind="effect" file="effect/effect01" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[voice storage="data1/ボイス/v_hok0107.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……朝日？　のようで、朝日……でない……」
[p]
[stopse channel="1"]
終わった……いや、まだだ。僕はこんなところで……けれど、どう考えても終わっている。
[p]
[playse storage="data5/効果音/se828.ogg" channel="2"]
[voice storage="data1/ボイス/v_hok0108.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……少し湯に浸かり過ぎたようですね……出直します」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopse channel="2"]
[playse storage="data5/効果音/se855a.ogg" channel="1"]
カラカラ、と扉が閉まる。僕の心臓は活火山のように脈打ち、進退きわまって動くこともできない。
[p]
[stopse channel="1"]
今日、女性の裸を目にするのは二回目だ……サラシで抑えていた時には分からなかった北斗さんの胸の膨らみが、時間にして数秒も見えてしまった。令嬢と侍従の方の両方の裸を見るなんて……しかも北斗さんは下も穿いて……僕はもう死んだ方がいい。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/ev/zzz05a.png"]
[playse storage="data5/効果音/se855.ogg" channel="1"]
悩んでいるうちに、再びからりと扉が開く。北斗さんはきょとんとした顔のままだった。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1629.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うわっ……だ、ダメですっ、今開けたら私がいるんですよっ！？」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
自分でも何を言ってるのか良くわからない。目を閉じればいいのに閉じない僕は最低だ、いやそれはもうわかってる。
[p]
[voice storage="data1/ボイス/v_hok0109.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……これはどうしたことでしょう。朝日の髪が短くなって……夢から覚めることもなく……」
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa1630.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だ、だから前っ！　前隠してください、もしくは私が出ていきますっ！」
[p]
[voice storage="data1/ボイス/v_hok0110.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「前……？」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/zzz05b.png"]
[voice storage="data1/ボイス/v_hok0111.ogg"]
[font color="#99ccff"]杉村北斗[/font][r]「……前……私の裸……それがどうかしたのですか？」
[p]
[voice storage="data11/ボイス/v_asa1631.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」もしかして……北斗さんは裸を見せても恥ずかしくない人なのか。部族の中には、常に上半身くらい裸で過ごす人はいるかもしれない。でも、下までっていうのはさすがにアメリカ大陸にいるかどうか分からない。
[p]
[voice storage="data1/ボイス/v_hok0112.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……朝日の髪が短くなって……私は裸で……」
[p]
[voice storage="data11/ボイス/v_asa1632.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……だ、だから……ダメなんです。北斗さん、見られたりしたら……」
[p]
[voice storage="data1/ボイス/v_hok0113.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「肌を見せることは、主人に対しても無礼……結婚する相手にだけ……」……あれ。北斗さん……もしかして動揺しすぎて、自失に陥ってしまってるんじゃ……。
[p]
[voice storage="data11/ボイス/v_asa1633.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの……」
[p]
[voice storage="data1/ボイス/v_hok0114.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……っ！」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[cm]
[image layer=0 page=back storage="data2/画像/ev/zzz05c.png"]
[voice storage="data1/ボイス/v_hok0115.ogg"]
[font color="#99ccff"]杉村北斗[/font][r]「……トマホーク……狩猟用のスピア……武器、武器が必要です」
[p]
[voice storage="data1/ボイス/v_hok0116.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ほ……誇りを守らなければ……朝日……お嬢様の親友……」
[p]
[voice storage="data11/ボイス/v_asa1634.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ほ、北斗さん、落ち着いてくださいっ！」北斗さんの目はもはや焦点が合っていなくて、顔も赤らんでいくばかりだ。人がこんなに赤くなったのを初めて見た。
[p]
[voice storage="data1/ボイス/v_hok0117.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「嫁入り前の身体を……見られた以上は、刺し違えてでも……髪の短い朝日っ……」
[p]
[voice storage="data11/ボイス/v_asa1635.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ごめんなさいごめんなさいっ……本当にごめんなさい！」
[p]
[voice storage="data1/ボイス/v_hok0118.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「謝って済むのなら……ぞ、族長は要りません……っ、く……」
[p]
[voice storage="data1/ボイス/v_hok0119.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……かみの……みじかいっ、あさひ……きゅぅ」
[p]
[cm]
[cm]
[fx kind="effect" file="effect/effect01" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se018.ogg" channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopse channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg30c.png"]
[voice storage="data11/ボイス/v_asa1636.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「北斗さんっ、北斗さん！　しっかりしてくださいっ！」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_33"]
[voice storage="data1/ボイス/v_hok0120.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……命に変えても……純潔……」……僕のこと、気がついちゃったんだ。せめてもう少し、ウィッグを取るのが遅かったら……。絶望的な状況かもしれない。でも今は、北斗さんのことの方が先決だ……服を着せてあげないと。
[p]
[cm]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[stopse channel="1"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" clear="def"]
[stopbgm]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/H08_02B.ks" target="*MAIN"]
