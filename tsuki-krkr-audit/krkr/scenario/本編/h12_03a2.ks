; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"ぬればや人の、見えつらむ\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/H12_03A9.ks" target="*MAIN"]
[endif]
[eval exp="1"]
[endif]

*REPLAY1
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[eval exp="1"]
[endif]
[if exp="Q.AVG_SceneOnSkip==1"]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[position layer=0 page=back left=640 top=360]
[image layer=0 page=back storage="data2/画像/bg/bg01k.png" opacity=$FF]
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" file="effect/effect01" motion="def" show="true" x="0" y="0" z="0" ax="0" ay="0" az="0" scalex="100" scaley="100" scalez="100" rotx="0" roty="0" rotz="0" pri="-10" addpri="0" align="left:top" time="0" move="linear" movepow="100" alpha="$FF" mulcolor="$FFFFFF" addcolor="$000000" blend="pass" texfilter="pass" speed="100" imgfilter="none" voltype="se" vol="100" dchannel="0"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[playbgm storage="data1/音楽/bgm41.ogg" vol="100" loop="true" time="800" pan="50" voltype="bgm"]
[stopse channel="1"]
[stopse channel="2"]
[endif]
[eval exp="0"]
[layopt layer=7 page=fore visible=false]
[voice storage="data11/ボイス/v_asa2273.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂、部屋に戻って待っててくれるかな。出来るだけ早く行くから」
[p]
[voice storage="data1/ボイス/v_miz3536.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん、分かった……あっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
瑞穂は何かを思い立ったという顔をする。そして、何故だか頬を赤らめた。
[p]
[voice storage="data11/ボイス/v_asa2274.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうしたの？　瑞穂……顔が赤いよ？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3537.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「い、いえ……なんでもないのよ。折角だから、なんて何も考えていないわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data11/ボイス/v_asa2275.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「せっかく……？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3538.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「時間はまだあるから、朝日も急がずにルナの所に行ってきて。それじゃ、また後でね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
瑞穂は軽い足取りで、先にお屋敷に入っていく……どうしたんだろう。後で瑞穂の部屋に行けば分かることか。
[p]
[layopt layer=1 page=fore visible=false]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
ルナ様は夕方まで休まれるとのことで、僕はいったん部屋に戻ってきた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
途中で北斗さんに会って、一緒に部屋まで来てもらう。そして、瑞穂と二人で過ごしたいとお願いすると……。
[p]
[voice storage="data1/ボイス/v_hok3079.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ははは……そうか、お屋敷の中でデートか。だったら、私は不粋をするべきじゃないね」
[p]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa2276.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます、北斗さん」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok3080.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……明るいうちから、ということはないと思うけれど。くれぐれも瑞穂お嬢様の部屋に近づかないように、みんなに言っておいた方がいいか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_15.png"]
[voice storage="data11/ボイス/v_asa2277.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……え、ええと……そういうことは無いと思います。まだ、交際を始めて間もないですし」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
花之宮の令嬢と、結婚前に……なんて、ご両親に心配をかけてしまう。というか、僕は瑞穂のお父さんにたたっ斬られてもおかしくない……歴史の長い公家だしな。
[p]
[voice storage="data1/ボイス/v_hok3081.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……どちらかといえば、旦那さまはその……複雑な気分ながら、待ち望んでおられるというか、何というか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_16.png"]
[voice storage="data11/ボイス/v_asa2278.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……ど、どういうことですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok3082.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「その……大蔵家の血を引く跡取りが生まれたら、という期待をなさっているということです。もちろん、お二方の意志が最も尊重されるべきですが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_10.png"]
[voice storage="data11/ボイス/v_asa2279.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それはいくらなんでも気が早いんじゃ……い、いえ、責任を取らないということではなくてですねっ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok3083.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……責任？　も、もしや……朝日、既に瑞穂様と……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_15.png"]
あっ……い、言ってしまった。北斗さんの立場を考えると、絶対言っておかなければいけないことだけど……。即座に槍で貫かれるということは無いだろうか……と思っていると。北斗さんは、ふっと相好を崩した。
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_10.png"]
[voice storage="data1/ボイス/v_hok3084.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「初めて出会った頃は、小さな少女だった瑞穂様が……もう、そんなに大人になられて……はっ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_16.png"]
[voice storage="data1/ボイス/v_hok3085.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……などとしみじみ言える立場では、私は全くないですね。こんな私では大人になるどころか、貰い手はないでしょうから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_10.png"]
[voice storage="data11/ボイス/v_asa2280.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなこと無いですよ、北斗さんはとても魅力的だと思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
男装していても、北斗さんの本質を見ぬいて見初めてくれる人はいるんじゃないかな……と思う。
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_17.png"]
けれど北斗さんは、なぜか僕に熱い視線を注いでくる……こ、これは……どうしたことだろう。
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_18.png"]
[voice storage="data1/ボイス/v_hok3086.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……初めは君にアプローチして、男装を磨こうと思っていたのに。いつの間にか、逆転してしまったね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_13.png"]
[voice storage="data11/ボイス/v_asa2281.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……そ、そうだったんですか。でも仕方ないです、私は……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
男だったから……北斗さんのことを初めは美男子と思っても、それはあくまで男性の視点からだ。
[p]
[voice storage="data1/ボイス/v_hok3087.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「いや、一本取られたよ。君は完璧に女性だったし、これからもそうであり続けるだろう……私はもう、男装の必要さえなくなってしまいそうだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2282.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……そうかもしれませんね。でも、北斗さんが自然だと思う姿が一番良いと思います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok3088.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……自然……そうか。大自然とともに生きる、その心を私は忘れかけていたような気がする」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_07.png"]
[voice storage="data1/ボイス/v_hok3089.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「私はこれからも、自分のスタイルを崩さないよ。君と末永く、友情を築いていくためにも」
[p]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa2283.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……私は北斗さんとも、ずっと一緒にいられるんでしょうか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
付き人とはいえ、ずっと付き添っているのかどうか……それは決まったことじゃない。北斗さんは即答はせずに、考えこむような仕草を見せた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_02.png"]
[voice storage="data1/ボイス/v_hok3090.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……仕事というよりは、もはや生き方のようなものなんだ。花之宮に仕え、瑞穂様の傍にいるということは」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
[voice storage="data1/ボイス/v_hok3091.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「だから、私は朝日とずっと一緒にいることになるね。文字通り、末永くよろしく頼むよ」
[p]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
北斗さんは右手を差し出してくる。僕はそれに、迷うことなく手を差し出して応えた。
[p]
[image layer=2 page=fore storage="data12/立ち絵/北斗/hok_m_0_0_04.png"]
[voice storage="data1/ボイス/v_hok3092.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……その……お屋敷で他の部屋の音が聞こえることは、そう無いと思うけれど。自重しないと、皆様方に知られたらいいわけがきかなくなってしまうよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/北斗/hok_m_0_0_18.png"]
[voice storage="data11/ボイス/v_asa2284.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
今度は、簡単に北斗さんの言うことを否定することは出来なかった……彼女に対して、ウソをついてはいけないということを思い出したから。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg06a.png"]
お茶の準備をして、ポットとティーセットをトレイに載せて二階に上がってきた。北斗さんはあんなふうに気にしていたけど、部屋に行ったくらいでそういう雰囲気になったりするものなのかな……。明るいうちだったら、瑞穂は真面目な子だから絶対そういうことはしないと言いそうだけど……僕自身も、そんな大胆なことは……。……あまり瑞穂が可愛かったら、どうなるかわからない。初めての時のことを、ふとした瞬間に思い返してしまうくらいだから。僕は瑞穂の部屋の前に立って、軽くノックをする。このときに片手でトレイを支えるっていうのが、メイドになってから身についたことの一つだ。
[p]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2285.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂お嬢様、私です。入ってもよろしいですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz3539.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ちょっと待って……うん、これでいいかな。朝日、入ってきて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[facehide]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg11c.png"]
[playse storage="data5/効果音/se245.ogg" channel="1"]
許可が出たところでドアを開けて中に入っていく……すると、瑞穂の姿が初め見つからなかった。
[p]
[voice storage="data11/ボイス/v_asa2286.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂……？　どこに行ったの？」
[p]
[faceimg show="true"]
[voice storage="data1/ボイス/v_miz3540.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日、ひとつ約束して。これから、どんなものを見ても、びっくりしてそのトレイを落とさないって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[facehide]
声は右の物陰から聞こえてくる……というか、本気で隠れるつもりはないみたいで、服の端が既に見えている。あの衣装は……もしかして。僕はショーの日のことを思い出していた……司会の先生が、『瑞穂のファッションショーは、後日個人的にも開催される』と言っていた。
[p]
[voice storage="data11/ボイス/v_asa2287.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……大丈夫、心の準備はできてるよ。出てきて、瑞穂」
[p]
[faceimg file="朝日/ASA_F_5_0_18" show="true"]
[voice storage="data1/ボイス/v_miz3541.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい……行きます。しっかり見ていてね、朝日」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[facehide]
そして瑞穂が、少し間を置いてから……僕の目の前まで歩いてくる。ショーの時は遠くにしか見られなかった、あの衣装を身にまとった姿で。
[p]
[cm]
[faceimg show="true"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
瑞穂は静々と僕の前に歩いてくると、くるりと回って全身を余すこと無く見せてくれた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data1/ボイス/v_miz3542.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……控え室で着替えてしまって、朝日に見せられなかったから。いつ見せようかと思っていたの」
[p]
[voice storage="data11/ボイス/v_asa2288.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ありがとう。こんなに近くで見られるなんて……やっぱり似合うね、瑞穂に」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3543.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「自分で作った服を着るのって、凄く恥ずかしかったんだけど……みんなと朝日が作ってくれたものだから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
そう言って、瑞穂ははにかんだ笑顔を見せてくれる。彼女に見とれていた僕も、微笑みを返した応じた。
[p]
[voice storage="data1/ボイス/v_miz3544.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「これを着ると、今は誇らしい気持ちになれる。沢山の人に見られても、胸を張れる……これが、私たちの衣装だって言えるわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data11/ボイス/v_asa2289.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……私たちみんな、そう思ってる。これからも、一緒に素敵な服を作り続けていこうね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3545.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「今更言うのもなんだけど、私の服って変わっているでしょう。朝日はルナの衣装の方が、本来の志向に近いんじゃない？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data11/ボイス/v_asa2290.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……今でも、最初にルナ様の絵を見たときの驚きは忘れない。けどそれは、唯一じゃないから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2291.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「星の瞬く夜空みたいなものだよ。才能を持った人たちは沢山いて、それぞれに輝きを放つ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3546.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……私はあなたの中で、ルナよりも輝いていられてる？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
誰かへの対抗心を見せることの少ない瑞穂が、これだけは譲れないという顔で尋ねてくる。僕はいくらも迷うことはなかった。彼女の姿はあのショーの日と変わらず、まるで世界中の光の粒を集めたように、僕の心を照らしてくれていたから。
[p]
[voice storage="data11/ボイス/v_asa2292.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「月も花も、同じように輝くことに変わりはない。瑞穂は、私にとってたった一つの花……」
[p]
[voice storage="data11/ボイス/v_asa2293.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……一番愛おしくて、一番近くにいたい。そのことは、いつも覚えていて」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3547.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
彼女が名前を呼ぶ。僕の心から、愛しさが水のように溢れ出す……そして、止められなくなる。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_miz3548.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ん……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
……北斗さんが心配してたとおりになったな。僕は少し気恥ずかしく思いながらも、瑞穂に始まりを告げるキスをした。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg11c.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[voice storage="data1/ボイス/v_miz3549.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ちゅっ……だめ、朝日。もうちょっと……んむ。んぅ……ちゅっ。あむ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
瑞穂はキスが好きみたいで、なかなか僕を離してくれない……でもそれも嬉しいから、僕は彼女が満足するまで、唇と舌を絡め合わせる。
[p]
[voice storage="data1/ボイス/v_miz3550.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ちゅ……ちゅっ……ふぁ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
唇と唇の間に、透明な糸が伸びる。二人とも、てらてらになってしまってるんだろうな……舐めたり、吸ったりしすぎているから。
[p]
[voice storage="data1/ボイス/v_miz3551.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日、触ってもいいよ？　衣装はどのみち、クリーニングに出すから」
[p]
[voice storage="data11/ボイス/v_asa2294.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……今日は積極的だね、瑞穂」
[p]
[voice storage="data1/ボイス/v_miz3552.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……分かってる？　この格好をしたのは、朝日にかわいいって思って欲しいからだっていうこと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data11/ボイス/v_asa2295.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……それはそうだね。そういうことなら、私も……わ……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
すっと手を伸ばして、衣装の上から瑞穂の胸を持ち上げてみる……服の上からでもその豊かさがよく分かる。……こうしたほうが興奮するっていうか……くるものがあるな。直接触ったときの感覚を覚えてるから、期待がますます高まってしまっている。
[p]
[voice storage="data1/ボイス/v_miz3553.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んっ……朝日、今日はどういうふうにしてほしい？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data11/ボイス/v_asa2296.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……そ、そうだね。うーん……私もこういうこと、慣れてないから……あまりやり方を知らなくて」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3554.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……そう言いながら……んぅ……さっきから、胸を触ってるけど。胸が好きなの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data11/ボイス/v_asa2297.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……ご、ごめん。私も男の人っていうことかな……大きい胸が好きなんて」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3555.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日は……ルナくらいのほうが好きなのかな、って思ってた。胸パッドがあまり大きめじゃないから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data11/ボイス/v_asa2298.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あまり大きいと、ずれたら一発でばれちゃうからね。ばれない、っていうのが前提の女装だったから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3556.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……お風呂に入っても気づかないなんて、私が鈍かったのかな？　でも、湊もあのときはまだ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data11/ボイス/v_asa2299.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……あの後のことだよ、湊が私のことに気づいたのは」
[p]
[voice storage="data1/ボイス/v_miz3557.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう……少し複雑だけど、許してあげる。今となっては私はいいけど、湊は見られたら恥ずかしいよね……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
これは俗にいうところに、勝利宣言なのでは……って、瑞穂はそういう子じゃないな。……そして僕は、瑞穂の胸から手を離しても、その余韻に浸ってたりする……大きい胸っていいな（確認）。
[p]
[voice storage="data11/ボイス/v_asa2300.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3558.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……？　どうしたの、朝日。やっぱり胸が気になるの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
まだ二回目なのに……ちょっと言い過ぎだろうか。でも、どういうふうにしてほしいかって聞かれたし……。……そんなふうにして気持ちいいのかな？　という疑問はあるけど。僕は男性としての好奇心を発揮して、瑞穂にだめもとでお願いしてみることにした。
[p]
[voice storage="data11/ボイス/v_asa2301.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの……胸でしてもらうっていうのは、だめかな」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3559.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……胸？　胸でするって、なにをすればいいの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
それはそうなるよな……僕だって、ストレートには言いづらい。大きな胸ではさんでしてもらう……ポンパドゥール夫人という人が始めた技術だそうだけど、自分がしてもらおうとする日が来るとは思っていなかった。
[p]
[voice storage="data11/ボイス/v_asa2302.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その……私のを、瑞穂の胸の間にはさんでもらって……そのままこするっていうか。手や口の代わりに、胸を使って……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3560.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、朝日……頭がおかしくなってしまったの？　突然、そんなことを言い出すなんて……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[playse storage="data5/効果音/se137.ogg" channel="1"]
い、言われてしまった……確かに、僕が変になったと思われてもしかたがないけど。ああ、申し訳なくて土下座をしたくなってきた。
[p]
[voice storage="data1/ボイス/v_miz3561.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……胸で……してほしいのね。上手く出来るかわからないけど、それでもいい？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data11/ボイス/v_asa2303.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん。お願いしてもいいかな……気持ちよくないってことは、無いと思うから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3562.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そ、そうね……手で触ったりしても気持ちよさそうだったから……胸で触るのも、その延長よね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data1/ボイス/v_miz3563.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……せっかく着たんだけど、衣装をはだけないと。はしたないかっこうでごめんなさい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data11/ボイス/v_asa2304.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……っ」
[p]
[layopt layer=1 page=fore visible=false]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
恥じらいながら、瑞穂が可憐な衣装をはだけて、健康的な艶かしい肌を晒す……その瞬間、僕は思わず息を飲んでしまった。
[p]
[voice storage="data1/ボイス/v_miz3564.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日、お布団を敷いてくれる？　畳の上でするよりはいいと思うから」
[p]
[voice storage="data11/ボイス/v_asa2305.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……は、はい。かしこまりましたっ」
[p]
[voice storage="data1/ボイス/v_miz3565.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「自分で言っておいて、そんなに緊張してるなんて……ふふっ。朝日、可愛い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
というより、瑞穂の肌を見ると僕は頭が上がらなくなってしまう。彼女になら、進んでお尻に敷かれたいな……物理的な意味じゃなくて。布団を敷いて、その上にお邪魔して……スカートの中で男性の部分の拘束を解いて、そのあとで瑞穂に見せる。
[p]
[voice storage="data1/ボイス/v_miz3566.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……改めて見ると不思議ね、朝日にこんなものがついているなんて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
昼の光が窓から差し込む中でまじまじと見られると、何か爛れた生活を送ってる気がしてくる……けれど、こうなったら引き返すことは出来ない。
[p]
[voice storage="data1/ボイス/v_miz3567.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ……大きくなってきてる。これをはさめばいいのね……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data11/ボイス/v_asa2306.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……あっ、やっぱり、これはちょっとまだ……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[cm]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[facehide]
[image layer=12 page=fore storage="data2/画像/ev/miz19a.png"]
[qlie tag="savefilter" arg="1"]
二回目でこんなことさせるなんて、気の迷いだ……と言う前に。瑞穂は大きな胸で、半分くらい大きくなった肉棒を挟み込んできた。
[p]
[voice storage="data11/ボイス/v_asa2307.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わ……す、凄い……」僕のものが、瑞穂の胸の谷間にすっぽり収まってる……ぴっちり挟み込まれてしまってる。
[p]
[voice storage="data1/ボイス/v_miz3568.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ、朝日こそ……凄く熱い。脈もすごいみたいだけど、平気？」
[p]
[voice storage="data11/ボイス/v_asa2308.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……平気だよ。こうしてるだけで気持ちいいし……あ……」快感がぴりりと肉棒の芯を走って、先から透明な露がこぼれる。恥ずかしくて顔が熱くなってしまった。
[p]
[voice storage="data1/ボイス/v_miz3569.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「前みたいに濡れてきてる……気持ちいいっていうのは、間違いないのね。はさむだけでいいの？」
[p]
[voice storage="data11/ボイス/v_asa2309.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ええと……はさんで、動いてみてくれるかな。少しでいいから……ぅっ……あぁ……」お願いすると、瑞穂は僕のものを胸で挟み込んだまま、ゆっくりと身体を前後にゆする。少し冷たくて弾力のある乳房に、熱い肉棒がこすれる……ジンと痺れるような快感が広がって、僕は思わず小さく喘いでしまった。
[p]
[voice storage="data1/ボイス/v_miz3570.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……あっ、抜けちゃった。逃げないでおとなしくしていてね……もう少し強くしていい？」
[p]
[voice storage="data11/ボイス/v_asa2310.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あまり強くされたらいっちゃいそうなんだけど……ふぁっ……！」お腹のほうに反り返ってしまう僕のものを、瑞穂が逃がさないようにぎゅっと強く挟み込む……柔らかい肉がぐにぐにと押し付けられて翻弄される。
[p]
[voice storage="data1/ボイス/v_miz3571.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んっ……これなら抜けなさそうね。朝日、気持ちいい……？」露が垂れてしまっても、瑞穂は気にせずに強く僕のものを挟んだままゆっくりと動く。前後だけでなく、乳房を手で支えて上下にも擦ってくれる。
[p]
[voice storage="data11/ボイス/v_asa2311.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……凄く気持ちいい。ありがとう、瑞穂」
[p]
[voice storage="data1/ボイス/v_miz3572.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん、あまり上手に出来なくて……んっ……ごめんね、朝日……」確かにじれったいくらいの愛撫だけど、おかげですぐに達しなくて済んでいるところもあった……滑らかにされたら、それこそ瞬殺だったと思う。きめ細かでたっぷりとした瑞穂の乳房は、僕のものを優しく包んでくれる。圧迫を強めると、皮が剥けて先端の感じるところが露出し、かすかに摩擦される。
[p]
[voice storage="data1/ボイス/v_miz3573.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ちょっと引っかかる感じがする……朝日が痛くないように、濡らした方がいいよね」
[p]
[voice storage="data11/ボイス/v_asa2312.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「大丈夫、私は……あっ……」瑞穂は恥ずかしそうにしながら、つぅ、と唾液を僕の肉棒に垂らす。すると先走りの露と混じって、僕のものがちょうどよく濡れて滑りが増した。
[p]
[image layer=12 page=fore storage="data2/画像/ev/miz19b.png"]
[voice storage="data1/ボイス/v_miz3574.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……舐めたりもするから、いいかなと思って。朝日はいやだった？」はにかみながら聞いてくる瑞穂に、僕は首を振って応える。瑞穂がするなら、どんなことでも嫌なわけがない。……それに、つばを垂らすところがすごくエッチで……なんて、言えないけど。瑞穂は嬉しそうに微笑むと、再び乳房で僕のものをこすり始めた。
[p]
[voice storage="data1/ボイス/v_miz3575.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んっ……い、いやらしい音がしてる……いいのかな、こんな……」ぐちゅ、ぐちゅっと僕のものが瑞穂の胸の間を出入りする。にゅる、と亀頭が顔を出して、ぬぶぬぶと飲み込まれることを繰り返す。……こんなに凄いことだったんだ、胸でするって。愛撫のしかたの一つだと、僕は甘く考えてた……想像以上に淫靡きわまりない行為だ。
[p]
[voice storage="data1/ボイス/v_miz3576.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……どうしたの？　ぼーっとして……あまり気持ちよくなかった？」
[p]
[voice storage="data11/ボイス/v_asa2313.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、ううん……違うよ。凄くいい……夢を見てるかと思うくらい」
[p]
[voice storage="data1/ボイス/v_miz3577.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう……良かった。あ……本当、また濡れてきてる……」僕の先はだらしなく口を開けて、とろとろと先走りを垂らしている。瑞穂が動くたびに走る快楽を、我慢しきれていない感じがする……。濡れた乳房と肉棒が擦れあう音が、耐えようとしても理性をくすぐり、突き崩す。僕は布団を掴んで、絶頂の寸前で辛うじて耐え続ける。
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh2.png"]
[voice storage="data11/ボイス/v_asa2314.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「くっ……ぁ……あぁ……もうそろそろ……ダメかも、しれない……っ」
[p]
[voice storage="data1/ボイス/v_miz3578.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「もう少しでいきそう……？　最後は口で受けたほうがいいのかな……前は飛んじゃったから」
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh2.png"]
[voice storage="data11/ボイス/v_asa2315.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「うっ……く……あ、あんまり……エッチなことを、言うとっ……うぁぁ……」ビクビクと肉棒が震えて、快楽に耐えかねた僕の中枢神経が、精管へと熱いものを送り込む。それを寸前で堪えると、とろりと再び透明な露が垂れた。……先走りだけで、一回射精したくらいの量が出てしまってる。こんなになるんだ……僕の身体は。
[p]
[voice storage="data11/ボイス/v_asa2316.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はぁっ、はぁっ……瑞穂……」
[p]
[image layer=12 page=fore storage="data2/画像/ev/miz19c.png"]
僕の快楽に奉仕し続けてくれる彼女の名前を、敬愛を込めて呼ぶ。すると瑞穂は、蕩けそうなくらい熱い視線を僕に向ける。
[p]
[voice storage="data1/ボイス/v_miz3579.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日のそんな顔を見られるのは、私だけ……なのよね……」
[p]
[voice storage="data11/ボイス/v_asa2317.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……他の人には、とても見せられない……うぁっ……あぁ……」瑞穂は僕の顔を見ながら、ひざを使って、乳房の谷間で僕の肉棒を上下に擦り始める。慣れてくると、徐々に摩擦が早まり始めた。
[p]
[voice storage="data11/ボイス/v_asa2318.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うっ……うぅ……み、瑞穂……もう少しゆっくり……くぅっ……！」
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh2.png"]
[voice storage="data1/ボイス/v_miz3580.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……いつでも出していいのよ？　今度は、口で受けてあげるから」
[p]
[voice storage="data11/ボイス/v_asa2319.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、そんなこと……駄目だよ……身体に、よくない……っ」
[p]
[voice storage="data1/ボイス/v_miz3581.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうなの……？　朝日の身体でつくるものなら、そんなことないと思うけど……んぅっ……」ずっとしてもらってるばかりで、失念していたけど……彼女の桃色の乳首がぴんと立って、僕の愛撫を欲しがっているように見える。
[p]
[voice storage="data1/ボイス/v_miz3582.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……だ、だめ……してる時に触られると、気が散ってしまうから……んんっ……」
[p]
[voice storage="data11/ボイス/v_asa2320.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こりこりに硬くなってる……瑞穂も興奮してるんだ」乳首を指先で摘んでふにふにと解すと、瑞穂の愛撫が止まる……それどころか、身体が跳ねるくらい感じてしまってる。
[p]
[voice storage="data1/ボイス/v_miz3583.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぁっ……も、もう……悪戯する子は……」瑞穂は咎めるみたいに言いつつ、僕の愛撫を我慢しながら、対抗するようにお返しをしてくれた。
[p]
[voice storage="data11/ボイス/v_asa2321.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う……くっ……いく……いくよ、瑞穂……っ」
[p]
[voice storage="data1/ボイス/v_miz3584.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……朝日、最後は……一緒に……私の胸に、手をそえて……」僕は瑞穂に言われるままに、彼女の両の乳房に触れて、自分のものを挟み込むようにぎゅっと寄せた。
[p]
[voice storage="data1/ボイス/v_miz3585.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう……このまま動くね……私は大丈夫だから、好きなだけ強くして……んっ……んんっ……」加減を自由にしていい……ということなら。僕は瑞穂の胸を揉みしだくようにして、ぎゅっ、ぎゅっと断続的に寄せ始めた。
[p]
[voice storage="data1/ボイス/v_miz3586.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んぁっ……あぁっ……くぅ……いつでもいって……遠慮しないで……っ」瑞穂の言葉のひとつひとつが、射精を押し留めていた堰を切っていく。僕は最後は少しだけ腰を動かして、自分から快楽を求めるように動かした。
[p]
[voice storage="data11/ボイス/v_asa2322.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うっ……ぁぁっ……い、いく……っ！」
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh.png"]
[image layer=12 page=fore storage="data2/画像/ev/miz19d.png"]
胸を寄せていた両手を離して、僕は仰け反るようにして絶頂に達する。一気に吹き上がった精液が、先端からぶしゅっと間欠泉のように吹き上がった。
[p]
[voice storage="data1/ボイス/v_miz3587.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「きゃっ……」……口で受けてくれると言ってたけど、そんな余裕はなかった。白濁が何度も走って、瑞穂の顔から胸にかけてを汚していってしまう。
[p]
[voice storage="data11/ボイス/v_asa2323.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……はぁっ……ご、ごめん……またかけちゃって……」
[p]
[voice storage="data1/ボイス/v_miz3588.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぁ……まだ出てる……」
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh2.png"]
瑞穂の胸に挟み込まれたまま、僕のものがふたたび震えて精液をほとばしらせる……これで、一度目の射精は打ち止めだった。
[p]
[voice storage="data1/ボイス/v_miz3589.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……気にしなくてもいいのよ。勢い良く出るものだから、我慢するほうが身体に悪いし」
[p]
[voice storage="data11/ボイス/v_asa2324.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……ありがとう。瑞穂は優しいね……」
[p]
[voice storage="data1/ボイス/v_miz3590.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……そのぶんだけ、後で優しくしてくれると嬉しい……んんっ。目に入っちゃいそう……」
[p]
[image layer=13 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=12 page=fore storage="data2/画像/bg/bg_bl.png"]
[stopbgm]
瑞穂にかかった精液を綺麗にしてから、僕は今度は彼女に布団に横になってもらった。
[p]
[layopt layer=13 page=fore visible=false]
改めて衣装をまとった姿を目にする……ステージ上でみんなを魅了したアイドルが、今僕の目の前で素肌をさらしている。
[p]
[voice storage="data1/ボイス/v_miz3591.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日……大丈夫そうだったら、入れてみて……」スカートをめくって足を開いてもらう。そうして指先で確かめてみると、もう愛撫の必要もないくらいに濡れていた。僕のものはすでに硬さを取り戻して、ぱんぱんに張り詰めている……向きを変えることも大変なくらいだった。
[p]
[voice storage="data1/ボイス/v_miz3592.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ……う、うん……そこ……そのまま……」肉棒の先端を割れ目に押し付けると、瑞穂が正解を示してくれる。僕は彼女の太ももの裏に手を添え、挿入する体勢を整えた。
[p]
[voice storage="data11/ボイス/v_asa2325.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いくよ……瑞穂」
[p]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=12 page=fore storage="data2/画像/ev/miz20a.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
[voice storage="data1/ボイス/v_miz3593.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁぅっ……ぅ……入って……入ってくるっ……あさひ……」前は正面からではうまく入らなかったのに……今度は上手くいった。僕のものは瑞穂の濡れた膣内をぐぶぐぶと押し割り、一気に奥まで埋没する。
[p]
[voice storage="data11/ボイス/v_asa2326.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……す、凄い締め付けだね……相変わらず……くぅっ……」
[p]
[voice storage="data1/ボイス/v_miz3594.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁっ、はぁっ……ごめんなさい、緩められなくて……くぅぅっ……うぅんっ……」瑞穂のお尻に腰が当たるまで、深くひとつになる。肉棒の根本から半ばまでの締め付けがきつくて、痺れるみたいな快感が伝わってくる。
[p]
[voice storage="data1/ボイス/v_miz3595.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……動いて……今日は、だいじょうぶ……痛くない……っ、あぁっ、あぅぅっ……」
[p]
[voice storage="data11/ボイス/v_asa2327.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ゆっくり動くからね……無理はしちゃだめだよ……くっ……」腰を抜く時に、柔らかいひだが容赦なく絡み付いてくる……十分に潤った瑞穂の中は、締め付けこそ強いけれど引っ掛かりを感じることはない。僕は膝に力を入れて、前後にゆっくりと律動を始める。そのたびに濡れた粘膜が擦れあい、じゅぶっ、じゅぷっと水音が立った。
[p]
[voice storage="data11/ボイス/v_asa2328.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くっ……うぁ……あぁっ……はぁっ、だめだ……気持ちよすぎて……」
[p]
[voice storage="data1/ボイス/v_miz3596.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふあっ……くぅっ、うぅっ……私も……私も、頭が……頭が、おかしくなりそう……っ、あぁっ……！」さっきは僕がおかしくなったのかと言われてしまったけど……今は、瑞穂が同じくらい感じてくれてる。僕は少しでも彼女が気持ちよくなれるように、奥に入れたままで腰をゆっくり回すようにして、感じる場所を探そうとした。
[p]
[image layer=12 page=fore storage="data2/画像/ev/miz20b.png"]
[voice storage="data1/ボイス/v_miz3597.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ……あぅっ……んくぅ……あさひ……」
[p]
[voice storage="data11/ボイス/v_asa2329.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……どうしたの？　瑞穂……」瑞穂が何か言いたげにするので、僕はいったん腰の動きを止めた。つながったままでも、瑞穂の中は時折、思い出したようにきゅぅっと吸い付いてくる。
[p]
[voice storage="data1/ボイス/v_miz3598.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……その……押しつけたところ、当たって……気持ちいいなって思って……」挿入して腰を回すときに、クリトリスがこすれて気持ちよかったっていうことらしい。
[p]
[voice storage="data11/ボイス/v_asa2330.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「これ、クリトリスってところだと思うんだけど……中に入れるよりも気持ちいいの？」
[p]
[voice storage="data1/ボイス/v_miz3599.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……同じくらい……朝日のも、気持ちいい」
[p]
[voice storage="data11/ボイス/v_asa2331.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……そ、そっか……うん、分かった。じゃあ、一緒にしてあげる」僕は身体を起こして、ゆっくりと律動を始める。そして、結合部の上にあるクリトリスに手を伸ばして、親指で皮を剥いて弄り始めた。
[p]
[voice storage="data1/ボイス/v_miz3600.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぁっ……あっ、あぁっ……あぅぅ……っ、くぅぅんっ……、はぁっ……あぁ……っ！」
[p]
[voice storage="data11/ボイス/v_asa2332.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いっぱい声が出てるね……それに。中のほうも、気持ちよさそうだよ」陰核への刺激に反応して、瑞穂の括約筋がきゅっと締まる。僕はそれを心地よく感じながら、肉棒を彼女の奥へと突き入れ続ける。奥のほうまで潤いきって、結合部から愛液が泡と一緒ににじみ出てくる。僕はそれを拭い取って舐めとりながら、再びクリトリスを攻め始める。
[p]
[voice storage="data1/ボイス/v_miz3601.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……あぁっ……あぅぅ……ふぁっ……あ、あぅぅっ……くぅ……」瑞穂の身体を突き動かすたびに、大きな乳房がぷるん、ぷるんと残像を残して揺れている。僕は手を添えて胸が揺れないようにして、ぎしぎしと動き始めた。
[p]
[voice storage="data1/ボイス/v_miz3602.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁっ、あ……いく……いきそう……あさひ……」
[p]
[voice storage="data11/ボイス/v_asa2333.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……いいよ、我慢しないで……私はまだ、大丈夫だから……」瑞穂の胸を両手で交互に揉みこみ、乳首を人差し指の先でつつきながら、僕は絶えず動き続ける……止めると、彼女の性感が落ち着いてしまう感じがしたから。
[p]
[voice storage="data1/ボイス/v_miz3603.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「くぅぅっ……うぅ……もっと……もっとぎゅっとして……いっぱいして……っ」
[p]
[voice storage="data11/ボイス/v_asa2334.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……これくらいでも平気？」瑞穂の求めに応じて、僕は十分強くしているかと思ったけれど、乳房を強く揉みしだきながら、乳首を摘み上げながら、彼女の身体が跳ねるほど腰の動きを激しくした。
[p]
[voice storage="data1/ボイス/v_miz3604.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ、あぅ……ぅぅっ……く、ふぁっ……あぁぁ……っ！」
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh2.png"]
瑞穂が悲鳴みたいな声を上げて、びくびくと身体を反らせる。同時に長く強い締め付けが襲ってきて、僕は動くのを止めて顔を上げた。
[p]
[voice storage="data1/ボイス/v_miz3605.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁっ、はぁっ……ぁ……あぁっ……」もう一度小さく身体を震わせると、締め付けが緩んでいく……僕は彼女の頬にかかる髪をよけてキスをしてから、身体を起こして腰を引いた。半分ほど肉棒が抜けると、とろとろと愛液が流れて、僕のお尻のほうまで伝っていってしまう……まるでお漏らしをしてしまったかのような濡れ方だ。
[p]
[voice storage="data11/ボイス/v_asa2335.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……いっちゃったんだね、瑞穂」
[p]
[voice storage="data1/ボイス/v_miz3606.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……だ、大丈夫……朝日は、まだいってないから……」一度出させてもらっているのに、そんなことを言ってくれる瑞穂は凄くけなげだと思う。動かずに待っていると、締め付け方が元に戻ってきた……瑞穂の呼吸に合わせて、きゅっ、きゅっと締めてくれる。
[p]
[voice storage="data1/ボイス/v_miz3607.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……もう一回……きて。次は、朝日がいくまで我慢できるから」
[p]
[voice storage="data11/ボイス/v_asa2336.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……ゆっくりするからね」僕は瑞穂の太股を労りを込めてさすってから、彼女の腰に手を添えて、再び動き始めた。
[p]
[image layer=12 page=fore storage="data2/画像/ev/miz20c.png"]
[voice storage="data1/ボイス/v_miz3608.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ……あぁっ……くぅ……うぅんっ、んふっ……あっ……あぁ……」瑞穂が既にいきそうになって、それを我慢してるのがわかる……膣内が突き入れるたびに、ぎゅっと締め付けて喜んでくれている。離すまいというかのように、にゅるにゅると絡み付いて、吸い付いてくる……ここに入れて今まで持っていたことが不思議なくらい気持ちがいい。
[p]
[voice storage="data1/ボイス/v_miz3609.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぁっ、はぁっ……あぁ……いい……気持ちいい……あさひ……」
[p]
[voice storage="data11/ボイス/v_asa2337.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くぁっ……あぁ……気持ちいい……僕も気持ちいいよ、瑞穂……っ」つい『僕』と言ってしまうけれど、瑞穂の耳には入ってないみたいだった……もう、意識が朦朧としてるみたいだ。……それでも、こう思う僕は酷いだろうか。もっと、意識が飛んでしまうほど気持ちよくさせてあげたいなんて。
[p]
[voice storage="data1/ボイス/v_miz3610.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ……だめ……そこは……またいっちゃう……くぅぅっ、んぁっ……あぁっ……！」
[p]
[voice storage="data11/ボイス/v_asa2338.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「今度は一緒にいこう、瑞穂。もう一度、可愛いところを見せて……」
[p]
[voice storage="data1/ボイス/v_miz3611.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うぅんっ……だ、だめ……朝日が……朝日がいくまで、私っ……あぁぁっ……！」瑞穂の片方の股をつかんで腰を動かしながら、もう片方の手でクリトリスを弄り始める……きゅっとつまみ、傷つけないように濡れた指でこする。
[p]
[voice storage="data11/ボイス/v_asa2339.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くぅっ……ぁ……いく……私もいくよ、瑞穂っ……」
[p]
[voice storage="data1/ボイス/v_miz3612.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「きて……来てっ、朝日……私、もう……もうっ……だめ……あっ……はぁぁっ……！」
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh2.png"]
泣いてるみたいな声を出して、瑞穂が二度目の絶頂に達する。それは一度目よりも激しく、長い波だった。
[p]
[voice storage="data11/ボイス/v_asa2340.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うぁ……ぁぁっ……！」
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/bg/bg_wh.png"]
瑞穂が達したあと、僕は無心に腰を動かして、追いかけるようにして絶頂に向かう……そして。
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh.png"]
[image layer=12 page=fore storage="data2/画像/ev/miz20d.png"]
[voice storage="data11/ボイス/v_asa2341.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「くぁっ……あぁ……」僕は瑞穂と深く繋がったままで、二度目の射精をする。彼女の絶頂にともなう締め付けが続く膣内に、おびただしく熱い精液を迸らせる。ドクン、ドクンと激しい脈動が続く……僕の情欲のすべてが、愛しい人のなかを満たしていく。
[p]
[voice storage="data1/ボイス/v_miz3613.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……あぁ……いっぱい出てる……」
[p]
[voice storage="data11/ボイス/v_asa2342.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……はぁっ、はぁっ……くっ……」
[p]
[layopt layer=13 page=fore visible=false]
[cm]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh2.png"]
最初の大きな脈動のあとも、小さな波が続く。精管を大量の精液が通り抜けて、芯に鈍い痛みを感じる……。
[p]
[voice storage="data1/ボイス/v_miz3614.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日……大好き……」
[p]
[voice storage="data11/ボイス/v_asa2343.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……私も、瑞穂のことが好きだよ……これからもずっと……」僕は少しのあいだ、瑞穂と見つめ合う……繋がったままの性器を意識することなく、ただ自然にそうしたいと思ったから。
[p]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[qlie tag="savefilter" arg="0"]
……そして。こうして身体を起こしていることにさえ距離を感じて……僕は前にそっと身体を倒して、彼女の胸を苦しくさせないように気をつけながら、覆いかぶさってキスをした。
[p]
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
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/H12_03A9.ks" target="*MAIN"]
