; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"敬語禁止令発布（二十分で撤回）\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L12_03C.ks" target="*MAIN"]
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
[cm]
[qlie tag="savefilter" arg="1"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12a.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
ルナをベッドへ横たわらせ、僕は彼女の顔を上から眺めていた。膝枕をしてもらっていた体勢から、体を起こしてルナを横に倒したら「背中が痛い」と言われたからだ。柔らかいこの場所まで運んできた。そのあとは何をすればいいのかもわからないまま、こういうものだろうとボタンを自然に外してしまった。正直、自分がこういうことをするとは思ってなかったから、どうしていいかわからない。でもここまで運んじゃったのも僕だしなあ……。しばらく考えていたら、それまでそっぽを見ていたルナ様の目がこちらへ向いた。
[p]
[voice storage="data1/ボイス/v_lun4380.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君……」
[p]
[voice storage="data14/ボイス/v_yuu0561.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ、はい」
[p]
[voice storage="data1/ボイス/v_lun4381.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「……なぜ敬語？」
[p]
[voice storage="data14/ボイス/v_yuu0562.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「いま僕、敬語でした？　あ、本当だ。敬語ですね」
[p]
[voice storage="data1/ボイス/v_lun4382.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「わかっているなら直せ」
[p]
[voice storage="data14/ボイス/v_yuu0563.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「え、無理ですよ。十ヵ月弱も敬語で接してたのに」
[p]
[voice storage="data1/ボイス/v_lun4383.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「まさかとは思うが……君、ちょっと私のことを呼んでみろ」
[p]
[voice storage="data14/ボイス/v_yuu0564.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ルナ」様。は飲みこんだ。Ｓの発音を口から漏らしそうになった瞬間、睨まれたからだ。
[p]
[voice storage="data1/ボイス/v_lun4384.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「さすがに一度呼んだから名前は大丈夫か。だがそれはいいとしても、私と君の間柄で敬語もないだろう」
[p]
[voice storage="data14/ボイス/v_yuu0565.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「そうでしょうか」
[p]
[voice storage="data1/ボイス/v_lun4385.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君は。言ってる側から直す気ゼロだな。りそなから聞いたが、君はあの傲慢な男の弟なんだろう？　傍流とは言え大蔵家の人間なら、私に対して気を使う必要がない。しかも同い年だ、敬語はよせ」
[p]
[voice storage="data14/ボイス/v_yuu0566.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「はい。理解しております」
[p]
[voice storage="data1/ボイス/v_lun4386.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「もう君アレだろう。口調こそ敬語だが、私のこと馬鹿にしてるだろう。それはおちょくってるレベルだ。対等に喋れ」
[p]
[voice storage="data14/ボイス/v_yuu0567.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「無理ですよう。お会いしてからずっと使用人として仕えてきたのに」
[p]
[voice storage="data1/ボイス/v_lun4387.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「くっ。君のことは真実好きだが、ここまで根が深いとさすがに不安を覚えるな。どうしたらあの傲慢な男の弟がこんな謙虚に育つんだ」
[p]
[voice storage="data14/ボイス/v_yuu0568.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「生い立ちについてはいずれ話しますが、わりとどんよりした話になるので、いまは明るい話題を優先させたいと思います」
[p]
[voice storage="data1/ボイス/v_lun4388.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「敬語をやめろと強く命令すればやめるのかもしれないが、それでは何の意味もないしな……」ルナはぶつぶつと対策を考えた後に「仕方ないな」と呟いた。なんだろう、怒ってる感じではないみたいだけど……あれ、顔が赤い？
[p]
[voice storage="data1/ボイス/v_lun4389.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はっきりと言うが、君は私の恋人だろう」
[p]
[voice storage="data14/ボイス/v_yuu0569.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「は、はい。そうです」ホントにはっきり言うなあ。面と向かって言われるととても照れる。ルナの赤くなった理由がわかった。
[p]
[voice storage="data1/ボイス/v_lun4390.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「これから色々なひとに紹介する機会が増えるんだ。そのときまで私に敬語を使われては困る。君は、この桜小路ルナの恋人という自覚を持って、私を含めた世間と接しろ」なるほど。ルナの恋人になるなら、度胸や肝っ玉もこれからは鍛えなくちゃいけないな。
[p]
[voice storage="data14/ボイス/v_yuu0570.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん、わかった。これからは気を付ける。まだ咄嗟のときは自然に出ちゃうこともあるだろうけど」
[p]
[voice storage="data1/ボイス/v_lun4391.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん。いいぞ、直ったじゃないか。これからはその調子だ」僕が使用人だった頃に、敬語を使う自分がルナの恋人として紹介されたら不安に思ったはずだ。これからは朝日としての自分が見たときに、ルナの恋人として許せる男子でいるように心掛けよう。
[p]
[voice storage="data1/ボイス/v_lun4392.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「さて、第一ステップが済んだところで、もう一つ要求がある」
[p]
[voice storage="data14/ボイス/v_yuu0571.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん、いいよ。何でも言って」
[p]
[voice storage="data1/ボイス/v_lun4393.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あの兄から名前は聞いたものの、私はまだ君から正式な自己紹介を受けていない」
[p]
[voice storage="data14/ボイス/v_yuu0572.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ」本当だ。今日までルナと会ってなかったから、すっかり忘れてた。
[p]
[voice storage="data1/ボイス/v_lun4394.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「恋人として、君から正式な挨拶はされたいものだな」
[p]
[voice storage="data14/ボイス/v_yuu0573.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「その通りだね。遅れてごめん、それじゃ改めて。大蔵家の次男、遊星です。生まれはマンチェスター。好きなひとは桜小路ルナさん。尊敬しているのは、僕の世界を変えてくれたジャン」
[p]
[voice storage="data1/ボイス/v_lun4395.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「桜小路家の末女ルナだ。将来はデザイナーになるのが夢だ。服飾のこと以外にあまり興味はないが、最近ハマっている恋愛にはのめり込んでみてもいいかなと思っている。他の好みは私より君の方が知っている」
[p]
[voice storage="data14/ボイス/v_yuu0574.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「それと改めて告白もしたい。僕はルナと付きあいたい」
[p]
[voice storage="data1/ボイス/v_lun4396.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「お受けしよう。君のことが好きだ」お互いの自己紹介が終わるとくすりと微笑みあった。これで正式な交際のお申しこみができた。
[p]
[voice storage="data14/ボイス/v_yuu0575.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「嬉しいな。お屋敷では『不純な行為は求めない』って拒否され続けたから。好きだって言葉も言えなかったし」
[p]
[voice storage="data1/ボイス/v_lun4397.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君は正式な付きあいができると知っていたからいいじゃないか。私が同性を好きになってしまって、どれほど一人で悩んだと思ってる」
[p]
[voice storage="data14/ボイス/v_yuu0576.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ。そ、そうだね。それは申し訳ないことしたかも。同性と付きあおうなんて踏みこむには、相当の勇気がいるね」
[p]
[voice storage="data1/ボイス/v_lun4398.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「それも最後は私から認めたんだ。あのときの私の緊張が君にわかるか」
[p]
[voice storage="data14/ボイス/v_yuu0577.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ごめん」僕は素直に謝った。あの日のルナは本当にかわいかったから。でもこんなこと言ったら怒るかもしれないけど「不純な関係を求めたい」なんて言われたから、同じくらいドキドキはしたんだよ。
[p]
[voice storage="data1/ボイス/v_lun4399.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「と、いうよりだな……」
[p]
[voice storage="data14/ボイス/v_yuu0578.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_lun4400.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「『不純な行為』というだけなら、いまもしてるわけだが……」
[p]
[voice storage="data14/ボイス/v_yuu0579.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ……そ、そうだったね」だけどそんなこと言われたら胸が熱くなってくるからやめて欲しかった。あ、いや……熱くなった方がいいんだ。朝日のときだって、ルナにあと少しで体を許そうと思ってたんだ。許す側が今とは逆だけど。
[p]
[voice storage="data14/ボイス/v_yuu0580.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「じゃああの……今から進めようと思うんだ」
[p]
[voice storage="data1/ボイス/v_lun4401.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「宣言されると困るが、拒否はしないから好きにしてくれ」ルナは目を逸らした。きっと、相当に恥ずかしいんだと思う。
[p]
[voice storage="data14/ボイス/v_yuu0581.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「そんな心理状態のルナにこんなことを聞くのは申し訳ないんだけど……」
[p]
[voice storage="data1/ボイス/v_lun4402.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん、なんだ？　遠慮はしなくていいと言っただろう。堂々と振るまえ」
[p]
[voice storage="data14/ボイス/v_yuu0582.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「この後ってどう続けるかわかる？　マンチェスター時代にも保健体育のスクーリングは受けてなくて……あんまり興味なかったから自分で勉強したりもしてないし」
[p]
[voice storage="data1/ボイス/v_lun4403.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君は。うら若き乙女になんてことを聞くんだ。しかも未経験の私に手ほどきをしろと？」
[p]
[voice storage="data14/ボイス/v_yuu0583.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「こればかりはいま調べる時間もなくて。本当にごめん」
[p]
[voice storage="data1/ボイス/v_lun4404.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「まあ君の生い立ちも知らないし、お互いのためだから文句は言えないな……他の女性を知らないというのはそこそこ気分もいいし」
[p]
[voice storage="data14/ボイス/v_yuu0584.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「そうなんだ？」
[p]
[voice storage="data1/ボイス/v_lun4405.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日の初めてのひとには私がなりたいと思ってたんだ」それは……どうなんだろう。僕に遊星を望んだのはルナなのに。
[p]
[voice storage="data1/ボイス/v_lun4406.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「じゃあまずは、順当に服でも脱がしてみたらどうだ。自分で脱げとは言うなよ」
[p]
[voice storage="data14/ボイス/v_yuu0585.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「……いいのかな」
[p]
[voice storage="data1/ボイス/v_lun4407.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「自分で言わせて今さら何を。こっちが君のことを剥くぞ」ルナにむんずとシャツを掴まれた。でもきっと勘違いしてるから首を横に振る。
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se208.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu0586.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「まだ僕の知らないルナの肌を見てもいいのか確かめておきたいと思って」やっぱり予想外だったみたいで、ルナの目が丸くなった。人前で肌を見せることに抵抗を覚えているルナだ。水着姿までは自分から見せてくれたけど、あまりに図々しくこちらから踏みこむことは憚られた。それがくどいと思われるか、好意だと受けとってもらえるかは本人次第だけど……。
[p]
[voice storage="data1/ボイス/v_lun4408.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「もちろん他の相手なら嫌だ。本当のことを言えば興味本位で目を向けてくる相手には、顔を見られるのも嫌悪する」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun4409.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「でも君になら構わない。私の体と心で君に隠すべき場所なんてひとつもない」
[p]
[voice storage="data14/ボイス/v_yuu0587.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ルナ……」ルナは僕の言葉に対してネガティブな反応なんてしなかった。
[p]
[voice storage="data14/ボイス/v_yuu0588.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「じゃあ今の言葉を借りて、ルナの心の中を見せてもらう気持ちで」
[p]
[voice storage="data1/ボイス/v_lun4410.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うん。こちらの準備はできてる」
[p]
[voice storage="data14/ボイス/v_yuu0589.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「開くよ」
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12b.png"]
シャツを開くと、生地より白いルナの肌が露になった。綺麗だな……日焼けの跡なんて少しもない。まだ誰も足跡を付けていない雪原みたいだ。
[p]
[voice storage="data1/ボイス/v_lun4411.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あー……」ルナは目を微妙に動かしつつ、手で一度隠そうとして、でもいけないと思ったのかまたすぐに元の位置へ戻した。
[p]
[voice storage="data1/ボイス/v_lun4412.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「しかし君はあれだな。やはり服を脱がすのは慣れているな」
[p]
[voice storage="data14/ボイス/v_yuu0590.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「『やはり』ってどうして？」
[p]
[voice storage="data1/ボイス/v_lun4413.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「自分でも着ていたから。勝手はわかってるだろう」
[p]
[voice storage="data14/ボイス/v_yuu0591.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うーん、女装してた話を今されると微妙な気持ちになるかも」
[p]
[voice storage="data1/ボイス/v_lun4414.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「似合ってた」嬉しくない。話題を変えたくて彼女の体を見ていたら、ちょうど適した話の種を見つけた。
[p]
[voice storage="data14/ボイス/v_yuu0592.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「この下着、もしかしてお気に入りだった？　洗濯してるときにローテーションが多かったから」
[p]
[voice storage="data1/ボイス/v_lun4415.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君、間違っても屋敷のみんなにそういうこと言うなよ。私だから許すが、訴えられたら負けるからな？」そうだった……僕もルナだから気楽に話しちゃったけど、あまりに不謹慎だった。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun4416.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「まあでも今のでだいぶ照れは軽減された。触れても構わない。よしこい」ルナが覚悟を決めてる内に……と思い、下着の上から手をのせてみた。
[p]
[voice storage="data1/ボイス/v_lun4417.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「なるほど、君の第一手はそれか。ふん、予想通りだな」
[p]
[voice storage="data14/ボイス/v_yuu0593.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「将棋みたいだね」
[p]
[voice storage="data1/ボイス/v_lun4418.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「これも一種の勝負みたいなものだろう。私は君に声をあげさせてみせる」出るのかなあ、声……。
[p]
[stopse channel="1"]
[voice storage="data14/ボイス/v_yuu0594.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ええとじゃあ次は……そうだ、肌に触れるね」
[p]
[voice storage="data1/ボイス/v_lun4419.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「肌？」
[p]
[voice storage="data14/ボイス/v_yuu0595.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん。ルナが僕の初めてのひとになりたいと言ってたように――」
[p]
[voice storage="data1/ボイス/v_lun4420.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君じゃない、朝日だ」
[p]
[voice storage="data14/ボイス/v_yuu0596.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うんじゃあ、朝日の初めてのひとになりたいと言ってたように、僕もルナの肌に触れる初めてのひとで嬉しい」
[p]
[voice storage="data1/ボイス/v_lun4421.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「……まあ初めてだな、確かに。採寸のときにべたべた触ってきた八千代を除けば」
[p]
[voice storage="data14/ボイス/v_yuu0597.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「恋人の前で他の女の話はやめて」
[p]
[voice storage="data1/ボイス/v_lun4422.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「乙女か。君は相変わらず八千代に対する嫉妬心が強いな」うん、強いよ。今でも勝ててるか不安だし。悔しいのでルナの公認の下で触れるという自信を持って、その首筋を指でなぞった。
[p]
[voice storage="data1/ボイス/v_lun4423.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん……」一応、知識はあまりないって話はしたけど、男性と女性の大人を喜ばせるために何をすればいいか。授業で習ったことはある。あまり頭には入ってないけど。ただそれは恋人との睦言ではないから、服の脱がし方なんてものは教わらなかった。知識の断片として残っているのは愛撫の方法。僕は指に続いて、ルナの首筋へ舌を這わせた。
[p]
[voice storage="data1/ボイス/v_lun4424.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んっ……」そのまま鎖骨、肩のライン、閉じた脇へ舌を這わせて丹念に舐る。
[p]
[voice storage="data1/ボイス/v_lun4425.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んっ、ふッ……ほ、ほう……なかなかくすぐったいじゃないか」胸の周辺を舐めていくと、彼女は息を微かに乱しながら体を小さく震わせた。その肌が紅潮し始めてる……ルナの特徴というか、その興奮が視覚としてわかりやすい。気の毒だと思うけど、今の僕にとってはありがたい。何しろ初めてだから、何が正しいのかもよくわかってないんだ。下着が邪魔で外してしまおうかとも考えたけど、今はまだ彼女の許しを得てないから、露になっている肌を舐めつづけた。表に出ている肌は全て触れてしまおうという気持ちで舌を這わせた。
[p]
[voice storage="data1/ボイス/v_lun4426.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「くっ、んっ、ふうっ……ふッ、はっ……は、はは、君はこんなときでも丁寧だな……私の身体を大切に扱ってることが伝わってくる……」
[p]
[voice storage="data1/ボイス/v_lun4427.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん……んっ、うっ……そうして一心に舐めてもらっているとだな……まるで君が従順な犬のようで……はは、かわいいじゃないか……んっ」肌がかなり紅潮してる。ルナの興奮が高まってるんだ。よくわからないけど、上半身だけでも反応してくれるものなのかな？　それともこれが正しい？　ルナが喜んでくれてる？
[p]
[voice storage="data14/ボイス/v_yuu0598.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「いま気持ちいい？　これで合ってる？」
[p]
[voice storage="data1/ボイス/v_lun4428.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君は……聞くな、私に……自分の感覚で続けろ……」
[p]
[voice storage="data14/ボイス/v_yuu0599.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん……」元から主人に従順でいたつもりだし、犬のようだとルナが言うならそのイメージでいこう。上品で従順で、主人を喜ばせるためだけに舌を這わせるような……。
[p]
[voice storage="data1/ボイス/v_lun4429.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んっ……うっ、君……より、なんだかねっとりと……」唾液を先端へたっぷりと付け、舐めるよりなぞることを意識して……彼女の反応を確かめつつ、息の乱れる場所を探しながら……何度も。
[p]
[voice storage="data1/ボイス/v_lun4430.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん、んんッ……！　よ、よせ、くすぐったさが増した……んっ、はっ……はあっ、んっ……」
[p]
[voice storage="data1/ボイス/v_lun4431.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うっ、くっ……んっ、なんだこれ……んんっ、はッ……やっ、君……ちょ、はっ……んんっ！」
[p]
[voice storage="data1/ボイス/v_lun4432.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はっ、ああッ……な、んか私の肌……おかしいぞ、こんなにくすぐったいのは……ううっ、ひっ」こういうものなのか、それともルナの身体が反応しやすいのかな？いずれにしても今のところ成功してるみたいだ。じゃあ次のステップ……。
[p]
[voice storage="data14/ボイス/v_yuu0600.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「他の場所も、舐めたいと思う」
[p]
[voice storage="data1/ボイス/v_lun4433.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「な、なるほど……君に任せよう」
[p]
[voice storage="data14/ボイス/v_yuu0601.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「というわけで、制服は脱がせてしまおうと思う」
[p]
[voice storage="data1/ボイス/v_lun4434.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「くっ、私が朝日の制服を先に脱がすつもりでいたのに……！」ルナは朝日に未練たっぷりだなあ。ちょっと自分に不安を覚えてきた。
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12c.png"]
[voice storage="data1/ボイス/v_lun4435.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ふふ、ふふふふ……これは相当に恥ずかしくなってきたぞ？」大丈夫かな。笑ってるみたいだけど、怒ってるわけじゃないと信じたい。照れ隠しだと嬉しい。
[p]
[voice storage="data14/ボイス/v_yuu0602.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「じゃあ続きを……」
[p]
[voice storage="data1/ボイス/v_lun4436.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「待て待て待て。待て待て待て待て」腹部へ顔を近付けたら、わっしと頭を押さえつけられた。けっこうがっちりと掴まれていて、弱い力ながらも本気なのが伝わってくるから抵抗できない。
[p]
[voice storage="data14/ボイス/v_yuu0603.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「やめた方がいい？　ルナの嫌がることはしないよ」
[p]
[voice storage="data1/ボイス/v_lun4437a.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「嫌じゃない。君を相手に、拒否をしたりはしないが、ここを舐められたら自分がどうなるか怖い……ので、心の準備がしたい……」
[p]
[voice storage="data14/ボイス/v_yuu0604.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ、そういえば性別を明かそうとしたときも心の準備を待たされたような？　もしかしてルナって」
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12d.png"]
[voice storage="data1/ボイス/v_lun4438.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「臆病と言いたいのか」はっきりとは言いにくいから小さく頷いた。ルナは顔を真っ赤にしながら僕を睨みつけていた。
[p]
[voice storage="data1/ボイス/v_lun4439.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「普段から臆病なつもりはない。ただ言い訳を許してもらえるのなら、私だって恋愛自体が初めてなんだ」
[p]
[voice storage="data14/ボイス/v_yuu0605.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん。すごく嬉しい」
[p]
[voice storage="data1/ボイス/v_lun4440.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私も嬉しい。そして私の心を少しでも汲んでくれるのなら、初恋で、しかも相手が同性だと思い、勝手のわからないまま不安で仕方のなかった心情をある程度察してほしい」
[p]
[voice storage="data14/ボイス/v_yuu0606.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「大丈夫。最初から責めてなんてないよ」
[p]
[voice storage="data1/ボイス/v_lun4441.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そう言われると助かる。正直、君が打ち明けようとしてくれたときに私が話を聞いていれば、今回のように引きはなされることもなかったんじゃないかと反省していたところだ」
[p]
[voice storage="data14/ボイス/v_yuu0607.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「お互いにひととの付きあいに未熟な部分が沢山あるんだよ。何も反省することなんてないよ」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12c.png"]
[cm]
愛しさが溢れたから、お腹に抱きついて、その窪みにキスをした。ルナの口から甘い息が漏れた。
[p]
[voice storage="data1/ボイス/v_lun4442.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「今のは……ちょっと気持ち良かった」
[p]
[voice storage="data14/ボイス/v_yuu0608.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「心の準備はできたっぽい？」
[p]
[voice storage="data1/ボイス/v_lun4443.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「かかってこい」気持ち良かったと言ってくれるなら、この好意を続けてみよう。ルナのお腹全体を舌で舐めていくと、カタツムリが這った跡のように唾液の道筋ができていく。
[p]
[voice storage="data1/ボイス/v_lun4444.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん、ふふ、ははっ……く、くすぐったいな。はは、んっ、ふうっ……んんっ、ふっ……」
[p]
[voice storage="data1/ボイス/v_lun4445.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はは、ははは……脇はよせ、んっ……よ、よせ……んっ、はっ、んうっ……！　ま、まっ……んんっ、んッ！」ルナのおなか綺麗だな……これでもかと言うほど無駄な肉がない。本当に、折れてしまいそうな……。
[p]
[voice storage="data1/ボイス/v_lun4446.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んっ、まて、なにかおかし……んっ、はっ、んんっ、やっ……ヘ、ヘンな声が漏れっ……やっ！」
[p]
[voice storage="data1/ボイス/v_lun4447.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んっ、ふあっ、はっ……ん、んんっ、んっ、くっ……や、やめっ……んぅ、んッ……う、ううぅ……」
[p]
[voice storage="data1/ボイス/v_lun4448.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「わ、私が待てといったら待て……んんっ、くぅ……うぅ、んっ……んんッ！」
[p]
[voice storage="data14/ボイス/v_yuu0609.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「でも、もう主従関係ってわけじゃないし」
[p]
[voice storage="data1/ボイス/v_lun4449.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うう、私の朝日はこんなに生意気じゃなかった……んっ、んんんッ……はっ、はあっ」ルナは文句を言ってるけど僕は朝日じゃないので無視をした。代わりに、ガーターベルトの上に着けている下着を注視する。生地の中心部の色が濃くなっている。ハウプトマン先生が、女性の本音を確かめる方法が二つあると言っていた。一つはヒールの音の高さで、もう一つは下着の色だ。先生の顔を思いだしたら、真剣に聞いていなかった彼の授業の内容も思いだした。女性の身体を喜ばせたいのなら、反応を確かめながら優しく、ときには情熱的に愛してあげるといい。僕はルナの下着を二本の指でゆっくりと押してみた。
[p]
[voice storage="data1/ボイス/v_lun4450.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん、くっ……！　ふ、触れる前に一声かけて欲しいものだな……」
[p]
[voice storage="data14/ボイス/v_yuu0610.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「一声かけたら乙女にそういうことを聞くなと言われるかなって」
[p]
[voice storage="data1/ボイス/v_lun4451.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「正解だ……だけど私の朝日は、そんなに小賢しいことを言ったりはしなかった……んっ、んうっ、んんぅ……んッ！」くにくにと指を動かすと、ルナの声は徐々に熱度を上げていった。それどころか、指に絡まる粘液の量も増えてきた。これは、こういうものでいいのかな。
[p]
[voice storage="data1/ボイス/v_lun4452.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んっ、ふっ……んんっ、ふ、ふふっ……その辿々しさがいいな……朝日らしくて安心できる」朝日じゃないのに。くにくに。
[p]
[voice storage="data1/ボイス/v_lun4453a.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はッ、やっ……声が漏れ……んっ！　ううっ……やっ！　やっ、はッ、んんっ……！」
[p]
[voice storage="data1/ボイス/v_lun4454.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「よ、よくわからないが……こ、これはもういい……んんッ……次のステップへ進もう」
[p]
[voice storage="data14/ボイス/v_yuu0611.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「次のステップ？」
[p]
[voice storage="data1/ボイス/v_lun4455.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君の身体にある、私にはないものを私にしかない場所へ入れるのが最終目的だろう……さあこい」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12c.png"]
[cm]
それは下着を脱がすということでいいのかな。とても怒られそうなんだけど。ただ、それ以前の問題として……。
[p]
[voice storage="data14/ボイス/v_yuu0612.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「えっと、趣旨はわかった。僕も何をするのかは理解できてると思う」
[p]
[voice storage="data1/ボイス/v_lun4456.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そうでないと困る。今日は君と一つになりたいと強く願っている」
[p]
[voice storage="data14/ボイス/v_yuu0613.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「でも諦めざるを得ないかもしれない。どうも僕の準備ができてなくて」
[p]
[voice storage="data1/ボイス/v_lun4457.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「準備？　君、嫌なのか」
[p]
[voice storage="data14/ボイス/v_yuu0614.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「嫌なんて気持ちは全然ないよ。ただあの、体の準備っていうか」
[p]
[voice storage="data1/ボイス/v_lun4458.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「よくわからない。そんなもの百聞は一件に如かずだ、見せてみろ」
[p]
[voice storage="data14/ボイス/v_yuu0615.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「恥ずかしいから無理」ルナの表情が強張った。言いたいことはとてもわかる。でもここまでは自然な流れだったし、何のムードもなしに服を脱げというのは無理だよ。
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12d.png"]
[voice storage="data1/ボイス/v_lun4459.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「つまりは私の体は見たいが、自分の体を見せるのは嫌だと……と、言いかえしたいところだが、君の身体の事情も気になる。まずはそっちから相談してみろ」
[p]
[voice storage="data14/ボイス/v_yuu0616.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「いや、あの。してなくて」
[p]
[voice storage="data1/ボイス/v_lun4460.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「なにを」
[p]
[voice storage="data14/ボイス/v_yuu0617.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「…………」周りに誰もいないのはわかっていても、普通の声で口に出すのが憚られたので彼女の耳元で囁いた。
[p]
[voice storage="data1/ボイス/v_lun4461.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「なに、ぼっき？」だけど僕の彼女への気遣いは粉々にされた。この手の単語はルナが嫌がるかと思って小声で聞いたのに。
[p]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun4462.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私には経験がないから対処法がわからない。君は今までぼっきをしたことがあるのか？」
[p]
[voice storage="data14/ボイス/v_yuu0618.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ルナの声でその単語は聞きたくなかったかも……次からは指示代名詞でお願いしていいかな……」そう伝えた僕が悪いのは重々承知なんだけど、辞書的な言葉で言わないとルナが理解できなかっただろうしなあ……。
[p]
[voice storage="data1/ボイス/v_lun4463.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いや君、それは私を神聖化し過ぎだ。光栄だが」
[p]
[voice storage="data14/ボイス/v_yuu0619.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ、問題はまさにそれだと思う。僕にとってルナは性欲の対象じゃないというか」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun4464.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「非常に気分が悪いな。なんだそれは。私は君に女性として認識されていないのか。じゃあ一体、どういう対象だというんだ」
[p]
[voice storage="data14/ボイス/v_yuu0620.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ルナのことは尊敬と憧れの対象として見てたんだ。それにとても綺麗な体をしてるし、芸術品として見てる感覚の方が強いよ」
[p]
[voice storage="data1/ボイス/v_lun4465.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「大変に気分がいい」ルナは寝転がりながらも、満足気な顔で背中を反らした。そのままの体勢で、僕に制服のポケットから携帯電話を取りだせと指示をする。
[p]
[voice storage="data1/ボイス/v_lun4466.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君の言い分は一理ある上に、私の心を愛情で満たし、充分に満足させた。いいだろう、桜小路ルナの名にかけて、君の身体上の問題はなんとかしよう」できるかなあ。この時点で既に「これで体が反応しなかったらルナに恥をかかせる」というプレッシャーで、僕の心情的に興奮とは逆のベクトルへ向かってるんだけど。
[p]
[voice storage="data1/ボイス/v_lun4467.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「その単語をケータイで検索すれば……くっ、余計な画像を見てしまった。非常に気分が悪い……だが問題は解決した」
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1" loop="4"]
[voice storage="data1/ボイス/v_lun4468.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「どうやら性的興奮によって起こる現象らしい。ということは、君の性的嗜好を調べれば解決する。今までどのような場合に君の体は反応した？」
[p]
[voice storage="data14/ボイス/v_yuu0621.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ、あんまり意識したことないかなあ……女性の裸はヌードデッサンで何度も見てきたし、今までそういう経験をしたいと思ったこともなかったから……」
[p]
[voice storage="data1/ボイス/v_lun4469.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「喜んでいい。この私が恥を忍んで卑猥な画像を検索した。これを見るといい」
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu0622.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「グラマラスな外人さんだね」
[p]
[voice storage="data1/ボイス/v_lun4470.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「海外育ちにはこっちの方が良いかと思ったが、外人の画像では駄目か……では日本人ならどうだ」
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu0623.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「多分この体、手術してるね」
[p]
[voice storage="data1/ボイス/v_lun4471.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「冷静だな……それなら二次元ではどうだ」
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu0624.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「目と胸が大きいね」
[p]
[voice storage="data1/ボイス/v_lun4472.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君に性的興奮をもよおさせるのはかなり面倒そうだな……ん、待てよ。要は君に羞恥心を覚えさせればいいわけだな？　この私も服を脱がされたときは、恥ずかしながら君の顔が見られなかった」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun12d.png"]
[voice storage="data14/ボイス/v_yuu0625.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「そういう……ものですか？」確かに服を脱げと言われたら恥ずかしいと思うけど、しばらく経てば、今のルナみたいに慣れてしまいそうな気もする。
[p]
[voice storage="data1/ボイス/v_lun4473.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君に恥じらう顔には心当たりがある。今すぐウィッグを着けろ」
[p]
[voice storage="data14/ボイス/v_yuu0626.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「え？」この状況で想定もしていなかった選択肢に、思わずきょとんとしてしまった。だけどルナは否定しようとしない。どうやら本気みたいだ。
[p]
[voice storage="data14/ボイス/v_yuu0627.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「え、ウィッグってあそこにある……今すぐ？　どうして？」
[p]
[cm]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun4474.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君はこの私が信じられないのか。今は私の言葉に従え。わりと自信がある、間違いなく君は興奮する」しないと思うけど……というより、こんなことで興奮はしたくない。でもルナの目におふざけの色はなかったから、渋々ながらもウィッグを着けてみた。
[p]
[cm]
[voice storage="data1/ボイス/v_lun4475.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日」
[p]
[playse storage="data5/効果音/se153.ogg" channel="1"]
[cm]
桜が満開になったかのような喜色全開の声だった。
[p]
[voice storage="data1/ボイス/v_lun4476.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「会いたかった……できればメイド服か制服の姿で会いたかったが、今だけはそのままでも許そう。私の大切な朝日だ」
[p]
[voice storage="data14/ボイス/v_yuu0628.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「お、大蔵遊星の存在意義が軽くなってきたよ？」
[p]
[voice storage="data1/ボイス/v_lun4477.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日は私に対等な口の利き方などしない。きちんと敬語を使え。朝日になりきれ」僕は呆然とした。この子は一体なにを言っているんだろう。
[p]
[voice storage="data14/ボイス/v_yuu0629.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「敬語をやめて、自分の恋人であることを自覚しろと言ったのはルナだよ？」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun4478.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「それは普段の問題だ。ウィッグを取っている状態の君は、日常会話まで敬語を使おうとしていただろう。それは非常に問題があるので注意した」
[p]
[voice storage="data1/ボイス/v_lun4479.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「だがここまでの会話を聞いているに、その悪癖はもう直っただろう。睦事の戯れにまで堅苦しいことを強要しようとは思わない。つまり今は朝日になりきれ」言ってることに一理あるような無理でしかないような。あまりの言い分に僕は言葉が出せなかった。
[p]
[voice storage="data1/ボイス/v_lun4480.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「それでは約束の性的興奮についてだが」
[p]
[voice storage="data14/ボイス/v_yuu0630.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_lun4481.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「胸を見せろ」
[p]
[voice storage="data14/ボイス/v_yuu0631.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「は？」
[p]
[voice storage="data1/ボイス/v_lun4482.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いま言ったままの意味だ。シャツを捲り、私に胸を見せてほしいと言っている」ルナの口調は主人であった頃のものだった。
[p]
[voice storage="data14/ボイス/v_yuu0632.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「い、いやその。なんだか、この格好でその命令は恥ずかしくて」
[p]
[voice storage="data1/ボイス/v_lun4483.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「敬語を使えと言っている。そして胸を見せろ」
[p]
[voice storage="data14/ボイス/v_yuu0633.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「は、恥ずかしいです」僕は思わず目を逸らした。そしてそのとき、とんでもない事実が自分の身体を襲っていることに気が付いた。少し大きくなってる……！
[p]
[playse storage="data5/効果音/se812.ogg" channel="1"]
[cm]
よくない、これはいけないと思えば思うほど、身体の反応が増してきた。しかもこの状態に気付かれたらと思うと……！
[p]
[voice storage="data1/ボイス/v_lun4484.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「胸が嫌なら足でいい。ズボンを脱げ」
[p]
[voice storage="data14/ボイス/v_yuu0634.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ええっ！？」
[p]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun4485.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私がいまどんな格好をしているか見えてないのか？　私が脱げと言ったら脱げ」
[p]
[voice storage="data14/ボイス/v_yuu0635.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「む、無理です。できません」
[p]
[voice storage="data1/ボイス/v_lun4486.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「どうしてだ。これから私たちは繋がるんだろう？　それには服を脱がないと進めないじゃないか」
[p]
[voice storage="data14/ボイス/v_yuu0636.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「先ほども申しました通り、体の準備ができていません。だから無理です」
[p]
[playse storage="data5/効果音/se021.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun4487.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ほう」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se103.ogg" channel="1"]
[cm]
次の瞬間、とてつもない速さの手が僕の大切な場所を掴んだ。抵抗する余裕も恥ずかしがる暇もなかった。
[p]
[voice storage="data14/ボイス/v_yuu0637.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「やっ」あ。しかもこの十ヵ月間、散々練習してきたものだから、うっかり女性らしい悲鳴を口から。
[p]
[voice storage="data1/ボイス/v_lun4488.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日。大きくなってるな？」わしわしと手を握られた。初めて触れられ、その上に弄ばれて、ますます大きくなっていく自分の体。
[p]
[voice storage="data14/ボイス/v_yuu0638.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「そ、そんな場所を、そのお手で掴んではいけません……ルナ様」
[p]
[voice storage="data1/ボイス/v_lun4489.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私に『様』を付けて呼んだな？」
[p]
[stopse channel="1"]
[cm]
嬉しそうな顔だった。僕の心は完全に朝日の頃に戻ってしまっていた。
[p]
[voice storage="data1/ボイス/v_lun4490.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「強引な真似をしてすまないと思っている。でも君に興奮したと認めさせるための方法がこれしかなかった」
[p]
[voice storage="data1/ボイス/v_lun4491.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そんな君の顔を見ていたら、私も興奮してきたみたいだ。さ、これなら始められるんじゃないか？」
[p]
[voice storage="data14/ボイス/v_yuu0639.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うう……はい」
[p]
[voice storage="data1/ボイス/v_lun4492.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「まだ抵抗があるみたいだが、自分の名前を言ってみろ。間違えたら手を捻る」
[p]
[voice storage="data11/ボイス/v_asa3269.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「小倉朝日です……」
[p]
[voice storage="data1/ボイス/v_lun4493.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「不満そうだな」指でくりんと先端を捻られた。意識せず震える僕の体。
[p]
[voice storage="data11/ボイス/v_asa3270.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「小倉朝日です」
[p]
[voice storage="data1/ボイス/v_lun4494.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うん、良し。じゃあ一つになろう」ルナ様から求められた。僕は嬉しさと複雑さで戸惑いながらも、繋がりやすそうな形に体勢を移行した。
[p]
[voice storage="data1/ボイス/v_lun4495.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「それと出来ればメイド服がいい」
[p]
[voice storage="data11/ボイス/v_asa3271.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい、ルナ様の言うことに従います……」
[p]
[cm]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun13a.png"]
[voice storage="data1/ボイス/v_lun4496.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日の体におかしなものが付いている……」そして自分から言いだしたにも関わらず、ルナ様は入り口に宛てがわれた僕の体を見て眉を顰めさせていた。
[p]
[voice storage="data11/ボイス/v_asa3272.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「えと、それなら見ない方がいいのでは」
[p]
[voice storage="data1/ボイス/v_lun4497.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そうする。それと正直に言えば、自分の体に異物が入っていく様を見るのも中々に怖い」もっとルナ様から僕の体が見えにくい体勢にすれば良かったのかな。でもスカートが邪魔だったし、お互いにこの体勢が一番進めやすそうだから許してほしい。
[p]
[voice storage="data1/ボイス/v_lun4498.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「まあそれも朝日と繋がると思えば耐えられるか」
[p]
[voice storage="data11/ボイス/v_asa3273.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あの、先ほどから疑問には思っていたのですが。ルナ様は『朝日』のときは呼んでくれるのに『遊星』のときは名前を一度も呼んでくれていませんよね？」
[p]
[voice storage="data1/ボイス/v_lun4499.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そうだったかな。覚えてない」
[p]
[voice storage="data11/ボイス/v_asa3274.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「私は覚えてます。『君』としか呼んでくれてません。『遊星』って呼んでください」
[p]
[voice storage="data1/ボイス/v_lun4500.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「まだ恥ずかしい」ルナ様は『ぷいっ』とそっぽを向いた。。
[p]
[voice storage="data1/ボイス/v_lun4501.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「大蔵遊星のことは私の中で将来を誓った婚約者という位置付けだ。以前から話を何度も聞いて恋焦がれている許嫁みたいなものだな」
[p]
[voice storage="data11/ボイス/v_asa3275.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「それは、ちょっと嬉しいですね。照れます」
[p]
[voice storage="data1/ボイス/v_lun4502.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「対して朝日は私の恋人だ」
[p]
[voice storage="data11/ボイス/v_asa3276.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「意味がわかりません」前に、湊からも似たようなことを言われたけど、そんな風に切りわけられるものなのかな。
[p]
[voice storage="data1/ボイス/v_lun4503.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「大蔵遊星とは大人になってから分別のあるお付きあいをしよう。それまでは朝日とバカップルのような日々を過ごしたい。彼女は誰にも渡さない。超好き。愛してる」
[p]
[voice storage="data11/ボイス/v_asa3277.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「嬉しいですけど目を覚ましてください。そのひとたち同一人物です。遊星も朝日も同じひとです」
[p]
[voice storage="data1/ボイス/v_lun4504.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「違う。断じて違う。一粒で二度おいしい」
[p]
[voice storage="data11/ボイス/v_asa3278.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「今ここでウィッグを取ればいいのでしょうか」
[p]
[voice storage="data1/ボイス/v_lun4505.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「絶対取るな。これは命令だ。よし、これでいい。朝日が私の命に逆らうとは思わないからな」悔しいけど、確かに逆らえなかった。朝日としての僕の心はそう出来上がってしまっている。
[p]
[voice storage="data1/ボイス/v_lun4506.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私は朝日とまだまだ恋をしたいんだ。初めてのキスや、空き教室で抱きあったときのような胸の昂ぶりが恋しい。二人きりのときは朝日のままでいて欲しい」
[p]
[voice storage="data11/ボイス/v_asa3279.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はあ」
[p]
[voice storage="data1/ボイス/v_lun4507.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「気のない返事だな。もっとしゃきっと！」
[p]
[voice storage="data11/ボイス/v_asa3280.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい」本音を言えば女装はやめたい。というよりもここまで来ると僕だけじゃなく、ルナ様もヘンタイだと自覚してほしい。だけど喜んじゃってるし、どうしても朝日のままがいいみたいだし、言っても絶対聞いてくれないし、僕は抵抗するのを諦めた。
[p]
[voice storage="data11/ボイス/v_asa3281.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あ。ところで大変なことに気が付きました」
[p]
[voice storage="data1/ボイス/v_lun4508.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「今度はなんだ。この状況で興奮しないと言うのなら、次は足で踏んでやる」いえ、僕はＭじゃありません。と思いたいです。
[p]
[voice storage="data11/ボイス/v_asa3282.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「私が着替えている間、ルナ様に明日の衣装を着てもらえば良かったと思いまして。せっかく下着姿になっていただいたもので」
[p]
[voice storage="data1/ボイス/v_lun4509.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「序盤から気付いてはいたが、君には性行為の途中だという意識が足りないな」ごもっともです。でも大切なことでもあるんです。
[p]
[voice storage="data11/ボイス/v_asa3283.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「このままだと行為の後に私が力尽きてしまいそうで……本当はまだ、微調整をしなくちゃいけないのに」
[p]
[voice storage="data1/ボイス/v_lun4510.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん、明日のことを心配してるのか。大丈夫だ」ぽんと腕を叩かれた。何故か僕は、ルナ様にこうしてもらうとすごく安心する。
[p]
[voice storage="data1/ボイス/v_lun4511.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君が寝ている間に合わせてみたら怖いほどぴったりだった」
[p]
[voice storage="data11/ボイス/v_asa3284.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ですが、どれだけ体に合っていても調整は必要ですよ？」
[p]
[voice storage="data1/ボイス/v_lun4512.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「鏡の前で動いてみたが問題なかったよ。愛のなせるわざだな。まあ私を信じろ」多少の気休めはあるだろうけど、ショーで見せる上での出来栄えに関わる問題があれば、ルナ様も先に言うだろう。
[p]
[voice storage="data1/ボイス/v_lun4513.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「それと明日、舞台へ立つ私のことも考えてくれ。これまでの一生は、表舞台に立つことを禁じられつづけてきたんだ」
[p]
[voice storage="data11/ボイス/v_asa3285.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あ……」
[p]
[voice storage="data1/ボイス/v_lun4514.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「元々私だけはモデルになるつもりはなかったんだ。君との繋がりがなければとても勇気が出ない。力を貸してほしい」そうですね……明日は、ルナ様の輝かしい未来の始まりになるはずです。そのために勇気が必要だと言うなら……僕との繋がりが勇気になると言うのなら、これまでの想いを全てぶつけて求めあいたい。
[p]
[voice storage="data11/ボイス/v_asa3286.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「わかりました。ひとつになりましょう。大好きです、ルナ様」
[p]
[voice storage="data1/ボイス/v_lun4515.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うん。君のことを愛してる」ルナ様の秘部へ宛てがった先端を手でぐいとめりこませる。
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun13b.png"]
[voice storage="data1/ボイス/v_lun4516.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んくッ……！」話には聞いたことがあるけど、やはり痛みが伴うものらしい。ルナ様の表情が苦痛に歪んだ。
[p]
[voice storage="data11/ボイス/v_asa3287.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様……」
[p]
[voice storage="data1/ボイス/v_lun4517.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「気にするな……こんなことで止めていては、いつまでたっても終わらない」確かにまだ先端がめり込んだだけだ。ルナ様が気にするなと言ってくれるなら……。手だけではなく、腰も上げてさらにめり込ませる。僕の上に乗る小さな体の向きが歪んだ。
[p]
[voice storage="data1/ボイス/v_lun4518.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「い、たい……が、痛いということは入ってるということだ。いいぞ、朝日……」
[p]
[voice storage="data11/ボイス/v_asa3288.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい……でも、本当に無理だと思ったときは言ってください……痛みで気絶してしまっては、明日の舞台に立てません」
[p]
[voice storage="data1/ボイス/v_lun4519.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「気絶するほどの痛みになることもあるのかな……今ならそれも信じてしまいそうだ……ぐッ」みしり、みしりと先端が体内へ埋めこまれていく。でも確実に進んではいる。ただ、これを最後まで進めるには……僕だけの力じゃ……。
[p]
[voice storage="data11/ボイス/v_asa3289.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ル、ルナ様……」
[p]
[voice storage="data1/ボイス/v_lun4520.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「なん……だっ？」
[p]
[voice storage="data11/ボイス/v_asa3290.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「申し訳ありません……もっと腰を、沈めていただければと……」
[p]
[voice storage="data1/ボイス/v_lun4521.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「もっともだ……こ、これでっ……どうだ？」ルナ様が自らの体に異物を挿入させようとして、痛みに耐えながら腰を下ろしている。肉の裂ける感触が伝わってくる。その痛まさしさに、思わず彼女の顔から目を背けようとした。
[p]
[voice storage="data1/ボイス/v_lun4522.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君は私が痛がっているようじゃ……くっ、せっかく硬くしたのに……ん、ぐっ……また元に戻ってしまうんじゃないか？」
[p]
[voice storage="data11/ボイス/v_asa3291.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「えっ……？」
[p]
[voice storage="data1/ボイス/v_lun4523.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ほら」ルナ様の指が伸びてきたかと思ったら、僕の耳の中へ人差し指を差しこみ弄りはじめた。
[p]
[voice storage="data11/ボイス/v_asa3292.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あ、わっ……んぅ、くすぐったい、です……」
[p]
[voice storage="data1/ボイス/v_lun4524.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「だ、だろう……？　その方が君は喜ぶんじゃないか……くうっ！」
[p]
[voice storage="data11/ボイス/v_asa3293.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様……」
[p]
[voice storage="data1/ボイス/v_lun4525.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「愛でてやる……んっ、くっ……から、その間に済ませろ」痛みに耐えながらも僕を気遣うその心に感動しかけた……けど、今は愛情を胸に染みわたらせてはいけない。もっと愛欲に溺れるべきだ。だからルナ様の指の動きに神経を集め……その快感に身を預けてみた。
[p]
[voice storage="data11/ボイス/v_asa3294.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ふあっ、あっ……くすぐっ、たいです……ルナ様……」
[p]
[voice storage="data1/ボイス/v_lun4526.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「かわいい……とてもかわいい、いいぞ……ぐッ……！　ほら、なんだか、固くなってきた……」ルナ様の指摘通り、彼女の中へめり込む僕の体は、耳を弄られる前よりも硬くなっていた。そのせいか、入りやすくなっているのがわかる……それと自分の先端も少し気持ちいい……。
[p]
[voice storage="data11/ボイス/v_asa3295.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ、様……」
[p]
[voice storage="data1/ボイス/v_lun4527.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うん……あとッ、少しだ……んんっ、くッ……！」
[p]
[voice storage="data11/ボイス/v_asa3296.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様……お慕いして、いますっ……ルナ様……」
[p]
[voice storage="data1/ボイス/v_lun4528.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「い、一気に沈めるから……君も、同時に腰をあげろ……いいな？」
[p]
[voice storage="data11/ボイス/v_asa3297.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は、はいっ……ルナ様の命に従いますっ……！」
[p]
[voice storage="data1/ボイス/v_lun4529.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いくぞっ……んぐぅうっ……せー、のっ！」
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun13c.png"]
[voice storage="data1/ボイス/v_lun4530.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あッ、ぐあっ……！　ああああっ、くうッ……！」膜を突きやぶる音がして、僕の体がルナ様とひとつになった。視覚で確認できる。二人の体は隙間のないほど密着している。彼女の体の重さを感じられる。
[p]
[voice storage="data1/ボイス/v_lun4531.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うッ、くっ……う、ううぅ、うぐぐっ……」
[p]
[voice storage="data11/ボイス/v_asa3298.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様……繋がっています。ルナ様の体の中を……感じます」
[p]
[voice storage="data1/ボイス/v_lun4532.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そ、それは何より……少し、体力を使いすぎた感はあるがな……はは……」
[p]
[voice storage="data1/ボイス/v_lun4533.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「それと、とても痛い……強がってはみたが、やはり相当に痛い……これは、一度だけでいい……」
[p]
[voice storage="data11/ボイス/v_asa3299.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「い、痛みは一度きりと聞いています。今後はないと……思います」
[p]
[voice storage="data1/ボイス/v_lun4534.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「本当か……？　私はこの痛みの原因となる膜は再生するもので……しばらく経験をしていないと、再び痛みが伴うと聞いているが……？」
[p]
[voice storage="data11/ボイス/v_asa3300.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ど、どうなんでしょう。私も詳しいことはわかりません。申し訳ありません」
[p]
[voice storage="data1/ボイス/v_lun4535.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「頻度がどの程度かわからないからな……これから月に一度は付きあうように、こんな思いをするのは二度と嫌だ……」月に一度……それが僕たちの年代の恋人にとって、多いのか少ないのかわからない……。
[p]
[voice storage="data1/ボイス/v_lun4536.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ただ、肉体的にはさておき、精神的にはとても充実しているのはわかった」
[p]
[voice storage="data11/ボイス/v_asa3301.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_lun4537.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「とても愛しい……君と繋がっていることを思うと、これほど心が満ちたりた気分になるとは思わなかった」
[p]
[voice storage="data11/ボイス/v_asa3302.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様……」それは僕も同じです。こうしてルナ様の中にいると、とても温かい気持ちになれます。
[p]
[voice storage="data1/ボイス/v_lun4538.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「今日だけでなく、また君と繋がりたい。抱きあいたい。もっともっと」
[p]
[voice storage="data11/ボイス/v_asa3303.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい。その機会はこれから何度もあるはずです。もう離れることはありませんから」
[p]
[voice storage="data1/ボイス/v_lun4539.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そうか……じゃあ進めようか。また痛い思いをするのは嫌だからな。今日のうちに何度もして慣れさせてほしい」
[p]
[voice storage="data11/ボイス/v_asa3304.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい。あ、でも……少し待ってください。その、ルナ様の痛みを思い、体がまた……」硬さを失ってしまっている。好きなひとの苦しむ顔を見ていたんだから当然だ。
[p]
[voice storage="data11/ボイス/v_asa3305.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「このままだと抜けてしまいそうで……申し訳ありません、またルナ様に弄ってもらうか……その、からかっていただくかを……あの」
[p]
[voice storage="data1/ボイス/v_lun4540.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はは、自分の口でそんなことを言うとは思わなかった。君もなかなか自分の好みがわかってきたじゃないか」恥ずかしくて返事ができなかった。はい。申し訳ありません。
[p]
[voice storage="data1/ボイス/v_lun4541.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ま、でもせっかく愛しさを感じてるんだ。あまり虐めたりはしたくない」
[p]
[voice storage="data11/ボイス/v_asa3306.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい……そう、なのですか？」
[p]
[voice storage="data1/ボイス/v_lun4542.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うん。だから私なりに努力をするから……君も体を動かしてみろ」
[p]
[voice storage="data11/ボイス/v_asa3307.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「努力、ですか？」
[p]
[voice storage="data1/ボイス/v_lun4543.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あえて恥ずかしい思いをしよう。この胸を見せる」
[p]
[voice storage="data11/ボイス/v_asa3308.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「えっ」
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun13d.png"]
[voice storage="data1/ボイス/v_lun4544.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「これ、で……どうだろう？　興奮、しないか？」
[p]
[voice storage="data11/ボイス/v_asa3309.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あ……」した。思わず胸がドキリとした。今まで隠されていたルナ様の肌を僕の前に晒してくれている。そのことで興奮が高まった。
[p]
[voice storage="data1/ボイス/v_lun4545.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あ……私の中で膨らんだのがわかる。どうやら成功だな」
[p]
[voice storage="data11/ボイス/v_asa3310.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は、はい……とても恥ずかしいですが」
[p]
[voice storage="data1/ボイス/v_lun4546.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私も恥ずかしい。だから君もその程度は我慢して……続きをしてもらいたい」これなら動かしても問題なさそうだ。試しにルナ様の中を一往復する。
[p]
[voice storage="data1/ボイス/v_lun4547.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んッ……！」まだその声には痛みの色が強い。でも構わずに突きはじめた。
[p]
[voice storage="data1/ボイス/v_lun4548.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んくッ、くっ……ぐっ、ま、まだ痛いッ……けど、このまま……！」
[p]
[voice storage="data11/ボイス/v_asa3311.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は、はいっ……わかっています」とはいえルナ様の体の中は相当に窮屈だ。ある程度の硬さがなければ、すぐにでも抜けてしまいそうで……この痛みの伴う声では、正直に言えば心配してしまう気持ちが強い。それならルナ様が協力すると言ってくれた心に甘えたい……。
[p]
[voice storage="data11/ボイス/v_asa3312.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様……」
[p]
[voice storage="data1/ボイス/v_lun4549.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「くっ、ふうっ、んんッ……な、なんだ……？」
[p]
[voice storage="data11/ボイス/v_asa3313.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「そのお体を弄ることをお許しください」
[p]
[voice storage="data1/ボイス/v_lun4550.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「……えっ……な、なにを……？」痛がるルナ様の体に手を伸ばし、胸の突起を指でつまむ。
[p]
[voice storage="data1/ボイス/v_lun4551.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「なッ……」
[p]
[voice storage="data1/ボイス/v_lun4552.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ななななななにをっ……恥ずかしい真似をっ……！？　んっ、くッ……ううっ……！」
[p]
[voice storage="data11/ボイス/v_asa3314.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「も、申し訳ありません……これも、その、行為を続けるために必要と言いますか……」
[p]
[voice storage="data1/ボイス/v_lun4553.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ぐくッ……な、なら許可するっ……んっ、ふうっ……！」くりくりと彼女の先端を指で転がす。その行為にルナ様は余計に顔を赤らめた。でもその恥ずかしがる顔は、僕の興奮を高めてくれた。
[p]
[voice storage="data11/ボイス/v_asa3315.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はッ……はっ、はあっ……こ、これでっ……続けられそうですっ……」硬度を増せばしっかりとルナ様の体の中を往復することができる。その速さを徐々に増していった。
[p]
[voice storage="data1/ボイス/v_lun4554.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そ、そうか、よかった……んっ、はあっ……うっ、ううっ、んっ……くッ……」
[p]
[voice storage="data1/ボイス/v_lun4555.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「さ、最後まで……はは、最後ってなんだ……んっ……んっ、んんッ……ううっ、くっ……！」
[p]
[voice storage="data1/ボイス/v_lun4556.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いや……最後になればどうなるのかくらいは……んッ、はあっ……知ってる……朝日の、最後の瞬間を見たい……」
[p]
[voice storage="data11/ボイス/v_asa3316.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「わ、私が見られる側ですかっ……！？」でも実は、ルナ様に言われる前から、彼女の中を往復する度に体の中から何かが迫ってくることに気付いていた。それはとても怖くて……でも抑えきれない衝動で、行為を続ける度に大きくなっていく。
[p]
[voice storage="data1/ボイス/v_lun4557.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私は……そこまで詳しい方じゃないが、君たちにとって抑えきれないほどの欲求だと聞いてる……」
[p]
[voice storage="data1/ボイス/v_lun4558.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「その瞬間になると……気持ちいいんだろう？」
[p]
[voice storage="data11/ボイス/v_asa3317.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「うっ……」それは僕も聞いてる。だから怖かった。でも言われてしまうと認めざるを得ない。現に僕の体の動きは速くなっている。止まらなくなっている。
[p]
[voice storage="data1/ボイス/v_lun4559.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「もしかして……んんッ、ふうっ……今も、気持ちいいのか……？」
[p]
[voice storage="data11/ボイス/v_asa3318.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「うう……は、はい……恐らくは、そういうことだと思います……」
[p]
[voice storage="data1/ボイス/v_lun4560.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ふ、ふふ、楽しみだな……私は……ふッ、はあっ……朝日が一番気持ちよくなった瞬間の顔を見たいんだ……」えっ……。
[p]
[voice storage="data1/ボイス/v_lun4561.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「さぞかし可愛いんだろうな……ふふ、ふふふ……その瞬間をしっかりとこの目で見て……んッ！　んんっ、くっ……んんんっ！　あとでたっぷりと愛でてやる」なんて酷いことを考えて……そんな顔を見られたら恥ずかしいのはわかってるのに。でも僕もここでやめられない……もう、自分の中の何かを外へ出したい気持ちになってしまっている。
[p]
[voice storage="data1/ボイス/v_lun4562.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「それとできれば声も聞きたい……嘘でもいいから、喘いでほしい……」
[p]
[voice storage="data11/ボイス/v_asa3319.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「無理です……それと駄目です……そんな顔を、見ないでください……」
[p]
[voice storage="data1/ボイス/v_lun4563.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「自分だけのことだと思うなよ……？　条件は私も同じだ……はあっ、んッ……い、今だって君に見られているんだし……」
[p]
[voice storage="data11/ボイス/v_asa3320.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「え……それは……？」
[p]
[voice storage="data1/ボイス/v_lun4564.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私も痛みがだいぶ和らいで、少し、なんだか……感覚が変わってきたんだ……だから、君も……」
[p]
[voice storage="data11/ボイス/v_asa3321.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は、はい……」
[p]
[voice storage="data1/ボイス/v_lun4565.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君の、したいように動いてみてほしい……もっと体を……好きなようにしていいから……」
[p]
[voice storage="data1/ボイス/v_lun4566.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はっ、はあっ……あっ、くッ……ん、んんんっ……君のことが……好きだ」
[p]
[voice storage="data11/ボイス/v_asa3322.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様……そんなことを言われたら、立場も節度も考えずに求めてしまいそうで……」
[p]
[voice storage="data1/ボイス/v_lun4567.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「それでいいと言ってるんだ……んっ！」
[p]
[voice storage="data11/ボイス/v_asa3323.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「くっ……！」気持ちいい。でもこのままじゃ充分にルナ様を突けない。下からじゃない方がいい。そう思った僕は、彼女の足を肩へ掛けつつ、その体を横に寝かせた。そして自分は挿入したまま上半身をがばりと起こす。
[p]
[cm]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun14a.png"]
これなら……自分で好きなような体を動かすことができる……。
[p]
[voice storage="data1/ボイス/v_lun4568.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「は、はは……相当恥ずかしい体勢だなこれ……こんな格好で、しかも足をここまで開くなんて……」
[p]
[voice storage="data11/ボイス/v_asa3324.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「も、申し訳ありません……でも、このままなら最後までいけそうで……」
[p]
[voice storage="data1/ボイス/v_lun4569.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「恥ずかしいと言っただけで、止めるつもりはない……んっ、くふッ……！　このまま、続けてほしい……」
[p]
[voice storage="data11/ボイス/v_asa3325.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はいっ……」いつの間にか、僕とルナ様の接合部からは粘液の混ざりあう音が聞こえていた。汗と、血液と、ルナ様の体から出た液体が掻きまぜられて……かなり卑猥な音だ。
[p]
[voice storage="data1/ボイス/v_lun4570.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んッ、ううっ、あっ……んっ、んんっ、はッ……ふっ、はあっ、んッ……ふっ」
[p]
[voice storage="data1/ボイス/v_lun4571.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はっ、はあッ、あっ……んっ！　んんんッ……ふッ、ううっ、はッ、はあっ、はっ……！」ルナ様の声から痛みを連想させる色が消えてきた。その代わりに艶っぽく、甘い色が濃くなっている。
[p]
[voice storage="data1/ボイス/v_lun4572.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あ、ああ、ああっ……んッ、はっ、あぁ……んっ！　ふッ、はっ、ああっ……ん、くッ……んんんっ！」
[p]
[voice storage="data1/ボイス/v_lun4573.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君と……こんな風になれて嬉しい……んっ、はッ……もっと、顔をよく見たい……んっ、んんっ、はッ、はあっ」
[p]
[voice storage="data11/ボイス/v_asa3326.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい……はっ、はあっ……私も、ルナ様の顔が見たいです……大切なひとの顔を……」
[p]
[voice storage="data1/ボイス/v_lun4574.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はっ、ああっ、ふッ……んっ、くっ……ん、んんっ、はッ、あっ……君は……」
[p]
[voice storage="data1/ボイス/v_lun4575.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「本当に、今まで尽くして……ああっ、君がいないと……私は……あ、ああっ……大好きだ……大好きなんだ……」
[p]
[voice storage="data11/ボイス/v_asa3327.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様……お慕いしています……愛しています、お側にいさせてください……もう、離れたくありませんっ……」
[p]
[voice storage="data1/ボイス/v_lun4576.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「もう、絶対に離さない……離れないから……あ、ああッ……あ、ふうっ……あ、ううっ……んっ！」
[p]
[voice storage="data1/ボイス/v_lun4577.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「もっと……感じたいから……もっと……もっと、君のことを……愛しい……愛してる……」求めあい、重なっていく心に、もはや他のことが一切考えられなくなってきた。ルナ様と暮らしたい、これからも側にいたい、お尽くししたい、二人で夢を叶えたい……そんな想いが、高く、高く昇っていく。
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun14b.png"]
[voice storage="data11/ボイス/v_asa3328.ogg"]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様っ……ルナ様、ルナ様あっ……大好きです……もっと心を感じさせてください……」
[p]
[voice storage="data1/ボイス/v_lun4578.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あっ、はあっ、ふあっ……ああッ……わ、わかった……みんなが、なぜこの行為をするのか……」
[p]
[voice storage="data11/ボイス/v_asa3329.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「えっ……？」
[p]
[voice storage="data1/ボイス/v_lun4579.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「どうしようもなく、愛しくなるからだ……相手を感じたくて仕方なくなるから、こうして繋がりたくなるんだ……」
[p]
[voice storage="data1/ボイス/v_lun4580.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君と繋がれて嬉しい……今より強く……最後まで止めずに続けてほしい……んっ、ああっ、くっ、ふあっ……」
[p]
[voice storage="data1/ボイス/v_lun4581.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あっ、はあっ、ああっ、んっ……あっ、ふうっ、くっ……んっ！　んんっ、はッ、ああああっ……！」ルナ様は止めずに続けてほしいと言ってくれたけど、今はもう途中で速度を落とすこともできそうにない。気持ちいい。たまらなく気持ちいい。体も、心も、全てを彼女の中に出してしまいそうで気持ちいい。
[p]
[voice storage="data11/ボイス/v_asa3330.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はッ、はあっ……ふあ、あっ……うあっ、うう……わた、私はっ……」
[p]
[voice storage="data1/ボイス/v_lun4582.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んっ、くうっ……あ、ああっ、はッ……ああ、あっ……んッ……！　んっ、ふっ、ううっ……」
[p]
[voice storage="data1/ボイス/v_lun4583.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「うあっ、あっ、はあっ……はッ！　あ、ああっ、うう、くッ……ん、んんっ、はッ、あああっ……！」
[p]
[voice storage="data1/ボイス/v_lun4584.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「わた、しも……これは……ああっ、あっ、はッ……気持ちい、いと思うから……最後まで……」
[p]
[voice storage="data11/ボイス/v_asa3331.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はいっ……も、もう、出て、しまいそうで……なにかが……もう、我慢……できませんっ……」
[p]
[voice storage="data1/ボイス/v_lun4585.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「最後までしていいから……んッ、んんんっ……！　あッ、はあっ、ああ、あ、ああああっ……！」
[p]
[voice storage="data1/ボイス/v_lun4586.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あ、あああ、あ、ふっ……あっ、んんんっ！　くっ、あっ、やあっ、あっ……あ、あああっ……ふああっ」
[p]
[voice storage="data1/ボイス/v_lun4587.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ああっ、ふっ、ああっ……で、出る瞬間は……ちゃんと、言うんだぞ……？　それと……んっ、絶対、顔を隠すな……んんっ！」
[p]
[voice storage="data11/ボイス/v_asa3332.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は、はい……ルナ様の命に、従いますっ……」さっきから何度も吐きだしそうな欲求を力任せに抑えている。でも体の芯に力を込めるのもそろそろ限界だった。
[p]
[voice storage="data11/ボイス/v_asa3333.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ、ふうっ……はっ、はあっ、うあっ……ああっ……」
[p]
[voice storage="data1/ボイス/v_lun4588.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はっ、ああああっ……あ、ああっ、ううっ……んっ！　くっ、これで……君の声が聞けたら最高なのに……」
[p]
[voice storage="data11/ボイス/v_asa3334.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「うっ、んくっ……はあっ、はっ、はあ……」
[p]
[voice storage="data1/ボイス/v_lun4589.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あ……」
[p]
[voice storage="data11/ボイス/v_asa3335.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ……はッ、ぁ……あ、ふうっ……ん、ううっ……」
[p]
[voice storage="data1/ボイス/v_lun4590.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いい……とてもいい……んっ、はあっ……あっ、ああっ……はッ、あああっ……ふああああっ！」ルナ様に喜んで欲しくて、意識してそれっぽい声を出してみた。だけどそれは自分が思っていたより僕の情感を刺激したみたいで、みるみる込みあげるものが限界まで膨らんでいく。
[p]
[voice storage="data1/ボイス/v_lun4591.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あっ、はあっ……あ、ああっ、あ、くうっ……ああっ、う、んんッ……んっ、はあっ」
[p]
[voice storage="data1/ボイス/v_lun4592.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はっ、ふああっ……は、はあっ、ふっ……んくっ、んッ！　んっ、はっ、はあ、はああっ……ふうっ」
[p]
[voice storage="data11/ボイス/v_asa3336.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様……申し訳、ありません……もう、限界です！」
[p]
[voice storage="data1/ボイス/v_lun4593.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ふ、ふあっ……は、はは、いい子だ……きちんと言えたな……それじゃあ最後まで、一気に……出る瞬間も、言うんだぞ……？」
[p]
[voice storage="data11/ボイス/v_asa3337.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はいっ……！」もうこれ以上はそのことしか考えられない。最後の瞬間へ目掛けて不乱に体を振る。
[p]
[voice storage="data1/ボイス/v_lun4594.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あ、ああッ、あっ、はっ、んんっ……！　んッ、はあっ、あっ……！　あああっ、はッ、ふあっ、ああああっ！」
[p]
[voice storage="data1/ボイス/v_lun4595.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「好きだ……愛してる、ずっとこうしていたい……好きだ……大好きだ！　君の全てを捧げてほしい……」
[p]
[voice storage="data1/ボイス/v_lun4596.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はッ、やっ、あああっ……んっ、くッ……はッ、あっ、ああああっ！　やっ、ふあっ、はッ、あ、あああっ！　あっ！　あああああっ！」快感が一きわ膨れあがった瞬間、僕は彼女の中から自分のものを引きぬいた。
[p]
[fx kind="effect" motion="フラッシュ"]
[voice storage="data11/ボイス/v_asa3338.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あ、くっ、んんっ……ルナ様、もう、出ますっ！」
[p]
[voice storage="data1/ボイス/v_lun4597.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あ、ああッ、あ、はあっ、ああああっ、んっ、ああああああっ――」
[p]
[cm]
[fx kind="effect" motion="フラッシュ点滅2"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data1/ボイス/v_lun4598.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あああああっ！　あっ、ああああああああ――っ！」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun14c.png"]
[voice storage="data11/ボイス/v_asa3339.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様……ルナ様あああああっ！」美しかったルナ様のへそに、足に、僕の体液が降りそそいでいく。それはビュクビュクと何度か続けて残滓を吐きだし、それもなくなって、次第に数滴が垂れるだけになると……硬度をなくして垂れさがってしまった。ただ何より……怖いのは。こんなものでルナ様を汚してしまったことも怖いけど……こんな気持ちよさを知ってしまったことが恐ろしい。胸が切なさでたまらなくなるほどの快感だ。だけどルナ様は、新しい汚れを知ってしまった僕を見て……。
[p]
[voice storage="data1/ボイス/v_lun4599.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日……」
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun14d.png"]
[voice storage="data1/ボイス/v_lun4600.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「気持ちよかったか？」優しく微笑んでくれた。こんな天使のようなひとを穢したのに笑ってくれた。僕はそのことに救われたと同時に、強い愛しさを覚えた。
[p]
[voice storage="data1/ボイス/v_lun4601.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「とても可愛かった」
[p]
[voice storage="data11/ボイス/v_asa3340.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「う、嬉しくないです」
[p]
[voice storage="data1/ボイス/v_lun4602.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君は自分のことに夢中で、私の顔なんて見てる余裕はなかっただろう？」
[p]
[voice storage="data11/ボイス/v_asa3341.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「それは……はい。ルナ様の顔は見てません」
[p]
[voice storage="data1/ボイス/v_lun4603.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「大変に気分がいい」ルナ様は喜色満面の笑みで僕をにこにこと見つめた。しかも僕の触れてはいけない場所に手を伸ばしてきた。
[p]
[voice storage="data11/ボイス/v_asa3342.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ル、ルナ様……お許しください。今日はもう無理です」
[p]
[voice storage="data1/ボイス/v_lun4604.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ああいや、もう一度しようとは思わない。私も相当くたくたになった。正直に言えばもう寝たい」と言いつつルナ様は僕の大切な場所をむんずと握った。
[p]
[playse storage="data5/効果音/se108.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3343.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ひうっ……！」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[voice storage="data1/ボイス/v_lun4605.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ただ少しでも長く、君と話していたいのも事実だ……しばらく離れていたのもあるし、今は本当に君が愛しい」
[p]
[voice storage="data1/ボイス/v_lun4606.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「だからこういう悪戯もしたくなるんだ。そもそも私はあまりに男性の体というものに無知で……ん、どうした？」
[p]
[voice storage="data11/ボイス/v_asa3344.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「わ、わかりませんが……いま触られると、耐えるのも辛いほどに敏感になっているみたいで……」
[p]
[voice storage="data1/ボイス/v_lun4607.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ほう？」
[p]
[stopse channel="1"]
[cm]
そんなことを言ったらどうなるかなんてわかっていた。なのにどうして僕は口にしてしまったんだろう。
[p]
[voice storage="data11/ボイス/v_asa3345.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ル、ルナ様、これは耐えられない系の感覚です。他に良いたとえが思いつきませんが、耳の中になめくじを入れられるというか、口の中を何度もくすぐられると言いますか」
[p]
[voice storage="data11/ボイス/v_asa3346.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「それに、ルナ様と愛情を語りあい気持ちが強いです。お互いに抱きあいながら、ゆっくりする時間が欲しいと……」
[p]
[voice storage="data1/ボイス/v_lun4608.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「その時間はあとで作る。今は君の体の異常が治る前に、心行くまで弄ってあげることが先決だ」
[p]
[voice storage="data11/ボイス/v_asa3347.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「む、無理です……お許しください」
[p]
[voice storage="data1/ボイス/v_lun4609.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私の体にこんなものを掛けて、何もされずに許してもらえるとでも？」
[p]
[voice storage="data11/ボイス/v_asa3348.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「そ、それは……ご容赦ください」
[p]
[voice storage="data1/ボイス/v_lun4610.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そもそもなんで外に出したんだ。君の初めてを体の中で受けたかった。たった一度の機会じゃないか馬鹿者」
[p]
[voice storage="data11/ボイス/v_asa3349.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「恐れながらそのようなことをすればおしべとめしべが大変なことになるのは、ルナ様もご存知のことかと思います。まずはデザイナーとして成功しましょう」
[p]
[voice storage="data1/ボイス/v_lun4611.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん、そこは夢を見るデザイナーと現実的なパタンナーの違いだな。なるほど、君の言うことももっともだ」
[p]
[voice storage="data11/ボイス/v_asa3350.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい。聞き遂げていただき、ありがとうございます。お優しいルナ様」よかった……なんとか無罪放免で済んだみたいだ。というより言いがかり同然だったから、そんなことで弄られるのはちょっと困る。
[p]
[voice storage="data1/ボイス/v_lun4612.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「だけど私にこんなものを掛けた言い訳がまだ済んでないな。その弁明があるまで、敏感になっているという君の大切な場所を弄る。ほらほらほらほら」
[p]
[playse storage="data5/効果音/se102.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3351.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ひああああああっ！　だ、駄目ですルナ様、その可憐な手で、そんな汚い場所を……ひぃんっ！　お許しください！」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[voice storage="data1/ボイス/v_lun4613.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「よほど敏感になっているんだな。ああ楽しい」
[p]
[playse storage="data5/効果音/se102.ogg" channel="1" loop="5"]
[voice storage="data11/ボイス/v_asa3352.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ひっ、やっ、やめっ、ふあああっ……！」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[cm]
そのあと僕は、ルナ様が気の済むまで玩具にされた。けどそれも一ヵ月ぶりだから、とても楽しかった。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg32d.png"]
[layopt layer=12 page=fore visible=false]
[stopse channel="1"]
また……お会いできて幸せです。どうかこれからもこのような日々を……与えてください、ルナ様。
[p]
[qlie tag="savefilter" arg="0"]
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
[jump storage="scenario/本編/L12_03C.ks" target="*MAIN"]
