; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"冬の午後と制服の彼女\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/H12_03A2.ks" target="*MAIN"]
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
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" file="effect/effect01" motion="def" show="true" x="0" y="0" z="0" ax="0" ay="0" az="0" scalex="100" scaley="100" scalez="100" rotx="0" roty="0" rotz="0" pri="-10" addpri="0" align="left:top" time="0" move="linear" movepow="100" alpha="$FF" mulcolor="$FFFFFF" addcolor="$000000" blend="pass" texfilter="pass" speed="100" imgfilter="none" voltype="se" vol="100" dchannel="0"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
[stopse channel="1"]
[stopse channel="2"]
[endif]
[eval exp="0"]
[stopbgm]
[cm]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg06a.png"]
[layopt layer=12 page=fore visible=false]
[playse storage="data5/効果音/se227.ogg" channel="1"]
[playbgm storage="data1/音楽/bgm11.ogg"]
２階に上がって、ルナ様の部屋の前に立つ。そしてノックする前に、ちょんちょんと肩をつつかれた。
[p]
[voice storage="data1/ボイス/v_hok3066.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ルナ様ならお休みになられているよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2198.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ、北斗さん……お疲れ様です」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_hok3067.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「お嬢様から話は聞いたかい？　ショーの前と後ろで、状況が劇的に変わってしまったこと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
[voice storage="data1/ボイス/v_hok3068.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「それもこれも、朝日が頑張って衣装を形にしたからだ。改めてお礼を言うよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2199.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ……私も夢中で作っているうちに、楽しいなと思っていましたから。そんな状況じゃないと、怒られてしまいそうですが」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok3069.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「いや。悲壮な覚悟をして作る服というのも、あるといえばあるのだろうけど……被服は着る側も作り手も、楽しむことが理想だと思うよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
北斗さんの言う通りだと思うので、僕は首肯した。久しぶりに、北斗さんがはにかんだ笑顔を見せる。
[p]
[voice storage="data1/ボイス/v_hok3070.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……私はもう、君のことも主人として接するべきなんだろうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2200.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「しゅ、主人……私は、一介のメイドですから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok3071.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「いずれは瑞穂様と……ということなら、私は君に仕えることになる。二君を持つというのは果たしていいことなのかどうか……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa2201.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は、北斗さんのことを……その、ひとりの友人だと思っていますから。これからも同じように仲良くしたいです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok3072.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「友人……そうか。はっはっはっ……」
[p]
[image layer=1 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data1/ボイス/v_hok3073.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「そうだね……私も君とは友人のままがいい。そうして、瑞穂様を主人と呼び続ける。忠臣は二君に仕えずだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2202.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。これからもよろしくお願いします」
[p]
[voice storage="data1/ボイス/v_hok3074.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……あまりそんな、子犬のような目で見ないでくれないか。君が男だっていうのを、未だに疑いたくなる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[voice storage="data11/ボイス/v_asa2203.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……あっ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
そういえば北斗さんは、裸を見られたら結婚しなきゃいけない掟があるって聞いてたんだ……本当かどうか、僕は確かめる責任がある。
[p]
[playbgm storage="data1/音楽/bgm23.ogg"]
[voice storage="data11/ボイス/v_asa2204.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「す、すみません北斗さん、あの……私、その、見ちゃったから……で、でもっ、結婚は……っ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok3075.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……瑞穂お嬢様から聞いてしまったんだね。そう……だから私は、君の男性の姿を見たことを思い出しても、なかなか認められなかったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_18.png"]
[voice storage="data1/ボイス/v_hok3076.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「心配しなくてもいいよ、気持ちの整理はついている……私は、こう考えることにしたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data1/ボイス/v_hok3077.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「今の君は誰が見たって女性に見える。そのかっこうで私の前に居てくれているうちは、私は掟に従わずに済む」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa2205.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……じゃ、じゃあ。私がもし、男性の格好をしていたら……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok3078.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……その時のことは、その時に考えよう。それじゃ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_12.png"]
[layopt layer=1 page=fore visible=false]
[voice storage="data11/ボイス/v_asa2206.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あのっ……それだと北斗さんは、ずっと……ま、待ってください！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
北斗さんは呼び止めても、手を上げて応じただけで歩き去ってしまう。北斗さんがずっと瑞穂のお付きをしているとしたら、僕は彼女の心の平穏のためにも、ずっと女装をしてないといけない。瑞穂と恋人として過ごすうえで、男らしく振る舞う必要があるときは……そのときは、北斗さんに誠心誠意をこめて謝るしかないな。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
自室に戻ってくると、瑞穂が制服のままで、僕が作業机で使っている椅子に座っていた。
[p]
[voice storage="data1/ボイス/v_miz3447.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「おかえりなさい、朝日。ルナはどうしてた？」
[p]
[playbgm storage="data1/音楽/bgm00.ogg"]
[voice storage="data11/ボイス/v_asa2207.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様はお休み中で、北斗さんと少し話してたんだ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3448.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう……北斗が従わなきゃいけない、掟のことを話してたの？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_12.png"]
[voice storage="data11/ボイス/v_asa2208.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは、私が女性の格好をしていれば大丈夫っていうことになったから」
[p]
[voice storage="data1/ボイス/v_miz3449.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「わぁ、素敵。それなら、朝日はずっとそのまま、女の子の朝日のままでいてくれるのね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_09.png"]
[voice storage="data11/ボイス/v_asa2209.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……瑞穂の婚約者としては、男に戻らないといけないけど。それ以外は、女装してないとね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_13.png"]
[voice storage="data1/ボイス/v_miz3450.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……婚約者……」
[p]
[voice storage="data11/ボイス/v_asa2210.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……あれ？　あ、ご、ごめん。まだ婚約者っていうのは、気が早かったかな」実家に報告すればいろいろ言われると思うけど……反対されて瑞穂を諦めるなんて、絶対にあり得ない。
[p]
[voice storage="data1/ボイス/v_miz3451.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん……嬉しい。朝日がそこまで考えてくれてて」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_14.png"]
[voice storage="data1/ボイス/v_miz3452.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お父様もね、自分たちより、大蔵の方が結婚に対して厳しいかもしれないって言っていて……いざというときは、うちで養子に引き取るって言ってくれたの」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_10.png"]
[voice storage="data11/ボイス/v_asa2211.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……瑞穂のお父さんにもご挨拶しないと。初めは怖い人かと思っていたけど……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
瑞穂のお父上は、娘のことを心配してただけなんだ……本当に。そんな愛娘を連れていってしまう僕には、良い感情が無いのかと思っていた。でも、それは思い込みだったみたいだ。
[p]
[voice storage="data11/ボイス/v_asa2212.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂のお父さんは、僕のことは……女装してることは、もう話した？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3453.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ。さっき実家に電話をしたのよ、朝日とのことを認めてくれたことのお礼をしようと思って」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz3454.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そのときに、女装のことも話しちゃった。女の子みたいに綺麗で、私より可愛いって」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_04.png"]
[voice storage="data11/ボイス/v_asa2213.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それは……随分と、思い切ったことをしたね」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3455.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん、大丈夫。日舞には、女形もあるから……お父様も、女性の着物を着て踊ることがあるの」
[p]
[image layer=2 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_2_00.png"]
[voice storage="data1/ボイス/v_miz3456.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それで、一度稽古をつけてみないかって。それだけ女性のたしなみが身についているなら、一番の関門は超えてしまっているから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa2214.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私が日舞を……？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3457.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ええ。そうしたら……私が実家に帰って家元を継ぐとき、夫婦で出来るし……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_10.png"]
[voice storage="data1/ボイス/v_miz3458.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お母様は、お着物のデザインを教えてくれると思う。でも……朝日は、和服にはあまり興味がないのかな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_13.png"]
僕が志していたのは、ジャンのような先鋭的なデザイン……母さまと暮らした異国の風合いを感じさせる服だ。でも……瑞穂のデザインした衣装を作ってるとき、僕はとても楽しかった。そうやって新しく、好きなものを見つけることだってあるんだ。
[p]
[voice storage="data11/ボイス/v_asa2215.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂は、これからも和風の衣装を作り続けるの？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3459.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……進路は出来れば、卒業した後に決めたいと思っているの。だって私は、まだ朝日をアイドルにすること、全然諦めてないもの」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2216.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……芸能事務所の人たちは、瑞穂をスカウトしたいみたいだけど」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3460.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そ、それは……私がみんなの前に出たから、そういうことになっただけで……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_13.png"]
[voice storage="data11/ボイス/v_asa2217.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂はまだ分かってないんだね……自分が本当に可愛いんだってことを」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3461.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「アイドルが恥ずかしいからって、そんなこと言ってもだめよ。私より朝日のほうが可愛い」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_15.png"]
[voice storage="data11/ボイス/v_asa2218.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん、瑞穂のほうが可愛い。それだけは譲れないから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3462.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……もう。先に譲れないって言われたら、何も言えなくなっちゃう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_12.png"]
[voice storage="data11/ボイス/v_asa2219.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……でも、本当に可愛いと思ってる。今だって」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
制服姿の瑞穂は、町の人みんなが振り返らずにいられないくらい可憐だ。国民的美少女と例えても、大げさじゃないくらい。
[p]
[stopbgm]
[voice storage="data1/ボイス/v_miz3463.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日、この制服ってどう思う？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_12.png"]
[playbgm storage="data1/音楽/bgm41.ogg"]
[voice storage="data11/ボイス/v_asa2220.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……ご、ごめん、じっと見ちゃって。やっぱり似合うな、と思ってて……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3464.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……朝日の目を見てれば、何となく分かるっていうか……その……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_14.png"]
[voice storage="data11/ボイス/v_asa2221.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ち、違うよ？　ちょっとその……ええと、純粋に可愛いなと思ってたんだよ。本当に」真昼のうちからそんなことを考えてると思われたくなくて、取りつくろってしまう。けれど、それで誤魔化すことが出来るほど彼女は甘くはなかった。
[p]
[voice storage="data1/ボイス/v_miz3465.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日？　私の目を見て、同じことを言ってみて」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_11.png"]
瑞穂は少し真剣な顔をして、じっと僕を見つめてくる……僕はその視線に向かい合おうとするけれど、照れて目をそらしてしまった。
[p]
[voice storage="data11/ボイス/v_asa2222.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……うちの学院に制服があってよかったな……なんてしみじみ思ってたら、変だと思うよね」
[p]
[voice storage="data1/ボイス/v_miz3466.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……そんなに気に入ってくれてるなら、早く言ってくれたらいいのに」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_10.png"]
[voice storage="data11/ボイス/v_asa2223.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こういうことは、素直に言いにくいから……恥ずかしいよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
交際を始めたときっていうのは、こうなんだろうか。二人きりになると、自然に意識し始めてしまう。お屋敷に暮らしている以上、二人だけで過ごしたり、一緒に出かけたりする時間は多くはとれない。そのこともまた、僕の気持ちの後押しをする。……瑞穂も同じ気持ちでいてくれてるのがわかる。彼女が僕を見る目が、次第に熱を帯び始めているから。
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/bg/bg_wh.png"]
[facehide]
[image layer=13 page=fore storage="data2/画像/ev/miz06a.png"]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_miz3467.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日……」キスをする前に、言葉はもう必要なくなっていた。僕は瑞穂の肩に手を置いて、そっと頬に触れる。
[p]
[image layer=13 page=fore storage="data2/画像/ev/miz06b.png"]
[voice storage="data1/ボイス/v_miz3468.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……んっ……」彼女の柔らかな唇をふさぐ。僕はもう、その感触を身体で覚えてしまっている。
[p]
[voice storage="data1/ボイス/v_miz3469.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ちゅっ……んむ……」
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/bg/bg_bl.png"]
瑞穂に倣って目を閉じて、唇を重ねて、優しく吸い合う行為に没頭する。二人がキスを交わすかすかな水音と、衣擦れの音だけが耳に響く。
[p]
[layopt layer=13 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_0_0_13.png"]
[faceimg show="true"]
[voice storage="data1/ボイス/v_miz3470.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ふぁ。朝日……もうやめちゃうの？」
[p]
[voice storage="data11/ボイス/v_asa2224.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「このまましてると、止まれなくなりそうだから……こんな明るい時間から、いいのかなと思って」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
みんな帰ってきてる家でするっていうのは、大胆というか……下手をしたら、急いで着替えたりしなきゃいけない可能性もある。
[p]
[voice storage="data1/ボイス/v_miz3471.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日は暗いところでしないと、恥ずかしい？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_0_0_11.png"]
[voice storage="data11/ボイス/v_asa2225.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕じゃなくて、瑞穂のほうが……前にしたときより、全然見えちゃうよ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3472.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日になら見られてもいいし……見て欲しい……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_0_0_10.png"]
[voice storage="data11/ボイス/v_asa2226.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……そ、そっか……」話してるうちに、徐々に僕のほうが瑞穂に押されてきてしまう……今の一言で、もうおさまりがつきそうもなくなってしまった。
[p]
[voice storage="data11/ボイス/v_asa2227.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……じゃあ……しようか、瑞穂」
[p]
[voice storage="data1/ボイス/v_miz3473.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……は、はい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_0_0_13.png"]
[voice storage="data11/ボイス/v_asa2228.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……本当に可愛いね、瑞穂は」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
つい敬語になってしまった瑞穂が愛らしく思えて、僕は彼女の艶やかな髪を撫でる。瑞穂はくすぐったそうにしながら、髪に触れる僕の手を握った。
[p]
[voice storage="data1/ボイス/v_miz3474.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……まだ慣れてないから、優しくしてね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_0_0_10.png"]
[voice storage="data11/ボイス/v_asa2229.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……うん」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
もう一度キスを交わして、互いの意志を確かめ終わる……窓からは、午後の暖かな光が差し込んでいた。
[p]
[layopt layer=2 page=fore visible=false]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[playbgm storage="data1/音楽/bgm42.ogg"]
瑞穂はベッドに座って、僕の方を見やる。制服のスカートから覗いたひざが眩しく見える。僕の視線が恥ずかしいのか、瑞穂は足を閉じたそうにしてる……その仕草が、僕の目にすごくコケティッシュに映る。
[p]
[voice storage="data1/ボイス/v_miz3475.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「見せたいって言ったのに恥ずかしがってるなんて、ダメかな……潔くないよね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_0_0_13.png"]
[voice storage="data11/ボイス/v_asa2230.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことないよ。恥ずかしがってても、見せて欲しい……っていうと、意地悪かな」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
聞いてみると、瑞穂は顔を真っ赤にして僕の表情をうかがう……その恥じらいこそが、僕の身体の芯を熱くするひとつの要素だった。
[p]
[voice storage="data1/ボイス/v_miz3476.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あまりじっとは見ないでね……って言っても無理かな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_0_0_10.png"]
[voice storage="data11/ボイス/v_asa2231.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あはは……ごめんね、じっと見ずにはいられないと思う」
[p]
[voice storage="data1/ボイス/v_miz3477.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……恥ずかしい……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_0_0_13.png"]
瑞穂はそう言いつつも、スカートをたくし上げる。そして……その下に隠されていた、すべらかな脚が露わになった。
[p]
[cm]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[facehide]
[image layer=12 page=fore storage="data2/画像/ev/miz17a.png"]
[qlie tag="savefilter" arg="1"]
[voice storage="data11/ボイス/v_asa2232.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「……んくっ」
[p]
[voice storage="data1/ボイス/v_miz3478.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日、喉が鳴ってる。そういえば朝日、喉仏が全然出てないね。男の人って出るんでしょう？」
[p]
[voice storage="data11/ボイス/v_asa2233.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「昔から、男っぽくならないなと思ってて……そのままで、ここまで来ちゃったんだ」
[p]
[voice storage="data11/ボイス/v_asa2234.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……でも、やっぱり本物の女の子にはかなわないな」
[p]
[voice storage="data1/ボイス/v_miz3479.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「っ……」柔らかそうな太腿……その奥にある、可愛い下着。瑞穂は恥じらいつつも、そこを見る僕の視線を甘んじて受けていた。制服の彼女にこんな扇情的な格好をさせている……そう思うと、正直な僕の半身が、熱く火照って疼き始める。
[p]
[voice storage="data11/ボイス/v_asa2235.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……触るよ、瑞穂」
[p]
[voice storage="data1/ボイス/v_miz3480.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……ん、んん……や……くすぐったい……」両手で足を広げるようにして、太腿を撫でる。一時は痩せてしまっていたけど、むっちりとした健康的な肉付きに、すごく安心させられる……。
[p]
[voice storage="data11/ボイス/v_asa2236.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「よかった……瑞穂、一時はすごく痩せちゃって心配だったけど。すっかり戻ってるね」
[p]
[voice storage="data1/ボイス/v_miz3481.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……んっ……くぅ……ユーシェにも自慢できるくらいだったのに……朝日のごはんが、美味しいから……」
[p]
[voice storage="data11/ボイス/v_asa2237.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……気になるなら、一緒に運動しようか？　私も最近、運動不足だから」
[p]
[voice storage="data1/ボイス/v_miz3482.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……朝日に嫌われちゃったら、困るから……あっ、あぅぅっ……」話しながら、僕は瑞穂の内ももをすべすべと撫でて、時折ほぐすようにむにむにとつかむ。……僕はやっぱり男なんだな、って思う瞬間だ。大切な女の子の身体に触れて、こんなに感激しているんだから。
[p]
[voice storage="data1/ボイス/v_miz3483.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……はぁっ、はぁっ……朝日……あ、あんまり触ると……んぅっ……」僕は次第に、触れるところをショーツのほうに近づけていた。少し冷たかった瑞穂の太腿は、もうすっかり熱くなっている。そこからは、惹きつけられるような甘酸っぱい匂いがする。瑞穂が感じてくれてる証拠だ……すごく嬉しい。
[p]
[voice storage="data11/ボイス/v_asa2238.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……瑞穂、濡れてきちゃってる。そろそろ脱いだほうがよさそうだね」
[p]
[voice storage="data1/ボイス/v_miz3484.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ぬ、濡れてるっていうのは……恥ずかしいから言わないで」
[p]
[voice storage="data11/ボイス/v_asa2239.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……ご、ごめんね。恥ずかしいことばっかり言って……私、はしたないよね」
[p]
[voice storage="data1/ボイス/v_miz3485.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……そういうことしてる時だから、仕方ないけど……もう、心臓がどこかいっちゃいそう……」それだけドキドキしてくれてるんだな……僕もそうだ。瑞穂のこんな姿を見てるうちに、理性がだんだん薄れてしまいかけてる。……もっと瑞穂に感じて欲しい。けれど彼女を驚かせないように……気持ちが少しずつ高まっていくように。くれぐれも慎重になる必要があった。
[p]
[voice storage="data11/ボイス/v_asa2240.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂……腰を浮かせて。私が脱がせてあげる」
[p]
[voice storage="data1/ボイス/v_miz3486.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日、あんまり『僕』って言わないのね……女の子としてるみたいな気分になっちゃう……」
[p]
[voice storage="data11/ボイス/v_asa2241.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、えーと……大丈夫、ちゃんと男だから」
[p]
[voice storage="data1/ボイス/v_miz3487.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……そうなんだけど……朝日がもし本当に女の子でも、私……って、少し考えちゃって」
[p]
[voice storage="data11/ボイス/v_asa2242.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……もしそういう世界が別にあって……女の子同士でも、瑞穂と恋人になりたい。そう、本気で思ってる」
[p]
[voice storage="data1/ボイス/v_miz3488.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……うん。私も……」
[p]
[image layer=12 page=fore storage="data2/画像/ev/miz17b.png"]
瑞穂が腰を上げてくれたところで、手をスカートの奥に差し入れて、下着の腰の部分に指を通す。そして、するすると下ろしていく。
[p]
[voice storage="data1/ボイス/v_miz3489.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ど、どうぞ……ごらんください」テレビのキャスターさんみたいな口調で言う瑞穂。緊張すると敬語が出るのが、くせになってきてる……そういうところも可愛い。
[p]
[voice storage="data11/ボイス/v_asa2243.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「恥ずかしかったら、スカートは自分で上げなくてもいいんだよ」それでも瑞穂は自分でスカートを持って見せてくれる。こうして見てみると、瑞穂はかなり薄い……というか、ヘアが申し訳程度にしか生えていなかった。
[p]
[voice storage="data1/ボイス/v_miz3490.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……このほうが、朝日がしやすいかなと思って」
[p]
[voice storage="data11/ボイス/v_asa2244.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……ありがとう。足はもう少し開いて……」
[p]
[voice storage="data1/ボイス/v_miz3491.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……や、やぁぁっ……」足を広げる瞬間、瑞穂が耐えかねたような声を出す……けれど、力を抜いてくれる。まだ触れていないそこから、蜜が一筋こぼれている……僕はそれを、人差し指でそっと拭い取った。
[p]
[voice storage="data1/ボイス/v_miz3492.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぁっ……あっ……あぁ……んんっ……」淫蜜をまとわせた指先を膣口に差し入れる。するとピンクの秘肉がひくつきながら、くぷくぷと僕の指を半ばまで受け入れてくれた。
[p]
[voice storage="data1/ボイス/v_miz3493.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁ……っ、あぁ……あっ、だめ……そこ……そこは……」人差し指を差し入れたまま、ゆっくり、気が遠くなるほどゆっくりかき回す。そうすると、さらに愛液がにじんできて滑りが良くなってきた。……前より濡れやすくなってる……膣内を一本の指でマッサージしていくと、瑞穂は時折引きつるような息をして身体を震わせていた。
[p]
[voice storage="data11/ボイス/v_asa2245.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂……どのあたりが気持ちいい？」指をかき回しながら尋ねると、瑞穂は僕の手を押しとどめるようにしながら、辛うじて答えてくれた。
[p]
[voice storage="data1/ボイス/v_miz3494.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……そこ……そのあたり……ふぁぁっ……あぁぁっ……！」瑞穂が感じてるのは……半ばまで指を差し入れた先、少し広くなっているところ。その上のざらついた部分に指が当たると、ぴくぴくと膣口の括約筋が締めてくる。僕はいったん指を引きぬいて、粘性の出てきた愛液で彼女の陰部を濡らす。そうしてから、今度は一番長い中指を膣口に差し入れていく。
[p]
[voice storage="data1/ボイス/v_miz3495.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……っ、んぁ……あぁっ……朝日……私、もう……もうだめ……いきそう……」前より濡れ方が激しいし、時折我慢するみたいに震えているから、そうなのかなと思っていたけど……。……瑞穂のいきそうな時の顔、すごく可愛い。時折僕の愛撫を止めようとしてやめる彼女の仕草に、悪戯心をくすぐられてしまう。
[p]
[voice storage="data11/ボイス/v_asa2246.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……こっちの方も一緒にするよ、瑞穂」
[p]
[voice storage="data1/ボイス/v_miz3496.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「だ、だめ……もういきそうって言ってるのに……っ、はぁぁっ……あぁっ、あっ……ぁ……」僕は右手の中指をにゅるにゅると瑞穂の秘洞に出し入れしながら、もう片方の指で陰核をいじり始める。前にも触って、彼女が感じると分かっている場所……そこを、人差し指と親指で挟み込んで愛撫する。
[p]
[voice storage="data1/ボイス/v_miz3497.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぁっ……あっ、あぁっ……んっ、んぅぅぅっ……！」両手の指を使って愛撫を始めていくらも経たないうちに瑞穂が足を広げたまま、何度か身体をのけぞらせて震える。中に入れた指がぎゅぅっと長く締め付けられたあと、力が抜けて解放される。僕はしばらく指を動かさず、陰核を攻めるのもやめて、瑞穂の様子を見ていた。
[p]
[voice storage="data1/ボイス/v_miz3498.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……はぁっ、はぁっ……朝日、大丈夫……？　疲れてない……？」肩で息をしながら、僕のことを案じてくる瑞穂……彼女は本当に優しい。
[p]
[voice storage="data11/ボイス/v_asa2247.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「全然元気だよ。瑞穂の可愛い所を見てると、無限に元気になるから」
[p]
[voice storage="data1/ボイス/v_miz3499.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そう……あっ、ま、待って……んんっ、だめ……まだいったばかりで……っ、ふぁぁ……！」瑞穂の返事を聞いたところで、ふたたび愛撫を再開する……今度は指を二本に変えて、ゆっくり奥まで入れてみた。……ひだを押し分けて奥までいっても、まだ余裕がある……僕のを入れると、ちょうど奥に当たるくらいだったからな。
[p]
[voice storage="data1/ボイス/v_miz3500.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あぅぅっ……くっ、うぅ……ま、また……んぁっ……あっ、はぁぁっ……！」瑞穂が身体を震わせ始めたところで、僕は中に入れていた指をぬるりと引きぬく。ぽたぽたと愛液が落ちて、シーツの上にしみを作った。……瑞穂の中は熱くて、もうどろどろになってる。けれど一つになる前に、もう一回いかせてあげよう。あげよう……なんて、自分の頭がおかしくなってしまったのかと思う。でも、瑞穂が可愛いから仕方がない。
[p]
[image layer=12 page=fore storage="data2/画像/ev/miz17c.png"]
[voice storage="data1/ボイス/v_miz3501.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「くぅぅっ……うぅっ……だ、だめ……これ以上いったら、もう……っ」
[p]
[voice storage="data11/ボイス/v_asa2248.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……もう、続けられなくなっちゃうかな？」瑞穂は弱々しく頷く……そうか、あんまり可愛いからって無理をさせちゃいけないな。
[p]
[voice storage="data1/ボイス/v_miz3502.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……も、もう一回だけなら……我慢出来る……かも……」……またも、くらくらするほど可愛い反応をされてしまった。僕もそろそろ、我慢できなくなってきた……そろそろ瑞穂の中に入れたい。押さえつけた部分に鈍い痛みを感じながら、僕はさっきよりも感じさせてあげられるように、皮を被った陰核を指で弄り始めた。
[p]
[image layer=12 page=fore storage="data2/画像/ev/miz17b.png"]
[voice storage="data1/ボイス/v_miz3503.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ひぅっ……ん、んぁっ……あっ、や……やぁぁっ……、はぁっ……ぁっ……」親指で陰核の皮をきゅっと押し上げて剥く。そしてその中に見えたピンク色の小さな突起を、両手の人差し指で交互にぷにぷにと押し始める。
[p]
[voice storage="data1/ボイス/v_miz3504.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ぁ……あぁ……っ、んぅぅっ……だめ……いく……いくっ……」皮を被ってる部分なのに綺麗にしてある……こんなに敏感なところなのに。偉いな、なんて思ってしまう。さらに充血して膨らんできた陰核を両手の薬指で弄りながら、残りの指で陰唇をなぞるように愛撫し続けた。
[p]
[voice storage="data1/ボイス/v_miz3505.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ふぁぁぁっ……！！」
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh2.png"]
二度目は一度目よりも深く達して、瑞穂は足を広げたままでビクン、ビクンと断続的に身体を震わせる。
[p]
[voice storage="data11/ボイス/v_asa2249.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……可愛かったよ、瑞穂。気持ちよかった？」
[p]
[voice storage="data1/ボイス/v_miz3506.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……はぁっ……あぁ……っ、んんっ……」すぐに返事をすることも出来ずに、瑞穂はあさっての方向を見てる……ちょっとやりすぎたかな、と心配になったところで、瑞穂の震えがようやく止まってきた。
[p]
[image layer=12 page=fore storage="data2/画像/ev/miz17c.png"]
[voice storage="data1/ボイス/v_miz3507.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……そろそろ指じゃなくて、朝日のが欲しい」
[p]
[voice storage="data11/ボイス/v_asa2250.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……一日じゅう抑えつけてたけど、大丈夫かな？」
[p]
[voice storage="data1/ボイス/v_miz3508.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「大丈夫……朝日のならなんでもいい。もうがまんできない……」
[p]
[voice storage="data11/ボイス/v_asa2251.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……わかった。すぐ入れてあげる」
[p]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=12 page=fore visible=false]
我ながら何を言ってるんだろうと思うけど、もう恥ずかしがってる場合じゃない。僕は拘束を剥がして下着を脱いだ。そうして振り返ると、瑞穂が制服をはだけている……そして、上着を脱いだところで僕の方を恥ずかしそうに見た。
[p]
[voice storage="data1/ボイス/v_miz3509.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……熱くなってきたから、私も脱ごうと思って」
[p]
[voice storage="data11/ボイス/v_asa2252.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうだね……冬だっていうのに。私もすごく熱い……」暖房を切っても問題ないくらい、瑞穂を愛撫しているうちに熱気がすごいことになっていた。あとでシャワーを浴びないといけないな……。
[p]
[cm]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[image layer=12 page=fore storage="data2/画像/ev/miz18a.png"]
瑞穂は自分が座ってしてもらったからと、今度は自分から動いてすると言ってくれた。僕がベッドの上に寝そべると、瑞穂はそろそろと跨いでくる。そうしてスカートをめくり上げると、既に天上を向いているものを見て息を飲んだ。
[p]
[voice storage="data1/ボイス/v_miz3510.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日、やっぱり大きい……こんなの、どうやってしまってるの？」
[p]
[voice storage="data11/ボイス/v_asa2253.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そのあたりはもう、慣れとしか言いようがないね……意外と、何とかなるものだよ」
[p]
[voice storage="data1/ボイス/v_miz3511.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうなの……？　でも、これからは無理しないでね。痛かったら言ってね」ここまで労ってもらえるだけで、ありがとうって言いたい気分だ。僕は自分の男の部分に、辛い思いをさせすぎているから。
[p]
[voice storage="data11/ボイス/v_asa2254.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……瑞穂、そろそろいいかな」
[p]
[voice storage="data1/ボイス/v_miz3512.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そ、そうね……いきます。かちかちに硬くて……それに熱い……」瑞穂のあたたかい手が、僕の半身に添えられる。そのときに指が皮に触れて、つるんと亀頭が剥き出しになった。
[p]
[voice storage="data11/ボイス/v_asa2255.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……く……」
[p]
[voice storage="data1/ボイス/v_miz3513.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ご、ごめんね朝日、大丈夫？　痛かった？」少しひっぱられるような痛みはあったけれど、それよりも気持ちいい方が大きい……鈴口から、とろりと先走りが流れてしまう。
[p]
[voice storage="data11/ボイス/v_asa2256.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私は大丈夫……早く、瑞穂とひとつになりたいな。待っているほうが、苦しいから」
[p]
[voice storage="data1/ボイス/v_miz3514.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……うん。待たせてごめんね……んんっ……」剥き出しになったピンク色の亀頭が、ぐぶっと瑞穂の入り口にはまる。僕が肉棒の根本を支えると、瑞穂はそのままそろそろと腰を下ろしてくれた。
[p]
[image layer=12 page=fore storage="data2/画像/ev/miz18b.png"]
[voice storage="data1/ボイス/v_miz3515.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あぁっ……入って……朝日の……ふぁぁんっ……！」
[p]
[voice storage="data11/ボイス/v_asa2257.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うぁ……あぁっ……瑞穂……」一度目につながった時とは違う……十分に濡れそぼった瑞穂の膣は、僕のものをきつく締めながら奥まで受け入れてくれる。……一瞬、我を忘れてしまいそうになるほどの快楽。一度目の行為は気持ちによる感動が大きかったけど……今は、ただひたすら大きな快楽に感嘆するほかない。
[p]
[voice storage="data1/ボイス/v_miz3516.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ま、待って……朝日。思った以上に気持ちよくて……動けない……」
[p]
[voice storage="data11/ボイス/v_asa2258.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……私も……私も、すごく……いいよ……」
[p]
[voice storage="data1/ボイス/v_miz3517.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……はぁっ、はぁっ……あっ……あぁ……すごい……」瑞穂はぎこちなく腰を動かし始める……ぎゅうぎゅうに膣内に収まっていた肉棒が、絞り上げるように引きぬかれ、再び奥までじゅぶっ、と音を立てて受け入れられる。
[p]
[voice storage="data1/ボイス/v_miz3518.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふぁっ……くぅ……うぅんっ、ぁ……はぁぁっ……」
[p]
[voice storage="data11/ボイス/v_asa2259.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くぅっ……うぅ……瑞穂、もう少しゆっくりでいいよ……すぐにいっちゃいそうだから……」
[p]
[voice storage="data1/ボイス/v_miz3519.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……んんっ……私だって……もう、二度もいってるから……朝日も、それだけ……いってもいいよ……っ」
[p]
[voice storage="data11/ボイス/v_asa2260.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……じゃあ、こっちからも動くよ。瑞穂……」僕の場合は、短時間で二回もいくのは無理かな……と思ったけれど。瑞穂はもう痛くないみたいだし……前より激しくしても大丈夫だろう。服の生地をひっぱって伸ばしてしまわないように気をつけつつ、瑞穂の腰に手を添える。そうして、ゆっくり突き上げるように腰を動かし始めた。
[p]
[image layer=12 page=fore storage="data2/画像/ev/miz18c.png"]
[voice storage="data1/ボイス/v_miz3520.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁっ……あっ、あぁ……くぅぅっ……うっ、うぅんっ……」次第に瑞穂の感じ方が変わり始める。愛液にぬるんだ瑞穂の中は、どんな角度で肉棒を突き入れても柔軟に受け入れてくれる……何も心配することなく、快感に浸っていられる。
[p]
[voice storage="data11/ボイス/v_asa2261.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くぅっ……うぅ……瑞穂……」
[p]
[voice storage="data1/ボイス/v_miz3521.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んぁっ……あぁ……はぁっ、ぁ……ん、んくぅぅっ……うぅっ……」瑞穂はもはや夢中になって、僕の胸に手を添えるようにしてバランスを取り、腰を動かしている。僕のものはぬるんだ柔肉で、絶え間なく摩擦され続ける……もう少し我慢出来るかと思ったけれど、逃れられない絶頂が近づいてくる。僕は大きく揺れるブラに収まったままの瑞穂の胸に手を伸ばして、下から支えるようにして揉む。すると、瑞穂も手を添えて応えてくれた。
[p]
[voice storage="data1/ボイス/v_miz3522.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁっ、はぁっ……あぁ……朝日……初めてのときと全然違う……」
[p]
[voice storage="data11/ボイス/v_asa2262.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……僕も、気持ちいい……凄くいいよ……っ、あぁ……」ぎしぎしとベッドを軋ませながら、僕は瑞穂の身体を跳ね上げるようにして動き続ける……時折胸に触れたり、腰に手を添えたりしながら。
[p]
[voice storage="data11/ボイス/v_asa2263.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ああ……いく。そろそろいくよ……瑞穂……っ！」
[p]
[voice storage="data1/ボイス/v_miz3523.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「きて……我慢しないで……いっぱい出して、朝日……はぅぅっ……！」じゅぷっ、じゅぷっと音を立てながら、最も感じる粘膜をこすり合わせる……愛液でぬるみきり、熱く蕩けた膣道の奥壁に、僕の肉棒がちょうどこすれる。膣奥……つまり子宮。そこを突きあげないように加減しつつ、僕はすでに快楽で痛いくらいに痺れきった肉棒を、一心に愛する人の中に送り込みつづけた。
[p]
[voice storage="data11/ボイス/v_asa2264.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「くぅっ……あ……いく……っ！」
[p]
[cm]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh.png"]
[image layer=12 page=fore storage="data2/画像/ev/miz18b.png"]
[voice storage="data1/ボイス/v_miz3524.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ふぁっ……ぁ……出てる……朝日のが……」
[p]
[voice storage="data11/ボイス/v_asa2265.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ぁ……あぁっ……」瑞穂の中で、僕のものが大きく脈動して……下半身から熱いものが溢れ、肉茎の中を走って迸り出ていく。
[p]
[voice storage="data1/ボイス/v_miz3525.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁっ、はぁっ……」瑞穂が息を落ち着けているあいだに、彼女の中から精液が逆流してくるのが分かる……少し前にしたばかりなのに、こんなに出るものなんだ……。……子供が出来たりとか、現実的に考えないといけないな。そろそろ抜かないと……このままだと、続けてもう一度したくなってしまう。
[p]
[voice storage="data11/ボイス/v_asa2266.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……瑞穂、腰を浮かせてもらっていい？」
[p]
[image layer=12 page=fore storage="data2/画像/ev/miz18c.png"]
[voice storage="data1/ボイス/v_miz3526.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……また大きくなってきてる……私は、朝日に二回してもらったから……んんっ……」瑞穂が僕のものを受け入れたまま、再び腰を動かし始める。ぐちゅっ、と音がして、奥から精液が押し出されてきてしまうのがわかった。
[p]
[voice storage="data11/ボイス/v_asa2267.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「み、瑞穂……このままするなんて……い、いいの……？」
[p]
[voice storage="data1/ボイス/v_miz3527.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……いいの。朝日が気持ちよくなってくれたら、それが一番……っ、はぁっ……あっ、んんっ……」
[p]
[voice storage="data11/ボイス/v_asa2268.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うぁ……あぁ……瑞穂……」いったばかりで続けてするなんて……と思ったけれど、瑞穂が動き始めて間もなく、肉棒の芯からじわじわと快楽が広がり始める……さっき射精する前と、遜色のない感覚だった。
[p]
[voice storage="data1/ボイス/v_miz3528.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日……朝日の胸は、このあたり……？」瑞穂が僕の服越しに、胸のあたりに触れる……愛撫してくれようとしてる。僕は彼女の手を導いて、乳首にあたる部分に手を触れさせた。
[p]
[voice storage="data1/ボイス/v_miz3529.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ここが、朝日の……くぅっ……うぅっ、ぁ……はぁぁっ……」
[p]
[voice storage="data11/ボイス/v_asa2269.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私も……瑞穂が、もっと気持ちよくなれるように……うぅっ……あっ、あぁ……」乳首を手でまさぐられる快感に耐えながら、僕は瑞穂とつながった部分に手を伸ばして、挿入しながら瑞穂の陰核を人差し指と中指で擦りはじめた。
[p]
[voice storage="data1/ボイス/v_miz3530.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「くぅっ……ぅ……あっ、あぁっ……いく……またいきそう……っ」その言葉通りに、愛撫に応じて瑞穂の中がきゅうきゅうと喜ぶように締め付けてくる……二度目の頂きに上り詰めるまで、僕は一心に動き続ける。
[p]
[voice storage="data11/ボイス/v_asa2270.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……あ……あぁ……僕も……僕も、また……いくっ……！」
[p]
[voice storage="data1/ボイス/v_miz3531.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……ぁ……はぅぅぅっ……！」
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh2.png"]
瑞穂は髪を振り乱し、白い首元をわななかせながら絶頂に達する……僕はそれを見届けたあとで、彼女の腰を浮かせて肉棒を引きぬいた。
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh.png"]
[image layer=12 page=fore storage="data2/画像/ev/miz18d.png"]
[voice storage="data1/ボイス/v_miz3532.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はぁぁっ……！」一度目で全て出し切ったと思っていたのに……肉棒の先から熱いものが幾度も迸り、瑞穂のお腹のあたりを汚していく。
[p]
[voice storage="data11/ボイス/v_asa2271.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……っく……ぅぅ……ぁ……」僕は最後の一滴までを自分の手で絞ったところで、急速な脱力感に襲われる……僕が連続でするのは、二回が限界みたいだった。
[p]
[voice storage="data1/ボイス/v_miz3533.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……いっぱい出たね、朝日……あっ……出てきちゃう……」僕のもので塞がれていた瑞穂の膣内から、とろとろと精液が溢れてくる……もうシーツがぐちゃぐちゃになってしまってる。精液と愛液の匂いが混じって、部屋に入っただけでしていたことを悟られてしまうくらい……ほんとに凄かった。
[p]
[voice storage="data1/ボイス/v_miz3534.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……気持ちよかった……初めが痛かったから、怖かったのに……全然違ってた」
[p]
[voice storage="data11/ボイス/v_asa2272.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……私も、前より良かった。次も気持ちよくさせてあげられるよう、頑張りたいな」
[p]
[voice storage="data1/ボイス/v_miz3535.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……次はとりあえず、朝日の服を脱がせてあげてからしたいな」僕のことも愛撫してくれようとしていたからな……直接胸を触られてたら、いくのを我慢してから抜くなんて無理だっただろう。愛撫した手で触れるわけにいかないから、今は撫でたりして労ってあげられないけど……シャワーを浴びたあとで、いっぱい瑞穂を抱きしめてあげたいと思った。
[p]
[cm]
[qlie tag="savefilter" arg="0"]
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
[jump storage="scenario/本編/H12_03A2.ks" target="*MAIN"]
