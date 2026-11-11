; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"実録・ホモができるまで\"|\"１１月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/U11_03C.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg01m.png"]
兄との対談が終わった僕とサーシャさんは、ユーシェを連れて屋敷へ戻るつもりだった。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg14c.png"]
でもできなかった。ユーシェが完全に意気消沈して、ろくに歩けないほどだった。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg18c.png"]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
このままじゃみんなに報告もできない。止むを得ず、少し休んでから屋敷へ戻ることにした。
[p]
[playbgm storage="data1/音楽/bgm30.ogg"]
[voice storage="data11/ボイス/v_yuu1055.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ大丈夫？　ごめん、こんなに辛い思いをさせるとは思わなかった」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_sbj3172.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お嬢様、水を。さ、鼻を開けて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu1056.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「サーシャさん、無理です。今のユーシェにはツッコミも入れることはできません」
[p]
[faceimg file="朝日/ASA_F_0_0_13"]
[voice storage="data1/ボイス/v_sbj3173.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お嬢様、水を。さ、下の口を開けて」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
下ネタは苦手なので口にはしませんが、突っこまれる方も無理です……。サーシャさんは何度か主人を笑わせようとしたけど、ソファーにぐったりと体を預けたユーシェは反応すらしなかった。
[p]
[layopt layer=1 page=fore visible=false]
その隣へ座り手を握る。あまりに無反応だから少し心配してたけど、肌に触れると柔らかく、とても温かかったから、ほっと安心することができた。
[p]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
しばらく握りつづけていたら、ようやくむくりと頭を上げた。だけどその表情は、普段と比べてあまりにも暗いものだった。
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
[voice storage="data1/ボイス/v_ufj4100.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私……」
[p]
[stopbgm]
声にも覇気がない。どこかぼんやりとしている。
[p]
[voice storage="data1/ボイス/v_ufj4101.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「何か悪いことをしたんでしょうか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
[voice storage="data1/ボイス/v_ufj4102.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「自分でもついキツいことを言ってしまったり、カッとなったりする性格なのは知っています。でも直そうとしてきましたし、普段はひとには親切に接するようにしてきたつもりです」
[p]
[voice storage="data1/ボイス/v_ufj4103.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「デザインに対しても努力をしてきましたし、誓ってズルはしていないつもりです。真面目にやっていれば、いつか報われると信じて……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
[voice storage="data1/ボイス/v_ufj4104a.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なのにどうして、せっかく描いたデザインのために、愛しいひとと離れ離れにされなければならないんですか……？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj4105.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「大好きなひとと、喜びを分かちあいたかっただけなのに……私の好きなひとと……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
ユーシェは今にも子どものように泣きだしてしまいそうだった。
[p]
[voice storage="data1/ボイス/v_ufj4106.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「誰かに勝とうとするからいけないんでしょうか……ひとに勝ちたいと思うから……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[voice storage="data11/ボイス/v_yuu1057.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「違うよユーシェ。聞いて。ユーシェは何も悪いことをしてないから」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_ufj4107.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「じゃあどうしてこんな目に合うんですか？　私は遊星さんと一緖にいたいです。離れたくないんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
[voice storage="data1/ボイス/v_ufj4108.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「二人でデザインをして過ごせるなら、大きな企業や独立したデザイナーじゃなくても構いません……実力に合った生活で構いません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_06.png"]
[voice storage="data1/ボイス/v_ufj4109.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さんが私のデザインを笑いながら誉めてくれる毎日を過ごせるなら、小さな洋品店でいいんです……」
[p]
[voice storage="data11/ボイス/v_yuu1058.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェには才能があるんだから、そんなこと言わないで。弱気になる時は誰でもあると思うけど、そんな言葉を口に出しちゃ駄目だよ。というより」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
ユーシェの体に触れていない方の手で彼女の顎を持ちあげた。その蒼い瞳に正面から目を合わせる。
[p]
[voice storage="data11/ボイス/v_yuu1059.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「というよりごめん。僕はショーの結果が最優秀賞を取っても取れなくても、ユーシェから離れるつもりはないんだ」
[p]
[faceimg file="朝日/ASA_F_0_0_03"]
[voice storage="data1/ボイス/v_ufj4110.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_07.png"]
[voice storage="data11/ボイス/v_yuu1060.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「学院長室へ入る前に話せば良かった。ごめんね驚かせて。こんなに落ちこむとは思わなかった」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data11/ボイス/v_yuu1061.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いやこの場合、そこまでショックを受けてくれてありがとうかな？　ユーシェが納得しないとしても、もっと怒る方に感情が向かうと思ってたから」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data11/ボイス/v_yuu1062.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ごめんね、僕は自分の兄を騙したんだ。もちろん最優秀賞を取ったら約束は守ってもらうけど、取れなかったときは逃げちゃおうと思って」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_ufj4111.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はっ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_07.png"]
[stopbgm]
ユーシェの目がぱちくりと開いた。
[p]
[voice storage="data11/ボイス/v_yuu1063.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「別に放逐されても死ぬわけじゃないし、それをきっかけにお仕事を見つけて一人で暮らそうかなって」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[playbgm storage="data1/音楽/bgm00.ogg"]
[voice storage="data11/ボイス/v_yuu1064.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「兄さまも怖い人みたいに血眼になって追いかけてくるわけじゃないだろうし、彼の生活範囲に近付かなければ大丈夫だと思うんだよね」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
ユーシェの口があんぐりと開いた。
[p]
[voice storage="data11/ボイス/v_yuu1065.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ちょっと甘えちゃうけど、交通費さえあればスイスへ行っても構わないし……英語、仏語、独語は使えるから暮らすのには困らないと思うんだ。その、仕事もちょっとは自信あるから」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data11/ボイス/v_yuu1066.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ様には事情を話して許してもらわないといけないけどね。でもあのひとは優しいから、一度目は駄目でも何度も謝ればいつか許してくれるんじゃないかと思う」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data11/ボイス/v_yuu1067.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ様に許してもらえたなら、僕を解雇して、絶縁してもらえばいい。兄は彼女のことを気に入ってるし、彼女自身が僕に騙された被害者であれば危害を加えたりはしないよ」
[p]
[faceimg file="朝日/ASA_F_0_0_09"]
[voice storage="data11/ボイス/v_yuu1068.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あとはユーシェに対して兄がちょっかいを掛けてくることだけが不安だけど、僕はジャンメール家に仕えてるわけじゃないから、兄にはユーシェを表立って責められる理由がないんだ」
[p]
[faceimg file="朝日/ASA_F_0_0_03"]
[voice storage="data11/ボイス/v_yuu1069.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「離れたくないとユーシェが言ってくれるなら、密に連絡を取りあって二人で乗りきろう」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data11/ボイス/v_yuu1070.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だからユーシェと離れ離れになることなんてないよ。大丈夫」
[p]
[faceimg file="朝日/ASA_F_0_0_07"]
握っているユーシェの手が震えていた。わなわなと震えていた。
[p]
[voice storage="data11/ボイス/v_yuu1071.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だけど学院を辞めさせられた後は一人で暮らせても、ショーに参加できるかできないかは兄の気持ちひとつでしょ？」
[p]
[faceimg file="朝日/ASA_F_0_0_03"]
[voice storage="data11/ボイス/v_yuu1072.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だからそれだけは認めてもらわないといけなかった。逆にそれさえ認めてもらっちゃえば、後のことは適当でも良かったんだ。生きてればなんとかなるよ」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_ufj4112.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「じゃあどうして……ショーにそこまで拘ったんです？　別に無理して参加しなくても……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
[voice storage="data11/ボイス/v_yuu1073.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だってお兄様に僕の正体がバレてると気付いた時点で、あのひとが僕を退学にするのは決定事項だと思ったから」
[p]
[faceimg file="朝日/ASA_F_0_0_03"]
[voice storage="data11/ボイス/v_yuu1074.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それならいっそのこと、ショーが終わるまで延命させてもらった方がいいと思ったんだ。一ヵ月分、多く学院にいられるなら……」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data11/ボイス/v_yuu1075.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「まさか、最優秀賞を取ったら三年間認めてもらえるっていうのは、想像してなかったけどね。ラッキーだったね」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_ufj4113.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
[voice storage="data11/ボイス/v_yuu1076.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それにどうせ退学になるなら、やっぱりショーには参加して思い出にしたいし……」
[p]
[faceimg file="朝日/ASA_F_0_0_05"]
[voice storage="data1/ボイス/v_ufj4114.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「遊星さん」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_05.png"]
[voice storage="data11/ボイス/v_yuu1077.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「えっ？」
[p]
[faceimg file="朝日/ASA_F_0_0_16"]
[voice storage="data1/ボイス/v_ufj4115.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もう！」
[p]
[image layer=2 page=fore storage="data5/立ち絵/ユルシュール/ufj_l_0_0_15.png"]
握ってない方の手がぶんと振りあげられた。思わずおどけて体を丸めてみせる。
[p]
[playse storage="data5/効果音/se021.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj4116.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「どうして言ってくれなかったんですか！　もう！　もうっ！」
[p]
ぽかぽかと頭を叩かれた。明らかにじゃれついている強さで、全然痛くない。
[p]
[playse storage="data5/効果音/se221.ogg" channel="2"]
[voice storage="data1/ボイス/v_ufj4117.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「『故郷の屋根裏部屋』とか『負けたらもう会えない』なんて言うから、本気で心配したんです、ひどいです！」
[p]
[image layer=2 page=fore storage="data5/立ち絵/ユルシュール/ufj_l_0_1_06.png"]
[voice storage="data11/ボイス/v_yuu1078.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ごめん。あんなに落ちこむなんて思ってなかったから。でも言われてみれば、最近のユーシェは弱ってばかりだから、気付いてあげるべきだったかも」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_ufj4118.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「誰が弱ってばかりなんです？」
[p]
[image layer=2 page=fore storage="data5/立ち絵/ユルシュール/ufj_l_0_1_05.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_yuu1079.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「デザインの締め切りのときとかー……今日とか？」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_ufj4119.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「う……だって……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_1_18.png"]
[voice storage="data11/ボイス/v_yuu1080.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「最近はもう強気だったころよりも、弱気な顔のユーシェばっかり浮かんでくるようになっちゃった」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_ufj4120.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もうっ、仕方なかったんです！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_0_13.png"]
とうとうがばりと被さってきて、抱きつくような形でそのまま押したおされた。ソファーの上で仰向けになる。
[p]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj4121.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「『遊星さんと会えなくなる』なんて言われたら、落ちこむに決まってるじゃないですか。今はもう毎日恋で胸を締めつけられて、好きで好きで愛しくて、仕方ない時期なんですよ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_0_16.png"]
[voice storage="data11/ボイス/v_yuu1081.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、でも実は、僕もお兄様も故郷へ行くと言っただけで、会えなくなるなんて言ってなかったりするんだよ」
[p]
[faceimg file="朝日/ASA_F_0_0_05"]
[voice storage="data1/ボイス/v_ufj4122.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「むううううぅうきいいいいいいいぃー」
[p]
[image layer=2 page=fore storage="data5/立ち絵/ユルシュール/ufj_l_0_0_15.png"]
[playse storage="data5/効果音/se221.ogg" channel="2"]
[voice storage="data11/ボイス/v_yuu1082.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あああやめてくすぐらないで。ひゃっ、あはっ、あははっ」
[p]
[faceimg file="朝日/ASA_F_0_0_08"]
[voice storage="data1/ボイス/v_ufj4123.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うう……本当に、本気でいなくなると思って……お父様に逆らって、駆け落ちしてでも一緒にいようと思ってたのに」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_0_16.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_yuu1083.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、そういえば、暮らすのは小さい洋品店でもいいなんて言ってたような？」
[p]
[faceimg file="朝日/ASA_F_0_0_07"]
[voice storage="data1/ボイス/v_ufj4124.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「やっ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_0_13.png"]
[voice storage="data11/ボイス/v_yuu1084.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あれ嬉しかったなあ。僕もそういう素朴で夢のある生活にも憧れる。ちょっと大げさだったけどね」
[p]
[faceimg file="朝日/ASA_F_0_0_08"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_ufj4125.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ばかですわひどいですわ！　もうもうもう！　もうもう！」
[p]
[image layer=2 page=fore storage="data5/立ち絵/ユルシュール/ufj_l_0_0_15.png"]
[playse storage="data5/効果音/se221.ogg" channel="1"]
ユーシェは牛のようにモウモウ言いながら、僕の胸に体を押しつけてきた。
[p]
[voice storage="data11/ボイス/v_yuu1085.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あはは」
[p]
[faceimg file="朝日/ASA_F_0_0_08"]
[voice storage="data1/ボイス/v_ufj4126.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「おっ、お詫びとしてキスが欲しいです。キス。してくれないと私からします。いっぱいキスしてください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_0_13.png"]
[voice storage="data1/ボイス/v_ufj4127.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「キス。キスです。キスしたいです。キスしてください。キス」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_1_16.png"]
[voice storage="data11/ボイス/v_yuu1086.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、うん……だけどそろそろ気付いた方がいいかも。サーシャさんがずっと見てる」
[p]
[faceimg file="朝日/ASA_F_0_0_05"]
[stopse channel="1"]
[position layer=1 page=fore left=140 top=0]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
[voice storage="data1/ボイス/v_sbj3174.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「若いっていいわねえ。和解しただけに」急に老けこんだように見えたサーシャさんは、サロンに残っていた湊の土山茶をずずずと啜っていた。
[p]
[voice storage="data1/ボイス/v_sbj3175.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「アジャーリ餅がまた、お茶に合っておいしいわあ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj4128.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャならいいです。それよりまだお詫びのキスをいただいてません」
[p]
[image layer=2 page=fore storage="data5/立ち絵/ユルシュール/ufj_l_0_1_15.png"]
[voice storage="data11/ボイス/v_yuu1087.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あの、サーシャさんの前では、まだこんなに甘えられたことなかったはずだよ。やっぱり人前は良くないよ」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
[voice storage="data1/ボイス/v_ufj4129.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「う……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_l_0_1_13.png"]
[voice storage="data11/ボイス/v_yuu1088.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「まだ学校の中だし、後で部屋へ戻ったら」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_ufj4130.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わかりました。約束ですからね？」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_16.png"]
ユーシェがようやく僕の上からどいてくれた。あんなに沈んでたのに回復するのは一瞬だなんて、げに恐ろしきは乙女心の気がする。だけどこの上げ幅と下げ幅が、兄さまの言うところの恋愛感情の無駄なところなんだろうな。確かに生産性を考えたら、上がってるときの幅を考えても、下がってるときが悪すぎるかも。なんて考えてしまう僕は、やっぱり兄さまと同じ血が流れてるのかな、と思ってちょっとだけ嬉しかった。
[p]
[voice storage="data1/ボイス/v_sbj3176.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「じゃ、戻りましょうか？」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
土山茶二杯目に入っていたサーシャさんは、まだおばあちゃんらしい挙動でのっそりと動きはじめた。
[p]
[voice storage="data11/ボイス/v_yuu1089.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、待ってください、その前に……そのお茶を飲みおえるまでで良いので、サーシャさんからも話を聞かせてもらえませんか？」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_sbj3177.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「私に？　あらなあに？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu1090.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「兄とのことです。知りあいみたいでしたけど、どんな関係があるんですか？」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_ufj4131.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、それは私も気になってました。サーシャはあまり自分の過去を話さないから……スタンレーのアトリエにいたというのは知ってましたけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_01.png"]
[voice storage="data1/ボイス/v_sbj3178.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あらあら、おばちゃんの過去なんて聞いてもつまらないわよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
そう言いつつも、サーシャさんはこぽぽとふたり分のお茶を注いでくれた。アジャーリ餅という瑞穂様のお土産のお菓子付き。
[p]
[voice storage="data1/ボイス/v_ufj4132.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「では主人の私からお願いします。何があったか知りたいです」
[p]
[voice storage="data1/ボイス/v_sbj3179.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「んー……まあ細かい人間関係ははしょって核心だけ先に話しちゃうと、私ってジャンのことが好きだったのね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data11/ボイス/v_yuu1091.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「えっ」
[p]
[faceimg file="朝日/ASA_F_0_0_16"]
[voice storage="data1/ボイス/v_ufj4133.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_02.png"]
あまりに自然な話し方だから、違和感みたいなものが全くなかった。そうなんだ、ジャンのことを……。
[p]
[voice storage="data1/ボイス/v_sbj3180.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ジャンとは結構小さい頃からの付きあいでね？　私は小さい頃から女の子の格好してた時が多かったから、家族にも近所の子からも馬鹿にされたり、嫌がられたりしたんだけど、ジャンだけは違ったのよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data1/ボイス/v_sbj3181.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あのひと適当だから、性別なんて本人が男か女か決めれば体なんてどっちでもいいじゃん？　程度の気持ちだったんでしょうね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data11/ボイス/v_yuu1092.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、わかります……僕はジャンのそういうところに憧れて」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_sbj3182.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「好きなひとが憧れ、なんて言われると、やっぱり嬉しいわあ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
好きなひと……ってことは、サーシャさんは今でもジャンのことが好きなんだ。
[p]
[voice storage="data1/ボイス/v_sbj3183.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「で、まあー……彼が服飾の道へ進んで、私は彼の側にいたくて、何かの役に立ちたくて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
[voice storage="data1/ボイス/v_sbj3184.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「思えば純粋だったんだろうなあ。見返りなんていらないと思ってたよ。独立するから手伝ってくれって言われたときは本気で感動した。本当に、側にいられればいいと思ってた」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
あ、サーシャさんの言葉遣いが……男性っぽく。少しの間、思い出に浸ったりしたいのかな。
[p]
[voice storage="data1/ボイス/v_sbj3185.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「で、忙しい時間を駆けぬけて二年ー……みんなの努力の甲斐もあって、徐々にあのひとは認められはじめたんだけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_02.png"]
[voice storage="data1/ボイス/v_sbj3186.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「まあ有名になれば当然周りにひとは増えるんだよ。当然だよね。わかってたことだよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data1/ボイス/v_sbj3187.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「でも当然、彼が私に割ける時間は減っていくわけでー……なんでだろうね。その頃には私なにやってんだろって思うようになってた。見返りなんて、一緒にいる時間なんて求めなかったはずなのに」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_sbj3188.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ま、彼、モテたしね。側にいるのも側にいられないのも辛いなって思う時間が増えてきて、昔のようにひた走れなくなったわけ。その時から私が一番嫌いだったのがー……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
[voice storage="data11/ボイス/v_yuu1093.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、うちの兄ですか」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_sbj3189.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ウィ。イオンはジャンの同級生だけど、別々の道を歩いて、同じ頃に同じ程度に有名になってたんだ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_sbj3190.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あの男の何がムカつくって、私たちの仕事の結果を見てはジャンにアドバイスすんの。ここが効率悪いとか、この衣装のデザインがよくないとか。他社の赤の他人がなんなのよとか思ってたよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_02.png"]
[voice storage="data1/ボイス/v_sbj3191.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「でももっとムカついたのは、あの男、ジャンの前だと笑うんだよ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_06.png"]
[voice storage="data1/ボイス/v_sbj3192.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ジャンの前だとフッツーに笑うの。普段は絶対笑わないのに。あ、本当の意味で友達なんだなー……とか思ってたら、ある日私のとこ来て言うわけよ。『おまえはジャンに恋愛感情を持っているのか？』って」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_02.png"]
[voice storage="data1/ボイス/v_sbj3193.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「『奴はこれから二年が大事な時期だから会える時間はさらに減る』って。『それが耐えられないのなら、ジャンの期待を裏切る前に出ていけ』とか言うの。ほとんど初対面だよ？　馬鹿じゃないの？　って」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu1094.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「兄が……そんな、余計なおせっかいを？」
[p]
[faceimg file="朝日/ASA_F_0_0_16"]
するわけない、と思ってた。そういう人間関係の細かい心の機微を重要視しないひとだ。それとも、重要視するからこそ、そういった可能性のある人間を排除して、確実な生産性を求めたんだろうか。
[p]
[voice storage="data1/ボイス/v_sbj3194.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「でー、すんごいムカついたんだけど、実はソレ、私の核心突いちゃったんだよね。ずっと同じこと考えてた。ジャンの気を引くために、わざと大きなミスをしてやろうなんてことまで考えてた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_02.png"]
[voice storage="data1/ボイス/v_sbj3195.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「や、もう泣いたね。一晩中泣いた。何が悔しかったって、十何年も側にいた私よか、ぽっと出のあの男の方が、ジャンのことを誠実に信頼してて、嫌われ役まで買って出てんのよ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_06.png"]
[voice storage="data1/ボイス/v_sbj3196.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ちょおおおおー嫉妬した。あの男の方が私よかジャンのこと好きなんじゃんって。それが何より悔しかった。結局見返りを求めてた私と違って、あの男はジャンに何も求めない掛け値なしの友人なのよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_sbj3197.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「で、次の日にジャンと話しあって、一晩中飲んだくれてお別れちゃんちゃん、ってワケ。おしまい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu1095.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はあー……」
[p]
[faceimg file="朝日/ASA_F_0_0_16"]
ごめんなさい。僕はいまサーシャさんの過去よりも、あの兄が友情という心を内側に宿していたという事実に驚愕しています。しかもそんな、青臭い春みたいな真似を……この話を兄にしたらどうなるんだろう。だけどまだとても、聞いてみる勇気はない。
[p]
[voice storage="data1/ボイス/v_sbj3198.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ま、大分色んなトコはしょってあるけど、そんなことがあったのよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj4134.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それほど面白い話でもありませんでした。私と遊星さんの方が、よほどドラマチックな恋愛をしてます」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
[voice storage="data11/ボイス/v_yuu1096.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ユーシェ……自分から聞いたのに」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
むしろ僕はもっと兄の話を聞きたい。だけど女性言葉に戻ったサーシャさんはそれ以上語らず、くすくすと笑うだけだった。
[p]
[voice storage="data1/ボイス/v_sbj3199.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ま、そんなわけで今でもあの男は大嫌いなの。この学院のトップとして、入学式で再会したときはどうしてやろうかと思ったけど、ま、過去のことだしね。こっちが大人になって許してあげたわ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[voice storage="data1/ボイス/v_ufj4135.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え？　今の話はサーシャが一方的に嫉妬していただけで、学院長代理は悪くないですよね？　あら？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
人には色んな歴史があるなあ……もしもジャンと話す機会があれば、サーシャさんのことをどう思ってたのか聞いてみたい。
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
[jump storage="scenario/本編/U11_03C.ks" target="*MAIN"]
