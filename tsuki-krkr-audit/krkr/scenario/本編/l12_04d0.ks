; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"男の子オブリージュ\"|\"１２月下旬\""]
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
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
今日は楽しかった。一ヵ月の間、黙々と縫っていたことが報われた思いだった。桜屋敷へ帰って来られて本当によかった。この部屋を使うのも、半年ぶりくらいの感覚。いやっほーぅ！　僕の部屋さいこーぅ！
[p]
[playse storage="data5/効果音/se122.ogg" channel="1" loop="3"]
んふー……やっぱり自分の部屋はいいなあ。僕もうここ大好き。広さで言えば、昨日まで住んでいた僕の部屋の四分の一程度の大きさだ。ルナは「別の部屋を用意しようか？」と言ってくれたし、りそなも「帰ってくればいいのに」と散々言ってくれた。
[p]
[stopse channel="1"]
けど断った。広い部屋が嫌なわけじゃないけど、この部屋は心が落ちつくとでも言えばいいのか、僕はここがとても安らぐ。まあ……昨日まではいつ兄様が来るのか脅えていたし。ここはここで誰が訪ねて来ないか気を張る必要があったけど……。今では兄様とも和解できて、男だからと脅える必要もない！　なんて幸せな毎日なんだ！心が晴れ晴れする思いだった。過去を振りかえってみても、これほど幸せを感じた時間はないかもしれない。あの日、りそなの提案に乗ってみて良かった。このこともいつかまたお礼を言わなくちゃ。それと僕を雇ってくれたルナにも。彼女がいてくれたから、ここまで大きな幸せを得ることができた。胸を張って言える。心から素敵な出会いをしたと思う。ここまでに至る過程も、こうして幸せを感じている今も、きっとこれから先の楽しいことが山ほど待っている未来も。今はショーという目標を終えて、僕は試験を抱えているけど、ルナはぽっかりとやることが空いている状態だ。今なら時間が余ったりしてるのかな。ルナのことだから、今もデザイン画を描いてるのかな？　さすがにモデルを務めたから疲れて寝てるのかも。んー……。
[p]
[playse storage="data5/効果音/se207.ogg" channel="1"]
ルナと会いに部屋へ行こう。今まであまり恋愛なんて考えたことはなかったけど、一応これでも年頃ではあるんだ。顔が見たいという理由で部屋を訪れてもおかしくない……。
[p]
[playse storage="data5/効果音/se228.ogg" channel="1"]
あれ？誰か来た。みんな疲れて眠ってるのかと思っていたら意外と元気なひともいるみたいだ。瑞穂様だったらウィッグを着け、着替えもしなくちゃいけない。まず相手を確認しようと声を掛けた。
[p]
[voice storage="data14/ボイス/v_yuu0710.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「はい。どなたでしょう？」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_lun4709.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私だ」
[p]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[voice storage="data14/ボイス/v_yuu0711.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ルナ！？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se245.ogg" channel="1"]
驚いた。今から部屋へ行ってみようと思ってたのに、その当人が訪ねてくるとは思わなかった。
[p]
[playse storage="data5/効果音/se246.ogg" channel="1"]
さすがルナというか……もしかして僕相手に読心術でも心得てるのかな。昔からよく考えを読まれていた気がする。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data14/ボイス/v_yuu0712.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「いらっしゃい。狭いけどどうぞ……って持ち主のルナにそんなこと言うのは失礼か」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[voice storage="data14/ボイス/v_yuu0713.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ルナ？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4710.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ。夜分に突然すまない。体を休めているところにお邪魔して悪いな」
[p]
[voice storage="data14/ボイス/v_yuu0714.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ルナこそ、今日はモデルを務めて大変だったよね？　体力を相当削られたと思うけど、お疲れ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4711.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふむ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
あれ？　廊下の方を見てる？　というよりもドア？
[p]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se327.ogg" channel="1"]
しばらくドアノブを見つめていたと思ったら、ルナはかちゃりと鍵を掛けた。そしてずんずんと部屋の中央へ進んでいく。
[p]
[voice storage="data14/ボイス/v_yuu0715.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ルナ？」
[p]
[voice storage="data1/ボイス/v_lun4712.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、君も疲れているとは思ったんだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
思ったんだが？　いつもすぱすぱものを言うルナにしては歯切れが悪い。遠慮している印象すら受ける。
[p]
[stopse channel="1"]
[voice storage="data14/ボイス/v_yuu0716.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ルナ、僕相手に言いたいことがあるなら遠慮しないで。何でも思ったままのこと話してもいいよ」
[p]
[voice storage="data1/ボイス/v_lun4713.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。じゃあはっきりと言うが、昨日は二人きりだったとはいえ、私と君は一ヵ月近く離れていたわけじゃないか。また、大きな舞台を終えて、それなりに感動やその余韻が残ってる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4714.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「みんなと騒いで、楽しい時間を過ごしたがそれも終わり、今から二人きりになれる時間なんだ。君は私に会いたいと思わなかったのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data14/ボイス/v_yuu0717.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「もちろん思ったよ。ルナと話したいって」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4715.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君の言うとおり、私も慣れないモデルを務めてそれなりの体力と精神を削られたんだ。こういうときは男から来るものなんじゃないのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data14/ボイス/v_yuu0718.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「あ……そうだね、まだメイド気分が抜けてなくて。少し遠慮しちゃってたかも」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
どうやら僕の考えを読んだんじゃなくて、純粋にルナが会いたいと思ってくれただけみたいだ。嬉しい。示しあわせたりしなくても重なった二人の意思に、愛情の繋がりを覚えた。
[p]
[voice storage="data14/ボイス/v_yuu0719.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「でも本当に言い訳じゃなくて、今から訪ねようと思ってたところにルナが来てくれたんだ。ごめんね」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4716.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data14/ボイス/v_yuu0720.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「久しぶりのこの部屋も嬉しくて。ルナへの愛情確認も含めて、しばらく余韻に浸ってた」
[p]
[voice storage="data1/ボイス/v_lun4717.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。それなら悪い気はしないな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data14/ボイス/v_yuu0721.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ううん。それでも期待を裏切っちゃったことは確かだし、お詫びになんでもするよ」
[p]
[voice storage="data1/ボイス/v_lun4718.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんでも？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data14/ボイス/v_yuu0722.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うん」
[p]
[voice storage="data1/ボイス/v_lun4719.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それなら……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
ルナは天蓋付きの自分のベッドに比べれば、随分とシンプルな僕のベッドを見つめた。
[p]
[voice storage="data1/ボイス/v_lun4720.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ここに座ってほしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data14/ボイス/v_yuu0723.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「え、それだけ？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
特に困るようなことでもないし、言われるままにベッドへ腰掛ける。もうちょっと我儘らしいことでもよかったから少し意外だった。
[p]
[voice storage="data14/ボイス/v_yuu0724.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「これでいい？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4721.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その上に座らせてもらいたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data14/ボイス/v_yuu0725.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
一瞬、どの「上」かわからなくて確認してしまった。でもすぐに気付いた。僕の膝の上だ。ルナを膝の上へのせての思い出話。なるほど、楽しそうだ。でも提案した本人はいざ口にしたら照れたのか、そっぽを向いてしまっていた。
[p]
[voice storage="data14/ボイス/v_yuu0726.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そんな素敵なことなら僕からもお願いする。はい、どうぞ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4722.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……じゃあ、お邪魔する」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
膝を上をぱんぱんと叩いて綺麗にしてみせる。後ろ向きに座るルナは、勢いをつけてはいけないと気遣っているのか、恐る恐る静かに腰を下ろしてきた。
[p]
[layopt layer=1 page=fore visible=false]
昔、馬になったときはこんな気の使い方しなかったのに。今となっては彼女の中で黒歴史なんだろうなと思ったけど、少し意地悪だから口にはしなかった。
[p]
[layopt layer=7 page=fore visible=false]
[cm]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/lun11a.png"]
[voice storage="data14/ボイス/v_yuu0727.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「今日はお疲れ様。本当に素敵だった」
[p]
[voice storage="data1/ボイス/v_lun4723.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、そうか……別に着る側は本業じゃないから、誉められてもどうというほどのことでもないんだがな」
[p]
[voice storage="data1/ボイス/v_lun4724.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「身長が小さいとせっかくの衣装の印象が小ぢんまりとしたものになってしまうし、どうしても歩いたときに迫力が出ない。実際、他の班はみな一番身長の高い者をモデルに選んでいた」こればかりはフォローしても仕方ない。そういう風になっている事実なんだ。
[p]
[voice storage="data14/ボイス/v_yuu0728.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「でも純粋に綺麗だったよ。だから最優秀賞に選ばれたんだと思う」
[p]
[voice storage="data1/ボイス/v_lun4725.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君の作った衣装の出来が良かったんだ」
[p]
[voice storage="data14/ボイス/v_yuu0729.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ルナのデザインのお陰もあるよ」
[p]
[voice storage="data1/ボイス/v_lun4726.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだな、そっちは誉められると嬉しい。私がこれから戦っていく分野だからな」
[p]
[voice storage="data14/ボイス/v_yuu0730.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ただ、あの衣装はルナが着ることを想定して僕も作ったんだ。だから『着る人』としてのルナも今回は評価してほしいと思う」
[p]
[voice storage="data1/ボイス/v_lun4727.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……」
[p]
[voice storage="data14/ボイス/v_yuu0731.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「素晴らしい舞台だったよ」
[p]
[voice storage="data1/ボイス/v_lun4728.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。今日に限ってはウォーキングを誉められるのも嬉しい。二度とやりたくないが、君の想像した世界を描けたなら誇りに思う」
[p]
[voice storage="data14/ボイス/v_yuu0732.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ううん、想像以上だった」後ろから耳たぶにキスをすると、ルナの肌が紅潮していくのが見えた。前に照れちゃったから指摘しないけど、本当に恥ずかしがっていることを気付かれたくないルナにとっては気の毒な体質だな。
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png"]
[voice storage="data1/ボイス/v_lun4729.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちっ、まんまと喜んでしまった……とても気分がいい」
[p]
[voice storage="data14/ボイス/v_yuu0733.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「喜んでるなら悔しがらなくても。これからそんな機会を増やしていきたいのに」
[p]
[voice storage="data1/ボイス/v_lun4730.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それ自体は否定しないが、やはり恥ずかしいんだ」でも意地っ張りな言葉とは裏腹に、後頭部を僕の胸にくっつけてきた。
[p]
[playse storage="data5/効果音/se122.ogg" channel="1"]
こちらとしてもこんな風に素直だと反応しやすい。ルナの頭のてっぺんに軽く顎をのせた。
[p]
[voice storage="data1/ボイス/v_lun4731.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、そういえば一つだけ確認しておかなくてはいけないことがあった」
[p]
[stopse channel="1"]
[voice storage="data14/ボイス/v_yuu0734.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ん？　なに？　大切なこと？」
[p]
[voice storage="data1/ボイス/v_lun4732.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わりと今後の生活に関わることだと思う」
[p]
[voice storage="data14/ボイス/v_yuu0735.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そ、そうなんだ。なんだろう、言ってみて？」重い話じゃないといいなあ……なんて思いつつ、そんな心当たりがぱっと出てこない。
[p]
[image layer=13 page=fore storage="data2/画像/ev/lun11a.png"]
[stopbgm]
[voice storage="data1/ボイス/v_lun4733.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「湊の初恋のひとって君だよな……」重い話だった……。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data14/ボイス/v_yuu0736.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うん……そうだよ。だけどもうごめんなさいはしたよ。湊も困るだけだから気は使わないでって言ってた。けど、うん」
[p]
[stopbgm]
[voice storage="data1/ボイス/v_lun4734.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ。できるだけ人前で恋人色を出すのはやめよう。今日もりそなが恋人とか付きあってるとか何度も言うから気になってたんだ」
[p]
[voice storage="data14/ボイス/v_yuu0737.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「僕たちがあまりベタベタしてもみんなが困るだろうし、自然にできるといいね。とりあえず二人きりのときは恋人らしくしていいと思う」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun4735.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだな……うん」
[p]
[voice storage="data14/ボイス/v_yuu0738.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うん……」うん。避けて通れない話題のひとつではあったけど、こんな幸せ真っ只中のときに言わなくても。あ、じゃあ今のうちに聞きたかったことを聞いておこうかな。
[p]
[voice storage="data14/ボイス/v_yuu0739.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そういえばさ」
[p]
[voice storage="data1/ボイス/v_lun4736.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[voice storage="data14/ボイス/v_yuu0740.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「今日の朝、僕が寝てる間にルナは学校へ行っちゃったけど、起こしてくれてもよかったのに」
[p]
[voice storage="data1/ボイス/v_lun4737.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は一晩の思い出を作るための女ってことになっていたからな。起こしても一緒には出られなかっただろう」
[p]
[voice storage="data14/ボイス/v_yuu0741.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そうだけど、起こすだけ起こしていってくれても。実は寝過ごしそうになっちゃって」
[p]
[voice storage="data1/ボイス/v_lun4738.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ何日もろくに寝てなければそうなるだろうな。あまりに安らかな寝顔で起こすのが忍びなかったというのもあるし」
[p]
[voice storage="data1/ボイス/v_lun4739.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あとはまあ、私にも葛藤があったんだ。君の作った衣装が舞台に出るところは見せてやりたいが、本業ではない自分がモデルをしているところを君に見られるのはやはり抵抗が強かったんだ」
[p]
[voice storage="data1/ボイス/v_lun4740.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから目覚ましだけはセットして、君の運に任せる方法を取った。結果は相当に悪運が強かったみたいだが」
[p]
[voice storage="data14/ボイス/v_yuu0742.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うん。ルナの登場を見られて本当に良かった。純粋に感動したんだ」
[p]
[image layer=13 page=fore storage="data2/画像/ev/lun11b.png"]
[voice storage="data1/ボイス/v_lun4741.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……だからその話は恥ずかしいからあまりするな」
[p]
[voice storage="data1/ボイス/v_lun4742.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今まで表舞台という華やかな場を追いつづけてはきたが、自らの体を多くの視線に晒すというのは本当に魂が削がれる」
[p]
[voice storage="data1/ボイス/v_lun4743.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「本職を尊敬するよ。そういう意味ではいい経験になった。今後はモデルという人種に、心からの尊敬を持って接することができるからな」
[p]
[voice storage="data14/ボイス/v_yuu0743.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「あれだけ堂々としてたのに」
[p]
[voice storage="data1/ボイス/v_lun4744.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「馬鹿。精一杯だったんだ。内心はどきどきものだった」
[p]
[voice storage="data1/ボイス/v_lun4745.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「とはいえ君を連れていかせないために、度胸が据わっていた面もあったな。緊張はしたけど、今までの君との会話のひとつずつを思いだして、やるしかないという覚悟も固まっていた」
[p]
[voice storage="data14/ボイス/v_yuu0744.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ありがとう」
[p]
[voice storage="data1/ボイス/v_lun4746.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「絶対に……離れたくなかったんだ」
[p]
[voice storage="data14/ボイス/v_yuu0745.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ありがとう……ルナの覚悟のお陰でこうしていられることに感謝する」
[p]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png"]
[voice storage="data1/ボイス/v_lun4747.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん……」ルナを抱きしめる腕の力を強くした。一歩手が届かなければ、こうして触れることができなかったんだと思うとたまらなく怖い。だけどそんな未来はなかった。こうして僕たちはお互いを求めあえるんだ。
[p]
[voice storage="data1/ボイス/v_lun4748.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……」
[p]
[voice storage="data14/ボイス/v_yuu0746.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「…………」
[p]
[voice storage="data1/ボイス/v_lun4749.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや実は……」
[p]
[voice storage="data14/ボイス/v_yuu0747.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_lun4750.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「緊張した場面を思いだすと、体が熱くなるものなんだな。ここへ来たのは、ひとりでショーのことを思いだすと、どうにも落ちつかないからという理由もあったんだ」
[p]
[voice storage="data14/ボイス/v_yuu0748.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「あ、はい……え？」
[p]
[voice storage="data1/ボイス/v_lun4751.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君ともっとくっつきたいなと思ったんだ」
[p]
[voice storage="data14/ボイス/v_yuu0749.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「…………」そんなことを言われると、キスしたくなる。二度目に触れあわせたときのような情熱的なキスを。
[p]
[voice storage="data14/ボイス/v_yuu0750.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ええと……」
[p]
[voice storage="data1/ボイス/v_lun4752.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[voice storage="data14/ボイス/v_yuu0751.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「こっちを向いて……目を閉じて？」
[p]
[voice storage="data1/ボイス/v_lun4753.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「求められている。君からそんなことを言ってくれるとは思わなかったな」それは、まあ。ルナとのキスは好きだし。スマートに進めたいからあまりがつがつ求めようとは思わないけど。
[p]
[voice storage="data1/ボイス/v_lun4754.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん……ただ、求められるのもそれはそれで嬉しいが、やはり私は以前のように君を好きなように扱いたいとも思っている」
[p]
[voice storage="data14/ボイス/v_yuu0752.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「すごいこと言ったね今」ルナにＳっ気があるのは知ってたけど、こんなときにまで現れるとは思わなかった。
[p]
[voice storage="data1/ボイス/v_lun4755.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は忘れているみたいだが、以前に回答を保留にしたままの質問があったのを覚えているか？」
[p]
[voice storage="data14/ボイス/v_yuu0753.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_lun4756.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私と君の関係だ。普通の恋人関係でも構わないが……私の主導がいいなら、以前の主従関係もやぶさかではないと思ってる」
[p]
[voice storage="data14/ボイス/v_yuu0754.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「は？」
[p]
[voice storage="data1/ボイス/v_lun4757.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「前にも聞いただろう。恋人関係がいいか、主従関係がいいか。今ここで決めておこうじゃないか」
[p]
[voice storage="data1/ボイス/v_lun4758.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その代わり、知っての通り私は多少サドっ気があって無茶もする。ようはノーマルでいましょうという選択か、アブノーマルな関係になりたいかという選択だ」
[p]
[voice storage="data14/ボイス/v_yuu0755.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「え」
[p]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
えええっ……そういえばそんなことを聞かれた記憶はある。わりと重大な選択だとそのときは認識してた気が……確かに前者から後者への移行はできそうだけど、後者を一度認めてしまったら、もう二度と逆らえない気がする。だけど「ルナ様の好きにしてください」なんて言ったら、どんなことになるか想像はつかないのに、酷いことになるのだけは確実だ。考えるまでもない気はするけど……どうしよう？
[p]
[stopse channel="1"]

*SecneBack
[msgshow]
[link target="*Qsel1_0"]恋人関係[endlink]
[link target="*Qsel1_1"]主従関係[endlink]
[p]
*Qseldone_1
[cm]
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
[jump storage="scenario/本編/L12_04D1.ks" target="*MAIN"]

*Qsel1_0
[call storage="scenario/select.ks" target="*L12_04D0_sel1_0"]
[jump target="*Qseldone_1"]

*Qsel1_1
[call storage="scenario/select.ks" target="*L12_04D0_sel1_1"]
[jump target="*Qseldone_1"]
