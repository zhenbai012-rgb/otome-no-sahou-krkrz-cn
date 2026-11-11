; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"絶対勝者の貫禄\"|\"９月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U09_02C.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg19a.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
[voice storage="data1/ボイス/v_min3426.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日ー。休憩時間だよ、お疲れー」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_00"]
[voice storage="data11/ボイス/v_asa3894.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい。お休みいただきます」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
休憩に入りつつシフト表を確認する。僕はルナ様の分もウェイトレスを勤めなくちゃいけないから、もう一度出番があって……次は二時間後か。けっこう間が空くなあ。制服に着替えるか微妙な時間だ。メイド服のままだと声を掛けられることも多いし。でもルナ様と一緒にいれば大丈夫かな。という判断で、この格好のまま過ごすことにした。そのルナ様は瑞穂様と一緒にバックヤードにいるはずだ。と、覗いてみればわりと戦場。しかもけっこう混みあってる。ああ……あのルナ様が瑞穂様のフォローを受けながら働いている。無愛想な表情のままケーキセットの準備をしている姿が、なんて微笑ましい。そのエプロン姿も素敵です。でもお客様にお出しするときは、ケーキのフィルムは取ってあげてください。そんな不慣れなところが、また好感度高く、僕がしばらく入り口の裾からルナ様を見守ってしまった。なんていうか小動物的な愛らしさに満ちている。
[p]
[voice storage="data1/ボイス/v_ufj3798.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日」
[p]
[faceimg file="ユルシュール/UFJ_F_1_0_01"]
[voice storage="data11/ボイス/v_asa3895.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わぅ」
[p]
[font size="36:36"]
[faceimg file="朝日/ASA_F_5_0_15"]
[voice storage="data1/ボイス/v_ufj3799.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「何を慈愛に満ちた目で見守っていたんです？」
[p]
[font size="24:24"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
[voice storage="data11/ボイス/v_asa3896.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ルナ様が働いている姿に感動していました」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3800.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、本当ですね。あのルナが人の集まりに混じって共同作業を……成長したんですね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_04.png"]
僕とユーシェはその姿を涙ながらに眺めていた。その様子を他の生徒やお客さんたちが奇異なものを見る眼差しで見守っていた。
[p]
[voice storage="data1/ボイス/v_ufj3801.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、ルナを見守るのもいいけど、自分のことを忘れていました。私の成長も気にしてほしいです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_08.png"]
[voice storage="data11/ボイス/v_asa3897.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様の成長ですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
一応、人の居る場所では「ユルシュール様」呼びを守ることにしていた。彼女から望まれたわけじゃないけど、メイドと対等に付きあっているのも不自然だ。
[p]
[voice storage="data1/ボイス/v_ufj3802.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ちょっと二人で話したいんですけど、ここだとひとが多すぎて……今が休憩時間なら、少し付きあっていただけます？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
くい、と袖を引かれた。強引に引きずっていかない辺り、僕への対応が丁寧になったなと思う。ユーシェも成長してるのかもしれないけど、僕とユーシェの関係も成長してる。でもそれって、さっき言ってたユーシェの気持ちと関係してるのかな、うーん……。
[p]
[voice storage="data11/ボイス/v_asa3898.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「とりあえずサロンにでも行きましょう」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
ただ、僕が悩んでいるとは言っても、顔に出してはユーシェに申し訳ない。今は何事もなかったかのように笑顔で対応した。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg18a.png"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj3803.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「いまホールでデザインコンペが行われてるんです」
[p]
[voice storage="data11/ボイス/v_asa3899.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もう？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
慌ててスケジュール表を取りだして現在時刻と照らしあわせると、確かにホールの時間割はデザインコンペに割り当てられている。
[p]
[playse storage="data5/効果音/se628.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj3804.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「始まる前にちょっとだけ覗いてきたんですけど、ひとの入りも中々でした。今頃は私のデザインも発表されているんでしょうね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_02.png"]
[voice storage="data11/ボイス/v_asa3900.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、じゃあユーシェがここにいたら駄目じゃないですか。せっかくなんだから観に行かないと……っ？」
[p]
[faceimg file="朝日/ASA_F_5_0_15"]
肩で上腕をぐいっと押された。ユーシェの頬が軽く膨らんでいる。
[p]
[fx kind="effect" file="effect/effect01" motion="横衝撃" shake="1" shake="1"]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_1_1_05.png"]
ユーシェってこんなにスキンシップをする方だっけ？　なんだか僕の前ではどんどん子ども化してるような？今頃はコンペで作品が展示されてるだろうから、緊張が高くなってテンションが上がってるのもあるんだろうけど、それにしても楽しそうだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_1_1_00.png"]
こんな悪戯みたいなことをされると、なんだか保護欲の方を刺激されてしまう。
[p]
[voice storage="data1/ボイス/v_ufj3805.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「以前にも言いましたけど、遊星さんと二人で喜びたいんです」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_1_0_08.png"]
[voice storage="data11/ボイス/v_asa3901.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。僕もユーシェと一緒に喜びたいです」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3806.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「鈍いです、違います。一緒にホールへ行って、一緒に観たいですと言ってるんです。サーシャは私の代わりにウェイトレスをやってくれるそうですから、二人きりです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_1_0_03.png"]
[voice storage="data11/ボイス/v_asa3902.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、一緒に……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
彼女の言うとおり、二人並んでユーシェの優勝の瞬間が観られたら最高だ。一番近くでおめでとうと言ってあげられる。でも。
[p]
[voice storage="data11/ボイス/v_asa3903.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様を置いて、長時間ひとりで行動するのは……」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data1/ボイス/v_ufj3807.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「言うと思いましたけどっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_1_0_04.png"]
ユーシェがくっついてる肩をぐいんぐいん回して僕を責める。くすぐったいし、子どもみたいなじゃれ合いが楽しい。
[p]
[fx kind="effect" file="effect/effect01" motion="横衝撃" shake="1" shake="1"]
[voice storage="data1/ボイス/v_ufj3808.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もう……ルナのことを気にしてばかりです。私のことも忘れないでほしいです」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_1_1_05.png"]
[voice storage="data11/ボイス/v_asa3904.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめんなさい、僕も行きたいんです。でもわかってください」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_ufj3809.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「最初からわかってました。どうせ遊星さんがルナより私を優先してくれるとは思いませんから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_1_1_00.png"]
[voice storage="data1/ボイス/v_ufj3810.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でもそんなわかっていることで拗ねるほど子どもでもありません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_m_1_1_01.png"]
[voice storage="data11/ボイス/v_asa3905.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「肩で攻撃してきたのに」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_ufj3811.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「しましたけどっ」
[p]
[image layer=1 page=fore storage="data9/立ち絵/ユルシュール/ufj_m_1_1_04.png"]
一際、力の強いタックルをぶつけられた。しかも正面から。でも体が軽いせいで痛くない。
[p]
[fx kind="effect" file="effect/effect01" motion="横衝撃" shake="1" shake="1"]
僕の周りをうろうろして、構って欲しくなったら体当たりしてきて。その髪型が垂れた耳を連想させてプードルみたいだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_04.png"]
[voice storage="data1/ボイス/v_ufj3812.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どうせそう言うだろうと思ってたから期待なんてしてません。でもルナと一緒なら観にきてくれます？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa3906.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様を誘って？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3813.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうです。本当は二人きりがいいけど、無理は言えませんから我慢してあげます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data11/ボイス/v_asa3907.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様と一緒に……はい、それなら行けると思います」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
どうせ彼女は予定を決めてないだろうし、コンペの内容は服飾に関わることだから、むしろ興味を持ってくれそうだ。
[p]
[voice storage="data1/ボイス/v_ufj3814.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「では、先に行って待ってますから、必ず来ていただきたいです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[voice storage="data11/ボイス/v_asa3908.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_ufj3815.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、でも」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_03.png"]
僕がさっそく教室へ向かおうとして体を翻したら、ユーシェは何かを思いだしたように声を出して引きとめてきた。
[p]
[voice storage="data11/ボイス/v_asa3909.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3816.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さんがあんまり近くにいると、素の声が出てしまいそうだから、少し立つ位置の距離は開けていただきたいです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_12.png"]
[voice storage="data1/ボイス/v_ufj3817.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナの前では、まだ余裕を見せていたいですから。はしゃぐわけにはいかないんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[voice storage="data11/ボイス/v_asa3910.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユーシェが二人で喜びたいって言ったのに」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3818.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それは……屋敷へ戻って、部屋に帰るまで我慢します」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_02.png"]
[voice storage="data11/ボイス/v_asa3911.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、わかりました。楽しみにしています」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_ufj3819.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、それともう一つだけ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_08.png"]
コンペの終わりまであと３０分。自分の中でちょっと時間を気にしつつ、何か言いたそうなユーシェの言葉を待った。
[p]
[voice storage="data1/ボイス/v_ufj3820.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さんにお聞きしますけど、日本人が消極的というのは本当です？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_01.png"]
[voice storage="data11/ボイス/v_asa3912.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「日本人が？　どうなんでしょう。僕は海外育ちなので、あまりネイティブの皆さんの比較対象にはならないかもしれません」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
[voice storage="data1/ボイス/v_ufj3821.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「じゃあ遊星さんは積極的なんです？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
[voice storage="data11/ボイス/v_asa3913.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうでしょう。でも夢を叶えるためなら、何事も積極的に挑もうと心掛けるようにはしています」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3822.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ふぅん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_08.png"]
ユーシェはほくそ笑むようにくすりと笑った。さっきまでの無邪気な表情と違う、普段の彼女に近い自信家らしさを表に出した笑みだ。
[p]
[voice storage="data1/ボイス/v_ufj3823.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「海外育ちなら知ってると思いますけど、私たちの地域の女性は、欲しいものがあれば自分から取りにいきます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa3914.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3824.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「じゃあ今夜、お部屋でお待ちしてます！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_00.png"]
[layopt layer=1 page=fore visible=false]
その言葉を最後にユーシェはサロンを出ていった。
[p]
[voice storage="data11/ボイス/v_asa3915.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……」
[p]
[faceimg file="朝日/ASA_F_5_0_15"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
それってつまり、恋にも積極的ですよって表明？
[p]
[voice storage="data11/ボイス/v_asa3916.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg file="朝日/ASA_F_5_0_22"]
[stopbgm]
どうしよう。今日の夜までに返事を決めないといけないくらい早急？さすが欧州、ぐいぐい来るなあ。でも向こうの女性は断った場合、一瞬で気持ちを切りかえてドライになるから、今後の生活にまで気を使わなくていいのはとても助かる。でも今だって夜に二人で会って、同じ夢を目指して、笑いながら好きなことを助けあって。今みたいに楽しくじゃれ合ってるなら、ユーシェのアピールとしては充分すぎるかもしれない。あとは踏みだす覚悟、なのかなあ。でもこれでただの勘違いだったら、僕の気持ちのやり場に困りそう。そのときは責任取ってね、ユーシェ。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg19a.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun5077.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「君、どこへ行ってたんだ。運命の相手にでも巡りあったのか？」
[p]
[playbgm storage="data1/音楽/bgm22.ogg"]
[voice storage="data11/ボイス/v_asa3917.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうなんでしょう……あ、いえ違います。男性ではありません」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
一瞬だけルナ様に驚いた顔をされたので、慌てて否定した。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_07.png"]
[voice storage="data1/ボイス/v_lun5078.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「というか君、人気ありそうだな。素直だしかわいいし、いかにも尽くしてくれそうだし。実際家事もできるし、凡そ女としての欠点が見当たらないじゃないか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
凡そ男であることが最大の問題です。欠点はなくても欠陥品です。
[p]
[voice storage="data1/ボイス/v_lun5079.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんな女性を独り占めできるとは光栄だな。だが花の命は短いというし、私でさえ素晴らしいと思える男性がいたら紹介するからな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data11/ボイス/v_asa3918.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様が素晴らしいと思う男性とはどのような方ですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_lun5080.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　んー……ハチ公？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
人間ではありませんでしたか……。
[p]
[playse storage="data5/効果音/se769.ogg" channel="2" vol="200"]
どのような「人」ですかと聞けば良かった。でも考えてその結果なら、覆ることはなさそうですね。せめて歴史上の人物なら、肉体系がいいのか学者がいいのか判断ができそうだったのに……。
[p]
[stopse channel="2"]
[voice storage="data11/ボイス/v_asa3919.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「つまり私は犬と結婚させられるんですか……？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun5081.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「嫌なら自分で相手を見つけることだ。というより動物と朝日は相性よさそうだな。犬に押したおされる朝日。うん、かわいい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
ユーシェのペットのモトカレに襲われた記憶が蘇った。
[p]
[voice storage="data11/ボイス/v_asa3920.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「せめて人間がいいです……」
[p]
[faceimg file="朝日/ASA_F_5_0_14"]
[voice storage="data1/ボイス/v_lun5082.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君の男性の好みも、いまいちわからないからな。ああスタンレーか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
あ、それいいかも。今後、好みの男性を聞かれたらそう答えておこう。
[p]
[voice storage="data11/ボイス/v_asa3921.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうだ。ルナ様こそデザイナーの中に好みのひとはいないのですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_lun5083.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あいつらゲイばかりだからな。スタンレーもきっとゲイだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data11/ボイス/v_asa3922.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「紛うことなき偏見ですね」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_lun5084.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあでも、私は個人の性嗜好には寛容だからな。自分で同性愛に踏みこもうとは思わないが、たとえ君がその道の人間でも、こちらに被害が及ばない限りは否定しないと伝えておく」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
[voice storage="data1/ボイス/v_miz3357.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「なになに、楽しそうな話題？」
[p]
[position layer=3 page=fore left=$left top=0]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_04.png"]
[playbgm storage="data1/音楽/bgm04.ogg" time="0"]
[voice storage="data11/ボイス/v_asa3923.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、この話題はもう終わりです。大丈夫ですルナ様、私はストレートですからそのつもりはありません。だからと言って、特定の異性と付きあいたいという思いもまだありません」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[voice storage="data1/ボイス/v_lun5085.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか。じゃあ朝日が群がられて鬱陶しいだけだから、表に出る必要もないな。サロンにでも行って寛ぐか」
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[position layer=3 page=fore left=-300 top=0]
[image layer=3 page=fore storage="data3/立ち絵/花之宮瑞穂/miz_s_1_2_03.png"]
[playbgm storage="data1/音楽/bgm50.ogg" time="2000"]
[voice storage="data11/ボイス/v_asa3924.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、かしこまり――」
[p]
[layopt layer=3 page=fore visible=false]
[faceimg file="朝日/ASA_F_5_0_00"]
あ、畏まっちゃ駄目だ。ホールへ行かないと。
[p]
[voice storage="data11/ボイス/v_asa3925.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「――そうでしたルナ様。私、見ておきたい催し物がありまして」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_lun5086.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が？　それほど有志による素人歌舞伎『隅田川花御所染』が観たかったのか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
ちょっと見たかったんですかルナ様……確かに下の階の教室で上演中ですね。
[p]
[voice storage="data11/ボイス/v_asa3926.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ホールでデザインコンペをやっているのはご存知ですか？　ユルシュール様のデザイン画も出品されているはずです」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_lun5087.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、この子どものお遊びのようなお祭りの中で、数少ない真っ当な企画だな。服飾が絡んでいる企画というだけで好感が持てる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
やった、ルナ様が興味を持っている。これなら誘いやすそうだ。
[p]
[voice storage="data11/ボイス/v_asa3927.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「では今から観に行きませんか？　もう結果発表の段階かもしれませんが、ユルシュール様の作品が優勝しているかもしれませんし」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_lun5088.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだな。私の作品も出品しているし、うん、観に行っておくか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
[voice storage="data11/ボイス/v_asa3928.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[stopbgm]
初めての情報だったせいか、ルナ様の言葉の意味がするりと頭の中に入ってこなかった。
[p]
[voice storage="data11/ボイス/v_asa3929.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、出品……されていたんですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_lun5089.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「参加するつもりはなかったんだが。興味はあったが、学院内のみのイベントだろう？　今は一日でも衣装製作の方に力を注ごうと思い、やめておくことにしたんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_02.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
言葉は選んでいるものの「所詮お遊びだろう？」という意味に感じられた。それでもルナ様が、はっきりものを言わないのは、ユーシェに対する気遣いだろうか。
[p]
[voice storage="data1/ボイス/v_lun5090.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だけど昨日の夜に八千代から相談されたんだ。出品予定の作品の一つが雑誌の丸写しだったとわかり、慌てて参加を取りけしたらしい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun5091.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなことで穴を空けては八千代の面子にも関わるだろう？　だからその場で部屋にあった物の中から仕方なくといったところだったんだが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
仕方なく……それならさすがに。でもルナ様の作品？嫌な予感がした。いや、ルナ様の作品なんだ。「嫌」な、なんて言葉を使っちゃいけない。僕は馬鹿な使用人だ。でも。だけど。
[p]
[voice storage="data11/ボイス/v_asa3930.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、行きましょう。発表が、終わってしまうかもしれません」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[cm]
自分でも気が逸っているとわかっていた。でも僕は急ぎたい。すぐにでも行かなくちゃいけない気がする。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_lun5092.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、待て。歩くのが早い。ひとにぶつかるぞ、ちゃんと避けろ」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[faceimg file="ルナ/LUN_F_1_2_05"]
男性に肩をぶつけて何度か謝った。中にはそれをきっかけに声を掛けてくるひともいたけど、自分でも意識しないうちに瞳孔が開いていたらしい。相手が笑顔を引きつらせて遠慮してしまうほどだった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg16a.png"]
[playse storage="data5/効果音/se326.ogg" channel="1"]
会場に着いたのは、予想通り結果発表の段階だった。その頃には観客も増えていたらしく、ユーシェの言っていた「なかなか」ではなく「それなり」の生徒や父兄がスタンディングでスクリーンを見守っている。そんな中、僕だけがこの場にいる全員とは別のものを見ていた。最後列から順に黒い頭を数え、その中にいるはずのブロンドを探す。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
一際目立つその髪の色はすぐに見つかった。少し呆然とした顔で、他の観客と同じ場所を見つめている。
[p]
[playse storage="data5/効果音/se608.ogg" channel="1"]
[voice storage="data1/ボイス/v_y113004.ogg"]
[cm]
[font color="#99ccff"]中年女性＠教員Ａ[/font][r]「当学院の教員五名と来賓客五名による投票の結果、優勝は」僕が彼女を見つけたのは、壇上の教員が結果発表を口にし始めた矢先だった。もちろん側に寄れるはずもなく、そのまま――
[p]
[voice storage="data1/ボイス/v_y113005.ogg"]
[cm]
[font color="#99ccff"]中年女性＠教員Ａ[/font][r]「こちらの作品です。『水仙』をテーマにした、非常に美しいデザイン画ですね。見る側にどのような生地を使い、どのように服が仕上がるのかを期待させることがとても上手くできています」
[p]
[playse storage="data5/効果音/se203.ogg" channel="1" loop="true"]
[voice storage="data1/ボイス/v_y113006.ogg"]
[cm]
[font color="#99ccff"]中年女性＠教員Ａ[/font][r]「続いて準優勝はこちらの『薔薇』をテーマにしたドレスです。こちらも王道のモチーフを使った良い作品です、ポイントは……」――そのまま、彼女の期待が粉々にされた瞬間の表情を眺めることしかできなかった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_07.png"]
[stopse channel="1"]
大きな拍手の中、フィリア女学院の制服を着た女生徒たちの囁きが聞こえてきた。「あれ誰の作品？」「どこのクラス？」このコンペは、結果が決まるまで出品者の名前を明かしていないみたいだ。つまり桜小路家の名前は一切の効果がなく、純粋な実力だけで優劣が決められたことになる。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_y113007.ogg"]
[cm]
[font color="#99ccff"]中年女性＠教員Ａ[/font][r]「優勝したこの作品は……桜小路ルナさん、の作品ですね。フィリア・クリスマス・コレクションでの活躍にも期待をしたいと思います」
[p]
[playse storage="data5/効果音/se203.ogg" channel="1" loop="true"]
[voice storage="data1/ボイス/v_lun5093.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が一位か。気分は悪くないな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_09.png"]
名前が発表されると同時に再び起こる拍手。その栄誉を受けるべきルナ様は、いつの間にか僕の隣に並んでいた。
[p]
[voice storage="data11/ボイス/v_asa3931.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「おめでとうございます……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_yat3192.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ルナ様、ありがとうございます。そしておめでとうございます」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_07.png"]
[faceimg file="山吹八千代/YAT_F_1_0_04"]
[stopse channel="1"]
八千代さんが僕たちに声を掛けてきたのは、拍手が徐々に収まってきた頃だった。
[p]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[position layer=4 page=fore left=$c_right top=0]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_00.png"]
[voice storage="data1/ボイス/v_yat3193.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ルナ様のお陰で助かりました……昨日の夜という突然のことではありましたが、お願いしてよかった」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_04.png"]
[voice storage="data1/ボイス/v_lun5094.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代、今はいい。後で話そう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_yat3194.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「――と、失礼いたしました。他の参加者もいるのに」
[p]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_07.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
八千代さんは口を押さえたが手遅れだった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_07.png"]
[playbgm storage="data1/音楽/bgm31.ogg"]
ユーシェが僕たちの会話に気付いていた。正面を見ていた顔の向きが変わり、その目が僕たちを捉えている。その頬の動きを見逃さなかった。ユーシェは確かに笑おうとした。砕けたガラスの心を精一杯の強がりで保ち「ま、今回はお遊びですから譲ってあげます！」と言いたかったはずだ。彼女は今までそうしてきたはずだ。ルナ様の前では余裕を崩さない。それが彼女の誇りだった。だけどこの瞬間、不幸にも、一番先に目が合った相手は僕だった。笑おうとした表情が崩れていく。見るも無残に砕けていく。心と、小さなプライドが。
[p]
[voice storage="data11/ボイス/v_asa3932.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユーシェっ……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
ここで僕は失敗を重ねた。目を合わせるべきでも、声を掛けるべきでもなかった。そのせいで強固に続けてきたはずの彼女の演技が、たった一人の観客の前でパアになってしまった。
[p]
[voice storage="data1/ボイス/v_ufj3825.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_06.png"]
長い下睫毛の端に涙が溜まる。ルナ様の前でその姿を晒さない為の選択肢が、彼女には一つしか残されていなかった。
[p]
[voice storage="data1/ボイス/v_ufj3826.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どいてっ……！」
[p]
[layopt layer=1 page=fore visible=false]
[stopbgm]
ユーシェは僕たちのいる場所と反対側の扉へ向かった。コンペが総評に入っていた為、結果だけ見て帰りはじめた客の流れと合い、彼女はすいすいと人波を掻きわけて進んでいく。
[p]
[voice storage="data11/ボイス/v_asa3933.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[playbgm storage="data1/音楽/bgm33.ogg"]
[voice storage="data1/ボイス/v_lun5095.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[image layer=4 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_07.png"]
[voice storage="data11/ボイス/v_asa3934.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、申し訳ありません……腹部の調子がおかしく、医務室へ行って参ります！」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
[voice storage="data1/ボイス/v_lun5096.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「調子がおかしいと……そんなに慌てながら言われても説得力が――朝日？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_08.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[playse storage="data5/効果音/se326.ogg" channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
ルナ様に高速で頭を下げて廊下へ飛びだした。だって、もしもユーシェが途中でこらえきれずに涙をこぼし、それを教室の誰かにでも見られたら……！
[p]
[playse storage="data9/効果音/se712.ogg" channel="2"]
急いで追いかける必要があった。二人きりのときに見たあどけない笑顔を思いだすと、彼女を守らなければいけない衝動に駆りたてられたからだ。しかし慌てて廊下へ出たのは失敗だった。そこには文化祭の客が大勢いて、直線を追いかけるだけのはずが、むしろ距離は遠ざかった。
[p]
[voice storage="data11/ボイス/v_asa3935.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユーシェ、待って！」
[p]
[font size="36:36"]
[faceimg file="朝日/ASA_F_5_0_10"]
[playse storage="data5/効果音/se427.ogg" channel="1"]
地声かと思われるほどの声を思わず漏らした。だけど追いつけず、僕がエレベーターのボタンへ触れたときには、扉が閉まり右側の階数表示がぐんぐん下がりはじめた。
[p]
[font size="24:24"]
エレベーターが速い……もう一台はまだ一階にある。このままじゃ追いつけない。そうだ、隣には階段があったはず……！
[p]
[voice storage="data1/ボイス/v_lun5097.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、いた。朝日、どこへ……」
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[playse storage="data9/効果音/se712.ogg" channel="2"]
ルナ様への申し訳なさは確かにあった。だけど今は、ユーシェの為になる僕でなくてはという思いが体を衝きうごかしていた。
[p]
[cm]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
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
[jump storage="scenario/本編/U09_02C.ks" target="*MAIN"]
