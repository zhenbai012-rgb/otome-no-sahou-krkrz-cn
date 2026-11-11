; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"オン・ザ・ステージ\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/H12_02B.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg30f.png"]
……ショーの３日前の夜。もう少しで仕上げられるというところで、僕は１２月に入ってからの三度目の徹夜をした。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07a.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
[voice storage="data11/ボイス/v_asa1998.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[layopt layer=7 page=fore visible=false]
言葉が出てこない。形になった服は、僕の目の前に置いてあるけれど……まだ、『完成』じゃないからだ。
[p]
[stopbgm]
瑞穂の指示書は毎日ではなかったけれど、あれから３度届いて、そのたびに僕の作業を進めてくれた。……最後に書いてあったこと。『少し胸周りに余裕があるので、詰め物をしてください』という文章。どうして胸周りを広くしたか……瑞穂なら、僕が誰の寸法を参考にしたか気づいてるはずだ。衣装の型紙も、僕が不在のときに瑞穂が見られるようにしておいたから。顔を合わせて作業をすることはできなかった……けれど、紛れもなく二人で作った衣装。その衣装に必要な最後のピースを揃えるために、今日のリハーサルの前に……瑞穂に、お願いをしなきゃいけない。
[p]
[voice storage="data11/ボイス/v_asa1999.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……よし」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
僕は衣装ケースに作った衣装をしまい込み、外に出る支度を始める……顔を見たらクマがひどいことになってそうだから、隠しておかないと。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg31a.png"]
朝食の準備を済ませて、遅れてダイニングルームに顔を出すと、何か様子がおかしかった。他の皆が揃っているのに、瑞穂の姿がない……北斗さんも。みんな、何があったのか口に出しかねている。
[p]
[voice storage="data1/ボイス/v_yat0256.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……瑞穂お嬢様は、つい先ほど京都に戻られることになりました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_06.png"]
[voice storage="data11/ボイス/v_asa2000.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……そんな……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playbgm storage="data1/音楽/bgm31.ogg"]
事態が理解できない……昨日までは、食事の席で姿を見ることは出来たし、実家に戻るなんて話もしていなかったはずだ。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_lun1124.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今日までここに居るためにも、瑞穂と北斗はかなりの無理をしていた。父親に一度実家に戻るように言われても、断り続けていたんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_06.png"]
[position layer=3 page=fore left=$left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
[position layer=4 page=fore left=$right top=0]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_06.png"]
[voice storage="data1/ボイス/v_ufj0638.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……けれど今日、花之宮の使者が家に来てしまいましたの。それで、そのまま……」
[p]
[voice storage="data1/ボイス/v_min1023.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんで……なんでそんなことになるかなあ……朝日、毎日あんなに頑張ってたのに……っ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_06.png"]
[voice storage="data1/ボイス/v_nan0184.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ルナ様の衣装で、ユルシュール様がショーに出る。もう、それしか……」
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[position layer=5 page=fore left=$c_left top=0]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[position layer=6 page=fore left=$c_right top=0]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_06.png"]
[voice storage="data1/ボイス/v_sbj0128.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「いえ……朝日、衣装自体は完成してるんでしょう？　あなたが着て、それで判断するわけにはいかないの？」
[p]
[image layer=6 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_01.png"]
僕が衣装を着てショーに出るという可能性は、お兄様に知られた時点で絶たれてしまっている。
[p]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
けれどお兄様は、僕が学院にいること……そして、僕たちのグループがショーに出ること自体には、何の干渉もしてこなかった。理由として考えられるのは、瑞穂に僕の正体が知られた時点で、お兄様の目算は達成されていたということだ。それ以上、僕が何かをするとは思ってない……衣遠兄様の中で、僕は一度夢を諦めた落伍者のままなのだろう。
[p]
[voice storage="data1/ボイス/v_lun1125.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……ひとつ、謝っておきたいことがある。私はフィリアコレクションに出すデザインを、クワルツ賞に回そうと思っていた」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
[voice storage="data1/ボイス/v_lun1126.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェには相談済みだ。それは朝日と瑞穂に、哀れみをかけているわけじゃない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun1127.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私がデザインをすると前置きをして、そのままフィリアコレクションに出品すれば……前回の賞で一次通過を喜んでいた、学院長代理の思惑通りになりはしないかと考えた」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
お兄様はクワルツ賞をステータスにしている……それに手が届く可能性のあるルナ様のデザインに、興味を示していた節もあった。
[p]
[voice storage="data1/ボイス/v_lun1128.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから、あの男が狙うタイミングを外してやろうと思ってな。それに私は……正直言って、瑞穂のデザインが、思った以上に好みだったんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_12.png"]
ちょっと恥ずかしそうにルナ様が言う。だからこそ、彼女が本音を語っていることがよく伝わった。
[p]
[stopbgm]
[voice storage="data1/ボイス/v_lun1129.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……しかし、好みだからぜひ作れ、なんて言えるわけがない。慣れ合う空気は作りたくなかったんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
ルナ様の話を、みんな神妙に聞いてる……そう。ルナ様は、僕が誰のサイズに合わせて衣装を作ったかをわかっている。
[p]
[voice storage="data1/ボイス/v_lun1130.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もう少し待てばいいと思った。ショーに賭けるしか、朝日と瑞穂が和解する機会はないと思った」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_06.png"]
[voice storage="data1/ボイス/v_lun1131.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……北斗が、朝日に瑞穂の指示を届けていることは私も知っていたんだよ。深夜に北斗を見かけて問い詰めたら、教えてくれた」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun1132.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そして、朝日は……それだけ精力的に制作に没頭すれば、多少なりと痩せて自分のサイズが変わってしまうのに。それに構っている様子がまったくなかった」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_06.png"]
制作を始めてから、僕の体重は３キロ以上落ちている……服の腰回りが、かなりゆるくなってしまってる。
[p]
[voice storage="data1/ボイス/v_lun1133.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の優秀なメイドは、そんなことを見落とすわけがない。つまり朝日は、自分がショーに出る可能性を考えてはいなかった……そうだろう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2001.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……はい。おっしゃるとおりです」何もかもルナ様の言うとおりだった。僕はその洞察を、頭を垂れて肯定する。
[p]
[voice storage="data1/ボイス/v_min1024.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なるほど……そういうことだったんだ。でもさ、ぶっつけでお願いして、瑞穂が受けてくれると思ったの？」
[p]
[layopt layer=2 page=fore visible=false]
[position layer=3 page=fore left=$c_left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[position layer=4 page=fore left=$c_right top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_07.png"]
[voice storage="data1/ボイス/v_ufj0639.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私が言うのもなんですけれど、瑞穂は素直になれないだけですわ。だってこの私が、朝日を男性だと知っても嫌いにならなかったんですもの」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_nan0185.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……私も最初は殺意が湧いたけど、長く続かなかった」
[p]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_02.png"]
[voice storage="data1/ボイス/v_sbj0130.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「物騒なことを言うわね……私なんて、両手を上げて賞賛したいところだったのに」
[p]
[image layer=6 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
名波さんは男の僕にはなみなみならぬ感情があったからな……殺意と言われても納得してしまう。
[p]
[voice storage="data1/ボイス/v_yat0257.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さん、初年度のショーは確実に成功させなければならないものです。出場される方々は、何度も予行演習をしているのですよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_03.png"]
[layopt layer=5 page=fore visible=false]
[layopt layer=6 page=fore visible=false]
妥協ができなかったとはいえ、ここまで制作に時間がかかってしまった……それで本番を成功させようなんて、八千代さんが不安に思うのも無理はない。
[p]
[voice storage="data1/ボイス/v_lun1134.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……とにかく、私たちのグループは今日のリハーサルには出られない。全員が当日に賭けるしかない」
[p]
[layopt layer=1 page=fore visible=false]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[position layer=3 page=fore left=$left top=0]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
[position layer=4 page=fore left=$right top=0]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_06.png"]
[voice storage="data1/ボイス/v_lun1135.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は瑞穂を連れ戻せるように働きかける。さっきはあっという間の出来事だったが、今になってだんだん怒りが湧いてきた……このままでおくものか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[voice storage="data1/ボイス/v_min1025.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うちの実家のほうにもお願いしてみる。京都なら近いし……瑞穂の実家、有名だからその気になったらすぐに乗り込めちゃうよ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_05.png"]
[voice storage="data1/ボイス/v_nan0186.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「かしこまりました、お嬢様。実家の同僚に連絡しておきます」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_01.png"]
[voice storage="data1/ボイス/v_ufj0640.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「リハーサルは全員で見学しておきましょう。段取りを頭に入れておかないと」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_sbj0131.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ウィ。瑞穂お嬢様の動きがあったら、すぐに対応出来るよう準備しておきましょう」
[p]
[image layer=6 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
僕と瑞穂が作った衣装は、必ずお披露目してみせる。一時は地に足がつかないほど動揺した僕の心に、もう一度熱が戻ってきた。
[p]
[stopbgm]
[voice storage="data11/ボイス/v_asa2002.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「皆さん……ありがとうございます。私も、最後まであきらめません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
[voice storage="data1/ボイス/v_yat0258.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「最後までハラハラさせられますね……ですが、私も覚悟を決めました。このまま見守ることにします」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data1/ボイス/v_lun1136.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ……済まないな、心配をかけて。ショーに出られなかったら、成績にゲタを履かせる準備をしておいてくれ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_min1026.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あぁ～、そんなことしたらあの学院長代理が何て言い出すか……ゆうちょ、じゃなくて朝日と瑞穂。信じてるかんね！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_03.png"]
[voice storage="data1/ボイス/v_ufj0641.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「正直なところ、神に祈りたくなってきますわね……」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_06.png"]
[voice storage="data1/ボイス/v_lun1137.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、あとで完成した衣装を見せてもらうぞ。ちゃっかりしてる君なら、そつなくやっていると思うが」ルナ様の言うとおり、みんな期待の目を向けてくれている。僕は身が引き締まる思いで、尊敬する主人に向けて頷いた。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_00.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg12f.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
今日はショーのリハーサルのために、通常の授業は行われない。一日中、生徒たちが持ち時間の中でウォーキングなどの確認をしている。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg17a.png"]
僕らはユルシュール様を仮のモデルとして、段取りを確認した。……本番で瑞穂に着てもらうなんて、本当に夢物語のような話だけど。僕と瑞穂が目指した夢は、まだ終わってはいない。ウォーキングをしてポーズを決めて、ユルシュール様が戻っていく……それを見届けながら、僕はいつしか、拳を胸元でぐっと握りしめていた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg18b.png"]
リハーサルを終えて帰る前に、僕たちはサロンに集まった。ここでなら、他の人たちに見られることなく、衣装を見せられる。僕はケースから、完成させた衣装を取り出す。そして、みんなの前に広げて見せた。
[p]
[voice storage="data1/ボイス/v_lun1138.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……ボディを持ってこい。瑞穂のものを。見るからにサイズが小さい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_07.png"]
[voice storage="data1/ボイス/v_min1027.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はー……そ、その前に。このクオリティは……朝日、これひとりで縫ったの？」
[p]
[voice storage="data1/ボイス/v_nan0187.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……魂がこもってるとはこのこと。小倉さんの執念はすさまじい」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_07.png"]
[voice storage="data1/ボイス/v_sbj0132.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「七愛に褒められるようだと、執念という意味では日本一かもしれないわね」
[p]
[image layer=6 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj0642.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「はー……あ、あら？　これ、腰のところが私のサイズと変わらないじゃないですの」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
[voice storage="data1/ボイス/v_lun1139.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「原因が原因とはいえ、瑞穂は激痩せしてたからな。普通に食事出来るようになったとはいえ、完全に戻ってはいなかった」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_06.png"]
瑞穂の姿を見られる数少ない機会に、僕は彼女の体型の変化を見ていた……それで作業が遅くなったっていうこともある。
[p]
[voice storage="data1/ボイス/v_ufj0643.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……そこまでして瑞穂に着て欲しいのなら、どうして言わないんですの。じれったいにも程がありますわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa2003.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……申し訳ありません。何も相談しないで進めてしまって」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_sbj0133.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「そうまで突き動かされる、盲目になれる動機があるっていうのは、素敵なことよ。大切にしたほうがいいわ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_min1028.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「サーシャさんはほんとに朝日に甘いよね。やっぱり似たもの同士だと思ってるとか？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_2_00.png"]
[voice storage="data1/ボイス/v_sbj0134.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「朝日のことは、元から気に入っているけれど……辛い恋愛をしているとなるとね。そういう子は、応援したくなるのよ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
辛い……といえばそうなんだろうか。もう２ヶ月近くも、瑞穂と会話らしい会話をしてない。……時々夢に見るのは、春から秋にかけての、彼女との思い出。些細な出来事さえ、今はかけがえのない記憶だ。
[p]
[voice storage="data1/ボイス/v_lun1140.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「雑談はそこまでにして……意見は一致してるようだな。私たちのグループは、この衣装を出品する」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun1141.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……瑞穂と北斗に連絡を取ろうとしているが、未だ不通だ。湊のほうは？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
[voice storage="data1/ボイス/v_nan0188.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「ひとり、花之宮のほうに向かわせましたが……二人は既に実家に戻っていて、そこからの動きはつかめません」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_01.png"]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_06.png"]
[voice storage="data1/ボイス/v_min1029.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うぅ……それって、自分から出てきてくれないと誘拐とかになっちゃわない？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_03.png"]
[voice storage="data1/ボイス/v_ufj0644.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「瑞穂も北斗も、朝日の考えは分かっているはず……それで戻らなかったら女がすたりますわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_lun1142.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、瑞穂ならやってくれる……そう思わないと、今日は眠れそうにないな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_09.png"]
……何とか瑞穂か、北斗さんに連絡を取らないと。電話が通じるかどうか、やってみるしかない。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_00.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg30h.png"]
夕方から何度も二人に連絡しようとしたけれど、電話の電源は一度も入らなかった。時間は刻一刻と流れていく……ショーの開演まで、既に１０時間を切っている。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
[playse storage="data5/効果音/se649a.ogg" channel="1" loop="true"]
意識を失いかけたとき、机の上に置いていた電話が振動した。僕は即座に手に取り、発信者を確認する。
[p]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa2004.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、朝日です……北斗さんっ！？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_hok0247.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「朝日……良かった、起きていてくれた。済まない、連絡が遅れてしまった」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
[voice storage="data1/ボイス/v_hok0248.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「実家に戻ってから、瑞穂様と父上が話される機会まで時間が空いてしまってね……」
[p]
[voice storage="data11/ボイス/v_asa2005.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……瑞穂は、どうしているんですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok0249.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……結論から言うと、瑞穂様は……いや、それは本人の口から聞いてほしい」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data1/ボイス/v_hok0250.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「これから東京に戻るけれど、私たちの動きは感知されている……追っ手を振りきるのは至難の業だ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[voice storage="data1/ボイス/v_hok0251.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「ショーの衣装はどちらに決まった？　それ次第で、私たちは……」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa2006.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「っ……私たちの、瑞穂の衣装に決まりました……っ！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2007.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「けれどあの衣装は、瑞穂が居ないと完成しない……お願いします、北斗さん。瑞穂を……っ！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok0252.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「そうか……良かった。やはり朝日は成し遂げていた……私は君のことを誇りに思う」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data1/ボイス/v_hok0253.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……まずい、もう気づかれたようだ。また後で連絡する！」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_05.png"]
[playse storage="data5/効果音/se642.ogg" channel="1"]
北斗さんの電話が切れる。瑞穂は……何があったのか分からないけれど、もう実家を離れてる……。京都から東京に……新幹線でも２時間以上かかる。そして今の電話の様子だと、まっすぐ向かえるかどうかもわからない。
[p]
[stopse channel="1"]
……絶対に、時間までに戻ってきてくれる。携帯を閉じたあと、僕は西の方角に向けて祈るしかなかった。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg12f.png"]
[playse storage="data5/効果音/se_喧騒01.ogg" channel="1" loop="true"]
――翌日。フィリア女学院の第一回学生コレクションには、僕達が想像していたよりも多くの観衆が訪れていた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg17f.png"]
開演を待つホールには、すでに満員の観客が入っている……テレビ局の取材も多く、カメラがいくつかステージに向けてセットされていた。
[p]
[voice storage="data1/ボイス/v_lun1143.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私たちの出番まで、あと２時間……控え室には１時間前には入っておかなければならないから、実質１時間だ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min1030.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あぁ～……無事に近くまで来てるといいけど……」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_03.png"]
[voice storage="data1/ボイス/v_nan0189.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……当家のメイドも、杉村さんたちの逃亡に手を貸した。ちょっと揉めたけど、大丈夫」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data1/ボイス/v_sbj0135.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「まさか追手なんてものが、この日本で出てくるとはね……北斗なら大丈夫だと思うけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj0645.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「瑞穂も運動神経は良かったですし、そう簡単に捕まるとは思えませんわ。一度親元に戻ってあげただけでも、義理を果たしていると思いますわよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_00.png"]
[voice storage="data1/ボイス/v_lun1144.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あまり大きな声で言うな、保護者も見に来てるんだ……いよいよ始まるぞ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
[stopse channel="1"]
開演の時間が来て、ホールが静かになる。そして……お兄様とジャンの二人が、挨拶のために壇上に上がった。
[p]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_00.png"]
[voice storage="data1/ボイス/v_aeo0103.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ご来場の皆様、まことにありがとうございます。これから、学院生の作った服をご覧いただきますが……」
[p]
[playbgm storage="data1/音楽/bgm05.ogg" vol="50" time="1000"]
[voice storage="data1/ボイス/v_aeo0104.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「彼女たちはまだ学び始めて一年目。二年、三年と醸成されていく過程の、始まりをご覧になっていると考えていただきたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data1/ボイス/v_aeo0105.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「未完成、未成熟、無思慮。しかしそれこそが、彼女たちという原石が持つ輝きです。最後までお楽しみください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[playse storage="data5/効果音/se_拍手_ホール01.ogg" channel="1"]
……一年目だから未完成。それでも大目に見てやってほしいという、お兄様らしさを感じさせる言葉。けれど……お兄様の言う『原石の輝き』が、観客を魅了することも出来るはずだ。
[p]
[voice storage="data1/ボイス/v_sta0101.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「衣遠が言い忘れてたから俺から言うけど、このショーの結果次第で来年のクラスを編成するから」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_04.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_sta0102.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「心配しなくても、審査員は全部で１０人居る。色んなジャンルのスペシャリストだから、偏ったことにはならないよ」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_00.png"]
[voice storage="data1/ボイス/v_sta0103.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「俺も久しぶりに学生のショーなんて見るから楽しみにしてる。んじゃ、始めようか」
[p]
[image layer=5 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_05.png"]
掴みどころのない語り口で言うと、ジャンは手を振って審査員席に移動する。お兄様もそれに続いた。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[stopbgm]
着席して間もなく、会場の音楽が切り替わる。そして、スクリーンにはイメージ映像が流れ始めた。
[p]
[playbgm storage="data1/音楽/bgm54.ogg" vol="100"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg17g.png"]
照明がステージ上を照らしだす。次の瞬間、最初のグループのモデルが裾から出てきて、キャットウォークに歩み出ていく。
[p]
[image layer=11 page=fore storage="data2/画像/effect/フラッシュ.png"]
……僕の目には、オーソドックスに映るカジュアル。けれど笑顔を見せるモデルさんは、それぞれに輝いて見える。
[p]
[layopt layer=11 page=fore visible=false]
いつしか僕たちは、ショーに釘付けになっていた。そう……今目の前で繰り広げられている光景こそが、僕たちがイメージしていた目標の一端なのだから。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
……刻一刻と時間は流れていく。前半のショーは６０分あり、そこで控え室に入れなければ、失格になってしまう……。ひとり、またひとり。ウォーキングをして、ポーズを決めて……カメラのシャッターが会場に瞬く。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg17g.png"]
そして、第一部の３０組のうち、１５組目……半数が登場して、衣装を披露した。隣を見ると、ルナ様の手が震え始めている……照明を浴びた真っ白な相貌は、血の気が引いて青ざめて見えた。
[p]
[voice storage="data1/ボイス/v_lun1145.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……寒いな。暖房の効きが悪いのか」そんなわけはない……この会場の熱気だ。けれどルナ様の手は、凍えてるみたいに小さく震えている。その手を温める資格が僕にあるのか。ただの従者の僕が……そんなためらいは、数秒も続かなかった。
[p]
[voice storage="data1/ボイス/v_lun1146.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……瑞穂にも、早くそうしてやれると良いな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2008.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……はい」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
彼女の言葉を聞いたときに、心から思った。ルナ様に仕えることができて、僕は本当に幸せだと。それからは流れていく時間を、怖いとは思わなくなった。無心になって、１６組目の衣装を眺め……、
[p]
[stopbgm]
[playse storage="data5/効果音/se649a.ogg" channel="1" loop="true"]
[voice storage="data11/ボイス/v_asa2009.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
電話が振動する。僕は周囲のお客さんに非礼を詫びながら、客席の出入口へと走っていった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[playbgm storage="data1/音楽/bgm33.ogg"]
[playse storage="data5/効果音/se649b.ogg" channel="1"]
ホールから飛び出してすぐ、僕は電話のボタンを押した。続いて、サーシャさんたちも駆け出してくる。
[p]
[voice storage="data11/ボイス/v_asa2010.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「北斗さん、今どこにっ……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_hok0254.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「朝日……ショーの出番まで、まだ時間は……」
[p]
[voice storage="data11/ボイス/v_asa2011.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あります……間に合いますっ！　あと３０分で控え室に入れば……っ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok0255.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「今、品川にいる……瑞穂様も一緒だ。どうすれば一番早く、青山まで……」
[p]
[voice storage="data11/ボイス/v_asa2012.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「サーシャさん……品川までお願いします！　そこで北斗さんと瑞穂様が待っていますから！」
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_07.png"]
[voice storage="data1/ボイス/v_sbj0136.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「乱暴なことを言うわね……２０分で帰って来なきゃいけないなんて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_08.png"]
[voice storage="data1/ボイス/v_sbj0137.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「分かったわ、少しでも時間を稼いでおいて。間に合わせてみせるから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_03.png"]
サーシャさんはそう言いおくと、スカートの裾を摘んで走っていく……こんな時でも走り姿は優雅だ。
[p]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se706a.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun1147.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「品川……なぜ新幹線に乗った時点で連絡しない。詰めの甘いやつらだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_03.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj0646.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですが、これで間に合うことは決まったようなものですわね。朝日、準備をしますわよ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_1_04.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_min1031.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「よっしゃー！　一発景気よくぶちかますよ！　えい、えい、おー！　しゃーこらー！」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data1/ボイス/v_nan0190.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「湊お嬢様……かっこいい」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_17.png"]
[voice storage="data1/ボイス/v_lun1148.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「バカだ、バカが二名ほどいる。だが、今ばかりはそれもいいか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun1149.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかしすまないが、朝日……君はここでお役御免だ。男性の君を、控え室には入れられない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_08.png"]
……最後の最後に、僕は自分で作った衣装の着付けも……瑞穂が無事にステージに上がれるかどうかも。全て、観客席で見届けなければいけない。
[p]
[voice storage="data1/ボイス/v_min1032.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「大丈夫だよ、ゆうちょ」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data1/ボイス/v_ufj0647.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「泥船に乗ったつもりで、任せておいてくださいませ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
あなたの船なら、泥舟でも沈んだりはしない。僕はそう口には出さずに、力強く頷きを返した。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg17g.png"]
第二部の開演を待つホール。もう、控え室には入れなくなる時間……それでも僕には、様子を確かめる手段がない。控え室に入ったみんなの携帯電話の電源は切られている。ショーの前に集中力を高めているときは、ささいな雑音も邪魔になってしまうから。僕もさっきと同じように、電源を入れておくことは出来ない……ボタンを押して、真っ暗になった携帯をしまう。
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
そうして顔を上げたとき、審査員席でジャンと話していたお兄様が、狙いすましたようにこちらを視線で射抜いてきた。……その微笑の意味はわかる。勝ちと負けという言葉が僕とお兄様の間にあるのか分からないけれど……彼は、『勝った』と思っている。今までの僕なら力なく目をそらすことしか出来なかった……でも、今日はそうする気にならなかった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_08.png"]
――僕は笑っていた。畏怖の対象でしかなかったお兄様に向けて、笑顔を見せていた。長い距離を、僕はお兄様と視線を合わせ続ける。どうしてそうする気になったのか……それは。
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
もう、僕はひとりじゃない。この学院で出会った人たち……あんな素晴らしいひとたちと一緒にいて、何を卑屈になり、怖がることがあるっていうんだろう。
[p]
[cm]
[layopt layer=1 page=fore visible=false]
[stopbgm]
その時、バックヤードでざわめきが起こる……何が起きたのか。あのお兄様が目を見開いて驚き、ジャンが子供のように目を輝かせている。間に合ったんだ……全速で迎えに行ってくれたサーシャさんに感謝する。ありがとう、と音もなく口が動いた。そして今。ルナ様が、ユルシュール様が、湊が、名波さんが。僕らの衣装を、彼女に着付けて……。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[playse storage="data5/効果音/se_スポットライト01.ogg" channel="1"]
開演を告げる照明。白く染まりゆく視界の中……まるで、幻みたいに。
[p]
[cm]
[position layer=11 page=fore left=1280 top=0]
[image layer=11 page=fore storage="data2/画像/ev/miz11a.png"]
[playbgm storage="data1/音楽/bgm54.ogg" vol="75"]
[stopse channel="1"]
[layopt layer=11 page=fore visible=false]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[position layer=12 page=fore left=0 top=0]
[image layer=12 page=fore storage="data2/画像/ev/miz11a.png"]
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[playse storage="data5/効果音/se_琴_自作midi.ogg" channel="1"]
[layopt layer=12 page=fore visible=false]
[position layer=11 page=fore left=$centerx top=$centery]
[image layer=11 page=fore storage="data2/画像/ev/miz11a.png"]
舞台の袖から、姿を現したのは……僕が縫い上げた衣装を身に纏い、薄くきらめくような化粧をした瑞穂だった。
[p]
[stopse channel="1"]
[cm]
[stopbgm]
誰もが言葉をなくす……お兄様が席に着くことさえ忘れている。ジャンもまた、瑞穂の姿を目で追うことしかしていない。その静々とした品のある足取り……少し憂いを帯びた表情に、僕は見覚えがあった。
[p]
[cm]
[position layer=12 page=fore left=0 top=720]
[image layer=12 page=fore storage="data2/画像/ev/miz11a.png"]
……そう。日本舞踊の呼吸だ……瑞穂の全ての動作の呼吸、視線の送りかた。それは、一朝一夕で身についたものじゃない。
[p]
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
家元になるために修行を積んだ彼女は、舞踊を身体で覚えている……和を体現する所作が、あの衣装をもっとも映えさせると理解してる。
[p]
[cm]
[position layer=11 page=fore left=$centerx top=$centery]
[image layer=11 page=fore storage="data2/画像/ev/miz11a.png"]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_y110005.ogg"]
[font color="#99ccff"]中年女性＠女性客[/font][r]「……きれい……」
[p]
[voice storage="data1/ボイス/v_x030003.ogg"]
[cm]
[font color="#99ccff"]青年男性＠男性客Ａ[/font][r]「あの子、女優さんか何か……？　ちょっと今までと、レベルが……」
[p]
[voice storage="data1/ボイス/v_x020001.ogg"]
[cm]
[font color="#99ccff"]中年男性＠男性客Ｂ[/font][r]「あの子だよ、きものコンテストで賞を取った……でも、こんなに美人だったか……？」見とれていた人たちが、口々に賞賛の言葉を口にする。それを自分のことのように嬉しく思いながら、僕は瑞穂の一挙手一投足を見つめる。成績が上位だった僕らのグループは、ショーでも単独で、多めに時間を割り当てられていた。瑞穂はゆっくりとキャットウォークを歩いて、その先端に近いところに立つ。
[p]
[image layer=11 page=fore storage="data2/画像/ev/miz11b.png"]
[image layer=13 page=fore storage="data2/画像/effect/カメラフラッシュ連射.png"]
[cm]
……そして、微笑んだ瞬間。会場のカメラがいくつも、目がくらむばかりに瞬く。それでも瑞穂は笑顔を絶やさない……会場の三方に向いて笑顔を向ける。魅了されたみたいに、みんなその姿に釘付けになっている。
[p]
[stopse channel="1"]
[cm]
[layopt layer=13 page=fore visible=false]
やっぱり……そうだ。彼女は、僕のことをアイドルにしたいと言ってくれたけれど……。彼女は既に、芸事で脚光を浴びるための素養を備えていて……僕もまた、彼女の魅力に惹きつけられたひとりだ。
[p]
[voice storage="data1/ボイス/v_miz0695.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「…………」瑞穂がもう一度正面を向いたとき。暗い会場の中で、彼女の目が僕の姿を探し当ててくれた。彼女が笑ってくれている……僕も笑っている。心の中にあったわだかまりが消えて、優しさで満ちていく。……僕は彼女のことをどう思っているのか。親友で……大切で。それだけじゃ、もうずっと前から足りなくなっていた。僕は、瑞穂のことが好きだ。ひとりの男として、彼女のことを愛している。遠い距離をはさんで、見つめ合う時間……その数秒が、限りなく永遠に近づく。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg17g.png"]
[layopt layer=11 page=fore visible=false]
けれど……時間はやっぱり流れていて。瑞穂は背中を向けて、静々とキャットウォークを戻っていく。最後に肩越しに会場を省みる……浮世絵にもよくある、見返り美人図のような立ち姿。その瞬間、どこからか拍手が起こって一気に会場を包み込んだ。
[p]
[playse storage="data5/効果音/se_ショー_大拍手01.ogg" channel="1" vol="100" loop="true" time="1000"]
次の人が出てくることが出来ないくらいの轟音。裾から姿を見せた、次のグループのモデルさんたちに少し申し訳なく思いながら、僕も拍手に加わる。立ち尽くすお兄様の背中を叩いて、ジャンが何ごとかを話しかけてる……そこで兄様は我に返って、首を振ってから席についた。
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_07.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_04.png"]
ルナ様の衣装ではなかったこと……そして、会場の空気を完全に瑞穂が支配したこと。その両方が、お兄様にとって思いもよらない展開だったはずだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
[image layer=2 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_08.png"]
……お兄様が正しくないことをしてたわけじゃない。謝らなきゃいけないのは僕のほうだ……だけど。
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[image layer=2 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_00.png"]
こんなことを、今まで一度も考えたことはなかったけれど。お兄様を見返すことが出来て、すごく嬉しい。
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_08.png"]
[image layer=2 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_08.png"]
りそなにそんなことを話したら、彼女は笑うだろうか。そんなふうに思う僕を、咎めるだろうか……どちらにしても。
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
[image layer=2 page=fore storage="data3/立ち絵/スタンレー/sta_s_1_0_05.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
久しぶりに、時間が流れていくことが幸福だと思える。次のグループが出てきて拍手が落ち着いても、僕の胸はずっと高鳴り続けていた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[stopbgm]
[stopse channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=0 page=back storage="data2/画像/bg/bg17g.png"]
第二部が終わり、いよいよ審査員が評価を出す。出場した時点で成績は決まっているから、あくまでエキジビジョンとして審査が行われる。お兄様、ジャン、八千代さん……そして何人かの、国内の著名デザイナー。芸能事務所の社長さんも出席していて、熱心に議論を交わしていた。ジャンがお兄様をなだめている様子が何度か見られたけれど、結局お兄様が折れたみたいだった……ジャンも飄々としてるようでいて、言う時は言う人だから。
[p]
[voice storage="data1/ボイス/v_y080002.ogg"]
[cm]
[font color="#99ccff"]先生[/font][r]「皆様、大変長らくお待たせいたしました。これより、第一回フィリア女学院、学生コレクションの審査結果を発表いたします」そうして、もう一度舞台の袖から姿を現したのは……観客席の大勢が予想していた通り。
[p]
[voice storage="data1/ボイス/v_y080003.ogg"]
[cm]
[font color="#99ccff"]先生[/font][r]「デザイン・パフォーマンスの両面が評価されて、審査員の皆様の満場一致で決定いたしました。最優秀賞は……」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[playbgm storage="data1/音楽/bgm14.ogg"]
[image layer=11 page=fore storage="data2/画像/ev/miz11c.png"]
[voice storage="data1/ボイス/v_y080004.ogg"]
[font color="#99ccff"]先生[/font][r]「桜小路ルナさんのグループです。デザイナーは、花之宮瑞穂さん」
[p]
[voice storage="data1/ボイス/v_y080005.ogg"]
[cm]
[font color="#99ccff"]先生[/font][r]「今回はデザイナー自身がモデルとして出場しています。皆様、大きな拍手をお願いいたします」
[p]
[playse storage="data5/効果音/se_ショー_大拍手01.ogg" channel="1" vol="100" loop="true" time="1000"]
割れんばかりの拍手の中でも、瑞穂は動じずに応えている……僕が抱いていた、恥ずかしがりで照れ屋のイメージはどこにもない。彼女の家柄を考えれば、子供の頃から注目を浴びていておかしくない……僕が知っているのは、芸事から退いたあとの彼女でしかなかった。……今まで知らなかった一面を知っても、僕は惹かれていく一方だった。自分の中にある熱狂を抑えてじっとしていることが、じれったく感じるほどに。
[p]
[voice storage="data1/ボイス/v_y080006.ogg"]
[cm]
[font color="#99ccff"]先生[/font][r]「花之宮さんはきものコンテストでも受賞されていますが、今回もその延長上にあるデザインのようですね。素晴らしかったです」
[p]
[voice storage="data1/ボイス/v_miz0696.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ありがとうございます。お着物としては珍しい趣向ですが、楽しんでもらえたらと思って作りました」
[p]
[playse storage="data5/効果音/se_拍手歓声01.ogg" channel="2"]
瑞穂が朗らかに挨拶をする……元気そうな声がホールに反響して聞こえて、全身に嬉しさが広がる。
[p]
[voice storage="data1/ボイス/v_y080007.ogg"]
[cm]
[font color="#99ccff"]先生[/font][r]「花之宮さんのグループは、コンペをしてデザインを決められたそうですね」
[p]
[stopse channel="2"]
[voice storage="data1/ボイス/v_miz0697.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい、みんなでデザインを出し合いました。私は桜小路ルナさんのものが良いなと思ったのですが、そのルナさんに推していただいたんです」瑞穂はルナ様のものを推していたから、ルナ様の言葉がなければ服を作ることはなかった……そのことも、あとでルナ様にお礼を言わなければと思う。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz0698.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「アクセサリーの担当は柳ヶ瀬湊さん。ユルシュール・フルール・ジャンメールさんは、着付けの手伝いと髪結いをしてくれました」
[p]
[voice storage="data1/ボイス/v_y080008.ogg"]
[cm]
[font color="#99ccff"]先生[/font][r]「それでは登場していただきましょう、瑞穂さんの衣装を作ったグループ、[ruby text="ライジング・サン"]朝日班[/ruby]の皆さんです」
[p]
[playse storage="data5/効果音/se_拍手歓声01.ogg" channel="1"]
ルナ様、湊、ユルシュール様が順に出てくる……拍手を受けると、ちょっと恥ずかしそうにしていた。三人とも僕の姿をすぐに見つける。湊は小さく手を振り、ルナ様とユルシュール様は満足そうに笑っている。
[p]
[voice storage="data1/ボイス/v_miz0699.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「けれど……本来この服は、私ではない人のためにデザインしたものだったんです」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_y080009.ogg"]
[cm]
[font color="#99ccff"]先生[/font][r]「そうなんですか？　花之宮さんにぴったりに作られていますが……」
[p]
[voice storage="data1/ボイス/v_miz0700.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「その人は、布のカッティングから縫製までを担当してくれました。この服は、ほとんどその人が作ってくれたようなものです」
[p]
[voice storage="data1/ボイス/v_miz0701.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……その人は桜小路ルナさんの付き人ですが、今はゆえあって、ステージには来られていません。客席から見守ってくれています」
[p]
[voice storage="data1/ボイス/v_y080010.ogg"]
[cm]
[font color="#99ccff"]先生[/font][r]「なるほど……その方が、花之宮さんのサイズに合うように服を作ってしまったと。でもその戦略は成功だったと、私は思います」僕だってそう思ってる……僕よりも瑞穂のほうが、あの衣装はよく似合う。
[p]
[voice storage="data1/ボイス/v_y080011.ogg"]
[cm]
[font color="#99ccff"]先生[/font][r]「その、本来モデルをされるはずだった方。そして、服を作られた方のお名前は……？」
[p]
[voice storage="data1/ボイス/v_miz0702.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……彼女の名前は、小倉朝日といいます。私の、かけがえのない友人です」
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/effect/カメラフラッシュ1.png"]
[voice storage="data1/ボイス/v_y080012.ogg"]
[font color="#99ccff"]先生[/font][r]「小倉朝日さん、会場で見てくれてますでしょうか、あなたの作った衣装が最高評価を取りましたよ」
[p]
[layopt layer=12 page=fore visible=false]
[playse storage="data5/効果音/se_拍手歓声01.ogg" channel="2"]
先生が少し盛り上げ気味に言う……『小倉朝日』がここにいると気づいた生徒がこっちを見ている。その視線に憧れるようなものを感じて、身に余る光栄に頬をかく。
[p]
[voice storage="data1/ボイス/v_y080013.ogg"]
[cm]
[font color="#99ccff"]先生[/font][r]「でも、その朝日さんが着たところも見てみたい気がしますね。元はそれを想定してデザインされたのなら」
[p]
[voice storage="data1/ボイス/v_miz0703.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「はい……私もそう思います。だから、近いうちに着てもらいます」瑞穂が少しいたずらに言うと、壇上の三人も顔を見合わせて笑う。こんなときに言われたら、断るに断れない。
[p]
[voice storage="data1/ボイス/v_y080014.ogg"]
[cm]
[font color="#99ccff"]先生[/font][r]「花之宮さんのファッションショーは後日、個人的にも開催されるということですね。これからもチームワークを大切にして、切磋琢磨していってください」
[p]
[voice storage="data1/ボイス/v_y080015.ogg"]
[cm]
[font color="#99ccff"]先生[/font][r]「それでは皆様、改めて若き才能にあたたかい拍手をお送りください」
[p]
[playse storage="data5/効果音/se_ショー_大拍手01.ogg" channel="1" loop="true"]
[stopse channel="2"]
先生が言うと、他のグループのモデルの子たちも全員壇上に出てくる……絢爛豪華とはこのことだ。周りの人たちが席を立って拍手を始めたり、退席する人も出始める……僕はその中でも最後まで残って、ステージ上のみんなに拍手を送り続けた。
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=11 page=fore visible=false]
[stopse channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg17a.png"]
ショーが終わって観客が帰っていく中、後片付けが始まる。他のグループの子たちは、既に打ち上げの話をして盛り上がっていた。
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun1150.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「見たか？　朝日。あの傲岸不遜な君の兄が、言葉もなく私たちの衣装を見ていたぞ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_09.png"]
[voice storage="data1/ボイス/v_ufj0648.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ちゃっかり、ルナが代表者として名前が出ているあたりが、抜け目ないというか何というかですわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_09.png"]
[voice storage="data1/ボイス/v_min1033.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あはは、まあいいじゃん。うちらも一緒に出てきて、スポットライトを浴びちゃったわけだし」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa2013.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「皆さん、本当にお疲れ様です」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
サーシャさんと北斗さん、瑞穂は一足先に家に戻っている……瑞穂はやはり疲労が出て、表彰の後に貧血を起こしてしまった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
……心配だけど、瑞穂のことばかり追いかけていたら、逆に瑞穂に怒られてしまいそうで……僕は、みんなに気遣ってもらっても付き添いはしなかった。
[p]
[voice storage="data1/ボイス/v_lun1151.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さっきの寒気は気の迷いだったが、今日の午後から本当に雪が降るらしいぞ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data1/ボイス/v_min1034.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、ほんとに？　東京でこの時期に雪降るのって珍しいよね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_07.png"]
[voice storage="data1/ボイス/v_ufj0649.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「日本で雪を見るのは始めてですわ。スイスほど綺麗ではないのでしょうけど、楽しみですわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2014.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そうですね……楽しみです」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_nan0191.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……降った後が大変。靴が濡れるし、あまりいい事はない。お嬢様が好きだから、許すけど」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_01.png"]
[voice storage="data1/ボイス/v_min1035.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「積もったら雪合戦しようぜ！　朝日バーサス、他の人全員で」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa2015.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それはちょっとひどいような……それに私、投げ返してもいいんでしょうか。お嬢様方に」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1152.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私にぶつけたら、雪だるまの中に埋めるというルールでどうだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj0650.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私は顔にぶつけられたりしたら、ちょっと本気になってしまうかもしれませんわね。雪の妖精と呼ばれた私の本領を発揮しますわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_09.png"]
[voice storage="data1/ボイス/v_nan0192.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「大丈夫、小倉さん。石を入れたりはしない」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_07.png"]
[voice storage="data1/ボイス/v_min1036.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「こら、また怖いこと言って。いい加減七愛も、朝日と仲良くしなさい」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_nan0193.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……いろいろお疲れ様。片付けは途中まででいいから、早く屋敷に戻るといい。瑞穂お嬢様が待ってる」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun1153.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……デレると結構普通なんだな。つまらないから、どす黒いままでいいぞ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_07.png"]
[voice storage="data1/ボイス/v_nan0194.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「どす黒い……ルナお嬢様にそう言われると照れる。私も捨てたものじゃない」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_10.png"]
[voice storage="data1/ボイス/v_ufj0651.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「不思議な価値観ですわね……黒いより白いほうがいいに決まってますわ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_03.png"]
[voice storage="data1/ボイス/v_lun1154.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君のパンツの話なんか聞いてない。ヒョウ柄でも穿いているっていうなら、指をさして笑ってやるが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[voice storage="data1/ボイス/v_ufj0652.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私にはそんな派手なものは似合いませんわ。ルナのほうが意外と似合うんじゃありませんこと？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
二人が鍔迫り合いをしているところを見ると、何だか凄く安心する……戻ってきたんだ、もとの僕たちの間に流れていた空気が。
[p]
[image layer=11 page=fore storage="data2/画像/effect/フラッシュ.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_05.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_05.png"]
[playse storage="data5/効果音/se145.ogg" channel="1"]
[voice storage="data1/ボイス/v_min1037.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ほら、朝日。ガールズトークなんて聞いてないで、そろそろ引き上げていっちゃって」
[p]
[layopt layer=11 page=fore visible=false]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data1/ボイス/v_lun1155.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、タクシー使っていいぞ。私たちは後でまた、サーシャが車を回してくれるそうだ。そうしたら、八千代も一緒に帰る」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa2016.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「かしこまりました。ありがとうございます、皆さん」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_ufj0653.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……『ございます』、ですの？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_08.png"]
ユルシュールさんの言わんとする意味がわかる。ルナ様は仕方ないなというように、湊は親指を立てて、名波さんは目を閉じて笑う。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_09.png"]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa2017.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとう、みんな」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_04.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun1156.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……今日だけは特別に許してやる。あとで顔を合わせるときは、私のメイドに戻っておけ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2018.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はいっ！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_min1038.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、そこで元気に返事っていうのも……いいの？　それで」
[p]
[image layer=4 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_0_0_03.png"]
[voice storage="data1/ボイス/v_ufj0654.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナはメイドとしてくらいは、朝日を独占したいんですのよ。きっと。私は第一の友人の位置がいいですわね」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_00.png"]
[voice storage="data1/ボイス/v_min1039.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「えっ、ちょっ……じゃあ私は幼馴染み？　それって友達と同じじゃない？」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_03.png"]
湊がうろたえ始めたのを見て、名波さんがすっと近づいてくる。そして、僕の耳元でささやいてきた。
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_nan0195.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「小倉さん、もう行って。お嬢様が愛人になるとか言い出したら、私はあなたを刺さなきゃいけない」
[p]
[position layer=5 page=fore left=$center top=0]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_m_0_0_08.png"]
[voice storage="data11/ボイス/v_asa2019.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、それは危険ですね……でも、絶対ないと思いますけど……」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_nan0196.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「……そう？」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_l_0_0_07.png"]
[voice storage="data1/ボイス/v_min1040.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「こ、こら七愛！　仲良くしなさいとは言ったけど、そこまで距離を近づけろとは言ってないから！」
[p]
[image layer=4 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_0_1_17.png"]
[voice storage="data1/ボイス/v_nan0197.ogg"]
[cm]
[font color="#99ccff"]名波七愛[/font][r]「同僚として忠告をしていただけです。これからを生き抜くための処世術を」
[p]
[image layer=5 page=fore storage="data3/立ち絵/名波七愛/nan_s_0_0_00.png"]
生き抜くという言葉がリアルに聞こえる……当たり前のことだけど、僕は生涯一途でなければいけないな。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=5 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[image layer=13 page=fore storage="data2/画像/env/雪.png"]
先に出させてもらって、学院の外に出る。するとルナ様の言っていた通りに、雪が降り始めていた。朝はそれほどでもなかったのに、吐息が真っ白になる。僕はかじかむ手をコートのポケットに入れて、タクシー乗り場に向かった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
屋敷の玄関に入ると、そこで北斗さんが待っていた。僕の姿を認めると、歩み寄ってくる。
[p]
[voice storage="data1/ボイス/v_hok0256.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……済まない、ギリギリまで時間がかかってしまって。実家で車を借りて、大阪の駅まで移動して……それから新幹線を使ったんだ」
[p]
[position layer=6 page=fore left=$center top=0]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_06.png"]
[voice storage="data11/ボイス/v_asa2020.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「大変でしたね……間に合って、本当によかった」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok0257.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「生きた心地がしなかった。こんなときに限って、新幹線のダイヤが乱れてしまっていてね」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data1/ボイス/v_hok0258.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「私は情けないほど動揺していたけれど……お嬢様は落ち着いていたよ。学院に来たとき、自分に求められる役割も分かっていらっしゃった」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
[voice storage="data1/ボイス/v_hok0259.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……朝日は、瑞穂お嬢様のために衣装を作っていた。私も、途中からは気づいていたよ」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa2021.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「北斗さんだったんですね、瑞穂お嬢様の指示書を届けてくれていたのは」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_hok0260.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「いや……最後だけは、瑞穂様が自分で行って確認された。『どう見ても私のサイズなんです』と笑っていらっしゃったよ」
[p]
[image layer=6 page=fore storage="data12/立ち絵/北斗/hok_s_0_0_04.png"]
[voice storage="data1/ボイス/v_hok0261.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「その笑顔を君に見せられたら、もっと早く安心させてあげられただろうにね」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa2022.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……瑞穂お嬢様は、どこにいらっしゃいますか？」
[p]
[voice storage="data1/ボイス/v_hok0262.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「部屋で休んでから、行くところがあるとおっしゃっていた。君にならわかるだろう」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_00.png"]
[voice storage="data1/ボイス/v_hok0263.ogg"]
[cm]
[font color="#99ccff"]杉村北斗[/font][r]「……私も少し疲れたから、部屋で休ませてもらうよ。たかが５００キロの強行軍で、情けないことを言うようだけど」
[p]
[image layer=6 page=fore storage="data3/立ち絵/北斗/hok_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa2023.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ……本当に、お疲れ様でした。ゆっくり休んでください」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
北斗さんは頷くと、自分の部屋に戻っていく。その後ろ姿が見えなくなるまで、僕はずっと頭を下げ続けた。
[p]
[layopt layer=6 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopbgm]
瑞穂が部屋を出て、どこに向かったのか。僕は歩いていく間に、あの日のことを思い返していた。
[p]
[voice storage="data1/ボイス/v_miz0705.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「『今日は……私にとって、ひとつの記念日です。ルナやみんなにデザインを認めてもらえたことと……』」
[p]
[facehide]
[voice storage="data11/ボイス/v_asa2024.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「『私たちが本当の意味で、親友になった日……ですね』」
[p]
[voice storage="data1/ボイス/v_miz0704.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「『……はい。この日この場所を、私は忘れることなく胸に刻みつけます』」
[p]
[voice storage="data1/ボイス/v_miz0706.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「『もし、あなたが私の作った衣装を着て、ショーのステージに立ったら……また、ここで一緒に喜んでくれる？』」
[p]
[voice storage="data11/ボイス/v_asa2025.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「『……はい。約束しますよ』」
[p]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg02k.png"]
[position layer=13 page=fore left=$centerx top=$centery]
[image layer=13 page=fore storage="data2/画像/env/雪.png"]
庭園に出ると、雪が先ほどよりも強まっている。……瑞穂は、僕を待っていてくれるのか。ここに来るまでに、少なからず感じた不安が……。そこにいる後ろ姿を見た瞬間に、全て消えて。僕は夢の中にでもいるかのように、ふわふわとした地面を、導かれるようにして歩いていく。足音が聞こえたのか、彼女がゆっくり振り返る。その艶やかな黒髪に雪の粒が触れて、さらりと滑り降ちていく。
[p]
[cm]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=13 page=fore visible=false]
[image layer=12 page=fore storage="data2/画像/ev/miz12a.png"]
[position layer=13 page=fore left=$centerx top=$centery]
[image layer=13 page=fore storage="data2/画像/env/雪3s.png"]
[playbgm storage="data1/音楽/bgm40.ogg"]
[voice storage="data1/ボイス/v_miz0707.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ごめんなさい、早く戻ってきてしまって。本当は待っていようと思ったのだけど」
[p]
[layopt layer=13 page=fore visible=false]
[voice storage="data11/ボイス/v_asa2026.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……いえ。瑞穂お嬢様のお身体が、第一ですから」まだ僕は言葉遣いを、出会ったころのように丁寧にする。瑞穂はそれを咎めることはせず、小さく微笑んだ。
[p]
[voice storage="data1/ボイス/v_miz0708.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「夏休みに入る前だったかな。ここで約束したときのこと……少し前まで、忘れようと思っていたの」
[p]
[voice storage="data1/ボイス/v_miz0709.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私は、あなたに酷いことを言ってしまったから……覚えていても、仕方ないって思ってしまってた……」
[p]
[voice storage="data11/ボイス/v_asa2027.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……私だって。瑞穂が傷つくとわかってたのに……」
[p]
[voice storage="data1/ボイス/v_miz0710.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……私に嫌われると思ったから、言えなかったんだよね？」親しげに話しかけてくれる瑞穂……それだけで、感情の堰が切れてしまいそうになる。彼女への愛しさと、安堵……今すぐにでも抱きしめたいという気持ちが、溢れて。……でも、それはしちゃいけない。まだ僕は確かめていない……瑞穂の気持ちを。
[p]
[voice storage="data1/ボイス/v_miz0711.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私が、男の人が苦手だって言ったから……朝日がいたら、一生独りでもいいって言ったから、言えなかったんだよね……？」
[p]
[voice storage="data11/ボイス/v_asa2028.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……はい。私は……瑞穂のことを、好きになってしまっていたから。親友のままでもいい、傍にいたいと思ったんです」
[p]
[voice storage="data11/ボイス/v_asa2029.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「男性としてだったら見てはいけないこと、話せないこと……一緒には出来ないこと。それを、幾つも積み重ねてしまっていたのに」
[p]
[voice storage="data11/ボイス/v_asa2030.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「取り返しのつかないことになると分かっていました。瑞穂を悲しませることをしてるんだと……なのに……」
[p]
[voice storage="data1/ボイス/v_miz0712.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……あのとき、私は色んなことを考えてた。朝日が男性だったと分かって……すごく怖くなったの」
[p]
[voice storage="data1/ボイス/v_miz0713.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「子供の頃にいやな思いをしたからって、あなたには関係のないことなのに……まるで、世界に自分が独りぼっちになったみたいに、寂しくなった」
[p]
[voice storage="data1/ボイス/v_miz0714.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……食事をすることも出来なくなって。そんなことしても意味があるのかなと思うようになって……私、朝日とずっといっしょに居られると思っていたから……」僕もそう思っていた……けれどそれは、先のことを考えないようにしていただけだ。大蔵遊星に戻ったとき、瑞穂との関係がどうなるのか。正体が露見したときに考えればいいとしか思っていなかった。
[p]
[voice storage="data1/ボイス/v_miz0715.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……でも、ひとりで考えているうちに思ったの」
[p]
[cm]
[image layer=12 page=fore storage="data2/画像/ev/miz12b.png"]
[layopt layer=13 page=fore visible=false]
瑞穂の目から涙がこぼれる……けれど裏腹に、彼女は笑ってるように見えた。……感情が限界に達したら、誰でもそうなってしまう。笑うしかないくらいに辛いことだってある……。
[p]
[voice storage="data1/ボイス/v_miz0716.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「私があなたにわがままを言って……友達になろうって言って。それで裏切ったのは、私の方なんじゃないかって」
[p]
[voice storage="data1/ボイス/v_miz0717.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「たとえ男の人でも……朝日が私に優しかったことは変わらない。そう気づいた時には、もう……」
[p]
[voice storage="data1/ボイス/v_miz0718.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……どうやって謝ればいいのか、わからなくて……ただ遠くからあなたの顔を盗み見ることしか、できなかった……っ」……僕は瑞穂が見てくれてることに気づかないで。逆に、彼女の横顔を伺うだけで罪悪感を感じてた。けれど、すれ違っていた僕らは……一緒に服を作るという共通の目標があったからこそ、ずっと繋がっていられた。
[p]
[voice storage="data11/ボイス/v_asa2031.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……私だってそう……瑞穂のことを、ずっと見ていました。姿を見られるだけで嬉しかったから」
[p]
[voice storage="data11/ボイス/v_asa2032.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「瑞穂が実家に戻るかもしれないと聞いた時に、もうなりふりは構ってられないと思いました」
[p]
[voice storage="data11/ボイス/v_asa2033.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様も、みんなも、背中を押してくれた。瑞穂の衣装を作ることをあきらめるなって……」
[p]
[voice storage="data11/ボイス/v_asa2034.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あきらめたら、それは瑞穂のことを諦めてるのと同じだからって。そう言われて、自分の気持ちに改めて気が付きました」ずっと、遠回りをしてきた。一生伝えることは出来ないと、胸の中に封じ込めた想い。……それを、ようやく彼女に伝えられる。何も隠すことなく、ありのままの心を晒して。
[p]
[voice storage="data11/ボイス/v_asa2035.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……私は、瑞穂のことが大好きです。こんな私でも、受け入れてもらえるのなら……ずっと一緒にいたい」
[p]
[voice storage="data1/ボイス/v_miz0719.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……本当にいいの？　こんなに我がままで、子供で……意地になってしまう私でも……」北斗さんは、瑞穂が僕の前で見せる顔が好きだと言っていた。そう……大人びた彼女の、あどけない表情。それを見られることは、幸福以外の何物でもない。今までも……そして、これからも。
[p]
[voice storage="data11/ボイス/v_asa2036.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「これから一生かけて、あなたを悲しませた分だけ……笑わせてあげたい」
[p]
[voice storage="data11/ボイス/v_asa2037.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……親友じゃなくて、恋人になりたい。もうこれ以上、瑞穂のいない時間が耐えられないから」
[p]
[cm]
[image layer=12 page=fore storage="data2/画像/ev/miz12c.png"]
[voice storage="data1/ボイス/v_miz0720.ogg"]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……朝日……っ」瑞穂が駆け寄ってくる。僕は彼女の身体を受け止めて……その細い肩に手を置いて、抱き寄せた。
[p]
[voice storage="data1/ボイス/v_miz0721.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「うぐっ……うぅ……私も……私も、朝日がいないとだめ……生きていけない……っ」
[p]
[voice storage="data1/ボイス/v_miz0722.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「あなたがいないと全部真っ暗で……色がなくて。何にも見えなくて……息をすることも苦しくて……」
[p]
[voice storage="data11/ボイス/v_asa2038.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……私がもっとしっかりしていたら、こんなに傷つけなくて済んだよね……ごめんね、瑞穂……」
[p]
[voice storage="data1/ボイス/v_miz0723.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「ううん……私……私こそ、酷いこと言って……ひっく……あ……朝日じゃないなんて……っ」
[p]
[voice storage="data11/ボイス/v_asa2039.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの時の私は……本当にそう。自分が男だっていうことにこだわりすぎて……女装してる自分を、恥ずかしがってた」
[p]
[voice storage="data11/ボイス/v_asa2040.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……でも、今は違う。私は『朝日』も捨てないままで、瑞穂の恋人になりたい」
[p]
[voice storage="data11/ボイス/v_asa2041.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だって……私は朝日として、瑞穂に出会ったんだから。男になったからって変わってしまうのは、違うよね」
[p]
[voice storage="data1/ボイス/v_miz0724.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「……ありがとう……ありがとう、朝日……」大蔵遊星としての僕を受け入れられたら……と思うとき、僕は同時に小倉朝日を否定していた。けれど今は違う。そのどちらも僕で……女装を続けているあいだ、『小倉朝日』も本当の僕だ。……お兄様は分かってはくれないと思う。けれど僕らは、瑞穂と一緒に結果を残すことが出来た……だから、胸を張れる。僕は小倉朝日で……フィリア女学院の生徒で。これからも彼女たちと一緒に、学び続けていくんだと。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[layopt layer=12 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[fx kind="effect" file="none"]
[stopbgm]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/H12_02B.ks" target="*MAIN"]
