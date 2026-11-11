; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"序章　～華麗なる一族～\"|\"少年時代\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C00_01C.ks" target="*MAIN"]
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
暗転。
[p]
[facehide]
[qlie tag="layout" arg="\"full\""]
[cm]
悲劇、大蔵遊星の生涯。
[p]
[cm]
最終章、第二幕。
[p]
[layopt layer=base page=fore visible=false]
[cm]
『走馬灯』
[p]
[cm]
[cm]
[font size="24:24"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=0 top=-720]
[image layer=base page=fore storage="data2/画像/bg/bg33a.png"]
[playbgm storage="data1/音楽/bgm34.ogg"]
[voice storage="data1/ボイス/v_x010001.ogg"]
[font size=20 color=0xffffff]【初老男性＠家庭教師Ａ】[/font][r]「遊星君、五歳にもなってこんな問題もできないのですか。お仕置きが足りないようですね」
[p]
[voice storage="data1/ボイス/v_y110001.ogg"]
[cm]
[font size=20 color=0xffffff]【中年女性＠家庭教師Ｂ】[/font][r]「あなたは将来、大蔵家に仕える身なのですよ。この程度のことで腕が上がらないなどと甘えてはいけません。旦那さまに報告いたしますよ」
[p]
[voice storage="data1/ボイス/v_x030001.ogg"]
[cm]
[font size=20 color=0xffffff]【青年男性＠家庭教師Ｃ】[/font][r]「さあ、早くお立ちなさい。あなたの怪我の痛みなど、大蔵家の偉業にはなんら関わりのないことです」
[p]
[cm]
うんと小さいころ、ぼくはよく泣いていた。
[p]
[cm]
泣けば泣くほど叱責と体罰が増すのだから、ほんとは泣きたくなんかなかった。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=640 top=250]
[image layer=base page=fore storage="data2/画像/bg/bg33c.png"]
ある夜、いつもの屋根裏部屋、ぼくは母の胸でアイルランドの子守唄を聞いていた。
[p]
[voice storage="data11/ボイス/v_yuu0040.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お母さま。どうすれば恐いのや痛いのをがまんできますか」
[p]
[cm]
尋ねると唄が止まった。
[p]
[cm]
ぼくを抱く腕に、苦しいぐらいの圧力が加わったのを覚えている。
[p]
[cm]
しばらく間があってから、やがて彼女は取りつくろうような笑顔をこしらえて言った。
[p]
[cm]
[voice storage="data1/ボイス/v_y090001.ogg"]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「ごめんね、遊星。でもあのひとたちは、あなたを虐めてるわけじゃないの。恐がらないで大丈夫よ」
[p]
[voice storage="data1/ボイス/v_y090002.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「あのひとたちはあなたを、厳しさに負けない強い大人にしてあげたいと思ってるの。あなたが誰かの為に尽くせるような、立派な男の子になってほしいと思ってるのよ。よかったわね」
[p]
[cm]
ほんとかなあ、と思った。
[p]
[cm]
ほんとにぼくのためなのかなあ、と思った。
[p]
[cm]
だけど幼い息子を説きふせる母の辛そうな笑顔が、子供ながらの小さな胸にじくりと刺さった。
[p]
[voice storage="data1/ボイス/v_y090003.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「辛い思いさせてごめんね。お母さんの子に産まれちゃってごめんね」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0041.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「…………」
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=0 top=360]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg30c.png"]
ぼくはそれ以来、母の言葉をがんばって信じることにした。
[p]
[cm]
『誰かの為になるのは立派なこと』
[p]
[cm]
ぼくがそういう立派な大人になれるよう、お屋敷のみんなが協力してくれてるんだ。
[p]
[cm]
いつしかぼくは泣かなくなった。
[p]
[cm]
歳を経て叱責や体罰に慣れてしまったのもあるし、教師陣の課題にそれなりの成果を出せるようになったのもある。
[p]
[cm]
けれど、たぶん一番の要因は、母から授かったあの教えだったと思う。
[p]
[cm]
そうだ。何もかもみんな、ぼくのための試練なんだ。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=640 top=250]
[image layer=base page=fore storage="data2/画像/bg/bg33c.png"]
[voice storage="data11/ボイス/v_yuu0042.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お母さま。ぼく、誰かの為になる立派な大人になりたいです。このお屋敷に産まれてよかったです」
[p]
[cm]
ある夜、いつもの屋根裏部屋。ぼくがそう言うと、母は悲しそうに微笑みながらぎゅっと抱きしめてくれた。
[p]
[voice storage="data1/ボイス/v_y090004.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「ごめんね」
[p]
[cm]
ありがとうが欲しくても、返ってきたのはいつもごめんねだった。
[p]
[cm]
母はごめんねの多いひとだった。
[p]
[cm]
笑顔を絶やさないひとだけど、同時にいつもいつも謝ってるひとでもあった。
[p]
[cm]
理由は知ってる。
[p]
[cm]
幼すぎたせいで覚えてない風にしてるけれど、それは嘘だ。
[p]
[cm]
本当は嫌なほど覚えている、忘れたいのに消えてくれない記憶の生傷。
[p]
[cm]
かつて幼すぎたぼくは、あまりに容赦のない指導や折檻に耐えかねて、絶対の禁忌を吐きだしてしまった。
[p]
[cm]
あろうことか、母そのひとに──
[p]
[voice storage="data11/ボイス/v_yuu0043.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星＠幼少時代の遊星】[/font][r]「もうやだ、こんな家！　ぼく産まれてこなきゃよかった！」
[p]
[voice storage="data11/ボイス/v_yuu0044.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星＠幼少時代の遊星】[/font][r]「ぼくがこんな目にあうって、わかってたでしょ！　なんでぼくを産んじゃったの！　お母さまのばかっ！」
[p]
[cm]
──思えばあれ以来、母はごめんねの多いひとになってしまった。
[p]
[cm]
だけどマンチェスターの底冷えする夜に、彼女の優しいぬくもりはまさしく救いそのものだった。
[p]
[cm]
ぼくはそんなふうに温かさを際立たせてくれる、冷たい夜が好きだった。
[p]
[cm]
空が明るいうちは、母の匂いが染みこんだ夜色の毛布に[ruby text="くる"]包まれながら、だいたい月や星が昇るのを待っていた。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
空が明るいうちは、だいたい独りだったから。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=640 top=250]
[image layer=base page=fore storage="data2/画像/bg/bg33b.png"]
周りに大人たちはたくさんいた。
[p]
[cm]
旦那さまや奥さまを初め、輝ける大蔵家のお歴々。家庭教師の先生方。お屋敷で働くハウスボーイやメイドの皆さん。そしてその御家族。
[p]
[cm]
大勢の大人たちに囲まれてはいたけれど──
[p]
[voice storage="data1/ボイス/v_x010002.ogg"]
[cm]
[font size=20 color=0xffffff]【初老男性＠一族の男Ａ】[/font][r]「おい、なんであの子供がうろちょろしてるんだ。今日はジュネーヴからジャンメール伯がいらしてるんだぞ。屋根裏から出すな、みっともない」
[p]
[cm]
[voice storage="data1/ボイス/v_y110002.ogg"]
[font size=20 color=0xffffff]【中年女性＠使用人Ｂ】[/font][r]「フィリップ！　よしなさい、屋根裏のぼっちゃまには関わるなって言ったでしょう。何故じゃありません、理由はいいんです。とにかくそういうことになってるんです」
[p]
[voice storage="data1/ボイス/v_x030002.ogg"]
[cm]
[font size=20 color=0xffffff]【青年男性＠家庭教師Ｃ】[/font][r]「旦那さまのご令息って言うから、てっきり[ruby text="イオン"]衣遠ぼっちゃまのことだと思ってたんだよ。そしたら屋根裏王子だぜ？　まったく、普段は他人のふりしてるくせして、都合のいいときだけ家族に数えるんだから」
[p]
[cm]
大勢の大人たちに囲まれてはいたけれど、誰もぼくに笑いかけたりはしなかった。
[p]
[cm]
だから、一人ではなかったけど独りだった。
[p]
[cm]
だから、空が明るいうちはだいたい月や星が昇るのを待っていた。
[p]
[cm]
母の匂いが染みこんだ、夜色の毛布に包まれながら。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg33c.png"]
夜になれば仕事を終えた母が戻ってくるから。
[p]
[cm]
大好きなお母さま。
[p]
[cm]
この世で唯一の、ぼくを心地よく包んでくれる温もり。
[p]
[voice storage="data11/ボイス/v_yuu0045.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お帰りなさいませ、お母さま。お夜食は召しあがりますか。パンとハムしかないのですけど」
[p]
[cm]
[voice storage="data1/ボイス/v_y090005.ogg"]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「あら、あなたが用意してくれたの？」
[p]
[voice storage="data11/ボイス/v_yuu0046.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「はい。今日は料理長がぼくらの分の食事を忘れてしまったようなので、さっき厨房からこっそり拝借してきました」
[p]
[voice storage="data1/ボイス/v_y090006.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「そうなの……ごめんね遊星……」
[p]
[cm]
子供の目にも明らかなほど、母は屋敷の中で微妙な立場だった。
[p]
[cm]
なぜなら彼女は、旦那さまのいわゆる愛人だった。
[p]
[cm]
だけど彼女は、さほど旦那さまに熱く燃える想いを寄せてはいなかったように思う。
[p]
[cm]
母は生まれつき病弱で、しかも若くして身寄りを失うという、絵に描いたような幸の薄いひとだった。
[p]
[cm]
だから生きる手段としてその道にすがったのだと思う。
[p]
[cm]
他方、旦那さまは母へ並々ならぬ寵愛を向けた。
[p]
[cm]
一族じゅうの反対を押しきって、[ruby text="ぼく"]愛人の子を認知したのがその証左だ。
[p]
[cm]
だから、と関連付けるのは早急に過ぎるかもしれないけれど。
[p]
[cm]
ともあれぼくの母が、奥さま──つまり旦那さまの本妻──にひどく引け目を感じていたことは間違いなかった。
[p]
[cm]
日本から奥さまがお見えになったときは尚更だった。
[p]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg33d.png"]
[voice storage="data1/ボイス/v_y090007.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「遊星……まさかとは思うけれど、あなた今日、ひとりで外に出た？」
[p]
[cm]
ある夜、いつもの屋根裏部屋。帰ってくるなり母が訊いてきた。
[p]
[voice storage="data11/ボイス/v_yuu0047.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「いいえ、まさか」
[p]
[cm]
ぼくは単身での外出を厳しく「制限」されていた。
[p]
[cm]
はっきり「禁止」と謳わないのはせめてもの人道的な配慮だと思うけど、実際のところ随伴者なしの外出にはまず許可が下りない。
[p]
[cm]
だからぼくは、生まれてこの方ひとりで自由に外の世界を歩いたことが一度もなかった。
[p]
[cm]
奥さまや一族の皆さまにとって、大蔵遊星という不詳の子は、籠の中に隠しておきたい存在だった。
[p]
[voice storage="data11/ボイス/v_yuu0048.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「最後に外出したのは半年前の課外授業です。ウィルソン先生たちとロンドンへ赴き、都市部における現代交通網の実態と、中低層階級の一般的経済活動を視察してきました」
[p]
[cm]
黒塗りのリムジンでオックスフォード通りを流してきたんだ。
[p]
[cm]
駅も道路もショップもデパートも目がまわるほど沢山のひとがいた。
[p]
[cm]
フィールドワークと称して実食したファックドナルドのハンバーガーは、冗談みたいにチープなビーフを使ってるのに何故だかとても美味しかった。
[p]
[cm]
本当はスターファックスコーヒーのキャラメルマキなんとかも飲んでみたかったけど我慢したよ。
[p]
[voice storage="data11/ボイス/v_yuu0049.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お母さまも御存知のとおり、ぼくはあれ以来、一歩もこの屋敷を出ていません」
[p]
[cm]
[voice storage="data1/ボイス/v_y090008.ogg"]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「そう、そうよね。ごめんね」
[p]
[voice storage="data1/ボイス/v_y090009.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「わかったわ。いいの。そんな話を耳にしたのだけど、やっぱり何かの間違いだったのね」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0050.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「はい、そうだと思います。そういえば──」
[p]
[cm]
その日の仕事内容を思いだして付けたした。
[p]
[voice storage="data11/ボイス/v_yuu0051.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「──塀の植え込みが乱れていたので、外にまわって少々整えさせていただきました。その話が誤った形で伝わってしまったのかもしれません」
[p]
[voice storage="data1/ボイス/v_y090010.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「まあ、そうだったの。でも……そうねえ、なるべく誤解を招くような行動は慎んだ方がいいわね。今は、ほら……ねえ？　いらっしゃってるでしょう、その──」
[p]
[cm]
──奥さまが。
[p]
[cm]
あの方のことを、母はあまり直接口にしたがらなかった。
[p]
[cm]
母にとっては、それほど慎重にならざるを得ない相手だったんだろう。
[p]
[cm]
奥さまに厳しい言葉を浴びせられたり、頭を下げたりしている母の姿を、ぼくは昔からしばしば目にしたことがあった。
[p]
[voice storage="data1/ボイス/v_y090011.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「ごめんね遊星、お願いがあるの」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg33c.png"]
ある夜、いつもの屋根裏部屋。右の頬を赤く腫らせて帰ってきた母は、いつになく神妙な声だった。
[p]
[voice storage="data1/ボイス/v_y090012.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「さっき、あなたの休暇届けを出してきたわ。だから、ごめんね、今日からあの方がお帰りになるまでの間、決してこの部屋から出ないでちょうだい」
[p]
[cm]
屋根裏部屋には、簡素ながらバスもトイレもキッチンもあった。家庭教師によるハウススクーリングも基本的にすべてここで行われる。数日の籠城もさほど難しいことではない。
[p]
[voice storage="data11/ボイス/v_yuu0052.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「はい、わかりました」
[p]
[cm]
子供心に母の事情はなんとなく想像がついた。ぼくは彼女の願いを快諾した。
[p]
[voice storage="data1/ボイス/v_y090013.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「本当にごめんね、不憫な思いをさせて……」
[p]
[cm]
そして母はぼくを抱いて何度も何度も謝った。
[p]
[voice storage="data1/ボイス/v_y090014.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「お母さん、遊星だけが生き甲斐なの。ずっとそばにいさせてね」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0053.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「はい、もちろんです」
[p]
[stopbgm]
[cm]
けれどもぼくは、その約束を破ってしまうんだ。
[p]
[cm]
暗転。
[p]
[cm]
[layopt layer=base page=fore visible=false]
[cm]
悲劇、大蔵遊星の生涯。
[p]
[cm]
『走馬灯・Ⅱ』
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=0 top=720]
[image layer=base page=fore storage="data2/画像/bg/bg33a.png"]
[playbgm storage="data1/音楽/bgm40.ogg"]
アイリス先生の数学が終わったあとだ。テキストを開いて因数分解の復習をしていると、階下から幼い子供たちの舌足らずな罵声が聞えてきたんだ。
[p]
[cm]
屋敷には住み込みで働いている使用人家族もいた。同じ年頃のやんちゃ坊主が集まれば、ときには可愛い[ruby text="いさか"]諍いだって起こる。
[p]
[cm]
べつに珍しくもないことだ。じきにどちらかの親が仲裁に入るだろう。
[p]
[cm]
ぼくは母との約束を思いだして、難解な公式との睨み合いに戻った。
[p]
[cm]
ところが大人たちは席を外しているようで、しばらくしても騒ぎは一向に収束しなかった。
[p]
[cm]
それどころか、小さな女の子のむせび泣く声が重なってきた。
[p]
[cm]
何事だろう。ぼくは戸口へ寄って小さくドアを開けた。
[p]
[layopt layer=base page=fore visible=false]
[voice storage="data1/ボイス/v_res0001.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵りそな＠女の子】[/font][r]「うえぇぇーん……ええーん……」
[p]
[cm]
[voice storage="data1/ボイス/v_x040001.ogg"]
[font size=20 color=0xffffff]【男児Ａ】[/font][r]「てめえ、女のくせしてオレらに逆らうんじゃねえよ！」
[p]
[voice storage="data1/ボイス/v_x050001.ogg"]
[cm]
[font size=20 color=0xffffff]【男児Ｂ】[/font][r]「１ポンドで許してやるって言ってんだろ、早く出せよ！」
[p]
[cm]
コーラ一本分の規模ながら、紛うことなき集団恐喝が行われていた。それは「可愛い諍い」の範疇を越えていた。
[p]
[cm]
彼女は泣いている。誰かに助けを求めている。
[p]
[cm]
ぼくは誰かの為になれる。みんなが厳しく育ててくれたから。お母さまがこの屋敷に産んでくれたから。
[p]
[cm]
だからぼくは彼女を助ける。
[p]
[cm]
小さなこぶしを握ると、小走りで階段をおりていった。
[p]
[cm]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore left=0 top=360]
[image layer=11 page=fore storage="data2/画像/ev/zzz07a.png"]
踊り場と呼ぶには広すぎる中階に、ぼくより幾らか年下の子供たちが不穏な輪を作っていた。
[p]
[cm]
[layopt layer=base page=fore visible=false]
[voice storage="data11/ボイス/v_yuu0054.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「失礼いたします。少々騒がしいようですが、何かございましたでしょうか」
[p]
[cm]
ぼくは畏まった硬い英語で声をかけた。
[p]
[cm]
彼らは使用人の家族かもしれない。しかし、あるいは身分あるゲストのご子息であるかもしれない。屋敷の使用人たるぼくが無礼をはたらいて、旦那さまや大蔵の名に傷を付けるわけにはいかない。
[p]
[voice storage="data1/ボイス/v_x040002.ogg"]
[cm]
[font size=20 color=0xffffff]【男児Ａ】[/font][r]「あー？　なんだおまえ」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0055.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「当館のハウスボーイでございます、若きサー。僭越ながら、そちらのお嬢さんが困っておられるご様子でしたので、お声を掛けさせていただきました」
[p]
[cm]
やんちゃな白人の輪に囲まれた、アジア系の女の子ひとり。おそらく日本人だ。どこかで見覚えのあるような目元が、濡れて光っていた。
[p]
[cm]
使用人としてお客様にご不便があればお助けするのは当然なのだけど、しかし彼女のその涙を見た瞬間、ぼくはなぜだかそんな職務とは別次元の、もっと根源的な保護欲をかきたてられた。
[p]
[voice storage="data11/ボイス/v_yuu0056.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「大丈夫ですか」
[p]
[cm]
[voice storage="data1/ボイス/v_res0002.ogg"]
[font size=20 color=0xffffff]【大蔵りそな＠女の子】[/font][r]「ふええっ」
[p]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore left=0 top=360]
[image layer=11 page=fore storage="data2/画像/ev/zzz07b.png"]
[cm]
努めて柔らかな英語で声をかけたつもりだったけれど、彼女は大きく肩を震わせ、いっそう縮こまってしまった。
[p]
[cm]
そういえば、ぼくには笑顔が足りないって、色んな先生に言われた。
[p]
[voice storage="data11/ボイス/v_yuu0057.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「なにがあったんです」
[p]
[cm]
ぼくは男の子のひとりに目を転じた。
[p]
[voice storage="data1/ボイス/v_x050002.ogg"]
[cm]
[font size=20 color=0xffffff]【男児Ｂ】[/font][r]「うっ……」
[p]
[cm]
睨んだつもりはなかったのだけど、彼は一瞬怯んだ。怯んだが、すぐに強がりなおしてみせた。
[p]
[voice storage="data1/ボイス/v_x050003.ogg"]
[cm]
[font size=20 color=0xffffff]【男児Ｂ】[/font][r]「こ、こいつ、ひとりでヒマそうだったから、オレらが遊んでやるって言ったんだ。そしたらヘンな顔してシカトしやがって……オレらのこと、ナメてんだ！」
[p]
[cm]
[voice storage="data1/ボイス/v_x040003.ogg"]
[font size=20 color=0xffffff]【男児Ａ】[/font][r]「てめえ、この女！　泣いてねえで謝れよっ！」
[p]
[voice storage="data1/ボイス/v_res0003.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵りそな＠女の子】[/font][r]「や、やめてっ……」
[p]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore left=0 top=360]
[image layer=11 page=fore storage="data2/画像/ev/zzz07a.png"]
[cm]
彼女の唇から反射的に漏れた日本語で、ぼくは事情を察した。
[p]
[cm]
そうだ。この屋敷には一族の皆さまを初め、[ruby text="こちら"]現地の言葉を当たり前のように話すグローバルな日本人ばかり出入りするから、そのときぼくも彼らも失念していたけれど。
[p]
[cm]
この子は英語が分からないんだ。
[p]
[cm]
だから、なぜ彼らがとつぜん怒鳴りだしているのか、まったくわけが分からないんだ。
[p]
[voice storage="data11/ボイス/v_yuu0058.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ごめんね。もう大丈夫だよ」
[p]
[cm]
だからぼくは日本語で言った。
[p]
[voice storage="data1/ボイス/v_res0004.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵りそな＠女の子】[/font][r]「えっ……？」
[p]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore left=0 top=360]
[image layer=11 page=fore storage="data2/画像/ev/zzz07b.png"]
[voice storage="data11/ボイス/v_yuu0059.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「恐がらないで大丈夫。みんな、君と遊びたいんだって。よかったね」
[p]
[cm]
上手く出来たかは分からないけれど、今度はちゃんと笑ってみせた。
[p]
[voice storage="data1/ボイス/v_res0005.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵りそな＠女の子】[/font][r]「…………」
[p]
[cm]
彼女はびっくりして目を膨らませていた。
[p]
[cm]
そしてぼくは、その瞳がもたらす既視感の正体に気付いた。
[p]
[cm]
この子……どことなく、ぼくに似てるんだ。
[p]
[cm]
そう思った。
[p]
[voice storage="data1/ボイス/v_res0006.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵りそな＠女の子】[/font][r]「に、日本語、しゃべれるの？」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0060.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「うん。ぼく生まれたのは[ruby text="こっち"]英国だけど、国籍は日本なんだ。君と同じ、日本人だよ」
[p]
[voice storage="data1/ボイス/v_res0007.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵りそな＠女の子】[/font][r]「ほんとに……？　りそなのこと、いじめない……？」
[p]
[voice storage="data11/ボイス/v_yuu0061.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「もちろんだよ。ねえ、英国紳士の皆さん？　ええと──」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0062.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「[ruby text="彼女と遊びたいんですよね？"]Ｈｅｒｅ，Ｄｏ　ｙｏｕ　ｗａｎｔ　ｔｏ　ｐｌａｙ　ｗｉｔｈ　ｈｅｒ？」
[p]
[font size="20:24"]
[voice storage="data1/ボイス/v_x040004.ogg"]
[cm]
[font size=20 color=0xffffff]【男児Ａ】[/font][r]「な、なんだよそれ……ふざけてんのか……」
[p]
[cm]
[font size="24:24"]
[voice storage="data11/ボイス/v_yuu0063.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「あれ？　なにかお気に障りましたでしょうか」
[p]
[voice storage="data1/ボイス/v_x050004.ogg"]
[cm]
[font size=20 color=0xffffff]【男児Ｂ】[/font][r]「おまえら、なにヘンな言葉でコソコソ喋ってんだよ！　ちくしょう、ナメやがって……まとめて泣かしてやるッ！」
[p]
[voice storage="data11/ボイス/v_yuu0064.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「落ちついてください。皆さん、英国紳士の名がすたります。レディを泣かせるのはプロポーズのときだけにしましょう」
[p]
[cm]
ぼくはアーサー先生に習った、社交界で使える仲裁用のパーティージョークを試してみた。
[p]
[voice storage="data1/ボイス/v_x050005.ogg"]
[cm]
[font size=20 color=0xffffff]【男児Ｂ】[/font][r]「ふざけやがって、やっちまえ！」
[p]
[cm]
逆効果だった。
[p]
[voice storage="data1/ボイス/v_x040005.ogg"]
[cm]
[font size=20 color=0xffffff]【男児Ａ】[/font][r]「うおおーっ」
[p]
[cm]
暴れたい盛りの男の子が[ruby text="でたらめ"]出鱈目にこぶしを撃ってきた。
[p]
[fx kind="effect" motion="フラッシュ"]
[playse storage="data5/効果音/se022.ogg" channel="1" loop="2"]
[cm]
心得のある者は、心得のない者にその事実を誇示せよ──
[p]
[cm]
──ぼくはイワノフ先生の教えを思いだし、武道の達人のようにすべての攻撃をあえて紙一重のところでかわしてみせた。
[p]
[playse storage="data5/効果音/se207.ogg" channel="1" vol="200"]
[voice storage="data1/ボイス/v_x040006.ogg"]
[cm]
[font size=20 color=0xffffff]【男児Ａ】[/font][r]「へっ……？」
[p]
[cm]
ひとしきり暴れおわった彼らは、映画のような出来事に呆然としていた。
[p]
[voice storage="data1/ボイス/v_x050006.ogg"]
[cm]
[font size=20 color=0xffffff]【男児Ｂ】[/font][r]「な、なんだ、おまえ……」
[p]
[voice storage="data11/ボイス/v_yuu0065.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ハウスボーイです。皆さんは元気が有り余ってますね。お庭でクリケットでもしましょうか」
[p]
[cm]
だけどぼくの提案は受けいれてもらえなかった。
[p]
[cm]
[voice storage="data1/ボイス/v_x040007.ogg"]
[font size=20 color=0xffffff]【男児Ａ】[/font][r]「ハッ……！　やべえ、思いだした！　こいつ、屋根裏王子だ！」
[p]
[voice storage="data1/ボイス/v_x050007.ogg"]
[cm]
[font size=20 color=0xffffff]【男児Ｂ】[/font][r]「マ、マジかよ！　なんてこった、こいつと喋ったらうちのマミーがクビになっちまう！」
[p]
[cm]
子供たちはたちまちギャングごっこをやめて、一目散に階段を駆けおりていった。
[p]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/zzz07c.png"]
[playse storage="data5/効果音/se218.ogg" channel="1"]
[voice storage="data11/ボイス/v_yuu0066.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「……残念です」
[p]
[cm]
[stopse channel="1"]
ぼくは欧米式に肩をすくめて呟いたあと、ひとり残された女の子へと向きなおり、日本式に後頭部を掻いてみせた。
[p]
[voice storage="data11/ボイス/v_yuu0067.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「参ったな、みんな用事を思いだしたって言って帰っちゃった。うん、でも、次は遊んでくれると思うよ」
[p]
[voice storage="data1/ボイス/v_res0008.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵りそな＠女の子】[/font][r]「えへへ……」
[p]
[cm]
ぼくを冷やかすように、彼女ははにかんだ。
[p]
[cm]
本当はみんなが恐がって逃げてしまったことぐらい、言葉が通じなくても分かったんだろう。
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0068.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「国際交流って難しいや。涙はプロポーズのときまで取っておくけどね」
[p]
[cm]
日本の言葉で、欧米風パーティージョーク。
[p]
[cm]
小さな淑女はぼくよりもずっと堪能な笑顔で答えた。
[p]
[cm]
[voice storage="data1/ボイス/v_res0009.ogg"]
[font size=20 color=0xffffff]【大蔵りそな＠女の子】[/font][r]「じゃあ大っきくなったら、りそながお嫁さんになってあげる！」
[p]
[cm]
大蔵[ruby text="リソナ"]里想奈というその少女が、旦那さまと奥さまのご息女──つまりぼくの腹違いの妹──だと知ったのは、もうちょっと後のことだ。
[p]
[voice storage="data1/ボイス/v_res0010.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵りそな】[/font][r]「むー、なんかぜんぜん嬉しそうじゃない……」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0069.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「えっ？　あ、いえ、光栄でございます姫」
[p]
[voice storage="data1/ボイス/v_res0011.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵りそな】[/font][r]「よろしー、ゆるしてつかーす。ジュースを持ってまいれ」
[p]
[cm]
ぼくらは騎士とお姫さまごっこで大いに笑った。
[p]
[cm]
同年代の子とそんなふうに遊んだりしたのは、記憶の限りそれが初めてだった。
[p]
[voice storage="data1/ボイス/v_res0012.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵りそな】[/font][r]「はよう！　はよう『なっつぁん』を持ってくるのじゃー！」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0070.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「申し訳ございません。ただいまそちらのお品は用意がございません」
[p]
[voice storage="data1/ボイス/v_res0013.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵りそな】[/font][r]「ならば、じはんきで買ってくるのじゃ」
[p]
[voice storage="data11/ボイス/v_yuu0071.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「いま自販機ですか？　これはまた無理をおっしゃる。姫、意地悪は勘弁してください」
[p]
[voice storage="data1/ボイス/v_res0014.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵りそな】[/font][r]「なーんで！　りそな、いじわるなんかゆってないよう！」
[p]
[voice storage="data11/ボイス/v_yuu0072.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「…………」
[p]
[voice storage="data11/ボイス/v_yuu0073.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「…………あっ、そうか」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
そういえばテレビや写真で見たことがあった。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg27a.png"]
日本のごく一般的な都市部にて。歩道や店先あちらこちらに、[ruby text="おびただ"]夥しい数の自動販売機が林立している風景。
[p]
[cm]
[ruby text="こっち"]ＵＫでは駅や空港ぐらいでしか見掛けないから、ふだん喉が渇いたとき、ちょっと自販機で買ってくるという選択肢はぼくらの中にない。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data11/ボイス/v_yuu0074.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「なるほど……違うんだ……」
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/ev/zzz07c.png"]
おとぎの国の話みたいでなんだか妙にわくわくした。
[p]
[cm]
ぼくは当時、自分のもうひとつの故郷について、まだ知らないことだらけだったんだ。
[p]
[voice storage="data11/ボイス/v_yuu0075.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ねえ？　日本について、なんでもいいからいっぱい教えてほしいな」
[p]
[cm]
[voice storage="data1/ボイス/v_res0015.ogg"]
[font size=20 color=0xffffff]【大蔵りそな】[/font][r]「んー、いいよー。おしぇーたげゆー。んっとね、んっとね……」
[p]
[cm]
彼女が無邪気な感性を介して伝える日本の文化や風景に、ぼくは時間を忘れて引きこまれた。
[p]
[cm]
とりわけオクトパスの触手や腐ったビーンズをむしゃむしゃ食べるっていう話はセンセーショナルだった。
[p]
[cm]
誰でもただ街を歩くだけでティッシュペーパーが無料で得られるっていう話は意味が分からなかった。
[p]
[cm]
そして、なぜだか日本人は、みな伝統的に桜の花が大好きっていう話は──
[p]
[voice storage="data11/ボイス/v_yuu0076.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「あ、それは分かる」
[p]
[voice storage="data11/ボイス/v_yuu0077.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「たぶん、分かる……」
[p]
[cm]
[voice storage="data1/ボイス/v_res0016.ogg"]
[font size=20 color=0xffffff]【大蔵りそな】[/font][r]「？」
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
ぼくは屋敷の敷地内に生える草花のうち、東門の両脇に立つ桜がいちばん好きだった。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg33a.png"]
長い雌伏の四季を越え、春の半ばひととき見事に咲きほこり、敢えなく儚く散ってゆく。
[p]
[cm]
忍ぶ心。奥ゆかしさ。侘びと寂び。
[p]
[cm]
一瞬の輝き。散るからこそに。滅びの美学。
[p]
[cm]
桜の前に立つとき、ぼくはまだ見ぬ故郷の風さえ感じる気がするんだ。
[p]
[cm]
そして、もうひとつ。
[p]
[cm]
あの日のことを思いだす──
[p]
[stopbgm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
──暗転。
[p]
[cm]
悲劇、大蔵遊星の生涯。
[p]
[cm]
『走馬灯・Ⅲ』
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=0 top=0]
[image layer=base page=fore storage="data2/画像/bg/bg33a.png"]
[voice storage="data1/ボイス/v_aeo0001.ogg"]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「なにを見ている」
[p]
[playse storage="data5/効果音/gravel_65.ogg" channel="1"]
[cm]
内臓まで響く重いバリトン。
[p]
[playbgm storage="data1/音楽/bgm30.ogg"]
[voice storage="data11/ボイス/v_yuu0078.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「は」
[p]
[playse storage="data5/効果音/se215.ogg" channel="1"]
[cm]
ぼくは反射的に身を正したが、すぐに振りかえることは出来なかった。鼓膜を鷲掴みされたかのようだった。
[p]
[cm]
驚いたのは、不意の気配にじゃない。
[p]
[cm]
兄がぼくに声をかけたという、その極めて珍らかな事象にだ。
[p]
[cm]
大蔵[ruby text="イオン"]衣遠。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_01.png"]
旦那さまと奥さまの嫡子。歳の十離れた、ぼくの戸籍上の兄。
[p]
[cm]
選民思想とも言うべき大蔵家の排他的な家風を、一族の誰よりも体現する厳格なお方。
[p]
[cm]
恐怖にさえ似た畏敬の念を振りきって、ぼくは兄に頭を下げた。
[p]
[voice storage="data11/ボイス/v_yuu0079.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ご無沙汰しております、お兄さま。はるばるトーキョーより、ようこそいらっしゃいました」
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=0 top=0]
[image layer=base page=fore storage="data2/画像/bg/bg33a.png"]
[voice storage="data1/ボイス/v_aeo0002.ogg"]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「ふン」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_02.png"]
[cm]
兄は舞台俳優のように顎をそびやかし、ぼくの鼻先めがけて人差し指を突きつけた。
[p]
[voice storage="data1/ボイス/v_aeo0003.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「聞かれたことに答えろ、雌犬の子。貴様はなにを見ていた」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0080.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「さ」
[p]
[cm]
桜の木──
[p]
[cm]
──を眺めていただなんて、そんなことは傍目にも明らかだ。そんなことなら、わざわざ確認を要すまでもない。
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[cm]
ということは、違う、そうじゃない。ぼくは言葉を呑みこんだ。
[p]
[cm]
大蔵衣遠は、ほとんど家族などとは思っていない不浄の子に、[ruby text="のどか"]長閑な世間話を持ちかけるような兄ではない。
[p]
[cm]
なら詰問の意図はそこじゃない。不浄の子が桜の木を見る、その行為の本質を問うているんだ。
[p]
[voice storage="data11/ボイス/v_yuu0081.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「…………」
[p]
[cm]
ぼくは唇を湿らせ、頭を高速回転させた。
[p]
[cm]
試されている。
[p]
[cm]
試験はもう始まっている。
[p]
[cm]
行為の本質を答えよ。
[p]
[cm]
幾つかの他国語を知っているぼくは、あたかもそのうちの一つのように、兄の好みそうな「子供離れした文脈の日本語」へ出力コードを切りかえた。
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0082.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「[ruby text="げんけい"]元型です」
[p]
[cm]
そして本質を答えた。
[p]
[voice storage="data11/ボイス/v_yuu0083.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「自らの元型を視ていました。私のやって来たところ、私の還るところ。私の心を映すもの、私の心が生まれるところ」
[p]
[cm]
[voice storage="data1/ボイス/v_aeo0004.ogg"]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「ほう……？」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_04.png"]
[cm]
兄が口の端を上げた。
[p]
[cm]
催したのは興味か侮蔑か。
[p]
[cm]
どちらにせよ、ぼくには続けるという選択肢しかない。
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0084.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「桜の前にたたずむとき、何故だか私の胸には不思議とさまざまな想いが去来いたします。そして名状しがたい雄大な心地に至るのです」
[p]
[voice storage="data11/ボイス/v_yuu0085.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「この心地がなにを意味するのか、私には分かりません。しかしそれはまるで重力のように私を引きつけるのです」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0086.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ゆえに私は桜を見ておりました」
[p]
[cm]
ぼくは小さく息を吸い、吐いた。
[p]
[voice storage="data1/ボイス/v_aeo0005.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「なるほど[ruby text="こざか"]小賢しい……」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_02.png"]
兄は見透かすような視線で、ぼくの頭から腰までを舐めまわした。
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_01.png"]
[voice storage="data1/ボイス/v_aeo0006.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「ふン、教えてやろう。それは我らが民族だれしもの内奥にあまねく共通して在る、いわば日本人の集合無意識だ」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo0007.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「狂おしく咲きみだれた満開の桜に心惹かれない魂を、俺は[ruby text="はらから"]同胞と認めない。悪くない答えだ、弟よ」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_04.png"]
即興の試験は、かろうじて彼の満足を得て終わった。
[p]
[cm]
大蔵衣遠が大蔵遊星を、初めて弟と呼んだ瞬間でもあった。
[p]
[cm]
[voice storage="data1/ボイス/v_aeo0008.ogg"]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「我らが祖国に咲くソメイヨシノはまた別格だぞ。おまえとはいずれ、青山の夜桜を肴に杯を交わす日も来よう」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_00.png"]
しかしその言葉はおよそ情愛というものを孕んでおらず、ひたすら冷たくて隙がなかった。
[p]
[cm]
だからぼくも彼の望む距離感を保ったまま──
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0087.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ありがとうございます、お兄さま」
[p]
[cm]
──同じく隙のない返事で受けた。
[p]
[cm]
立ち去る靴音を確認してから頭を起こすと、兄はまだ十歩も離れていないところで、しばしば随伴させている秘書らしき女性を[ruby text="ひざまず"]跪かせていた。
[p]
[cm]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se224.ogg" channel="1" loop="true"]
[voice storage="data1/ボイス/v_aeo0009.ogg"]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「ときには気まぐれに検品してみるものだな。あながち母上から伝えきくほどの凡愚でもなさそうだ。仕上がりは現状どうなってる」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[playse storage="data5/効果音/gravel_65.ogg" channel="1"]
[voice storage="data1/ボイス/v_y100001.ogg"]
[cm]
[font size=20 color=0xffffff]【女性秘書】[/font][r]「お調べいたします」
[p]
[cm]
女性秘書官は従属的な姿勢のまま、携帯端末を開いて手早く操作した。
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1" loop="4"]
[voice storage="data1/ボイス/v_y100002.ogg"]
[cm]
[font size=20 color=0xffffff]【女性秘書】[/font][r]「初等課程はおおむね修了しているようです。評定は……素晴らしい、ほとんどの科目でＡ。年齢を考えれば申し分ございません」
[p]
[cm]
[playse storage="data5/効果音/se649b.ogg" channel="1" loop="3"]
[voice storage="data1/ボイス/v_aeo0010.ogg"]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「戯れ言をほざくな。仮にも大蔵の血を分けた男であれば、[ruby text="オールＳ"]完璧無比でなければならん。《出荷》はいつになる」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
[voice storage="data1/ボイス/v_y100003.ogg"]
[cm]
[font size=20 color=0xffffff]【女性秘書】[/font][r]「中等課程の修了次第ですので、早ければ二、三年後かと」
[p]
[voice storage="data1/ボイス/v_aeo0011.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「では時が来たら[ruby text="こちら"]東京へ納入するよう手配しろ。[ruby text="マンチェスター"]英国支部には過ぎた玩具だ、あれは俺が飼う」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_y100004.ogg"]
[cm]
[font size=20 color=0xffffff]【女性秘書】[/font][r]「はっ。ですが社長、あれは──」
[p]
[voice storage="data1/ボイス/v_y100005.ogg"]
[cm]
[font size=20 color=0xffffff]【女性秘書】[/font][r]「──失敬。あの方は、ご承知のとおり他の侍従とは事情を[ruby text="こと"]異にいたします。手順としてまず、お[ruby text="いえ"]家で内々に話しあわれるべきかと存じますが」
[p]
[cm]
[voice storage="data1/ボイス/v_aeo0012.ogg"]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「必要ない。父上もどうせ俺には逆らえまいよ」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo0013.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「もはやあのお方は、大蔵帝国の一柱を担うには老いすぎた。いま本家のお祖父さまに体面を繋いでいるのは、ひとえに俺の社の業績だ」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data1/ボイス/v_y100006.ogg"]
[font size=20 color=0xffffff]【女性秘書】[/font][r]「しかし、あれの──」
[p]
[voice storage="data1/ボイス/v_y100007.ogg"]
[cm]
[font size=20 color=0xffffff]【女性秘書】[/font][r]「──失敬。遊星さまの去就に関しましては、その……いわゆる女性ならではの、エモーショナルな問題が絡んでまいります。御母堂さまのお許しだけでも戴いておいた方が」
[p]
[cm]
[voice storage="data1/ボイス/v_aeo0014.ogg"]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「それこそ笑止。狭量な母上が、あれに日本の土を踏ませると思うか？　嫉妬と虚栄に囚われ、本質まで見通す目を持たぬあの女が」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_05.png"]
[voice storage="data1/ボイス/v_y100008.ogg"]
[cm]
[font size=20 color=0xffffff]【女性秘書】[/font][r]「社長はあれを……失敬、あの方を、それほどまで買っておられるのですか」
[p]
[voice storage="data1/ボイス/v_aeo0015.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「ふン、どうかな」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo0016.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「だが、あれには俺と同じ血が流れている。[ruby text="よろず"]万事に秀でる才の血だ。出自の卑なるを差しひいても、チップを張っておく程度の価値はあろうよ。なあ？　そうだろう？」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
不意に兄が──おそらくはぼくの背中に──投げかけた。
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[cm]
しかし距離のせいで何も聞こえていない風を装っていた手前、ぼくは観桜に没頭している態を維持して振りむかなかった。
[p]
[voice storage="data1/ボイス/v_aeo0017.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵衣遠】[/font][r]「おまえの才能には期待しているぞ。遊星」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
そう宣告されたあとの、あの氷のナイフで背中をなぞられたような感覚はいまでも忘れられない。
[p]
[cm]
それはおよそ鼓舞や激励などと呼べるたぐいの血の気が通った言葉ではなく、いっそ露骨な恫喝だった。
[p]
[cm]
“俺の期待を裏切る真似は絶対に許さない”
[p]
[cm]
──背中越しの刺すつくような視線がそう語っていた。
[p]
[cm]
と、思う。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
暗転。
[p]
[cm]
悲劇、大蔵遊星の生涯。
[p]
[cm]
『走馬灯・Ⅳ』
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=640 top=250]
[image layer=base page=fore storage="data2/画像/bg/bg33c.png"]
[playbgm storage="data1/音楽/bgm34.ogg"]
[voice storage="data1/ボイス/v_y090015.ogg"]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「ただいま」
[p]
[cm]
その夜、屋根裏部屋に母が帰ってきたのは、いつもより小一時間ほど遅れてのことだった。
[p]
[voice storage="data11/ボイス/v_yuu0088.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お母さま、お待ちしておりました」
[p]
[cm]
ぼくは里想奈から聞いたトーキョー話の余熱に浮かれていて、母の様子が普通でないことにはすぐ気付けなかった。
[p]
[voice storage="data11/ボイス/v_yuu0089.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お風呂になさいますか、お食事になさいますか。今夜はお話したいことがあるんです。お母さまは何度かトーキョーへ行かれてますよね。アオヤマの桜並木はご覧になりましたか」
[p]
[voice storage="data1/ボイス/v_y090016.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「遊星……」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0090.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「はい」
[p]
[cm]
見上げると彼女の顔色は思いつめたように青く、そのこけた頬に痩せほそった手を添えていた。
[p]
[cm]
ぼくは母が尋常でないことに気付いた。
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0091.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お母さま？」
[p]
[cm]
目が赤い。綺麗な睫毛が生乾きの涙でもつれていた。
[p]
[voice storage="data1/ボイス/v_y090017.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「遊星……どうして……」
[p]
[cm]
絞りだすような震える声。いつもの慈しみ深い表情が、何かに負けて[ruby text="いびつ"]歪に崩れた。
[p]
[voice storage="data1/ボイス/v_y090018.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「どうして？　ねえ、どうしてなの？　お母さん、この部屋から出ないでって言ったでしょう？」
[p]
[fx kind="effect" motion="サイン振動" value0="50" value1="5" value2="5" value3="3" shake="1" shake="1"]
[stopbgm]
[playse storage="data5/効果音/se053.ogg" channel="1" vol="200"]
[cm]
母はすがるように両手でぼくの肩を掴んだ。片方の頬だけ、ひどく赤みを帯びていた。
[p]
[voice storage="data11/ボイス/v_yuu0092.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お母さま、それは一体──」
[p]
[cm]
[voice storage="data1/ボイス/v_y090019.ogg"]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「遊星！　なんで約束を破ったの！」
[p]
[fx kind="effect" motion="サイン振動" value0="100" value1="10" value2="10" value3="8" shake="1" shake="1"]
[playbgm storage="data1/音楽/bgm31.ogg" vol="100" loop="false" time="2000"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data11/ボイス/v_yuu0093.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「──えっ、あ、ごめんなさい」
[p]
[cm]
尋常ではない母の剣幕に、あの平手で強く打たれたような頬の痕についてぼくは尋ねる機会を失った。
[p]
[voice storage="data1/ボイス/v_y090020.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「ゆうせい……う、うう……」
[p]
[cm]
母は嗚咽を漏らしていた。息子の肩を掴む手に握力が増していった。
[p]
[voice storage="data11/ボイス/v_yuu0094.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お母さま、お腹が痛むのですか。お医者様をお呼びしましょうか」
[p]
[voice storage="data1/ボイス/v_y090021.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「こんなことになって……あなた、どうするの……こんなに異常な境遇で、ひとりじゃ生きていけないでしょうに……」
[p]
[cm]
涙混じりの追及に、ぼくは漠然とながら犯した過ちの重さに気付きはじめた。
[p]
[cm]
どんなに辛くても、疲れていても、ぼくにだけは笑顔を絶やさなかった母が、悲しみに我を失い絶望を露わにしている。
[p]
[cm]
只事ではないのだと気付いた。
[p]
[voice storage="data11/ボイス/v_yuu0095.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ごめんなさい……」
[p]
[voice storage="data11/ボイス/v_yuu0096.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「お母さま、ごめんなさい……すみません、申し訳ございません……」
[p]
[cm]
[voice storage="data1/ボイス/v_y090022.ogg"]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「遅いのよ！　謝ってももう遅いの！　なんであなたまで私を悲しませるの、なんであなたは大事な約束を──」
[p]
[fx kind="effect" motion="サイン振動" value0="100" value1="10" value2="10" value3="8" shake="1" shake="1"]
[playse storage="data5/効果音/se215.ogg" channel="1"]
[voice storage="data11/ボイス/v_yuu0097.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「女の子がいじめられてたんです」
[p]
[cm]
[voice storage="data1/ボイス/v_y090023.ogg"]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「…………え？」
[p]
[cm]
ぼくは居たたまれなさに[ruby text="こうべ"]頭を垂れた。
[p]
[cm]
事情は分からなくても、なによりこんなにも母を悲しませてしまったことに。
[p]
[cm]
どうしようもなく頭が上がらなかった。
[p]
[voice storage="data11/ボイス/v_yuu0098.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「[ruby text="した"]階下で小さい女の子がいじめられてて、わんわん泣いてて……だからぼく、ごめんなさい、助けなきゃって思っちゃったんです」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0099.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ぼくは誰かの為になる子だから。自分の為じゃなくて、誰かの為になる子だって」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0100.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「そういう立派な大人になる子だって、ぼくはお母さまがそう願って産んでくれた子だからって、勝手にそんなふうに思って──」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0101.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「──気が付いたら約束を破ってしまいました。お母さま、ごめんなさい」
[p]
[cm]
[voice storage="data1/ボイス/v_y090024.ogg"]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「遊星……」
[p]
[cm]
うつろな母の瞳に、幽かな色が戻った。
[p]
[voice storage="data1/ボイス/v_y090025.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「そうなの……うん、そうだったのね……」
[p]
[cm]
優しい声が戻った。
[p]
[voice storage="data1/ボイス/v_y090026.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「ええ、ほんとに、あなたそれは──」
[p]
[cm]
笑顔が戻った。
[p]
[voice storage="data1/ボイス/v_y090027.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「──それはとても良いことをしたわね」
[p]
[cm]
けれど涙は一層あふれて止まらなかった。
[p]
[voice storage="data11/ボイス/v_yuu0102.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「ごめんなさい」
[p]
[cm]
なお謝罪を続けると、母は涙まみれの笑顔を左右に振りみだした。
[p]
[voice storage="data1/ボイス/v_y090028.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「いいの、謝らないで。お母さんこそ、ごめんなさい。あなたは間違ってないわ、とっても正しいことをしたのよ。胸を張っていいわ」
[p]
[voice storage="data1/ボイス/v_y090029.ogg"]
[cm]
[font size=20 color=0xffffff]【遊星の母】[/font][r]「あなたはもう十分、誰かの為になれる強い男の子。よかった。お母さん安心したわ」
[p]
[cm]
[stopbgm]
掠れた涙声でそう囁いて、力いっぱい抱きしめてくれた。
[p]
[fx kind="effect" motion="サイン振動" value0="100" value1="10" value2="10" value3="8" shake="1" shake="1"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[cm]
泣きたくなるぐらい温かくて柔らかかった。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=false]
喜劇、大蔵遊星の生涯。
[p]
[cm]
『走馬灯・[ruby text="フィナーレ"]Ｆ』
[p]
[cm]
あるいは承前。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore left=0 top=360]
[image layer=base page=fore storage="data2/画像/bg/bg30a.png"]
[playbgm storage="data1/音楽/bgm40.ogg"]
約束を破ってしまった──りそなと出逢って奥さまの不興を買ってしまった──その一週間後、ぼくはひとりでマンチェスターを発つことになった。
[p]
[cm]
大蔵に従事する特別使用人としてのぼくに、ぼくだけに、突然の異動が命じられたんだ。
[p]
[cm]
ぼくは屋根裏部屋に母と母の匂いが染みこんだ夜色の毛布を残し、自分の体よりも大きなキャリーを転がして単身渡仏した。
[p]
[cm]
配属先はブルゴーニュワインの産地として知られる、フランスはボーヌの別宅。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34a.png"]
おもな業務内容は、ぶどう畑の傍に[ruby text="しつら"]設えられた中規模ワイナリーの管理・清掃・周辺警備、ほか雑務全般。
[p]
[cm]
漁師上がりの厳しい現場監督のもと、多国籍労働者と共に早朝から深夜まで汗を流す日々を送っていた。
[p]
[cm]
ハウススクーリングの時間だけは肉体労働から解放されたけれど、その授業内容にしたって歳に従いだいぶ難解になっていたから、もはや休まるところは何処にもなかった。
[p]
[cm]
ワイナリーでは、地下の埃くさい貯蔵庫がぼくに宛がわれた寝食の場だった。
[p]
[cm]
部屋のあるじがデリケートな体質だから冷暖房はわりと快適だったけど、彼は寝ても冷めてもアルコールの匂いがきつくて、ぼくは慢性的に目眩の気を催していた。彼の名は白ワインさん。
[p]
[cm]
同居人はひどく不衛生で、汚水浴びと腐った残飯が大好物だった。彼はフリーセックス志向なようで無計画に次々と家族を増やすものだから、かなり深刻なレベルで伝染病が恐かった。彼の名前はドブネズミさん。
[p]
[cm]
働くことと学ぶこと、そして生きぬくことに精一杯だった。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
次第にぼくは、心を凍らせた方が効率的だと知った。
[p]
[cm]
辛いとも寂しいとも思わず、夢も希望も持たず、酒蔵の隅でドブネズミと共に眠る日々を不満にも思わず。
[p]
[cm]
次第に思考が鈍化し、自我が麻痺した。
[p]
[cm]
やがて自他の別が曖昧になり、寂しいという感情も忘れ、いつしか母との交信さえ疎かになっていた。
[p]
[cm]
彼女が生来の持病をこじらせて床に伏したと聞いたのは、ボーヌへ来てから一年ほど経ったあとのことだ。
[p]
[cm]
許可を得て見舞いに行こうと旅の準備を整えている数日のうちに、続けてあっけなく訃報が届いた。
[p]
[cm]
あまりのことにしばらくは信じられず、涙さえ出てこなかった。
[p]
[cm]
しかしマンチェスターから母の遺物が送られてくると、いよいよ途方もない孤独と絶望と喪失感とが実体をともなって圧しかかってきた。
[p]
[cm]
一年ぶりに見た母の匂いが染みこんだ夜色の毛布には、ぼくの好きな桜のアップリケがたくさん貼りついていた。
[p]
[cm]
隅にはあまり上手と言えない刺繍。
[p]
[cm]
“Ｉｎ　Ａｏｙａｍａ　Ｔｏｋ”
[p]
[cm]
時間が足りなかったのだろう、文字が途中で途切れていた。
[p]
[cm]
ぼくはそれを抱いて、一晩じゅう泣いた。
[p]
[cm]
世界が真っ暗に染まって何もかもが嫌になったけれど、それでも陽が昇れば監督がやって来て働けというから働いた。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34a.png"]
陽が沈めば家庭教師の先生がやってきて勉強しろというから勉強した。
[p]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
[cm]
さらに夜が更ければ体のあちこちがもう動けないというから眠った。
[p]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34a.png"]
[cm]
そんなルーチンワークを何日か、あるいは何週間か、死んだようにだらだら続けていた気がする。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
そういえばいつだったかの日中、所轄の巡査がやってきて、周辺地域に銃火器を装備した凶悪な強盗団が出没しているからと注意を促されたような記憶も……あるような、ないような。
[p]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34a.png"]
ふうんと思った。
[p]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg34d.png"]
[cm]
そして今夜、彼らが現れた。
[p]
[layopt layer=base page=fore visible=false]
[cm]
[playse storage="data5/効果音/se038.ogg" channel="1"]
恐ろしい蛮声とでたらめな威嚇射撃に、夜勤の作業員たちは必死で逃げまどった。
[p]
[playse storage="data5/効果音/se908.ogg" channel="2" vol="100"]
[playse storage="data5/効果音/battle_fx_71.ogg" channel="1"]
[cm]
ぼくはアルコールの匂いに抱かれて眠っていたから──いや、起きてたかもしれない、大差はない──逃げおくれてしまった。
[p]
[playse storage="data5/効果音/se09_42.ogg" channel="1"]
[cm]
だから、仕方ない。ぼくはここで凶弾に撃ちぬかれるそのときを待ちながら、文字にはできない遺書の文面を考えていた。
[p]
[cm]
抵抗する気力はあまり湧いてこなかった。
[p]
[stopse channel="2"]
[cm]
母が死んだのでぼくも死のうと思った。
[p]
[cm]
仮に生きのびたところで、その先に何が待っているというのか。
[p]
[cm]
どうせなにもないよ。
[p]
[cm]
[layopt layer=base page=fore visible=false]
[playse storage="data5/効果音/se237.ogg" channel="1"]
いよいよ強盗団のひとりが、ぼくの酒蔵へやってきた。
[p]
[voice storage="data1/ボイス/v_sta0004.ogg"]
[cm]
[font size=20 color=0xffffff]【フランス語の声】[/font][r]「おいおい、酒蔵だと思ったらホラーハウスかここは？　いるならいるって言ってくれよ、びっくりするだろう」
[p]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_03.png"]
妙な男だった。
[p]
[cm]
ひとを喰うような言葉。
[p]
[cm]
[ruby text="マジシャン"]手品師めいた指の[ruby text="く"]操り方。
[p]
[cm]
呼吸さえも楽しんでいるようなその様は、さながら衝動を抑えきれない玩具売場の子供みたいだった。
[p]
[cm]
男はぼくの茶番じみた抵抗にいちいち屈服してみせ、なぜだかすぐには殺してくれなかった。
[p]
[cm]
なのに、ぼくの心をいいように掻きみだした後には慈悲もなくあっさりと──
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_01.png"]
[voice storage="data1/ボイス/v_sta0055.ogg"]
[cm]
[font size=20 color=0xffffff]【男の声】[/font][r]「バァーン！」
[p]
[cm]
[font size="30:30"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/effect/ホワイトアウト.png"]
[facehide]
[playse storage="data5/効果音/se038.ogg" channel="1"]
──銃が火を噴いて、ぼくは死んだ。
[p]
[cm]
[font size="24:24"]
[stopbgm]
暗転。
[p]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=1 page=fore visible=false]
[stopse channel="1"]
[stopse channel="2"]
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
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C00_01C.ks" target="*MAIN"]
