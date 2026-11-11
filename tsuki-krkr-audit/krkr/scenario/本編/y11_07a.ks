; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"わらしべクラスチェンジ\"|\"１１月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/Y11_08A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg30f.png"]
[cm]
[playbgm storage="data1/音楽/bgm10.ogg"]
仕事を始めて生活が落ち着き、二週間が経った。初めは頻繁にメールを送ってきていた東京のみんなも、僕らが上手くやっていると知ると安心してくれたみたいで、夜のメールの返信ラッシュは落ち着いていた。名波さんは湊がうまくメールしてくれたみたいで、殺意のこもったメールは来なくなった。もし東京に戻ることがあっても、出会い頭に刺されたりせずに済みそうだ。けれど、別の問題が浮上していた。僕は割烹着を着てるだけで、普通に男として振舞っているのに……男性ファンの増加が止まらない……。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[msgshow]
[image layer=0 page=back storage="data2/画像/bg/bg22f.png"]
今日は日曜日。僕と湊の勤め先はお休みなので、ふたりで買い出しに出てきた。湊が女性ものの下着を買いに行っているあいだ、僕は通りで待っていたんだけど……通り過ぎた若い男性が、何かに気づいた顔で戻ってくる。
[p]
[voice storage="data1/ボイス/v_x036001.ogg"]
[cm]
[font color="#99ccff"]青年男性[/font][r]「あ、あの……君、今何してんの？　もしヒマだったら、俺と……」これで２５人目……僕はそろそろ、愛想笑いがひきつってきていた。東京でも声をかけられて困ったけど、まさかそれ以上なんて……。
[p]
[voice storage="data14/ボイス/v_yuu1587.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、すみません、連れがいるので。それに僕、男です」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_11"]
[voice storage="data1/ボイス/v_x036002.ogg"]
[cm]
[font color="#99ccff"]青年男性[/font][r]「ご、ごめん、分かってて声かけた。うちの学食に来てる子だよね？　ゆうちゃん、っておばさんに呼ばれてる」
[p]
[fx kind="effect" file="effect/effect01" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
ええー……僕、男なのに。男だって知ってて声をかけてくるのか……。
[p]
[voice storage="data1/ボイス/v_x036003.ogg"]
[cm]
[font color="#99ccff"]青年男性[/font][r]「うちの大学でうわさになってるよ、君。男だって分かってるやつもいるけど、それでも君くらい美人だったら……」
[p]
[voice storage="data14/ボイス/v_yuu1588.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「すすすみませんっ、僕用事があるのでっ……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_17"]
[voice storage="data1/ボイス/v_x036004.ogg"]
[cm]
[font color="#99ccff"]青年男性[/font][r]「あっ、ちょっと……お、男かどうか確かめさせてっ！　俺そしたらあきらめつくからっ！」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
いったん僕はその場から逃げ出し、別の経路から戻ってくることにした。買い物一つでも変な体力を使ってしまう……困ったなあ。
[p]
[cm]
[msgshow]
[image layer=0 page=back storage="data2/画像/bg/bg30f.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg22f.png"]
しかし帰ってくると、さらに事態が悪化していた。僕のちょっと前を歩いていた三人が振り返り、獲物を見つけたような顔で見てくる。
[p]
[msgshow]
[voice storage="data1/ボイス/v_x106008.ogg"]
[cm]
[font color="#99ccff"]青年男性＠男子学生Ａ[/font][r]「大蔵さん！　大蔵さんがいるぞ！　やっぱりこの辺に住んでるんだ！」
[p]
[voice storage="data1/ボイス/v_x106009.ogg"]
[cm]
[font color="#99ccff"]青年男性Ａ＠男子学生Ｂ[/font][r]「僕らとお話しませんか！　学食でひと目見た、あの日あの時あの場所で！」
[p]
[voice storage="data1/ボイス/v_x116008.ogg"]
[cm]
[font color="#99ccff"]青年男性Ｂ＠男子学生Ｃ[/font][r]「あっ、逃げた！　うぉーい、むぁぁってくだすわぁぁぁいっ！」
[p]
[voice storage="data14/ボイス/v_yuu1589.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だ、だから僕は男なんですってばっ！　捕まえたって、なんにも面白いことありませんからーっ！」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_09"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
確かに古来から衆道は存在していて、ボーイズラブとか、そういうものもあるっていうけど……。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30f.png"]
僕の見た目が見た目だから、そういう興味を持たれることは少なくなかった。でもそれは、一部の人の性質だと思っていたのに……。……ひげでも生やしたらさすがに諦めてくれるかな。僕はりそなに連絡して、付け髭を手配してもらおうかと本気で考えていた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg22f.png"]
湊は下着を買い終わっても、まだ色々と物入りみたいだ。メールが来て、もう一時間かかると言われた。
[p]
[msgshow]
早めに合流すると、湊を巻き込んでしまう。さっきから発見されるたびに逃げて、さすがに少し疲労を感じていた。湊は大量にもらったラブレターのことをけろっとスルーしてしまったそうで、工場や町の人たちは既に心を折られていた。見事な対応だと思う。商店街の人はみんな湊の味方をしてくれるし、一人歩きでも男性に絡まれたりはしない……つまり危機が続いているのは、僕だけということになる。湊を守りたいと言ったけど、僕が誰かに守られたい気分だ。いや、情けないこと言ってちゃだめだ……毅然として対応すれば、きっと分かってもらえるはず。
[p]
[voice storage="data14/ボイス/v_yuu1590.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……というわけなんだけど、どう思う？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_09"]
僕は物陰に身をひそめて、電話先の妹に尋ねてみた。彼女ならスマートな助言をくれると期待してのことだ。
[p]
[voice storage="data1/ボイス/v_res6008.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「兄が男性にもてるなんて、昔からのことですが……男性の服装に戻っても、というのは意外ですね」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[voice storage="data1/ボイス/v_res6009.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「考えられるのは、女装を続けて色気が出てきたのではないかということですが……まあ、乙です」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[voice storage="data14/ボイス/v_yuu1591.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お、乙って言われても……それで、男らしく見せるために協力をお願いしたいんだ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_11"]
[voice storage="data1/ボイス/v_res6010.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「やです。そっちが住みづらくなったほうが、東京に泣いて帰ってきやすいと思ってますし」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_04"]
[voice storage="data1/ボイス/v_res6011.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そっちに行くために時間取ってもいいですが、私も忙しいんです。こうやって電話してくれたことは評価してますけど」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_12"]
[voice storage="data1/ボイス/v_res6012.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「兄が私を頼ってくれると、普通に嬉しいです。私、忘れられてないなと確認できますし」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_11"]
[voice storage="data14/ボイス/v_yuu1592.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「絶対忘れないから、心配しないで。今は遠くにいるけど……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_res6013.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……そのまま居なくなったりしないでくださいね。兄にＧＰＳの発信機を身につけさせたいくらいです」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_03"]
[voice storage="data14/ボイス/v_yuu1593.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「大丈夫、絶対どこにも行かない。電話が止まるようなヘマもしないよ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_res6014.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「私もですね、何か出来る事はないかと考えてます。兄をそのまま婿にやるわけにはいきません」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[voice storage="data1/ボイス/v_res6015.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「だって私、ブラコンですから」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_19"]
[voice storage="data14/ボイス/v_yuu1594.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん……僕も妹として、りそなのことを想ってるよ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[voice storage="data1/ボイス/v_res6016.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……ミナトンが羨ましいです。小さい頃から兄が好きで、こうやって独り占め出来て。完全にリア充ですね」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[voice storage="data1/ボイス/v_res6017.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「まあいいです、困らせてばかりだとほんとに逃げられちゃいますし」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_06"]
[voice storage="data1/ボイス/v_res6018.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ヒゲなんて生やさなくても、スーツでも着てグラサンでもすればいいですよ。送りましょうか？」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_01"]
[voice storage="data14/ボイス/v_yuu1595.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いや……情けないことなんだけど。今の状況をりそなに話したら、それだけで気持ちが楽になったよ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[voice storage="data1/ボイス/v_res6019.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「兄が男性にもてて困るなんて、ほんとただの愚痴ですね。次は私を喜ばせる話をしてください」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_05"]
[voice storage="data14/ボイス/v_yuu1596.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん。僕はりそなのことが大好きだよ。電話に出てくれてありがとう」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[voice storage="data1/ボイス/v_res6020.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……これから留守電にするので、今のセリフをもう一回吹き込むといいですよ。妹は意外と単純です」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_12"]
[voice storage="data1/ボイス/v_res6021.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「お兄さま、どうぞご無事で。ミナトンにもよろしく言っておいてください」
[p]
[faceimg file="大蔵りそな/RES_F_0_0_00"]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
思わぬお願いをされたな……ちゃんと吹き込んでおくつもりだけど、改めて言うのは恥ずかしい。
[p]
[voice storage="data1/ボイス/v_x136001.ogg"]
[cm]
[font color="#99ccff"]広橋＠スーツの男性[/font][r]「あのー……電話終わった？　ちょっといいかな、君」また声をかけられてしまった……どうやってごめんなさいしたら、走って逃げずに済むだろう……。
[p]
[voice storage="data14/ボイス/v_yuu1597.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「すみません、僕男なので……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[voice storage="data1/ボイス/v_x136002.ogg"]
[cm]
[font color="#99ccff"]広橋＠スーツの男性[/font][r]「……えぇっ？　そ、それはそれは……凄いな、まるっきり女の子だよ。いやいや驚いた」あれ……普通のナンパの人とは違うみたいだ。僕のことを、妙に熱のこもった目では見てない。
[p]
[voice storage="data1/ボイス/v_x136003.ogg"]
[cm]
[font color="#99ccff"]広橋＠スーツの男性[/font][r]「ああ、申し遅れました……僕は大阪のほうでメイド喫茶をやってます、広橋と言います。わかります？　メイド喫茶」
[p]
[voice storage="data14/ボイス/v_yuu1598.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「メイド喫茶……ですか？　その店長の方が、僕に何かご用ですか……？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data1/ボイス/v_x136004.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「ええ、それがですね……まあ、君なら男でもいいや。それくらい綺麗だしね、うちの店の子も喜ぶかもだし」
[p]
[voice storage="data1/ボイス/v_x136005.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「うちの店、ちょっと主力の子がひとり抜けちゃって困っててね。出来れば穴を埋められる逸材が欲しくてね」
[p]
[voice storage="data1/ボイス/v_x136006.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「で、僕の地元がここなんですけど、最近評判の美人が二人居るっていうじゃない。これは、と思って引き抜きに来たんです」
[p]
[voice storage="data14/ボイス/v_yuu1599.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「はあ……でも、僕はやっぱり男ですし……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[voice storage="data1/ボイス/v_x136007.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「いや、その物腰と容姿なら大丈夫。僕が太鼓判押しますよ。条件も悪くないと思うんで……こんな感じです」広橋さんが見せてくれた紙には、週五日勤務、一日最大８時間で、平均月収は……大学の学食より５万円も高い。移動の時間はかかるけど、仕事の内容もそんなに大変じゃない……これなら、湊のお父さんに仕送りすることすら可能になりそうだ。
[p]
[voice storage="data1/ボイス/v_x136008.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「うちの店は待遇もいいと思うし、ちゃんとしたルールを設定してやってますんでね。いかがわしいことは全然ないですよ」……湊に相談しないと決められないけど、条件はとてもいい。けれど……。
[p]
[voice storage="data14/ボイス/v_yuu1600.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あの……今の僕の仕事は、商工会から斡旋してもらったものなんです。ですから、確認させてください」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[voice storage="data1/ボイス/v_x136009.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「うん、いろいろあると思うんでね、それは無理にとは言いません。でも君ならきっと、うちでも人気出ると思うんだよね」
[p]
[voice storage="data1/ボイス/v_x136010.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「それが実は男の子って、結構痛快じゃない。さっきから追いかけ回されてるし、アイドルだよもう。なかなかない才能だよ」口が上手というか、少しお調子ものな感じもするけど……思ったことを率直に言ってる感じがして、信用してもいいと思える。
[p]
[voice storage="data1/ボイス/v_x136011.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「じゃあ、考えておいてください。いい返事を期待してます」広橋さんは僕に仕事内容を紹介する紙をくれて、商店街の人並みに紛れて歩いていく。僕は鞄に書類を大事にしまって、湊に相談することにした。
[p]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg21a.png"]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_01.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
それから湊と合流して家に帰ってきたあと、僕はメイド喫茶にスカウトされた件について相談した。
[p]
[msgshow]
[voice storage="data14/ボイス/v_yuu1601.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そういうことなんだけど……僕は、悪い話じゃないと思う。お店のことを調べてみたけど、個人資本のわりにしっかりしてるみたいだし」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
湊は紙にしっかりと目を通してから、顔を上げて僕を見やった。
[p]
[voice storage="data1/ボイス/v_min6847.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……私がやりたいって言っても、駄目かな？　この仕事」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_02.png"]
[voice storage="data14/ボイス/v_yuu1602.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ……多分、大丈夫だと思う。たぶん広橋さんは、僕と湊をスカウトに来たんだと思うから」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6848.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうなの？　ど、どうしてだろ……ゆうちょが町で評判になってるから？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_07.png"]
[voice storage="data14/ボイス/v_yuu1603.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「湊も十分すぎるほど評判になってるよ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
広橋さんに僕らの評判が届いたのは偶然だけど……縁がなければ、そんなことにはならないとも思う。
[p]
[voice storage="data14/ボイス/v_yuu1604.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「じゃあ僕と湊、二人で出来るかどうか聞いてみよう……そのまえに、商工会の会長さんに話を通しておかないとね」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_min6849.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そうだね、二週間でやめちゃうなんて早すぎるしね……わかった、私が電話する」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_03.png"]
湊は携帯電話で商工会の会長からもらっていた名刺の電話番号を打ち込み、電話をかけた。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_min6850.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……もしもし、柳ヶ瀬です。あっ、はい、ちょっと折り入ってお話したいことがあって……」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_01"]
湊はスカウトを受けたことを説明し、仕事を変わるかもしれないけれど大丈夫かと尋ねる。すると……。
[p]
[voice storage="data1/ボイス/v_min6851.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ……そ、そうですか。ありがとうございます」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_01"]
[voice storage="data1/ボイス/v_min6852.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え……？　そんなお話もあったんですね。いえいえ、とんでもないです」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_0_07"]
[voice storage="data1/ボイス/v_min6853.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いろいろありがとうございます。はい、父にも伝えておきます。失礼します」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_2_1_04"]
湊は電話を切ると、安心したように胸を撫で下ろす……そうしてから、にっこりと笑った。
[p]
[voice storage="data1/ボイス/v_min6854.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「紹介しておいてなんだけど、会長さんは私に工場勤務はもったいないって思ってたんだって」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_0_00.png"]
[voice storage="data1/ボイス/v_min6855.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「彦根城や観光案内の仕事を斡旋してくれるとか、そんな話もあったみたい。でも、もっといいのが見つかったなら良かったって」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_2_04.png"]
[voice storage="data14/ボイス/v_yuu1605.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「よかった……じゃあ、次は僕の番だね。少し待ってて」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se640.ogg" channel="1"]
僕は広橋さんからもらった紙に書いてあった番号に電話をかける。何度かコールすると……。
[p]
[playse storage="data5/効果音/se642.ogg" channel="1"]
[voice storage="data1/ボイス/v_x136012.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「はい、広橋です」
[p]
[voice storage="data14/ボイス/v_yuu1606.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ……も、もしもし。先ほどお会いした大蔵です」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_x136013.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「あ、さっきの子ね。電話だと声の印象変わるねー、ちょっと男の子っぽいね。あ、男の子なんだった」
[p]
[voice storage="data14/ボイス/v_yuu1607.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あはは……男っぽいって言われるのは、僕としては嬉しいことです」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[voice storage="data1/ボイス/v_x136014.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「そうなんだ、じゃあうちで働くには結構覚悟が必要だねえ。あんまり無理強いできないか」
[p]
[voice storage="data14/ボイス/v_yuu1608.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「い、いえっ……出来れば、ぜひ働かせてください。僕と、もうひとり居るんですけど……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_09"]
[voice storage="data1/ボイス/v_x136015.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「……君の目から見て、その子は可愛い？　メイド店員として人気は出そう？」
[p]
[voice storage="data14/ボイス/v_yuu1609.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい、とても可愛いです……というか、僕の恋人です」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_x136016.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「おお……それはそれは。やー、前代未聞だね。実は男の子のメイドさんと、恋人のメイドさんが同時に勤務なんて」
[p]
[voice storage="data14/ボイス/v_yuu1610.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、あの……ということは……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data1/ボイス/v_x136017.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「二人いても全然いいですよ、助かります。初めから、評判の美人ふたりをスカウトに来たからね」
[p]
[voice storage="data1/ボイス/v_x136018.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「……あれ？　もしかして君の恋人って、柳ヶ瀬さんって言う子だったりする？」
[p]
[voice storage="data14/ボイス/v_yuu1611.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい、柳ヶ瀬湊と言います。僕は、大蔵遊星です」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_x136019.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「はぁー、やっぱりだ。そういうこともあるんだねえ……柳ヶ瀬運輸の娘さんて言えば、綺麗だって有名だもんね。うちに来てくれて嬉しいですよ」湊はこっちではそんなに有名なんだ……彼女が自覚がないだけで。僕はそんな子に好きになってもらえていいんだろうかとさえ思えてくる。
[p]
[voice storage="data1/ボイス/v_x136020.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「大蔵くんはあれだ、コードネームっていうか、メイドさんとしての名前を考えておいてね。女性として勤務してもらうから」
[p]
[voice storage="data14/ボイス/v_yuu1612.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ……それなら、もう決めてあります」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_x136021.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「そうなの？　用意がいいね。それじゃ、早速明日から来てください。僕は昼前には店に戻ってますんで」
[p]
[voice storage="data14/ボイス/v_yuu1613.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい、よろしくお願いします！」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_08"]
[voice storage="data1/ボイス/v_x136022.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「あー、忘れてた。うちの制服があるんだけど、仕立てるのに結構時間がかかるんですよ」
[p]
[voice storage="data1/ボイス/v_x136023.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「うちのメイドから借りてもいいんだけどね。ふたりから制服を変えようかと思ってるんで……そのデザインも決まってなかった。あー、どうしたもんだろ」結構行き当たりばったりだな……というか、僕と湊が即日スカウト出来るとは思ってなかったんだろう。
[p]
[voice storage="data14/ボイス/v_yuu1614.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、そうだ……僕の方はメイド服を持っているので、それで働けませんか？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_x136024.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「えっ、そうなの？　あれ、じゃあ経験者っていうこと……？　道理でオーラが出てるわけだ」お嬢様に仕えるメイドをしていた……という意味では、メイド喫茶よりも本格的かもしれない。
[p]
[voice storage="data1/ボイス/v_x136025.ogg"]
[cm]
[font color="#99ccff"]広橋[/font][r]「分かりました、通勤のときに持ってきてもらえると助かります。絶対じゃないんで、できたらでいいからね」
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[voice storage="data1/ボイス/v_min6856.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「……ど、どうだった？　今の話を聞いてて、何となく分かったけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_01.png"]
[voice storage="data14/ボイス/v_yuu1615.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん、大丈夫だった。メイド服も持参のでいいって。着慣れてるからちょっと助かる」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_07"]
[voice storage="data1/ボイス/v_min6857.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ああこれね。ルナもこんな場面を見越して渡してくれたんだろうけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_2_1_04.png"]
[voice storage="data14/ボイス/v_yuu1616.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「絶対予想もしてないと思う」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_min6858.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だよね。これきっとルナなりに私たちの同棲生活を気遣ってくれた結果だよね。ありがとうルナ。私のメイド服姿、けっこうゆうちょに好評で週に一度は使ってます」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_2_0_04.png"]
[layopt layer=1 page=fore visible=false]
[voice storage="data14/ボイス/v_yuu1617.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「不純な目的で使用してごめんなさいルナ様。違うんです、僕から希望したことは一度もないんです」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_13"]
[voice storage="data14/ボイス/v_yuu1618.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「湊が手近にあったという理由だけでこの服を着たりするから、あくまで普段着の一着として使用しただけなんです。申し訳ありません、お優しいルナ様」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[voice storage="data1/ボイス/v_min6859.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「相変わらずルナへの忠義すごいなこの子。てか見てほら、また着ちゃった。似合う？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data14/ボイス/v_yuu1619.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「うん」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[playse storage="data5/効果音/se137.ogg" channel="1"]
[voice storage="data1/ボイス/v_min6860.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私のメイド服姿の感想が二文字！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[voice storage="data1/ボイス/v_min6861.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあなんだよ、私の感想が二文字なら、ゆうちょが着たらどんだけのもんだっつんだよ。おまえちょっとこれ着てこい」
[p]
[voice storage="data14/ボイス/v_yuu1620.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え……どうして僕は似合うよって誉めたのにからまれてるの」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_16"]
[voice storage="data1/ボイス/v_min6862.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、久しぶりに朝日に会いたいと思っただけなんだけどねー」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_03.png"]
[voice storage="data14/ボイス/v_yuu1621.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いま目の前に朝日いるよ。今すぐ会いなよ。こんにちわー、朝日でーす。好きな朝日は初日の出でーす」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_02"]
[voice storage="data1/ボイス/v_min6863.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「キミゆうちょだよ。まず髪型違うし。それと朝日はもっと素直だから、そんなルナみたいな喋り方しない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[voice storage="data14/ボイス/v_yuu1622.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「やめてよ。ルナ様はもっと喋り方丁寧だよ。ルナ様を馬鹿にしたら僕怒るから」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_10"]
[voice storage="data1/ボイス/v_min6864.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私が怒るわ。キミ彼女の前でなに他の女に様付けしてんの。どうしてもルナに様付けしたかったら、今すぐ朝日になって出直してきやがれコンチクショウ」
[p]
[voice storage="data14/ボイス/v_yuu1623.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いいよ、ルナ様の為なら全然普通に着替える。だって僕、ルナ様を呼び捨てになんてできないし」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_09"]
[layopt layer=1 page=fore visible=false]
そして僕は湊の計略に乗せられ、まんまと着替えさせられた。ウィッグ付きで。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg21c.png"]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_02.png"]
[voice storage="data1/ボイス/v_min6865.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「かわいい」
[p]
[voice storage="data11/ボイス/v_asa4547.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そう？　久しぶりだからちょっと違和感」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_min6866.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いや私よりかわいいなコンチクショウ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
僕は八つ当たりされていた。
[p]
[voice storage="data1/ボイス/v_min6867.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なにもー、なんでそんなかわいいの？　うっはー。これ女の私でも、階段昇ってるの見かけたら慌てて真下へ走るかもだぜ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]
[voice storage="data11/ボイス/v_asa4548.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「犯罪だからね？」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_min6868.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ねえねえ朝日、ちょっと来て。朝日のこと撫でたい」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[voice storage="data11/ボイス/v_asa4549.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「僕、遊星なんだけど」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se648.ogg" channel="1"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「…………」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_02"]
[voice storage="data1/ボイス/v_min6869.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、もしもしルナ？　君のとこのメイドどうなってんの、私に口答えするんだよ。ちょっと先輩メイドの教育が行き届いてないんじゃないの。八千代出せ八千代」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_05"]
[stopse channel="1"]
[voice storage="data14/ボイス/v_yuu1624.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「やめてよ！」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
というよりルナ様なら僕も話したいから変わってよ！
[p]
[voice storage="data1/ボイス/v_min6870.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あ、山吹先生お久しぶりです。はい湊です。いやあ先生もお元気そうで何より……え？　教育が行き届いてない？　さあ何のことだかさっぱり」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_03"]
そして本当に八千代さんが電話口に出てきて、叱られた湊は涙目にさせられていた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[voice storage="data11/ボイス/v_asa4550.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「はい、元気です。寒い時期ですから、ルナ様もお身体にはお気をつけて……はい、はい。ありがとうございます、お優しいルナ様。私は東京に住んでいた頃と全く変わっていません」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg21c.png"]
[faceimg file="朝日/ASA_F_5_0_00"]
そのあと電話を代わってもらった僕は、ルナ様と久しぶりのお話をさせてもらった。
[p]
[voice storage="data1/ボイス/v_min6871.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんだよ完全に朝日モードだよ。フンだ、私よりルナにばっかり優しいよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[voice storage="data11/ボイス/v_asa4551.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、湊とですか？　はい、とても仲良くやってます。毎日が楽しいです。いつも笑ってばかりです」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data11/ボイス/v_asa4552.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます。ルナ様にそう言っていただければ、私も幸せに暮らしていられます。またいつかお会いできる日まで、どうか健やかなままで。おやすみなさいませ、ルナ様」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
ルナ様は僕と湊のことを心配して、温かい言葉を掛けてくれた。本当に優しいひとだ。
[p]
[voice storage="data11/ボイス/v_asa4553.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あのね湊、ルナ様が僕と湊が楽しく過ごしているか心配してくれて――」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_min6872.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ううっ、うっ、ううう～……ルナ、ルナああああっ……なんて優しい子だよぅ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]
わあ。感動屋の湊は涙をぽろぽろこぼしていた。というかそれ、本物の涙？
[p]
[voice storage="data1/ボイス/v_min6873.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「それとゆうちょオブ朝日の言葉にも感動したっ……！　私もうゆうちょ大好き！　そして朝日も大好き！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_15.png"]
[voice storage="data11/ボイス/v_asa4554.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん、ありがとう。僕も湊のこと好きだよ」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_min6874.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うわあああー、さっきは生意気なこと言ってごめんなさい！　今すぐゆうちょオブ朝日を喜ばせてあげたい！　わ、私、今すぐ二人とも抱くー！」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_16.png"]
[voice storage="data11/ボイス/v_asa4555.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わあ」
[p]
[fx kind="effect" file="effect/effect01" motion="縦揺れ" shake="1" shake="1"]
[layopt layer=1 page=fore visible=false]
[faceimg file="朝日/ASA_F_5_0_15"]
[playse storage="data5/効果音/se018.ogg" channel="1"]
僕と朝日は押し倒された。空気的に断りにくいけど、ここのとこ毎日なのは体力的に大丈夫かな。
[p]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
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
[jump storage="scenario/本編/Y11_08A.ks" target="*MAIN"]
