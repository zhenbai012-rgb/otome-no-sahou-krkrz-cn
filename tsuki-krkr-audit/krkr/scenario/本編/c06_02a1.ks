; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"アイドる\"|\"６月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/C06_02A2.ks" target="*MAIN"]
[endif]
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
[cm]
[image layer=0 page=back storage="data2/画像/ev/miz04a.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
[endif]
[eval exp="0"]
[voice storage="data11/ボイス/v_asa1212.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「興味はあります」
[p]
[voice storage="data1/ボイス/v_miz3091.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「本当？」
[p]
[voice storage="data11/ボイス/v_asa1213.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですが、私の立場は使用人ですし、何より服飾の世界で成功したいという夢がありますから、その道を目指そうとは思いません」瑞穂様の好みを否定せず、自分の立場を根拠にして現実的な回答。これが一番角の立たない答え方だと思う。
[p]
[voice storage="data1/ボイス/v_miz3092.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「それじゃああいう衣装を着てみたいとは思うってことでいい？」あっ。読み間違えた。ここでもしＹｅｓに準ずる回答をしたら、それがいつになるかはわからないけど、アイドルの衣装とやらを着せられてしまう未来が見える。でもここで否定すると、ちぐはぐを嫌う瑞穂様の心を傷付けかねない。首を僅かに縦方向へ振りつつ、はい着てみたいですと返事をした。
[p]
[voice storage="data1/ボイス/v_miz3093.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「わあ、きっと……ううん絶対似合う。チェックの衣装もかわいいし、ドレスっぽいのも似合いそう。どんな衣装なら朝日が喜んでくれるか、楽しみ」もう着ることが決定してる！
[p]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[voice storage="data1/ボイス/v_miz3094.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「制服デザインの衣装もいいし、水着も似合いそう。朝日もその気でいてくれて良かった」制服と水着は衣装というより、ただのコスプレだと思います……。ちょっと困ったことになったかも？　と思っていたら、瑞穂様は僕が黙っていることに気付いたのか、はしゃいでいた声を一時停止した。
[p]
[voice storage="data1/ボイス/v_miz3095.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あ」
[p]
[voice storage="data1/ボイス/v_miz3096.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ご、ごめんなさい。一人で盛りあがるなんて……私の悪い癖です」
[p]
[image layer=0 page=back storage="data2/画像/ev/miz04c.png"]
僕は笑顔を崩してなかったとは思うけど、瑞穂様は怒ってるとでも捉えてしまったのか敬語で謝りはじめた。
[p]
[voice storage="data1/ボイス/v_miz3097.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「朝日の気持ちも考えずに……申し訳ありません」
[p]
[voice storage="data11/ボイス/v_asa1214.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ、いえ！　謝る必要なんてありません。え、ええと、私いま、つまらなそうな顔に見えました？　そんなことないんですよ？　えいこの紛らわしい顔め！」
[p]
[playse storage="data5/効果音/se001.ogg" channel="1" loop="2"]
[voice storage="data11/ボイス/v_asa1215.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂様を不安にさせたのはこの顔か！　この顔か！」
[p]
[voice storage="data1/ボイス/v_miz3098.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ああそんな、せっかくの綺麗な顔を叩かなくても。でも少し面白かったかも。くすっ」
[p]
[voice storage="data11/ボイス/v_asa1216.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本当ですか？　よかった」でもそれきり、瑞穂様がアイドルの衣装の話の続きをしてくれることはなかった。不安そうな表情だったけど、なにを思ったんだろう？
[p]
[stopse channel="1"]
だけど理由を聞けるはずもなく、瑞穂様の笑顔を取り戻すために、できるだけ明るい方向へ話題はシフトしていった。
[p]
[cm]
[stopbgm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C06_02A2.ks" target="*MAIN"]
