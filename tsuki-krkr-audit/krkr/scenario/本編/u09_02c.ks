; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"ルナ様、スレイプニルの足は八本です\"|\"９月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U09_02D.ks" target="*MAIN"]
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
[position layer=0 page=back left=0 top=520]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
[playbgm storage="data1/音楽/bgm33.ogg"]
三段くらいすっ飛ばして、半ばジャンプしながら駆けおりて、ひとの壁には謝って道を空けてもらって、ひたすらジャンプして駆けおりて。
[p]
[layopt layer=0 page=back visible=false]
[playse storage="data9/効果音/se222.ogg" channel="2"]
息が切れるのも忘れて駆けくだったものの、やはりエレベーターの速度には追いつけず────僕が一階に着いたとき、ユーシェが乗ったはずの[ruby text="かご"]機体[/ruby]は、すでに折り返し運転の客を乗せはじめていた。
[p]
[playse storage="data5/効果音/se427.ogg" channel="1"]
[stopse channel="2"]
だけど逆に考えれば──まだ折り返していないということは──この[ruby text="かご"]機体[/ruby]が着いてさほどの時間は経っていないということだ。使い慣れたこのエレベーターの所要時間を考えれば、途中のフロアでの乗降はなかったはず。すなわち、ユーシェはまだ近くにいる。学院の外に出て辺りを見回す。闇雲に探すより、考えよう。ユーシェの気持ちになって……。
[p]
[position layer=0 page=back left=0 top=200]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
[playse storage="data5/効果音/gravel_65.ogg" channel="1" vol="200"]
気高く誇り高い伯爵家の娘は、[ruby text="ひと"]民衆[/ruby]に[ruby text="なみだ"]敗北[/ruby]を見られたくなかった。僕が追ってくることに気付いていながらエレベーターで逃げたぐらいだから、本心では慰めが欲しいなどというわけでもない。彼女は真実、独りになりたかったんだ。
[p]
[voice storage="data11/ボイス/v_asa3936.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でもっ……！」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
でも、僕は、いまの彼女を独りにしたくなかった。
[p]
[playse storage="data9/効果音/se219.ogg" channel="2"]
ユルシュール＝フルール＝ジャンメールは生まれついての貴族。感情のまま飛びだしても理性は働いてるだろう。学校行事を放棄してクラスメイトに迷惑をかけるようなひとじゃない。いかなるときも民衆の先鋒に立ってしるべを示す。それこそユーシェの元型、[ruby text="ノブレス・オブリージュ"]貴族のつとめ[/ruby]。だから絶対、遠くへは行ってない！僕は[ruby text="レンジャー"]猟兵[/ruby]ソロンギル先生の教えに倣い、身体を開いて立ち、百八十度すべてに知覚を向けた。
[p]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[stopse channel="2"]
[voice storage="data11/ボイス/v_asa3937.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「………………」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
目を凝らし、耳を澄ます。
[p]
[position layer=0 page=back left=0 top=200]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
[image layer=11 page=fore storage="data2/画像/effect/白加算.png"]
[playse storage="data9/効果音/se147.ogg" channel="1"]
世界に混じり、風景を沈ませることで、違和感を浮かびあがらせる。ビル校舎の近辺で人目に付きにくい場所、往来に富んだ大通りとは逆側の木陰、その奥に────見つけた。溶けこめてない白い影。
[p]
[stopbgm]
この区域周辺は、息の長い緑化計画にのっとり人工的に植樹された低木が多い。僕は枝を掻きわけ、茂みの奥へ侵入した。
[p]
[position layer=0 page=back left=0 top=200]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
[playse storage="data5/効果音/gravel__3.ogg" channel="1" loop="infinity"]
果たして彼女はいた。青く茂る灌木の向こう、忘れさられたような旧公園のかたわら。顔を覆って啜り泣いていた。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa3938.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユーシェ」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
できるだけ明るく。決して慰めの色が濃くならないよう注意しながら声を掛けた。
[p]
[cm]
[cm]
[position layer=0 page=back left=0 top=$centery]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_ufj3827.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん……いえ、朝日」
[p]
[image layer=13 page=fore storage="data2/画像/ev/ufj07a.png"]
[playbgm storage="data1/音楽/bgm14.ogg" time="2000"]
こんな場所でも万が一のことがあってはいけないと思ってくれたんだろう。やっぱりユーシェの理性は働いてる。
[p]
[voice storage="data11/ボイス/v_asa3939.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「好きなように呼んでいただいて構いません。いざとなればなんとでも誤魔化せます」
[p]
[voice storage="data11/ボイス/v_asa3940.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それよりも置いていかれたから驚いちゃいました。最近は仲良くしてもらえているから、何でも話してくれるのかと思っていたんです」
[p]
[voice storage="data1/ボイス/v_ufj3828.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ……あなたに話せないことなんてありません。ただ考える時間が欲しくて……」
[p]
[voice storage="data11/ボイス/v_asa3941.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こんなときに考え事をするならむしろ二人の方がいいですよ？　ほら悲しいときに一人で考えこむと、悲観的に物事を捉えちゃうじゃないですか」
[p]
[voice storage="data11/ボイス/v_asa3942.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「『デザインを辞める』なんて言いだすんじゃないかと怖くなっちゃいました」
[p]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[voice storage="data1/ボイス/v_ufj3829.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「間違っていません……少し、そんなことも考えて……しまって」その言葉を聞いて、追いかけてきて良かったと思った。強くなるために一人で心を落ちつけたいときならいい。でも今回は徹底的に弱っていて、立ち直れないかもしれないから一人になりたかったんだ。でもユーシェは負けず嫌いでまっすぐなひとだから、立ち直れないなんてことはない。もう一度強がるためのきっかけを与えてあげたい。
[p]
[voice storage="data11/ボイス/v_asa3943.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「デザインを決めたときも、選ばれなかったときは悔しかったけど、その後に楽しいことが沢山あったじゃないですか。まだあと二年間もあるんです。大丈夫です」
[p]
[voice storage="data1/ボイス/v_ufj3830.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも、クワルツ賞、フィリア・コレクションのデザイン決め、それと今回……日本へ来てたった半年で、三回もはっきりとした形で負けてしまったんですよ？」
[p]
[voice storage="data1/ボイス/v_ufj3831.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「こんな思いを何度もしなくてはいけないのかと思うと……それも、二度目三度目と期待が大きくなる度に、負けてしまったときの悲しみも大きくなるばかりです」
[p]
[voice storage="data1/ボイス/v_ufj3832.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その度にこうして泣いてしまわなければならないのは辛すぎます……しかも今回は、ルナの見てるところで涙を見せてしまって……」
[p]
[voice storage="data11/ボイス/v_asa3944.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいんですよ泣いたって。月並みな言葉ですが、悔しさは成長の為のバネです。きっと悔しさが大きくなったのは、それだけ良いものが生まれた証です」
[p]
[voice storage="data11/ボイス/v_asa3945.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「一人が辛いなら、今は僕がいるじゃありませんか。僕はユーシェを応援します」
[p]
[voice storage="data1/ボイス/v_ufj3833.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それは、嬉しいですけど……でも今回だって二人がかりで挑んだようなものなのに、ルナに勝てなくて……」
[p]
[voice storage="data1/ボイス/v_ufj3834.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「やっぱりあの子は天才なんです。天才型の人間には、私程度では及びもしないのだと……今回つくづく思いました」
[p]
[voice storage="data1/ボイス/v_ufj3835.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今回も自信があったんです……なのに、あの子のデザイン画が出た途端の、見ていたひとたちの反応……私もすぐにわかりました。やはりルナのデザインには華があるんです……あれは本物です」
[p]
[voice storage="data11/ボイス/v_asa3946.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「確かにルナ様は天才型のひとですが、違うんです。それだけじゃありません。彼女に華があるのは、あの才能に胡坐をかいているだけじゃないからだと思います」そもそも実力で二人に劣る僕が、彼女たちを語る資格はないけど……だけど僕のことを頼ってくれてるユーシェならと思い、自分の考えを伝えることにした。
[p]
[voice storage="data11/ボイス/v_asa3947.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は才能がある上に努力を重ねるひとです。僕たちが成長しているように、あの方も常に以前と同じ場所にはいません」
[p]
[voice storage="data11/ボイス/v_asa3948.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「才能のあるひとが努力をする。その姿が作品に映るからこそ輝くんだと思います」
[p]
[voice storage="data1/ボイス/v_ufj3836.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「では余計に……」「敵わないじゃありませんか」と言いたげなユーシェに否定の意味で首を振る。
[p]
[voice storage="data11/ボイス/v_asa3949.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だけど追いつけないなんてことはないと思います。今すぐになんてのは無理ですよ。まだ半年じゃないですか」
[p]
[voice storage="data11/ボイス/v_asa3950.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「期待が大きくなるほど追いついているということですから、むしろ半年で随分と近付いたんだと思います」
[p]
[voice storage="data11/ボイス/v_asa3951.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その代わり、近付けた分だけ負けたときの悔しさは上がるから、そこをどう乗りきるかだと思います。辞めるなんてのは一番もったいない選択肢です」
[p]
[voice storage="data11/ボイス/v_asa3952.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……僕は競う相手すらおらず、いつも兄に寄せられる期待との戦いでしたから。はっきり相手が見えるユーシェが羨ましいです」
[p]
[voice storage="data1/ボイス/v_ufj3837.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも、あの子の視界に私が入っているのかも怪しいです」
[p]
[voice storage="data11/ボイス/v_asa3953.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「入っているかではなく、入っていきましょう。今回のデザインも本当に良かったと今でも思います。ルナ様がいなければ優勝だったんですから、自信を持って」
[p]
[voice storage="data1/ボイス/v_ufj3838.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あの子は、昨日の夜に参加を決めたって……そんな咄嗟に出した作品にも敵わないんですよ？」
[p]
[voice storage="data11/ボイス/v_asa3954.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様がいつでもその時に描く一枚の中へ賞を取る意思を込めているのは、ユーシェも知ってることじゃないですか」
[p]
[voice storage="data11/ボイス/v_asa3955.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それでも僕たちだって、十枚描けば一枚はルナ様に匹敵するものができます。ルナ様が百枚描くなら千枚描けば勝負になるんです」
[p]
[voice storage="data11/ボイス/v_asa3956.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「相手が地道に数を重ねるという努力の王道を行く以上、僕たちに楽な道なんてないのだから、同じ方法で挑みましょう」
[p]
[voice storage="data1/ボイス/v_ufj3839.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もう……朝日の言うことは、全部まっすぐなことばかりです。もっと近道を辿る知恵を貸してくれてもいいんですよ？　でも……」不満気に、ぎゅっと服の二の腕を握られた。中々のお力。だけどよかった、手を握るだけの元気を取りもどしてくれた。
[p]
[voice storage="data1/ボイス/v_ufj3840.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも、泥臭い努力なら自信があります。それしかやってきませんでしたから」
[p]
[voice storage="data11/ボイス/v_asa3957.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。表の美しさと裏の泥臭さ。その対照が僕はとても好きです」
[p]
[voice storage="data11/ボイス/v_asa3958.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「きっとそのコントラストが輝く日が来ます。簡単に勝っても面白くありません。二人で三年の間に追いつきましょう」
[p]
[voice storage="data1/ボイス/v_ufj3841.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「二人で三年……」その言葉にユーシェが反応をした。袖の握り方を変える。外側から奥側へ。それは僕に一歩歩みよるためだった。あ、距離がすごく近くなった……？
[p]
[voice storage="data1/ボイス/v_ufj3842.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あの。デザインのことはわかりました。まだ努力を続けることにします。いつか花を開かせるために……辞めたりはしません」
[p]
[voice storage="data1/ボイス/v_ufj3843.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「だけど今の私を弱気にさせている理由の一つは……ルナの前で、今まで隠してきた弱さを見せてしまったことです」
[p]
[voice storage="data11/ボイス/v_asa3959.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……」困った。あのときルナ様が見ていたかは問題じゃない。そこで耐えきれなかったことが問題なんだ。口喧嘩に負けて悔しがることはあっても、デザインで負けて悔しがることはしない。それはあくまで自分に自信があるから――という余裕が嘘であることを公にしてしまった。それも僕もユーシェも喜んでいたからあまり口にしなかったけど……今回は「文化祭の企画のひとつ」であって、ショーなどに比べればお遊びのようなもの。それに本気で悔しがってしまった。
[p]
[voice storage="data11/ボイス/v_asa3960.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも今まで、たとえ強がりでも意地を張ってこられたのに、どうして今日だけ……」
[p]
[voice storage="data1/ボイス/v_ufj3844.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わかっているでしょう？」下から見上げるように睨まれた。でも怒っている目ではない。
[p]
[voice storage="data1/ボイス/v_ufj3845.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私だって悔しい時は、強がらずに、意地を張らずに、本当は素直な気持ちをぶつけたいに決まってます」
[p]
[voice storage="data1/ボイス/v_ufj3846.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今までは、泣きたくても笑って、余裕のある振りをして、どれだけ自分が惨めな思いをしてきたか……それでもルナにだけはその顔を見せるわけにはいかなくて……」
[p]
[voice storage="data1/ボイス/v_ufj3847.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも今日はルナよりあなたの顔を先に見てしまったから、強がりたくなくて、甘えたくて、すぐにでも飛びついて全部の気持ちを吐きだしたくなってしまったんです」
[p]
[voice storage="data1/ボイス/v_ufj3848.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あなたのせいです……私の本音を見て、それなのに優しくしてくれるあなたがいるせいで、私はもう意地を張る自分が嫌になってきたんです……」ぎゅうと服を握る手の力が強くなる。ユーシェが脇と肘を締めたせいで、僕たちはまた近付いた。
[p]
[voice storage="data11/ボイス/v_asa3961.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっと……ごめんなさい。僕のせいなら、どう責任を取れば良いでしょう」
[p]
[voice storage="data1/ボイス/v_ufj3849.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もうルナの前でも強がれないかもしれません……私が今まで努力をしてこられたのは、自分でも驚くほどの負けず嫌いだからです」
[p]
[voice storage="data1/ボイス/v_ufj3850.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でもその負けず嫌いを支えていた、私のプライドは折れてしまいました……これからもルナをライバル視するには、負けず嫌いに変わる心の力が必要です」
[p]
[voice storage="data11/ボイス/v_asa3962.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい」それはなんだろう。わかるような、わからないような。
[p]
[voice storage="data1/ボイス/v_ufj3851.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「弱っているのをごまかすために口にしていた憎まれ口の代わりには、応援してくれる強い言葉が必要です」
[p]
[voice storage="data1/ボイス/v_ufj3852.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「泣きそうで挫けそうな心を隠すための高笑いの代わりには、甘えさせてくれる優しい言葉が必要です」
[p]
[voice storage="data1/ボイス/v_ufj3853.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あの才能の塊であるルナと戦っていくためには、私を支えてくれる、信頼できるひとの存在が必要不可欠なんです」じっと僕を見つめる瞳の奥に熱い火種が燻りはじめた。
[p]
[voice storage="data1/ボイス/v_ufj3854.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私がいま一番頼れるひと……わかるでしょう？　朝日……あなたがいつも側にいてくれることが必要なんです」
[p]
[voice storage="data1/ボイス/v_ufj3855.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「これから三年間、私のことを支えてくれませんか？　今の私はあなたがいないと駄目です。もう意地っ張りではいられないんです」
[p]
[voice storage="data1/ボイス/v_ufj3856.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私、本当は甘えたがりなんです。実家ではいつもお祖父様に甘えていました。本当は弱くて、泣き虫で、でも負けず嫌いで我儘で、こんな自分を甘えさせてくれるひとが欲しいといつも思ってるんです」
[p]
[voice storage="data1/ボイス/v_ufj3857.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「夏休みが始まってからの……私と一緒に笑いあいながらデザイン画を描いて、本音を見せれば真面目すぎるほどに向きあってくれて、そんなあなたでいて欲しいんです」瞳の奥で炎が揺れている。蒼い火の揺らめきは美しかった。
[p]
[voice storage="data11/ボイス/v_asa3963.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それはもちろん続けます。三年間、やらせてください」
[p]
[voice storage="data11/ボイス/v_asa3964.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「以前にも言いましたが、ユーシェがルナ様に勝つことは僕の自信にも繋がるんです。僕だって自分のために、努力が才能を上回る瞬間を見たいと思っています」
[p]
[voice storage="data11/ボイス/v_asa3965.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だから一緒にいさせてください」
[p]
[voice storage="data1/ボイス/v_ufj3858.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「甘えるのはいいんですか？」
[p]
[voice storage="data11/ボイス/v_asa3966.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……」それを許すということは、ユーシェと一番親密なひとになるということだ。それが何を示すのか、わかってはいるつもりだ。それでもこんな状態になって、彼女を支えてあげたいと思ってる。どんなものからも守ってあげたいと思っている自分がいるなら、逃げるのはやめよう。
[p]
[voice storage="data11/ボイス/v_asa3967.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「甘えていいです」
[p]
[voice storage="data1/ボイス/v_ufj3859.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え？」
[p]
[voice storage="data11/ボイス/v_asa3968.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「甘えてください。受けとめたいと思います」僕は約束した。今の立場は考えずに。
[p]
[voice storage="data1/ボイス/v_ufj3860.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「じゃあ早速ひとつお願いしたいことがあります」
[p]
[voice storage="data11/ボイス/v_asa3969.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。何でも言ってください」
[p]
[voice storage="data1/ボイス/v_ufj3861.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「抱きしめられたいです」
[p]
[image layer=13 page=fore storage="data2/画像/ev/ufj07b.png"]
蒼い瞳の奥が燃えあがるのを見て、乞われるがままに密着する体を抱きしめた。
[p]
[playse storage="data5/効果音/se217.ogg" channel="1"]
抱きしめた瞬間、炎が胸に飛び火したかのように熱くなった。なんだろう。初めての感情だ。
[p]
[voice storage="data1/ボイス/v_ufj3862.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ……」
[p]
[voice storage="data1/ボイス/v_ufj3863.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もう……駄目です。抑えきれません。ルナの付き人のままでいいから、私はあなたを自分のものにしたいです」僕の腕の中でユーシェもしっかりと体を寄せてきた。足も腕もお互いの体がより絡みあう。
[p]
[playse storage="data5/効果音/布～すれる音.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj3864.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私の側にいてほしいです……私のものになっていただきたいんです」
[p]
[voice storage="data11/ボイス/v_asa3970.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もちろん側にはいるつもりですが、付き人になるのは……僕にはルナ様が、ユーシェにはサーシャさんもいるので」
[p]
[voice storage="data1/ボイス/v_ufj3865.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「誰が付き人として私のものになって欲しいと言いました？」
[p]
[voice storage="data11/ボイス/v_asa3971.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_ufj3866.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私はあなたに、恋人になって欲しいと言ってるんです」
[p]
[voice storage="data11/ボイス/v_asa3972.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええっ！」
[p]
[voice storage="data1/ボイス/v_ufj3867.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「この体を好きにしていい許可を与えます。だから私のものになっていただきたいです」体をぎゅうとめいっぱいに密着させて、ユーシェは情熱的な言葉で告白してくれた。今日の夜に言われるんじゃないかと覚悟はしてた。それが少し早まったから動揺はした。でも言われたときにどうするかは、ユーシェを抱きしめた時点で決まっていた。
[p]
[voice storage="data11/ボイス/v_asa3973.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユーシェは……普段は勢いでごまかせても、真面目な話になると、まだ少し日本語が辿々しいね」
[p]
[voice storage="data1/ボイス/v_ufj3868.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え？」
[p]
[voice storage="data11/ボイス/v_asa3974.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「まだ立場的にはルナ様の使用人だし、隠していくことが増えてこれから大変だと思うけど……」
[p]
[voice storage="data11/ボイス/v_asa3975.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でもごめん、気持ちが抑えられない。ユーシェのことが好き」ユーシェの瞳の炎が大きく歪んだ。この炎はやけに綺麗だと思ったら、湖の中で揺れてたんだ。目蓋いっぱいに水が溜まっている。
[p]
[voice storage="data1/ボイス/v_ufj3869.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もうっ……」
[p]
[voice storage="data1/ボイス/v_ufj3870.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「語彙が足りません。すごく嬉しいのに、今の感情をなんという言葉で表せばいいのか思いうかびません。嬉しい。幸せ。楽しい。それだけじゃ足りない気がします」
[p]
[voice storage="data1/ボイス/v_ufj3871.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「好きです、好きです。今もどんどん好きな気持ちが大きくなっています。好き、大好き。好き」
[p]
[voice storage="data1/ボイス/v_ufj3872.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もっとくっつきたい。これでも足りない。もっともっと強く抱きしめられたい。好き。切なすぎて苦しい。好き、大好き。もっと情熱的に抱きしめて」情熱的に。力強くでいいのかな。肩と後頭部に手を当て、思いきり引きよせた。
[p]
[voice storage="data1/ボイス/v_ufj3873.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それだと……」
[p]
[voice storage="data11/ボイス/v_asa3976.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_ufj3874.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それだとできないでしょう？」
[p]
[voice storage="data11/ボイス/v_asa3977.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「何を？」
[p]
[voice storage="data1/ボイス/v_ufj3875.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「口付けです」どくんと胸が鳴った。胸に詰め物がなければ伝わってるかもしれない。
[p]
[playse storage="data5/効果音/se159a.ogg" channel="1"]
躊躇わないユーシェの瞳が閉じていく。僕が戸惑っている時間はなさそうだった。
[p]
[image layer=13 page=fore storage="data2/画像/ev/ufj07c.png"]
情熱的な体の絡みあいとは裏腹に唇が振れるだけのキスをした。あれほど大胆に好き好き言ってくれたユーシェの頬が赤く染まっている。本人いわく西洋の女性は積極的ということだけど、スイスの少女はその中にも可憐な純情を秘めているみたいだ。
[p]
[image layer=13 page=fore storage="data2/画像/ev/ufj07b.png"]
当然、それほど長い時間触れているわけでもなく、僕とユーシェは唇を離した。
[p]
[voice storage="data1/ボイス/v_ufj3876.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ふふ」
[p]
[voice storage="data11/ボイス/v_asa3978.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はは」
[p]
[voice storage="data1/ボイス/v_ufj3877.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「キスしちゃいましたね」
[p]
[voice storage="data11/ボイス/v_asa3979.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。キスしちゃったね」
[p]
[voice storage="data1/ボイス/v_ufj3878.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ふふ、ふふっ、ふふふふふ。初めてキスしちゃいました」天使のようなキスの後に妖精のように悪戯な微笑み。見た目の派手さに反して、ユーシェは無邪気なまでに純情だった。
[p]
[voice storage="data1/ボイス/v_ufj3879.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「胸の鼓動が痛いほど弾けました。まだ苦しいくらいです。もう気持ちが止まりません」
[p]
[voice storage="data11/ボイス/v_asa3980.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん。たった一度のキスだけでこんなにドキドキするものだとは思わなかった」
[p]
[voice storage="data1/ボイス/v_ufj3880.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もっとしたいです。もう一度触れあうだけのものをしましょう？　そして、その後に情熱的なキスをしていただけますか？」
[p]
[voice storage="data1/ボイス/v_ufj3881.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もっと。もっとです」甘えてくるユーシェは本当に可愛かった。この笑顔ならデザイナーを諦めることもないだろうし、僕が力になれて本当に良かった。今はもう、胸の昂ぶりを抑えるためだけにキスしたい……。
[p]
[voice storage="data1/ボイス/v_lun5098.ogg"]
[cm]
[font color="#99ccff"][/font][r]「んんッ！」
[p]
[font size="24:36"]
[stopbgm]
[image layer=13 page=fore storage="data2/画像/ev/ufj07d.png"]
だけど突然の訪問者に、僕たちはキスをした時よりも鼓動を速める結果になった。
[p]
[font size="24:24"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[playse storage="data5/効果音/se159.ogg" channel="2" loop="infinity"]
「まさか」としか言い様がない。だってこの声はよりにもよって。
[p]
[voice storage="data1/ボイス/v_ufj3882.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、あ、ああああなたは……」
[p]
[layopt layer=13 page=fore visible=false]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[position layer=0 page=back left=0 top=150]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
[voice storage="data11/ボイス/v_z000003.ogg"]
[font color="#99ccff"]朝日＆ユーシェ[/font][r]「ルナ（様）！？」
[p]
[font size="36:36"]
[image layer=11 page=fore storage="effect/集中線1"]
[image layer=1 page=fore storage="data9/立ち絵/ルナ/lun_m_1_2_08.png"]
[faceimg file="朝日/ASA_F_5_0_35"]
[stopse channel="2"]
[playse storage="data5/効果音/se133.ogg" channel="1"]
まさかの僕のご主人様（日傘付き）だった。
[p]
[font size="24:24"]
[layopt layer=11 page=fore visible=false]
[playbgm storage="data1/音楽/bgm23.ogg"]
いや……まさかってこともないか。ルナ様は一部始終を見ていたし、僕とユーシェを探しに来ても不思議じゃない。
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_18.png"]
[voice storage="data1/ボイス/v_ufj3883.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「で、ででっ、ですわですですわ……」
[p]
ユーシェがパニックを起こしてる……お陰で僕の方は、幾分か冷静さを残すことができたけど。それでも呼吸が止まりかける程度には驚いた……よりにもよって、この人に見られてしまうなんて。とりあえず抱きあっていた体を離して……問題は、今回のこれをどこからどこまで見ていたかだけど……。
[p]
[voice storage="data1/ボイス/v_lun5099.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、すまない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_12.png"]
ルナ様はまず謝った。
[p]
[voice storage="data1/ボイス/v_lun5100.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「邪魔するつもりはなかったんだが、さすがに誰の目にも付かないとも限らないこの場所で、これ以上続けるのはどうかと思ったんだ。実際、私が見つけたわけだしな」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ルナ/lun_s_1_2_11.png"]
ルナ様も少し動揺していた。身近な人間同士のキスは何を思わせたのか、微妙に顔が赤かったり、自分のスカートを意味もなく引っぱったり。落ちつかないみたいだ。
[p]
[voice storage="data1/ボイス/v_lun5101.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ま、まあ特に我が国は同性間の恋愛に対して開放的だとは言いがたいからな？　見つかったら悪い噂を流されかねない……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_11.png"]
[voice storage="data1/ボイス/v_lun5102.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は寛容な方だから偏見はないつもりだ。ユっ、ユーシェがそうだったとは知らなかったが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_12.png"]
まだ解雇されるわけにはいかないので、僕もユーシェも「実は男なんです」とは言えなかった。
[p]
[voice storage="data1/ボイス/v_lun5103.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ま、まあそういうわけで、君たちの恋愛自体は否定しない。公序良俗に反しない範囲なら好きなようにやってくれ。土曜や日曜に二人で出かけたりするときは言ってくれ、八千代に内緒で便宜を図ろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_10.png"]
動揺しつつも、ルナ様はなんとか目の前の事態に対応している上に気まで使ってくれた。さぞかし混乱しているでしょうが、申し訳ありません。
[p]
[voice storage="data1/ボイス/v_lun5104.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だがそれはそれとして」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
[stopbgm]
が、急に顔を引きしめると、それまでの態度とは一転して、急に声が厳しくなった。
[p]
[voice storage="data1/ボイス/v_lun5105.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日に聞きたい。衣装製作が遅れている原因は、まさか恋愛絡みということじゃないだろうな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_05.png"]
それは、返事に困った。
[p]
[playbgm storage="data1/音楽/bgm30.ogg"]
恋愛絡みではないけど、ユーシェ絡みではある。だけど彼女のせいだとは言いたくない。
[p]
[voice storage="data11/ボイス/v_asa3982.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、そんなことはありません。偏に私の技術の無さが原因です」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_lun5106.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ではユーシェは一切関係ないな？　やましい心がなければ、私の目を見て言ってみろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
僕は馬鹿だ。ルナ様への後ろめたさはありつつも、ユーシェの手伝いをしていた。それがわかっているなら、この場でも要領よく答えるべきだった。なのに、それができないとわかっていて、目を逸らすことすらできなかった。
[p]
[voice storage="data11/ボイス/v_asa3983.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun5107.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうした」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[voice storage="data11/ボイス/v_asa3984.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「毎晩、二人でデザイン画の勉強をしていました」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_ufj3884.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そっ、それは私が言いつけたんです！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_08.png"]
[voice storage="data1/ボイス/v_lun5108.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は朝日と話している。朝日、続けろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data11/ボイス/v_asa3985.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その夜の勉強会が楽しくて、遅くまでお邪魔してしまい、次の日に眠くなることもありました。そういった日の製作の具合は、決して芳しくないことにも気付いていました」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3885.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わっ、私が引きとめたりしたんです！　それに、朝日はきちんと時間分は製作をしていましたし、そもそも夜まで製作をやれとは言わないでしょう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
[voice storage="data1/ボイス/v_lun5109.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「実際の進行がどうこうじゃない。私に対して、朝日が胸を張って製作をしていたと言えるかを聞いてるんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun5110.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェ、これ以上私と朝日の話に口出しするなら解雇も辞さないぞ。そうすると朝日は学校にいられなくなる。いいのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_05.png"]
[voice storage="data1/ボイス/v_ufj3886.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うっ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_03.png"]
[voice storage="data1/ボイス/v_lun5111.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それで、どうなんだ朝日。私に対して堂々と最善を尽くしたと言えるか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data11/ボイス/v_asa3986.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません……」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
[voice storage="data1/ボイス/v_lun5112.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「申し訳ありませんじゃない、はっきりと答えてほしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data11/ボイス/v_asa3987.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様から進行が遅れていると言われたにも関わらず、後ろめたい思いをしつつも、彼女の部屋へ通ったことがありました」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun5113.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかもそのデザイン画は、ユーシェが私と競うためのものだろう？　君は私を倒すため、ユーシェに協力をしていたのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[voice storage="data11/ボイス/v_asa3988.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そういうことになります」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
今日のコンペだって、ルナ様が参加した時、真っ先に思ったのはユーシェが傷付かないかということだった。言い訳のしようがない。僕はルナ様に顔向けが出来ない。
[p]
[voice storage="data1/ボイス/v_lun5114.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふん、決定的だな。君は本来の業務である私の補佐を疎かにして、私事である恋愛を優先したんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
ルナ様は罪状を読みあげた。となれば次に下されるのは判決だ。
[p]
[voice storage="data1/ボイス/v_lun5115.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、君のここまでの働きは評価する。だがこれは私のプライドの問題でもある。君は今後、衣装製作に参加しなくていい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_05.png"]
[voice storage="data1/ボイス/v_ufj3887.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんな！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_07.png"]
ユーシェは抗弁してくれたけど、この決定は覆らないだろう。ルナ様は怒っているんだ。
[p]
[voice storage="data1/ボイス/v_lun5116.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それとユーシェ、君もだ。朝日を欠くのは痛いが、後の製作は私と湊と瑞穂でやる。君たちは好きにデザイン画でも描いているといい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_ufj3888.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「考えなおしていただきたいです！　朝日がそんなに悪いことをしましたか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
[voice storage="data1/ボイス/v_lun5117.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは恋人である君の意見だろう。この場合優先されるのは、総指揮である私の方針だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[voice storage="data1/ボイス/v_lun5118.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そもそも当家の使用人と勝手に付きあい始めた君が、私に対して堂々と物を言える立場か？　恋愛は自由だが、私に対して一言もなしとは勝手が過ぎる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3889.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うっ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
正論だった。それがどこまで本気だったかはさておき、ユーシェは過去に僕の勧誘もしている。ルナ様はジャンメール家に正式な苦情を入れられる立場だ。
[p]
[voice storage="data1/ボイス/v_lun5119.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊と瑞穂に正式な理由は、まあ言えないな。君たちがさぼって遊んでいたということにしておく」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data1/ボイス/v_ufj3890.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私のせいで……朝日は真面目にやっていたのにっ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"]
ただでさえ弱っていたユーシェは、責任を感じて悔しそうに顔を歪めた。それを見たルナ様は、まるで対照的にニヤリと口端を釣りあげる。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
そして僕たちに向けて意外な提案をしてきた。
[p]
[voice storage="data1/ボイス/v_lun5120.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなに悔しければ、君たちでもう一着衣装を作ってみればどうだ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
[voice storage="data11/ボイス/v_asa3989.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_ufj3891.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「えっ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
僕もユーシェもルナ様の言っていることがわからず、ぽかんとした。もう一着？　衣装を？嘲るような表情の様は、こんな風に続けた。
[p]
[voice storage="data1/ボイス/v_lun5121.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私と勝負したいんだろう？　それなら十二月のショーまでにユーシェのデザインした衣装を作ってみせろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_lun5122.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「当然、ユーシェの付き人であるサーシャもそちら側だ。朝日がいて三人掛かりなら、間に合わせるのはそれほど難しいことでもないだろう？　ただしこちらの人員は割かないのが条件だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[voice storage="data1/ボイス/v_lun5123.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「フィリコレの概要を見たが、一グループに付き一着しか舞台へ出してはいけないという決まりはない。時間的な問題が不安だったが、こちらは君たち抜きで十一月に完成といったところだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun5124.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ本来なら私の衣装のみだが、君たちが挑んでくるなら、こちらも売られた喧嘩は買う主義だ。私のものとユーシェのもの、二つ並べて歩かせてやろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
[voice storage="data1/ボイス/v_lun5125.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もっとも？　貧相な出来では、私の衣装と比べられて大恥をかくことになるかもしれないがな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
ルナ様は最後に、あっはははと挑発めいた笑いを発した。それは……つまり……。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
フィリコレの舞台で、ルナ様に挑むチャンスをユーシェにくれるということですか？
[p]
[voice storage="data11/ボイス/v_asa3990.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいんですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_lun5126.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は一向に構わない。なんなら八千代に相談して、賞を取ったときはどちらか一つに絞ってもらおうか。そうすればユーシェの望み通り白黒がはっきりする」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
ルナ様の衣装がどんなものかはわかっている。縫製に手を抜いたつもりは全くないし、こちらも大作を用意しなくてはいけないだろう。でも、しばらくはルナ様と競う機会がないことを考えれば、チャンスを貰えるだけでも充分だ。
[p]
[voice storage="data11/ボイス/v_asa3991.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やりましょう……衣装を作りましょう！」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
[stopbgm]
僕はユーシェが当然のように挑もうとしているのを前提で声を掛けた。でも。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[playbgm storage="data1/音楽/bgm31.ogg"]
ユーシェは弱りきった目を地面に向けるだけで、自分から挑もうとは言いださなかった。
[p]
[voice storage="data11/ボイス/v_asa3992.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユーシェ？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3892.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_03.png"]
弱気になっている表情はついさっき見たし、泣いている顔も何度か見た。でも今みたいなユーシェの顔は……こんなに脅えているのは初めてだった。
[p]
[voice storage="data1/ボイス/v_ufj3893.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もし……今度勝てなかっ……たら……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_02.png"]
[voice storage="data1/ボイス/v_ufj3894.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それどころか……ルナの作品が最優秀賞に選ばれて、自分は佳作にも選ばれなかったら……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"]
あの強がりで意地っ張りなユーシェは見る影もなくなっていた。ルナ様の前では……それどころか、僕とサーシャさんの前以外では決して弱音を吐かなかったユーシェが、敵と公言するルナ様の前で自らの肩を抱き、こんなにも……無様な姿を晒している。見ているだけで辛かった。このたった一日で……その間の出来事と言えば、僕と付きあったことで、ユーシェはこんなにも弱くなってしまったのか。僕という存在は、ユーシェを弱くしただけだった？励ますことすらできなかった。これだけ脅えている少女に鞭を打つような真似が、どこの誰にできるというんだろう。
[p]
[voice storage="data11/ボイス/v_asa3993.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユーシェ……」
[p]
[faceimg file="朝日/ASA_F_5_0_12"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」挑発していたルナ様ですら言葉もない。嘲笑を引っこめて何か思案している顔でユーシェを見つめていた。必死に考えてはいるけど、彼女に掛けるべき言葉が思いつかない。こんな時、恋人だからできることがあるはずなのに。手を握ることも抱きしめることも今はできない。
[p]
[voice storage="data1/ボイス/v_lun5127.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……まあ、ユーシェがそういう態度なら仕方がないな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa3994.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ル、ルナ様？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
駄目だ。ルナ様が引いてしまった。このあと僕はルナ様に付いていくべき？　それとも叱られるのを覚悟で、ユーシェに付くべき？色々な心配が頭の中をぐるぐる回った。だけどそれがまとまるより先に――
[p]
[voice storage="data1/ボイス/v_lun5128.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、土下座だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
――またしても意外な提案がルナ様から飛んできた。いや提案というよりも理不尽？　それとも不条理？
[p]
[voice storage="data1/ボイス/v_lun5129.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、聞こえなかったのか？　土下座だ。土下座」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data1/ボイス/v_lun5130.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ＤＯ－ＧＡＹ－ＴＨＡＴ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
腕を組んだまま、人差し指を下に向けてくいくいと動かしている。
[p]
[playse storage="data5/効果音/se101.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3995.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「と……言いますと？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun5131.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は土下座を知らないのか？　日本で二番目に誠意を示す謝罪方だ。ちなみに一番はＳＥＰ－ＰＵＫＵという」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data11/ボイス/v_asa3996.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ……やり方は知っております。私がいま何故それを？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun5132.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が私への非を認めたからだろう。製作メンバーから外されるだけで済むと思ったのか？　君たちが勝負に勝って初めて相殺だと思っていたが、辞退するなら仕方ない。手を抜いたことを謝罪しろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[voice storage="data11/ボイス/v_asa3997.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「しなければどうなりますか？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun5133.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ギロチン」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
[playse storage="data5/効果音/se065.ogg" channel="1"]
ルナ様は首を横に掻っ捌くジェスチャーをしてみせた。つまりクビ。
[p]
[playse storage="data9/効果音/se066.ogg" channel="2"]
ユーシェの前で……付きあい始めたばかりのひとの前で、そんな真似を……でも。逆らえるはずもなく、僕は恋人の前で地面に膝と手を付いた。その姿を見たユーシェの目がみるみる丸くなる。
[p]
[voice storage="data1/ボイス/v_ufj3895.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なっ……私の恋人がなにをっ！？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
[position layer=0 page=back left=0 top=0]
[image layer=0 page=back storage="data2/画像/bg/bg12a.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/gravel_65.ogg" channel="1"]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data11/ボイス/v_asa3998.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様。申し訳ありませんでした」僕は額を地面すれすれにまで接近させた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
[voice storage="data1/ボイス/v_lun5134.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「きちんと額を地面につけろ」
[p]
[voice storage="data11/ボイス/v_asa3999.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳……ありませんでした」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_ufj3896.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「何をして……何をさせているんですのっ！？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
相当焦っているのか「ですの」が出た。あるいは怒ってる？
[p]
[voice storage="data1/ボイス/v_lun5135.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふん」
[p]
[position layer=1 page=fore left=0 top=820]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
しかしルナ様はユーシェの声を無視し、土下座する僕の背中の上に腰掛けてきた。その手でぱんぱんと尻を叩く。
[p]
[fx kind="effect" file="effect/effect01" motion="振動" value1="0" value2="30" shake="1" shake="1"]
[playse storage="data5/効果音/se002.ogg" channel="1" loop="2"]
[voice storage="data1/ボイス/v_ufj3897.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……――っっっ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_07.png"]
あまりの光景にユーシェの絶句する息遣いが聞こえた。僕も自分の恋人がこんな真似をさせられたら同じようになると思う。
[p]
[voice storage="data1/ボイス/v_lun5136.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふん、なんだ？　当家の躾になにか文句でもあるのか？　朝日は私の『持ち物』だ。いや失態を犯した今は『ペット』とでも言うべきか？　えい、乳揉んでやれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
申し訳ありませんルナ様、それはパッドです。
[p]
[playse storage="data5/効果音/se102.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj3898.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なっ、ななっ、なっ、なにを……わた、しの恋人に……愛しいひとにっ……！　なにをっ……なにをさせているんですのっ！？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
ユーシェは体を斜めによろめかせ、声を戦慄かせながらもルナ様を止めようとした。
[p]
だけどルナ様は意にも介さない。どころか尻を叩いたりパッドを揉んだりやりたい放題だ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[playse storage="data5/効果音/se102.ogg" channel="1"]
[playse storage="data5/効果音/se002.ogg" channel="2" loop="2"]
[voice storage="data1/ボイス/v_lun5137.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　そういえば、朝日はいまユーシェの恋人だったな。ユーシェ、君の恋人は私のペットだ。ほらほら朝日、私に詫びろ。ぺしんぺしん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
[voice storage="data1/ボイス/v_lun5138.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あーっはははははは楽しいなあ！　朝日、私は馬に乗りたい。この体を載せたまま四つん這いになれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data11/ボイス/v_asa4000.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「かしこまりました」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
僕は両腕両膝を立たせ、ルナ様の要望通り馬になった。
[p]
[position layer=1 page=fore left=0 top=780]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[stopbgm]
[voice storage="data1/ボイス/v_lun5139.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうら、スレ、イプ、ニル！　スレ、イプ、ニル！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
[playse storage="data9/効果音/se02_52.ogg" channel="1"]
[playse storage="data9/効果音/神輿（みこし）_01.ogg" channel="2" vol="200"]
[voice storage="data1/ボイス/v_ufj3899.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「んぎぎぎぎぎぎぎぎッ……！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[stopse channel="1"]
僕とキスした際の天使のような表情が嘘に思えるほどの形相をユーシェは浮かべた。その様はまるで憤怒のあまりに血の涙を流すインドの不動明王ことアカラ・ナータ。
[p]
[voice storage="data1/ボイス/v_ufj3900.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「許、せませんっ……そのひとは、私とキスを交わしたっ……私の好きなっ……私のデザインを素敵だと誉めてくれたっ……そのひとを……馬にっ……尻に敷いてっ……！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_09.png"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_ufj3901.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「絶対に……許せませんっ！」
[p]
[font size="36:36"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
[voice storage="data1/ボイス/v_lun5140.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、なんだ？　許しゅーる？　許せなしゅーる？　よく聞こえないな。朝日、一体あの子はなにをそんなに怒っているんだ？」
[p]
[font size="24:24"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
[voice storage="data11/ボイス/v_asa4001.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それはその……私を好きでいてくれる為に……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun5141.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなノロケは聞いていない。君の穴は節穴か」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
ルナ様の指がにゅるんと耳の穴へ侵入してきた。
[p]
[playse storage="data5/効果音/se103.ogg" channel="1"]
[fx kind="effect" file="effect/effect01" motion="振動" value1="5" value2="0" shake="1" shake="1"]
[voice storage="data11/ボイス/v_asa4002.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「　ひゃんっ　」
[p]
[font size="24:48"]
[faceimg file="朝日/ASA_F_5_0_33"]
[voice storage="data1/ボイス/v_ufj3902.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですの――っ！？」
[p]
[font size="48:48"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_15.png"]
[stopbgm]
[playse storage="data5/効果音/se029.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun5142.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ようし、このまま教室まで帰ろう。朝日は私を乗せた馬のまま四つん這いで進め」
[p]
[font size="24:24"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
[voice storage="data11/ボイス/v_asa4003.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「かしこまりました、ルナ様」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_ufj3903.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もっ、もうっ……！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
[playbgm storage="data1/音楽/bgm33.ogg"]
[playse storage="data5/効果音/se131.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4004.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ！　ルナ様危ない、お逃げを！」
[p]
[faceimg file="朝日/ASA_F_5_0_15"]
[voice storage="data1/ボイス/v_lun5143.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_07.png"]
[voice storage="data1/ボイス/v_ufj3904.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ゆるせませんわ――っ！」
[p]
[font size="29:29"]
[fx kind="effect" file="effect/effect01" motion="振動" value1="30" value2="30" shake="1" shake="1"]
[position layer=1 page=fore left=103 top=740]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_07.png"]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_15.png"]
[playse storage="data5/効果音/se023.ogg" channel="1"]
間一髪！　両手を伸ばして突っこんできたユーシェとぶつかる直前、ルナ様は僕から飛びおりると、慌ててその場から離れた。
[p]
[font size="24:24"]
だけど僕たちは勘違いをしていた。ユーシェはルナ様を突きとばそうとしたんじゃなかったからだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_1_0_13.png"]
[voice storage="data1/ボイス/v_ufj3905.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私のっ……わたしの、愛しいひとっ……！」
[p]
[fx kind="effect" file="effect/effect01" motion="振動" value1="5" value2="0" shake="1" shake="1"]
[playse storage="data5/効果音/se217.ogg" channel="1"]
伸ばした両手は僕を抱きしめるためのものだった。その腕を首に巻きつかせ、柔らかい頬を擦りつけてくれている。優しい手が僕の後頭部を撫でている。やがて充分に愛情を確かめると、ユーシェはゆっくりと頬を離した。
[p]
[voice storage="data1/ボイス/v_ufj3906.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「こんな真似、二度としないでください……いいえ、私がさせません。あなたをルナから守ってみせます……！」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_1_1_06.png"]
その目がぎらりと敵を見据えた。その視線の先にいるルナ様は、涼しげな顔でぱたぱたと土埃を払っている。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_1_1_05.png"]
[playse storage="data5/効果音/se125.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj3907.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナっ……さっきの勝負、申しこんであげます！　私の最高のデザインと、朝日の珠玉の[ruby text="パターン"]型紙[/ruby]を用意して、フィリコレでは完璧な衣装を見せつけてあげます！」
[p]
[image layer=11 page=fore storage="effect/集中線1"]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_1_0_05.png"]
[voice storage="data1/ボイス/v_ufj3908.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「せいぜい私の引き立て役として、隅っこで縮こまって恥ずかしい思いをしながら顔を真っ赤にして座っているといいんです！　ばーかばーか！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_1_1_09.png"]
すっかり元に戻ったユーシェは、それでも腕だけは優しく、でも力強く抱きしめてくれていた。
[p]
[layopt layer=11 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj3909.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私は愛するひとの為なら、怖いものなんて何もありません！　あなたにだって負けません！」
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_1_1_05.png"]
ユーシェが手に入れた新しい力は「愛」だった。日本人同士じゃ恥ずかしいけど、彼女が言えば不思議と決まる言葉。この美しいブロンドと碧眼には怖いくらいハマりすぎる。プライドだけで戦ってきたお姫様は、愛する僕と共に戦う騎士姫と化した。「誇り」と「愛」を両方備えつつ守る強力な姫君だ。
[p]
[voice storage="data1/ボイス/v_lun5144.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふん、いいだろう。ただし私も絶対に負けるつもりはない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_lun5145.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の衣装が万が一ユーシェのものより劣ると評価された場合、朝日を君にくれてやる。自分のメイドにでもなんでもするといい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
[voice storage="data1/ボイス/v_ufj3910.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「言いましたね！　女子に二言はありませんけどいいですね！？」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
そんな日本語はないけど、ユーシェの意思だけはよく伝わってきた。この魂の熱さは、まさに日本の武士そのものだ。
[p]
[voice storage="data1/ボイス/v_lun5146.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今の言葉を宣戦布告として受けとろう。今日から私とユーシェは戦争状態だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_05.png"]
[playse storage="data5/効果音/se143.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun5147.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、立場的に君も敵ということになるが、最低限の私の世話はこなしてもらわなければならないから、お互いに譲るべきところは譲ろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data1/ボイス/v_lun5148.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さしあたって当面の間は現状と同じく、朝日は私の身の回りの世話以外の家事を免除することとする。それでいいな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[voice storage="data11/ボイス/v_asa4005.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ありがとうございます、お優しいルナ様」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[stopbgm]
[voice storage="data1/ボイス/v_lun5149.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ……それと、他人の前では『ユルシュール様』呼びの方を忘れないように。それじゃ私は先に戻っている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[layopt layer=1 page=fore visible=false]
ルナ様がいなくなると、すぐさまユーシェは僕に唇を被せた。
[p]
[fx kind="effect" file="effect/effect01" motion="振動" value1="5" value2="0" shake="1" shake="1"]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_1_0_18.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
人生で、そして恋人同士として、僕の二度目のキスだった。
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_1_1_10.png"]
しばらく抱きあったままこの場に留まり、教室へ戻る前にもう一度キスをした。最後のキスも唇を触れあわせただけだったけど、わりと長い時間唇を重ねていた。
[p]
[cm]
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
[jump storage="scenario/本編/U09_02D.ks" target="*MAIN"]
