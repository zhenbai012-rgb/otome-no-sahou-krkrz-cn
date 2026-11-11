; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"水餃子のキス\"|\"１０月中旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L11_01A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="bg/月切り替わり画面_10月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg31a.png"]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_yat3155.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「妙な噂を耳にしたんです」
[p]
[playbgm storage="data1/音楽/bgm13.ogg"]
[voice storage="data1/ボイス/v_lun3918.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう」朝食前。他のお嬢様方より先にダイニングへ来ていた僕とルナ様を捕まえて、八千代さんはそう切りだした。
[p]
[voice storage="data1/ボイス/v_lun3919.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代。他人の噂なんて気にしても無駄だ。我々を取りまく社会は常に目まぐるしく動いている。必要な情報を自分で得る環境を作ることが肝心だ。どう思う朝日」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data11/ボイス/v_asa3028.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、ルナ様の仰ることが正しいと思います。それでどのような噂だったんですか、八千代さん」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_lun3920.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は。コウモリだって手の平を返すまでにもう少し時間を置くだろう。今日の朝日は反抗的だな。えい、脇をつっついてやれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_08.png"]
[voice storage="data11/ボイス/v_asa3029.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わ、脇は駄目です。お許しください、ルナ様。くすぐったいです」
[p]
[fx kind="effect" motion="左右"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se103.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3921.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ハハハ朝日はかわいいなあ。ほらほら、私の手の届かないところへ逃げるなよ。これは命令だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_yat3156.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ルナ様と小倉さんが、友人というか、主従の枠を超えて仲が良いと聞きました」
[p]
[cm]
[layopt layer=0 page=back visible=false]
[playse storage="data5/効果音/se138.ogg" channel="1"]
僕たちは沈黙した。ルナ様にしては珍しく、小さく唸りながら次の対応に困っているように見えた。
[p]
[voice storage="data1/ボイス/v_lun3922.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代、君はいつからそんな荒唐無稽な噂を信じるようになった。私と朝日の性別を言ってみろ」
[p]
[layopt layer=0 page=back visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_yat3157.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はい、女性です。だからこそ、万が一の間違いがあってはいけないと確かめているんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_lun3923.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「女子校にはその手の噂が付き物らしい。まさか自分がその対象になるとは思わなかったが、彼女たちも夢見がちなお年頃だからな。八千代も広い心で受け流してやれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_yat3158.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「私は恐れながらルナ様を実の妹よりも肉親のように思っています」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_lun3924.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それは知っている。八千代が私を実の娘のように大切にしてくれていることは感謝している」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_yat3159.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「私はまだ２０代です。肉親同然のひとが、真っ当な恋愛の道を踏みはずそうとしているのに、放置できるわけがないでしょう。小倉さんも……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data11/ボイス/v_asa3030.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_yat3160.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「まさか最初から、そのつもりでお嬢様に近付いたわけではありませんよね？　だとすれば、学校はともかく、屋敷でのお嬢様付きの役目を他の者に……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_lun3925.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代、待て。わかった認める」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[cm]
[layopt layer=0 page=back visible=false]
[playse storage="data5/効果音/se138.ogg" channel="1"]
びっ
[p]
[font size="36:36"]
[voice storage="data1/ボイス/v_lun3926.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「確かに私は朝日を特別気に入ってる。恋愛感情とまでは言わないが」
[p]
[font size="24:24"]
[layopt layer=0 page=back visible=false]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
くりしたあああああ。「認める」なんて言うから「朝日を恋人にしたいと思ってる」とでも言いだすのかと期待した。だけどそう言われたら、僕は八千代さんの前で「恋人です」と認められるのかな。もちろんルナ様が勇気を出してくれたら、その気持ちには応えるつもりだけど、付き人を解任されるのは少し困る。
[p]
[voice storage="data1/ボイス/v_yat3161.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「目に掛けることが悪いと言っているのではありません。その、恋愛……にまで発展するのはよくないと言っているだけです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_yat3162.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「恋愛をするなら男性を選んでください。その方面にまるで初心なお嬢様が健全な恋をなさるのでしたら――」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun3927.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自分は関係ないような言い方をしているが、八千代から恋愛方面の話はとんと聞いたことがない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_yat3163.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「――初心なお嬢様が健全な恋をなさるのでしたら、たとえ初心な私でも全身全霊を賭けて応援いたします」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_lun3928.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ全力で恋愛に反対されるよりは、応援すると言ってもらえた方がマシだな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
ふう、と軽い息を吐いたルナ様は、横目でちらりと僕の顔を窺った。
[p]
[voice storage="data1/ボイス/v_lun3929.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日のことなら安心していい、美しいものを愛でているまでだ。今の季節で言えば可憐なコスモスに触れたくなるような感覚だ。コスモスの花言葉は少女の純潔、誰が手折るような真似をするか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_yat3164.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はあ、そうですか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_lun3930.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうなんだ。もう少し私を信じろ。朝日のことは心から信頼している。だがそれと恋愛は別物だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_yat3165.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はあ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
明らかに信じていない目と返事だった。だって実際、当事者の僕だってルナ様に愛されてると思っているから。
[p]
[voice storage="data1/ボイス/v_lun3931.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ときに八千代――」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_yat3166.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はい？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_lun3932.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「自分で言うのもなんだが、私はこの先、一生恋愛なんて知らずに生きていくものだと思っていた。心から興味がなかったしな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_lun3933.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「仮にだが、そんな私が恋愛感情を知ったとすれば、相手が倍の年齢だろうとゲイだろうと、獣だろうと触手だろうとただの絵だろうと、まあその、ん、んんッ……ど、同性でも、喜ぶびっ。喜ぶべきことじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_yat3167.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「喜べません。あとおかしなところで噛まないでください。疑いが強まります。それと、倍の年齢だろうと結婚はできますが、同性婚は我が国において認められていません。子どももできませんし」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_lun3934.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「違う、いま現在においての話だ。たとえ不条理な出来事に起因しているとしても、欠けていた感覚が目覚めるなら、それは大変貴重な体験じゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_yat3168.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「普通の男性を選んでください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_1_0_02.png"]
[voice storage="data1/ボイス/v_lun3935.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「フン、話は平行線だな。八千代がこんなにわからず屋だとは思わなかった、感情的になり過ぎるあまり、意固地になって話が通じなくなっているじゃないか。もういい、この話はお預けだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
ルナ様は強引に話を預けた。預けたというより、棚の上へうっちゃった。
[p]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se820.ogg" channel="1"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[stopbgm]
[stopse channel="1"]
[playbgm storage="data1/音楽/bgm50.ogg"]
そんなことが朝にあったから、今まで気になっていたことを聞いてみることにした。次はファッションプランニングの講義の時間だ。少し出遅れたせいで、教室からホールへの移動は二人きり。
[p]
[layopt layer=1 page=fore visible=false]
質問をするのにちょうどいい。歩いているルナ様の背後から問いかけた。
[p]
[voice storage="data11/ボイス/v_asa3031.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3936.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3032.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「以前から気になっていたのですが、ルナ様は八千代さんから注意されれば受けいれるのですね」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3937.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その言い方だと、私がひとの注意をまるで受けいれない女みたいだな。正しい意見を受けれいるだけの目と耳は持っているつもりだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_lun3938.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それで、どうして藪から棒に八千代の話を始めた？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3033.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は、八千代さんのことを随分と信頼されているなと」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3939.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
ルナ様の足がぴたりと止まった。不思議そうに僕の顔を見上げてる。しばらくして、歩きながら話すことでもないと思ったのか、僕の正面に体を向けてうんうんと何度か頷いた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_lun3940.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代が側にいてくれた頃は、私が一番荒んでいた時期だったからな。悪態も[ruby text="つ"]吐[/ruby]いたし、棘も刺した」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_lun3941.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それでも離れずに辛抱強く我慢して、そんな私を宥めたりせず、叱って育ててくれたんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_lun3942.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「最初のお付きと別れてから何度かメイドが変わったが、どのひとも私を懐柔しようとして失敗し、一ヵ月ももたなかったんだ。罵詈雑言を飛ばしていたのは私だから、彼女たちを責めるつもりは毛頭ないが」
[p]
[voice storage="data1/ボイス/v_lun3943.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「逆に八千代は最初からうるさくて、だからこちらも一番毒づいたのに、結局は彼女が最後まで側に残ってくれた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_lun3944.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「こんなひともいるんだなと思ったから、それまで否定していた、ひとと接することを見直したんだ。そんな経験があって、今でも彼女の説教には感謝してる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3034.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なるほど、よく理解できました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
一番辛いときに側にいてくれたなら、八千代さんを信頼するのも当然だ。むしろ、そのときに彼女がいてくれなかったら、今頃ルナ様はどうなっていたんだろう。ルナ様が八千代さんのため、服飾に関わる仕事への許可を出したのは聞いていた。この二人の間には年月分の積み重ねがあるんだ。
[p]
[voice storage="data1/ボイス/v_lun3945.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ま、感謝しているとはいえ、私が同性愛者などと馬鹿なことを言われては困るが……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_lun3946.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「で、何故いまそんなことを聞いた？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3035.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？　あ、突然というわけでもないんです。以前から気になっていて」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3947.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「嫉妬か？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3036.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3948.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ジェラったのか？　私と八千代の間には入りこめないと考えて悔しかったのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_lun3949.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「安心しろ。八千代とは本人も言っていた通り家族的な親愛の情で繋がっているが、君との関係は八千代のそれとは全く違う。彼女が年上で、君が同年代というのも大きい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3037.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……ありがとうございます。でも、嫉妬なんてことは……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3950.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そういえば大人しい朝日が、以前から八千代にだけは対抗心を持っていたな。一緒にいた時間という絶対的な数字には勝てず、悔しかったのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_lun3951.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そう拗ねるな。八千代には悪いが、今は君が私の一番側にいるじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3038.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、そんな、嫉妬はしてません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3952.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は朝日が妬いてくれた方が嬉しい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
そこまで素直に言われると、事実を認めようとしない自分が恥ずかしくなる。
[p]
[voice storage="data11/ボイス/v_asa3039.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……はい。八千代さんには勝てないのかな、と少し心配になりました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3953.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「普段は、瑞穂だったり、ユーシェだったり、私の方が妬かされてばかりだからな。少し気分がいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
周りに誰もいないせいか、ルナ様が僕の手に触れてくれた。もうなんだか、とても恥ずかしい。
[p]
[voice storage="data11/ボイス/v_asa3040.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3954.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3041.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お気遣いありがとうございます。お陰で少し自信が付きました。これからもルナ様から大切にされるよう、努力いたします」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3955.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「服飾の勉強さえ怠らなければ、君自身はそのままでもいいのに。努力する必要なんてないぞ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3042.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、もっとルナ様のお気に入りでいたいです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
急にルナ様がぷいとそっぽを向いた。照れてくれたのかな？
[p]
[voice storage="data11/ボイス/v_asa3043.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……私の質問で時間をとらせてしまいました。すぐに授業が始まります、ホールへ急ぎましょう」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3956.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あー……あそこ、懐かしいな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3044.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
あそこ？　って、どこ？
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[position layer=11 page=fore left=0 top=720]
[image layer=11 page=fore storage="data2/画像/bg/bg12f.png"]
ルナ様の視線の先を追ってみると、いつか渡った隣の棟への連絡通路があった。懐かしいって、最近渡ったばかりだけど……あ、最近と言っても、文化祭のときだからもう一ヵ月も前だ。
[p]
[cm]
[position layer=11 page=fore left=0 top=360]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[cm]
[layopt layer=11 page=fore visible=false]
でもどうして急に？
[p]
[voice storage="data1/ボイス/v_lun3957.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちょっと寄っていこうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3045.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「……は？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3958.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから。懐かしいじゃないか、ちょっと向こうの棟の教室へ寄っていこう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3046.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は！？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
意味がわからないので聞きかえしてしまった。だけどルナ様は、僕の態度がいかにも不服そうに口を尖らせていた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3047.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「寄っていく？　寄っていくって単語おかしくないですか。だってこれから授業なんですよ？」
[p]
[voice storage="data1/ボイス/v_lun3959.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「同じ学院内の空き教室へ入ろうと言っているだけじゃないか。そんなに驚くこともないだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3048.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「驚きますよ。私普通です。どうして始業時間が迫っているのに、誰もいない空き教室へ行かないといけないんですか、しかも理由もなく」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3960.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「理由ならある、私が行きたいと言っている。君の主人は誰だ？　いつから私に反論できる立場になった？　私に行くと決めた場所があれば、君はなにを差しおいても同行するべきじゃないのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3049.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だ、駄目です。八千代さんなら絶対に止めます。だから私もルナ様をお止めします」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3961.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が私を止めるのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[fx kind="effect" motion="縦揺れ" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3050.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わっ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ぐんと襟を引っぱられた。そんなに力はないけど、逆らうわけにもいかずに、僕は腰を曲げてルナ様に顔を近付けた。
[p]
[voice storage="data11/ボイス/v_asa3051.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だ、駄目です、授業をさぼるなんて」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3962.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さぼるんじゃない、教室へ入るのがちょっぴり遅れるだけだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3052.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私も八千代さんに負けられません。相手がルナ様であろうと、駄目なことは駄目だと言います」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3963.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
今度は顔の両側を掴まれた。ぐいと引かれ、ルナ様の顔が目前まで迫る。
[p]
[voice storage="data11/ボイス/v_asa3053.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だ、駄目で――」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3964.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「八千代を気取るのは百年早い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3054.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3965.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の我儘を聞いてくれないと、嫉妬したことを八千代にチクる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3055.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「困ります」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
八千代さんから「私はそういうのいいです」「小倉さんの方が信頼されていますよ」「やっぱり問題のある関係ですか」と、どのパターンでも相手にもされないことが容易に想像できる。それに気を使われると今後の人間関係に関わるし。僕はルナ様に屈し、彼女と共に連絡通路を渡った。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg19f.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[playbgm storage="data1/音楽/bgm01.ogg"]
[voice storage="data1/ボイス/v_lun3966.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「こっちの教室は本当に使ってないんだな。文化祭の日のままだ」
[p]
[voice storage="data11/ボイス/v_asa3056.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3967.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君が立っていたのはその辺りだと思う。私は窓際だから、この辺かな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3057.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ルナ様に屈しはしたものの、僕はまだ主人を諫められなかった自分に反省していた。そんな風に軽く落ちこんでいる僕を見て、ルナ様は少し困ったように眉を釣りあげた。
[p]
[voice storage="data1/ボイス/v_lun3968.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そんなに落ちこむな。君は私の我儘に振りまわされただけだからいいじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3058.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「次はがんばります」
[p]
[voice storage="data1/ボイス/v_lun3969.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今は付き人としての使命感に燃えなくていい。昔の朝日は、もっと素直に私の言うことをはいはいと聞いてくれてたのに……嫉妬は女を変えてしまうものなのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
恋愛の哲学らしい言葉を口にしつつ、ルナ様はさめざめと悲しんだ。でもごめんなさい、嫉妬はしましたが僕は男です。
[p]
[voice storage="data1/ボイス/v_lun3970.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかった、降参だ。次また同じような状況があれば、君の注意を受けいれる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3059.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本当ですか？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
落ちこんでたらルナ様が折れてくれた。ありがとうございます、お優しいルナ様。
[p]
[voice storage="data1/ボイス/v_lun3971.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だから今だけは甘やかすように。せっかく学院内で二人きりなんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3060.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3972.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の部屋やアトリエならともかく、屋敷の外へ出て二人きりなんて機会はそうそうないだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3061.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[voice storage="data1/ボイス/v_lun3973.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「嫉妬した君が愛しかったんだ。どうしても愛でてやりたくなった」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
えっ。
[p]
[playse storage="data5/効果音/se134.ogg" channel="1"]
ルナ様が二人きりになりたくて、僕を人気のない場所へ連れてきた？　それってつまり……。
[p]
[voice storage="data1/ボイス/v_lun3974.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「勘違いするな。不純な行いを求めてるわけじゃない。私は純潔の関係を望む」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
純潔と言われても、どこまでを指して純潔というのでしょうか。もう唇を重ねてしまっているのに。
[p]
[voice storage="data1/ボイス/v_lun3975.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「愛しいと感じた君を美術品に触れるのと同じ感覚で愛でたいと思っただけだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa3062.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「美術品とまでルナ様から言われると、さすがに照れてしまいますね」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
最近は「なんで？　男だから、女性として見られて照れちゃ駄目」という疑問もなくなってきた。この格好を受けいれたわけじゃないけど、ルナ様に愛されるなら今の自分も嫌いじゃない。愛される……でも、自分からそれを求めてしまうのは、男として、元の自分として、ぎりぎりの一線だという気もする。このままだと、小倉朝日の存在が大きくなりすぎてしまいそうだ。
[p]
[voice storage="data1/ボイス/v_lun3976.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3063.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3977.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「手を握っていいか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
ルナ様はずるい。僕が頷いたときには、三本の指を握ってしまっている。事後承諾だ。だけど胸がときめくばかりで、全く拒否する気が起こらない。もっとルナ様に愛でて欲しい。誰よりも愛されたい。
[p]
[voice storage="data11/ボイス/v_asa3064.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3978.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうした？　唇をまごつかせて、何か言いたいことがありそうだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3065.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、その。どうすれば良いものかと」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3979.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「どうすればいいもないだろう。喋るなとは言ってない。思ったことを言えばいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3066.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですが、口に出しづらく」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3980.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いつもの朝日に戻ったな。そのくらい従順だと嬉しい。私はひねくれ者だからな。注意されると、正しいことでも反発したくなるんだ。逆に君が健気だと、こちらも素直になれる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3067.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3981.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それで？　思っていることはまだ言えないのか？　私は君が何をどうしたくて迷っているのか知りたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3068.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですが」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3982.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「仕方ないな。私が一押ししてやろう。そうすれば言えるな？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
手を強く握られた。この時点で、今から発せられるルナ様の言葉に逆らえないことを悟った。
[p]
[voice storage="data1/ボイス/v_lun3983.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「求めろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3069.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私を愛でてください」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
求めてしまった。ルナ様の命令とはいえ、小倉朝日として。少なくとも今は男に戻れない。たとえ約束を早めて、僕の秘密をいま告白しろと言われても、この時間だけは小倉朝日でいたい。そうしないとルナ様から愛でてもらえないとすればこのままがいい。絶対強者のルナ様から好きに扱ってもらうのも……あ、あれ？
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
よく見れば、ルナ様はルナ様で、どこかあらぬ方角へ目を逸らしていた。
[p]
[voice storage="data1/ボイス/v_lun3984.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それでは」
[p]
[voice storage="data11/ボイス/v_asa3070.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3985.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私を抱きしめろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3071.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええええええ」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3986.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「何故そこで驚く！　愛でてほしいと言ったのは朝日の方じゃないか。私は悪くない。不純じゃない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3072.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ままままるで、私だけが不純のような」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3987.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「文化祭の日、今いるこの場で私を思いきり抱きしめてきたのは誰だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3073.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、私です」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
返す言葉もありません。あの日はひたすらに愛しいと思いました。
[p]
[voice storage="data11/ボイス/v_asa3074.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ただあの、愛でるという表現だったので、てっきりルナ様の方からぐいぐい押せ押せでくるのかと」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3988.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「黙れ、うるさい、痴女か。というよりだな、私の方が背が高ければそれでもいいんだが、その」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
あ、ルナ様から抱きしめてもらうと、しがみついてるみたいになってしまうんですね。わかりました。これ以上言わせては主人に恥をかかせることになりますので、失礼いたします。言葉には出せないそんなことを思いながら、僕はルナ様の後頭部へ手を回した。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3075.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「このような感じで良いでしょうか」
[p]
[voice storage="data1/ボイス/v_lun3989.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
改めて抱きしめると、その体の小ささがよくわかる。僕は決して男の中では身長が高い方じゃないのに、ルナ様の額が当たるのは僕の胸だ。
[p]
[voice storage="data1/ボイス/v_lun3990.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「文化祭のときよりも力が弱いな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3076.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの日は気を遣っている余裕がなかったので、ルナ様の苦しさも考えずに力いっぱい抱きしめたんです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3991.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「苦しくないから、もっと強くてもいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3077.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
言われるがままに強く抱きしめてみる。彼女の速い鼓動が伝わってくるほど、自分の動悸も伝わっていそうで、とても怖い。
[p]
[playse storage="data5/効果音/se122.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun3992.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、いいな。このくらい強く抱きしめられた方がいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3078.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ルナ様が自分の腕の中にいると思うと、私も胸が高鳴って、触れているだけで気持ちいいです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3993.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私も気持ちいい。ただ想像以上に何も見えない。文化祭のときもこんな景色だったのか思いだせない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3079.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの時は私も夢中だったので……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3994.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日の顔が見たい。悪いが、少し前屈みになってもらってもいいか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa3080.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
少し膝を落として、顔の位置を近付ける。お互いがその気になれば、見つめあってしまいそうだ。そうなったら、きっと僕たちは抑えきれない。それがわかっているのか、僕もルナ様も目を合わせることだけは避けている。
[p]
[voice storage="data1/ボイス/v_lun3995.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さ、さすがにこの距離だと、多少は恥ずかしくなってくるな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3081.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい。ここまで顔が近いと、その、ルナ様の息が温かくて」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3996.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「温かいだけなら良かった、君の息は熱い」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3082.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。自覚できるほど体が熱いです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3997.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「これはあくまで主従の親愛の情を示しているだけだぞ？　何を熱くなっているんだ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3083.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません。ルナ様が愛しいので」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3998.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私も愛しいが、君ほど不純じゃない。女性同士でこれ以上の関係は求めない。ところでそれはそれとして、もっと強く抱きしめていい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
あまりに意地の悪いルナ様の言葉に、従順だった小倉朝日も顔の熱さ程度には反撃をしたくなった。
[p]
[voice storage="data11/ボイス/v_asa3084.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun3999.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3085.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は、気付かれてないようですが」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4000.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が？　何に気付いてない？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3086.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「お身体のことなので、今まで口にしては申し訳ないかと思い、黙っていました。ですが、今後のためにお伝えいたします」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4001.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君なら身体のことだろうと遠慮しなくていいが。それで、私が？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3087.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、ルナ様は。その肌が白く、透きとおるように美しいため、興奮をすると、その熱量が如実に顔へ出てしまうんです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4002.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「は……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3088.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「恐らく傍から見れば、私よりも、その瞳よりも、ルナ様の肌は赤くなっています」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4003.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はあっ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3089.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様こそ、最初からどうしようもないほど熱くなっているんです」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4004.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うわあああ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
腕の中から、ルナ様の悲鳴が聞こえてきた。大きな声ではなく、羞恥の中へ溶けるような、半液体の声だ。あまりの羞恥に耐えられなかったのかもしれない。ルナ様の体の重さが増した。僕が支えなければ、崩れおちているかもしれない。だけどそれも仕方ない。本人は隠していたつもりでも、今まで羞恥を覚える度に、周囲には伝わっていたと宣告されたようなものなのだから。それこそ過去にまで遡って。
[p]
[voice storage="data1/ボイス/v_lun4005.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うっ、くうっ、くうう～っ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
ああ。ルナ様が、恥ずかしさに耐えきれず唇を噛んでいる。なんて愛らしい。
[p]
[voice storage="data11/ボイス/v_asa3090.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4006.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ……！？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3091.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そのお気持ちをお察しいたします」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4007.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君には無理だ。この羞恥は過去最大のものだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3092.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「気の毒に思います。でも、だからこそ、ルナ様をとても愛しいと思います」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
愛しくなって頬ずりした。
[p]
[fx kind="effect" motion="頷き２"]
[voice storage="data1/ボイス/v_lun4008.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「くッ……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
だけどその行為は挑発として受けとられたみたいだ。
[p]
[voice storage="data1/ボイス/v_lun4009.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わ、私だけは……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3093.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4010.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私だけはずるい！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3094.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4011.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は、私の気持ちを察したと言ったな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3095.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。感情を隠したがるルナ様が、よりにもよって羞恥の度合いのわかりやすい体質であることは、とても気の毒に思います」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4012.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「じゃあいま私がどれほど恥ずかしい思いをしているかもわかるな？」
[p]
[voice storage="data11/ボイス/v_asa3096.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。大体は」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4013.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それなら同じ目にあってもらいたい。今すぐ目を閉じろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3097.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
ルナ様の狙いはぴたりと当たった。僕はみるみる自分の顔に、全身で一番熱い血液が集中していくのを感じた。
[p]
[voice storage="data11/ボイス/v_asa3098.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えええええええええええ」
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4014.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なにを驚いているんだ！　勘違いするな！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3099.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「勘違いするなと言われましても、目お閉じろとゆうことわ」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4015.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「目を閉じるだけだろう。何を想像しているんだ、何もしない！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3100.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でででですが、それなら目を閉じる必要もないのでは？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4016.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今は恥ずかしくて君の顔がまっすぐに見られない。その顔を正面から見たいだけだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3101.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
僕もルナ様と目を合わせられないから、言いたいことはわかるけど。じゃあ本当に何もしないのかな。でもこっちが見えないのに、相手からは見られてると自覚できるのは、それだけで相当恥ずかしい……。
[p]
[voice storage="data11/ボイス/v_asa3102.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、嫌ではないのですが、心の準備ができないというか。恥ずかしくて無理です」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4017.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は私の命令に逆らえるのか。今回は命令だ。羞恥のど真ん中で溺れさせられた私の気持ちを君も味わえ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3103.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは私の責任と全く関係ありません……ただの八つ当たりです……いえ八つ当たりですらないです……ただの流れ弾です……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4018.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うるさい。真実を教えてくれたことには感謝するが、世の中はときとして親切が大きなしっぺ返しに化けることもままあるんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data1/ボイス/v_lun4019.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「……さあ、もう一度言うぞ。命令だ、目を閉じろ。いいか絶対開けるな。目蓋を開いたら、一度解雇して、私が寂しくなるまで帰ってくることを許さない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_2_09.png"]
[voice storage="data11/ボイス/v_asa3104.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。わかりました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
これは求められているんだから喜ぶべきことだ。僕の顔を見たいと言ってくれているんだから。ただ「もしかしたら」という期待が拭いきれない。ルナ様がしばらく見ている内に、愛しいと感じてキスまでされたらどうしよう。頭が真っ白になるかもしれない。興奮のせいで張りさけそうな心臓を抑えつけながら、僕は好きなひとの前で目を閉じた。
[p]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun07d.png"]
[layopt layer=1 page=fore visible=false]
[playbgm storage="data1/音楽/bgm42.ogg"]
そして一秒後にあっさり裏切られた。
[p]
[cm]
これはキスだ。絶対キスしてる。あの日の柔らかい感触と同じ。間接キスなんてものじゃない。明らかなキスだ。頭は真っ白にならなかった。だけどひたすらに羞恥と高揚と切なさが理性を押しつぶした。
[p]
[voice storage="data11/ボイス/v_asa3105.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んんん――っ！」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[facehide]
[voice storage="data1/ボイス/v_lun4020.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んっ、む……ぷはっ。ふう……いいか、絶対に目を開けては駄目だ。これからもっとするつもりなんだ」何を！？
[p]
[font size="36:36"]
[playse storage="data5/効果音/se811.ogg" channel="1"]
呼吸をしているのも辛い。それほど息が熱い。もう呼吸をしているのが口なのか鼻なのかわからなくなってきた。
[p]
[font size="24:24"]
[voice storage="data1/ボイス/v_lun4021.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「目を閉じている朝日は本当にかわいいな……ん、むっ……」
[p]
[voice storage="data11/ボイス/v_asa3106.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん……ん、んんっ……」再び柔らかい感触が唇を覆う。何も見えないけど、温かい何かが重なっているのだけはわかる。触れる瞬間までは羞恥に耐えていた。だけど不思議と次第に落ちついて、自分からも求めたくなってきた。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun4022.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん……んっ……ん」
[p]
[voice storage="data1/ボイス/v_lun4023.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んむぅ……ん、む……ちゅっ」
[p]
[voice storage="data11/ボイス/v_asa3107.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん、んむっ……」
[p]
[cm]
[image layer=11 page=fore storage="data2/画像/ev/lun07e.png"]
[voice storage="data11/ボイス/v_asa3108.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「れろっ……」
[p]
[cm]
[voice storage="data1/ボイス/v_lun4024.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「っ！？」どうしても愛しさに耐えきれず、舌の先で自分の唇に触れているものへ触れた。やはり柔らかい。それに対してルナ様は、始めこそ体を強ばらせたものの……。
[p]
[voice storage="data1/ボイス/v_lun4025.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んっ……」
[p]
[voice storage="data1/ボイス/v_lun4026.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んちゅ……ちゅっ、れろっ……れろんっ」
[p]
[voice storage="data1/ボイス/v_lun4027.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んちゅ……ちゅ、ちゅう……れろっ、ちゅぱっ……ちゅう」恐らく僕と同じように、舌先で求めはじめてくれた。いまこの口に触れているものが彼女の舌だとすれば、なんてかわいらしくて愛らしい。つるり、つるりと唇に触れていたものが僕の舌と絡みあう。それは鬩ぎあいを繰りかえしていく内に、淫猥な唾液の音を発しはじめた。
[p]
[voice storage="data1/ボイス/v_lun4028.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「んちゅ、ちゅ、ちゅう……れろ、れろぉ……んちゅ、ふはッ……」
[p]
[voice storage="data1/ボイス/v_lun4029.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちゅるっ、れろっ……ん、ちゅぷ、れろっ……れろ、れろんっ」
[p]
[voice storage="data11/ボイス/v_asa3109.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん、んん、んむ……れろっ。れろ、ちゅう……れりゅっ……ん、む、むむっ……ちゅう」
[p]
[voice storage="data1/ボイス/v_lun4030.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「れろ、んちゅぅ……ちゅるっ、れろっ、ん、はッ……ん、れろ……ちゅ、んぅ……」
[p]
[voice storage="data11/ボイス/v_asa3110.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん……はあっ……ふッ……はあ」だけど僕たちはまだ子どもだった。この行為以上のお互いの求め方を知らず、また、徐々に戻ってきた理性が、今日の僕とルナ様をここまでで終わらせた。
[p]
[voice storage="data1/ボイス/v_lun4031.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふっ……」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[layopt layer=11 page=fore visible=false]
[layopt layer=1 page=fore visible=false]
ルナ様の唇が遠ざかっていくのがわかる。すぐ目の前にいるとわかっていても、一度触れた唇を離すだけで途方もない切なさを覚えた。
[p]
[voice storage="data1/ボイス/v_lun4032.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日……目を開いても構わない」
[p]
[faceimg file="ルナ/LUN_F_0_0_12"]
[voice storage="data11/ボイス/v_asa3111.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……」
[p]
[faceimg file="朝日/ASA_F_0_0_03"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg19f.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_0_12.png"]
[stopbgm]
う。
[p]
[playbgm storage="data1/音楽/bgm01.ogg"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_0_12.png"]
しまった。目を開けたらルナ様と見つめあうことになるのはわかってた。当然じゃないか。
[p]
[voice storage="data11/ボイス/v_asa3112.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg show="true"]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4033.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_0_01.png"]
どうしよう。僕はルナ様をホールへ連れていかないといけない立場なのに、まだこの甘い余韻に浸っていたい。もう一度だけ……目を閉じたままだったし、僕もルナ様の顔を見ながらキスをしたい。
[p]
[voice storage="data11/ボイス/v_asa3113.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4034.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_2_01.png"]
[voice storage="data11/ボイス/v_asa3114.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、今のですけど」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4035.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今の。今のがどうした」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_2_02.png"]
[voice storage="data11/ボイス/v_asa3115.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえその、キス……をしたので」
[p]
[voice storage="data1/ボイス/v_lun4036.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう？　誰がそんなことをした？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_2_01.png"]
[voice storage="data11/ボイス/v_asa3116.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4037.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私と君は女同士じゃないか。キスなんてするわけがないだろう。君はその目で確かめたのか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_2_02.png"]
[voice storage="data11/ボイス/v_asa3117.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「目を閉じろと仰ったのはルナ様です」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4038.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだな。君は私の命令を守って目を閉じていた。したがって何も見ていない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_2_00.png"]
[voice storage="data1/ボイス/v_lun4039.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「つまり君の言っていることには何一つ根拠がないということだな。目で見ていないものは信用できない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_2_01.png"]
このひとは僕をここまでときめかせておいて、女性同士の恋愛は不純だというつもりなんだろうか。
[p]
[voice storage="data11/ボイス/v_asa3118.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「目で見ていなくてもわかります。私の唇には確かな感触がありました」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4040.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「果たしてそれは私の唇だろうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_2_00.png"]
[voice storage="data11/ボイス/v_asa3119.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4041.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それはよく似た別の何かだったんじゃないか？　君はその目で見ていないんだろう？　目撃者だっていないんだぞ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_2_01.png"]
[voice storage="data11/ボイス/v_asa3120.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの温かさと柔らかさは、文化祭の日に触れたルナ様の唇でした」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4042.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まるで温かくて柔らかいものが私の唇を除いて他にないような物の言い方だな。人間の触覚は非常にあやふやだ。君は唇に水餃子を押しつけられただけかもしれないだろう？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_0_01.png"]
[voice storage="data11/ボイス/v_asa3121.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もう意味わかんないです！」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun4043.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私たちは女性同士で、友人にも似た主従関係だ。清いままでいようじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_0_04.png"]
[voice storage="data11/ボイス/v_asa3122.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、それじゃあもう一度キス、なんていうのは……」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4044.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「女性同士でキスするなんて馬鹿なことを言うな。不純な関係は求めない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_0_2_00.png"]
あっさり拒否されてしまった。最初から自分だけが目を開いているつもりでいたなら、ルナ様の鉄壁のディフェンスを侮った僕がいけなかったんだ。
[p]
[stopse channel="1"]
でも結局はキスをしてもらえたわけだし、それなら僕も嬉しいし、この立場のままでもいいかなあ結局幸せなことに変わりはないから、現状を前向きに受けいれた。こういう流されやすいところはよくないのかな。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_01.png"]
[voice storage="data11/ボイス/v_asa3123.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ではそろそろホールへ向かいましょう。他の皆様が心配されているかもしれません」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4045.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだな、そろそろ授業に出よう……あ、それと朝日」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_02.png"]
[voice storage="data11/ボイス/v_asa3124.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4046.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言い忘れたが、デザイナーに同性愛者は多いらしいぞ。ゲイとかな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa3125.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は？」
[p]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun4047.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では先に廊下へ出ている」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se305.ogg" channel="1"]
もしかして、自分の照れ隠しでキスをなかったことにしたから、僕が落ちこんでたら気の毒だと思ってくれたのかな。大丈夫なのに。だけどルナ様の恥ずかしがり屋なところも、少し遠回しな愛情表現もとても愛しい。本当に優しい方だ。お慕い申し上げております、ルナ様。
[p]
[cm]
[stopbgm]
[stopse channel="1"]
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
[jump storage="scenario/本編/L11_01A.ks" target="*MAIN"]
