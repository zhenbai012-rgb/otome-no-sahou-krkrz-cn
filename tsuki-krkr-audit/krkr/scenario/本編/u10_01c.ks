; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"おとなシュール\"|\"１０月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U11_01A.ks" target="*MAIN"]
[endif]
[endif]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[qlie tag="savefilter" arg="1"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj11a.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[voice storage="data1/ボイス/v_ufj6028.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ではまず――」ユーシェ主導で進めることになったものの。
[p]
[voice storage="data1/ボイス/v_ufj6029.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「どうしましょう……」
[p]
[font size="19:19"]
[cm]
まさかのユーシェもよくわかってない状況。
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_ufj6030.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「まあ私も初めてのことですから全てを把握しているわけではありませんが」
[p]
[voice storage="data11/ボイス/v_yuu0918.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん」
[p]
[voice storage="data1/ボイス/v_ufj6031.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「話に聞いたところによると、まずは触ってみましょう」
[p]
[voice storage="data11/ボイス/v_yuu0919.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「じゃあ怖かったら言ってね？」手で頬に軽く触れてみる。ユーシェの体がぶるりと震えた。
[p]
[voice storage="data1/ボイス/v_ufj6032.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「た、多分このままで合ってると思います。続けてください」と言われてもどこを触れば。ユーシェの指示は大雑把だった。でも「どこどこを触ってください」という回答を期待するのも酷だ。ので、顔全体にふわりと触れてみた。
[p]
[voice storage="data1/ボイス/v_ufj6033.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んっ……ふふ、くすぐったいです」
[p]
[voice storage="data11/ボイス/v_yuu0920.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「楽しそう。くすぐったい方がいい？」
[p]
[voice storage="data1/ボイス/v_ufj6034.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「なんとなく、こう、何かをされているという実感があります。続けてください」くすぐったい場所なら男女でもそうは変わらないと思う。とういうわけで今度は耳付近をくすぐってみた。このあたりはルナ様に触れられるときにくすぐったかった。
[p]
[voice storage="data1/ボイス/v_ufj6035.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「やっ、ふっ……ふふっ、くすぐったい」
[p]
[voice storage="data11/ボイス/v_yuu0921.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユーシェ、楽しそう」
[p]
[voice storage="data1/ボイス/v_ufj6036.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はい。くすぐったいのを感じる度に胸が僅かに緊張します」
[p]
[voice storage="data11/ボイス/v_yuu0922.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「じゃあもっとくすぐってみる」今度はさっきくすぐったいと言われた首筋へ。指の動きを実際、くすぐることを意識して動かしてみる。
[p]
[voice storage="data1/ボイス/v_ufj6037.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はっ、は、んっ……ん、ふッ……はっ、んっ」
[p]
[voice storage="data1/ボイス/v_ufj6038.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「な、なんだか胸の緊張が増してきましたよ？　期待と緊張と不安がいい感じですよ？」ユーシェもドキドキしてるのか、日本語がちょっと不自由になってきた。
[p]
[voice storage="data1/ボイス/v_ufj6039.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んっ、ふふっ……ん、ふうっ……」
[p]
[voice storage="data1/ボイス/v_ufj6040.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「もっ……と、いいです……大胆、でも……少し、慣れてきましたから……」
[p]
[voice storage="data11/ボイス/v_yuu0923.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「じゃあ服を脱がすけど平気？」
[p]
[voice storage="data1/ボイス/v_ufj6041.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「だ、大胆ですね……でも、そのくらいはっきりしてた方がいいです」
[p]
[voice storage="data1/ボイス/v_ufj6042.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「他のひとなら引っぱたいているところですけど……好きなひとが相手だと胸が高揚するんですね」適した日本語が見つからなかったのか、ユーシェの言葉は辞書的だった。言われてみれば、日常的に起こりうる感情ならともかく、こういう非常事態の心理状態に適した単語って少ない気がする。非常事態故に使用頻度が少なくて、開発する必要がないのかな。
[p]
[voice storage="data1/ボイス/v_ufj6043.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「緊張します……いざ見られるとなると私の心が熱を帯びます」とても辞書的だ。たとえば湊なら……いや湊とこういうことをするわけじゃないけど、彼女なら「ドキドキするねー」とでも言いそうなところだ。ユーシェに日本の擬態語を理解してってことに無理があるし、別に必要のないことではあるんだけど、いずれ事故が起こりそうで怖いなあ。僕がそんなことをぼんやり考えている間に、ユーシェはもそもそ（擬音語）と服を脱ぎはじめていた。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj11b.png"]
[voice storage="data1/ボイス/v_ufj6044.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「こ、これで……」
[p]
[msgshow]
[cm]
ユーシェがかなり頑張ってる。肌も紅潮してるし、声も少し弱気になってる。だから少しでも緊張を解したいと思って、彼女の喜びそうな言葉を掛けつつ励ましていくことにした。
[p]
[voice storage="data11/ボイス/v_yuu0924.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユーシェの体は綺麗だね」
[p]
[voice storage="data1/ボイス/v_ufj6045.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「そうです……とても光栄なことだと思ってください。スタイルには自信があります」
[p]
[voice storage="data11/ボイス/v_yuu0925.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん。誰も否定できないと思う」
[p]
[voice storage="data1/ボイス/v_ufj6046.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「それが全てあなただけのものです」そう。普通ではありえないことだと思いながら触れなくちゃいけない。最初に見た時から天使のような外見だと思ってたし……うん……ちょっと弄られやすいから、その美しさを残念なものにしてることは否めないけど。というよりルナ様さえ弄らなければ、ユーシェは普通に上品なお嬢様なんだと思う。きっと日本語を使わなくていい環境ならこの子の雰囲気全然変わりそうだな……それもある意味失礼で、申し訳ないとは思う。
[p]
[voice storage="data1/ボイス/v_ufj6047.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「身体はいいけど心は駄目よ……」
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[cm]
でもこういうこと言っちゃうからなあ。
[p]
[playse storage="data9/効果音/se02_04.ogg" channel="2"]
[playse storage="data5/効果音/se1010.ogg" channel="1"]
[voice storage="data11/ボイス/v_yuu0926.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「それはルナ様から？　サーシャさんから？」
[p]
[stopse channel="2"]
[voice storage="data1/ボイス/v_ufj6048.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「よくわかりましたね。日本の女性がかわいく思われたい、ここぞという時に使う言葉だと聞きました」
[p]
[voice storage="data11/ボイス/v_yuu0927.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「もしかして他にも教わってない？　だとすればどんなものが？」
[p]
[voice storage="data1/ボイス/v_ufj6049.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「私、初めてじゃないけどいい？」
[p]
[playse storage="data9/効果音/se163.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj6050.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「セクハラで訴えますよ」
[p]
[playse storage="data5/効果音/se815.ogg" channel="1" vol="50"]
[voice storage="data1/ボイス/v_ufj6051.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「私がオバちゃんになっても愛しつづけてくれるよね？　派手な下着はとても無理よ。若い子には負けるわ」
[p]
[playse storage="data5/効果音/se133.ogg" channel="1"]
[cm]
あのひとたちは、ユーシェが取りかえしのつかない事態に陥ったらどうするつもりだったんだろう。他にも何個かの酷い単語を教えてもらった。
[p]
[voice storage="data11/ボイス/v_yuu0928.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「言いにくいけど、それは全部嘘だなあ……いつもの、っていうか適当に教えられてる」
[p]
[voice storage="data1/ボイス/v_ufj6052.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「　なんてこと！　」
[p]
[font size="30:50"]
[playse storage="data5/効果音/se149.ogg" channel="1" vol="50"]
[voice storage="data1/ボイス/v_ufj6053.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ちなみにどんな意味なんです？」
[p]
[font size="24:24"]
[cm]
僕はユーシェの耳元へフランス語で囁いた。彼女の髪の毛がびよんと跳ねた（ように見えた）。
[p]
[voice storage="data11/ボイス/v_yuu0929.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユーシェはそのままでも充分かわいいから大丈夫」
[p]
[voice storage="data1/ボイス/v_ufj6054.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「フォローになっていません。言葉でも愛情を伝えたいと思うのは当然です。あの二人どうしてくれましょう」
[p]
[voice storage="data11/ボイス/v_yuu0930.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ううん。それについて文句を言ったら何かあったと自分で明かしてるようなものだから……」
[p]
[voice storage="data1/ボイス/v_ufj6055.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ううっ、悔しいです……遊星さんを好きだと自覚してから、いつ言おうか楽しみにしていたのに……！」いっそのこと知らんぷりした方が良かったのかな。だけどこんなことがある度に「そんなにがっつかないでよ」って言われるのも嫌だしなあ。
[p]
[voice storage="data1/ボイス/v_ufj6056.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ちなみに本当はなんて言えばいいんです？」
[p]
[voice storage="data11/ボイス/v_yuu0931.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あんまり定型文は考えない方がいいと思う」僕はこの話を早く終わらせたくて、ユーシェの鎖骨にキスをした。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj11c.png"]
[voice storage="data1/ボイス/v_ufj6057.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はっ……」
[p]
[msgshow]
[cm]
今度は顔じゃなくて体に触れる。くすぐったいのが好きみたいだから脇へ手を当てて動かしてみた。
[p]
[voice storage="data1/ボイス/v_ufj6058.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「うっ……ふっ、んんっ……」
[p]
[voice storage="data1/ボイス/v_ufj6059.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「そ、その感じでいいのかもしれません……体の芯が震えるような……」
[p]
[voice storage="data1/ボイス/v_ufj6060.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ふっ……ん、んくっ……はっ……」
[p]
[voice storage="data1/ボイス/v_ufj6061.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んっ……ふふ、いいです……恋人らしくなってきました……」
[p]
[voice storage="data1/ボイス/v_ufj6062.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「もう少し、純情な遊びもしたかった気もしますけど……」
[p]
[voice storage="data11/ボイス/v_yuu0932.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「え？　早かった……？」ユーシェが期待してるから……と思ってたけど、一度目は断るくらいの方が良かったのかな。
[p]
[voice storage="data1/ボイス/v_ufj6063.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あ、ごめんなさい、嫌なわけでは全くないです……」
[p]
[voice storage="data1/ボイス/v_ufj6064.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ただ、二人で出かけたり、デートしたり……手を握るのにも緊張するようなときめきに憧れていた時期もあったと思いだしただけです」
[p]
[voice storage="data1/ボイス/v_ufj6065.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「でも初めてのキスも情熱的なままにしてしまいましたし、二人でデートしてもお友達と出かけるような感覚でしょう？　朝日と並んでいるとどうしてもそう思ってしまいます」
[p]
[voice storage="data11/ボイス/v_yuu0933.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ごめんなさい……」
[p]
[voice storage="data1/ボイス/v_ufj6066.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ですから、責めているわけではないんです。これはその……そうです、少し臆病になっているだけです」
[p]
[voice storage="data1/ボイス/v_ufj6067.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「自分が少女や乙女といったものからこの数時間の間に変わるのかと思うと、名残惜しさや子どもだった頃の思い出や……そういったものが急に湧いてきただけで」
[p]
[voice storage="data11/ボイス/v_yuu0934.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「だからみんな夢中になるんじゃないかと思うよ」いわゆる世間的な男女がこういったことを望んでるのは僕でも知っていることだ。
[p]
[voice storage="data11/ボイス/v_yuu0935.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「切なさがあるから気持ちいいんだと思う」
[p]
[voice storage="data1/ボイス/v_ufj6068.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「そうかもしれませんね。胸が締めつけられるような、でも先へ進みたい、そんな感覚です」手を下着の上からのせ、ユーシェの膨らみをぎゅっと握る。
[p]
[voice storage="data1/ボイス/v_ufj6069.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ふっ……や、やはり胸に触れられると特別な気がします……」
[p]
[voice storage="data11/ボイス/v_yuu0936.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「そうだね、あまり触れていい場所じゃないから」
[p]
[voice storage="data1/ボイス/v_ufj6070.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「綺麗でしょう？　丁重に扱ってください」ユーシェの希望通り、丁寧に力を入れる。ここは鼓動の速さが伝わってくる場所だ。肌の色よりもユーシェの心の変化がわかりやすい。
[p]
[voice storage="data1/ボイス/v_ufj6071.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ふっ、んっ……ん、はっ……んぅ……」
[p]
[voice storage="data1/ボイス/v_ufj6072.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ん……はあっ……そう、ゆっくり……丁寧に……んっ」
[p]
[voice storage="data1/ボイス/v_ufj6073.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「もっと、力を入れていいです……そう、遠慮しなくて構いませんから……んっ」
[p]
[voice storage="data11/ボイス/v_yuu0937.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「このままでいい？　それとももっと大胆に進めた方がいい？」
[p]
[voice storage="data1/ボイス/v_ufj6074.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あ……そういえば、私がリードしている方でしたね……んっ、ふうっ……」
[p]
[voice storage="data1/ボイス/v_ufj6075.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「で、では待ってください……いま、全部見せてあげますから……」ユーシェが自らの下着に手をかける。まさかそこまで大胆に進むとは思ってなかったから少し驚いた。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj11d.png"]
[voice storage="data1/ボイス/v_ufj6076.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「す、すごいことでしょう？　でもこの姿を見せることで愛情の強さを感じてください」
[p]
[msgshow]
[voice storage="data11/ボイス/v_yuu0938.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「震えてる」
[p]
[voice storage="data1/ボイス/v_ufj6077.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「も、もちろんです。恥ずかしいですから。それに怖い気持ちもあります」
[p]
[voice storage="data11/ボイス/v_yuu0939.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ここからは僕がするよ」ユーシェがここまでしてくれたのなら、彼女の強がりに応えて、僕も少しは責を負うべきだろう。
[p]
[voice storage="data1/ボイス/v_ufj6078.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「できます？　私の体に興味があるわけでもなさそうですし」
[p]
[voice storage="data11/ボイス/v_yuu0940.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん、がんばってみる」
[p]
[voice storage="data1/ボイス/v_ufj6079.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「えっ……興味を持つのはがんばることですか？」
[p]
[voice storage="data11/ボイス/v_yuu0941.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ、いや単純に綺麗だなって意味で……あの僕、ヌードはデッサンで見慣れてるから、性欲とはまたかけ離れてるところにあって」
[p]
[voice storage="data11/ボイス/v_yuu0942.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「特にユーシェはスタイルいいから。美術品みたいなものだと思う。綺麗すぎていやらしい気持ちが湧かない。本当」明らかにユーシェがショックを受けて愕然としているから、僕は自分にできる最大限のフォローをした。
[p]
[voice storage="data11/ボイス/v_yuu0943.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「芸術品、芸術品。あ、モデルとか？」
[p]
[voice storage="data1/ボイス/v_ufj6080.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「うう……整いすぎているというのも、問題なのですね……」あ、整ってる自覚はあるし、自信がなくなったわけじゃないんだ。よかった、傷付いてるわけじゃなさそうだ。
[p]
[voice storage="data1/ボイス/v_ufj6081.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「でも確か男のひとにも興奮してもらって、その場所が大きくならないと最後までは無理だったような……なってます？」
[p]
[voice storage="data11/ボイス/v_yuu0944.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ううん、全然……」
[p]
[voice storage="data1/ボイス/v_ufj6082.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「そうですか……私、ちょっと太った方がいいのかも……」ユーシェが落ちこみかけてる。返事は保留してその地肌に指で触れる。
[p]
[voice storage="data1/ボイス/v_ufj6083.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んっ……！」
[p]
[voice storage="data1/ボイス/v_ufj6084.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ぅ……や、やはり直に触れられると、とても緊張が増して……んっ」
[p]
[voice storage="data1/ボイス/v_ufj6085.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「うっ……う、んっ……！　敏感になって……んっ、はっ……やっ」地肌が露出した胸も手の平の全面でぎゅっと揉んだ。当然、下着の上からとは感触が全く違う。きっと……うん、こうして続けていく内に性欲は湧いてくると思う。
[p]
[voice storage="data1/ボイス/v_ufj6086.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んっ、はっ……ん、ふっ……っはぁ……んっ」
[p]
[voice storage="data1/ボイス/v_ufj6087.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ん、あっ……はっ、はぁ、あっ……いいです、そう……はッ……」
[p]
[voice storage="data1/ボイス/v_ufj6088.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はっ……あ……んっ……もっと……くっつきたいです……あの……抱きしめてほしいです……」
[p]
[voice storage="data11/ボイス/v_yuu0945.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん」全裸のユーシェと密着すると、彼女は口をぱくぱくとさせてキスを求めていた。
[p]
[voice storage="data11/ボイス/v_yuu0946.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「んっ……」
[p]
[voice storage="data1/ボイス/v_ufj6089.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んむっ……んむ、ちゅっ……ちゅう……」
[p]
[voice storage="data1/ボイス/v_ufj6090.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んむ、んっ、ちゅう……れろっ……ちゅう……れろっ……」
[p]
[voice storage="data1/ボイス/v_ufj6091.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「えろっ……れろ、んちゅっ……ちゅう……ちゅっ、ちゅう……」
[p]
[voice storage="data11/ボイス/v_yuu0947.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「んむっ、はっ……ユーシェは、キスが好きだね」
[p]
[voice storage="data1/ボイス/v_ufj6092.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はっ、はあっ……はい、好きです……んっ……全身にして欲しいくらいです」
[p]
[voice storage="data11/ボイス/v_yuu0948.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「した方がいい？」
[p]
[voice storage="data1/ボイス/v_ufj6093.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「お願いできるなら……好きな場所に……」首、鎖骨、肩、二の腕と続けてキスをしていく。その次に触れたのは胸だ。どうしても目立つ場所があるから、そこに唇を軽く当てる。ユーシェの口から漏れる息がより甘くなった。
[p]
[voice storage="data1/ボイス/v_ufj6094.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はっ……あ、ぁ……ああっ……はっ、はあっ……んっ」
[p]
[voice storage="data1/ボイス/v_ufj6095.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はあ、はっ……ん、んぅ……あっ、はっ、やっ……！　はっ……ぁ……あっ、んっ……」
[p]
[voice storage="data1/ボイス/v_ufj6096.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あ……はっ……私、ちょっと……いえ、かなり……体が痺れるような、感覚に……なってきましたよ……？」
[p]
[voice storage="data11/ボイス/v_yuu0949.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「状況を解説しなくてもいいよ？」
[p]
[voice storage="data1/ボイス/v_ufj6097.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「でも、お互い初めてだから、その方がわかりやすいかと思って……んっ、はあっ……」
[p]
[voice storage="data11/ボイス/v_yuu0950.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「気持ちいいなら言ってほしいかも」
[p]
[voice storage="data1/ボイス/v_ufj6098.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「気持ちいいというか……やっぱりくすぐったいというか……んっ」かぷ、と胸の突端を唇で挟む。ユーシェは触れていた肌をぶるっと震わせた。さらにキスを下へ進める。視線の先にはユーシェの一番隠している場所。今も腿が閉じていて見えない。そこにもキスをするべきかと思い、内腿に触れる。
[p]
[voice storage="data11/ボイス/v_yuu0951.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ちゅ、ちゅっ……」
[p]
[voice storage="data1/ボイス/v_ufj6099.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はっ……やっ、そのあたり……特に敏感で……」
[p]
[voice storage="data1/ボイス/v_ufj6100.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あ、やっ……はっ、あ、はッ……んっ」
[p]
[voice storage="data1/ボイス/v_ufj6101.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んッ、ふっ……ん、は、はぁ……あっ、はあっ……ふっ」この先……徐々に開いてきてる、足の間……にもキスをするべきか。でも最終目的はここに入れるらしいから、まず見てみないと話にならない。
[p]
[voice storage="data11/ボイス/v_yuu0952.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユーシェごめん、足開いて」
[p]
[voice storage="data1/ボイス/v_ufj6102.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ぅ……」ちらと迷っている視線を僕に向けたものの、ユーシェはゆっくりと自ら足を開いた。柔らかい金髪に包まれたそこに口を付ける。頬に当たっていた内腿がきゅっと締まった。
[p]
[voice storage="data1/ボイス/v_ufj6103.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はっ……」ユーシェのそこは粘液が付着していた。舌を使い、粘液を舐めとるように表面を撫でていく。
[p]
[voice storage="data1/ボイス/v_ufj6104.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「は……はっ、はあっ……んっ、はッ……」
[p]
[voice storage="data1/ボイス/v_ufj6105.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ああぁ……はっ、ふうっ……ん、んんッ……ぅ……んっ」
[p]
[voice storage="data1/ボイス/v_ufj6106.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はっ、あ、ああぁ……んっ、はっ……ふうっ……」ユーシェのここに入れられるか検討してみる。ぬるっとしてる……。入るようになってるんだから、あとは自分がきちんと入れるだけの状態になっていればいけるんじゃないだろうか。痛いっていうのは知ってるけど、できるならやはり痛みはない方がいい。僕は唾液を多めにユーシェのそこへ擦りつけた。
[p]
[voice storage="data11/ボイス/v_yuu0953.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユーシェ」
[p]
[voice storage="data1/ボイス/v_ufj6107.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はい……」
[p]
[voice storage="data11/ボイス/v_yuu0954.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「今からユーシェに入れてみようと思うよ」
[p]
[voice storage="data1/ボイス/v_ufj6108.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はい……少し怖いですけど」
[p]
[voice storage="data11/ボイス/v_yuu0955.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「スピード勝負な気がするから、できるだけ早く挑もう」
[p]
[voice storage="data1/ボイス/v_ufj6109.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「そうですか……？　わかりました、お任せしますね」
[p]
[voice storage="data11/ボイス/v_yuu0956.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「えっと、体勢的に考えたら、寝てもらった方がいい……のかな？　位置的に」
[p]
[voice storage="data1/ボイス/v_ufj6110.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はい……ところで肝心なことをひとつ聞いていいですか？」
[p]
[voice storage="data11/ボイス/v_yuu0957.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うんいいよ。なに？」
[p]
[voice storage="data1/ボイス/v_ufj6111.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「大きくはなったんですか？」
[p]
[voice storage="data11/ボイス/v_yuu0958.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「全然……」
[p]
[voice storage="data1/ボイス/v_ufj6112.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「そうですか……」
[p]
[voice storage="data11/ボイス/v_yuu0959.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「でも他のひとはできてるんだし、きっとなんとかなるよ」
[p]
[voice storage="data1/ボイス/v_ufj6113.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「そういうものですか？」でないと困る。僕はユーシェをベッドへ寝かせて……。
[p]
[voice storage="data1/ボイス/v_ufj6114.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あ、じゃあ服を脱がないと……」
[p]
[voice storage="data11/ボイス/v_yuu0960.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ、そうだね。僕も脱がないと……あ、でも全部は脱がなくていいのかな」僕はスカートをめくり下着を――
[p]
[voice storage="data11/ボイス/v_yuu0961.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「…………」
[p]
[voice storage="data1/ボイス/v_ufj6115.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「どうしました？」
[p]
[voice storage="data11/ボイス/v_yuu0962.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ、いや、女性物の下着だから、ユーシェが引かないかなと思って」
[p]
[voice storage="data1/ボイス/v_ufj6116.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「大丈夫です。どうぞ脱いでください」
[p]
[voice storage="data11/ボイス/v_yuu0963.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「う、うん」女性物の下着を膝まで下ろし、スカートをめくる。その様子をユーシェはじっと見ていた。僕のその場所までちゃんと。
[p]
[voice storage="data1/ボイス/v_ufj6117.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はあー……見た目は女性なのにそんなものが付いてるのは不思議な気分です」
[p]
[voice storage="data11/ボイス/v_yuu0964.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「それは……恥ずかしいな……」
[p]
[voice storage="data1/ボイス/v_ufj6118.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「私が見ている前で形が変わっていくんですけど……ていうかこれ、最初の状態より硬くなってません？」
[p]
[voice storage="data11/ボイス/v_yuu0965.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「なんでだろうね……見られてたら大きくなった……ごめん」
[p]
[voice storage="data1/ボイス/v_ufj6119.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「もしかして見られていたら興奮しました？」そうかもしれないけど、どうしても認めたくなかった。自分がとてもヘンタイさんだと認めることになりそうで。
[p]
[voice storage="data1/ボイス/v_ufj6120.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「感想も言った方がいいですか？」
[p]
[voice storage="data11/ボイス/v_yuu0966.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「それはなんかヤダ……」僕はユーシェの入り口に自分の先端を当てた。そういえば急いだ方がいいんだった。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj12a.png"]
[voice storage="data11/ボイス/v_yuu0967.ogg"]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「じゃ、いくね」
[p]
[cm]
[voice storage="data1/ボイス/v_ufj6121.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はい……お願いします」二人で接合部を見つめつつ不安な顔。果たして初めてで上手くいくんだろうか。だけど他のひとはこれでいいわけだし、ユーシェと最後までしてみたい気持ちはある。これが恋人の証、とまでは言わないけど、二人の関係が深まるひとつの形であることは確かだ。終わるまで自分の硬さが保つことを祈りつつ、ユーシェの中へ向かって前進を始めた。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj12b.png"]
[voice storage="data1/ボイス/v_ufj6122.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んっ……！」
[p]
[msgshow]
[cm]
先端をめりこませようとするも、やはりそう簡単にはいかない。ぐいと腰を前に出すも入らない。位置が悪いのかと思って、手で先端の当たる場所を調整する。
[p]
[voice storage="data1/ボイス/v_ufj6123.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んくっ……！　んっ……はっ……！」入らない……位置は間違ってないと思うんだけど、やっぱり始めるまでに時間をおいたのがいけなかったのかな。
[p]
[voice storage="data1/ボイス/v_ufj6124.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ど、どうぞ遠慮なくっ……？」
[p]
[voice storage="data11/ボイス/v_yuu0968.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん……進めようとしてるんだけど、入らなくてっ……」しかも不安に思ったことが的中した……硬さがなくなってきた……これじゃとても入らない。
[p]
[voice storage="data11/ボイス/v_yuu0969.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユーシェごめん……」
[p]
[voice storage="data1/ボイス/v_ufj6125.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「な、なんですっ……？」
[p]
[voice storage="data11/ボイス/v_yuu0970.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「やっぱりさっきの……感想教えてもらっていいかな」
[p]
[voice storage="data1/ボイス/v_ufj6126.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「感想？」
[p]
[voice storage="data11/ボイス/v_yuu0971.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「その……僕のを見た」
[p]
[voice storage="data1/ボイス/v_ufj6127.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「小さかったときはよく見えませんでしたけど、大きくなってからはつるんとしてかわいいと思いました」なんでこれで大きくなるかな……でもこれで続けられそうだ。
[p]
[voice storage="data11/ボイス/v_yuu0972.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「んっ……！」
[p]
[voice storage="data1/ボイス/v_ufj6128.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ふっ……」先端が少しめりこんだ……でも最初さえ入れば全部いけるものかもしれない。
[p]
[voice storage="data11/ボイス/v_yuu0973.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「えいっ……！」手も使って押しこんでみた。親指でぐいと奥へ押しだしながら腰を前に進める。
[p]
[voice storage="data1/ボイス/v_ufj6129.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んぐッ……！」い、今のは明らかに痛そうな声だった……ユーシェの痛そうな声を聞くと、途端にこっちも……硬さがなくなる……。
[p]
[voice storage="data1/ボイス/v_ufj6130.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んぐぐっ……くっ……ん？　んんっ……？」
[p]
[voice storage="data1/ボイス/v_ufj6131.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「な、なか、なかなかにっ……ま、まあ覚悟はしていましたけどっ……」
[p]
[voice storage="data11/ボイス/v_yuu0974.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ご、ごめん……すぐ済ませるからっ……」と言いつつ自信がない。すぐ済ませられるものなのか……硬さももつかわからないし。
[p]
[voice storage="data1/ボイス/v_ufj6132.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ん、んうっ、んぐぐぐっ……んくっ……だ、あぐぐあぐあああっ……！」
[p]
[voice storage="data1/ボイス/v_ufj6133.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「けっ、けけっ、けっこう痛いですわねっ……だ、だだっ……あああああっ……」ですわになってる……理性が働いてないってことは相当痛いってことじゃないかな……。めりめりと肉の裂ける感触はするものの、不思議と進む気配は全くない。こういうものだろうか。
[p]
[voice storage="data11/ボイス/v_yuu0975.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ごめん一気にいってみる……！　えいっ……！」
[p]
[voice storage="data1/ボイス/v_ufj6134.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あ、ちょっとまだ無理かもしれま……あぶっ！　あぐぐっ……ん、んぐっ……あううっ……！」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj12c.png"]
[voice storage="data1/ボイス/v_ufj6135.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「痛いっ……あ、ああッ……いたっ、いだだっ……むり、むりかもしれまっ……いた、痛いですわっ！」
[p]
[msgshow]
[voice storage="data1/ボイス/v_ufj6136.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「いた、いたたっ……いったあああぁー……！　無理っ、無理ですわっ……これ無理……いだっ、いたたたたっ……！」
[p]
[stopbgm]
[voice storage="data11/ボイス/v_yuu0976.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「えいっ！」
[p]
[font size="29:29"]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュ.png"]
[playse storage="data9/効果音/se058.ogg" channel="1"]
[playse storage="data9/効果音/se059.ogg" channel="2"]
[layopt layer=13 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj6137.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ひぎぃ！」
[p]
[font size="48:48"]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="effect/集中線2"]
[cm]
ユーシェの手が高速で飛んできて、僕の胸元をわっしと掴んだ。
[p]
[font size="24:24"]
[layopt layer=13 page=fore visible=false]
[stopbgm]
[playse storage="data5/効果音/se208.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj6138.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あ、ああ、あああああ……い、いいいいっ……」
[p]
[voice storage="data1/ボイス/v_ufj6139.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「無理……無理です……ごめんなさい、今日はここまで……」
[p]
[voice storage="data11/ボイス/v_yuu0977.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「う、うん……こっちもどのみち駄目そう……硬くなくなっちゃって……ユーシェがかわいそうで」ユーシェの最後の悲鳴を聞いて、完全にへこたれてしまった。
[p]
[playse storage="data9/効果音/se821.ogg" channel="1"]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/ufj12d.png"]
ユーシェはぐってりと力尽きてしまった。よほど体力を使ったらしい。
[p]
[msgshow]
[voice storage="data1/ボイス/v_ufj6140.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「う、うう……こんなに難儀するなんて……一体なにが悪かったんですの……？」
[p]
[voice storage="data11/ボイス/v_yuu0978.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「事前準備が足りなかったのかも……僕も今度調べてみる……なにか間違ってたのかもしれないし」
[p]
[voice storage="data1/ボイス/v_ufj6141.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「うう、まだ痛いですわ……体を裂かれるようでしたわ……」
[p]
[voice storage="data11/ボイス/v_yuu0979.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん、裂いてたからね」
[p]
[voice storage="data1/ボイス/v_ufj6142.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「血が出るかと思いましたわ……」
[p]
[voice storage="data11/ボイス/v_yuu0980.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん、出るものらしいからね」
[p]
[voice storage="data1/ボイス/v_ufj6143.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「うう……二人の愛はとても深いというのに……悔しいですわ……」ユーシェが落ちこみかけてる……何かフォローできるといいんだけど。その頬を優しく手で撫でる。彼女の喜びそうな言葉を考えた。
[p]
[voice storage="data11/ボイス/v_yuu0981.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「もしかしてユーシェは他のひとよりきついのかも。ほら、体が細いから」
[p]
[voice storage="data1/ボイス/v_ufj6144.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「なるほど」そんなことがありえるのかはわからないけど、とりあえずこれでユーシェは納得してくれた。
[p]
[voice storage="data1/ボイス/v_ufj6145.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「それと、遊星さんのも大きかったのかも……」
[p]
[voice storage="data11/ボイス/v_yuu0982.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「そうでもないよ」
[p]
[qlie tag="savefilter" arg="0"]
[cm]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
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
[layopt layer=base page=fore visible=false]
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
[jump storage="scenario/本編/U11_01A.ks" target="*MAIN"]
