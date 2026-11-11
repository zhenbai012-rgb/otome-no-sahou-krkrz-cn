; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"恋人たちの午後\"|\"１２月下旬\""]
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
[image layer=0 page=back storage="data2/画像/bg/bg12f.png"]
[playbgm storage="data1/音楽/bgm50.ogg"]
ショーが終わった後の学院は、すっかりリラックスムードになっていた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_06.png"]
[position layer=3 page=fore left=$left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[position layer=4 page=fore left=$right top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_07.png"]
[voice storage="data1/ボイス/v_lun5292.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「……ふぁぁ。だめだな、緊張感が無くなってしまって。さすがの私も気が抜けたぞ」
[p]
[voice storage="data1/ボイス/v_ufj4381.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「本当ですわね……昼までしか授業がなくて良かったですわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[voice storage="data1/ボイス/v_min3475.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「もうすぐクリスマスだから、みんなその話ばっかりしてるね。心ここにあらずって感じ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2173.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……そういえば、そんな時期でしたね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[layopt layer=7 page=fore visible=false]
学院に来る前にも、イルミネーションが取り付けられているのを見かけた。夜になったら綺麗だろうけど、その時間はお屋敷に戻ってるから……ちょっともったいない。
[p]
[voice storage="data1/ボイス/v_min3476.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日は、瑞穂と二人で過ごしたいとか……？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_13.png"]
[voice storage="data1/ボイス/v_miz3396.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「えっ？　キリスト教圏の催しものなのに、私たちがパーティをするなんて変じゃない」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_07.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[position layer=5 page=fore left=$c_right top=0]
[image layer=5 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data1/ボイス/v_nan3051.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「七面鳥を焼く。小倉さんがさばくところから披露してくれる」
[p]
[layopt layer=6 page=fore visible=false]
[voice storage="data1/ボイス/v_sbj3212.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あなたもケーキを食べて、シャンパンを開けることに異存はないわけね。私はとっておきのチーズを用意しましょう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_01.png"]
[layopt layer=6 page=fore visible=false]
[voice storage="data11/ボイス/v_asa2174.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それはちょっと……サバトを行なっているような空気になってしまいます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
七面鳥もいいけど、お嬢様方の好みのクリスマス料理を用意しないとな。瑞穂はクリスマス自体に興味がない……か。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
考えていると、瑞穂が僕の様子を伺っていた。そして、みんなの様子も見てから言う。
[p]
[position layer=1 page=fore left=780 top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_miz3397.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あの……仏教徒の私も参加していいのかしら、クリスマスは」
[p]
[position layer=2 page=fore left=490 top=740]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun5293.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「宗教的なことは気にしなくていいんじゃないか。私は無神論者だしな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_09.png"]
[voice storage="data1/ボイス/v_sbj3213.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「私は全ての美は、神が与えたもうたものだと思っております。信仰する神はアフロディーテとヴィーナスということになるでしょうか」
[p]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_ufj4382.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「国旗が十字なのでよくキリスト教に熱心だと思われるのですが、実際はそうでもないですわ。私の家はプロテスタントですが、ミサにも滅多に行きませんし」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_min3477.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うちはなんだろう……仏教かな？　おばあちゃんに数珠もらって持ってるし」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_02.png"]
大蔵は無神論というか、創始者が神様みたいなところがあった。でも時と場合に応じて、相手の宗教を否定せずに許容する寛容さはある。……僕は母さまが亡くなってから、神様はいるものだと思ってる。天国がなかったら寂しいから。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz3398.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日はどう思う？　クリスマスって、私もお祝いしていいのかな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_08.png"]
[voice storage="data11/ボイス/v_asa2175.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……は、はい。いいと思います、せっかくの行事ですから……皆様、そろってお祝いいたしましょう」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun5294.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「この時期にテレビをつけると、そんな話ばかりやってるからな。ケーキ業界の陰謀に違いないが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_04.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_06.png"]
[voice storage="data1/ボイス/v_nan3052.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「あと、ホテル業界の陰謀」
[p]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_min3478.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、なんでホテル？　寒いから家の中でお祝いしたほうがいいじゃん」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_07.png"]
[voice storage="data1/ボイス/v_lun5295.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……わ、私はツッコミを入れるのがめんどくさい。他の連中に任せた……そうだ、ユーシェのところは三つ星ホテルを経営してたはずだな。説明してやれ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_13.png"]
[voice storage="data1/ボイス/v_ufj4383.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「何を説明してほしいんですの？　確かにクリスマスの宿泊予約は難しいって聞きますけれど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_07.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
本気で疑問符を浮かべているユルシュール様。クリスマスが恋人にとってそういう日だとは、全く考えてない……心が澄みわたりすぎてまぶしく見える。
[p]
[voice storage="data1/ボイス/v_min3479.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「三つ星？　あそっか、ホテルのご飯って美味しいもんね。でも背伸びしなくても、手作りのパーティ料理のほうがわくわくするよね」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data1/ボイス/v_miz3399.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふっ……そうね。クリスマスは普段と違って、私たちがキッチンに立つのもいいかも」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_04.png"]
[voice storage="data1/ボイス/v_lun5296.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あたふたしている朝日を観察するほうが楽しい気もするが、まあいい。たまには身体を動かさないとな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj4384.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「実家に居たらありえないことですから、ちょっぴり痛快ですわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_sbj3214.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ウィ。お嬢様が料理をされるのであれば、是非内密にお願いいたします。私は美しいという罪以外は、謝罪する気がなさげです」
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[position layer=3 page=fore left=$center top=0]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_01.png"]
[layopt layer=4 page=fore visible=false]
[position layer=5 page=fore left=$right top=0]
[image layer=5 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[position layer=6 page=fore left=$left top=0]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_hok3063.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「中途半端な日本語で、エベレストより高いプライドを披露されてもな。『なさげ』だとか、乱れた日本語をお嬢様に聞かせるな」
[p]
[voice storage="data1/ボイス/v_sbj3215.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「生きた日本語を使おうと思って、勉強した結果だよ。休暇中、しかるべきところに出入りしてね」
[p]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_min3480.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「しかるべきところ？　あー、なんかみんなの言ってることがよく分かんない。七愛、教えてー」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_nan3053.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……クラブとか。サーシャは、夜な夜な外に出ていって帰って来なかったりする」
[p]
[image layer=3 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data1/ボイス/v_sbj3216.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「夜にこそ行くべきところがありますから。もちろん、ジャンメール家のメイドとして恥ずかしくない行動を取っているわよ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_02.png"]
一気にサーシャさんについての謎が増えてしまった……今度連れていってもらおうかな。
[p]
[voice storage="data1/ボイス/v_miz3400.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日はそういうところに出入りしてはだめよ、アイドル入り前の身体なんだから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_05.png"]
[position layer=3 page=fore left=$left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_07.png"]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
[voice storage="data11/ボイス/v_asa2176.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……そ、そんな気配は全然無いと思います。むしろ瑞穂お嬢様のほうが」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun5297.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、そうだった。きのうネットで見たんだが、うちの学院のショーの様子が写真と一緒に紹介されてたぞ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_04.png"]
[voice storage="data1/ボイス/v_ufj4385.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんて書いてあったんですの？　あなたの工作じゃありませんこと？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_1_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_07.png"]
ルナ様は『君がいうな』という顔をしてから、スマートフォンを操作して件の画面を出した。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_03.png"]
[voice storage="data1/ボイス/v_lun5298.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほら、ここに。『アイドル新旋風　今、ファッション学校のショーが熱い！』って見出しで……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz3401.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「えっ……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_07.png"]
瑞穂が目を丸くするのも無理はなかった。画面にはどう見ても、はにかみながらインタビューを受ける瑞穂の姿が映っていたからだ。
[p]
[voice storage="data1/ボイス/v_min3481.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちょっ、何これ！　凄いよ瑞穂、なんかいっぱい事務所が目をつけてるって！　関係者談、って書いてある！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_07.png"]
[voice storage="data1/ボイス/v_nan3054.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「出どころが曖昧な感じ……ゴシップ記事によくあるけど」
[p]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_sbj3217.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ふぅん……悪意的なことは書いてないわね。ショーに招かれてた芸能関係の人が動いているっていうのは、ありえない話でもないでしょう」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_hok3064.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「しかし……このことが実家に知れるのは、少し心配です。瑞穂お嬢様はどうお考えですか？」
[p]
[voice storage="data1/ボイス/v_miz3402.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「え、ええ……どうしようかな、と考えていたのだけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_13.png"]
[voice storage="data1/ボイス/v_miz3403.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ひとつ、いいことを思いつきました。お父様の意向に従いつつ、私が私の夢を追いかける方法を」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[voice storage="data1/ボイス/v_lun5299.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……そっちの方向に行くか。まあ……それも瑞穂らしいか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_07.png"]
ルナ様は、ご両親と決別せざるを得なかった……そんな自分と瑞穂様を比べているんだろう。
[p]
[voice storage="data1/ボイス/v_miz3404.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ルナだって、ご両親のことはちゃんと心配してるじゃない。顔を立ててあげたりして……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun5300.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「心配というか……産んで、育ててもらった以上は、必要なことだからな。ただの義理立てだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data1/ボイス/v_ufj4386.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そればかりはルナに同意せざるを得ませんわね。自分の立場がどのようなものかは、重々分かっていますし」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_09.png"]
[voice storage="data1/ボイス/v_ufj4387.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私はまだ時間がかかりそうですけど、瑞穂と同じように探してみせますわ。自立しながら、家と付き合っていく方法を」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
凛々しい顔で言うユルシュール様を見ると、サーシャさんは感慨深そうに微笑みを浮かべる。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
……瑞穂が何を思いついたのか。それは、またあとで聞かせてもらおう。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
終業式が近いので、授業のほとんどは冬休み中の課題の説明に宛てられた。ショーを終えたあと、次に作りたい服を考えておくようにという課題。クラスメイトは頭を悩ませていたけど、お嬢様方はいつもしていることだと涼しげな顔だった。一日の授業を締めくくる、帰りのホームルーム。教室にやってきた八千代さんが、瑞穂の方をちらりと見やってから話を始めた。
[p]
[voice storage="data1/ボイス/v_yat3211.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「皆さん、授業はどうでしたか？　ショーが終わって気が抜けていると言われていますから、冬休みの間には引き締めておいてください」
[p]
[position layer=5 page=fore left=$center top=0]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_yat3212.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「何か連絡事項のある人は……ありませんか。では、着席のままで良いです。お疲れさまでした」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_04.png"]
[layopt layer=5 page=fore visible=false]
僕らも挨拶をして頭を下げる。お嬢様方が席を立つ中で、八千代さんは瑞穂の席までやってきた。
[p]
[voice storage="data1/ボイス/v_yat3213.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「花之宮さん、少しお時間をよろしいですか？　お話したいことがあるのですが」
[p]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[position layer=5 page=fore left=$c_left top=0]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_miz3405.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい。どれくらい時間がかかりそうですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_01.png"]
[voice storage="data1/ボイス/v_yat3214.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「手間は取らせないつもりですが、１時間ほど」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_miz3406.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「分かりました。あとで、職員室にうかがいます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
瑞穂が了承すると、八千代さんは会釈をして教室を出ていく。帰り支度を始めていたみんなが、気づいてこちらにやってきた。
[p]
[position layer=1 page=fore left=780 top=740]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_07.png"]
[layopt layer=5 page=fore visible=false]
[voice storage="data1/ボイス/v_lun5301.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「このタイミングで話があるとは、少し気になるな……」
[p]
[voice storage="data1/ボイス/v_miz3407.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「山吹先生もそんなに深刻な顔はしていなかったし……私は大丈夫だから、心配しないで」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_0_04.png"]
[voice storage="data1/ボイス/v_min3482.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私たち、瑞穂に対して過保護モードだから。でも八千代さんだったら、そんなに警戒しなくてもいいかな」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj4388.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「瑞穂の実家から何か言われた……ということでなければ、問題なさそうですわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
その可能性が否定出来ないから心配だ……瑞穂は『大切な人と一緒に生きていく』と言って、実家を出てきたわけで。その大切な人っていうのは……照れるけど、僕なわけで。そのことで実家に何か言われるのなら、彼女をひとりにしてはおけない。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2177.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの……私、瑞穂様のお話が終わるまで待たせていただいていいでしょうか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3408.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……そんな深刻な話じゃないかもしれないけれど、いいの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_03.png"]
[voice storage="data1/ボイス/v_lun5302.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ、放っておいても北斗が瑞穂を連れて帰ってくるだろうが。まあいい、特別に許す」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun5303.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのかわり、クリスマスを……その、二人で過ごすとかはするな。本当は、うちのメイドは恋愛厳禁だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_12.png"]
[voice storage="data1/ボイス/v_nan3055.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……片想いは恋愛に入りますか？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_min3483.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そんな、遠足にバナナが入りますか？　みたいなふうに聞かないの。てゆーか片想いアウトにしたら、どこにセーフになる人がいるっていうの。連れてきてみ？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_09.png"]
[voice storage="data1/ボイス/v_hok3065.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……初めて湊お嬢様に対して、指摘らしい指摘をさせていただきますが……『バナナはおやつに入りますか？』の間違いではないかと」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_03.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_03.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[image layer=5 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data1/ボイス/v_ufj4389.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんですっと？　ピクニックにバナナを持っていくことすら日本では許可が必要ですの？　というかバナナを選択すること自体、なかなか無い発想ですわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_07.png"]
[voice storage="data1/ボイス/v_nan3056.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツブツ」
[p]
[font size="12:12"]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[playse storage="data5/効果音/se148.ogg" channel="1"]
不穏な気を発する名波さんを見て、サーシャさんは僕に近づいてくる。そして、そっと耳打ちしてきた。
[p]
[font size="24:24"]
[fx kind="effect" motion="def"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_02.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_09.png"]
[voice storage="data1/ボイス/v_sbj3218.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お嬢様はそもそも、遠足の経験がないから。ピクニックといっても、庭と言う名の野山でするものだと思っているのよ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2178.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なるほど……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
庭先という感覚だったら、家で食べるものが食べられるもんな。出来立ての料理を野外で食べるというのも、広義的にはピクニックと言えなくもない。
[p]
[voice storage="data1/ボイス/v_miz3409.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「サーシャさん、朝日の１メートル以内に近づく前には私に許可を取ってください。出来ればでいいのですが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_0_2_05.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_03.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_07.png"]
[voice storage="data1/ボイス/v_sbj3219.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「……その『出来れば』に情熱を感じました。お言葉に従いましょう、マドモアゼル」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_05.png"]
[image layer=5 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_miz3410.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありがとうございます……み、みんな？　そんな、怖い人を見るような顔で見ないで」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_19.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_03.png"]
[voice storage="data1/ボイス/v_lun5304.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「１メートルか……私と朝日の距離感だと、そのラインを超えることはそうないな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
足を置く台にされたりしてるときは、１メートルどころかゼロだったりするけど……あと、飲み物をテーブルんに置くときとか。
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_07.png"]
[voice storage="data1/ボイス/v_min3484.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日、そうでもないって顔してない……？　も、もしかして。私たちの知らないうちに、部屋でふたりっきりになったときに……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_15.png"]
[voice storage="data1/ボイス/v_ufj4390.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「湊のエネルギーには感心しますわね……そんなことばかり心配していたら、私なら疲れ果ててしまいそうですわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
ユルシュール様は言ってから、僕と瑞穂の顔を交互に見やる……そして、ぽっと頬を染めた。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_17.png"]
[voice storage="data1/ボイス/v_ufj4391.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……さっき言っていたことの意味がわかりましたわ。おふたりとも、ほほっ、ホテルの予約を取るのなら、私の実家にご用命くださっても構いませんことよ？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_19.png"]
[voice storage="data1/ボイス/v_miz3411.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……どうしてホテルなの？　あっ、朝日が私を旅行に誘ってくれるのね。嬉しい！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_04.png"]
そして瑞穂は、一線を超えてもそういう話題には疎かった……僕のほうが、恥ずかしくて顔が熱くなってしまう。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_12.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_13.png"]
[voice storage="data1/ボイス/v_lun5305.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まんざらでもない顔だな……後で小言のひとつでも言わせてもらう。瑞穂、職員室に行かなくていいのか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
[voice storage="data1/ボイス/v_miz3412.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あっ……そうね、そろそろ行かないと。また後でね、みんな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_12.png"]
瑞穂は鞄を持って、教室を出ていった。僕はお嬢様方の見送りをするために、いったん学院のエントランスに向かった。
[p]
[layopt layer=1 page=fore visible=false]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
見送りをして戻ってくると、他の生徒たちが僕の方を見て噂をしている……なんだろう。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
どうやら僕らがショーで結果を出して、僕がパタンナーだってことも知れ渡っているらしい。僕をスカウトしたい、なんて声があちらこちらから聞こえてくる。といっても僕はまず、りそなの服を作らなければいけなくて。その後だったら……なんて、八方美人しちゃいけないな。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
職員室に行くと、瑞穂と八千代さんはサロンで話をしていると教えてもらえた。すぐに向かうと、ちょうど八千代さんが出てくるところだった。
[p]
[voice storage="data1/ボイス/v_yat3215.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ああ、小倉さん。花之宮さんを待っていたんですか？」
[p]
[position layer=5 page=fore left=$center top=0]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2179.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。あの、先生……不躾ながらお伺いします。どんな話をされたんですか？」
[p]
[voice storage="data1/ボイス/v_yat3216.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ふふっ……そんなに心配することではありませんよ。ショーのあと、学院にいくつか問い合わせがあったという話です」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_04.png"]
[voice storage="data1/ボイス/v_yat3217.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「詳しい話は、花之宮さんに聞いてみてください。あなたにも相談したいとおっしゃっていましたから……では、私はまだ仕事が残っていますので」
[p]
[image layer=5 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2180.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、お疲れ様です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[layopt layer=5 page=fore visible=false]
八千代さんと会釈をして別れる。僕はサロンに入って、瑞穂の姿を探して……そして、すぐに見つける。その顔が、少し赤らんでる……照れてるのかな。でも、どうしてだろう。
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_10.png"]
[voice storage="data1/ボイス/v_miz3413.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日……来てくれたのね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_10.png"]
周りを伺うと、僕たちふたりきりだ……これなら、ちゃんと恋人として話せる。
[p]
[voice storage="data11/ボイス/v_asa2181.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、ちょっと早いかと思ったんだけど。瑞穂、なんの話をしてたの？」
[p]
[voice storage="data1/ボイス/v_miz3414.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……え、ええと。さっきみんなで話している時も、そういうことがあるかと思っていたんだけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_13.png"]
瑞穂はもじもじと手を組み合わせて、指を動かしている……嬉し恥ずかしい、というような面持ちだ。
[p]
[voice storage="data1/ボイス/v_miz3415.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……あのね、私がショーで表彰されたところが、芸能事務所の目に止まったみたいで」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_2_11.png"]
[voice storage="data11/ボイス/v_asa2182.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……それって、スカウトされたっていうこと？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
そういうことがあるのか……本当にワンチャンスをものにした形だ。あのショーでのパフォーマンスは、それだけ素晴らしかったと僕も思う。
[p]
[voice storage="data1/ボイス/v_miz3416.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私は考えさせてくださいって言ったんだけど……それは逆に、家を説得するためにいいかもしれないと思って」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_2_00.png"]
[voice storage="data11/ボイス/v_asa2183.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……アイドルってことなら、ご実家は許してくれないんじゃ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
瑞穂は僕の反応を予想していたみたいで、にこにことして聞いている……何だかうろたえてる自分が照れくさくなってしまう。
[p]
[voice storage="data1/ボイス/v_miz3417.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「日舞の名取で、歌手や女優もされている方がいるから……そういう方面は否定していないわ。もちろん、成功するのは難しいことだけど」
[p]
[voice storage="data1/ボイス/v_miz3418.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「山吹先生から実家に問い合わせたら、『芸事を磨くのはいいことだから、社会で経験を積んでから家を継ぐかどうか考えてくれ』って返答が来たそうよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_01.png"]
[voice storage="data1/ボイス/v_miz3419.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それで……ひとまず私のことを、卒業までよろしくお願いしますって言ってくれたみたい」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa2184.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「良かった……許してもらえたんだね。瑞穂がこっちにいること……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
瑞穂と家の間に亀裂が出来てしまったらと心配していた。家族の繋がりが切れることは、どんな事情があってもけして幸福とはいえないから。
[p]
[voice storage="data1/ボイス/v_miz3420.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……遊星さんが大蔵の人で……家の中でどういう立場に置かれているかっていうことも、お父様は知ってた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_01.png"]
僕の母は、父の正妻じゃない……父のはからいがなければ、僕は大蔵の名前をもらってはいなかっただろう。
[p]
[voice storage="data1/ボイス/v_miz3421.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お父様は素性を知ったうえで、私の男性嫌いを直してくれたからって喜んでた。一回、会って話がしたいって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz3422.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「親心に心配してくれてたのかな。私がずっと、男の人に心を開けなかったら……って」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_02.png"]
[voice storage="data1/ボイス/v_miz3423.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……男性嫌いが直ったっていうより、朝日だけは特別に受け入れられるっていうだけなんだけど。それは、仕方ないよね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_10.png"]
[voice storage="data11/ボイス/v_asa2185.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「接することが必要な機会はあるかもしれない。でもそういうときは、僕や北斗さんがいつもついてるから」
[p]
[voice storage="data1/ボイス/v_miz3424.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……うん。そういうことなら……改めて、朝日に申し込みます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_10.png"]
[voice storage="data1/ボイス/v_miz3425.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私はあなたと一緒に夢を追いかけたい……だからね、もっと自分の衣装を目立たせたいと思って。そのためには、自分で服を着て、表に出ることも必要だと思うの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_13.png"]
[voice storage="data1/ボイス/v_miz3426.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「お父様もね、日舞一本では世間に浸透させづらいし、和服離れも進んで悩んでいたんだって。それで、ショーに出てる私を見て、思うところがあったのかな」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_1_01.png"]
新しいコンセプトの和装を、最も似合うモデルの瑞穂が着て世間に紹介する……そうすることで生まれる成果は、既にショーで証明されている。
[p]
[voice storage="data11/ボイス/v_asa2186.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もっと目立たせていく……か。確かに、それは大切なことだね」
[p]
[voice storage="data1/ボイス/v_miz3427.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「花之宮も時代に合わせて対応していかないと。私のかわりに後を継ぐって言っていた子も、もとは芸能界に入りたかったみたいだから……彼女は彼女で、夢を追って欲しいし」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_00.png"]
伝統芸能に携わる人は、それだけに限らず多岐にわたって活躍している場合がある。保守的な花之宮が、その流れに追随する……その決断には、並々ならぬ覚悟が必要だろう。
[p]
[voice storage="data11/ボイス/v_asa2187.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あのショーが色んなことを変えたんだね。みんなのおかげで、瑞穂のお父様が気持ちを動かされたんだ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3428.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「そうね……北斗は自分は何も出来なかったって言うけれど……そんなことない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_00.png"]
[voice storage="data1/ボイス/v_miz3429.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「みんなが居てくれたから、ショーに出られた。この恩は、一生かかっても返さなきゃ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/花之宮瑞穂/miz_s_0_0_04.png"]
そう言って笑う瑞穂を見ているうちに、僕はひとつの質問をしてみたくなった。
[p]
[voice storage="data11/ボイス/v_asa2188.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂はあのお屋敷に来るとき、こういうことになるって想像してた？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3430.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ふふっ……それはね。あの日、朝日のことを街で見つけてから、何かが起こりそうって思ってた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_04.png"]
[voice storage="data1/ボイス/v_miz3431.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それくらい、あなたのことを初めて見た時にときめきを感じたの。女の子だと思っていたのにね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_1_10.png"]
僕も彼女と出会った日のことを、きっと忘れないだろう。あの春の、賑やかな街角を。
[p]
[voice storage="data11/ボイス/v_asa2189.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……ありがとう。好きになってくれて」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3432.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うん……私こそ。これからもずっと、好きでいさせて……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_0_0_13.png"]
誰もいないことを確かめてから、僕は瑞穂の肩に手を置く。そして、そっと顔を近づけた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_l_0_0_10.png"]
[cm]
[image layer=13 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[facehide]
[stopbgm]
[image layer=13 page=fore storage="data2/画像/ev/miz06b.png"]
[voice storage="data1/ボイス/v_miz3433.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「んっ……」唇を触れ合わせると、瑞穂はまだ慣れないみたいでぴくんと反応する。
[p]
[voice storage="data1/ボイス/v_miz3434.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ん、んっ……」
[p]
[playbgm storage="data1/音楽/bgm41.ogg"]
[voice storage="data11/ボイス/v_asa2190.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「息、止めなくてもいいんだよ？」
[p]
[voice storage="data1/ボイス/v_miz3435.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ふぁっ」
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/miz06c.png"]
唇を離してあげると、瑞穂は恥ずかしそうに笑う……あまりに可憐すぎて何も言えない。
[p]
[voice storage="data1/ボイス/v_miz3436.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……少女まんがとかでよくあるけど、実際に自分がそうなるとは思ってなかった」
[p]
[voice storage="data11/ボイス/v_asa2191.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「最初のときも我慢してたの？」
[p]
[voice storage="data1/ボイス/v_miz3437.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あのときは、息をするのも忘れていて……今日は前より、緊張してないみたい」
[p]
[voice storage="data11/ボイス/v_asa2192.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕も慣れてきた……のかな。でも、学院では控えめにしないとね」
[p]
[voice storage="data1/ボイス/v_miz3438.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「女の子どうしで、じゃれてるようにしか見えないと思う。お菓子を口移ししてました、とか」
[p]
[voice storage="data11/ボイス/v_asa2193.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……じゃあ、帰ってからしてみようか。どんなふうになるか」
[p]
[voice storage="data1/ボイス/v_miz3439.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……それは、もう一回キスしてくれるっていうこと？」
[p]
[voice storage="data11/ボイス/v_asa2194.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん……そう。今からも」
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/ev/miz06b.png"]
[voice storage="data1/ボイス/v_miz3440.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ちゅっ。ちゅっ……んっ……んん……」瑞穂のことで頭をいっぱいにして、キスのくれる甘い幸福にひたる。学院の近くを走る車の音が、かすかに耳に届いていた。
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/bg/bg_bl.png"]
[layopt layer=13 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg01k.png"]
授業がお昼までだったから、帰ってきてもまだ日が高い。みんなはどうしてるだろう。
[p]
[voice storage="data1/ボイス/v_miz3441.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日は、家に戻ったらすぐに仕事を始めるの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_0_2_12.png"]
[faceimg show="true"]
[voice storage="data11/ボイス/v_asa2195.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううん、夕方になるまでは何もないよ。あとでルナ様に指示をもらいに行こうと思ってる……瑞穂？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
瑞穂が僕の袖口をきゅっと掴んでくる。こんなに寒いのに、彼女の顔は熱っぽく真っ赤になっていた。
[p]
[voice storage="data1/ボイス/v_miz3442.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……あ、あの。もう少し一緒に居たい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_0_2_18.png"]
[voice storage="data11/ボイス/v_asa2196.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……うん。クリスマスの日はデート出来ないから……今日は、お屋敷でっていうことにしようか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3443.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「本当……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_0_2_14.png"]
[voice storage="data11/ボイス/v_asa2197.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様のところに行ってからだよ。それで、少し時間をもらってくるから」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_miz3444.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありがとう……朝日、優しいから好き」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_0_0_14.png"]
かたときも離れていたくないって思うのは、二人とも一緒だ。僕らは同じ気持ちでいることが気恥ずかしくて笑い合う。
[p]
[voice storage="data1/ボイス/v_miz3445.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……どっちの部屋にする？　私の部屋に来てもいいし、朝日の部屋に行ってもいいし」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_0_1_11.png"]
どっちがいいかな……部屋の防音が効いているのはわかってるから、どちらでも構わないんだけど。……って、僕は何を期待してるんだ……そんなことばかり考えてるのはよくない、不純だ。
[p]
[voice storage="data1/ボイス/v_miz3446.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_m_0_1_10.png"]
でも瑞穂もちょっと期待してくれているような……こんなお昼から、いいんだろうか。とりあえずそれは置いておいて、どっちの部屋に行ってもらうかを決めよう。
[p]

*SecneBack
[msgshow]
[link target="*Qsel1_0"]自分の部屋[endlink]
[link target="*Qsel1_1"]瑞穂の部屋[endlink]
[p]
*Qseldone_1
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
[jump storage="scenario/本編/H12_03A1.ks" target="*MAIN"]

*Qsel1_0
[call storage="scenario/select.ks" target="*H12_03A_sel1_0"]
[jump target="*Qseldone_1"]

*Qsel1_1
[call storage="scenario/select.ks" target="*H12_03A_sel1_1"]
[jump target="*Qseldone_1"]
