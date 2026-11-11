; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"桜屋敷のご主人様\"|\"２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C03_01A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg01k.png"]
付いてきてくれなかった。相手の素性はわかっている。でも、りそながいるといないじゃ大違いだと思う。一緒に来て仲を取り持ってくれてもいいのに。曰く。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg32a.png"]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_01.png"]
[playbgm storage="data1/音楽/bgm00.ogg"]
[voice storage="data1/ボイス/v_res0104.ogg"]
[font color="#99ccff"]大蔵りそな[/font][r]「たかだか一日話しただけで男だとバレるようでは、三年間隠し通すなんてことはとても無理でしょう」
[p]
[voice storage="data1/ボイス/v_res0105.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そのためにフォロー役がいるなんて甘えは、とっ払った方がむしろあなたのためです。一人で行ってください」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg01k.png"]
[layopt layer=1 page=fore visible=false]
とのこと。でも単に自分が行きたくなかっただけじゃないかな。とはいえ同行したくない気持ちも、りそなの話を聞いてなんとなく理解できた。僕の妹とルナちょむ（本名は桜小路ルナさん）は、ネット上では夜を徹して話したりするらしい。でも直に会うと、一時間同じ場所に居ても一言の会話がない場合もあるらしい。りそなは難解で気難しくて、その日の気分で言ってることが前日と１８０度違うこともままある。類は友を呼ぶって聞くし、桜小路ルナさんも同じタイプの人なんだろうか。そうでないことを祈りつつ、メモに記された住所までやってきた。それにしても、ここまでほとんど車で来たものの、すごく緊張した。ていうか恥ずかしい。女の子の格好で、外に出ることがとても恥ずかしい。しかもこの姿のまま人と会うんだ……それも会話しなくちゃいけない……というより面接を受けなくちゃいけないんだ。一発で看過されたらどうしよう。全力でヘンタイさん扱いだよね。恥ずかしい。そしてとても緊張する。屋敷を訊ねる前にトイレに行きたいけど、探すためにこの辺りを歩くのも恥ずかしい。うう、覚悟を決めるしかない。
[p]
[playse storage="data5/効果音/se001.ogg" channel="1"]
よ、よし行くぞ。僕が訪ねるという連絡だけは入れてもらってるはずだ。せーので、インターホンを押して……。それにしてもこの屋敷、桜の木が多く植わってる。あと二ヵ月もすれば、塀の外からでも花見が楽しめそうだ。だから桜屋敷って呼ばれてるのかな？　それともこの屋敷の持ち主が「桜小路」だから？いずれにしても、斜陽の桜小路一族には不釣合いな大きさ、そして敷地面積だった。これも全て僕と同い年の女性がトレーダー取引で稼いだ収入によるものなんだろうか。
[p]
[playse storage="data5/効果音/se618.ogg" channel="1"]
[voice storage="data1/ボイス/v_yat0001.ogg"]
[cm]
[font color="#99ccff"]インターホン[/font][r]「どちら様でしょうか？」
[p]
[voice storage="data11/ボイス/v_asa0001.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「大蔵家から紹介していただいた小倉と申します」
[p]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_yat0002.ogg"]
[cm]
[font color="#99ccff"]インターホン[/font][r]「はい、話は伺っております。どうぞ、入り口までお越しください」丁寧な対応だ。この家にいる家政婦さん……その、僕が言われたメイドさん？と同じ仕事をしている人なのかな。正門から長い道を歩いて屋敷の入口まで辿りつくと、何もしなくてもドアが勝手に開いた。操作してるのか、ここへ人が立つと自動で開くようになっているのか。
[p]
[stopbgm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg03a.png"]
[playse storage="data5/効果音/se237.ogg" channel="1"]
[voice storage="data1/ボイス/v_yat0003.ogg"]
[font color="#99ccff"]山吹[/font][r]「はじめまして。小倉朝日様、本日はようこそおいでくださいました。当家のメイド長を務めます山吹と申します」
[p]
[layopt layer=1 page=fore visible=false]
[faceimg file="山吹八千代/YAT_F_0_0_04"]
[playbgm storage="data1/音楽/bgm13.ogg"]
[voice storage="data11/ボイス/v_asa0002.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はじめまして」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_yat0004.ogg"]
[cm]
[font color="#99ccff"]山吹[/font][r]「？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[faceimg file="山吹八千代/YAT_F_0_0_01"]
４５度に腰を曲げて、下がった頭の位置から不思議そうな顔で見上げられた。
[p]
[voice storage="data1/ボイス/v_yat0005.ogg"]
[cm]
[font color="#99ccff"]山吹[/font][r]「本日、小倉様は、当家のお雇いになるための面接に来た、と伺っておりますが」
[p]
[faceimg file="山吹八千代/YAT_F_0_0_01"]
[voice storage="data11/ボイス/v_asa0003.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はいそう……です。メイド？　っていうのかな？　としてって聞いてます」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[cm]
[font color="#99ccff"]山吹[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[faceimg file="山吹八千代/YAT_F_0_0_07"]
不思議顔を通りこして、あんぐりと口を開いてる。僕は何をしてしまったんだろう。
[p]
[voice storage="data1/ボイス/v_yat0006.ogg"]
[cm]
[font color="#99ccff"]山吹[/font][r]「雇用関係を結んでない以上、まだ小倉様はお客様に当たるのですが……もし本日から採用するとなれば、私はあなたの先輩になるのですよ。初対面から会釈での挨拶とは、これはまた大型新人のご登場ですね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[faceimg file="山吹八千代/YAT_F_0_0_01"]
[voice storage="data11/ボイス/v_asa0004.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あっ！　し、失礼しました！」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
しまった、まだお客様気分が抜けてなかった。というよりも、意識が別人になりきってなかった。僕は雇われに来ているのだから、もっと使われる側としての意識を持つべきだった。これから面接をするというのに、緊張をしてないのもおかしい。
[p]
[voice storage="data1/ボイス/v_yat0007.ogg"]
[cm]
[font color="#99ccff"]山吹[/font][r]「大蔵家からの紹介で、信頼できる方と聞いていたため、大変心強く思っていたのですが……以前からその態度で通していたのですか？　随分と使用人の態度に寛容な勤め先だったのですね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[faceimg file="山吹八千代/YAT_F_0_0_03"]
[voice storage="data11/ボイス/v_asa0005.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「も、申し訳ありません！　緊張のあまり、頭がぼうっとしていました！　今後は気をつけます！」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0008.ogg"]
[cm]
[font color="#99ccff"]山吹[/font][r]「一度や二度のミスは誰にでもあるという言葉を耳にしますが、本来、雇われる側にそのような考えがあってはいけないのです」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[faceimg file="山吹八千代/YAT_F_0_0_01"]
[voice storage="data1/ボイス/v_yat0009.ogg"]
[cm]
[font color="#99ccff"]山吹[/font][r]「それが許されたのはたまたま寛容な環境にいたというだけで、たとえ些細な失敗でも、タイミングによっては一生の失態になりうると私は考えます」
[p]
[faceimg file="山吹八千代/YAT_F_0_0_01"]
[voice storage="data1/ボイス/v_yat0010.ogg"]
[cm]
[font color="#99ccff"]山吹[/font][r]「人間関係然り、一生に一度の桧舞台でも然り。そして雇用の面接然り。全てはお嬢様の判断に拠りますが、私が意見を求められれば、はっきり使えない方だとお答えいたします」
[p]
[faceimg file="山吹八千代/YAT_F_0_0_01"]
ああっこの人、初対面で説教かましちゃう方だ！　なんかもう色々と絶望的かもしんない！
[p]
[stopse channel="1"]
ここで雇ってもらえないと学校には通えない。かと言って面接の前から印象は最悪。そして万が一使ってもらえることになったとしても、先輩は超厳しそう。
[p]
[voice storage="data1/ボイス/v_yat0011.ogg"]
[cm]
[font color="#99ccff"]山吹[/font][r]「ではご案内いたします。どうぞこちらへ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[faceimg file="山吹八千代/YAT_F_0_0_02"]
[voice storage="data11/ボイス/v_asa0006.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……改めてよろしくお願いします」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
「人生に同じチャンスは二度と無い」的なことを言っていたにも関わらず、門前払いしない彼女は根が優しいのかもしれない。
[p]
[layopt layer=1 page=fore visible=false]
[stopbgm]
今後は二度とこんな失態を演じないよう、細心の注意を払おう。僕の将来に誓って。
[p]
[cm]
[layopt layer=3 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/ev/lun01a.png"]
[voice storage="data1/ボイス/v_lun0001.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「合格」
[p]
[msgshow]
まだ何も言ってない。挨拶すら終えてない。どころか、名前すら伝えてない。これは無礼に当たるんだろうか。だとすれば、僕は誓った先から二度目の失態を犯したことになる。だけど部屋へ入ると同時に合否を宣告されて、咄嗟に何を言えば良かったんだろう。僕を案内してくれたメイドさんも絶句してる。ここはあくまで初志を貫徹しよう。今からの一言に将来が掛かってると思って。
[p]
[voice storage="data11/ボイス/v_asa0007.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はじめまして桜小路ルナ様。私は大蔵家から遣わされました小倉朝日と申します」
[p]
[playbgm storage="data1/音楽/bgm01.ogg"]
[voice storage="data1/ボイス/v_lun0002.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか、わかった、合格」
[p]
[voice storage="data11/ボイス/v_asa0008.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「この度は、お側へお仕えする機会をいただきありがとうございます。ルナ様に選んでいただいた暁には、誠心誠意真心を込めてご奉仕いたしますので、何卒ご採用賜りますようお願い申しあげます」
[p]
[voice storage="data1/ボイス/v_lun0003.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なるほど、わかった、合格」
[p]
[voice storage="data1/ボイス/v_yat0012.ogg"]
[cm]
[font color="#99ccff"]山吹[/font][r]「いいんですか」
[p]
[voice storage="data1/ボイス/v_lun0004.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何度も面接をするのも飽きたし、もう彼女でいい。いい加減、髪と肌を見るなり驚かれて、目を合わせる度に帰りたそうに引きつった笑いを浮かべられるのも気分が悪い」
[p]
[voice storage="data1/ボイス/v_lun0005.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その点、今のところ驚いた様子を全く見せないだけでも、小倉さんは好感が持てる。りそなに外見の情報は事前に与えないでくれと頼んでおいたんだ。え？　私の外見に付いては、りそなから何も聞いてないよな？」
[p]
[voice storage="data11/ボイス/v_asa0009.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。あ、自分より背が小さいと誇らしげに仰られていました」
[p]
[voice storage="data1/ボイス/v_lun0006.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あいつ。まあいい、正直なところも好感度高しだ。彼女でいい。それとも八千代的に何か問題でもあるのか」
[p]
[voice storage="data1/ボイス/v_yat0013.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ありませんが――」山吹さんは、やはりいい人だ。僕が使えない男……あ、今の僕は女だ。使えない女だとチクらないでくれた。
[p]
[voice storage="data1/ボイス/v_yat0014.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「――問題はないんですが、せめてもう少し、面接らしいことをしてはどうでしょう。人間性を見るとか、話が合いそうか確かめるとか」
[p]
[voice storage="data1/ボイス/v_lun0007.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いいのか。私に質問なんてさせたら、この子たぶんとても困ると思うんだが」
[p]
[voice storage="data1/ボイス/v_yat0015.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「面接とはそういうものです。困らせる質問を投げてください」
[p]
[voice storage="data1/ボイス/v_lun0008.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「じゃあ尋ねる。どうして小倉さんは私のこの特異な外見を見ても驚かなかった？」本当に困る質問を投げかけられた。
[p]
[voice storage="data11/ボイス/v_asa0010.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「先ほどお屋敷を訪ねた際に、いきなり失礼な態度をやらかしてしまい、山吹さんに注意されました。これはもう駄目だと思ったら、肝が据わってしまったのかもしれません」
[p]
[voice storage="data1/ボイス/v_lun0009.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何したんだ君」
[p]
[voice storage="data11/ボイス/v_asa0011.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぼーっとしてました。あの、特に理由もなく。強いていえば、桜屋敷の名前の由来は、桜が多く植えてあるからなのか、桜小路家の名前に因んで付けられたものなのか、どっちだろうとか」
[p]
[voice storage="data1/ボイス/v_lun0010.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代。この子、天然だ。もう面白いから小倉さんでいい」
[p]
[voice storage="data1/ボイス/v_yat0016.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「私の経験上、面白いからという理由で採用した人員は、離職率が高いのですが。お嬢様が本当に良いと言うのであれば」
[p]
[voice storage="data1/ボイス/v_lun0011.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「じゃあ少し真面目に面接しよう。りそなの下では何年仕えていたんだ」
[p]
[voice storage="data11/ボイス/v_asa0012.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「三年です」正確には、りそなと暮らし始めてから三年です。
[p]
[voice storage="data1/ボイス/v_lun0012.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代。この子、意外と長く勤めてるじゃないか。好きなブランドは？」
[p]
[voice storage="data11/ボイス/v_asa0013.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「Ｊ・Ｐ・スタンレーです」
[p]
[voice storage="data1/ボイス/v_lun0013.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ当然か。私の容貌を見てどう思ったか聞きたい」
[p]
[voice storage="data11/ボイス/v_asa0014.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お綺麗だと思いました」
[p]
[voice storage="data1/ボイス/v_lun0014.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「引かなかったか？」
[p]
[voice storage="data11/ボイス/v_asa0015.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……あ。私は海外での暮らしが長かったので、肌色、髪色の様々には慣れていました。ヨーロッパ、北米、南米、中東、ロシア、東南アジアで過ごした経験があります」
[p]
[voice storage="data1/ボイス/v_lun0015.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう、かなりいいな。瞳の色は」
[p]
[voice storage="data11/ボイス/v_asa0016.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お綺麗だと思いました。初めて見る瞳の色なので、少し驚きましたが」
[p]
[voice storage="data1/ボイス/v_lun0016.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「過去に私と同じ髪色、瞳の色の人間と会ったことがあったか？」
[p]
[voice storage="data11/ボイス/v_asa0017.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。その人の瞳の色は青でした。とても良い人でした」
[p]
[cm]
[voice storage="data1/ボイス/v_lun0017.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん」
[p]
[msgshow]
[image layer=0 page=back storage="data2/画像/ev/lun01b.png"]
それまで淡々と言葉を発していた唇が、ようやく感情らしきものを見せてくれた。
[p]
[voice storage="data1/ボイス/v_lun0018.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代。私はやっぱり彼女がいい。どう思う？」
[p]
[voice storage="data1/ボイス/v_yat0017.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「個人的には賛成しかねます。ですがお嬢様の中ではほぼ決定のようですね」
[p]
[voice storage="data1/ボイス/v_lun0019a.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのつもりだ。小倉さん、最後の質問だ。君は私を主人だと呼べるか？」
[p]
[voice storage="data11/ボイス/v_asa0018.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「主人、ですか？」
[p]
[voice storage="data1/ボイス/v_lun0020.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いま目の前にいる私を主人と呼べるかと聞いている」
[p]
[voice storage="data11/ボイス/v_asa0019.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……はい。どうかあなたの下でお仕えさせてください、桜小路ルナ様」
[p]
[voice storage="data1/ボイス/v_lun0021.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ではこれから下の名前で呼ぶ。よろしく、朝日」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg08a.png"]
[position layer=1 page=fore left=390 top=740]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[position layer=2 page=fore left=890 top=740]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[layopt layer=3 page=fore visible=false]
どうやら僕は面接に合格したみたいだ。自分でも嘘みたいだと思うけど、必要としてもらえるのはとても嬉しいことだ。
[p]
[voice storage="data1/ボイス/v_lun0022.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただまあ――正直に言ってしまえば、私の身の回りの世話を最低限できそうな人なら誰でも良かったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_02.png"]
あれ、残念。まだ僕という個人が認められたわけじゃないみたいだ。
[p]
[voice storage="data1/ボイス/v_lun0023.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そこそこ愉快な奴だったのは嬉しい誤算だが、目玉焼きを半熟で作ること以外で、君に期待していることは何も無い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[voice storage="data11/ボイス/v_asa0020.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「畏まりました。料理でしたら大抵のものはご用意できるはずです」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
料理は国、地域を問わず、巡った全ての国で叩きこまれた。人間の基本は食だ。
[p]
[voice storage="data1/ボイス/v_lun0024.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それと君の事情は聞いている。私の元で働きたいのではなく、スタンレーの学校に入りたいのだろう？　するべきことをきちんとこなしてくれれば、私は君に干渉しない。お互いに上手くやっていこう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[voice storage="data11/ボイス/v_asa0021.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。お嬢様がそう仰るのでしたら、お言葉に従います」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0025.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「よし。それじゃ後は八千代に任せる。いくら性格が気に入っても、服飾の知識と技術がなければ雇うつもりはないからな。彼女の試験は厳しいが、また会えることを期待してる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa0022.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、理解できているつもりでおります。ですが、一つだけ質問をよろしいでしょうか」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0026.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_05.png"]
「私の言ったことが理解できてないな」とでも言いたげな、ムッとした声の調子だった。りそなも気難しいけどさすがはその友人。心が狭い。
[p]
[voice storage="data11/ボイス/v_asa0023.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なぜお嬢様のお世話をするのが山吹さんではないのでしょうか。先ほどから話していても、山吹さんはルナ様の側がお好きなようですが」
[p]
[voice storage="data1/ボイス/v_lun0027.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……人事についてか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[voice storage="data1/ボイス/v_yat0018.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ん？　雇い主の決めたことに疑問を挟むとは、メイドとして好ましくありませんよ？　私たちは言われた通りの配置で、出来る限りの仕事を精一杯こなせば良いのです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa0024.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0028.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、いい。私が答える」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[voice storage="data1/ボイス/v_lun0029.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代に不足があったわけではないし、私としても彼女を選べれば言うことはなかった。だが八千代はスタンレーから講師として学校に誘われているんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_02.png"]
[voice storage="data11/ボイス/v_asa0025.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「講師として！」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[playse storage="data5/効果音/se814.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0030.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そう。八千代はスタンレーの学生時代の同級生で、その才能を周囲に認められていたそうだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[voice storage="data1/ボイス/v_lun0031.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「日本人として、優秀なデザイナーになれる素質を持っていたと聞いた。私にデザインの勉強を教えてくれたのも八千代だ。ただ――」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
[eval exp='Q.declare(Q, "l", "int", "#TermPageEnable")']
[voice storage="data1/ボイス/v_yat0019.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「お嬢様」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_06.png"]
会話の途中で、山吹さんが言葉を遮った。ここへ来てからそれほど時間は経ってないけど、彼女が主人の邪魔をするなんてよっぽどのことだとわかる。だけどルナ様は首を横に振った。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun0032.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が八千代を自慢したいんだ。邪魔をするな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
ルナ様にそう言われて、山吹さんは打つ手がなくなった。
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_08.png"]
[voice storage="data1/ボイス/v_lun0033a.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「話を続けるぞ――八千代は、家庭の経済事情から、卒業後にまで自分の夢を追えなかった。その辺の話は省くぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[voice storage="data1/ボイス/v_lun0034.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そして、八千代はこうして私に仕えている。だがそのことを聞きつけたスタンレーは、彼女の才能を少しでも生かしたかった。しかし八千代の性格上、直接交渉しても無理だというのもわかっていた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
[voice storage="data1/ボイス/v_lun0035.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから私に交渉してきた。スタンレーは引き抜きの代償として、中々に高額の条件を提示してきた。だが金は必要ない。私はその条件を突っぱねた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[voice storage="data1/ボイス/v_lun0036.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そして八千代に相談もせず、私をスタンレーの学校の生徒とすること、そして私が入ることになる教室の講師とすることを条件に許可を出した」
[p]
[voice storage="data1/ボイス/v_lun0037.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何故なら、私は八千代にデザインの勉強を教えてもらうのが大好きだからだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[voice storage="data1/ボイス/v_lun0038.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちょうど進学の時期だったしな。金儲けにも飽きたし、デザインの勉強を始めるのに、ちょうど時期が良かったんだ。以上、八千代が再び服飾の仕事に関われて嬉しそうな顔をしていたの巻　～完～」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_09.png"]
[voice storage="data1/ボイス/v_yat0020.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「もうお許しください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_06.png"]
[voice storage="data1/ボイス/v_lun0039.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちなみに今後の予定では、私がデザイナーとして起業する際に八千代を取り戻そうとして、契約違反云々でスタンレーと一悶着ある予定なんだ。八千代が私とスタンレーのどちらを選ぶか楽しみだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_09.png"]
[voice storage="data1/ボイス/v_yat0021.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ごめんなさい。私が自分の知らない内に粗相をしていたなら謝ります。もうほんと許してください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_18.png"]
山吹さん顔真っ赤だ。意外とかわいい人なんだな。良かった。未経験のまま入学して保護者の介添えが必要な生徒と違い、ルナ様は一人でも授業に付いていける人だ。と、りそなから聞いた。その人が付き人を必要とする理由が気になってたんだ。その理由が、居なくなる山吹さんに気を使わせないため、形だけでも後任の人間が必要だったんだとわかった。身の回りの世話をさせたいだけなら、学校に通わせる必要はない。
[p]
[voice storage="data11/ボイス/v_asa0026.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます。私がお二人のお役に立ちたいと思うために、充分な説明をいただきました」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0027.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「自分の都合もあるのですけど、ルナ様のお側、山吹さんの下で仕えることに意欲が湧いてきました。ルナ様が学校へ通うことになる三年の間、どうか身の回りのお世話をお任せください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_03.png"]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0040.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうか、わかった、よろしく。それじゃ今度こそ出ていけ。私はデザイン画を描きたいんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
[voice storage="data11/ボイス/v_asa0028.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「承知いたしました」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0022.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「……失礼いたします」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_08.png"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg06a.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se235.ogg" channel="1"]
そっか、ルナ様は気難しいけどいい人なんだ。少しほっとした。この屋敷の中の雰囲気も、彼女と話す前と後じゃ違う。あの綺麗な人の住む家だと思うと、空気の柔らかさに変化を覚える。今回は理由があって使用人という形だけど、いち友人としてルナ様と接してみたくなった。それができるのは、早くても三年後になるけど。
[p]
[voice storage="data1/ボイス/v_yat0023.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉朝日さん」
[p]
[layopt layer=1 page=fore visible=false]
[stopse channel="1"]
その時、目の前の背中から発せられている禍々しいオーラに気付いた。というよりも、どうして今まで気付かなかったんだろう。
[p]
[voice storage="data1/ボイス/v_yat0024.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「それでは、服飾の腕を見たいので一緒に来てください」
[p]
[position layer=1 page=fore left=640 top=740]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0029.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。お手柔らかにお願いいたします……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0025.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「承りました。それでは早速、移動しましょう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
山吹さんに連れられて、僕はこの広い屋敷の中をとことこと歩いた。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_yat0026.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「…………」
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data11/ボイス/v_asa0030.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0027.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「あ、そうだ」
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data11/ボイス/v_asa0031.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0028.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「自分だけ過去話をされて少々戸惑いました。お嬢様へのささやかな反抗として、彼女の昔話などもしましょうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0032.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0029.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さんはお嬢様と話して、最初はどのような印象を受けましたか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0033.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「外見に驚きました。先ほども言いましたが、その、綺麗な方だなと」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0030.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ありがとうございます。他にはありませんでしたか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0034.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「色々と変わった方だなと……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0031.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「話し方などは？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0035.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええと……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0032.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「正直に答えてみてください。最初に思いついた言葉でいいんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0036.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なぜあのように刺のある話し方をされるのかなと」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0033.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「正直に答えてくれてありがとうございます。小倉さんの受けた印象は間違っていないんです。お嬢様はあえて偉そうに振る舞っているのですから」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data1/ボイス/v_yat0034.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「先ほどの短いやり取りの中でも感じたと思いますが、お嬢様はご自分の気分に対して遠慮をしません。うっかり機嫌が悪ければ、言葉が辛辣になることが多々あります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0037.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[voice storage="data1/ボイス/v_yat0035.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ですがどうか、彼女の話し方、態度に辛抱強く接してあげてください。ここまでの面接者で、お嬢様の性格と外見の両方に抵抗のなかった人は小倉さんが初めてなんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0038.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0036.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「お嬢様は身の回りの世話ができればそれでいいと仰られていましたが、本当はそこに至る人すらいなかったんです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0037.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「私が服飾の実技を見る人は初めてですよ。それだけでも良かったと思っています。ええ、私も第一印象さえ悪くなければ、ぜひにとお願いしたいほどなのですが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0039.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「も、申し訳ありません」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
厳しい。ちょっと持ちあげてもらっていたと思った矢先に落とされた。
[p]
[voice storage="data1/ボイス/v_yat0038.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「お嬢様は形だけの付き人がいればそれでいい、と思っておられるようですが、形ばかりでも三年間は共に生活をすることになります」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data1/ボイス/v_yat0039.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「給料、服飾の勉強をする環境は充分なものを用意します。あとは、どうか仲良くしてあげてください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0040.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0040.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「即答ですね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0041.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私も今までに友人と呼べる人が周りにいなかったんです。仲良くしていただけるなら、自分から一歩でも二歩でも近付いていきたいと思います」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
目的はジャンの学校へ入ることだけど、他にも面白いことが待ってるなら、めいっぱい楽しんだ方がいいに決まってる。
[p]
[voice storage="data11/ボイス/v_asa0042.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「よろしくお願いします」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
深々と頭を下げたのは、新しい自分に出会えそうだったから。まだ男としても気付かれてないみたいだし。なんとかなるなる。
[p]
[voice storage="data1/ボイス/v_yat0040a.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ま、それも服飾の腕がまるでなければ、今日一日でさようならなんですけどね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
厳しい……。
[p]
[stopbgm]
[playse storage="data5/効果音/se146.ogg" channel="1"]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[stopse channel="1"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[layopt layer=1 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C03_01A.ks" target="*MAIN"]
