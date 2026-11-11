; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"王子と踊子\"|\"９月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/U32_02E.ks" target="*MAIN"]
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
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg07c.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[layopt layer=2 page=fore visible=false]
[voice storage="data12/ボイス/v_ufj33303.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「それでは王子様には、大人しくしていていただきたいです」
[p]
[voice storage="data13/ボイス/v_asa33304.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「大人しく？」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_00"]
[voice storage="data12/ボイス/v_ufj33304.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「普段から思っていたのですが、遊星さんは私を悦ばせることばかり考えて、自分が愉しむことへの意識が疎かです」
[p]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_0_08.png"]
[voice storage="data13/ボイス/v_asa33305.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「以前にも言った気がするけど、そんなことないよ。ただ、相手を悦ばせようとするから成り立つのも事実だと思うんだ」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_04"]
[voice storage="data12/ボイス/v_ufj33305.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「では私のことを無視していいですと言ったら？」
[p]
[voice storage="data13/ボイス/v_asa33306.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うーん……」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_03"]
[cm]
ユーシェに奉仕することを考えなくていいのなら……。
[p]
[voice storage="data13/ボイス/v_asa33307.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あれ？　そんなにしてほしいことはないかも？」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_05"]
[voice storage="data12/ボイス/v_ufj33306.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「やはりそうなりますか。強制的に感じてもらいます」
[p]
[layopt layer=2 page=fore visible=true]
[layopt layer=2 page=fore visible=true]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_l_5_0_08.png"]
[voice storage="data13/ボイス/v_asa33308.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「わあ」
[p]
[faceimg file="大蔵遊星/ASA_F_4_1_15"]
[cm]
ユーシェに言われて、初めて自分の性に対する積極性の無さに反省した。でも好きな人が楽しそうにしてくれる顔が一番好きだからなあ、僕。なんてことを僕が考えてる間に、ユーシェは身に付けている服を脱ぎはじめていた。
[p]
[cm]
[facehide]
[qlie tag="savefilter" arg="1"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34a.png"]
[voice storage="data12/ボイス/v_ufj33307.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「遊星さんが私の身体を求めたくなるようにしたいです」というよりも、これは僕が襲われてるようにしか見えないと思うんだ。
[p]
[voice storage="data12/ボイス/v_ufj33308.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「されて気持ちいいことがあれば、その度に教えてください。遠慮するなと言っているわけではありません。教えなさいと言っているんです」ユーシェがつまんだ僕の乳首をくりくりと弄った。
[p]
[voice storage="data13/ボイス/v_asa33309.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「えっと……遠慮というか、やめてというのは聞いてもらえるの？」
[p]
[voice storage="data12/ボイス/v_ufj33309.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「『痛い』はやめますが『恥ずかしい』は聞こえません」
[p]
[voice storage="data13/ボイス/v_asa33310.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「いつの間にかユーシェに責められてる……？」
[p]
[voice storage="data12/ボイス/v_ufj33310.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「違います。遊星さんを開発してるだけです。最終的には獣のようになった遊星さんから、夢中で求められたいです」なれるかなあ……獣。
[p]
[voice storage="data13/ボイス/v_asa33311.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「何もしてない僕は、獣というよりナマケモノだよね」
[p]
[fx kind="effect" motion="フラッシュ"]
[voice storage="data13/ボイス/v_asa33312.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あうっ！」
[p]
[font size="30:30"]
[cm]
大切な部分の感じやすい先端を指で扱かれた。
[p]
[font size="24:24"]
[voice storage="data12/ボイス/v_ufj33311.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「気持ちいいですか……？」
[p]
[voice storage="data13/ボイス/v_asa33313.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「というよりも、くすぐったい……あんまり何度もされたくない感じの……」
[p]
[voice storage="data13/ボイス/v_asa33314.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あっ！　やっ、待って！」
[p]
[font size="30:30"]
[cm]
「何度もされたくない」と言った先から、手を擦りつけるように撫でまわされた。未曾有の耐えられなさが僕を襲う。
[p]
[font size="24:24"]
[voice storage="data13/ボイス/v_asa33315.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユーシェ、それは嫌だな。『気持ちいい』じゃないんだ。『耐えられない』んだ」
[p]
[voice storage="data12/ボイス/v_ufj33312.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「くすぐったいんですか？　それとも痛いんですか？」
[p]
[voice storage="data13/ボイス/v_asa33316.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「どっちでもない。たとえるなら外気に触れたことのない肌を握られてる感じ」
[p]
[voice storage="data12/ボイス/v_ufj33313.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「それは気持ちいいと何が違うんですか？　こうして擦ると、あなたの身体は震えるし、私の握っている場所は大きくなるし、息も乱れます」
[p]
[voice storage="data13/ボイス/v_asa33317.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「だけどいつもみたいに、何か出そうな感じはしないよ。ただもう、とにかく耐えられないってだけで」
[p]
[voice storage="data12/ボイス/v_ufj33314.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「それじゃあ耐えられないのをずっと耐えさせ続けたらどうなるんです？」ユーシェの残酷な質問に、首を何度も横にぶんぶんと振った。意地悪ではないのだろうけど、ユーシェは真偽を検討するかのような目で僕の顔を見た。でも実際にそんなことをされたら、固定されてない限り、体を暴れさせてしまうと思う。
[p]
[voice storage="data12/ボイス/v_ufj33315.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「乾いていると耐えられないのですね。でも唾液などを付ければ大丈夫なのでしょう？」
[p]
[voice storage="data13/ボイス/v_asa33318.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「大丈夫というか、それは別の意味で耐えられないと思う。すぐに出てしまうかも」
[p]
[voice storage="data12/ボイス/v_ufj33316.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「それは駄目です。ぎりぎりのところで焦らし続け、我慢できずに自分から私の身体を求めるようにしたいです」
[p]
[voice storage="data13/ボイス/v_asa33319.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「普通でいいよ。普通にすれば、僕だってユーシェと繋がりたいと思うはずだよ？」
[p]
[voice storage="data12/ボイス/v_ufj33317.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ですからそんな冷静な考えができる状態ではなく、荒ぶる顔を見たいと言ってるんです」ユーシェが自分の唾液を手に垂らす。この後何をされるかがわかって、止めたいのだけど、行為の最終目的を考えると拒否しづらかった。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34b.png"]
温かい粘液の付いたユーシェの手が、僕の敏感な先端を包む。ねちょりと艶かしい感触がした。
[p]
[voice storage="data13/ボイス/v_asa33320.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「う……気持ちいい、よ？」
[p]
[voice storage="data12/ボイス/v_ufj33318.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「まだ動かしてません。気持ちよくなるのはこれからです」ユーシェが手を上下に動かすと、視覚的にも聴覚的にも、触覚的にも僕の先端に粘液が絡みついてきた。潤滑油代わりの唾液がねちょ、ねちょと卑猥な行為を生みだし、手の平の摩擦を官能的なものへ変えていく。潤滑油が薄くなると、ユーシェは反対側の手ですぐに唾液を補給した。そのついでに、僕の胸の突起にも同じものが付着する。
[p]
[voice storage="data13/ボイス/v_asa33321.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「はっ……ん、はぁっ……」
[p]
[voice storage="data12/ボイス/v_ufj33319.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「顔がとろけてきました……感じている証拠です。私の身体を使いたければ、いつでも言ってくれて構わないんですよ？」
[p]
[voice storage="data13/ボイス/v_asa33322.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「じゃあ使わせて……ユーシェのカラダ」
[p]
[voice storage="data12/ボイス/v_ufj33320.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「どういう風にしたいんです？」
[p]
[voice storage="data13/ボイス/v_asa33323.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「それはまだ考えてないけど……」
[p]
[voice storage="data13/ボイス/v_asa33324.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あっ！　待って待って、やっ、出ちゃっ……そこ、敏感だからっ……！」ごしごしごしと高速で扱かれた。その場凌ぎは許してもらえないらしい。やがて人差し指を僕の部分の中心線へ這わせ、僕の敏感な部分を対象に、愛撫のような手の動きが始まった。明らかに快感とわかる刺激が、辿々しくもじれったく動く。
[p]
[voice storage="data13/ボイス/v_asa33325.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うっ、ううっ……そんな、焦らすようなこと……はっ……んっ……」
[p]
[voice storage="data12/ボイス/v_ufj33321.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「フフ、手の中で脈を打っているのがわかります。私も毎回、何も考えずにしていたわけじゃないんですよ？」
[p]
[voice storage="data12/ボイス/v_ufj33322.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「こうして滑りやすくすれば、どの程度まで強く力を入れていいかもわかってきました」ユーシェの手の握り方が変わる。それまでの上下に擦ることを中心とした構え方から、僅かに隙間を空けつつ、手首を９０度曲げて仰け反らせる形に変化した。その手をぎゅるっと回転させる。僕の先端を握りしめながら。
[p]
[voice storage="data12/ボイス/v_ufj33323.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「こういう激しいの、もっ！」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34c.png"]
[voice storage="data13/ボイス/v_asa33326.ogg"]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ひゃんっ！」思わず足を開いてしまうほどの快感だった。今日のユーシェの目的がよくわかった。本体部分を責めて絞りださせるのではなく、先端の敏感な部分を執拗に責めて、僕の頭を快感で満たしたいんだ。
[p]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34b.png"]
[voice storage="data13/ボイス/v_asa33327.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「はッ、はあっ……はっ……ユ、ユーシェは……僕に男らしくして欲しいの、屈服して欲しいの、どっちなの……」
[p]
[voice storage="data12/ボイス/v_ufj33324.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「別に男らしくなくても構いません。私が普段キスをねだる時のように、頭を恋愛馬鹿にして欲しいんです」
[p]
[voice storage="data13/ボイス/v_asa33328.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「それは、やだ」
[p]
[voice storage="data12/ボイス/v_ufj33325.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「じゃあこうし、ますっ！」
[p]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34c.png"]
[voice storage="data13/ボイス/v_asa33329.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ひあああっ！」また気持ちのいいことをされた。こんなことを続けられたら、ユーシェの言うとおり夢中になってしまう。しかもユーシェは新しい技に移行した。回転しつつ上に移動し、手の中から僕の先端を抜いてしまう。うなぎの尻尾を握って、手から絞りだすような動きだ。この絞りだす瞬間に、イッてしまった直後の敏感な先端を捻られるかのような快感が走る。とても耐えられるようなものじゃない。そこに胸の突起までつねられて、もう身体のどこが気持ちいいのか、自分でもわからない。
[p]
[voice storage="data12/ボイス/v_ufj33326.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「これは……気持ち良さそうな顔をするんですね？」
[p]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34b.png"]
[cm]
その上、悟られた。ユーシェが手にたっぷりと唾液を付けて、勿体つけるかのように僕の先端を握る。
[p]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34c.png"]
[cm]
そのあと何度も絞られた。唾液まみれになった僕の先端が、ぐちゅり、ぐちゅりと音を立てて、ユーシェの手の中から絞りだされる。その度に全身に力を込めて快感に耐えるも、何故かイケない。射精の感覚がまるでしない。ただ快感ばかりを与えられて、ちっとも出せそうな気配がない。
[p]
[voice storage="data13/ボイス/v_asa33330.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あッ、はあっ、やうっ……ひうっ！　ひッ、ふあっ、はッ……」
[p]
[voice storage="data13/ボイス/v_asa33331.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あ、やだっ……あ、ああッ！　ひゃんっ！　はッ、んくっ……んっ、くうっ、あ、ひああっ！」
[p]
[voice storage="data12/ボイス/v_ufj33327.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ふふ、かわいい……もっと乱れていいんですよ？　ここも弄って欲しいですか？」
[p]
[voice storage="data13/ボイス/v_asa33332.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「んッ！」普段はそこまでじゃない乳首まで敏感になってる。ユーシェにつねられると、体の奥の芯まで震わされるような感覚に、頭がぼやけそうになる。こんなの、やだ……まるで、一人で感じさせられてるような……。
[p]
[voice storage="data13/ボイス/v_asa33333.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「んっ、ふッ……はっ、やっ……ユーシェっ……！」蕩ける。頭が蕩けてしまう。イキたい。もっと感じたい。目の前のひとと絡みあいたい。キス。キスしたい。唇を合わせるだけのキスだけではなく、舌を絡めて唾液を交換し合うような、濃密なキスを交わしたい。
[p]
[voice storage="data13/ボイス/v_asa33334.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「好き……」
[p]
[voice storage="data12/ボイス/v_ufj33328.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「え？」
[p]
[voice storage="data13/ボイス/v_asa33335.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「好き……ユーシェのことが、好き……だから、キスしたい」
[p]
[voice storage="data12/ボイス/v_ufj33329.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「遊星さんが？」
[p]
[voice storage="data13/ボイス/v_asa33336.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん。キス、したい……ユーシェと、いっぱい、キスがしたい」
[p]
[voice storage="data12/ボイス/v_ufj33330.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「そう言ってもらえるのを待っていました……ここまで自分からは我慢した甲斐があります」
[p]
[voice storage="data13/ボイス/v_asa33337.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「んむっ……」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj34d.png"]
僕の方からユーシェの唇に吸いついた。艶っぽい光沢を浮かべた桃色の肌を力強く奪う。普段は自分で舌を絡めてくるユーシェは何もしてくれない。どうしても求めたくなった僕は、彼女の口内へ舌を挿しこみ、自分の唾液を送りこんだ。ユーシェの口の中を舐めまわす。その動きは、彼女の手が僕の先端を虐めると、より激しくなった。もっとされたい。して欲しい。ユーシェからも求められたい。普段よりも激しく舌を掻きまわした。今までどこか義務的に動いていたディープキスが、こんなに気持ちの良いものだったのかと思いしる。
[p]
[voice storage="data13/ボイス/v_asa33338.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「んちゅ……んむ、ちゅっ、んちゅう……ちゅぱっ、ちゅ、ちゅっ……」
[p]
[voice storage="data12/ボイス/v_ufj33331.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んむ、むっ……ちゅ、れろっ、ちゅば……はッ、はあっ……んちゅ、ちゅう……」
[p]
[voice storage="data13/ボイス/v_asa33339.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「はあっ……ちゅ、ちゅう……少し、ユーシェの気持ちがわかったかも……んっ」
[p]
[voice storage="data12/ボイス/v_ufj33332.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んっ、ちゅっ、ちゅう……ちゅる、ちゅっ……私の気持ち……ですか？」
[p]
[voice storage="data13/ボイス/v_asa33340.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん……自分が求めたいときは、相手にも求められたい気持ちが……わかった気がする。いまとても舌を絡めたかったから……ユーシェにもして欲しくて」
[p]
[voice storage="data12/ボイス/v_ufj33333.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「わかっていただけましたか……？　私はいつもそんな気持ちでした。もちろん努力してくれているのは嬉しいのですけど、キスをしていて、いま頑張っているんだなというのが伝わってくるんです……ふふ」
[p]
[voice storage="data13/ボイス/v_asa33341.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ごめんね。でも今は、とてもキスしたい」
[p]
[voice storage="data12/ボイス/v_ufj33334.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「キスだけですか？」ユーシェの手が再び僕の先端を握り、くりんと回転した。身体が勝手に震えて、我知らず甘い声が漏れる。僕はもう快感に屈服するしか手段がなかった。
[p]
[voice storage="data13/ボイス/v_asa33342.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユーシェとしたい……ユーシェの中に入れたい」
[p]
[voice storage="data12/ボイス/v_ufj33335.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「もっとはっきり言って欲しいです」
[p]
[voice storage="data13/ボイス/v_asa33343.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユーシェの中で……ユーシェの身体で、ちゃんと最後まで出したい」
[p]
[voice storage="data12/ボイス/v_ufj33336.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「どんな風に？」
[p]
[voice storage="data13/ボイス/v_asa33344.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「ユーシェと一番くっつける体勢で……肌と肌を密着させながら繋がりたい」
[p]
[voice storage="data12/ボイス/v_ufj33337.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「いいでしょう。満足です」ユーシェは下着を外しはじめた。自分の口で望んだことだから、当然、僕も。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj35a.png"]
僕の膝の上にユーシェを載せつつ、彼女の身体の中へ自分の一部を埋めこんだ。
[p]
[voice storage="data12/ボイス/v_ufj33338.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んっ……ん、ふうっ……ふふ、気持ちいい……です、私も興奮していたみたいで……」
[p]
[voice storage="data13/ボイス/v_asa33345.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「僕も……気持ちいい、ずっとユーシェに手でされてたから……」
[p]
[voice storage="data12/ボイス/v_ufj33339.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「フフッ、敏感に反応してくれるから、かわいかったです……んっ！　んんッ……はッ、はっ、んんっ……」
[p]
[voice storage="data13/ボイス/v_asa33346.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「はっ、はあッ……はあっ、すぐ、出ちゃいそうなくらいかも……」
[p]
[voice storage="data12/ボイス/v_ufj33340.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「好きな時に出していいです……私たちが結ばれるのは、もう決まったことなんですから」それは……このままユーシェの体の中に、ということだろうか。何も考えずにこの快感を好きなタイミングで解放して良いのなら、存分に己の欲望を貪ることができる。いつになく激しく腰を動かす。獣になりたいとは思わなかったけど、ユーシェの身体に締めつけれると理性がひとつひとつ欠けていくようだ。
[p]
[voice storage="data12/ボイス/v_ufj33341.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んっ！　んふっ、はッ、ああっ……んっ、んんっ……んっ、やっ、はッ……ああッ！」
[p]
[voice storage="data12/ボイス/v_ufj33342.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「もっ、もっと……そのままのあなたを見せてください……んっ、んんッ、はっ……」
[p]
[voice storage="data12/ボイス/v_ufj33343.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「好き……大好き、もっと強く抱きしめて……力いっぱい……好き……はあッ、はっ……ああっ、あんっ！」ユーシェの腕の力が強くなる。抱きよせられた僕は、求めていたキスをすることが出来ず、夢中でユーシェの首筋に口付けをした。
[p]
[voice storage="data12/ボイス/v_ufj33344.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はッ、はあっ、あっ……んッ！　んうっ、ふっ、はあッ、はっ……んん、んっ！　んんッ！　やっ！」
[p]
[voice storage="data12/ボイス/v_ufj33345.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ああっ、あッ、はあっ……あぁ、あっ、んッ……ん、くうっ、あ、やッ……やあっ、あんっ！」
[p]
[voice storage="data12/ボイス/v_ufj33346.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「こうして裸になると……本当にただの男の子……女性のフリをしていた面影なんて、わからないほどです……」
[p]
[voice storage="data13/ボイス/v_asa33347.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん……今は、ユーシェの恋人だからっ……」
[p]
[voice storage="data12/ボイス/v_ufj33347.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はい……私の、愛しい人……これから、一生を寄りそっていく人……好き、好きです、愛しています……」
[p]
[voice storage="data12/ボイス/v_ufj33348.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ああッ、今日は、もうっ、なんだか……あ、ふあっ、あっ……気持ち良くて……気持ち、良すぎてっ……んッ！」締めつけられる僕の身体の一部が、快感ではなく、搾りとられるような感触を覚えはじめた。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj35b.png"]
[voice storage="data12/ボイス/v_ufj33349.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ああッ、あっ、はあっ、んっ、くうっ……んんッ！　んっ、やっ、はッ……あ、ああッ！　ああああっ！」
[p]
[voice storage="data12/ボイス/v_ufj33350.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「気持ちいッ……いい、ですっ……！　あぁ、あッ、はああぁ……ひうっ！　んッ、くうっ、ああっ、あっ！」
[p]
[voice storage="data12/ボイス/v_ufj33351.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はッ……うぁ、あっ……ん、んんッ……んっ、そんな夢中になるくらい……私の身体が、いいんですか……？」
[p]
[voice storage="data13/ボイス/v_asa33348.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん……好きな人の身体で自分の快感ばかりを求めて……胸が痛いくらいだけど……」
[p]
[voice storage="data12/ボイス/v_ufj33352.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「わ、私もですっ……」
[p]
[voice storage="data13/ボイス/v_asa33349.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「えっ……？」
[p]
[voice storage="data12/ボイス/v_ufj33353.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「私も、快感を求めたいのですから……二人でこの行為に没頭したいんですっ……」
[p]
[voice storage="data12/ボイス/v_ufj33354.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「キスをした時に言ったでしょう？　どちらかが一方的に愉しませるのではなく、二人で一緒に……一緒でなければ意味がないんです……んッ！」
[p]
[voice storage="data12/ボイス/v_ufj33355.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あなたは使用人ではなく、私の愛しい恋人なのですからっ……はっ、ああっ……はああっ！」
[p]
[voice storage="data13/ボイス/v_asa33350.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん……わかった、夢中でユーシェの身体に溺れてみるっ……！」大好きな人と想いを一つにしたい。その為に、最後の抽挿を開始した。
[p]
[voice storage="data12/ボイス/v_ufj33356.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「んくッ！　くっ、んんッ、はっ、あああっ……あ、ああッ、あ、ああああっ……！」
[p]
[voice storage="data12/ボイス/v_ufj33357.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「うあっ、あ、ああっ、はッ、はあっ……んッ！　くうっ、んっ、んうううっ……あッ、あああっ、やっ、ああッ！」
[p]
[voice storage="data13/ボイス/v_asa33351.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「はッ、はあっ、はっ……もっ、もうすぐ、出る、からッ……！」
[p]
[voice storage="data12/ボイス/v_ufj33358.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はいっ……最後まで、ずっと私を見ていてくださいっ……！」接合部で粘液の混ざり合う音が聞こえるほどに腰を叩きつける。かつてない快感の弾けるイメージが、僕の頭の中を一色に支配した。
[p]
[voice storage="data12/ボイス/v_ufj33359.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「はああっ！　あっ！　ああッ、ああああっ！　あんっ！　はッ、うあっ、ああっ、んんん、あっ、あああっ！」
[p]
[voice storage="data12/ボイス/v_ufj33360.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あっ、やッ、はあっ……あああっ！　はげっ、しッ……あ、あぁ、やッ、来るっ、はッ、ああああっ、あああああっ！」
[p]
[voice storage="data12/ボイス/v_ufj33361.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あッ、あああっ、あっ……あんっ！　ああっ、あんっ！　はあッ、ふっ、ああっ、あっ、あああああっ、あああああああっ！」
[p]
[voice storage="data13/ボイス/v_asa33352.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「出るっ……ごめ、出ちゃう……も、出るっ……！」散々いじられた先端が極限まで充血したイメージが膨らみ、僕は熱の塊と化したそれをユーシェの中から引きぬいて爆発させた。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj35c.png"]
[fx kind="ef01" file="effect/フラッシュH"]
[voice storage="data12/ボイス/v_ufj33362.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「あッ！　ああああっ！　あああああああ――っ！　あああっ……」
[p]
[voice storage="data12/ボイス/v_ufj33363.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ああ、あああああっ……」
[p]
[voice storage="data12/ボイス/v_ufj33364.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ああ……」一際大きな嬌声をあげたあと、その声や抱きついている腕から徐々に力が抜け、ユーシェはぐったりと僕に寄りかかってきた。その身体を強く抱きしめる。僕も相当に疲れた。だけど本当に気持ちよかった……。
[p]
[voice storage="data12/ボイス/v_ufj33365.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「遊星さん……」ユーシェは力尽きた弱々しい声のまま、僕に話しかけてきた。
[p]
[voice storage="data13/ボイス/v_asa33353.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「なあに？　とても気持ち良くて、僕は最後までずっとユーシェを求めていたよ」
[p]
[voice storage="data12/ボイス/v_ufj33366.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「それは良かったです。でもそれなら……」
[p]
[voice storage="data13/ボイス/v_asa33354.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「え？」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj35d.png"]
[voice storage="data12/ボイス/v_ufj33367.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「それならどうして、あのまま身体の中へ出してくれなかったんですか」睨まれた。これは僕にとって予想外だった。
[p]
[voice storage="data13/ボイス/v_asa33355.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「え……どうしても何も、子どもが出来たらまだ困るでしょ」
[p]
[voice storage="data12/ボイス/v_ufj33368.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「またそういう理性を……そういうのはいらないって言ったのに！」
[p]
[voice storage="data13/ボイス/v_asa33356.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「や、や、それは別問題だよ！　だって結婚を認めてもらったばかりなのに、子どもなんて出来たらどれだけ印象を悪くするか……」
[p]
[voice storage="data13/ボイス/v_asa33357.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「それにあと一年半は学院へ通うんだしね。これは、うん。理性じゃなくてむしろ本能的に避けたのかも」
[p]
[voice storage="data12/ボイス/v_ufj33369.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「なだめすかしはいいです。私は遊星さんが我慢できずに出したものを身体で受けとめたいと思っていました」
[p]
[voice storage="data13/ボイス/v_asa33358.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「それは一年半後まで待とうよ。きっとすぐだよ。二人の寝室を持ったら、きっと毎日ユーシェを求めるから」
[p]
[voice storage="data12/ボイス/v_ufj33370.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「……本当です？」
[p]
[voice storage="data13/ボイス/v_asa33359.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん。本当」
[p]
[voice storage="data12/ボイス/v_ufj33371.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「ん……それなら、一年半は我慢してもいいです」最後までするかどうかは別にして。キスは毎日のようにしよう。
[p]
[voice storage="data12/ボイス/v_ufj33372.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「でも今日はまだ全然キスをしていません」
[p]
[voice storage="data13/ボイス/v_asa33360.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「二人とも思いきり抱きついちゃったからね。今からしよう」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data12/画像/ev_after/ufj35e.png"]
[voice storage="data12/ボイス/v_ufj33373.ogg"]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「え？　遊星さんからしてくれるんですか？」
[p]
[voice storage="data13/ボイス/v_asa33361.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「うん。今はとてもユーシェが愛おしいと思っているから」
[p]
[voice storage="data12/ボイス/v_ufj33374.ogg"]
[cm]
[font size=20 color=0xffffff]【ユルシュール】[/font][r]「本当ですか？　それなら全部許してあげます。早くキス。キスしてください。すぐにでもキスしたいです。キス。キスキス。キスです」
[p]
[voice storage="data13/ボイス/v_asa33362.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日＠大蔵遊星】[/font][r]「あはは。待って、僕からしたいと思ってるんだ。そんな、唇を突きだしてじゃれつかないで」
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[faceimg show="true"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg01d.png"]
お互い体力はもうないのにキス合戦が始まった。でもいつになく積極的な僕に、ユーシェは幸せそうにころころと笑い続けてくれた。
[p]
[cm]
[qlie tag="savefilter" arg="0"]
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
[jump storage="scenario/アフター/U32_02E.ks" target="*MAIN"]
