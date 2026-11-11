; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"旭日の歓待\"|\"１月１日\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/HAAS04.ks" target="*MAIN"]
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
[playbgm storage="data1/音楽/bgm10.ogg"]
[image layer=0 page=back storage="data2/画像/bg/bg30f.png"]
そして迎えた元日の朝。僕はいつも通りの格好で、旅館に迎えに来た車に乗り込んだ。
[p]
[playse storage="data5/効果音/se420.ogg" channel="1" vol="40" loop="infinity"]
[voice storage="data13/ボイス/v_y3234001.ogg"]
[cm]
[font color="#99ccff"]女運転手[/font][r]「あの……瑞穂お嬢様？　今日は婚約者の方を連れてこられたのでは？」
[p]
[voice storage="data12/ボイス/v_miz34099.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ。ほら、ここに乗っていますよ？　私の隣に」
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data13/ボイス/v_y3234002.ogg"]
[cm]
[font color="#99ccff"]女運転手[/font][r]「あ、あのう……お嬢様？　この国の法律として、まだ同性同士の結婚は認められては……」
[p]
[voice storage="data12/ボイス/v_hok34082.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「お館様から聞いていませんか？　お嬢様が、この方……大蔵遊星殿を見初められた理由を」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data13/ボイス/v_y3234003.ogg"]
[cm]
[font color="#99ccff"]女運転手[/font][r]「オオクラ……ま、まさか、あの大蔵でございますか？」
[p]
[voice storage="data12/ボイス/v_miz34100.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんって名前の方に反応してほしいんだけど……ちゃんと、男の人の名前でしょう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_y3234004.ogg"]
[cm]
[font color="#99ccff"]女運転手[/font][r]「そ、そうですね……勇敢に征するというと、報国の精神が伝わる良いお名前かと……」
[p]
[voice storage="data13/ボイス/v_asa34136.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「報国の精神……ですか？」
[p]
[layopt layer=6 page=fore visible=false]
[voice storage="data12/ボイス/v_hok34083.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「私のようなアメリカ帰りには、本家からは風当たりが強い……ということで、想像してもらえるかな」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data12/ボイス/v_miz34101.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「分家はそういうことはあまり考えてないんだけど……国粋主義っていうのかな。本家の人たちは、神国日本っていう考え方のままなの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34137.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうなんだ……いいことだよね、自分の生まれた国が好きだっていうのは。僕はどこが母国か、はっきり言えないところがあるから……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_y3234005.ogg"]
[cm]
[font color="#99ccff"]女運転手[/font][r]「大蔵は世界に覇を唱えんとする家ですからね……本家が見えて参りました。お嬢様方、どうぞご武運を」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[stopse channel="1"]
[image layer=0 page=back storage="data12/画像/bg/bg花の宮　邸宅s.png"]
[image layer=0 page=back storage="data12/画像/bg/bg花の宮　廊下s.png"]
花之宮邸は僕が知っている日本の邸宅の中では、５本の指に入るほどのものだった。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
[cm]
客間に通されて、僕と瑞穂は隣り合って座る。襖を開け、座布団を用意し、お茶を出す……全てを花之宮の侍女がやってくれる。
[p]
[cm]
[image layer=0 page=back storage="data12/画像/bg/bg花の宮　客間s.png"]
[playse storage="data12/効果音/se850.ogg" channel="1"]
メイドとして働いていた僕は、花之宮の人たちの動きがいかに洗練されているかがよく分かった。分家の人間が大広間を使うわけにはいかないのだろうか。瑞穂のお父さんの立ち位置はどういう感じなのだろう……と、つい昔の癖で考えてしまう。目の前の人間がどんな立ち位置で、何を目的としているか。空気を伺うことを必要とした幼少期は、僕にそういった嗅覚を植え付けていた。
[p]
[stopse channel="1"]
[playse storage="data12/効果音/se850.ogg" channel="1"]
やがて襖が開き、着物姿の若い男性と、寡黙そうだけど綺麗な女性が入室してくる……女性の方は瑞穂に面立ちがよく似ていた。そこを見るつもりはなかったんだけど、瑞穂のバストが大きすぎるのは、明らかにお母さんの影響だった。遺伝ってやっぱり凄いな、と感心してしまう。兄様とりそなはそんなに似てないように見えて、目元が似てる。僕はりそなに顔が似てる……つまり、兄様とも少しは似てるっていうことだ。
[p]
[stopse channel="1"]
そんなことを言ったらさぞ不興を買うだろうと考えていると、若い男性がこっちを見た。瑞穂に目元が似てる……けれど、父親にしては見た目があまりに若すぎる。三十代前半にも見えた。
[p]
[voice storage="data13/ボイス/v_x2634001.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎＠瑞穂の父[/font][r]「なるほどなー。そういうことか、瑞穂ちゃん。男男したのより、こういうのがタイプだったわけだ。いやはや、盲点だったなあ」
[p]
[voice storage="data13/ボイス/v_asa34138.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……あっ、は、はいっ、僕は大蔵遊星で、瑞穂さんと結婚を前提とした交際を……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[playbgm storage="data1/音楽/bgm23.ogg"]
[voice storage="data12/ボイス/v_miz34102.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ゆ、遊星さん……落ち着いて、お父様のペースに乗せられちゃだめよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
想定外のフランクさで話を切りだされて、僕は思わず結婚を申し入れてしまった。順序を飛ばしすぎた僕を見て、お父さんは楽しそうに笑っている。
[p]
[voice storage="data13/ボイス/v_y3334001.ogg"]
[cm]
[font color="#99ccff"]花之宮正子＠瑞穂の母[/font][r]「あなたったら、かしこまった席でもこうなんだから。正月なんだからもっとしゃんとしてください」
[p]
[voice storage="data13/ボイス/v_x2634002.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎＠瑞穂の父[/font][r]「はい、しっかりしまーす。ええと、それでなんだっけ？　私の名前だっけ。花之宮平八郎っていうんだ、へーちゃんって呼んでいいからね」
[p]
[voice storage="data13/ボイス/v_asa34139.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんな……呼び捨てだなんて。できれば、お義父さんと呼ばせていただきたいです」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_x2634003.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「そうか、そうなると話は早いねえ、嬉しいね。それでこの人が、家内の正子ね。うちは呉服屋をやってるんだけど、そこの社長をやってるんだよ」
[p]
[voice storage="data13/ボイス/v_y3334002.ogg"]
[cm]
[font color="#99ccff"]花之宮正子＠瑞穂の母[/font][r]「花之宮正子です。このたびは、娘がお世話になりました……この子の男性への苦手意識は相当なもので、結婚できないんじゃないかと心配していたんです」
[p]
[voice storage="data12/ボイス/v_miz34103.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「申し訳ありません、お父様、お母様。ずっと、我がままばかり言って……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_x2634004.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「いやさ、いろいろパパたちも考えたんだよ。分家の血筋が絶えると困るっていうか、本家の人が来ちゃうんだよ。そうすると、瑞穂は本家の人に強引に取られちゃうんだ」
[p]
[voice storage="data13/ボイス/v_y3334003.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「瑞鳳流日舞は、そこで絶えることになってしまいます。本家の方と結婚ということになると、芸事に費やす時間など与えてはもらえませんし」
[p]
[voice storage="data13/ボイス/v_asa34140.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、ずいほう……ですか？　どうやって書くんでしょう」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_x2634005.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「瑞々しい鳳凰って書くんだよ。分家の家紋は、花を背にして羽を広げる鳳凰なんだ」
[p]
[voice storage="data13/ボイス/v_x2634006.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「ちなみに君たちが泊まった旅館は『鳳翔』っていう。花之宮分家の御用達だから、タオルに家紋とか入ってたはずだけど」綺麗な柄だなと思っていたけど、家紋だったのか……鳳凰、フェニックス。響きがかっこいいな。
[p]
[voice storage="data13/ボイス/v_y3334004.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「遊星さんは大蔵家の方ですし、本家の使う旅館にするべきかという議論もありましたが……分家の娘が婚約するのだから、ということになって」
[p]
[voice storage="data13/ボイス/v_asa34141.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本家と分家の関係は、厳格なものなんですね……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
話を聞いていると、分家は本家に従うものというのが基本みたいだ。杉村家はおそらく、両方を補佐する家……ヒエラルキーのピラミッドが想像出来てくる。
[p]
[voice storage="data13/ボイス/v_x2634007.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「んで、話は変わるけど。言っちゃうと、うちの子ってマジ天才なんだ」
[p]
[voice storage="data13/ボイス/v_x2634008.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「親の私が言うのもなんだけど、なんでも水みたいに吸収しちゃうんだよね。器用貧乏ならぬ、器用富豪だよ」
[p]
[voice storage="data12/ボイス/v_miz34104.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お、お父様……そんなにべた褒めしないでください、いつもそんなことおっしゃらないのに」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_y3334005.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「あえて若者言葉を使うのもやめてください。何が『マジ』ですか、こちらが『マジですか』と言いたくなります」
[p]
[voice storage="data13/ボイス/v_x2634009.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「私はマジで遊星くんに恋する五秒前だよ……っていうのは冗談だけど、君、ほんと綺麗だなぁ。１０年稽古したら、たぶん私を超える役者になるよ」キラキラした目で見つめられる。何というか、想像していた、ザ・華族というお父さんでは全然ない。
[p]
[voice storage="data13/ボイス/v_asa34142.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんな……私は舞踊の心得はありませんし、お父様のようにはとてもとても……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_x2634010.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「ああどうしよう、キュンキュンする。まーちゃん、さっきから私のことお義父様だって。やばいよ、口角が上がって元に戻んないよ」
[p]
[voice storage="data13/ボイス/v_y3334006.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「まーちゃんやめ。と言いたいけどまあいいか、あっちゃんもまだ来てないし。こほん」瑞穂のお母さんも、お父さんと同じようにフランクな素顔を隠し持っているようだった。きりっとした美貌で隠していた、心を柔らかくするような笑顔を見せる。
[p]
[playbgm storage="data1/音楽/bgm12.ogg"]
[voice storage="data13/ボイス/v_y3334007.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「遊星くん、ありがとう。うちのへーちゃんがこんなに喜んでるの、久しぶりに見たわ」
[p]
[voice storage="data12/ボイス/v_miz34105.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お二人は相変わらずですね……いつまで新婚気分なんですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_x2634011.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「ときめきを忘れたら、芸も色気を失ってしまうからねえ。ねえ、まーちゃん」
[p]
[voice storage="data13/ボイス/v_y3334008.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「それにしても、瑞穂が言ってた通りね。こんな綺麗な子、お父さん以外で初めて見たわ」お母さんがつれないので、お父さんは切ない顔でお茶を啜る。こういう両親の関係っていいな……見ていると、瑞穂が温かい家庭で育ったことがよく分かる。
[p]
[voice storage="data12/ボイス/v_miz34106.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「初めは女の子だと思ってたくらいだから……でもいろいろあって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_x2634012.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「いいねえ、青春だね。私と正子はね、日舞の稽古場で出会ったんだよ。私は招待された講師で、正子は習いに来てたんだ」
[p]
[voice storage="data13/ボイス/v_asa34143.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お母様も日舞をしていらしたんですね……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_x2634013.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「若き宗家と、習い事に来た良家の令嬢の恋だよ。それなりに騒ぎにはなったんだけどね」
[p]
[voice storage="data12/ボイス/v_miz34107.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「騒ぎ……お父様とお母様の交際に、何か支障があったんですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_x2634014.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「私は自由に結婚が出来る立場じゃなかったんだ。もとは、とある家の令嬢と婚約していてね」
[p]
[voice storage="data13/ボイス/v_x2634015.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「正子も旧華族の血を引いているけど、家格というやつが、元婚約者の方が上だった。それだけの理由で、随分と色々言われたよ」
[p]
[voice storage="data13/ボイス/v_y3334009.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「男の子が生まれないことでも、チクチクと言われましたね……もう、いい思い出ですが」
[p]
[voice storage="data12/ボイス/v_miz34108.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お父様とお母様に、そんなことが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
瑞穂はしゅんとしてしまうけれど、二人は笑っていた。そう、正子さんの言うとおり、今では笑って話せることなのだろう。
[p]
[voice storage="data13/ボイス/v_y3334010.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「いいのよ、あなたが一生一人なんてことにならなくて、私たちは本当に安心しているから」
[p]
[voice storage="data13/ボイス/v_x2634016.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「娘が幸せなら、それでいいよ。大蔵くんなら、本家への名前の通りもいいし……」
[p]
[voice storage="data12/ボイス/v_y3434001.ogg"]
[cm]
[font color="#99ccff"]あっちゃん＠？[/font][r]「それはどうでしょうか」
[p]
[stopbgm]
[playse storage="data12/効果音/se850.ogg" channel="1"]
[voice storage="data12/ボイス/v_miz34109.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、あっちゃん、お久しぶり……元気そうね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[playbgm storage="data1/音楽/bgm22.ogg"]
襖を威勢よく開けて姿を見せたのは、正月だというのにセーラー服に身を包んだ少女だった。その視線は鋭く、見るもの全てを威圧するような力がある。黒くて真っ直ぐな髪に、大和撫子然とした容貌……瑞穂と姉妹だと言っても過言でないほど似てる。彼女が、瑞穂の言っていた『あっちゃん』らしい。
[p]
[stopse channel="1"]
[voice storage="data12/ボイス/v_y3434002.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「久しぶりですね、瑞穂。関東にかぶれて悪い虫を拾ってきたと聞きましたが……その男は一体どこですか」
[p]
[voice storage="data13/ボイス/v_asa34144.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい……私が、いえ、僕が大蔵遊星です」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_y3434003.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「あなたは男性ですか？　違いますよね。私はからかわれるのがとても嫌いです」
[p]
[voice storage="data13/ボイス/v_x2634017.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「いや、その子は本当に男の子なんですよ。証拠を見せるためなら、脱ぐこともいとわないと言ってくれてる。そうだよねえ、遊星くん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_miz34110.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「なっ……ゆ、遊星さんはみんなの前では脱ぎません！　お屋敷の中だけです！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_y3434004.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「なんですって……？　瑞穂、桜小路家の屋敷に滞在していると聞いていましたが……」
[p]
[voice storage="data12/ボイス/v_y3434005.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「そこの男は、女装をして、女性だけの家でのうのうと過ごしているのですか？」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa34145.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい……申し訳ありません、私的な事情で……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_y3434006.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「事情があったら女装をしていいのですか？　それなら宣戦布告をしたら攻撃していいということになりますね。あなたは鬼畜米英ですか？」
[p]
[voice storage="data12/ボイス/v_miz34111.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっちゃん、今は私たちを守ってくれてる国なんだから、そんなこと言っちゃ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_y3434007.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「まだ西洋にかぶれて列強に魂を売っているのですね……嘆かわしい。忠君愛国、撃ちてしやまん。欲しがりません勝つまでは。あの地の底を這いずる日々を忘れたのですか？」
[p]
[voice storage="data13/ボイス/v_x2634018.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「え、えーと……本家のお嬢さんだから言いづらかったんだけど、その時はまだお生まれになっていないよね？」
[p]
[voice storage="data12/ボイス/v_y3434008.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「生まれていない時分の屈辱は忘れろと？　これだから、これだからあなたたちは……平気でハンバーガーなどという西洋化の進む食べ物を食し、華美な服装にうつつを抜かすのです」
[p]
[voice storage="data12/ボイス/v_miz34112.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん、あっちゃんがセーラー服を着てるのは質素をモットーとしているからだと分かってる。でもね、今は平成なの。戦争があったのは昭和の話なのよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_y3434009.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「お黙りなさい！」
[p]
[playbgm storage="data1/音楽/bgm20.ogg"]
[voice storage="data12/ボイス/v_miz34113.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「きゃっ……ゆ、遊星さん、どうしよう……あっちゃん、話を聞いてくれない……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_y3434010.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「何を甘えているのです！　そんな男女に頼ろうと言うのですか！」
[p]
[voice storage="data13/ボイス/v_asa34146.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わ、私は……こんな格好をしていますが、中途半端な気持ちじゃありません！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_y3334011.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「そうです、女装は特に悪いことではありません。ここにいる当家の主も、毎日のように白粉を塗り、女形として舞台に立っているのですから」
[p]
[voice storage="data12/ボイス/v_y3434011.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「お黙りなさい！」
[p]
[fx kind="effect" motion="フラッシュ点滅"]
[playse storage="data5/効果音/se125.ogg" channel="1"]
[voice storage="data13/ボイス/v_y3334012.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「きゃっ……ど、どうしようへーちゃん、私でもあっちゃんを止められない……」
[p]
[stopse channel="1"]
お母さんも瑞穂と同じく、あっちゃんには弱いようだった。僕だって弱いよ。
[p]
[fx kind="effect" motion="def"]
[voice storage="data13/ボイス/v_x2634019.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「遊星くんのことを、どうすれば本家に認めてもらえるのかな？」
[p]
[voice storage="data12/ボイス/v_y3434012.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「そうですね。女装をしているだけでも、言語道断の軟弱者とそしりたいところですが」
[p]
[voice storage="data13/ボイス/v_asa34147.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「す、すみません……平手打ちをされるくらいの覚悟で来ました」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_y3434013.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「良い心構えですね。そこになおれ！　歯を食いしばりなさい！」
[p]
[voice storage="data12/ボイス/v_miz34114.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だ、だめぇっ！　どうしてもって言うなら、遊星さんの代わりに私を叩いて！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_y3434014.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「確かに今のは売り言葉に買い言葉でした。平手打ちなんて生ぬるいですね、竹刀を持ってきてください」
[p]
[voice storage="data12/ボイス/v_hok34084.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「いけませんお嬢様、これから進学を控えている大事な時期に竹刀沙汰などと」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data12/ボイス/v_y3434015.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「あなたは……そうですか、帰国していたんですね。どうしてこう杉村家は、海外に行きたがるのです。例外なく頭がおかしくなって帰ってくるし……あぁっ、もう！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_hok34085.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「そのことについては平身低頭で許しを乞いましょう。私の従姉も、こんなところで主人に叱責されているとは夢にも思わないでしょうし」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data12/ボイス/v_miz34115.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっちゃん、このちゃんって家にいるの？　北斗も久しぶりに会いたいよね、出来るなら」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_y3434016.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「彼女は私の両親に同行して出ています。瑞穂のことを幼い頃から知っている私が、見届け人の役を果たすことになりました」
[p]
[voice storage="data12/ボイス/v_y3434017.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「大蔵さん、申し訳ありませんが、元日ですので大目に見てください」
[p]
[voice storage="data13/ボイス/v_asa34148.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……は、はい……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
『この男』とか『男女』って言ってたあっちゃんが、僕のことを名字で呼んだ。彼女は家のことにおいては礼を尽くす人のようだ。
[p]
[playbgm storage="data1/音楽/bgm22.ogg"]
[voice storage="data12/ボイス/v_y3434018.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「婚約ということになれば、花之宮と大蔵の間で本格的に結婚に向けて話が進むでしょう。しかし、まだ二人は学生の身分です」
[p]
[voice storage="data12/ボイス/v_y3434019.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「ですから、すぐに結婚して、分家の後継者問題を解決するというわけにはいきません。しかし私が大蔵遊星を認めれば、本家から瑞穂に対して結婚を強いることは無くなります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_x2634020.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「そういうことになるか。ここはぜひ、遊星くんに頑張ってもらわないと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_y3334013.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「見せてあげてください、瑞穂を射止めたあなたの実力を」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34149.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、何でも言ってください。認めてもらえるなら、僕はどんなことでもします」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_y3434020.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「そうですね。私が見せて欲しいのは、日本男児として……いえ、そんな言葉さえ似つかわしくないのはどうかと思いますが。大和撫子とでも言えというんですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34150.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ……それはあなたと瑞穂と、お母さんみたいな麗しい女性に対して言うことで……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_y3434021.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「お、おためごかしが上手ですね……大蔵遊星。その甘言で瑞穂を……世間知らずなこの子に何をしたのです！」
[p]
[voice storage="data12/ボイス/v_miz34116.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんのことを悪く言わないで！　それに私はあっちゃんより世間のことを理解してるから！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
もっともな言い分だ、という空気が流れる。『あっちゃん』はそれに気づいていたが、特に不快そうにせず話を続けた。世間などどうでもいい、と言わんばかりだ。
[p]
[voice storage="data12/ボイス/v_y3434022.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「瑞穂が弓をたしなんでいるのは知っていますか？　私も剣を修めています。花之宮の女性には、武道は求められていないのですが、個人的な志向です」
[p]
[voice storage="data12/ボイス/v_y3434023.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「女性は男性に守られるもの、とは私は思っていませんが。女装をしている軟弱なあなたが、これから瑞穂を守り通せるのか。私はそこを最も案じています」
[p]
[voice storage="data12/ボイス/v_miz34117.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……も、もしかして。そんなこと、急に言われても出来るわけ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
瑞穂が急に慌て始める。それをあっちゃんは片手を上げて制すると、言葉を続けた。
[p]
[voice storage="data12/ボイス/v_y3434024.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「ですので、瑞穂より武において優れている、あるいは匹敵することを証明してみせてください」
[p]
[layopt layer=1 page=fore visible=false]
あっちゃんはそう言うと、すぅ、と息を吸い込む。そして、女の子なのに胸をドンと叩いて、僕らを鼓舞するように大きな声を張り上げた。
[p]
[stopbgm]
[voice storage="data12/ボイス/v_y3434025.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「さあ、弓を取れ！　日本男児たるもの、その熱き血潮をたぎらせて、憎き敵を射抜く討ち手とならん！」
[p]
[fx kind="ef02" file="effect/集中線1"]
[playbgm storage="data1/音楽/bgm33.ogg"]
[voice storage="data12/ボイス/v_y3434026.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「旭日の旗の元に立ち上がれ、勇敢なる戦士よ！　人心を惑わす殻を脱ぎ捨て、我が国に生まれた誇りを取り戻せよ！」
[p]
[voice storage="data12/ボイス/v_y3434027.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「乾坤一擲、神君より賜りし尽忠の矢、一命賭して引き絞り、並び立つ西欧列強を射つべし射つべし射つべし！」
[p]
[voice storage="data12/ボイス/v_miz34118.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ああ……またあっちゃんが愛国心に目覚めちゃってる。ごめんね、いつもこうだから」
[p]
[fx kind="ef02" show="false"]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_y3334014.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「いつも全力なんですよ、本家の方々は。もっと肩の力を抜いた方がいいと思わない？　遊星くん」
[p]
[voice storage="data13/ボイス/v_asa34151.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「人心を惑わす殻……と言われると、ちょっと反論できないところもあります」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_y3434028.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「叔父様の差し金でしょう？　周到な叔父は、瑞穂の婿取りと後継者の条件を備える人物として、大蔵遊星に期待しているのです。違いますか？」
[p]
[voice storage="data13/ボイス/v_x2634021.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「それもあるけれど。この格好で遊星くんが来てくれたら、『ああ』って納得できるだろう？　誰がこの子と同じように、瑞穂の心を開けるのかって」
[p]
[voice storage="data12/ボイス/v_y3434029.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「それは一理あるかもしれませんね。会う前はただ軟弱と思っていましたが、本当に女性にしか見えないのでどうしようかと思っていたところです」
[p]
[playbgm storage="data1/音楽/bgm22.ogg"]
[voice storage="data12/ボイス/v_miz34119.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「良かった……あっちゃんも分かってくれると思ってた。遊星さんが女装しているときは朝日っていうの。覚えておいてね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_y3434030.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「朝日……私と、音が一文字被っていますね。では、あなたもあっちゃんではないですか？」
[p]
[voice storage="data13/ボイス/v_asa34152.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「奇遇ですね、僕たちってもしかして、ゆっくり話したら気が合うのかも……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_y3434031.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「お黙りなさい！」
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa34153.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「きゃっ……ご、ごめんなさい、女の子みたいな驚き方してすみません、もうしません」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_y3434032.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「いきなり気が合うなんて言わないでください。私はあなたの敵なのですよ？　簡単に味方にされては困ります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
きっぱりと言うと、彼女は黒い髪をしゃなりと翻して、すたすたと出て行ってしまう。
[p]
[voice storage="data12/ボイス/v_miz34120.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「今日弓を始めて、的に当てるなんて……あっちゃんは本当に無茶を言うんだから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34154.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの……瑞穂、弓は得意なんだよね？　それなら、教えてもらってもいいかな」
[p]
[fx kind="effect" motion="def"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_x2634022.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「おおっ、あの愛国娘に動じてない。いいねいいね、逸材だね。遊星くん、惚れ惚れするような強心臓だね」
[p]
[voice storage="data13/ボイス/v_y3334015.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「本当に気に入ったのね、遊星くんのこと……男なんて誰でも一緒とか言って、瑞穂の婿は血筋で決めるとか言っていたのに」
[p]
[voice storage="data13/ボイス/v_x2634023.ogg"]
[cm]
[font color="#99ccff"]花之宮平八郎[/font][r]「そ、それは言わないでよお母さん……私だって本家からの縁組を断り続けるのも大変なんだよ？　それを言ったら、あっちゃんも大変だろうけど」
[p]
[voice storage="data13/ボイス/v_y3334016.ogg"]
[cm]
[font color="#99ccff"]花之宮正子[/font][r]「そうね……でも、いい人が見つかったみたいよ。今は帰省してるけど、あの子も関東に行ってるでしょう？」
[p]
[voice storage="data12/ボイス/v_miz34121.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「関東は花之宮の女の子にとって、新しい出会いがある場所なのよ。うん、きっとそう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
嬉しそうな瑞穂を見ていると照れくさかったけれど、僕は弓ってどうやって射つんだろうと、今から想像をめぐらせていた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data12/画像/bg/bg63as.png"]
花之宮本家から歩いてそう遠くない場所に、弓道場があった。こっちは分家の持ち物……と、厳密に区分されているらしい。
[p]
[playbgm storage="data1/音楽/bgm04.ogg"]
やんごとなき血筋の伝統を重んじる本家では、武道は推奨されないそうだ。戦は武家に任せておくというのが、今も昔も公家のありかたなのだろう。弓を射るときに着るべき服では全く無いけれど、僕は北斗さんの持ってきたメイド服を着せられていた。
[p]
[voice storage="data12/ボイス/v_hok34086.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「君にとって戦闘服といえばメイド服だからね。心配しないで、胸当ての部分を強化してあるから」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data13/ボイス/v_asa34155.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はぁ……いいんでしょうか、こんな格好で厳かな場所に入って」
[p]
[position layer=6 page=fore left=$c_left top=0]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[position layer=7 page=fore left=$c_right top=0]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
審査員ともいえる黒髪の少女は、僕のことを見ても特に機嫌を害した様子はなかった。弓道着が無いっていう事情は分かってくれてるみたいだ。
[p]
[voice storage="data12/ボイス/v_y3434033.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「すぐに当てられるはずはありませんから、練習が済んだら呼んでください。５射中１本でも当てられたら、私のお墨付きを出しましょう」５回中、一回でも当てればいい……数字だけ見れば、難しくなさそうだと思ってしまうけど……。
[p]
[voice storage="data12/ボイス/v_hok34087.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「まず、まともに射るだけでも練習が必要だ。初めに瑞穂お嬢様の型を見せてもらうといい」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data13/ボイス/v_asa34156.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、北斗さん。１本でも当てるのは難しいんでしょうか」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_hok34088.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「通常なら、弓を引くまで早くてひと月はかかる。１本当てられるなら、型がしっかりしていれば段位を取れるよ」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data13/ボイス/v_asa34157.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そうなんですか……それは難しいですね。よーし、頑張らないと」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_hok34089.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「その意気だよ。当たればもちろん文句なしだけど、姿勢を見せるのが大事だ。本家の機嫌を取っているみたいで、申し訳ないけれど」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data13/ボイス/v_asa34158.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、面白そう……って言うと不謹慎ですけど。今、わくわくしてるんです。矢を飛ばしてあの的に当てたら、気持ちいいだろうなって」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_hok34090.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ああ……いらっしゃったね。久しぶりに見るけれど、全くブランクを感じさせない。流石は瑞穂お嬢様だ」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
更衣室から瑞穂が二本の弓を持って出てくる。その姿を見て、僕はしばらく瞬きをすることを忘れてしまった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[image layer=0 page=back storage="data12/画像/ev_after/miz32a.png"]
[facehide]
弓道は弓を引くだけだと思っていたけれど、それは違っていた。射つまで、射ったあと、全ての動作が、先人の研鑽の末に成り立っている。
[p]
[fx kind="ef01" file="effect/フラッシュ" show="true"]
[playse storage="data5/効果音/se022.ogg" channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg63as.png"]
瑞穂が座した状態から立ち上がって、弓を引き、そして放つ。僕は瞬きもせずに、その姿に見とれていた。
[p]
[fx kind="ef01" file="none"]
[stopse channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz32a.png"]
飛んでいった矢が、的の中心に近いところに当たる。残心していた瑞穂は、しばらく間を置いてから再び矢を番えて、的に鋭くも静かな眼光を向ける。
[p]
[layopt layer=0 page=back visible=false]
[fx kind="ef01" file="effect/フラッシュ" show="true"]
[playse storage="data5/効果音/se022.ogg" channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg63as.png"]
[fx kind="ef01" file="none"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_miz34122.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「っ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[faceimg show="true"]
放った矢はぎりぎり、的の端に突き刺さる。瑞穂ほどの腕があっても、矢を放つ瞬間の力のバランスは、完璧に安定させられないようだった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz31a.png"]
[voice storage="data12/ボイス/v_hok34091.ogg"]
[font color="#99ccff"]杉村北斗[/font][r]「これで１０本中８本……瑞穂お嬢様、腕に鈍りはないようですね」
[p]
[facehide]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz31b.png"]
[voice storage="data12/ボイス/v_miz34123.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ……でも、もう腕が疲れてきちゃった。皆中させるつもりだったけど、離れが乱れてしまって」
[p]
[voice storage="data13/ボイス/v_asa34159.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「凄い……すごいよ瑞穂、こんな特技を隠してたの？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34124.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「隠してたというか、弓道場には向こうでも通ってたのよ。遊星さんとはご一緒する機会がなかっただけで」
[p]
[voice storage="data12/ボイス/v_miz34125.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「秋になってからしばらく射ってなかったから、大丈夫かなと思ってたんだけど。こういうことって、身体が覚えてるのね」
[p]
[voice storage="data12/ボイス/v_hok34092.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「朝日、とりあえず当てるというのも大事だけど、事前の動作もちゃんと見ていたかい？」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data12/ボイス/v_miz34126.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「まず、弓を持たずに私と同じ動きをしてみましょうか。矢を番えると危ないから」
[p]
[voice storage="data13/ボイス/v_asa34160.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、お願い」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg63as.png"]
[faceimg show="true"]
僕は北斗さんに弓を渡してもらう……すごく長くて、油断すると床に当たりそうになる。
[p]
[voice storage="data12/ボイス/v_hok34093.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「重心はこう……うん、そう。飲み込みがいいね、朝日は」
[p]
[position layer=7 page=fore left=$center top=0]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data13/ボイス/v_asa34161.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_hok34094.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「そう、そうやって弓を持つのが執り弓の姿勢だよ。『射法八節』といって……」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=7 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data12/画像/bg/bg63as.png"]
北斗さんと瑞穂に弓道のいろはを教わっていく。弓を実際に引くまでの作法……的の方を向いて弓を構えるまでのステップをマスターしていく。
[p]
[playbgm storage="data1/音楽/bgm50.ogg"]
[voice storage="data13/ボイス/v_asa34162.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「北斗さん、そろそろ弦を引いてみてもいいですか？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_hok34095.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「え、えーと……あまりに飲み込みが早いから、どうしようかと思っていたんだ。まだ徒手練習を三回しただけなのに……」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=7 page=fore visible=false]
[image layer=0 page=back storage="data12/画像/ev_after/miz31a.png"]
[facehide]
[voice storage="data12/ボイス/v_miz34127.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日はやっぱり何でも出来るのね……そういうところも、私が共感を覚えたところなのかも」
[p]
[voice storage="data13/ボイス/v_asa34163.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そうかなぁ……あ、メイド服だから『朝日』になってるね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34128.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「その服で弓の練習をしてるところ、凛々しくていいと思う。私、他の子が弓を引くのを見てるのも好きだから」
[p]
[voice storage="data12/ボイス/v_hok34096.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「少女たちが一心に的をにらむ姿……麗しいですね。胴着の匂いが多少きついということを除けば」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data13/ボイス/v_asa34164.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それはいけないですね、ちゃんと毎日お洗濯しないと」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34129.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふっ……メイド服で弓を射つ人って、朝日が初めてだと思う。胸、ちゃんとプロテクターが入ってるの？　柔らかそうに見えるけど……」
[p]
[voice storage="data12/ボイス/v_hok34097.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「はっ、私が１０分ほどで編みこみましたので、しっかりと。もし弦で弾いても、パッドがずれることもないでしょう」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
北斗さんは縫製においてはすごく有能なんだな。他の技術も身に付いているし、実はというか、元から凄い人だ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg63as.png"]
[faceimg show="true"]
弓道場に来てから３時間。お昼の休憩を挟んで、僕はついに弓を引かせてもらえることになった。弓を持って的の方に進み出て、射つ位置で正座をする。そして『膝を生かし』『揖』をして、『腰を切る』。教えてもらった動作通りにすると、瑞穂と北斗さんが小さく頷く。僕は的に対して直角に横を向いて座り、想像上の矢を番えて立ち上がる。首を的に向けて、射つ体勢を整える……そして。僕は弦の状態を確かめてから、イメージした矢が水平を保つように留意しながら、ぐいっと弦を引いた。
[p]
[voice storage="data13/ボイス/v_asa34165.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……っ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
耳や胸を弾かないようにするだけでも必死だった。僕の放った想像上の矢は、途中で地面に突き立つ……まっすぐなんて飛ぶわけがない。
[p]
[voice storage="data12/ボイス/v_hok34098.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「やはり……素引きの一度目でこれほど上手くいくなんて。才能は気づかないところに眠っているものだね」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data13/ボイス/v_asa34166.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……そ、そんな。私は、普通に弓を引いただけで……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=7 page=fore visible=false]
[image layer=0 page=back storage="data12/画像/ev_after/miz31a.png"]
[facehide]
[voice storage="data12/ボイス/v_miz34130.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「その普通がどれだけ難しいか……凄いよね、朝日は」
[p]
[voice storage="data12/ボイス/v_hok34099.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「瑞穂お嬢様も、一日で辿りついたのは、素引きまででしたね。一週間で射っていらっしゃいましたが」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data13/ボイス/v_asa34167.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「普通は一ヶ月かかるんですよね。あ……でも僕、一日で射とうとしてるんだ。それって現実に出来るのかな？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_hok34100.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「もう弓を引いてしまったし、後は前に飛ばすだけだよ。慣れないうちは近くで見るのも勇気が必要だけど、朝日にはそれもないしね」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data12/ボイス/v_miz34131.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日には危険を回避する感覚っていうのがあるみたい。身体の使い方も、普通の初心者の人よりこなれてるっていうか……」
[p]
[voice storage="data13/ボイス/v_asa34168.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは先生がいいからだよ。１本、１本当てれば……北斗さん、矢を番えてみてもいいですか？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_hok34101.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「矢を番えると、今までよりずっと危険になる。気を引き締めてね」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data12/ボイス/v_miz34132.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「その前に、いったんお茶にしましょうか。進みが早いから、区切りもあっという間ね」
[p]
[voice storage="data13/ボイス/v_asa34169.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はーい。それじゃ、私がお茶を淹れるね。給湯室はあるのかな？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg63as.png"]
[faceimg show="true"]
ティータイムを挟んで、瑞穂が最後に弓を射る手本を見せてくれる。僕は一挙手一投足を見逃さないよう、彼女の動きに注目する。
[p]
[voice storage="data12/ボイス/v_miz34133.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……っ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[fx kind="ef01" file="effect/フラッシュ"]
[playse storage="data5/効果音/se022.ogg" channel="1"]
[cm]
[image layer=0 page=back storage="data12/画像/bg/bg63as.png"]
[fx kind="ef01" file="none"]
[stopse channel="1"]
瑞穂の放った渾身の矢は、的から少しだけずれた位置に突き立った。鏃が風を切る音が心地よく耳に残る。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz31a.png"]
[facehide]
[voice storage="data12/ボイス/v_miz34134.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぅ……日差しが暖かくなってきたから、汗ばんできちゃった……ごめんなさい、見苦しくて」
[p]
[voice storage="data13/ボイス/v_asa34170.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん、そんなことないよ。瑞穂にこういうかっこいい一面があったんだって、さっきからドキドキしっぱなしだから」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_hok34102.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「つまり普段は……おっと、揚げ足取りはいけないね。お嬢様はいつでも完璧で、優雅でいらっしゃる」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data12/ボイス/v_miz34135.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「緊張感がないことを言うみたいだけど……朝日と一緒に練習できて、すごく楽しい。今までで一番」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz31b.png"]
僕も気持ちは同じだった。まだ一本も矢を放ってはいないのに、気持ちは満ち足りている。好きな人のために頑張るっていうのは、こんな気持ちになるものなんだ……必死で、前しか見えなくて。それこそ矢のように真っ直ぐで……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg30f.png"]
けれど弓を引くまでは順調にこなせても、矢を的にめがけて飛ばすことは難しかった。
[p]
[playbgm storage="data1/音楽/bgm30.ogg"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg63as.png"]
[faceimg show="true"]
[voice storage="data13/ボイス/v_asa34171.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「……っ！」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[playse storage="data5/効果音/se022.ogg" channel="1"]
的の埋まった土山に矢が届き、突き立つ。飛距離だけはクリア出来た……けれど、狙いが定まってくれない。
[p]
[voice storage="data13/ボイス/v_asa34172.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はぁっ、はぁっ……す、すみません……体力がなくて……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_hok34103.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「無理もない……もう、５０度も弓を引いているんだ。距離も届いたことだし、そろそろ本番に備えて休んだ方が……」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data13/ボイス/v_asa34173.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいえ……まだ、当ってません。一回も当たってないものが、本番で当たるわけが……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=7 page=fore visible=false]
[image layer=0 page=back storage="data12/画像/ev_after/miz31a.png"]
[facehide]
[voice storage="data12/ボイス/v_miz34136.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「休んでいる間は、私の射型を見ていて……朝日なら、それだけでも練習になるはず。イメージトレーニングが重要なスポーツだから」瑞穂はそう言って、僕から少し離れた場所で弓を番える。僕は弓を北斗さんに渡し、床に座る……疲労は腕だけでなく、足にもきていた。
[p]
[fx kind="ef01" file="effect/フラッシュ"]
[playse storage="data5/効果音/se022.ogg" channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[fx kind="ef01" file="none"]
[image layer=0 page=back storage="data12/画像/bg/bg63as.png"]
[faceimg show="true"]
瑞穂の射ち方は本当に綺麗で、彼女も疲れが出ているのに、しっかりと的を得ていた。弓を番え、高く掲げてから引くまでの一連の動作に全く乱れがない。
[p]
[stopse channel="1"]
射ち終わったあと、残心する様子を見ていると、時間が止まったように感じる。静と動のギャップが、見ている僕にそんな錯覚を与える。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz32a.png"]
[facehide]
[voice storage="data12/ボイス/v_miz34137.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私もまだしっかり撃てるみたい。朝日、一緒に頑張ろうね」
[p]
[voice storage="data13/ボイス/v_asa34174.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん！」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_hok34104.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「見ているだけで、こちらも感化されますね……我らが大地の守護者よ、朝日に祝福と、必ず当たる矢を与え給え」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30f.png"]
[faceimg show="true"]
時間は刻一刻と流れていく。瑞穂のお手本を頭に叩きこんでから、僕の矢は幾度か、的のすぐ近くを射抜いた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30g.png"]
――そして、西の空がオレンジ色に染まり始めたころ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg63bs.png"]
[stopbgm]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se055.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa34175.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「っ……あ、当たった……！」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[playbgm storage="data1/音楽/bgm13.ogg"]
[stopse channel="1"]
[voice storage="data12/ボイス/v_hok34105.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「何ということだ……身体が熱い。不可能が可能に変わった！　みんな歌え、アゥワワワワワ！」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data13/ボイス/v_asa34176.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ……まだ一本ですから……それも、８０本射って一本ですよ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz31c.png"]
[facehide]
[voice storage="data12/ボイス/v_miz34138.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「その一本で、私はもう合格にしちゃいたいくらい……」身体のあちこちが、弓を幾度も引いたことで悲鳴を上げている。瑞穂はそれをわかっていて、泣きそうな顔をしていた。
[p]
[voice storage="data13/ボイス/v_asa34177.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん、ここまで来たら、あの人の前で当ててみせるよ。そうしなきゃいけないと思うから」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34139.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日……」
[p]
[voice storage="data12/ボイス/v_hok34106.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「この練習の過程だけで、遊星殿の強さは伝わるはずだ。それなのに……」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
北斗さんが悔しそうに言うと、長く席を外していた本家の少女と、お付きの侍女の人が二人姿を見せる。本家の少女が命じると、侍女二人が的に打ち込まれた矢を片付け始めた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[voice storage="data12/ボイス/v_y3434034.ogg"]
[font color="#99ccff"]あっちゃん[/font][r]「日が沈み始めたので、様子を見に来ました。準備が出来たら始めてください。１本でも当てたら、私は黙って負けを認めましょう」
[p]
[cm]
[image layer=0 page=back storage="data12/画像/bg/bg63bs.png"]
[faceimg show="true"]
[voice storage="data13/ボイス/v_asa34178.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「はい、分かりました……危ないかもしれませんから、少し離れていてください」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[stopbgm]
[voice storage="data12/ボイス/v_y3434035.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「自信があるようですね。大蔵遊星は経験者ではないはずですが……いいでしょう」少し冷え込んできたからか、セーラー服の少女はコートを着ていた。侍女たちも息が白く、思わず手をすりあわせてしまっている。僕はここに来るとき、瑞穂の手を握ったことを思い出す。それだけで、何度も弦を引いて感覚のなくなった指に熱が戻ってくる。弓を番えて、的を見据える。試合などでは甲乙二本の矢を交互に射つそうだけど、僕は一本だけで番えることを許してもらっていた。ぎりぎりと弦を引き、僕は今まで矢を飛ばしてきた軌道を考えながら、最後の狙いを定める……そして。
[p]
[voice storage="data13/ボイス/v_asa34179.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……っ！」
[p]
[fx kind="ef01" file="effect/フラッシュ"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[playse storage="data5/効果音/se021.ogg" channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[fx kind="ef01" file="none"]
[image layer=0 page=back storage="data12/画像/bg/bg63bs.png"]
[stopse channel="1"]
僕が放った矢は、三本目までが的の周囲に突き立っていた。どうしても狙いがそれて、的から外れたところに行ってしまう。
[p]
[playbgm storage="data1/音楽/bgm31.ogg"]
[playse storage="data5/効果音/se021.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa34180.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……くぅ……！」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
四本目の矢が、虚しく的の上に突き立つ。正座をした北斗さんが息を飲み、拳を握って俯いてしまう。当たった時のイメージをなぞっているはずなのに、上手くいかない。その焦りで、心臓が次第に高鳴り始める。
[p]
[stopse channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
最後の１本……それを外した時、僕は……。目の前が真っ暗になる。それはまるで、重圧が物理的な質量を持って前に立ちはだかっているようだった。たったの一本、それだけでいい。けれど、あと一本……それまでに当てなければいけなかったのに……。
[p]
[voice storage="data12/ボイス/v_miz34140.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日。私も一緒に射る。あっちゃん、いいでしょう？　試合と同じようにしても」
[p]
[facehide]
[stopbgm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg63bs.png"]
[voice storage="data12/ボイス/v_y3434036.ogg"]
[font color="#99ccff"]あっちゃん[/font][r]「良いでしょう。当てられるものなら、好きになさい」ありがとう、と瑞穂の声が聞こえた。彼女は僕の隣に来て、弓を構える……隣を見ると、視線を合わせてこう語りかけてくれた。（私と一緒に射ちましょう。一人でするより、その方が楽しいと思うから）
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz32b.png"]
[facehide]
僕は瑞穂と一緒に矢を番えて、的を見る。疲れきったはずの身体に、一度だけ、完璧なコンディションが戻ってくる。矢束を引いても、僕の矢は揺らぐことなく安定している。それは、瑞穂が隣に居てくれるから……。
[p]
[playse storage="data5/効果音/se124.ogg" channel="1"]
矢が指から離れるまでの数秒間、僕は時間の流れが極端に遅くなって感じた。ここだ、いや違う。その思考が星の数ほどめぐり、唯一の機会を探し出そうとする。
[p]
[playse storage="data5/効果音/se124.ogg" channel="1" vol="0" time="5000"]
[voice storage="data12/ボイス/v_miz34141.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「――っ！」
[p]
[voice storage="data13/ボイス/v_asa34181.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「――っ！」
[p]
[faceimg show="true"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[playse storage="data5/効果音/se021.ogg" channel="1"]
[image layer=0 page=back storage="data12/画像/bg/bg63bs.png"]
[voice storage="data12/ボイス/v_y3434037.ogg"]
[font color="#99ccff"]あっちゃん[/font][r]「――良しっ！」
[p]
[stopse channel="1"]
張り詰めた静寂が、凛とした張りのある声で破られる。全ての力を使い尽くして人形のようになった僕は、糸に操られるように顔を上げ、的の方向を見る。
[p]
[playbgm storage="data1/音楽/bgm12.ogg"]
[voice storage="data13/ボイス/v_asa34182.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
４度めまでは何をしても当たらないと思った矢が、的の真ん中に突き立っている。隣の瑞穂の的かと思ったけれど、そちらは真ん中より少しずれた位置に矢が突き立っていた。
[p]
[voice storage="data12/ボイス/v_y3434038.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「こほん……見事でした、大蔵遊星さん。この難題を、見事にやり遂げてみせるとは……」『良しっ！』という大きな声を出したのは、間違いなくこの人だった。その瞬間は、誰よりも嬉しそうだったと思う。けれど今は、少し頬を赤らめつつも、今まで通りの硬質な雰囲気に戻っている。笑顔になるのを我慢してるような、そんな顔をしていた。
[p]
[voice storage="data12/ボイス/v_y3434039.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「ですが、これからも難題は降りかかるでしょう。あなたがどんな出自かは伺いました……それにも、明確な答えが必要となります」僕は大蔵家当主の、妾腹の息子……望まれぬ子供。けれど、ずっとそのままでも居られなくなってきた。
[p]
[voice storage="data12/ボイス/v_y3434040.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「私はただ思いつきで弓を射たせたわけではありません。服作りだろうが何だろうが、乾坤一擲です。一本では折れる矢でも、三本では……」
[p]
[voice storage="data12/ボイス/v_hok34107.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「お嬢様、その例えは武家に由来するものになりますが……」
[p]
[image layer=7 page=fore storage="data9/立ち絵/北斗/hok_s_1_0_03.png"]
[voice storage="data12/ボイス/v_y3434041.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「お黙りなさい。三本の矢が折れないのは公家でも同じです。この矢は一本でも折れそうにありませんが」ジュラルミンで出来た矢だから、確かにそう簡単には折れない。それよりも、僕には彼女が冗談を言ったことが意外だった。
[p]
[voice storage="data12/ボイス/v_y3434042.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「では、冷えてきましたから、私は家に戻ります。あなたたちも暖かくして……いえ、二人で仲良くしろということではなくてですね」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz31d.png"]
[facehide]
[voice storage="data12/ボイス/v_miz34142.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん、わかってる。ありがとう、あっちゃん……」
[p]
[voice storage="data12/ボイス/v_y3434043.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「私も初めから、敵になるつもりはありませんでしたが。大蔵さんを見ていると、どうも心配になって……」
[p]
[voice storage="data12/ボイス/v_miz34143.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「素敵な人でしょう？　不可能を可能に変えるって、北斗も言ってた。私もそのとおりだと思う」
[p]
[voice storage="data12/ボイス/v_y3434044.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「瑞穂の顔を見れば、どんな人かは分かりますよ。私もそれほど、唐変木では無いつもりです」
[p]
[voice storage="data12/ボイス/v_miz34144.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……そうだよね。あっちゃんはそういうこと、分かる人だもんね……」
[p]
[voice storage="data12/ボイス/v_y3434045.ogg"]
[cm]
[font color="#99ccff"]あっちゃん[/font][r]「久しぶりに会えて嬉しかった。瑞穂、末永く幸せになさい」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg63bs.png"]
[faceimg show="true"]
最後に一言だけ、本当に短い間だけ素直に再会を喜ぶと、『あっちゃん』は侍女を伴って弓道場をあとにした。
[p]
[voice storage="data13/ボイス/v_asa34183.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[cm]
[layopt layer=0 page=back visible=false]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[stopbgm]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se215.ogg" channel="1"]
[voice storage="data12/ボイス/v_miz34145.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんっ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[facehide]
緊張の糸が切れて、僕はその場でバランスを崩す。瑞穂と北斗さんが駆け寄ってきて支えてくれた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopse channel="1"]
そのまま身体に力が入らなくなる。自分でもどうしてなのか分かってるから、後のことは二人に任せようと思った。何をしてでも、瑞穂とのことを認めてもらいたかった。身体が限界を超えても、気が付かないくらいに。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopbgm]
懐かしいひとの夢を見たような気がする。けれど夢はいつの間にか終わっている。僕の頭は、柔らかくて温かいもので支えられている……そして、誰かが髪を撫でてくれている。夢を見た理由は、胸の中に仕舞いこんでおきたかった。お母様の膝の上を思い出したなんて、恋人にはとても言えない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[faceimg mode="auto" show="true"]
[image layer=0 page=back storage="data12/画像/bg/bg64cs.png"]
[voice storage="data13/ボイス/v_asa34184.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ん……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34146.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「良かった、目が覚めた。遊星さん、大丈夫？　私が誰だかわかる？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34185.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……ちゃんと分かってる。僕の好きな人……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[playbgm storage="data1/音楽/bgm41.ogg" vol="100"]
[voice storage="data12/ボイス/v_miz34147.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「えっ……ど、どうしたの？　やっぱり、まだ疲れが残って……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34186.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん、そうじゃなくて。最後の矢を射ったときに、そう思ってた」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa34187.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「当たり前すぎて気づかなかったんだけど……僕、一生懸命だったんだ。認めてもらうために」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34148.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ごめんなさい、そこまでの気持ちでいてくれたのに、私は気づかなくて……無責任に、楽しいなんて……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34188.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「楽しかったのは本当だよ。でもそれ以上に……僕は自分を、肯定されたかったんだと思う」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa34189.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕が瑞穂の婚約者として認められるには……曖昧だった自分の存在を、はっきりさせなきゃいけない」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_asa34190.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは難しいことで、望んじゃだめだと思ってた……でも、違ったんだ。それが今の僕にとって、一番大切なことだったんだ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
明るく生きたいと思っても、心はどこかで呪縛されていた。僕の生まれは死ぬまで変わりはしない。だけど……他の誰かと恋をして、共に生きようと思うのなら。そのままでいちゃいけないんだと、ようやく気がついた。だから認められたいと思った。どんな方法でもいい、瑞穂の隣に居る資格があると認めてくれる人を、ひとりでも増やしたかった。そうしなければいつか、瑞穂を不幸にしてしまうかもしれないから。
[p]
[voice storage="data12/ボイス/v_miz34149.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんは、私のために今日頑張ってくれた。ううん、いつだって私のために……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_miz34150.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私はどうしたら返せるのかな……あなたみたいな人にここまで愛してもらえるほど、私には価値なんてないのに……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34191.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「十分返してもらってるよ。ほら、膝枕してもらってるし……今日は一緒に弓を教えてくれた」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
ひとを好きになることにそれほど複雑な理由はなく、想いは気がつけば生まれて、変わることなくそこにあり続ける。いつが始まりだったのか。大切だと思ったから、自分もそうしたのか。その、繰り返しだったのか……。
[p]
[voice storage="data12/ボイス/v_miz34151.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「自分の好きなことを好きって言ってもらえることが、どれくらい嬉しいか。遊星さん、わかる？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34192.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……わかるよ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg32a.png"]
僕は心のなかで、デザインのことを話してもつれなかったりそなのことを思い出す。
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
ひどい兄かもしれないけれど……あの時分かってくれていたら。僕はその時、今くらいに嬉しいと思っていたのかもしれなくて。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[faceimg mode="manual"]
[image layer=0 page=back storage="data12/画像/bg/bg64cs.png"]
彼女の黒くて艶やかな髪が、僕の上に影を落とす。そして、離れていた僕らの顔と顔が近づき、距離が縮められていく……。
[p]
[voice storage="data12/ボイス/v_miz34152.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んっ……」
[p]
[facehide]
[voice storage="data13/ボイス/v_asa34193.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んん……」旅館の一室、ゆうべ二人で眠ったベッドの上で、僕らはキスを交わす。もう二度も身体を重ねたのに、その都度通じ合ったはずなのに。どうしてだろう、まだ足りないと思ってしまうのは。
[p]
[voice storage="data12/ボイス/v_miz34153.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ちゅっ……ん……あむっ。ん……んむ……」
[p]
[voice storage="data13/ボイス/v_asa34194.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちゅっ……んん。んむ……ふぁ……」唇を重ねて吸い合うだけでは足りずに、舌を出してからませる。疲れきっていたはずなのに、キスを求める気持ちが収まらない。
[p]
[voice storage="data12/ボイス/v_miz34154.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日……可愛い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[faceimg mode="auto" show="true"]
僕はまだかつらをつけてるんだ、ってその時気がつく。瑞穂の目に映る僕は、普段着ている女物の私服姿だった。
[p]
[voice storage="data12/ボイス/v_miz34155.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私と北斗で着替えさせてあげたの……汗をかいてたから。風邪をひいちゃうと思って……」
[p]
[voice storage="data13/ボイス/v_asa34195.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂に見られるのなら、いいよ。恥ずかしいところは見てないよね？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34156.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ちょっとだけ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34196.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……そ、そんな、寝てる間にそんなところまで……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34157.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だ、だって……そんなことも言っていられないし。大丈夫、北斗はちゃんと目隠ししてたから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
目隠しで出来るのかな……それはそれで凄い。でも恥ずかしいことに変わりはない。あんなところやこんなところまで、着替えの名目で見られてしまったんだ……。
[p]
[voice storage="data13/ボイス/v_asa34197.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「せめて着替えるまでは頑張ればよかった……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34158.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「え、ええと……こういうときは何て言えばいいのか……そうだ、お風呂に入ってさっぱりしましょう。そうしたら、気分もすっきりするから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34198.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……そうしようかな。そういえばすごいよね、ここのお風呂。露天なんて文化は日本ならではだけど、入ってみると開放感があって……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34159.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「きのうは遊星さんがいなくて寂しかった。せっかく、個室のお風呂なのに」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
瑞穂に言われて、かあっと顔が熱くなってしまう……今日の彼女はちょっと大胆だ。
[p]
[voice storage="data13/ボイス/v_asa34199.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本家の人には、認めてもらえたんだよね？　僕と瑞穂のこと」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34160.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ……末永く幸せにっていうのは、そういう意味しかないと思う。彼女は言ったことは違えない人だから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_miz34161.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だ、だから……お父様とお母様からも、一緒の部屋に泊まっていいって、お墨付きが……今後は何があっても、私と遊星さんの味方になるからって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
僕と瑞穂のことで大蔵の不興を買って、妨害される……それもなくはない。けれど大蔵と花之宮の間にいざこざがあって得をする人は誰もいない。あとは、お兄様……僕の生き方を、選んだ道を、彼に理解してもらわないといけない。僕はまだ大蔵の部品として見なされている……そのままでは、誰かを幸せにすることなんて出来ない。今日のように、自分が認められることを重ねていかなきゃ。
[p]
[voice storage="data12/ボイス/v_miz34162.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そろそろ、お風呂に入りましょうか。遊星さん、私と一緒でいい……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34200.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……そうだね。一緒に入ってもいいかな」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34163.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「かつら、お風呂に入る時は取った方がいいんじゃない？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34201.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「かつらを取るとその……考え方が男の子寄りになるっていうか……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34164.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あぁ……凄く悩ましい。朝日と一緒に女の子同士で楽しく入るのもいいし、遊星さんと……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_miz34165.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さん、疲れてる？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_asa34202.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、ううん……ちょっと休んだから、もう大丈夫。弓道で汗もかいたから、ウィッグは取ることにするね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
僕は少し緊張しながら、瑞穂の前でかつらを外した。瑞穂はじっと僕を見つめている……気恥ずかしいけれど、彼女は嫌がっていないことには安心出来た。
[p]
[voice storage="data12/ボイス/v_miz34166.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うーん……やっぱり髪を短くして、めいっぱい男の子らしくして、妹さんと一緒に歩いて……それで、ようやく男の人に見えるくらいね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_yus34001.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「まさにその現場を見られちゃったんだよね。ごめん、勘違いさせるようなことをして」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34167.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、あれは不幸な連鎖というか……もっとね、ゆっくりかつらを２時間くらいかけて外してくれたら、多分ショックは少なかったと思うの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_miz34168.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それで、妹さんと手を繋いでるっていうのも事前に知らせてもらって、えっと……他にもいろいろ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_miz34169.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だから……ご、ごめんなさい……私がもっと、遊星さんのことを信じてたら……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_yus34002.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いや、それなんだけどね。僕は見事にお兄さまの思うとおりに動いちゃったから……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_yus34003.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「たぶんお兄様は、ずっと僕のことに気づかなかったことを後悔していらっしゃったんだと思う」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data13/ボイス/v_yus34004.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それで、りそなに言って僕を男装させて……じゃなくて、大蔵遊星に戻らせた」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
そしてりそなは、男姿の僕を見たがっていて……そのまま一緒に過ごしたいと考える。お兄様はそこまで読んで、『りそなと遊星』の外出先までを把握した。そして桜屋敷のメイドさんを介して、『朝日』が町に出ていることを瑞穂の耳に入れる……本当に、電話だけで全てが事足りてしまう。
[p]
[voice storage="data12/ボイス/v_miz34170.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「その話を聞いてると、お兄さんって遊星さんと私のことに、焼き餅を焼いてた……っていうことにならない？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_yus34005.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「えっ……そ、そんなこと。お兄様が僕なんかに、そこまで懸想されるわけは……」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34171.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうとしか考えられないと思う。それは兄弟愛なのかしら……それとも、それ以上の執着？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_yus34006.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「えぇっ……ち、違うよ。だって僕、雌犬の子とか、愚かな弟っていつも言われてるんだよ？　お兄様にとって僕は、取るにたらない存在だよ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34172.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「取るにたらない、なんて。そうじゃないっていうこと、私たちみんな分かってるから。遊星さんがどれだけ支えになって、励みになってることか……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_miz34173.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんのお兄さんは、あなたを手元に置いておきたかったんだと思う。お兄さんにとっても、遊星さんはそういう存在だったと思うから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
僕も初めは、そうしようとした。兄に与えられた居場所しか知らなかったから。言葉の上で疎まれて、言われた通りにすることしか求められていないと思いこんでいた……けれど僕がそんな考え方をしていたから、真実が見えなかったんだとしたら。
[p]
[voice storage="data13/ボイス/v_yus34007.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「大人になったら、僕は……あのお兄様と、笑い合ったりすることが出来るのかな」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34174.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私もね、お父様とずっと話せなかった……結婚しろって言われてるうちは、逃げるしかなかったから。だってしたくないものはしたくないんだもの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_miz34175.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんが居なかったら、一生逃げまわってたかもしれない……そう思うとね、私がこうしていられるのって、全部遊星さんのおかげよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_yus34008.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕は瑞穂のことだけ考えていたけど、それは違ったんだって、京都に来てからずっと思ってる。僕ら二人だけの問題じゃないって」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34176.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうね……周りの人みんなが笑ってくれるのが一番いいと思う。遊星さん、私頑張りたい。あなたの家族に、婚約者だと認めてもらうために」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
僕の管理をしているのはお兄様……つまり、瑞穂はお兄様に認めてもらうって言っているのと同じだ。
[p]
[voice storage="data13/ボイス/v_yus34009.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だ、大丈夫かな……瑞穂、まだ僕以外の男の人は怖いよね？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34177.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私にとっては、お義兄さんになる人だもの。なんとか言葉を交わすことくらい出来ないと、遊星さんをあげるには頼りないって思われてしまうわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_miz34178.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっちゃんみたいに頑張って訴えかければ、きっと学院長代理も分かってくれると思う。うん、絶対そう！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_yus34010.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、あはは……うん、分かった。そういうことなら、僕も協力する。お兄様にちゃんと言わなきゃ、これからも学院に置いてくださいって」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34179.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ、もちろん！　誰も分からないくらい女装が完璧な人は、入学してもいいことにしましょう！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
瑞穂は勢い良く言ってから、しばらく固まって、思案顔になり、そして少し申し訳なさそうに指を突き合わせ始めた。
[p]
[voice storage="data12/ボイス/v_miz34180.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ごめんなさい、それはちょっと難しいかも。女子校なのに、それを覆すなんて……あぁっ、でも遊星さんが通えないなんて絶対間違ってる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_yus34011.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そこは……お願いしてみて、ダメだったら諦めるしかないのかな」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
お兄様がずっと黙っていてくれたら……それでも、僕はやっぱり、夢のためにみんなを騙してることになる。
[p]
[voice storage="data12/ボイス/v_miz34181.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうね……どれくらいうちの生徒のみんなが寛容なのか。それとも、花之宮の力で介入するべきなのか……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_miz34182.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お金の問題で解決するなら、一番簡単なんだけれど。それで言うことを聞いてくれなかった人はいないし」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_yus34012.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そうだね、お金で解決するなら……って、そういうものなのかな？」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34183.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お金にものを言わせて入学している人はいっぱいいるもの。学院の経営陣は、お金が大好きなはず。ええ、間違いないわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_miz34184.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「頑張って説得してみてだめだったら、お金で朝日を入学させます。これまで通り女の子として」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
それでお兄様を動かすことが出来たら、僕は何というか……遠回りをしていたのかな、って気分になる。いやいや、そもそも女装なんてお兄様にとって言語道断のはずだ。今だって怒りを抑えながら、正月の一族挨拶をしているに違いない。いやいやいや、あの素晴らしいお兄様は僕のことなんてそんなに気にされてないから、顔を見たら怒りを思い出されるくらいだろう。うん、きっとそんな感じだ。
[p]
[voice storage="data12/ボイス/v_miz34185.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「さて……結論も出たことだし、お風呂に入りましょうか。寒い中で露天風呂に入ると、気が引き締まるよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_yus34013.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あはは……瑞穂、すごく頼もしくなったね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34186.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ、だって朝日があんなに頑張ってくれたんだもの。私だって、出来る限りのことをするつもりよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data12/ボイス/v_miz34187.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「一緒に弓を引かせてもらった時に思ったの。ああ、朝日と全く同じ場所に打ち込めそう……って。二本の矢を受けて無事な人なんていないわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_yus34014.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だ、だめだよ？　お兄様に矢を打ち込んで物理的に解決しようとか、瑞穂に限ってそんなことは無いと思うけど」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
[voice storage="data12/ボイス/v_miz34188.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それくらいの気持ちじゃないと、怒ってるあの人に立ち向かえそうにないもの。怖いよね、朝日のお兄様」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
迫力という意味では、同年代の男性の中でも上位に位置するだろう。僕は怯えているというより、もう慣れてしまっているんだけど。……犬のような、というと言い方は悪いけど、僕はほんとに飼い犬みたいな気持ちで兄様の庇護を受けていたな、と思い出す。けれどそれはもう、遠い昔の話だった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
[playbgm storage="data1/音楽/bgm04.ogg" vol="100"]
[voice storage="data13/ボイス/v_yus34015.ogg"]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ひゃぁぁ、寒い！　ごめん、ちゃんとお湯をかけてから入るから！」
[p]
[facehide]
[playse storage="data5/効果音/se754.ogg" channel="1"]
さすがに冬場の露天は凍てつくように寒いので、僕は桶でお湯を掬って身体にかける。バスタオルが濡れて、身体にぴったりと貼り付いた。
[p]
[voice storage="data12/ボイス/v_miz34189.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふっ……朝日ったら、そんなに慌てて。心頭滅却すれば、冬場の空気もあたたかいよ？」
[p]
[playse storage="data5/効果音/se755.ogg" channel="2"]
[stopse channel="1"]
瑞穂は言葉通り、涼しい顔をしている……鳥肌も立ってない。彼女はゆっくり歩いてきて、タオルをしっかり押さえて露天風呂の岩を乗り越え、足からお湯をかけていく。
[p]
[voice storage="data13/ボイス/v_yus34016.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あはは……僕はまだ、瑞穂には全然かなわないな」
[p]
[voice storage="data12/ボイス/v_miz34190.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ご、ごめんなさい……っ、ひっくち」
[p]
[stopse channel="2"]
[voice storage="data13/ボイス/v_yus34017.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「えっ？　今のくしゃみ？」
[p]
[voice storage="data12/ボイス/v_miz34191.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あぁ……遊星さんに聞かれちゃった。私、くしゃみが変なの。恥ずかしいから聞かなかったことに……ひっくち」
[p]
[voice storage="data13/ボイス/v_yus34018.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「可愛いくしゃみだと思うよ。良かった、僕だけ寒がってたら情けない人みたいだし」
[p]
[voice storage="data12/ボイス/v_miz34192.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふっ……そんなこと絶対思わないから、安心して。こっちこそ、可愛いって思うくらいよ」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]

*REPLAY01
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr!=\"\""]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[fx kind="ef02" file="effect/集中線1" show="false"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[facehide]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[playbgm storage="data1/音楽/bgm04.ogg"]
[playse storage="data5/効果音/se754.ogg" channel="1" vol="0" loop="false" time="800"]
[playse storage="data5/効果音/se755.ogg" channel="2" vol="0" loop="false" time="800"]
[endif]
[qlie tag="savefilter" arg="1"]
[image layer=0 page=back storage="data12/画像/ev_after/miz35a.png"]
腰にタオルを巻いたままで湯船に浸かってはだめとあったけど、背に腹は変えられない。まだ僕は、瑞穂に男性の部分を見せることに抵抗があった。男性の部分って……他は女性なのか。それは世の中の全ての女性に対して失礼だ。かつらをつけてメイド服を着たくらいで、完璧だと思ってはいけない。
[p]
[voice storage="data12/ボイス/v_miz34193.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぅ……今日は大変だったね。あらためてお疲れ様、朝日」
[p]
[voice storage="data13/ボイス/v_yus34019.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん、瑞穂もね。ずっと隣で見ててくれて……そうじゃなかったら、たぶん矢が的に届かなかったよ」
[p]
[voice storage="data12/ボイス/v_miz34194.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「親に認めてもらうっていうのに、私だけお茶を飲んでゆっくりしてるわけにもいかないでしょう？」
[p]
[voice storage="data13/ボイス/v_yus34020.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いや、僕が女装をして過ごしてるから、男らしくしなきゃっていうのを教えてくれたんだよね、彼女は」
[p]
[voice storage="data12/ボイス/v_miz34195.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうね、かつらを外しても女の子に見えるし……声も女の子だし。私ね、本家の人にはほんとに百合の人になって帰ってきたんじゃないかと思われてたみたい」僕は女装してると女性そのものだっていうのは、自分自身で肯定するべきことになってきたな……いや、前から分かっていたんだけど、認めきれなかったというか。
[p]
[voice storage="data13/ボイス/v_yus34021.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「花之宮本家は、男の人は男らしく、っていう家なのかな？　分家は寛容みたいだけど」
[p]
[voice storage="data12/ボイス/v_miz34196.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん、昔ながらの男性社会だから……分家はお着物をご婦人方に売って業績を上げてる関係もあって、お父様とお母様の力が同じくらいなの」大蔵も完全に男性社会だ……女性の発言力が小さいということでは決してないけれど。僕は少し、りそなのことを考えた。彼女も女の子として生まれた以上、先延ばしにしているといっても、大蔵の政略に利用されてしまう日が来る。
[p]
[voice storage="data13/ボイス/v_yus34022.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「瑞穂にひとつ、言っておきたいことがあるんだ。僕は妹……りそなのことを、できるだけ自由にさせてあげたいと思ってる」
[p]
[voice storage="data13/ボイス/v_yus34023.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だから、無茶をして実家の干渉から守ったりとか……僕らのところに連れてきたりとか。そういうことも……」
[p]
[voice storage="data12/ボイス/v_miz34197.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ、もちろん。家の命令で結婚させられるなんて、一番女の子にとってつらいことだもの」
[p]
[voice storage="data12/ボイス/v_miz34198.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「育ててもらった恩もあるけど……それとこれとは話が別。そうやって結婚するくらいなら、一生ひとりでいい。そういう子だって少なくないと思う」
[p]
[voice storage="data13/ボイス/v_yus34024.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「けれどそれで、もし家との関係が悪くなったら。僕はりそなが幸せなのかどうか……」
[p]
[voice storage="data12/ボイス/v_miz34199.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はっきり言えないってこともないと思う。だって遊星さんと手を繋いでいた妹さんは、凄く嬉しそうだった」
[p]
[voice storage="data12/ボイス/v_miz34200.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんは気づかなかったと思うけど、もうそれは恋する乙女みたいな目で見てたのよ。横顔を盗み見る、っていうと想像出来る？」
[p]
[voice storage="data13/ボイス/v_yus34025.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そう……だったんだ……」僕は普通よりもずっと鈍いのかもしれない、と思う。近くにいすぎたから、離れてもりそなが変わらなかったから、感情の機微を読み取る努力をしなかった。そんなことで、美しいものが鮮明に見えることがありうるだろうか。この手から美しいものが作り出せるだろうか。
[p]
[voice storage="data13/ボイス/v_yus34026.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「今日のことで、研ぎ澄まされた気がするよ。僕は放っておいたら、頭の中が平和になりすぎちゃうみたいだ」
[p]
[voice storage="data12/ボイス/v_miz34201.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「いいと思うな、平和で。引き締めるのは時々でいいと思う。そうやって緩急がつくから、人生は楽しくなるのよ」
[p]
[voice storage="data12/ボイス/v_miz34202.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「人生なんて言うには、まだ早いかな？　私たち」
[p]
[voice storage="data13/ボイス/v_yus34027.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「婚約っていうと、そういう言葉を意識して当然だと思う。だから、早いっていうことはないよ」
[p]
[voice storage="data13/ボイス/v_yus34028.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「これからずっと一緒にいる相手が決まったんだよ。本当ならもっとしっかりお祝いしなきゃ」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz35b.png"]
[voice storage="data12/ボイス/v_miz34203.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さん」瑞穂が驚いてる……どうしてだろう、変なこと言ったかな。
[p]
[voice storage="data13/ボイス/v_yus34029.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕が倒れちゃったから、旅館に戻ってきたんだよね？　ご両親にも失礼をしてしまったから、後でちゃんとご挨拶を……」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz35c.png"]
[voice storage="data12/ボイス/v_miz34204.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん。もういいの、全部無事に済んだから」瑞穂の微笑みには一点の曇りもない。僕が粗相をしてしまったことは、大きな問題にはならなかったんだ。
[p]
[voice storage="data12/ボイス/v_miz34205.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お父様もお母様も、すごく安心してた。ほんとはだめかもしれない、本家に認めてもらうまでしばらくかかるかもって思ってたみたいだから」
[p]
[voice storage="data12/ボイス/v_miz34206.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お父様は芸事をしてるから、本家の人に『頼りない』『日本男児らしくない』ってよく言われてて、お母様と一緒に肩身の狭い思いをしてたんだって」
[p]
[voice storage="data12/ボイス/v_miz34207.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それを、遊星さんがひっくり返しちゃったから。花之宮の歴史に、新たな一歩っていう感じ？」
[p]
[voice storage="data13/ボイス/v_yus34030.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そ、そうなんだ……矢を当てろって言われたから、当てるために必死になったってだけだよ？」
[p]
[voice storage="data12/ボイス/v_miz34208.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……頑張ってる遊星さんを見てて、すごく嬉しかった。見てるだけで、こっちの心臓がどうにかなっちゃいそうなくらい」
[p]
[voice storage="data12/ボイス/v_miz34209.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だから……お礼をしようと思って、起きるのを待ってたの。まだかな、まだかなって」
[p]
[voice storage="data13/ボイス/v_yus34031.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それは……そういう意味だと思ってもいいの？」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz35b.png"]
大事なときは、僕の方から勇気を出さなきゃいけない。けれどそんな言い方しか出来ない……それ以上は、まだどうしても恥ずかしかった。
[p]
[voice storage="data12/ボイス/v_miz34210.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そ、それは……だって。婚約の初夜っていうか……そういうのもあるよね？」
[p]
[voice storage="data13/ボイス/v_yus34032.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「う、うん……そうだね。天井のしみを数えようにも、ここは露天風呂だけどね」
[p]
[voice storage="data12/ボイス/v_miz34211.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「星の数を数えるとか？」
[p]
[voice storage="data13/ボイス/v_yus34033.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それもロマンチックだね……冬の星空って綺麗だから。あれがオリオン座かな？」
[p]
[voice storage="data12/ボイス/v_miz34212.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「冬の大三角っていうのは、ここから見えるのかしら……せっかくなら、星座のことを調べておけばよかった」
[p]
[voice storage="data13/ボイス/v_yus34034.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「これから、何度でも見られるよ。次のときは……」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz35c.png"]
ちゃんと調べておいて、一緒にゆっくりと眺めたい。そんな約束を交わすと、瑞穂の目が感極まったように潤んで、頬がお湯のせいだけじゃなくて赤く染まる。
[p]
[voice storage="data12/ボイス/v_miz34213.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「好きって、何回言ったら満足出来ると思う？」
[p]
[voice storage="data13/ボイス/v_yus34035.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「言わないでも好きって伝わるようになるまで……っていうことは、ずっと満足しないのかな」
[p]
[voice storage="data12/ボイス/v_miz34214.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私の気持ちは、ちゃんと伝わってる……？　男の人として、あなたが好きだっていうこと」
[p]
[playse storage="data5/効果音/se756.ogg" channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
これ以上なく伝わっている。僕はそれを言葉にしないで、星空の下、どこまでも彼女に惹かれていく。
[p]
[voice storage="data12/ボイス/v_miz34215.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んっ……ちゅっ……んん。遊星さん……好き……」
[p]
[stopse channel="1"]
[voice storage="data13/ボイス/v_yus34036.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ああ……言っちゃったね。キスしてたら、ちゃんと伝わるのに……んっ……」
[p]
[voice storage="data12/ボイス/v_miz34216.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ちゅっ……あむ……んんっ。まだ、口に出して言うのが幸せみたい……『好き』って」
[p]
[voice storage="data13/ボイス/v_yus34037.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……僕も好きだよ、瑞穂のことが。愛してる……」
[p]
[voice storage="data12/ボイス/v_miz34217.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私はもっと愛してる。いつでも、あなたよりもっと、あなたのことが好きでいたい」格好いいことを言おうとしたけれど、僕は瑞穂の言葉に感激しきってしまう。僕は照れてしまって、簡単な言葉でしか自分の気持ちを表せない。けれど、もっと確かな形で気持ちを伝えたい……彼女が唯一、僕だけに許してくれる行為で。その肌に触れて、教えてあげたい。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopbgm]
[image layer=0 page=back storage="data12/画像/ev_after/miz36a.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
露天風呂の中には腰掛けやすい高さの、大理石の岩が入っていた。瑞穂はその上に腰掛けて、僕は彼女の正面に膝をつく。すると、大きくせり出した胸でまともに上が見えない……改めて近くで見ると、迫力に圧倒されてしまう。
[p]
[voice storage="data12/ボイス/v_miz34218.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さん、大きい胸は苦手って言ってたけど……私ってそんなに大きい？」
[p]
[voice storage="data13/ボイス/v_yus34038.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「う、うん……」名波さんも凄く大きいけど、瑞穂は同等かそれ以上だと思う。服を作るのが大変で仕方がない。けれど服という観点を度外視したら……胸が大きいっていうのは……。
[p]
[voice storage="data13/ボイス/v_yus34039.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「こういう気持ちで、女性の胸を触るのって初めてで……だ、だから。触ってるうちに、分かるかもしれない」
[p]
[voice storage="data12/ボイス/v_miz34219.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そういうことなら……は、はい。遊星さんが好きなようにしてみて……」はい、と胸を差し出される。あれ……何だろう、今ズキンってした。お腹の下のほうが……。下を見ると、僕の腰を覆ったタオルが、見るからにふくらんでしまっていた。瑞穂は胸で下が見えないので、気づいていないみたいだ。もう何度も間近で見られたにも関わらず、僕はいつまでも慣れられずにいる。男性として昂奮してる自分を客観的に見ると、瑞穂に申し訳ないと思ってしまうから。……けれど、いつまでもずきずきとしてるのは、僕が男で、大きな胸を意識してる証拠で……サイズを測っても昂奮しなかったのに、目的が変わればまるで違う。
[p]
[voice storage="data12/ボイス/v_miz34220.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そっと触ってね。今は敏感になってるから……遊星さんのこと、ずっと待ってて、それで……」
[p]
[voice storage="data13/ボイス/v_yus34040.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……ごめんね、待たせて。触るよ、瑞穂」そろそろと両手を伸ばして、僕は湿ったバスタオルの上から、瑞穂の乳房を包み込む。そして、痛くさせないようにそっと手を動かし始めた。
[p]
[voice storage="data12/ボイス/v_miz34221.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んんっ……ぁっ……恥ずかしい……」タオルに覆われた大きな胸が、僕の手の中でふよふよと弾んでいる……瑞穂は恥ずかしそうにしながらも、僕のするままに任せてくれる。そんな瑞穂の姿を見ていると、僕は昔言ったことを訂正しないといけなくなる。胸が大きいというのは、とても魅力的なことだ。
[p]
[voice storage="data13/ボイス/v_yus34041.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「柔らかくて、何て言うか……僕なんかにはもったいないくらい、瑞穂の胸はすごいものだと思う」
[p]
[voice storage="data12/ボイス/v_miz34222.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そ、それは褒めすぎてるような……んっ……あっ……だ、だめ……っ」触っているうちにタオルがずれて、ピンク色の乳輪の端が覗く。僕はかぁっと頭が熱くなって、瑞穂の胸を捧げ持ったままで止まってしまう。
[p]
[voice storage="data13/ボイス/v_yus34042.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ま、まだ早かったかな？」
[p]
[voice storage="data12/ボイス/v_miz34223.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「う、ううん……いいんだけど……こすれると、気になって……」タオルの生地の上からでも、薄っすらと乳首の位置がわかる。そうか……大きいからこそ生じてくる、造形のバランスもあるんだ。乳房の上側の丘陵と、それを受け止める下側の張り。少し重力に従っているけれど、しっかり上を向いてる……凄い、ブラで支えてるわけでもないのに。
[p]
[voice storage="data13/ボイス/v_yus34043.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「こんなに大きいのに、綺麗に弓を引けるんだね」
[p]
[voice storage="data12/ボイス/v_miz34224.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「始めたばかりの時はもう少し小さかったんだけど……弓道をやってるうちに逆に大きくなってきちゃって」僕は胸当てを入れてたから、弦で払っても痛くはなかったけど……瑞穂くらい大きいと、難易度はそれだけ高くなるはずだ。それでも、彼女は全く外すことがないというくらいの精度だった。お義父さまが天才と言っていたのは、弓道のことも含まれていたんだと思う。
[p]
[voice storage="data12/ボイス/v_miz34225.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「右と左で胸の大きさが変わっちゃうって言われたりもしたんだけど……どうかしら」
[p]
[voice storage="data13/ボイス/v_yus34044.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「女性は左側のほうが心なしか大きくなるって聞いたけど……うん、それじゃ見てみようか。そのほうが良くわかるから」
[p]
[voice storage="data12/ボイス/v_miz34226.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ……」僕は瑞穂の胸を覆うタオルの、ちょうど谷間のところに指をかけて、そっと引っ張って下ろしていった。
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz36b.png"]
乳首のところで少しひっかかってしまったけれど、タオルの布地が乳首をこすりながら滑り落ちて、ぷるるん、と両方の乳房がこぼれ出る。
[p]
[voice storage="data12/ボイス/v_miz34227.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さん、じーっと見てる……左と右、どっちが大きく見える？」視力のテストの気分だけど……僕は見た目だけでは、その問題に答えを出すことはできなかった。
[p]
[voice storage="data13/ボイス/v_yus34045.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ええと……重さを計測してみてもいいかな？」
[p]
[voice storage="data12/ボイス/v_miz34228.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「う、うん……それはいいんだけど、サイズを測ってるみたいな言い方ね……んぅっ……」
[p]
[voice storage="data13/ボイス/v_yus34046.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「わっ……す、すごい。こうやって持つと……ずっしりしてる……」もっちりと吸い付くような瑞穂の乳房が、自重で僕の手にめり込んで重みを主張する。一個あたり１キログラム以上あるんじゃないだろうか……重さも両方同じくらいだ。
[p]
[voice storage="data13/ボイス/v_yus34047.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「これくらいだと、何カップになるのかな……？」
[p]
[voice storage="data12/ボイス/v_miz34229.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「前に採寸したときは、ＦとＧの間くらい……だったかな？　毎年サイズが変わっちゃうから、全部買い直しになるんだけど……」育ち盛りだから、毎年サイズが変わる……表に出ないけれど大変な苦労だ。そして採寸する人に何も言われないということは、瑞穂の乳房は両方共均等なのだろう。
[p]
[voice storage="data13/ボイス/v_yus34048.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「これから瑞穂のサイズは、全部僕が測ってあげようか」
[p]
[voice storage="data12/ボイス/v_miz34230.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そ、それは……今日は大丈夫かもしれないけど、ウェストを測られるのはちょっと……」
[p]
[voice storage="data13/ボイス/v_yus34049.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ウェストだけじゃなくてヒップも測るよ。せっかく一緒の学校にいるんだから、普段着も作りたいな」
[p]
[voice storage="data12/ボイス/v_miz34231.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんの喜ぶことがちょっと分かったかも。服のことだと、子供みたいに目がきらきらしてる」
[p]
[voice storage="data13/ボイス/v_yus34050.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん、この胸に合わせて服を作るのも楽しそうだなと思って。普段着だから、ゆったりしたデザインでもいいし……」こんなに繊細で柔らかい部分だから、締め付けてばかりも可哀想だ。僕もパッドを入れるのなら、次はこの質感を参考にしたい。
[p]
[voice storage="data12/ボイス/v_miz34232.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぅぅっ……ゆ、遊星さん……ずっと触られてると……そこ、こすれて……」気がつくと僕は、瑞穂の胸をぷにゅぷにゅと揉みしだいていた。手のひらでこすれた乳首がぴんと立ち上がって、僕は思い出したように誘惑に駆られる。
[p]
[voice storage="data13/ボイス/v_yus34051.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ここが膨らんでくるのって、吸って欲しいってことなのかな？」
[p]
[voice storage="data12/ボイス/v_miz34233.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そ、それは……ええと……寒いから、硬くなってるだけ……」
[p]
[voice storage="data13/ボイス/v_yus34052.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そ、そっか……瑞穂、大丈夫？」
[p]
[voice storage="data12/ボイス/v_miz34234.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「う、ううん。今のはうそ」こういうことをしてるときは、あまり寒さが気にならない。下半身だけお湯に浸かっているからかもしれないけど……。
[p]
[voice storage="data12/ボイス/v_miz34235.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「寒いからっていうなら、遊星さんのほうが……桜色できれい……こんなに立っちゃって……」
[p]
[voice storage="data13/ボイス/v_yus34053.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「み、瑞穂……っ、くぅぅっ……！」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz36c.png"]
瑞穂が恥ずかしがりつつ指を伸ばしてきて、僕の乳首をつつく。冷たい外気に晒されて敏感になっていたそこを指でつつかれて、声が出るほどの快感が広がる。
[p]
[voice storage="data12/ボイス/v_miz34236.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「気持ちいい、っていう顔。すごくかわいい」
[p]
[voice storage="data13/ボイス/v_yus34054.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はぁ……いつもは気にならないのにね。こうして触られると、どうしてこうも違うんだろう」
[p]
[voice storage="data12/ボイス/v_miz34237.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「気持ちいいって顔に出していいときと、そうじゃないときの違い……ふぁっ……ゆ、遊星さん……」僕は瑞穂が答えようとしているあいだに、おかえしに彼女の乳首をつまんで優しくほぐす。
[p]
[voice storage="data13/ボイス/v_yus34055.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「瑞穂は我慢強いんだね……それとも、そんなに気持ちよくないかな？」
[p]
[voice storage="data12/ボイス/v_miz34238.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んぅっ……うぅん、遊星さんが夢中になってるから、いいかなと思って……好きなだけ触って……あぁっ……」ああ……やっぱり気持ちいいんだ。好きな人が感じてるって、どうしてこんなに嬉しいんだろう。瑞穂の乳房を片方持ち上げて、僕はそっと唇を近づけていく。瑞穂の顔を見上げながら、じれったいほどにゆっくりと距離を詰めて……張り詰めた乳首に優しく吸い付く。
[p]
[voice storage="data13/ボイス/v_yus34056.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ちゅっ……」
[p]
[voice storage="data12/ボイス/v_miz34239.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぁぁっ……ぁぁ……遊星さん……」
[p]
[voice storage="data13/ボイス/v_yus34057.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ちゅっ……あむ。んん……瑞穂の胸、美味しい……」
[p]
[voice storage="data12/ボイス/v_miz34240.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぅぅっ……遊星さんになら……食べられてもいい……はぁんっ……んぅ……」瑞穂の反応を見ながら、乳輪に舌を這わせて、ちゅっ、ちゅっと音を立てて何度か吸い付く。時折乳房を揉み込むと、瑞穂は甘い喘ぎを漏らした。僕も次第に、湯船に浸かった下半身が反応を示して……はっきりとした形で立ち上がってくる。
[p]
[voice storage="data12/ボイス/v_miz34241.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんも大きくなってる……もう、したいの……？」
[p]
[voice storage="data13/ボイス/v_yus34058.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「う、うん……でも、もう少し触ってからの方が良さそうだね……」
[p]
[voice storage="data12/ボイス/v_miz34242.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……ありがとう。遊星さんのも触ってもいい……？」
[p]
[voice storage="data13/ボイス/v_yus34059.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「くぅ……あっ……ぁぁ……！」ちゃぷっ、と瑞穂がお湯の中に手を入れ、お腹を伝って、僕の腰を覆ったタオルの中に手を滑らせる。その部分を握られた僕は、鮮烈な感触に声を上げた。
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz36d.png"]
意識が飛んでしまうかと思った。僕の男性の部分は快感に喘いでひくひくと震え、すでに射精を意識せずにはいられなかった。
[p]
[voice storage="data12/ボイス/v_miz34243.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「硬くて熱い……温泉で温まってるから？　ふぁっ……あんっ……」素手で肉棒を包み込まれる生々しい感触を堪えながら、僕は瑞穂の肩にかかる髪を流して、彼女の乳房を揉み、乳首に愛撫を加えつづける。桜色に染まった彼女の身体。その引き締まったお腹から、水面下へと視線を送っても、瑞穂は僕のことを見つめているばかりだった。
[p]
[voice storage="data13/ボイス/v_yus34060.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕も触ってみてもいい？」
[p]
[voice storage="data12/ボイス/v_miz34244.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ……大丈夫。ここのお風呂は、そういうことに使うものだから……」貴族でも風流な交わりを望むということか。誰だって、風情を大事にすることは変わらない。……そういうことだから、この宿の露天風呂はひとつの部屋ごとについていて、高すぎるくらいの垣に囲われている。そして、初めは二人で泊まることが公に許されなかった。僕は知ったつもりでいたことを、本当は何も知らなかったんだということに気がつく。大人になるっていうのはそういうことだ。男女がすることだから、好きになれば当たり前に求める。けれど単純に、それだけの行為では決してない。何度目でも、新しい発見を重ねる。たとえば瑞穂の脇の下の見えないところには小さい黒子があって……ああ、こんなことで感激していたら、まさしくヘンタイと言われてしまう。
[p]
[voice storage="data12/ボイス/v_miz34245.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さん、あの……お預けされると、切ないから……」
[p]
[voice storage="data13/ボイス/v_yus34061.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、ああ……そうだったね。ごめん、ぼーっとして……」
[p]
[playse storage="data12/効果音/se798.ogg" channel="1" vol="25"]
僕は水中に手を差し入れて、瑞穂の下腹部に手を延ばす。むっちりとした太腿に触れて足を開いてもらい、タオルの奥の秘処へと指を辿りつかせた。
[p]
[voice storage="data12/ボイス/v_miz34246.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……あぁ……遊星さんの指……はいって……んぁぁっ……あぅっ、うぅんっ……」右手で乳房を、左手で瑞穂の花芯に触れ、そのまま指を滑らせて膣口に差し込む。熱く火照った肉洞は、今までで一番容易に僕の中指を受け入れた。
[p]
[stopse channel="1"]
[voice storage="data13/ボイス/v_yus34062.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「熱い……それに、いっぱい濡れてる。もう、こんなに感じてたんだね……」
[p]
[voice storage="data12/ボイス/v_miz34247.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「こんなこと言うの……っ、恥ずかしいけど……まだ二回しかしてないのに……」
[p]
[voice storage="data12/ボイス/v_miz34248.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「好きになっちゃったみたい……遊星さんに触ってもらうの……ひとりで寝るなんて、もう一生無理……ふぁぁんっ……」愛液に潤んだ膣内に、ゆっくり指を抜き差しする。瑞穂の手が僕の愛撫に応じるように、僕のものを優しくこすってくれる……。
[p]
[voice storage="data13/ボイス/v_yus34063.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「気持ちいいよ、瑞穂……ありがとう……」
[p]
[voice storage="data12/ボイス/v_miz34249.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うぅん……遊星さんこそ……ふぁぁっ……優しくしてくれて……あぁ……頭がぼーっとして……」じわり、じわりと、僕のものから快感が広がり、それは徐々に収まらず、昂ぶりを重ねていく。僕が感じている分だけ、瑞穂にもお返しをする。すると瑞穂の手つきが、それに答えるように、感じさせすぎることを咎めるように、甘やかなものになる。――少しずつ、少しずつ。僕らは冬の星空の下で、熱いお湯と立ち上る湯気で冷たい肌を温められながら、つながるその時まで愛撫を交わしつづける。
[p]
[voice storage="data12/ボイス/v_miz34250.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んんっ……ぁ……あぁ……遊星さん……そろそろ……入れてほしい……」
[p]
[voice storage="data13/ボイス/v_yus34064.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……僕もそう思ってた。瑞穂の中、さっきから欲しいって言ってるから……」指に絡みつく襞の感触が、僕にそこに分け入ったときの快感を想像させる。普段は意識しないのに、今の僕のものには快楽だけを感じる神経が完全に繋がっている。指でこすられるだけで僕は意思とは別に、精液の上澄みを溢れさせ始める。
[p]
[voice storage="data12/ボイス/v_miz34251.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さん、身体が冷えないように温まってから……それから……」
[p]
[voice storage="data13/ボイス/v_yus34065.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん、瑞穂もね」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
僕がお湯に浸かると、瑞穂も入ってきて、お風呂の中で抱きついてくる。肉感的な胸が惜しげも無く僕の身体に押し付けられて、むにゅぅ、と魅惑的な感触が伝わる。
[p]
[voice storage="data12/ボイス/v_miz34252.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「キスしよ……？　ちゅっ……あむ。あぁ、遊星さん……んんっ……ちゅっ……」
[p]
[voice storage="data13/ボイス/v_yus34066.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ちゅっ……瑞穂……僕、今ひとつ気がついたことがあるよ」
[p]
[voice storage="data13/ボイス/v_yus34067.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「瑞穂は胸が大きくたって、それをハンデにしたことなんて無いんだね。弓道だって……」
[p]
[voice storage="data12/ボイス/v_miz34253.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「モデルには向いてないっていうのは本当ね。どうしたって、胸が目立っちゃうから」
[p]
[voice storage="data12/ボイス/v_miz34254.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「でもね……ひとつ、考えてることがあるの。遊星さんのために私が出来ること……それはとても滑稽で、みんなに理解してもらえないかもしれないけど……」瑞穂の濡れた髪に優しく指を通しながら抱き寄せる。彼女が言うことが何を指すかまだ分からなくても、それがとても嬉しいことだとわかったから。
[p]
[voice storage="data13/ボイス/v_yus34068.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕、ちゃんと男らしくなれてるみたいだね……これなら、本家にも心配はかけなさそうかな？」
[p]
[voice storage="data12/ボイス/v_miz34255.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私はありのままで大丈夫だと思う。女の子の朝日も、男の人の遊星さんも、同じくらい好きだから」
[p]
[voice storage="data13/ボイス/v_yus34069.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それは……女の子の格好でも、仲良くしたいっていうこと？」少しいたずらな気持ちで僕は聞いた。瑞穂はそんな僕を咎めたりせずに、唇に指を当てて少しだけ考えてから、花のような笑顔で言った。
[p]
[voice storage="data12/ボイス/v_miz34256.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん、遊星さんが……ううん、朝日がそうしたいなら、私はいいよ？　昔、そうしちゃいそうになったこともあったし……」
[p]
[voice storage="data13/ボイス/v_yus34070.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「瑞穂、強くなったね。僕が全然かなわないくらい」
[p]
[voice storage="data12/ボイス/v_miz34257.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ご主人さまが出来ると、自然に強くなれるみたい。こんなこと言ったら、桜屋敷のみんなに怒られちゃいそうだけど……」
[p]
[voice storage="data12/ボイス/v_miz34258.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんが私のご主人さまになってくれて良かった」
[p]
[voice storage="data13/ボイス/v_yus34071.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ご、ご主人様って……いいの？」
[p]
[voice storage="data12/ボイス/v_miz34259.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ。だって旦那さまのことを主人って言うでしょう？　だから遊星さんは、私のご主人様……」
[p]
[voice storage="data13/ボイス/v_yus34072.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そんな呼ばせ方してるってお父さんたちにばれたら、怒られると思うよ？　主に僕が」
[p]
[voice storage="data12/ボイス/v_miz34260.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「へーちゃんとまーちゃんなんて呼び合ってる人たちに、怒られるのは筋違いだと思わない？」それはとてもまっとうな意見だと思ってしまう。そして僕はいつか、瑞穂にあだ名をつけてもらうのも悪くはないかなと思ってしまった。
[p]
[voice storage="data12/ボイス/v_miz34261.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんだから、ゆーくん……って言うのはちょっと馴れ馴れしすぎるよね、ごめんね」
[p]
[voice storage="data13/ボイス/v_yus34073.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ……え、えっと。時々なら、そういう呼び方でもいいよ」
[p]
[voice storage="data12/ボイス/v_miz34262.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そ、そう？　ゆーくん……あぁっ、だめ、恥ずかしい。私、今のぼせちゃってて変なことばかり言って……」
[p]
[voice storage="data13/ボイス/v_yus34074.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「大丈夫だよ、僕しか聞いてないから。二人だけの秘密なら、これからもいっぱい出来ると思うし……」
[p]
[voice storage="data12/ボイス/v_miz34263.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんったら……」僕だって同じくらいのぼせてしまっている。恥ずかしい台詞だと感じる気持ちが、半分以上は軽く目減りしてしまっていた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
瑞穂に大きめの岩に上半身を預けてもらって、その後ろに回る。温まって桜色になった桃のようなお尻に触れると、瑞穂は自分から足を開いてくれた。
[p]
[voice storage="data12/ボイス/v_miz34264.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ご、ごめんなさい……こぼれてきちゃう……」溢れ出そうなほどの愛蜜を湛えた秘裂から、とろりとした粘液が内腿に伝っていく。僕はそれを指で拭い取ってから、そっと入り口を開いた。
[p]
[voice storage="data13/ボイス/v_yus34075.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いくよ……瑞穂」
[p]
[voice storage="data12/ボイス/v_miz34265.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ……きて、遊星さん……あっ……」先の部分が、瑞穂の開いた陰裂にくぷっと嵌り込む。そのままゆっくりと腰を押し出すと、きつい膣道がいっぱいに開きながら、僕のものを受け入れてくれた。
[p]
[cm]
[voice storage="data13/ボイス/v_yus34076.ogg"]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あぁ……凄い。瑞穂の中、熱くて……すごく……締まってっ……」
[p]
[cm]
[image layer=0 page=back storage="data12/画像/ev_after/miz37a.png"]
[voice storage="data12/ボイス/v_miz34266.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぁぁっ……ぁ……あぁ……入ってる……遊星さん……はぅぅっ……！」あまりの締め付けと快感で、僕は途中で何度か止まりながらも、瑞穂の一番奥まで達する。こつんと奥の壁に当たると、瑞穂は甘い喘ぎと共に身体を震わせた。
[p]
[voice storage="data12/ボイス/v_miz34267.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「普段は押さえてるのに……んんっ……大きい……お腹いっぱいになっちゃう……ふぅぅっ……」瑞穂のお腹に力が入って、きゅぅぅ、と締め付けが増す。生き物みたいにきゅっ、きゅっと何度も締められて、僕は動かないうちから、精嚢の目覚めを意識する。動かないだけでいきそうになるなんて……だ、駄目だ、そんな、情けなさすぎて……。
[p]
[voice storage="data12/ボイス/v_miz34268.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さん……私は、動いても平気だから……こっちから動いてもいいし……んっ……んぅっ……」瑞穂がゆっくりと身体を揺らして、僕のものを浅く自分の中に出入りさせる。気が遠くなるほどゆっくりした動きで、襞のひとつひとつの感触が伝わってくる。
[p]
[voice storage="data13/ボイス/v_yus34077.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「み、瑞穂……ごめん、動くと、僕……っ、くぅぅ……い、いっちゃいそうで……んぁぁっ……」
[p]
[voice storage="data12/ボイス/v_miz34269.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうなの……？　こんなに硬くて元気なのに……遊星さん、遠慮しなくていいのよ？」そう言われても、僕は正直に言って、自分から数回腰を動かしただけで射精してしまいそうだった。早漏じゃないと思うんだけど……僕のものが敏感になり過ぎてる。いちゃいちゃしすぎると、こんな反動が待ち受けているなんて……。で、でも……動かないと。このままだと、頼り甲斐のあるご主人様なんて言えない……いや、メイドだけど……じゃなくて……。
[p]
[voice storage="data13/ボイス/v_yus34078.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「じゃ、じゃあ……動くよ、瑞穂……うぅぅっ……はぅぅ……くぅっ……！」あまりの快感で泣きが入りつつも、瑞穂の腰に手を置いて、ロンドン橋から飛び降りる気持ちで動き始める。愛液で潤った秘裂に、ずぷっ、ずぷぷっ、と僕のものが出入りしている。
[p]
[voice storage="data12/ボイス/v_miz34270.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……あぅっ……うぅんっ……んっ、はぁっ……遊星さん……気持ちいい……？」
[p]
[voice storage="data13/ボイス/v_yus34079.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……うんっ、気持ちいい……凄くいいよ……うぅっ……あぁ……こんな……こんなのっ……」狭い膣口をいっぱいに押し開いて、凶暴なくらい張り詰めた男の部分が、瑞穂の中に出入りしている。その淫靡な光景と向きあいながら、緩慢に腰を動かし続ける。すでに起こされた精嚢が思い出したように活動を始めて、僕のものの根本まで精液が上がってくるのが分かる。射精の欲求を感じながら動くのは、想像を超える忍耐が必要だった。
[p]
[voice storage="data12/ボイス/v_miz34271.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ、ぁ……くぅ……遊星さん……胸もさわって……あぁっ……その方が感じると思うから……」
[p]
[voice storage="data13/ボイス/v_yus34080.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「（そんな……そんなことしたら、僕……）」男性器の肉感だけで限界に近いのに、手のひらでまで官能的な感触を味わったら。乳房に感心の無かった僕でもわかる、柔らかいものは心地が良いものだ。大きければ大きいほど……僕は腰を動かして瑞穂の身体を揺すりながら、前に身体を倒す。考えるよりも先に、僕は瑞穂の求めるままに動こうとする。瑞穂の背中に密着するようにして寄り添い、乳房に手を伸ばし、指先を乳首に滑らせながら揉みあげる。同時に下半身を動かすと、瑞穂の中が悦びにわなないた。
[p]
[voice storage="data12/ボイス/v_miz34272.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁぁっ……あぁ……んっ、んぁぁっ……あぁ……もっとさわって……ぎゅってして……」あまりの快楽に動きを緩慢にすれば、いたずらに感度が上がってしまう。けれど瑞穂を愛撫するために手を動かすと、僕は限界を忘れて動くことが出来た。瑞穂の身体を触って、感じる部分を指先で愛しながら、二人で息をあわせて身体を揺すり合う。水面が揺れるちゃぷちゃぷという音が、二人の秘事を淫靡に彩る。
[p]
[voice storage="data13/ボイス/v_yus34081.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「瑞穂……瑞穂っ……愛してる……愛してるよ……」
[p]
[voice storage="data12/ボイス/v_miz34273.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あぁ……私も……私も愛してる……遊星さんっ……はぁっ、ぁぁ……っ」互いの身体を求め合って、快感に浸りきって、その中で口にする愛の言葉は、意味が軽くなるのかもしれない……そんなこと、今は考えもしない。少しずつ腰を入れるペースが早くなり、瑞穂のお尻に僕の骨盤がぶつかって、ぱちゅっ、ぱちゅっと濡れた肌がぶつかり合う音が立ち始める。一度抜けた男性器を見ると、瑞穂の濡れ方も今までで一番で、泡混じりの愛液が絡みついていた。すればするほど、互いの身体が馴染んでいることを確認する。……一生に一度の相手と巡りあって、こうして少しずつ互いの形に馴染んでいく。それがどれだけ幸福なことか……。男女の行為でこんな気持ちになる日が来るとは思ってなかった。男性が苦手だった瑞穂と結ばれて、自分が男だってことを自覚させられるなんて……人生は分からないものだ。
[p]
[voice storage="data13/ボイス/v_yus34082.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「瑞穂は、ここが……一番感じるところなんだよね……」
[p]
[image layer=0 page=back storage="data12/画像/ev_after/miz37b.png"]
僕は乳房を愛撫していた手を下腹部に滑らせ、瑞穂の秘核に指を伸ばして皮を剥き、愛撫を始める。その間も何とか快感を堪えて腰を動かし続けた。
[p]
[voice storage="data12/ボイス/v_miz34274.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ、あぁ………遊星さん……私っ、私……それ以上されたら……あぁ……だ、だめぇっ……！」後ろからでは見えなくても、瑞穂の形はもう覚えてしまっている。僕は指で探り当てたクリトリスを、両方の手を使って容赦なく愛撫する。
[p]
[voice storage="data12/ボイス/v_miz34275.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぁぁっ……あっ、あぅぅ……んぁぁっ……い、いくっ、いくぅ……ゆうせ……さっ……あぁぁっ……！」女の子が一番感じるところ……僕の男性の部分と同じくらい、性感を覚える神経が密集している部分。どんなに感じてるのか、瑞穂の反応を見れば分かり過ぎるほど分かる。感じるにつれて、瑞穂の身体は綺麗な桜色に染まっていく。僕はクリトリスを弄るのをやめて、身体を起こして、最後まで緩やかに律動を続ける。
[p]
[voice storage="data13/ボイス/v_yus34083.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「瑞穂……瑞穂がいったら、僕もいくから……我慢しなくてもいいよ……」
[p]
[voice storage="data12/ボイス/v_miz34276.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だ、だめ……遊星さんより後で……ふぁっ、あっ、いくっ、いく……動いちゃだめっ……くぅぅ……」瑞穂が濡れ髪を跳ねさせて弓なりに反る。けれど辛うじて堪えたみたいで、締め付け具合が元に戻る。女の子がいくのを我慢するのって、凄く大変そうだ……。
[p]
[voice storage="data13/ボイス/v_yus34084.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ごめん……ちょっと急ぎすぎたね。瑞穂が思うようにしてみて……」
[p]
[voice storage="data12/ボイス/v_miz34277.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……ありがとう……んぁぁっ……あ……気持ちいい……まだいっちゃだめなのに……あぅぅっ……！」瑞穂はゆっくりと腰を動かし、僕のものを自分の中に出入りさせてくれる。動きたくなる気持ちを押さえて、彼女の腰使いに身を任せた。
[p]
[voice storage="data12/ボイス/v_miz34278.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んんっ……んぅ……あっ、あぁ……遊星さん、いきそう……？」……あれ……これって、何だか責められてるような……瑞穂はきつく締め付けてるのに、お尻が腰に当たるまで、根本まで深く僕のを受け入れてくれて……、
[p]
[voice storage="data13/ボイス/v_yus34085.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ……み、瑞穂っ、もっとゆっくり……くぁぁっ……あぁ……い、いく……いきそう……っ」
[p]
[voice storage="data12/ボイス/v_miz34279.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁっ、あぁ……良かった……そのまま気持ちよくなって……私が動くから……んぅぅっ……！」次第に瑞穂の動きが激しくなって、ぬぬっ、ぬぬぬっ、と滑らかな抽送が始まる。瑞穂が腰をこちらに押し出して来るたびに、快感が確実に頂きを上っていく。
[p]
[voice storage="data12/ボイス/v_miz34280.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ、ぁ……だめ……私もいきそう……少し休ませて……」
[p]
[voice storage="data13/ボイス/v_yus34086.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「瑞穂……僕も動いてもいい？　今なら、一緒にいけそうな気がするから……」僕は瑞穂の腰に手を添えて、自分からも動き始める。瑞穂が少し驚いたように後ろを見ようとする……ごめん、僕も責められるのには弱いんだ。
[p]
[voice storage="data12/ボイス/v_miz34281.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「う、動いちゃだめ……あっ、あぁ……ふぁぁっ……いく……いくぅぅっ……」辛うじて絶頂を凌ぎ切っただけだった瑞穂の中は、僕の方から動き始めると、再びひくひくと不規則な収縮を始める。
[p]
[voice storage="data13/ボイス/v_yus34087.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いくよ、瑞穂……もうちょっとだけ我慢して……すぐにいくから……っ、あぁ……っ！」
[p]
[voice storage="data12/ボイス/v_miz34282.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……うんっ……いって……一緒にいって……私の中にいっぱい……いっぱい……っ、ふぁぁっ……！」そこから先は僕が一度律動すると、瑞穂が一度応える……その繰り返しだった。最後だけは二人で、同じリズムで動き、肌を重ねあい……そして。
[p]
[voice storage="data13/ボイス/v_yus34088.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ……っ、いく……っ、んぅぅっ……！」
[p]
[voice storage="data12/ボイス/v_miz34283.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私も……あっ……あぁぁぁぁっ……！」
[p]
[fx kind="ef01" file="effect/フラッシュH"]
瑞穂がいったすぐ後に、吸い付くような締め付けが生じて、僕は抑制を解き放つ。まだ幾度も精液を通したことのない道に熱いものが流れこんで、迸り出ていく。
[p]
[voice storage="data13/ボイス/v_yus34089.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ふぁぁっ……あっ……あぁ……」本当にそれは、辛うじてだった。射精が始まる前の最初の震えがきたところで、僕は腰を引いて、快楽に芯まで犯された性器を抜き去る。
[p]
[cm]
[fx kind="ef01" file="none"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/ev_after/miz37c.png"]
目の前で火花が散るような感覚と共に、射精が始まる。下半身から僕のものの芯を溶岩みたいに熱いものが突き抜け、白い液体が雨のように彼女の身体に降り注ぐ。
[p]
[voice storage="data12/ボイス/v_miz34284.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁっ、はぁっ……遊星さん……大丈夫……？」
[p]
[voice storage="data13/ボイス/v_yus34090.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……ありがとう、瑞穂……すごく気持ちよかった……」桜色の肌に、精液が白い模様を描いている。僕はそれを無意識に指でなぞり、自分がこれを出したのかと、未だに驚嘆してしまう。こんなことを続けていたら……僕はやっぱり、急速に男性らしくなって、女装が通用しなくなってしまわないだろうか。なんて、淡い期待を抱いてしまう。
[p]
[voice storage="data12/ボイス/v_miz34285.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊星さんの声……女の子みたいで可愛かった……」そして、瑞穂の言葉で即座に否定される。女の子みたいな声で感じていたら、男らしくできてると胸を張れない。
[p]
[voice storage="data12/ボイス/v_miz34286.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私より可愛い声……やっぱり朝日はアイドルの素質があると思う……んんっ……こぼれてきそう……」
[p]
[voice storage="data13/ボイス/v_yus34091.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あっ……ご、ごめん。こんなに出しちゃって……」
[p]
[voice storage="data12/ボイス/v_miz34287.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん……朝日のものなら、私は……かけてもらってもいい……」こういうときに朝日って言われると、瑞穂の中で僕はどういう存在になってるのかな……とちょっと考えてしまう。
[p]
[voice storage="data12/ボイス/v_miz34288.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「もちろん遊星さんでも大丈夫……っていうのは、ちゃんと言っておかないと……」
[p]
[voice storage="data13/ボイス/v_yus34092.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「う、うん……ありがとう。というか、どちらも僕なんだけど……」
[p]
[voice storage="data12/ボイス/v_miz34289.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「出来れば朝日のときは『私』って言ってね……それで、『私、いっちゃいます』って……」
[p]
[voice storage="data13/ボイス/v_yus34093.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「う、うん……それはそうかもしれない」
[p]
[voice storage="data12/ボイス/v_miz34290.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ごめんなさい……私、ぼーっとしちゃって……変なこと言ってても、許してね……」
[p]
[voice storage="data13/ボイス/v_yus34094.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あっ……み、瑞穂……？」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[qlie tag="savefilter" arg="0"]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
瑞穂は疲れてしまったみたいで、くったりと力を抜いてしまう。けれど満足そうな顔をしているので、僕はそれほど焦ったりはしなかった。
[p]
[playse storage="data5/効果音/se756.ogg" channel="1"]
[voice storage="data13/ボイス/v_yus34095.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「んしょっ……うわっ……」少しだけ意識のある瑞穂に、肩に手を回してもらい、担ぎ上げる。すると肉感的な身体が密着して、僕は思わずぴったりと動きを止めてしまった。……つくづく思うけど、女の子ってこんなに柔らかいんだ。僕が対抗しうる部分があるとしたらお尻、そして二の腕……って、勝負をしている場合じゃないな。
[p]
[stopse channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data12/画像/bg/bg64ds.png"]
瑞穂の身体を拭いてあげて、一緒に布団に入る。少し冷えてしまったかなと思ったけれど、瑞穂の身体はこちらが温められるくらいに暖かかった。
[p]
[faceimg show="true"]
[voice storage="data12/ボイス/v_miz34291.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「すぅ……すぅ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_5_1_12.png"]
[voice storage="data13/ボイス/v_yus34096.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「おやすみ、瑞穂」
[p]
[image layer=6 page=fore storage="data12/立ち絵/エッテ/bnp_s_2_1_09.png"]
彼女の寝顔をしばらく見つめていたけれど、次第に僕も目蓋が重くなってくる。最後に瑞穂の髪を分けて、布団をかけ直してあげてから、訪れる睡魔に身を任せた。
[p]
[cm]
[fx kind="ef02" file="motion/シャッター縦" show="false" pri="950" rep0="bg/EC02"]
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
[jump storage="scenario/アフター/HAAS04.ks" target="*MAIN"]
