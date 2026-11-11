; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"午前のお茶会焼き芋編\"|\"１１月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L11_01B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="bg/月切り替わり画面_11月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg01k.png"]
[playbgm storage="data1/音楽/bgm10.ogg"]
[voice storage="data11/ボイス/v_asa3126.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「う。寒っ」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[layopt layer=7 page=fore visible=false]
[playse storage="data5/効果音/se745.ogg" channel="1"]
[voice storage="data1/ボイス/v_y123014.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「ね、寒くなったねえこの頃。まだ十一月になったばっかりなのに、ねえ？　秋ってどこいった？」
[p]
[voice storage="data1/ボイス/v_y133009.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「枯葉集めて落ち葉焚きでもやる？　お芋焼いて、お嬢様方に配って……あーでも、皆様は焼き芋なんて食べないか」焼き芋なら湊が好きそう（偏見）。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa3127.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちなみに焚き火で焼き芋をする場合、どのような方法で焼くんですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_y123015.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「え、やったことないの？　朝日って料理上手いのに、どこかしら抜けてるよね」
[p]
[voice storage="data1/ボイス/v_y133010.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「ほらこの子、海外育ちだから。マンチェスターだっけ？　イギリスには焼き芋ないの？」
[p]
[voice storage="data11/ボイス/v_asa3128.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの国は食文化が未熟なので、焼き芋なんて洒落た料理はないです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_y123016.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「洒落てるか？　そもそも焼き芋って料理？」
[p]
[voice storage="data1/ボイス/v_y133011.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「ああ、なんだか話してたら食べたくなってきた。作っちゃおうか焼き芋」
[p]
[voice storage="data11/ボイス/v_asa3129.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「じゃあお嬢様方にお菓子を作る名目で、台所から二、三個多めに持ってきちゃいましょうか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_y123017.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「えー、でも八千代さんの管理厳しいよ？　お嬢様方が食べてないのを知ったらすぐに見つかるよ？」
[p]
[voice storage="data11/ボイス/v_asa3130.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、それは大丈夫です。あとで本当にスイートポテトを作ればいいんです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_y123018.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「いや私も焼き芋よりそっちがいいよ。作ってよスイートポテト」
[p]
[voice storage="data11/ボイス/v_asa3131.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それだともう、最初の趣旨からは全然遠ざかっちゃいますね。元々、暖まるために焚き火をして、その流れで焼き芋を作ろうって流れでしたよね？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_y123019.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「だったら最初から暖かい屋敷の中で、焼き芋よりおいしい朝日のスイートポテトを食べた方がよくない？」
[p]
[voice storage="data1/ボイス/v_y133012.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「そっちのがいいけども、私たちはホラ、落ち葉集め兼掃除中」
[p]
[voice storage="data11/ボイス/v_asa3132.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それどころか手を止めてお喋り中」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_y123020.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「え、だったらもう休憩にして焼き芋食べた方がよくない？」
[p]
[voice storage="data1/ボイス/v_y133013.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「でも焼き芋食べるには焚き火が必要。そのためには落ち葉が必要。てことは掃除が必要」
[p]
[voice storage="data11/ボイス/v_asa3133.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「じゃあ休憩して焼き芋食べるために働きますか」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
あははと笑って、僕たちは持ち場へ戻った。でも別れたはずの鍋島さんと百武さんは、すぐに僕の元へ集まってきた。
[p]
[voice storage="data11/ボイス/v_asa3134.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あれ？　一点に集中して落ち葉を集める作戦ですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_y123021.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「や。ていうか今さらなんだけど、朝日は何でここにいるの？　まだお嬢様の衣装製作終わってないんでしょ？　なんだっけ二着目？」
[p]
[voice storage="data11/ボイス/v_asa3135.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。さっきまでアトリエで縫ってたんですけど、朝からこもりきりだったので疲れちゃって。体を動かそうと思ったんですけど、せっかくならお手伝いをしようと思ったんです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data11/ボイス/v_asa3136.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、皆様の仕事を息抜き代わりにしているわけではないのですが」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_y123022.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「真面目だなあ、この子。たまには仕事も本職も関係ない時間の使い方覚えなよ？　朝日かわいいし、恋愛だってその気になればできるでしょ？」
[p]
[voice storage="data1/ボイス/v_y133014.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「この仕事してると新しい出会いが少ないからね。一回の出会いを大切にした方がいいよ。てか彼氏作ったらこっちにも紹介してえ。合コンしよう合コン」
[p]
[voice storage="data1/ボイス/v_y123023.ogg"]
[cm]
[font color="#99ccff"]メイドＡ[/font][r]「朝日ならいける！　かっねもち！　かっねもち！」
[p]
[voice storage="data1/ボイス/v_y133015.ogg"]
[cm]
[font color="#99ccff"]メイドＢ[/font][r]「社長夫人！　社長夫人！」合コンするとしたら、僕は社長を連れてくる側かあ。紹介できるような男の友人……いないなあ。自分の兄くらいしか思いうかばない。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data1/ボイス/v_yat3169.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さん」
[p]
[voice storage="data11/ボイス/v_asa3137.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、八千代さん……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
二人の先輩は光の速さで持ち場へ戻った。八千代さんが見逃すはずはないから、後で軽く怒られちゃうかな。
[p]
[playse storage="data5/効果音/se112.ogg" channel="1"]
[playse storage="data5/効果音/se111.ogg" channel="2"]
[voice storage="data1/ボイス/v_yat3170.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「お嬢様が探していましたけど、今日の制作はお休みですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa3138.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、休憩していただけです」
[p]
[voice storage="data1/ボイス/v_yat3171.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「休憩で掃除……たまには家事や服飾とは別の息抜きを覚えた方が良いと思います」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[stopse channel="1"]
[stopse channel="2"]
鍋島さんや百武さんにも同じことを言われた……人生の先輩方にこれだけ何度も言われるなら、趣味でも見つけた方がいいのかも。
[p]
[voice storage="data11/ボイス/v_asa3139.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、それでルナ様はどちらに？　アトリエですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_yat3172.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ああ、部屋から出てきたところでした。自分の足で小倉さんを探すと言っていたから、アトリエには戻ってないと思います」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa3140.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですか。わかりました、私も屋敷内を回ってみます。ありがとうございました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[layopt layer=1 page=fore visible=false]
ルナ様の用件はなんだろう？　心当たりは沢山あるけど、デザイン関連のことかな？
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
とりあえずどこから探そう？　目的が僕なら、部屋へ向かってる可能性がある。どうせあそこは行き止まりだし行ってみよう。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg31a.png"]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[position layer=3 page=fore left=$c_right top=0]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
そう思って途中の食堂まで差しかかった……ら、別のお嬢様二人を見つけた。
[p]
[voice storage="data1/ボイス/v_miz3262.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ。朝日、ちょうどいいところに。お茶菓子はどこにあるのかと思って」
[p]
[voice storage="data1/ボイス/v_min3306.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、や、別に桜小路家の台所を漁ってたわけじゃないよ？　七愛とか北斗さんに頼もうと思ったんだけど、たまには自分たちで台所まで行って、食べたいもの探してみようかって話になって」
[p]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_03.png"]
[voice storage="data11/ボイス/v_asa3141.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、そうでしたか。お二人でしたら何なりと。冷蔵庫は説明するまでもなくこちらで、他のお菓子はこの棚です」
[p]
[voice storage="data1/ボイス/v_miz3263.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありがとう。それじゃあこの中から選ばせてもらおうかな……というより、朝日も一緒にどう？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_04.png"]
[voice storage="data11/ボイス/v_asa3142.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？　一緒に、ですか？」
[p]
[position layer=13 page=fore left=1600 top=0]
[image layer=13 page=fore storage="data2/画像/cutin/cut017.png"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[layopt layer=13 page=fore visible=false]
[voice storage="data1/ボイス/v_miz3264.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう。私たち、庭でお茶会をしてたから。最近はそういう機会もあまりなかったし、たまには朝日とも話したい」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
[layopt layer=13 page=fore visible=false]
[voice storage="data1/ボイス/v_min3307.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ユーシェも一緒だよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data11/ボイス/v_asa3143.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、せっかくのお誘いなので、ご一緒したいのですが、私のことをルナ様が探しているみたいなんです」
[p]
[layopt layer=13 page=fore visible=false]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3308.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあルナも誘おう！　他のメイドさんに頼んで、見つけたら庭へ来てもらうようにしよう！」
[p]
[layopt layer=13 page=fore visible=false]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
湊らしい回答だ。確かにそれなら問題なさそうだ。ルナ様が、まず参加しないだろうという一点を除いて。今日は肌寒くはあるけど天気は良好。日差しは強い。
[p]
[voice storage="data11/ボイス/v_asa3144.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……やはり、ルナ様を探してからにします。その後でお邪魔いたします」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_min3309.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そ？　朝日がそういうなら、私たちは全然」
[p]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data1/ボイス/v_miz3265.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「遊びにきてくれるだけで嬉しい。それじゃルナを見つけたら……あ」
[p]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_04.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_07.png"]
[voice storage="data1/ボイス/v_lun4048.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
びっくり。噂をすればなんとやら、ルナ様本人がやってきた。
[p]
[position layer=2 page=fore left=240 top=0]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_2_00.png"]
[position layer=3 page=fore left=1040 top=0]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
現れたのは、やはり僕の部屋のある方角からだ。玄関での選択は間違ってなかった。
[p]
[voice storage="data1/ボイス/v_lun4049.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、ここにいたのか。探してたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[voice storage="data1/ボイス/v_miz3266.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私たちもルナのことを探してたところ」
[p]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_04.png"]
[voice storage="data1/ボイス/v_lun4050.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私たちも……ん？　瑞穂と湊が？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_07.png"]
[voice storage="data1/ボイス/v_miz3267.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん、朝日も含めて三人とも。屋敷の庭でお茶会をしていて、ルナにも声を掛けたいと話していたから」
[p]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
[voice storage="data1/ボイス/v_lun4051.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お茶会？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
ルナ様は窓の方へ視線をやった。そう。彼女には本人の意思とは別に健康上の事情がある。過去に同じシチュエーションで誘ったときも、別段、残念でもなさそうに断っていた。本当に興味がないだけなのかは微妙なラインだからわからない。だけど最近は、少しだけルナ様のことがわかったつもりになっている僕の予想だと、彼女も誘われたらやっぱり嬉しいんだと思う。ただ、途中で部屋へ戻ることになったら、周りにも迷惑が掛かり、自分自身も悔しい思いをすることになる。その傷口を極力小さくするように心掛けて……今では、誘われた時点で断れば、限りなくダメージを０に近付けるように自分を仕立てあげたんじゃないだろうか。そんなルナ様は、いつの間にか窓から視線を外して、僕の顔を見ていた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[voice storage="data1/ボイス/v_lun4052.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか、みんないるのか」あれ？　即答で断らない？
[p]
[voice storage="data1/ボイス/v_lun4053.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「日差しも和らいできたようだ。今日は参加させてもらおう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
えっ！と、心の中で声をあげたけど、ルナ様が僕をまっすぐ見ているから、驚いた表情をするのだけはなんとか抑えた。
[p]
[voice storage="data1/ボイス/v_miz3268.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「本当？　ルナも来てくれる？　楽しくなりそう」
[p]
[position layer=3 page=fore left=$right top=0]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[cm]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data1/ボイス/v_min3310.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お、おおおおおー！　じゃあ私、日差し避けにテント張るよ！　ほらこの屋敷のすぐ近くに小学校あったよね？　借りてくる！」
[p]
[voice storage="data1/ボイス/v_lun4054.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は運動会の放送委員か」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_03.png"]
[voice storage="data1/ボイス/v_miz3269.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「パラソルもあるから大丈夫だと思う。心配なら日焼け止めいっぱい塗ってあげる。はい、背中を出してうつ伏せになって？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_04.png"]
[voice storage="data1/ボイス/v_lun4055.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「夏のビーチか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[cm]
[image layer=2 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"]
[voice storage="data1/ボイス/v_min3311.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「瑞穂の手で塗るの？　それともこう漫画みたいに、むむむ胸を押しつけて！？　うはー！　それはエッチだ！　他人がされてるのを横で見てみたい！」
[p]
[voice storage="data1/ボイス/v_lun4056.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「夏のギャルゲーか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_06.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
いちいちツッコミを入れつつ、ルナ様は一度部屋へ向かった。日傘を持ってくるらしい。何が嬉しかったって、食堂から出る際に、僕を見てくすりと笑ってくれた。さすがにここまで考えると自惚れが過ぎるかもしれないけど「君と一緒なら楽しめそうだ」と言ってくれてる気がした。以前なら、それでも来てくれなかったかもしれない。僕との諸々、制作を手伝ってくれたお嬢様方への感謝、日差しや気温、色々な条件があるだろうけど、結局のところ「行きたくなったから」が一番の理由だと思う。ルナ様は丸くなった。いつかは他人に毒突くことなんてしなくなるんじゃないかと思う。
[p]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg02f.png"]
[position layer=1 page=fore left=140 top=740]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[position layer=2 page=fore left=1140 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_07.png"]
[position layer=3 page=fore left=815 top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[position layer=4 page=fore left=465 top=0]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
ルナ様がやってきたことには、ユルシュール様も驚いていた。
[p]
[playbgm storage="data1/音楽/bgm13.ogg"]
でもすぐに察してくれたのか、優雅な微笑みをたたえて「ようこそ」とこの屋敷の主に声を掛けた。ルナ様は軒下に設置したパラソルの下で、太陽光を厳重に避けながら微笑みを返していた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[voice storage="data1/ボイス/v_miz3270.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「少し曇ってるくらいでちょうど良かったのに。今日は天気が良すぎて、もう」
[p]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_03.png"]
[voice storage="data1/ボイス/v_min3312.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「夏以外で太陽に文句言うひと初めて見た」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_03.png"]
[voice storage="data1/ボイス/v_lun4057.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いいぞ。私も太陽なんか嫌いだ。もっと貶してやれ。朝日も夕日も白夜も朝日もみんな大嫌いだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_09.png"]
[voice storage="data11/ボイス/v_asa3145.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いま『朝日』が二回ありませんでした？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4058.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が君のことを嫌いだなんて言うわけがないだろう？　それとも私が信じられないとでも言うのか？　主人を疑う朝日なんて私の知っている朝日じゃない。素直じゃない朝日なんて偽日だ。大嫌いだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3146.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わかりました。嫌われたくないので信じます。ルナ様は私を嫌いだなんて言いません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4059.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「大変に気分がいい。素直な朝日は好きだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_04.png"]
[voice storage="data1/ボイス/v_miz3271.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私も大好き。でもね、最近は思うんだ。朝日を京都へ連れて帰りたいのは山々だけど、ルナとの友情も大切にしなくちゃいけないって」
[p]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_2_04.png"]
[voice storage="data1/ボイス/v_lun4060.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「瑞穂……一応その、伝えておくが、我が国において同性は結婚できないんだ。女性同士だと不毛なだけだ。もし多少なりとも本気の要素が混じっているなら、健全な恋愛を求めたほうが良いと言っておく」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_03.png"]
ごめんなさいルナ様、説得力がまるでありません。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[image layer=4 page=fore storage="data9/立ち絵/花之宮瑞穂/miz_s_2_0_14.png"]
むしろ最近は、このまま女で居続けなければ、付きあってはもらえないんじゃないかと不安になっているほどです。昔、ルナ様が男性と付きあうとしたらどんなひとを選ぶのか、まるで想像ができませんでした。でもこんなひとであってください。
[p]
[voice storage="data1/ボイス/v_ufj3329.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日、鏡をじっと見つめてどうしたんですの？　サーシャの悪い癖が伝染りましたの？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
[voice storage="data1/ボイス/v_sbj3029.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「自分に見惚れるのは、悪いことじゃあ――ないぜ！？」
[p]
[layopt layer=5 page=fore visible=false]
[playse storage="data5/効果音/se132.ogg" channel="1"]
[voice storage="data1/ボイス/v_min3313.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあ私も鏡を見る。ちくしょー、私ももっと釣り目がちで顔ちっちゃくて、背が低ければなあ……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"]
[voice storage="data1/ボイス/v_ufj3330.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「オホホホ、それではルナのようになってしまいますわよ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_09.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_05.png"]
[voice storage="data1/ボイス/v_min3314.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、だからルナになりたいなってね！」
[p]
[voice storage="data1/ボイス/v_ufj3331.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、そうなんですの？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
ごめんね湊。僕の好みに近付こうという努力は嬉しいけど、ルナ様を好きになった理由は外見だけじゃないから。
[p]
[voice storage="data1/ボイス/v_ufj3332.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どうせなら私のようになりたいと思えばいいのですわ。よくご覧あそばせ、真似をしようにもルナと湊では決定的に体型が違いますわ。身長は縮められないし、胸の大きさは変えられるものではないでしょう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj3333.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナになりたいと思うくらいなら、体型が近くより美しい私の真似をすれば良いのですわ！　髪の美しさを保つ秘密と、肌の美しさを保つ秘密、どちらでもお答えしますわよ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[voice storage="data1/ボイス/v_lun4061.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そういえばユーシェは、十二月のショーに出す予定の私の衣装が大好きだったな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_ufj3334.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「してませんわ、そんな話。私の美しさとは何かを話しあっていたのですわ。都合の悪い話だからと言って、自分のしたい話だけをするのはやめていただきたいですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_05.png"]
[cm]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data1/ボイス/v_min3315.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「呑んだくれて帰ってきた日の私のお父さんみたいだね！」
[p]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_08.png"]
[voice storage="data1/ボイス/v_min3316.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちなみに呑んだくれた日のお母さんはお父さんよりひとの話を聞かないけどね！　私も将来そうなる予定だよ！」
[p]
[voice storage="data1/ボイス/v_lun4062.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「女性がはっきりとものを言うのはいいことじゃないか。私は亭主関白や男尊女卑という、この国に根強く残るふざけた慣習が大嫌いだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_09.png"]
[voice storage="data1/ボイス/v_lun4063.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日はもう少しはっきりと意見を言ってもいいと思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa3147.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、このままで問題ないのだと思います」
[p]
[voice storage="data1/ボイス/v_lun4064.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
よかった。僕とルナ様なら、亭主関白とは確実に逆パターンだ。あ、というより結婚はさすがに発想を飛躍させすぎだ。だけど僕とルナ様の間で普通の彼氏彼女期間って想像できないし、もし付きあえたら意外と近い将来の話なのかも？
[p]
[voice storage="data1/ボイス/v_lun4065.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うちの朝日はもう駄目だ。一人でにやけたり悩んだりしている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_08.png"]
[voice storage="data1/ボイス/v_miz3272.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「じゃあ十二月に使う衣装の話に戻すけど、進行具合は今どのくらいなの？　夏休みほど切羽詰まってはいないみたいだけど」
[p]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_04.png"]
[voice storage="data1/ボイス/v_ufj3335.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「あれ、おかしいですわー。私の美しさについて質問が寄せられるはずでしたわー」
[p]
[voice storage="data1/ボイス/v_lun4066.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「努力は認めるが、ユーシェの場合は素材の良さによる部分が大きいから、美しさの秘訣を聞いてもあまり興味がそそられない。以上」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
[voice storage="data1/ボイス/v_lun4067.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「で、その美しゅールに着せる衣装だが、一度衣装を完成させて朝日が要領を掴んだのか、製作自体は順調だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_02.png"]
[voice storage="data1/ボイス/v_lun4068.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただあと一着作るし、元々の時間がないから、間に合うかどうかはぎりぎりのラインだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
一着目が、八月、九月で二ヵ月。今回の衣装が十月を使って、あと半月で一ヵ月半。残り期間も一ヵ月半……うん、ぎりぎりだ。
[p]
[voice storage="data1/ボイス/v_lun4069.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ前回は、生活に支障が出るレベルで製作を強行して倒れたメンバーもいたから、今回は適度に力を抜くように厳しく言いきかせてある」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[voice storage="data11/ボイス/v_asa3148.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。最近はちゃんと寝るようにしました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
僕が倒れたあの日、性別がバレなかったのは湊とサーシャさんの協力があったからだ。よく無事に済んだと思えるほど絶体絶命だった。いま思いだすだけでも冷や汗が出る。
[p]
[voice storage="data1/ボイス/v_ufj3336.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「というより、三着も作るなら最初からその通りのスケジュールを組めば良かったのですわ。どうして一着目にあれだけ無理をするのかと思っていましたから、驚きましたわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_03.png"]
[voice storage="data1/ボイス/v_lun4070.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「一着目にどれだけ時間が掛かるかわからなかったんだ。縫製の経験的にも不安要素があったし、一着目の完成が十月に割りこむようなら諦めようと思っていた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[voice storage="data1/ボイス/v_lun4071.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「全員に無理をしろというわけにもいかないし、話せば君たちは夏休みを潰して協力してくれるかもしれないだろう。だから言いだせなかった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
[voice storage="data1/ボイス/v_ufj3337.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「またそうやって、普段は生意気なくせに、妙なところだけ気を使う……その性格は直した方がいいですわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_06.png"]
[voice storage="data1/ボイス/v_ufj3338.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「結局は一人で全てを抱えこんでいるだけじゃありませんの。話してくれなければ、私たちが相談に乗ることすらできませんわ。なんのためのグループですの？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_05.png"]
[voice storage="data1/ボイス/v_lun4072.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだな、今は反省してる。今後は君たちのことをもう少し頼るよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_ufj3339.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、あら、そうですの？　なんだか素直に非を認められてしまうと、張りあいがありませんわね……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_07.png"]
ユルシュール様はつまらなそうにしているけど、以前のルナ様なら確実に言いかえして二人の争いになっていたと思う。
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_02.png"]
ルナ様が入学する際に「協調性を学ぼうと思う」と言っていたけど、その目標は少しずつ達成に近付いてると思う。
[p]
[voice storage="data1/ボイス/v_lun4073.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「三着全てができあがれば、充分なアピールになると思ってる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[cm]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data1/ボイス/v_min3317.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうだと思うよ！　他の子たちのグループは、一着で済ませる子がほとんどみたいだし。ちょっと浮いちゃうくらいかもしれないね」
[p]
[voice storage="data1/ボイス/v_ufj3340.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「浮いて当然ですわ。私たちのクラスでこれだけ真面目に衣装製作をしているひとは他にいませんもの。最初に作った一着だけでも最優秀賞に選ばれると思いますわよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_09.png"]
[voice storage="data1/ボイス/v_lun4074.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうだろう。一般入学の生徒たちは、真剣にやっている連中が多いからな。本気で勝利を狙うなら、こちらも全力で挑むべきだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_02.png"]
[voice storage="data1/ボイス/v_lun4075.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それに私たちの勝利はショーで一番になることじゃない。見学に来た業界関係者たちの記憶に私たちの名前を覚えさせることだ。それができて初めて私たちの勝ちだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[voice storage="data1/ボイス/v_lun4076.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その為には、浮くどころか圧倒するほどでなくては困る。私たちの衣装を見て、来年からは、真剣に取り組む流れが全生徒の間で自然になるほどの存在感が必要だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4077.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ショー全体のレベルが上がれば、初年度だからというだけではなく、来年からも来場者が増える。卒業製作の際には、業界に対して最高のアピールをできる環境を、自分たちで用意しようじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_04.png"]
うん、と僕も含めた四つの頭が頷いた。他の三人は手を叩いてルナ様の意思を褒めたたえている。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[voice storage="data1/ボイス/v_lun4078.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「とはいえ、私も三着作りあげる自信はなかった。だから手の届くところまで来られたことに感謝している」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[voice storage="data1/ボイス/v_lun4079.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「最初からテーマは決まっていたからな。三着揃って、ようやく私の衣装が完成するんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_ufj3341.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「テーマですの？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
[voice storage="data1/ボイス/v_lun4080.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ。私の友人三人が私の衣装を着て舞台に立つ。それが理想としたステージなんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_04.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_17.png"]
[voice storage="data1/ボイス/v_ufj3342.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「う」
[p]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_17.png"]
[voice storage="data1/ボイス/v_min3318.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「お」
[p]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_14.png"]
[voice storage="data1/ボイス/v_miz3273.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「きゃ」
[p]
少し照れくさそうに微笑むルナ様を見て、その友人たちは三者三様の表情を浮かべた。
[p]
[voice storage="data1/ボイス/v_ufj3343.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ま、まあ？　そこまで言っていただけるなら、私もデザインの勝負をした甲斐があるというものですわ。そうですわね、私はルナの友人ですものね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_10.png"]
[voice storage="data1/ボイス/v_lun4081.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん。いつかまたお互いに手を取って、この庭園を夜中に歩きたいものだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_17.png"]
[voice storage="data1/ボイス/v_ufj3344.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「ぴっ」
[p]
「ぴっ」てなんですか。スイス式の悲鳴でしょうか。あまりにルナ様が素直だったせいか、錯乱したユルシュール様は顔を真っ赤にしたまま、しばらく口をぱくぱくさせていた。
[p]
[image layer=2 page=fore storage="data9/立ち絵/ユルシュール/ufj_s_2_1_16.png"]
わかります。素直なルナ様は天使のようにかわいらしいですよね。
[p]
[cm]
[image layer=3 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[voice storage="data1/ボイス/v_min3319.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私も？　私もルナの友達？」
[p]
[voice storage="data1/ボイス/v_lun4082.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「当たり前だ。いつも明るく前を走ってくれる湊には感謝してる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_04.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_14.png"]
[voice storage="data1/ボイス/v_min3320.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うひゃー！　こいっつは照れるわあー！　金魚みたいに口バクバクさせてるユーシェの気持ちもわかるね！　私、ルナが相手なら素直に勝てないやと思えるよ！」
[p]
[voice storage="data1/ボイス/v_lun4083.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんの話だ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_08.png"]
僕の話です。
[p]
[voice storage="data1/ボイス/v_min3321.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「照れるね惚れるね嬉しいね。たはー、ほーんと友情っていいね！　瑞穂も友情を深めなよ。もっともっと応援したくなれるよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_14.png"]
[voice storage="data1/ボイス/v_miz3274.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい」
[p]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_10.png"]
瑞穂様はユルシュール様や湊とのやり取りを聞いて、とっくに期待を抑えられなくなっていた。頬が紅潮し、今か今かと自分の番を待ちかまえている。
[p]
[voice storage="data1/ボイス/v_miz3275.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ルナ。私にも言って」
[p]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_11.png"]
[voice storage="data1/ボイス/v_lun4084.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ。ここまでひねくれて育ってしまった私に、嫌な顔を一度もせずに付きあってくれる瑞穂は、尊敬できる私の大切な友人だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[cm]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_1_16.png"]
[voice storage="data1/ボイス/v_miz3276.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「こっ、呼吸が……！　私としたことが、はしたない……北斗、酸素を……早く、酸素ボンベを……！」
[p]
[playse storage="data5/効果音/se018.ogg" channel="1"]
[cm]
興奮しすぎた瑞穂様は呼吸困難に陥っていた。飢えた人間に、いきなり大量の食物を与えてはいけない。受けつけきれずに内蔵を壊してしまうから。
[p]
[position layer=5 page=fore left=290 top=0]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
それと同じように、瑞穂様は大量の友情を受け止めきれずにふらふらしていた。でも気持ちはわかる。だけど本音を伝えるのはいいとしても、ちょっと素直になり過ぎじゃないかな？　明日から別人のように性格を変えられるとも思えないし、何かフォローはしておいた方がいいんじゃ……。
[p]
[layopt layer=5 page=fore visible=false]
[stopse channel="1"]
と心配していたら、ルナ様も考えは同じだったらしい。見守る僕に「大丈夫だ」と言わんばかりに頷いてみせる。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_04.png"]
[voice storage="data1/ボイス/v_lun4085.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は素晴らしい友人たちに恵まれて幸せだ。どうやら私の愛情も受けとってもらえたみたいだし――」
[p]
[voice storage="data1/ボイス/v_lun4086.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「――私に愛を与えられたのなら、君たちは奉仕の精神に則って労働で感謝を示すべきだな。明日から全員馬車馬のように働け。遠慮は要らない、その日一番頑張った者には、愛の証として私が頭を撫でてあげよう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[cm]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_14.png"]
[voice storage="data1/ボイス/v_miz3277.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「やった。撫でて」
[p]
[position layer=4 page=fore left=365 top=0]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_14.png"]
[cm]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_19.png"]
[voice storage="data1/ボイス/v_min3322.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「くぅーん！」
[p]
[position layer=3 page=fore left=615 top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_19.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_15.png"]
[voice storage="data1/ボイス/v_ufj3345.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「誰が犬ですの！？　誇り高き私を犬扱いして、どういうことですの？　友人として抗議いたしますか！？」
[p]
[voice storage="data1/ボイス/v_lun4087.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「日本語の文法間違えてるな。それと犬だなんて言ってない。湊が勝手に鳴き声を出しただけだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_06.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_01.png"]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
ルナ様は僕たちの空気を普段の温度まで戻すと、日陰の中ですっくと立ちあがった。
[p]
[position layer=3 page=fore left=815 top=0]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_01.png"]
[position layer=4 page=fore left=465 top=0]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_1_00.png"]
[voice storage="data1/ボイス/v_lun4088.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「みんなに働けと言っておいて、私自身が寛いでいたのでは士気に関わるからな。そろそろ部屋へ戻ることにする」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_ufj3346.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ん……あら、せっかくルナとの紅茶の時間は久しぶりなのに、もう行ってしまうんですの？　まだ先ほどの文句も言いたりていませんわよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_07.png"]
[voice storage="data1/ボイス/v_lun4089.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「すまない。日陰にいても太陽光の影響は充分にあるし、あまり長時間外に出ているのは怖い。また夜の茶会にでも誘ってくれ。今後は時間に余裕があればできるだけ応じたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[voice storage="data1/ボイス/v_miz3278.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、夜のお茶会なんていうのも素敵かも。しばらくは寒い時季が続くけど……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_00.png"]
[voice storage="data1/ボイス/v_ufj3347.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それも春の終わりまでお預けですわね。残念ですけど、仕方ありませんわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_0_00.png"]
[voice storage="data1/ボイス/v_lun4090.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「紅茶はとても美味しかった。誘ってくれてありがとう、みんなはもう少しゆっくりしていくといい。ただ、その後は、もう二ヵ月の間だけ力を貸してほしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_04.png"]
頭を下げているわけでもないのに、ルナ様から頼まれると腰が低く聞こえるから不思議だ。
[p]
[voice storage="data1/ボイス/v_lun4091.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「クワルツ賞のときの借りを返したいんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
クワルツ賞……そういえば、衣装をきちんと作るのはあのとき以来だ。あの賞も、審査に通れば最終的には三着の衣装を作る。自分のデザインした三着の衣装を世間に見てもらう、という部分を考えれば、クワルツ賞のリベンジとしては成立する。だけどその賞の名前は決して明るくはない記憶も呼びおこした。僕は口にできなかったけど、同じことを感じたひとがルナ様に声を掛けた。
[p]
[voice storage="data1/ボイス/v_ufj3348.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「クワルツ賞……あの賞とは規模も違いますし、そもそも事前に名前が出ないという時点で状況は全く違いますわ。ですが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_06.png"]
一瞬だけ躊躇うも、ここにいる人間は事情を知っているからと判断したみたいだ。ユルシュール様が言葉を続ける。
[p]
[voice storage="data1/ボイス/v_ufj3349.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ご実家の方は大丈夫なんですの？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_03.png"]
今回のショーには関係ないと思って気にしてなかったけど、ルナ様が実家の妨害を受けて賞を辞退したことがあるのは事実だ。
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_02.png"]
[image layer=4 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_2_0_01.png"]
まさか学院の行事にまで干渉してくることは……でも、それは僕の常識だ。彼女の家族がどういうひとなのか、一番よくわかっているのはルナ様だ。
[p]
[voice storage="data1/ボイス/v_lun4092.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「心配はいらない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[voice storage="data11/ボイス/v_asa3149.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……そう、言い切れるのですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4093.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「クワルツ賞の辞退で義理は果たした。これ以上の干渉をすると言ってきたら、それこそいい機会だ。もはや頼みを聞いてやる義理はないとはっきり突きつける」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[voice storage="data1/ボイス/v_lun4094.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その上で圧力をかけてくるようなら、私にとっては将来の行方にも関わる明確な敵だ。それこそ大人気ない財力で黙らせてやる。血の繋がりがあっても容赦はしない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
迷いのない物言いに、僕たちは何も言えなかった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_02.png"]
次の言葉をお互いに探りあっている。その様子に気付いたのか、ルナ様は苦味の混じった笑顔を浮かべた。
[p]
[voice storage="data1/ボイス/v_lun4095.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「すまない、クワルツ賞のことは余計だった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_ufj3350.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いえ、私の方こそ余計な心配をしましたわ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_2_1_01.png"]
[voice storage="data1/ボイス/v_lun4096.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェが謝るなんて、私はよほど真顔で話していたんだな。それは恥ずかしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_08.png"]
ルナ様は、今度は苦味の抜けた笑顔を浮かべてくれた。そしてすぐ僕に指示を出す。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_lun4097.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「せっかくの楽しい空気を壊してしまった。朝日、ピエラナイのマカロンを出してあげてくれ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_04.png"]
[image layer=4 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_2_0_04.png"]
[voice storage="data1/ボイス/v_min3323.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あそこのマカロンおいしいよね！」
[p]
[layopt layer=1 page=fore visible=false]
スイーツはいつだって女の子たちの空気を明るくしてくれる。はしゃぐ湊を見たルナ様は、今度こそ部屋へ戻っていった。でもやっぱり僕は……気になるなあ。以前なら君が気にする必要はないとでも言われそうだけど、今なら本気で心配していることを伝えれば拒否はされないと思う。あとでルナ様の部屋を訪ねよう。誰にも邪魔のされない深夜にでも。
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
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
[jump storage="scenario/本編/L11_01B.ks" target="*MAIN"]
