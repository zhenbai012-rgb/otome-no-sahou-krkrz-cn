; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"クレーマーに熱くなったら負け\"|\"９月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L09_02D.ks" target="*MAIN"]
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
ところが、思っていた以上に事態は深刻になってきた。
[p]
[playbgm storage="data1/音楽/bgm50.ogg"]
開店時刻になってもルナ様が戻ってこない。一応みんな事情は知ってるだろうけど、仕事をしない理由が「恥ずかしいから」では、いくらなんでも印象が悪くなりそうだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat3056.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さん、お嬢さ……桜小路さんは？」
[p]
[voice storage="data11/ボイス/v_asa2724a.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それが、少し前に教室を出ていったのですが、まだお戻りになられず……」
[p]
[layopt layer=7 page=fore visible=false]
[position layer=2 page=fore left=390 top=0]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_03.png"]
[voice storage="data1/ボイス/v_min3233.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちょっとからかいすぎたかな？」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
湊も反省顔だ。僕とルナ様の担当まではまだ時間があるけど電話してみよう。まさか屋敷、それも電波の通じないアトリエには戻ってないと思いたいけど。
[p]
[position layer=1 page=fore left=890 top=0]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data11/ボイス/v_asa2725.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、一度ルナ様を探しに行ってきます」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
八千代さんと湊に言いのこして廊下へ向かった。心当たりは全くないし、この学院は広すぎるから、電話が通じないと探しようがないのも確かなんだけど、動かないわけにもいかない。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_2_01.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se307.ogg" channel="1"]
学院内で迷子のお知らせなんてしたら、ルナ様はそれこそ屋敷へ戻っちゃうだろうなあ……先にメールで「学院内放送しちゃいますよ？」って脅しちゃうのもアリかな？いやでもそんな脅迫めいたことしたら「君の首に懸賞金をかけたことを学院内放送するぞ？」と逆脅迫されても仕方ないな。うん、ルナ様の行きそうな場所を地道に探そう。それにしても、来客が増えたから廊下も歩きにくい……あれ、あの女性客、僕を見てる？
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_y143001.ogg"]
[cm]
[font color="#99ccff"]丸目＠女性客[/font][r]「あの」
[p]
[voice storage="data11/ボイス/v_asa2726.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」こっちを見てると思ったら声まで掛けられた。え、もしかして、以前に会ったことあるのかも？　でも女装を始めてからに限定すると、半年しか経ってないわけだし、一度でも話したことがあれば思いだせそうだ。すぐに忘れそうな外見ってわけでもないし……ぱっと見は３０代半ばってとこかな？　それと教養もありそうだ。落ちついた表情に加えて、声の出し方が上品で、柔らかい。
[p]
[voice storage="data11/ボイス/v_asa2727.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なんでしょう？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_y143002.ogg"]
[cm]
[font color="#99ccff"]丸目＠女性客[/font][r]「この教室に桜小路さんという方がいると思うのですけど」あ、良かった。どうも僕とは初対面ぽい。一応、注意は払いつつ。
[p]
[voice storage="data11/ボイス/v_asa2728.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様に何かご用件でしょうか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_y143003.ogg"]
[cm]
[font color="#99ccff"]丸目＠女性客[/font][r]「ルナ様？　あなたは……？」
[p]
[voice storage="data11/ボイス/v_asa2729.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。私はルナ様付きのメイドで、小倉朝日と言います」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_y143004.ogg"]
[cm]
[font color="#99ccff"]丸目＠女性客[/font][r]「ルナ様付きって……え、あなたが？　ああそう、今はあなたが……それじゃあの子を呼んできてくれる？」ん？敬語が消えた……というよりも、やんわりと命令形？　その上、ルナ様をあの子呼ばわり？ルナ様と知りあいみたいだけど、もしかして桜小路家の関係者？　まさか親類とか……。それか、全く逆に知りあいを装って、プライベートの場でルナ様に取り入りたいという類の人かもしれない。どっちにしても少し厄介そうだ。
[p]
[voice storage="data11/ボイス/v_asa2730.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様はお忙しい身なもので、私でよければご用件を承りますが」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_y143005.ogg"]
[cm]
[font color="#99ccff"]丸目＠女性客[/font][r]「お付きじゃ駄目なの。あの子を呼んできて」
[p]
[voice storage="data11/ボイス/v_asa2731.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「取次も私の役目ですので。お名前とご用件の概要だけでもお伺いしてよろしいでしょうか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_y143006.ogg"]
[cm]
[font color="#99ccff"]丸目[/font][r]「丸目と言えばあの子にはわかると思う。教室にいるの？」
[p]
[voice storage="data11/ボイス/v_asa2732.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、お待ちください。いまは教室におりません」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
おっとりとしてはいるけど、やや強引な人だ。いないと言っても、この場から離れようとしないし……。あ、そうだ。ルナ様と縁のある人なら、八千代さんが知ってるはずだ。仲の良い人なら教室の中で待っててもらってもいいし、面倒なひとなら僕に合図してくれるだろう。
[p]
[voice storage="data11/ボイス/v_asa2733.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ただいま確認してまいります。少々お待ちください」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
女性は少し安堵したように見えた。だけどすぐに取り次ごうとしない僕の態度に、苛立ちを覚えはじめたようにも感じる。この人が桜小路本家のひとだったりして、後から怒られないといいなあ。
[p]
[playse storage="data5/効果音/se305.ogg" channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg19a.png"]
すでに教室の中はお客さんでいっぱいだ。それなりの家に生まれたお嬢様たちが奉仕してくれる、というのが男性たちの心を掴んだんじゃないだろうか。瑞穂様だけはキッチンから出てこないけど、こちらはルナ様と違い「男性嫌い」という真っ当な理由があるから北斗さんがホールを務めることで許されてるみたいだ。とと、八千代さんを探さないと。
[p]
[layopt layer=1 page=fore visible=false]
[stopse channel="1"]
[voice storage="data1/ボイス/v_yat3057.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さん、桜小路さんは見つかりましたか？」
[p]
[voice storage="data11/ボイス/v_asa2734.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、いえ。ルナ様に会いたいという方から話しかけられて、まだ電話での連絡もしていません。どうもルナ様のお知り合いのようなのですが、私には心当たりがなく……山吹先生なら知っているかと思いまして」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2735.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本来なら私が対処しなければいけないのですが、ルナ様を探すことも後回しにできず、ご協力いただけないかと相談にきました」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat3058.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はあ、そうですか。なんという方ですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2736.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「『丸目さん』とおっしゃる方です。珍しい名字なので、本当にルナ様のお知りあいなら山吹先生に心当たりがあるのではと」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat3059.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「丸目……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
八千代さんは伝えた名字を口の中で繰りかえしたあと、思案する風に首を傾げた。
[p]
[voice storage="data1/ボイス/v_yat3060.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「丸目……！？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopbgm]
そして数秒で何かに思い当たったのか、大きな目を開けて驚いた。その動揺した様子は、周りの興味を引きそうなほどだ。慌てて辺りを窺う素振りを見せ、八千代さんに「目立っちゃいますよ」とアピールをする。だけど八千代さんの勢いは止まらなかった。まるで僕がその人であるかのように、鋭い目付きを向けてくる。
[p]
[voice storage="data1/ボイス/v_yat3061.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さん、外見はどのような人でしたか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
[voice storage="data11/ボイス/v_asa2737.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ、と……３０代半ばくらいの、おっとりした……あ、眼鏡を掛けていました。綺麗な顔立ちで、身長は私と同じ程度でしょうか」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat3062.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「間違いありません。今すぐ追いかえしてください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2738.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat3063.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「その人は、お嬢様にとって害でしかありません。すぐに廊下から……いえ、この学院から追いだしてください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
学院なのにお嬢様呼び？　ときどき言い間違えることはあるけど、今の八千代さんの意識は完全にルナ様付きのメイドだ。
[p]
[voice storage="data11/ボイス/v_asa2739.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「追いだして、よろしいのですか？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat3064.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「お嬢様に二度と会わせたくありません。すぐそこにいるんですよね？　お嬢様が教室へ戻ってきたら鉢合わせてしまいます。早く行きなさい！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2740.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい！」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
最後の方は反論を許さない口調で言いつけられた。慌てて廊下へ引きかえす。
[p]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se307.ogg" channel="1"]
が、お待ちくださいと伝えたにも関わらず、件の彼女は教室へ入ってきた。焦っているのか、目の動きが常に忙しない。
[p]
[stopbgm]
その目が僕の姿を捉えてようやく動きを止めた……と思ったら、その先にいる八千代さんを見て、完全に固定された。
[p]
[voice storage="data1/ボイス/v_y143007.ogg"]
[cm]
[font color="#99ccff"]丸目[/font][r]「八千代……！？　あなた、どうしてここに？　ルナの付き人は、その子のはずじゃ……」
[p]
[playbgm storage="data1/音楽/bgm31.ogg"]
[voice storage="data1/ボイス/v_yat3065.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「出ていきなさい。ここはあなたの来る場所ではありません」
[p]
[layopt layer=1 page=fore visible=false]
八千代さんは僕を押しのけ、食ってかかるように相手を威圧する。大した迫力ではあった。
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[stopse channel="1"]
だけど相手は色々な事態に備えていたのか、普通なら引さがりそうなところを待ってましたとばかりに睨みかえす。
[p]
[voice storage="data1/ボイス/v_y143008.ogg"]
[cm]
[font color="#99ccff"]丸目[/font][r]「八千代！　私からの電話を取りつがないようにしたのはあなたの指示でしょう？　どういうつもりなの！」
[p]
[voice storage="data1/ボイス/v_yat3066.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「どういうつもりも何も、自分がしたことをお忘れですか？　あなたこそ、どういう神経をしていれば、ルナ様のもとへ現れたりできるんですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_y143009.ogg"]
[cm]
[font color="#99ccff"]丸目[/font][r]「だからって話もさせないなんて何様のつもり？　あーあ、桜小路ルナ様のメイド長になったからって、随分と偉くなったじゃない、あなたも！」
[p]
[voice storage="data1/ボイス/v_yat3067.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「何をっ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_y013006.ogg"]
[cm]
[font color="#99ccff"]女生徒Ａ[/font][r]「せ、先生どうしたんですか？」
[p]
[voice storage="data1/ボイス/v_y143010.ogg"]
[cm]
[font color="#99ccff"]丸目[/font][r]「先生？　あなた、ここで講師なんてやってるの？　ふぅ～ん、そんな人が外部のお客様を追いかえしたりしたら駄目じゃない」
[p]
[voice storage="data1/ボイス/v_yat3068.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「くっ……誰が客だと……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2741.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こ、ここは教室です。それも文化祭中の……言い争ってはいけません」相手のゴネ得だ。場所が悪い、それと立場が悪い。ここはルナ様の通う学院の教室で、僕たちが騒ぎを起こせば恥をかくのは桜小路家だ。しかも八千代さんが講師であることまでバレてしまった。生徒の父兄がいるかもしれない、この教室で口論を続けるのは圧倒的に不利だ。相手はそれがわかっていて、わざと大きな声で騒いでいるんだ。クレーマーの常套手段と言っていい。
[p]
[voice storage="data1/ボイス/v_yat3069.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……あなたが誰からチケットを入手したか調査します。もし金銭などで不正に手に入れていた場合、私は関係者としてあなたを追いだすことができます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
普段の八千代さんなら、相手にせず、今みたいに淡々と処理したかもしれない。だけど、きっと、警備員がここへ来る僅かな時間さえも待てず、すぐに教室から追いだそうと感情的になる理由が八千代さんにはあったんだ。その回避しようとした事態。事情はわからないけど、恐らく彼女の危惧していただろうことは、ルナ様が戻ってきた時点で現実となってしまった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[position layer=2 page=fore left=$left top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_07.png"]
[voice storage="data1/ボイス/v_lun3627.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何の騒ぎだ？　八千代……？」八千代さんは焦って一歩踏みだそうとした。だけど、どう急いでも、入り口に立っていた招かれざる客の方がルナ様に距離が近い。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_y143011.ogg"]
[cm]
[font color="#99ccff"]丸目[/font][r]「ルナ様、お久しぶりです！　丸目でございます、その節は大変失礼いたしました。どうか、もう一度だけ、私の話を聞いてください」
[p]
[voice storage="data1/ボイス/v_lun3628.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あなたは……」ルナ様の視線が、自らに頭を下げる女性から外れて、教室内を一周した。僕にも、八千代さんにも、給仕を務めていた湊やユルシュール様の顔もその目に写していく。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_02.png"]
聡いルナ様はそれだけで状況を把握したのか、元の位置に視線を定めて、優しい声を女性に掛けた。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_lun3629.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「話をしても構わないが、私にも都合がある。込みいった話なら場所も変えた方がいいだろう。廊下に出て待っていてくれ」
[p]
[voice storage="data1/ボイス/v_y143012.ogg"]
[cm]
[font color="#99ccff"]丸目[/font][r]「いえ、どうかご一緒にいさせてください。もう片時もルナ様の下を離れたくありません。お慈悲を……」それが、話をさせてもらえないまま追いだされることを恐れているのは、誰の目にも明らかだった。彼女はそれほどまで必死になって、ルナ様に縋りつかなくてはならない事情があるんだ。その様を八千代さんは憎々しげに見つめている。
[p]
[voice storage="data1/ボイス/v_y143013.ogg"]
[cm]
[font color="#99ccff"]丸目[/font][r]「どうか、どうか……」
[p]
[voice storage="data1/ボイス/v_lun3630.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の誇りにかけて約束は守る。ただ、どうしても心配だと言うのなら……朝日」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2742.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3631.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのブレスを数分だけ返してほしい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa2743.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ブレス……あ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3632.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「悪い。しばらくでいい。君にあげた大切なものだから、私の約束の証として使いたい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa2744.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、ルナ様の仰せなら。少々お待ちください」
[p]
[position layer=12 page=fore left=-320 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut013.png"]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[layopt layer=12 page=fore visible=false]
僕の手で外したブレスを受けとったルナ様は、自分に縋る女性にそのアクセサリーを渡した。
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_y143014.ogg"]
[cm]
[font color="#99ccff"]丸目[/font][r]「これは……？」
[p]
[voice storage="data1/ボイス/v_yat3070.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「あれは……」
[p]
[layopt layer=12 page=fore visible=false]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3633.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「先日までは、さほど大切にしていたわけでもなかったが……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[voice storage="data1/ボイス/v_lun3634.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今は私の大切なものだ。それを持っている限り、私が会話を拒否するどころか、あなたが逃げようとこちらから取りかえしに追いかける」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_lun3635.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「約束の手形としては充分だろう。廊下で待っているように」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
それまでは丁寧に話していたものの、これ以上は譲歩しないと言った体で、ルナ様は厳しく言いつけた。立場が弱いと思われる女性は従うしかなかった。ルナ様の手形を片手で握り、渋々と廊下へ向かう。
[p]
[playse storage="data5/効果音/se307.ogg" channel="1"]
その去り際まで、八千代さんは不快感を隠そうともしない目で彼女のことを睨んでいた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3636.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さて。それでは――」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_02.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
ルナ様は教室の中を見渡し、ホールを務めていた生徒の頭にある猫耳をしばらく見つめた。だけどやはり抵抗があったみたいだ。それは諦めて、教室内の全員に声が届く中央のあたりへ移動した。
[p]
[layopt layer=2 page=fore visible=false]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3637.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お騒がせしてごめんニャ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
ニャ？
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[stopbgm]
お客様だけでなく、同級生たちも、みんな頭に疑問符を浮かべていた。ルナ様が、ニャ？
[p]
[layopt layer=1 page=fore visible=false]
[position layer=2 page=fore left=640 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data1/ボイス/v_lun3638.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「お客様にはご迷惑をお掛けしました。いま起きた些細なやり取りは忘れて、どうか我がクラスの模擬店を楽しんでいっていただきたい」
[p]
[playbgm storage="data1/音楽/bgm13.ogg"]
[voice storage="data1/ボイス/v_lun3639.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さあみんなも。お客様の紅茶が冷めてしまった。お代は全て私が持つから、温かく淹れなおしたものをお客様に差しあげてくれ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_04.png"]
そのルナ様の声で、呆けていたホール担当の生徒たちが目を覚ました。さらにルナ様は一人一人の居場所を回り「すまなかった」「あとでまた詫びる」と声を掛けつつ、次の行動をてきぱきと指揮し始めた。
[p]
[layopt layer=2 page=fore visible=false]
教室内で、資産のヒエラルキーの頂点に立つルナ様だからできる力技の回復術。僕たちの喫茶店は、すぐ賑わいを取りもどした。
[p]
[voice storage="data1/ボイス/v_lun3640.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さて、あらかた指示は終えたか。後は……」
[p]
[layopt layer=1 page=fore visible=false]
[position layer=2 page=fore left=140 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[layopt layer=3 page=fore visible=false]
[layopt layer=4 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
次は自ら出向かず、今は担任である自分のメイド長と同居する三人を手招きした。それと、僕のことも。
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data1/ボイス/v_lun3641.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あれだけ場の空気を重くしてなんだが、今から少し単独行動をとる時間が欲しい。この借りは必ず返す、私の担当を代わってもらえないか。クラスのみんなにも、後から充分に謝罪する」
[p]
[voice storage="data1/ボイス/v_ufj3282.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「仕事を変わるくらいなら構いませんわ……でも」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_08.png"]
[voice storage="data1/ボイス/v_yat3071.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ルナ様、一人であの女と話をされるおつもりですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
何かを言いかけたユルシュール様を遮って、八千代さんがルナ様に尋ねた。今日の八千代さんは本当にアグレッシブだ。
[p]
[voice storage="data1/ボイス/v_yat3072.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「賛成できません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3642.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では保護者同伴で行けとでも？　山吹教諭、あなたが付いてくるつもりか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
完全にルナ様の使用人へと戻った八千代さんと、あくまで学院内での立場を貫くルナ様。この場合では、どちらの意見に分があるかは明白だった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3643.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「気持ちはありがたいが、自分の役目を忘れているんじゃないか。君はこのクラスの担任だろう、私だけに構うべきじゃない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data1/ボイス/v_yat3073.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「では担任として、持ち場を離れることを許しませんと言ったら？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3644.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もう相手と約束をしてしまった。欠席扱いでも成績を減点するでも、それ以上の罰則でも受けいれる。退学とまで言われると困るが」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
八千代さんは力なく項垂れる。自分の主人がスマートな言い訳を使わずに、不器用に覚悟を晒してくれている。ここで言うことを聞いてくれるとは思わなかったんだろう。だけど何かに気付いた途端、力を取りもどした目で僕を見た。
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat3074.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「私が駄目なら、小倉さんを連れていってください」
[p]
[voice storage="data11/ボイス/v_asa2745.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[image layer=7 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat3075.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さんなら、ルナ様が側にいて安心できるはずです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_08.png"]
[image layer=5 page=fore storage="data3/立ち絵/ルナ/lun_s_3_0_01.png"]
[voice storage="data1/ボイス/v_lun3645.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日か……そうだな、朝日は私に優しい。側にいてくれたら心強いと思う」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
もちろんルナ様に優しくします……と言おうとしたけど、僕以上に優しい彼女の紅い瞳に声を一瞬出せなかった。
[p]
[voice storage="data1/ボイス/v_lun3646.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「でも私は、自分のことをなんと言われても構わないつもりだが、朝日のことを傷付けられたら冷静でいられないかもしれない」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data1/ボイス/v_yat3076.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「あ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_01.png"]
[voice storage="data1/ボイス/v_lun3647.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「弱味を作りたくないんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
えっ、弱味？
[p]
[playse storage="data5/効果音/se134a.ogg" channel="1"]
件の女性に声を掛けられてから、これまでどこか他人事のように聞いていたけど、今のルナ様の言葉に初めて当事者であることを自覚した。僕が、ルナ様の弱味……？
[p]
[voice storage="data1/ボイス/v_lun3648.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それに、彼女がここにいるのを見たときから、一人で話をするつもりでいたんだ。これは私の問題だ。けじめは自分でつけるつもりだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_ufj3283.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「では私たちの力もいらないということですの？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_1_0_08.png"]
[voice storage="data1/ボイス/v_lun3649a.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何を言ってるんだ。私が猫耳を着けずに済んだのは、君たちが私のホール担当を代わってくれているからだ。感謝してる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
軽いジョークを言えるだけの余裕を見せて、ルナ様は小さく微笑んだ。
[p]
[voice storage="data1/ボイス/v_lun3650.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いってくる」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
僕たちは、戦地へ赴くように颯爽としたルナ様を黙って見送った。
[p]
[layopt layer=2 page=fore visible=false]
その中でも一際暗かったのは僕だと思う。だって、僕はルナ様のためなら、何を言われても耐えるつもりはあるのに。ルナ様が一人で行くことを決意していたのもあって、言いだせなかった。ルナ様に連れていってもらえなかった。そのことに、自分が思っていた以上のダメージを受けているのにも驚いた。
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
[jump storage="scenario/本編/L09_02D.ks" target="*MAIN"]
