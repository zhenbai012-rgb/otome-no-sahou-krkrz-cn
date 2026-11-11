; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"お月様が見てる\"|\"１１月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L11_02A.ks" target="*MAIN"]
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
[playbgm storage="data1/音楽/bgm11.ogg"]
お茶会を終えてからは、恙無く何事も進めることができた。三人のお嬢様たちはお茶会のお陰でモチベが高くなり、今日の工程は順調に消化できた。ルナ様自身も楽しそうに刺繍を進めてくれていたし、進行の具合に良し悪しはあるけど今日はかなり良い方だ。というわけで、僕も部屋で物思いに耽る程度の余裕が生まれた。製作以外のことは一分たりとも考えられない日に比べればすこぶる上等。今からルナ様の部屋を訪ねる前に、聞いておきたいことと、僕の知っている彼女を取りまく家庭環境をまとめておくと……。まず僕は桜小路本家に顔を出したことがない。ルナ様がご両親の収入に頼って生活しているなら、雇い主は本家になるわけだから、ご挨拶に窺って当然だ。だけど彼女は自活していて、僕の主人は徹底してルナ様だ。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
だから彼女の家族の情報は、メイド内の井戸端会議で噂話として入ってくるくらい。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg03a.png"]
ルナ様を腫れ物みたいに扱っている、とか……起業家として成功している今では妬みや嫉みも混じっているとか。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
でもそれは最初からネガティブフィルターを通した感想で、情報としては極端な一面からしか見ていない。本家のメイドと桜屋敷のメイドの仲が悪いのも関係して、鵜呑みにはできない。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
僕の兄も怖いひとだけど、慈善事業を施した地域の住人からは感謝されてるって話だもんなあ。いま僕が持ってる情報は、ルナ様とその父親は仲が良くないということ。原因は、ルナ様を外見だけで疎んでいたこと、育ちかけていた彼女の性格を否定したこと。向こうからすれば、そんな風に侮っていたルナ様が、資産の面で自分を超えて、それがプライドに触ったこと。うーん、見事にネガティブなものばかり。まだ情報が一方的とはいえ、今のところルナ様のお父様に関しての良い材料は、同じ貴族のユルシュール様が考え方は認めてるってことかなあ。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
じゃあ母親は？
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg30c.png"]
そっちは気にしたことがなかった。まだお亡くなりじゃなければ、とうぜん本家にいるはずだ。そのひとは現在の情報量だと味方とも敵とも判断し辛い。できればルナ様の保護者であって欲しい。ご兄弟もいるみたいだけど、井戸端会議上の話では、それぞれ家を出てるみたいだ。
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
とりあえず、僕の知ってるルナ様の家族の情報はこんなものかな。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
本人がどれほど実家のことを意識しているかはわからない。もし全く気にも留めてないというなら、二人だけの時間を作ってちょっぴり恋愛的な時間になれば嬉しい。よし。記憶の整理はできたし、そろそろルナ様のもとへ向かおう。目的はルナ様に元気でいてもらうこと。胸に愛をひとつ抱えて部屋を後にした。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
[playse storage="data5/効果音/se228.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3150.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、夜分に失礼いたします。朝日です」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_lun4098.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日？　どうしたんだこんな時間に。いま鍵をあける」
[p]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se252.ogg" channel="1"]
声を聞いた印象だと、寝てはいなかったみたいだ。訪れた理由を確認するまでもなく、鍵を外して扉を開いてくれた。
[p]
[stopbgm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[voice storage="data1/ボイス/v_lun4099.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「もしかして、まだ製作を続けていたのか？　遅れはないはずだし、無理はするなと……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa3151.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いいえ違います。ルナ様とお話できればと、お邪魔させていただきました」
[p]
[voice storage="data1/ボイス/v_lun4100.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああなんだ、私と話したかっただけか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3152.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[voice storage="data1/ボイス/v_lun4101.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふうん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
ルナ様の口元が小さく微笑んだ。僕が会いにきたことを喜んでくれたみたいだ。
[p]
[voice storage="data1/ボイス/v_lun4102.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「話をするなら飲み物とお菓子も欲しいな。朝日の好みで構わないから、フレーバーティーを用意するように。茶菓子はクッキーがいいな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3153.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「まだ歯は磨かれてなかったのですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4103.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あとでもう一度磨く。せっかく夜に部屋まで来たんだから、一時間くらいは話していくんだろう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
もう２３時なんだけど、明日の朝は大丈夫かな。でもルナ様が嬉しそうにしてくれているから、彼女のお気に召すままの注文を用意するためにキッチンへ向かった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg08c.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4104.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「昼の茶会は楽しかったな」僕が紅茶をトレイに載せて戻ってくると、紅茶を手渡したときにはルナ様が話しはじめていた。
[p]
[voice storage="data11/ボイス/v_asa3154.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お茶会ですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4105.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだ。今日はあまり長い時間はいられなかったが、これからはああいった時間を増やしていきたいと思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3155.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「皆様も喜ばれると思います」
[p]
[voice storage="data1/ボイス/v_lun4106.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「おかしな連中だな。どうして私が参加すると喜ぶんだ。私が機嫌悪そうにしていても、部屋へ閉じこもっていても声を掛けてきて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3156.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様のことを好きなのだと思います。そのような友人に恵まれたことをお喜びください」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4107.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
紅茶を口に運んだ後のルナ様の唇から、ほうっと息が漏れた。運んできたばかりだから、少し熱かったみたいだ。
[p]
[voice storage="data1/ボイス/v_lun4108.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただ……まだ、一人では不安も多い。朝日も一緒にいてほしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3157.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「不安？　ルナ様は皆様とお話しすることが怖いのですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4109.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んー……怖い、というかだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
ルナ様は眉を寄せて渋面を作った。こんな表情も見せてもらったのは最近だ。
[p]
[voice storage="data1/ボイス/v_lun4110.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自覚はあるが、私は口が悪いだろう。努力はするが、そうそう直るものでもない。誰かフォロー役が必要だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3158.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。そういうことでしたら、いつでも側に控えているようにいたします」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4111.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ありがとう。ほら、褒美だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
ルナ様がクッキーの一つを手に取って僕の口元へ運んできた。一瞬だけ戸惑ったけど、手で受けとらずに、口を開いてダイレクトに咥えこんだ。でもさすがに、そのまま齧るのは主人の前でどうかと思ったので、指を使って口の中へ押しこんだ。
[p]
[voice storage="data1/ボイス/v_lun4112.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「かわいい生き物にものを食べさせるのは楽しいな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3159.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「餌付けされている気分です」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4113.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「餌付けしてるんだ。もう一枚どうだ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
ルナ様の手で差しだされた食べ物を拒否するわけにもいかない。僕はもう一度パクついた。そしたら今度は自分で口の中へ押しこむ前に、ルナ様の人差し指が、つん、とクッキーのお尻を押した。その指の先が僕の唇に触れるまで押しこんでくる。彼女の指が触れたところで、それでもまだ引こうとしないから、歯を使わずに軽く指の先を挟んだ。それが嬉しかったのか、ルナ様の人差し指が唇の稜線を撫でていく。少しくすぐったい。
[p]
[voice storage="data11/ボイス/v_asa3160.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「じゃれたかったのですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4114.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだ。じゃれたかった。なんなら、そこへ座ろうかな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
ルナ様の目が僕の膝の上を見ている。その小さな身体をここへのせたら、後ろからしっかりと抱きしめたい。ルナ様にも甘えてほしい。だけどその前に。このまま流されてしまわないように唇をルナ様の指先から離した。その手を握って、追いかけて来られないようにする。
[p]
[voice storage="data1/ボイス/v_lun4115.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　どうした？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3161.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、この手の触れあいをしてしまうと、時間が足りなくなってしまうので……その前に私の話だけはしておきたいと」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4116.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああなんだ、朝日にはちゃんと話題があってここへ来たのか。それは邪魔をして悪かった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3162.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、これはこれで嬉しかったんです。私が話しはじめる前から、待ちきれないとばかりにルナ様が喋りはじめてくれたので」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa3163.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私との会話を、ルナ様がそれほど楽しみにしてくれているとは思いませんでした。そう思うと愛しくて、つい悪ふざけに興じてしまいました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4117.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「仕掛けたのは私だ。君が謝る必要はない。で、話とは？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
会話が照れくさかったのか、早くくっつく時間が欲しいのか、ルナ様は僕の話を急かした。
[p]
[voice storage="data11/ボイス/v_asa3164.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……ご実家のことです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4118.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「実家？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
怪訝そうな顔をされた。だけどすぐそれに気付いたのか、柔らかい表情を取りもどす。
[p]
[voice storage="data1/ボイス/v_lun4119.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が欲しいと両親のもとへ談判でもしに行くのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3165.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ち、違います。私たちは女性同士です、ルナ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4120.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「冗談だ。話の腰を折ってすまない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
謝ってはいるけど、話が深刻にならないよう、配慮してくれたのかもしれない。だとすれば、ただの冗談ではなく、必要な一言だったという気もする。それと、もしかしたら近いうちに冗談ではなくなるかもしれないので、覚悟しておいてください、ルナ様。
[p]
[voice storage="data11/ボイス/v_asa3166.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「今日のお茶会で、ご実家の話が出ましたが」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4121.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、そんな話題も出たな。気にしたつもりはないが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3167.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ですが、以前のことがあるので、私が気になりました。ルナ様は、本当にそれで良いのかと」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4122.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3168.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もし無理をしてご決断されたなら、その気持ちを分かち合えないものかと思いました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa3169.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「文化祭のときは、私が何も知らずにルナ様の支えになるのが遅くなりました。もしお嫌でなければ、なぜご実家に遠慮する気持ちを持っていらっしゃるのか、教えていただけないものかと……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4123.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の支えになりたいのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3170.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。知ることで力になれる場面があるのなら、聞いておきたいと思います」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4124.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「じゃあキス」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3171.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4125.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「キス。してくれるなら話してもいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3172.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ！？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
え、えええ。キスってあの、いつも建前上は認めないと言われてるのに？真面目な話をしてるときに酷い。そんなことを言われたら、どうしても頭の中が恋愛に傾いてしまう。
[p]
[voice storage="data11/ボイス/v_asa3173.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いぇあの、しし、したいとは思うのですが、今まで駄目だと言われてきたもので、あのっ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ああもう、自分が情けない。もっと真剣にルナ様の過去と向きあわないと。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa3174.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「で、では。ルナ様からお許しいただけるなら、この後の話を聞くためにも失礼いたします！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se001.ogg" channel="2"]
[voice storage="data1/ボイス/v_lun4126.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「冗談だ。不純な関係は求めないと、いつも言っているだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
顔に平手をぺちんと当てられた。ひとの気持ちをここまで盛りあげておいて、ずるい。
[p]
[voice storage="data1/ボイス/v_lun4127.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3175.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4128.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「少し語ってしまうかもしれないが、聞いてもらってもいいか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3176.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_lun4129.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「少し恥ずかしいことを口にするかもしれないが、それでもいいか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3177.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。お待ちしています」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4130.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「待つな。まあ、最後まで聞くというのならいいだろう。いま言った通り、こちらが恥ずかしいことを語る場面があるかもしれない。ここへ来い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
ルナ様はベッドの縁へ腰掛け、その隣をぽんぽんと叩いた。以前にも同じ場所で話した覚えがある。
[p]
[voice storage="data1/ボイス/v_lun4131.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「正面から恥ずかしいことを言わされるのは困る。隣同士がいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3178.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。かしこまりました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
そういう理由があったんだ。僕は彼女の望むままに、その隣へ腰を下ろした。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4132.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は実家に対して遠慮をしたと思ってはいなかったんだ。いや、結果的には遠慮をしたんだが、昔からそういうものだったから気付くのが少し遅れた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3179.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4133.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が何かをして家の中で話題になると、母親がいつも悲しむんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4134.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから子どもの頃はそういうものだと思っていた。私は母を悲しませないために、表舞台に立ってはいけないんだと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4135.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は表の世界には出ず、誰かの話題に出ることもなく生きていくものだと思っていた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
のっけから重い話だった。それも、僕が知っている彼女の過去にも触れる、聞いていて辛い部分だ。だけどそれなら、やはり彼女は無理をしている可能性がある。主人の支えになりたい僕は、この話を避けるわけにはいかなそうだった。
[p]
[voice storage="data11/ボイス/v_asa3180.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「誰からも話題にされずに育つなどと、どうしてそんな悲しいことを仰るのですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[stopbgm]
[voice storage="data1/ボイス/v_lun4136.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言ったろう、母親が悲しむんだ。私の名前を聞いたり、私の存在を思いだしたりするとな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
[voice storage="data1/ボイス/v_lun4137.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の母親は良家の出身で、何一つ不自由なく育ち、温厚で優しく、夫の言うことに従う典型的な大和撫子だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4138.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ瑞穂のような感じか。一時期は心労で入院したりもしたが、今は元気に本家の屋敷で過ごしているよ」あ、お元気でいらっしゃるんですね。亡くなったとか、そういう話じゃなくてよかった……。
[p]
[voice storage="data1/ボイス/v_lun4139.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただ瑞穂と違って、真面目で小さいころから決められたこと以外はしなかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4140.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「本当に親切で、世の中にいる変わった人間の存在は知ろうともしないひとだったらしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3181.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「何故お母様の性格をひとから伝え聞いたように話すのですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4141.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのままだ。ひとから聞いた話がほとんどなんだ、私が母と実際に会って話したことは数えるほどしかない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4142.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が生まれた直後、髪も肌も白い娘を見て、母は涙を流して私に謝ったらしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4143.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「生まれてすぐの私を、屋敷の中の隔離された部屋へ閉じこめたのは父だ。だがそう頼みこんだのは母だった……私が表に出れば、辛い思いをするからだと言ったようだ」
[p]
[voice storage="data11/ボイス/v_asa3182.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4144.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかったか？　そうなんだ。彼女は生まれてすぐの私を見て、そう思ったんだ。祝福でもなく喜びでもなく『かわいそう』だと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4145.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「生まれてまだ何もしていない内から、私が一番最初に向けられた感情は、母の憐れみだったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
すでに何度も同じこと考えて、諦めを何度も経験しているのか、ルナ様の表情はこの話に慣れきっていた。だけど話すこと自体には慣れていないのか、僕の顔を見ようとはしなかった。淡々と虚空を見つめている。
[p]
[voice storage="data1/ボイス/v_lun4146.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は何も憐みを向けられる理由がなかった。なのに母は、生まれてきた私をかわいそうだと言った」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[playbgm storage="data1/音楽/bgm32.ogg" time="2000"]
[voice storage="data1/ボイス/v_lun4147.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「当時の世話係だった丸目に聞いた話では……母は、私を嫌っても憎んでもなかったらしい。生まれるまでに愛を込めた分、純粋な気持ちで『人より運が悪く生まれてしまったもの』として悲しむんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3183.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
ふと昔の自分を思いだした。僕も望まれぬ子として生を受け、それを自覚していた頃もあった。
[p]
[cm]
[position layer=11 page=fore left=0 top=0]
[image layer=11 page=fore storage="data2/画像/bg/bg33a.png"]
だけど母は、産みおとした僕の一生を（恐らくは）望んでくれた。祝福をしてくれた。それが許されなかったルナ様は、何を光として歩いてきたんだろう。
[p]
[cm]
[cm]
[position layer=11 page=fore left=0 top=360]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_lun4148.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「初めて母に会ったのは二歳のときだった。父は嫌がったらしいが、そのときは丸目が何度も願いでて、会えば気持ちが変わるかもしれないと説得したみたいだ」
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4149.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのときの母は人とはあまり会わず、屋敷で療養していたらしい。私を産んでから心痛で内蔵が弱り、しばらくは動けなかったそうだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
それもルナ様が物心のつく歳になり、全てを知ったときには辛い事実だっただろう。慰めることも、自分を主張することも、謝ることもできずに、母親が自分のせいで体を痛めていたんだから。
[p]
[voice storage="data1/ボイス/v_lun4150.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は母というものをよく知らなかったし、初めて会ったときは『誰？』という気持ちが強かった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4151.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただその頃は、世話係以外の人間に会える機会すら滅多になかったからな。単純に嬉しかったんだと思う。気持ちまでは覚えてないが『はじめまして』と挨拶したのは記憶に残ってる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4152.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「母はそんな私に対して、最初から頭を床へ擦りつけ、泣きながら謝罪を繰りかえした」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4153.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は『ごめんなさい』の意味は知っていたけど、謝られる理由がわからなかったから、このひとは誰かと間違えて謝っているんだと思っていた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4154.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「でも、それはやはり私のことだったんだ。それ以来、私が自活できるようになるまで、母と再び会うことはなかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4155.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「家族の中では私の名前すら禁忌になっていたらしい、思いだすと母が泣いてしまうからだ。私は母の記憶の中にいてはならない人間になったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4156.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いっそ罵倒された方が楽だったのかもしれないな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
それまで冷静に話していたルナ様の手に、初めて僅かな力が加わった。叶うことのない過去の希望を口にしたせいで、握った拳が小さく歪む。だけどすぐにそれが詮なきことと気付いて、彼女は淡々とした口調を取りもどした。
[p]
[voice storage="data1/ボイス/v_lun4157.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「感謝することもできないなら、生まれてきたことを謝ってしまえば楽だったかもしれない。だけど彼女はそれすら許してくれなかったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3184.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんな、いけません。生まれきたことを謝るなんて。ルナ様がここにいることを否定して欲しくありません」
[p]
[voice storage="data1/ボイス/v_lun4158.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ありがとう。でもどのみちそれは無理だったんだ。私は部屋に閉じこめられていて、自分から会いに行くことはできなかったからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4159.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それに母の子どもは私だけじゃない。兄も姉もいる。私のせいで、これ以上彼女を苦しめて独り占めして、病の床へつかせておくわけにはいかなかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
この言葉のニュアンスから察するに、ルナ様の兄や姉も味方ではなさそうだ。
[p]
[voice storage="data1/ボイス/v_lun4160.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いつか私は自分が表に出たいとは思わなくなった。私を見れば母が苦しむ。私の名前を聞けば母が悲しむ。それならずっと部屋の中にいればいいと思ってたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4161.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いっそのこと無知でいれば良かったのかもしれないが、それまでに丸目に与えられた本を読んでいたせいで、知識だけはあるのが辛かった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4162.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「世間には学校というものがあっても、私は父親の金の力で単位を買い、本を読むか絵を描くかの毎日だ。知識だけは増えていくが、それを生かせる場は永久に来ないと思わされる絶望感」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
どこかで聞いた話だった。決定的に違う点はあるけど、閉じこめられていたことも、外の世界に淡い期待を抱いたことも。だけど家族という味方が一人でもいたことが僕とルナ様の大きな違いだ。喋りつづけて少し喉が渇いたみたいだ。ルナ様は冷めた紅茶を飲みほし、その苦味を味わうように口を歪める。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
その話の継ぎ目に僕は自分の話を挟んだ。
[p]
[voice storage="data11/ボイス/v_asa3185.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4163.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3186.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は幼い頃、母と二人きりで狭い部屋の中へ閉じこめられて暮らしていました。その母はもういないのですが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa3187.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「とても不自由で、ルナ様とは違い、あまりものも与えられませんでした。そのせいか、母を恨んだこともありました。その言葉を口にしたせいで、私を産んでしまったことを謝られた日もありました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4164.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「事実なのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3188.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。いずれ、きっと、お話すると思います。ルナ様から許可をいただいたときに」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
だけどまだ僕の秘密を明かすことは許されてない。今は説明できる範囲の過去の話をしよう。
[p]
[voice storage="data11/ボイス/v_asa3189.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私の母もいつも謝ってばかりで、それでも私は産んでくれてありがとうと感謝することができました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa3190.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「自分でそう思っている内に、母は私が側にいたことを喜んでくれていたのではないかと思うようになりました。もちろん確かめたわけではないのですが」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
できればルナ様のお母様もそうあって欲しい。だけど気休めは言えない。
[p]
[voice storage="data11/ボイス/v_asa3191.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私の持論ですが、好きになった相手は、同じだけ自分のことを好きになってくれるのだと思います。恋愛だったり、期待だったり、余計なものを求めない限りは、ですが」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4165.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は難しいことを言うな。相手に何も求めない愛情なんてあるのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3192.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そう思いこんでいれば、相手から好きになってもらえなくても、自分の愛に余計な気持ちがあるからだと、他人のせいにしなくて済むのかなと思うんです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4166.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そこまでいくと宗教だな。でも、うん。君は君の母親から愛されているよ。確かめようがないんだから、それは事実だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4167.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それなら私も、いつかは母から愛してもらえそうだな……少なくともそう思いこむことはできる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
チープな信仰ではあるけど、ルナ様の表情が苦しそうではなくなった。だからきっと僕の哲学は、抱えていてよかったんだと思います。産んでくれてありがとう、お母さん。
[p]
[voice storage="data11/ボイス/v_asa3193.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それで……ルナ様が閉じこもり、その後はどうなったのですか？　ずっと部屋にいたら、いまここにはいませんよね？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4168.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。私は部屋から出ないよう決めた……んだが、ユーシェと瑞穂に出会って、表の世界の楽しさを知ってしまった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4169.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それでも数年は大人しく閉じこめられていたんだが、君も知っての通り……丸目がいなくなったことで人間不信になった時期があったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4170.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのときに、母が悲しむのは私をまだ愛してくれているからだと思うようになった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4171.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それならいっそ、大きな失敗をして嫌われれば私のことを単に忌むようになるだろう。万が一成功すれば、母は私を認めてくれるんじゃないか、と考えた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4172.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そこで新しく世話係になった八千代に頼み、父から与えられる養育費の一部を小遣いとして貯金してもらうことにした。それを一年半貯めて、株に手を出したんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4173.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いっそのこと多額の損失を出してしまえば、家からも追いだされ、すべてが吹っきれるような気がしていた。いま思えば厭世観みたいなものだったな。反省している」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4174.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかしそれが大当たりしてしまい、結果大きな軍資金が手に入った。そのあとは君も知ってる通り。ソーシャルアプリに手を出して、それも大成功し、安定した投資と企業経営に切りかえた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4175.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「部下に恵まれたこともあって、この通りの生活だ。いや運が良かった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3194.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お父様やお母様から、お誉めの言葉はあったのですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4176.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まったく。父は自分の代で経営を悪化させたこともあり、忌み子扱いしていた娘に総資産で上をいかれ、余計に私を厭うようになったよ。プライドの高い父だからな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4177.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「母は相変わらず、私の話題が出るたびに、産んだことを謝りながら大泣きするそうだ。プレゼントなども贈ってみたが、完全に逆効果だったようだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_lun4178.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「やがて桜小路家全体が私を頼らざるを得なくなり、それでも父は頭を下げることができず、命令することもできず、最終的に母が泣きながら私に融資の依頼をしてきた」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg30h.png"]
[voice storage="data1/ボイス/v_lun4179.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうなったとき、プライドに苦しむ父と、未だに私への罪悪感に悲しむ母に、いい加減疲れてしまった。私は彼らと離れて生きることに決めたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_lun4180.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「彼らの損失を埋めるだけの額で桜屋敷を購入し、私は実家と縁を切った。そうすれば母が私を娘として扱うこともないだろうと割り切り、自分の好きな世界で表舞台を目指すことにした」
[p]
[image layer=11 page=fore storage="data2/画像/bg/bg01m.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4181.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もう彼らに遠慮するつもりはない。だから本当に、私は無理なんてしてないんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3195.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですがルナ様は、情が深いお方です。本心ではお母様のことを考えてしまい、心を痛めていないかが心配です」
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_lun4182.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、君の言うとおりだ。割りきったつもりになっても、案外脆いものだな。クワルツ賞のときは『私の名前が雑誌に載れば今は体調を持ちなおした母が寝込む』と父に言われ、情けなくも私は屈した」
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3196.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「屈したという類のものではありません。ルナ様はお優しいだけです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4183.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それでも折れたことに変わりはないだろう？　やはり私は彼らと自分を切りはなせないのかと、それなりに落ちこんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3197.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……そのときに悩みを聞いてさしあげられず、申し訳ありません。お一人で辛かったでしょう」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4184.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや？　そのときは八千代に話したから、一人で抱えこんだりはしなかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4185.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「わっ！？　な、なんだ朝日、怖い顔して。怒ってるのか？」
[p]
[stopbgm]
[voice storage="data11/ボイス/v_asa3198.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「怒ってません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
何故か僕は八千代さんにだけは嫉妬心が強かった。こういう感情はよろしくありません、ってわかってるのになあ。
[p]
[voice storage="data1/ボイス/v_lun4186.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だけど今回は本当に大丈夫だ……今回とクワルツ賞では、決定的に違う部分があるだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[stopbgm]
[voice storage="data11/ボイス/v_asa3199.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「決定的に、ですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[position layer=2 page=fore left=240 top=0]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_00.png"]
[position layer=3 page=fore left=1040 top=0]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun4187.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだ。クワルツ賞は私個人の作品だが、今回はグループでの出展だ。湊やユーシェ、瑞穂の名前も懸かってる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4188.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私一人で作ったものじゃないんだ。そう考えたら、私個人の事情は気にならなくなった。私の家族が悲しむからと言って、大切な友人たちの手間と時間を無駄にさせるつもりは、ない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[cm]
[cm]
[layopt layer=11 page=fore visible=false]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_lun4189.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「今度こそ私は、彼女たちと共に前へ進むんだ。いつまでも過去に拘る家族に囚われたくない。彼らには自力で立ちなおってもらうしかない」たとえ頭ではわかっていても、情に囚われる苦しさはあるはずだ。それでもしっかりと前だけを見据えている。これなら本当に大丈夫だ。目がはっきりと前を見てる。その声にも力強さがある。
[p]
[voice storage="data11/ボイス/v_asa3200.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、ご立派です」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
自信に溢れた僕の主人を見て、これほど頼もしいと思ったことはなかった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
それと同時に、彼女の過去の切なさに、愛しさも大きく膨れあがっていく。そんな熱のこもった視線に気付いたのか、ルナ様は斜め下からちらりと僕を見上げた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4190.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それと、もうひとつ今回の賞を譲れない理由がある」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3201.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？　なんでしょう」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4191.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は鈍いな。私がいま大切にしているものと言えば、友情だけじゃないだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3202.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「と、言いますと？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4192.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君の未来だ。あの作品が認められれば、君の実力の証になるだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3203.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい。そうですね、とても嬉しく思います。一度は諦めかけた世界へ残ることができますから」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4193.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もっと喜んでいい。最優秀賞を得て才能が認められれば、永久に私の側にいればいいんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3204.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、永久に……えっ？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
驚いた瞬間に手を握られた。その肌が熱い。
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[voice storage="data1/ボイス/v_lun4194.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が将来、共に歩いていきたい一番の相手は朝日だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4195.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「一生努力し続けて、私のパートナーでいて欲しい。服飾の世界だけの話じゃない。心も体も君の全てが欲しい」全身がぶわりと総毛立った。寒いんじゃない、むしろその逆だ。顔のすぐ下で、紅い瞳が揺らめきながら僕を見上げてる。吸いこまれそうなほど美しい紅だ。
[p]
[voice storage="data1/ボイス/v_lun4196.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私じゃ届かない。今すぐキスをしろ。命令だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3205.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……ですが、まだ目を閉じておりません。このままでは、その瞬間を私がはっきりと見てしまいます」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4197.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は本当に鈍いな。それでいいと言ってるんだ。君が女性だろうと構わない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
突然、僕の両袖をがわっしと掴まれた。続いて、皺が寄るほどの力で握られる。これでもかと言わんばかりに強く！
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[stopbgm]
その静かだった紅が、情熱の炎を灯して燃えあがった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4198.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「不純な関係を求めたいんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3206.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様っ……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[voice storage="data11/ボイス/v_asa3207.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様っ！」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[voice storage="data1/ボイス/v_lun4199.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んっ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
止まらなかった。乱暴な強さで彼女の唇を奪う。情熱的なキスをした。強く唇を押しつけ、どちらからともなく舌を絡める。唾液を奪い、飲みこみ、相手に飲ませて、それでもまだ求めあう。
[p]
[layopt layer=1 page=fore visible=false]
その強い愛撫は、お互いの呼吸が苦しくなるまで続いた。やがて一筋の唾液に繋がりを残して、僕とルナ様は荒い呼吸を吐きながら唇を離した。
[p]
[voice storage="data1/ボイス/v_lun4200.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はあっ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_16.png"]
[voice storage="data1/ボイス/v_lun4201.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はぁ、はっ……ごくっ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_18.png"]
混ざりあった唾液を飲みこむその顔は、とても誇りの高い僕の主人とは思えない。銀の淑女が淫らに蕩けた目で僕を見上げている。
[p]
[voice storage="data1/ボイス/v_lun4202.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日……」
[p]
[voice storage="data11/ボイス/v_asa3208.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4203.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「確認しておきたい。君は私と恋人関係でいたいか？　それとも主従関係を続けたいか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_11.png"]
[voice storage="data11/ボイス/v_asa3209.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4204.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が望むのなら、私は対外的に自分の恋人だと宣言してもいい。もちろん黙っていても構わないが、その選択権は君に委ねる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_10.png"]
[voice storage="data1/ボイス/v_lun4205.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私を好きにしたければ恋人を選べ。好きにされたければ主従関係のままでいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_11.png"]
[voice storage="data11/ボイス/v_asa3210.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se811.ogg" channel="1"]
えええええええええええ。どどっ、どうしよう。なんだか大変な選択権を与えられた。これは僕の人生において割と重要な分岐点という気もする。いやっ、でも……ここまで好きになってる以上、彼女を拒否するつもりはないし、でもだからと言ってルナ様を好きにするのって……。
[p]
[voice storage="data11/ボイス/v_asa3211.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの。それは恋人関係を選んだ場合、普段の生活もそのようにしなければならないのですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun4206.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が明かしていいというならそれでも構わない。が、隠しておきたいなら、普段は主従関係を続けることになるな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_11.png"]
[voice storage="data1/ボイス/v_lun4207.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ？　私を好きにしたいのか？　ちなみに私は朝日を好きにしてみたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_10.png"]
はっ……ルナ様の手が脇のファスナーに！
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_2_10.png"]
あ、ああうう、僕だって、今はルナ様と結ばれたい。だけどまだ秘密を明かすことは許されてないし、この流れのまま大切な告白を終えてしまうのも……うう、うーっ！
[p]
[playse storage="data5/効果音/se134a.ogg" channel="1" loop="true"]
[voice storage="data1/ボイス/v_lun4208.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日が嫌じゃなければ……いいか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_14.png"]
[voice storage="data11/ボイス/v_asa3212.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……！」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
とうとう小さな細い指が服の中へ割りこんできた。脇をつつかれた瞬間、自分でも意識せずに甘い声が漏れ、甘いくすぐったさに体が震える。ま、まだ駄目ですルナ様ーっ！　ああでも、ここで拒否するなんて空気的にありえないし……こうなったら、ここぞというときに使おうと思っていた最後の手段を使うしかない。ごめんなさいルナ様！　いつか必ず体は許します！
[p]
[voice storage="data11/ボイス/v_asa3213.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ル、ルナ様っ！」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun4209.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_10.png"]
[voice storage="data11/ボイス/v_asa3214.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「きょ、今日はあの日なのでっ！」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se812.ogg" channel="2"]
「どの日？」と我ながらツッコミたくなる言い訳だった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_17.png"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[voice storage="data1/ボイス/v_lun4210.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふっ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_10.png"]
[voice storage="data11/ボイス/v_asa3215.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ル、ルナ様？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_lun4211.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふふっ、ふっ……あははっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_19.png"]
[voice storage="data1/ボイス/v_lun4212.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あははははは！　あーっはははははは！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_14.png"]
爆笑された。僕の両袖を握りながら、大きな口を開けて笑っている。ごめんなさい……こんな形で。だけど本当に、まだ駄目なんです。申し訳ありません。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_5_0_10.png"]
それはそれとして、ルナ様のこれだけ屈託ない笑顔は久しぶりだ。心を許してくれてるんだなと実感した。
[p]
[voice storage="data1/ボイス/v_lun4213.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あははは……そうか、今日はそうだったのか。それなら仕方ないな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3216.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの、申し訳ありませんでした」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa3217.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですが、ショーのあとに全てを告白したいと思います。ルナ様にも、その日までに私の秘密を聞く覚悟を決めると仰っていただけましたし……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4214.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのつもりだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data11/ボイス/v_asa3218.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様が覚悟を決めるまでに先ほどの選択肢の回答も用意しておきます。ですから、その」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4215.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_07.png"]
僕は男でありながら、こんな言葉を口にしなくちゃいけないんだ。その羞恥に耐えかねたけど、今は言わなくちゃいけない場面だった。
[p]
[voice storage="data11/ボイス/v_asa3219.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ショーの日の夜に、全てを捧げたいと思います」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
言っちゃった……。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
もう。二階から飛びおりたいです。本当に。とてもルナ様の顔が見られないでいたら、彼女はぽんぽんと腕を叩くことで慰めてくれた。
[p]
[voice storage="data1/ボイス/v_lun4216.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「誰にでもあることだ。朝日の、どこか抜けてるようで、でも家事は完璧で、それでもやっぱりどこか抜けてるところに愛嬌を覚える」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_04.png"]
[voice storage="data1/ボイス/v_lun4217.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから今日はここまででいい。理由も君らしくていいじゃないか。愛情が膨らんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data11/ボイス/v_asa3220.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お恥ずかしい限りです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4218.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「恥ずかしがる君がかわいい、と言ってるんだ。せっかく結ばれるなら、やはり最優秀賞に選ばれた夜がいいな。うん、ますますショーに向けて燃えてきた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_00.png"]
[voice storage="data11/ボイス/v_asa3221.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの。こちらは緊張してきました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4219.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私も適度に緊張してる。でもそれ以上に楽しみだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_04.png"]
[voice storage="data11/ボイス/v_asa3222.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。私もルナ様が栄光の舞台に立つ瞬間を、一番側で見ていたいです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4220.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はは、朝日にしては珍しく贅沢な希望だな。でも許す。そのためにショーまでは全力を尽くそう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3223.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4221.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さて、それでは……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_02.png"]
ルナ様はちらと時計に視線を向けた。話も長くなった。もうそろそろいい時間だ。それに限界まで熱くなったこの空気を壊したのに、いつまでも僕がここにいるのはマナー違反という気がする。
[p]
[voice storage="data11/ボイス/v_asa3224.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「明日の朝に響かないよう、失礼した方が良いでしょうか」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4222.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだな。一緒に寝たいところだが、私が我慢できずに襲ってしまっても困るだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_0_00.png"]
[voice storage="data11/ボイス/v_asa3225.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ル、ルナ様は、そのような真似はされないと信じています」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4223.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうだろうな？　オオカミだって雄ばかりじゃない。雌の個体も狩りはする。さ、食べられない内に部屋へ戻れ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_5_2_00.png"]
[voice storage="data11/ボイス/v_asa3226.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。おやすみなさいませ、お優しいルナ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg06c.png"]
[playse storage="data5/効果音/se235.ogg" channel="1"]
熱気の高まった部屋の中とは違い、廊下は十一月の適度な寒さに保たれていた。少し震えるほどだけど、火照った体を冷ますには丁度いい。僕は何をするわけでもなく、暫くその場に立っていた。はあ……ルナ様は堂々としてるなあ。まるで立場が逆だよ……。一瞬、ルナ様になら抱かれたいと思ってしまった。彼女の方が体も小さく、力も弱いのに不思議だ。今日はいい夢が見られそうだ……。
[p]
[stopse channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07d.png"]
だけど一度昂った胸の火照りは中々冷めず、ベッドに入っても眠気は中々訪れなかった。
[p]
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
[jump storage="scenario/本編/L11_02A.ks" target="*MAIN"]
