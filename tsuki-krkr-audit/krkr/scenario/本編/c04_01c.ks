; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"紐育タイムズ\"|\"４月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C04_02A.ks" target="*MAIN"]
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
[image layer=base page=fore storage="data2/画像/bg/bg04d.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
はー……今日もようやく終わりだ。明日が入学式だと言うので、今日は先輩メイドの皆さんが色々な仕事を代わってくれたけど、それでも僕は一番新人。やらなきゃいけないことはある。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg23a.png"]
そんな一日の締めはお風呂掃除。何故かと言えば、新人だから入浴は一番最後。
[p]
[cm]
本格的な掃除は次の日にやるんだけど、お風呂汚れは温かい内に拭きとらないと落ちにくくなる。なので軽く磨いておくのが僕の常だった。
[p]
[cm]
[cm]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/zzz03a.png"]
その見返りとして、一番最後なので時間を気にせずゆっくり浸かれる。この至福の一時のためなら、その後の掃除だって厭わない。
[p]
[cm]
[playse storage="data5/効果音/se756.ogg" channel="1"]
次の新人さんが入ってきても、このポジションは譲りたくないなあ。でもきっとその人にとっても癒しの時になるだろうから、後ろから二番目になるんだろうなあ。僕もうずっと新人でいいや。はー、癒される……お風呂大好き。僕は自覚症状があるくらい長風呂なので、こうしてゆっくりできる時間がとても愛しい。しかも今日は、次の日がルナ様や他のお嬢様方の大切な入学式ということもあって、特別に普段は使わない入浴剤が使用された。ボトルひとつで５０００円という、この屋敷でも中々使われないものだ。その香りも然ることながら、この肌が癒されていく充実感。視覚的にも濃厚な白がミルクのお風呂みたいで楽しめるし、バラの花びらを浮かべたいくらい。桜小路家の浴室は広くて伸び伸びできる。んー、幸せ！　こうして温まっていれば、緊張も解れていく気がする。初日から性別がバレたりしたらどうしよう、なんて考えてたけど、なるようにしかならないもんね。バレたらその時はその時で考えよう。ウィッグを外した自分の頭を撫でてみる。お風呂が癒される理由の一つに、入浴中だけは男に戻れるっていう要素もあるんだよね。うーん、すっきり。やっぱり何も着けてない頭が自然でいいね。
[p]
[stopbgm]
[voice storage="data1/ボイス/v_min0261.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あ、いたいた。瑞穂さん、やっぱりお風呂だったよ」ん？
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0078.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「では私たちも入りましょうか。朝日さん！　入浴中にごめんなさい、一緒に入ってもいい？」えっ……。
[p]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/zzz03b.png"]
ええええ！　ままっ、待って待って待って！　なに！　コレなに！？　どうしよう！？
[p]
[msgshow]
[fx kind="effect" motion="振動継続" value1="20" value2="-20" value3="30" shake="1" shake="1"]
[playbgm storage="data1/音楽/bgm21.ogg"]
[voice storage="data11/ボイス/v_asa0369.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「いい、いけません！　使用人の私が、客人である湊様や瑞穂様と一緒に入浴するなんて！」
[p]
[fx kind="effect" motion="def"]
[playse storage="data5/効果音/se755.ogg" channel="2"]
[voice storage="data1/ボイス/v_min0262.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「お風呂なら他に誰もいないしダイジョブだよ。私と瑞穂さんならそういうの全然気にしな――うわ、瑞穂さんの胸にデカメロン！　超ボッカチオ！」
[p]
[playse storage="data5/効果音/se149.ogg" channel="1"]
[cm]
脱ぎはじめてる！
[p]
[font size="36:36"]
[cm]
突如脱衣所へ現れた二人は、僕に待ったをかける理由を考えさせないスピードで、こちらへ入ってくる気配を見せた。きゃいきゃい騒ぐ湊の声で状況が伝わってくるけど、その速さたるや電光石火。
[p]
[font size="24:24"]
[cm]
これはいけない、本気で焦ってきた。拒否しなくちゃいけないのに、断る理由が思いつかない。「ここ男湯だよ！？」と叫びたいけど、ここは全然男湯じゃないし、そもそも屋敷内において僕は男じゃない！
[p]
[playse storage="data5/効果音/se134a.ogg" channel="2" loop="true"]
[cm]
あああどうしようどうしよう！　「もし正体がバレても、なるようにしかならないもんね」なんて甘いことを考えてたけど、ごめんなさいやっぱり無理です！　警察のご厄介になるのは嫌だよ！神様、三分前は生意気なこと考えてすみませんでした！　もう言いませんから助けてください！
[p]
[stopse channel="1"]
[cm]
そして神様は僕の味方をしてくれた。男だとバレる条件として、絶対にして致命的な問題は二つ。普段はロングの髪が短くなっていることと、まるでぺたんこなこの身体。
[p]
[playse storage="data5/効果音/se832.ogg" channel="1"]
[cm]
ウィッグを外した頭はタオルを巻いて隠せてる。次の問題の胸は、ミルクに思えるほど濁ったこのお湯が幸いした。立ちあがらなければこの色で隠せる。
[p]
[stopse channel="2"]
[cm]
そして最大の問題は二人の裸を見てしまうことだけど――ごめんなさい！　それだけはどうしようもないので許してください！
[p]
[playse storage="data5/効果音/se755.ogg" channel="1"]
[cm]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[playse storage="data5/効果音/se796.ogg" channel="2"]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/zzz03c.png"]
[playbgm storage="data1/音楽/bgm02.ogg"]
[voice storage="data1/ボイス/v_min0263.ogg"]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「お邪魔しまーす！　朝日ー、元気に風呂ってるぅ？　一度済ませたけど、朝日と話したいからもっかい入りに来ちゃった！」
[p]
[msgshow]
[voice storage="data1/ボイス/v_miz0079.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「朝日さんの部屋をノックしても返事がなかったので、もしやと思いこちらへ来ましたが正解でしたね」
[p]
[voice storage="data11/ボイス/v_asa0370.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「こ、こんばんは、湊様、瑞穂様……私に何かご用でしょうか……」
[p]
[playse storage="data5/効果音/se757.ogg" channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_min0264.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ん？　用はねー……用は、ないよ！　明日が入学式だから、みんなと話でもしようと思っただけで、特に目的はないよ。全然ないよ」
[p]
[voice storage="data1/ボイス/v_miz0080.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「私は前から朝日さんとお風呂に入ってみたかったんです。友人とのより深い友誼を求めるには、同じ湯船に浸かって語りあうのが一番だ、と子どもの頃に父から教えられて育ったんです」
[p]
[voice storage="data1/ボイス/v_miz0081.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「……朝日さん、どうしたの？　お湯ばかりを見て……顔を上げて？」あああううぅ、見られない、二人のことが見られない。だって全裸の湊と瑞穂様の前に、本当は男である僕が同じく全裸で座ってるんだから。とんでもないことだよ。
[p]
[stopse channel="1"]
[cm]
でも、はい。だからって相手をまるで見ないのは不自然ですよね。わかってるけど、顔を上げられない。
[p]
[voice storage="data1/ボイス/v_min0265.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「うーん、わかるなあ。瑞穂さんのグラマラスボディは、同じ女の私でも直視できない眩しさがあったもん」うう、ナイスフォローだよ湊。ありがとう。
[p]
[voice storage="data1/ボイス/v_min0266.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ま、でも近くまで行けばすぐに慣れるよ。ね、瑞穂さん。もっと朝日の近くに……」
[p]
[fx kind="effect" motion="振動" value0="300" value1="50" value2="-50" value3="30" shake="1" shake="1"]
[playse storage="data5/効果音/se754.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0371.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「今すぐ顔をあげました！」
[p]
[font size="29:29"]
[voice storage="data1/ボイス/v_min0267.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「お、おお？　どうしたの朝日、日本語がユーシェ並に不自由っぽくなってるよ？」
[p]
[font size="24:24"]
[cm]
ああ……見ちゃった。ごめんなさい湊、そして瑞穂様。このお詫びは誠心誠意お世話することと、可能な限りのご馳走を振る舞いますので、それで許してください。湊は子どもの頃から、本当に成長したんだってことがよくわかる……二人で泳ぎに行ったことが何度かあるけど、その時とはまるで違う。健康的で引き締まってるのに、出るところは出てる身体に成長してる。
[p]
[stopse channel="1"]
[cm]
瑞穂様は驚くほど肌が白い……雪みたいに白いという表現が本当に似合う方だ。さらに湊も言っていた通り、同性でも目が引きつけられるほどの豊かな胸。そして、そんな女性の身体を前にしても、恐怖のあまり何も感じない。もし失礼なことを言っていたらごめんなさい。でもまるで性欲が湧かない。いま心の内にあるのは、生きるか死ぬかの緊張感だけだ。そう、にこやかに話してるけど、この体を見られたら全てが終わりなんだ。僕は首までお湯の中へ沈み、万が一に備えて、足の間と胸はそれぞれ腕を当ててしっかりとガードした。
[p]
[voice storage="data1/ボイス/v_min0268.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「や、ごめん……ものすごいガードだけど、もしかして朝日って、他の人とお風呂入るの嫌いだった？」
[p]
[voice storage="data1/ボイス/v_miz0082.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「えっ、そうだったんですか？　ごめんなさい朝日さん。せっかく一人で疲れを癒していたところへ、確かめもせず勝手に入りこんで……」あ、ああ、捨てられた子犬のような目が僕に向けられてる……ここは心を鬼にして追い払うべきなんだろうけど、明日が大切な日なのにしゅんとして帰らせるのも心苦しい。とりあえず現状ではバレてないみたいだし、今日はなんとかこのまま乗りきろう。
[p]
[voice storage="data11/ボイス/v_asa0372.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「いえ、お二人と一緒に入ること自体は嫌じゃないんです。ただ、体型に自信がないもので、人前で体を晒すのが恥ずかしいだけなんです。今後は事前にお声掛けください」そして声を掛けられた時は断ろう。
[p]
[voice storage="data1/ボイス/v_min0269.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「そっか。うん、何も考えずに来ちゃってごめんね。次からは気をつける」
[p]
[voice storage="data1/ボイス/v_miz0083.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「恥ずかしいんですか？　朝日さんの体型は、客観的に見て自信を持って良いものだと思います」
[p]
[voice storage="data1/ボイス/v_min0270.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「グラマラスバインな瑞穂さんが言っても嫌味に聞こえちゃうから、生半なフォローはやめた方が良いかもしれない。朝日にも都合があるんだよ、私たちが気を使ってあげよう？」な、なんか二人とも、またいつか声を掛けてきそうな雰囲気を出してる……今後はお風呂場にもウィッグを持ちこんで脇に置いておこう。うぅ、こうしてまた一つ、僕の憩いの時間が失われたよ。
[p]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/ev/zzz03d.png"]
[playbgm storage="data1/音楽/bgm04.ogg"]
[voice storage="data1/ボイス/v_min0271.ogg"]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ま、じゃあ三人でお風呂トークでもしよっか。全員が居ればもっと良かったんだけどね」
[p]
[msgshow]
[voice storage="data11/ボイス/v_asa0373.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様やユルシュール様は誘わなかったんですか？」
[p]
[voice storage="data1/ボイス/v_min0272.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ユーシェに声掛けたら『スイス人は妄りに肌を見せない』って断られた。ルナは即拒否」
[p]
[voice storage="data11/ボイス/v_asa0374.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「そ、そうですか」さすがルナ様……協調性について理解を示したって言ってたのに。ただ、本人は気にしてない素振りだけど、肌の事情があるから人前で裸になりたくないのかもしれない。今回の場合は、一概にルナ様の付きあいが悪いせいにはし難い気もする。
[p]
[voice storage="data1/ボイス/v_min0273.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「七愛は私と朝日が一緒にお風呂へ入るって言ったら、そっちに迷惑が掛かるかなと思って」
[p]
[voice storage="data11/ボイス/v_asa0375.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「そうですね……名波さんは私を目の敵にしてますから……」
[p]
[voice storage="data1/ボイス/v_min0274.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ごめんね」
[p]
[voice storage="data1/ボイス/v_miz0084.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「北斗は部族の掟で、今の時間は月の神に祈りを捧げている最中なんです。こればかりは、私も邪魔するわけにはいかなくて……」
[p]
[voice storage="data11/ボイス/v_asa0376.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「そんなに大切な行事なんですか……」月に祈りかあ。あ、そういえば月ってヨーロッパ圏ではルナだ。ルナ様の名前って月から取ってつけたんだ。今まで気付かなかったのが不思議なくらいだけど。僕もルナ様に祈りを捧げよう。三年間よろしくお願いします！　両手ぱんぱん！　心の中で！
[p]
[playse storage="data5/効果音/se1009.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0275.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「はあー、お風呂に入ってると、緊張が解けて身も心も溶けていくなー」ルナ様に祈る僕の前で、湊は両手を広げてぐったりと浴槽に寄りかかっていた。って胸を隠して欲しい……でも一度指摘されてるから、極端に目を逸らすのもヘンだし。うぅ。
[p]
[voice storage="data1/ボイス/v_min0276.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「最初はこっちに七愛と二人で暮らす予定だったから、ルナに声掛けてもらえてよかった。みんなと居ると気が楽になるよ」
[p]
[voice storage="data1/ボイス/v_miz0085.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「それは良かった。そういえば湊さんは、ルナとどのようにして仲良くなったのですか？　ご実家の縁で知りあったと聞いていますが」
[p]
[voice storage="data11/ボイス/v_asa0377.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あ、それは私も気になってました。ルナ様はその……あまり積極的に人と交わろうというタイプではないので、よく信頼を勝ち得ることができたものだなと」
[p]
[voice storage="data1/ボイス/v_min0277.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「ん？　そんなに？　いやどのようにっていうか、普通に声掛けて何度か話してたら仲良くなっただけだよ？」
[p]
[voice storage="data11/ボイス/v_asa0378.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「つれない対応ではありませんでしたか？」
[p]
[voice storage="data1/ボイス/v_min0278.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「んん？　んー……でもあの子、普段から誰に対してもああでしょ？　私以外にも同じ対応だと、そういうものなのかなって思うよね」言われてみればそういうものかも。最初から無愛想だとわかってれば、冷たい態度をとられても「こういう子なんだね」で終わって、そのあと付きあうかどうかは本人次第だし。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0279.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「や、でも『普通に声掛けた』ってのは嘘だったかも。最初に会った時はルナが人に囲まれてて、私は一人ぼっちだったから」
[p]
[voice storage="data11/ボイス/v_asa0379.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「そうですか、ルナ様が人気者で、湊様がぼっち……え？」あれ？　逆じゃない？頭に疑問符を浮かべたのを読みとられたのか、湊は少しだけ眉毛に苦味を添えて笑った。
[p]
[voice storage="data1/ボイス/v_min0280.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「私とルナが会ったのは、あの子がもう起業家として活躍してた頃で……初めて見た時は、同い年なのになんかすごい子がいるなーって印象だった。見た目も普通に子どもだったし」
[p]
[voice storage="data1/ボイス/v_min0281.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「次から次へ誰かが挨拶に行って、それに応えてはまた次の人って感じで忙しそうにしてて」
[p]
[voice storage="data1/ボイス/v_miz0086.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「そういえば、一時期のルナは手紙でやり取りしても、常に忙しそうだった覚えがあります。私も着物のデザインに集中している時期で、直接会ったりも中々できなくて」ルナ様が株で成功した時期のことかな。僕は何してた頃だろう……どこか海外にいたのかな。
[p]
[voice storage="data1/ボイス/v_min0282.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「私はそういう社交界に慣れてないから、お父さんに連れていかれても話す人がいなくて困ってたんだ」
[p]
[voice storage="data1/ボイス/v_min0283.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「やー私、学校ではクラスに友達がいなかったことってないんだけど、あの時はちょっと自信をなくしかけたね。同じ年齢の子ともぜんぜん話が合わなかったからさ」
[p]
[voice storage="data1/ボイス/v_min0284.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「だってなんかみんなセレブなんだもん。スペアリブ頬張りながら『んまいねー』とか言って許される感じじゃなくて、私なんかもう、すごいアウェイだったよ」
[p]
[voice storage="data11/ボイス/v_asa0380.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あの、スペアリブ片手に話しかける時点で、場に馴染んでる気もします」
[p]
[voice storage="data1/ボイス/v_min0285.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「やー！　違うよ、何か食べでもしてないと、本当に居場所なかったんだよ！　当時好きだったゲームとか漫画の話は全然通じないし、この料理おいしいですねって話題なら、とりあえず会話は繋げるでしょ？」
[p]
[voice storage="data1/ボイス/v_min0286.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「でもそれすら『どこどこ産のお肉はやはり柔らかさが違いますわね』とか言われて『つまりおいしいってことですよねー！』としか返せなかったよ。超アウェー！」そういえば湊、僕と暮らしてた時も、最初の頃は何でもおいしいって言いながらごはんを食べてた気がする。食事の場は湊にとって、周りと馴染むための時間なんだ。
[p]
[voice storage="data1/ボイス/v_min0287.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「その会の途中でお父さんから呼ばれてルナに紹介されたんだけどね」
[p]
[voice storage="data11/ボイス/v_asa0381.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「スペアリブ片手に？」
[p]
[voice storage="data1/ボイス/v_min0288.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「それはお父さんに取りあげられた。で、初対面のルナはぜんぜん毒とか吐かなくてね？　むしろ超丁寧で、私と同じ年齢ですかそれなら一度ゆっくりお話してみたいですねー的な……社交的な挨拶をしてくれて」あ、ルナ様は初対面からきっついわけじゃないんだ……この屋敷の外へ一緒に出たことがないから知らなかったけど、最低限の挨拶はできる方なんだ。良かった……明日の心配の一部が消えた。
[p]
[voice storage="data1/ボイス/v_min0289.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「で、そのとき私は、ルナと話したいなーと思ったんだけど、それまでで散々会話に失敗してるから、咄嗟に言葉が思い浮かばなくて……初対面でいきなり『白いですね』って言っちゃった」うわあ……その子、超失礼。だけど僕と会った時の最初の一言も「キミひょろいね」だった気がする。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data1/ボイス/v_min0290.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「そしたらうちのお父さん体育会系だから、即座に私の頭にげんこつ落ちてきた。超怖い顔で謝れって言われちゃって」うん。湊のお父さんならそうするだろうね。
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut010a.png"]
[voice storage="data1/ボイス/v_min0291.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「でもルナはさ。一瞬だけきょとんとしてたけど、そのあと笑ってくれたんだ。で、一気に今と同じ辛口モードに入って。『君は無礼だな、どこの野人だ』とか『どこの田舎から来た』とか言うから、滋賀だよーって」
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_min0292.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「そしたら『県の面積の８０％が湖で占められている水上の民か』とか言うんだよ。なんか面白い人じゃん？　ちゃんと土の上に住んでるよって話したら盛りあがって。覚えたてのどつきツッコミ入れたら痛がってた」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/cutin/cut010b.png"]
[cm]
幼いルナ様になんてことを……湊も同い年だけど。
[p]
[layopt layer=12 page=fore visible=false]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min0293.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「でもルナがね、話してる間ずっと楽しそうにしてくれたから嬉しかったんだ！　それまでぼっちだったのもあって、この子いい子だなと思ったよ」
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data11/ボイス/v_asa0382.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「お父様は生きた心地がしなかったと思います」
[p]
[voice storage="data1/ボイス/v_min0294.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あ、うん。なんか胃が痛いって言いながらお腹抱えてた。いま思うとルナの誕生日の挨拶へ来たのに、お祝いする対象が娘と言い争い始めたから焦ったんだろうね」
[p]
[voice storage="data1/ボイス/v_min0295.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「でも当時の私は会社的な付きあいとか知らないから、ルナが社交辞令で言ってくれた『ゆっくりお話してみたいです』って言葉を信じちゃって、帰って次の日にはルナの家へ電話掛けたんだ。お父さんの居ない間に」湊のお父さん……顔を知ってるだけに、その時の苦労が忍ばれて胸が痛いよ。
[p]
[voice storage="data1/ボイス/v_min0296.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「最初は取り次ぎの人から断られそうになったんだけど、ルナが私のこと覚えててくれて。たはは、いま思うと、あの頃のルナは忙しかったはずなんだよね。でもそんなこと知らないから一時間も話しちゃったな」
[p]
[voice storage="data1/ボイス/v_min0297.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「で、その時に、これからはメールで連絡しても構わないってアドレス教えてくれたんだ。それからメル友になって、時々こっち来た時は顔出して、二度三度会ってる内に仲良くなって？　って感じ」
[p]
[voice storage="data11/ボイス/v_asa0383.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「感じですか？」
[p]
[voice storage="data1/ボイス/v_min0298.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「うん。私とルナがどうして仲良くなったのかって話だったよね？」あ、そうだった。お父さんのことが心配で、最初のお題を忘れかけてた。
[p]
[voice storage="data11/ボイス/v_asa0384.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「普通に仲良くなったと言っていたので、もっと単純な話かと思っていました。深イイ話だったんですね」
[p]
[voice storage="data1/ボイス/v_min0299.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「そおお？　話しかけたら思ったより気が合ったから、電話してメアド教えてもらったってだけの話だよ？」
[p]
[voice storage="data1/ボイス/v_miz0087.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「『だけ』かもしれませんが、物心がついて以降にできたルナの友人を私は湊さんしか知りません。大体の人は、辛辣な言葉を掛けられた時点で怖気づくか、しつこくしてルナに嫌われることを恐れてしまいますから」
[p]
[voice storage="data1/ボイス/v_miz0088.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「彼女との付きあいが企業の生命に関わる一家なら尚更でしょう。それとルナは自分から人と交わろうとはしないので、彼女の周りに集まる人は、企業関係者ばかりです」
[p]
[voice storage="data1/ボイス/v_miz0089.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「普通の友人のように、対等の付きあいをしてくれる人など居なかったのだと思います。そう思うと、ルナと湊さんは素敵な関係ですね。私たち三人もそうありたいものです」
[p]
[voice storage="data1/ボイス/v_min0300.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「んー……そうだね、三年の間仲良く過ごしたいね」
[p]
[voice storage="data11/ボイス/v_asa0385.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「私は使用人なので、やはり立場の違いはありますが、仲良くさせていただければと思っています」
[p]
[voice storage="data1/ボイス/v_min0301.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あー！　まだ立場とか言ってる！　いま対等な付きあいが素敵ですねって、瑞穂さんがいい話でまとめてくれたのに！」
[p]
[playse storage="data5/効果音/se755.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz0090.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「朝日さん。お風呂場に立場の違いなどないでしょう？　今後とも裸の付きあいをしましょう」あ。そういえばすっかり慣れてきたけど、湊も瑞穂様も裸なんだった。普通に正面から見てる自分に疑問を覚えなくちゃいけない。
[p]
[voice storage="data1/ボイス/v_miz0091.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「朝日さん、返事は？」
[p]
[voice storage="data11/ボイス/v_asa0386.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい、畏まりました」
[p]
[voice storage="data1/ボイス/v_miz0092.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「そんな畏まって答えないでください。もっとお友達みたいに言って？」
[p]
[voice storage="data11/ボイス/v_asa0387.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「承りました。お友達でいましょう、瑞穂様」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz0093.ogg"]
[cm]
[font size=20 color=0xffffff]【花之宮瑞穂】[/font][r]「わざと言っているでしょう？　もうっ」
[p]
[voice storage="data1/ボイス/v_min0302.ogg"]
[cm]
[font size=20 color=0xffffff]【柳ヶ瀬湊】[/font][r]「あ、でもいまちょっと楽しい空気だ。たははー」湊の言うとおり、二人と話していたら明日の緊張は和らいだ。二人と話せて良かったかも。ルナ様の新しい話も聞けて「明日もルナ様のために頑張ろう！」って気持ちにさせてもらえた。それと心待ちにしてたデザインの勉強も始まる。がんばるぞっ！……ただ湊と瑞穂様、早くあがってくれないかなあ……でないと僕がいつまでも出られない。もうずっと浸かってるからのぼせそう。いいお湯なんだけど。
[p]
[cm]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
はあ。ほっこり。
[p]
[cm]
[cm]
[layopt layer=11 page=fore visible=true]
[layopt layer=11 page=fore visible=true]
[image layer=11 page=fore storage="data2/画像/bg/bg30c.png"]
[playse storage="data5/効果音/se1010.ogg" channel="1"]
[cm]
[stopbgm]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=13 page=fore visible=false]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[stopse channel="1"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C04_02A.ks" target="*MAIN"]
