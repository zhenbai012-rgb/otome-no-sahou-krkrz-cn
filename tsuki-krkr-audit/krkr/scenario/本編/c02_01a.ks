; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"その後の遊星\"|\"２月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C02_02A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="bg/月切り替わり画面_02月"]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
喜劇、大蔵遊星の夢。
[p]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
第一章、第一幕。『新天地』
[p]
[image layer=0 page=back storage="data2/画像/bg/bg30a.png"]
ようし、僕の人生はこれからだ！
[p]
[playbgm storage="data1/音楽/bgm10.ogg"]
これからは夢と希望を胸に、ばりばり才能を咲かせるぞ！と、燃えに燃えて日本へやって来たのが四年前。アパレル企業を経営している兄の意向で、僕は服飾関連の専門技術を学びはじめた。きっかけは兄の命令だったけど、踏みこんでみればとても魅力的な世界だった。将来の夢、らしきものを持つまで、あまり時間はかからなかった。ぼくは将来、服飾業界へ進みたい。それが自らの意思で決めた夢。自らの意思で定めた希望。毎日が楽しくなった。ばりばり才能を咲かせようとがんばった。結構がんばった。
[p]
[voice storage="data1/ボイス/v_aeo0023.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ええい、もうやめろ！　やはり貴様には才能がなかった！　失せろ、雌犬の子！」
[p]
[fx kind="effect" file="effect/effect01" motion="振動" value0="300" value1="10" value2="10" value3="5" shake="1" shake="1"]
[layopt layer=1 page=fore visible=false]
[faceimg file="大蔵衣遠/AEO_F_0_0_07"]
[stopbgm]
[playse storage="data5/効果音/se314.ogg" channel="1"]
残念……咲きませんでした、才能。
[p]
[playse storage="data5/効果音/se146.ogg" channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_bl.png"]
[stopse channel="1"]
暗転。喜劇、大蔵遊星の夢。おしまい。この番組は大蔵グループの提供でお送りいたしました。
[p]
[playse storage="data5/効果音/se155.ogg" channel="1"]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg32a.png"]
[voice storage="data11/ボイス/v_yuu0141.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「わあ～！」
[p]
[msgshow]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se153.ogg" channel="1"]
感動した。それは見たことのないディテールだった。どうしよう。この興奮を今すぐ誰かに伝えたい。だけどこの家には、いま僕と彼女しかいない。迷惑がられるのは分かっているけど、昂ぶる気持ちを抑えきれずに思い切って声を掛けてみることにした。
[p]
[voice storage="data11/ボイス/v_yuu0142.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「りそな様、りそな様」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[playse storage="data5/効果音/se221.ogg" channel="1"]
[voice storage="data1/ボイス/v_res0017.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「なんです？」
[p]
[layopt layer=1 page=fore visible=false]
[playbgm storage="data1/音楽/bgm00.ogg"]
よかった、振りむいてくれた。これならご機嫌ランクは中の上。今なら僕の興奮を少しだけ理解してくれるかもしれない。
[p]
[voice storage="data1/ボイス/v_res0018.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ていうか、いま大蔵のめんどくさい方々いませんから、その『様』って言うのやめてください。妹を様付けで呼ぶ兄とか、正直キモいです。プレイ入ってます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
訂正。中の中ぐらいかな。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_yuu0143.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そうは言うけどさ……衣遠お兄さまにあっさり見限られちゃった僕は、いま一応りそなのお世話係ってことになってるから……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0019.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「しょんぼりしない。無駄に可愛らしい顔した兄にそういうことされると、妹マスコット的存在としての立場なくなります。無駄に女声なのも勘弁してください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
[voice storage="data11/ボイス/v_yuu0144.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「無駄にって……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data11/ボイス/v_yuu0145.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「はあ、りそなも昔はもっと無邪気で天使みたいな女の子だったのになあ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0020.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「仕方ありません。あんな異常な家で育ってたら、いくら元天使の妹でも正気を保てるわけないです。少々ねじ曲がりもします」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
りそなは今日も僕の部屋へやってきて、愚痴とポテチの食べカスをこぼす。彼女がたおやかな大和撫子だと信じて疑わない大蔵の旦那さまや奥さまが、こんな真の姿を見てしまったらどう思うのだろう。
[p]
[voice storage="data1/ボイス/v_res0021.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「昔の話をするなら、兄こそもっと英国紳士のような王子キャラだったと記憶してますけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
[voice storage="data11/ボイス/v_yuu0146.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「僕？　え、そうだっけ？　ジャンに会った辺りで、お母さんみたいにもっと明るくなりたいって思ったのは覚えてるけど……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg30a.png"]
あれから色々あった。
[p]
[msgshow]
夢を持って、挫折を知って、僕は穢れた大人になってしまったのかなあ。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg32a.png"]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
[voice storage="data1/ボイス/v_res0022.ogg"]
[font color="#99ccff"]大蔵りそな[/font][r]「でー？　なんです、妹を様付けしながらひとの部屋入ってきて」いいえ。ここは僕の部屋です、りそな様。
[p]
[voice storage="data11/ボイス/v_yuu0147.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「あっ、そうそう忘れてた！　そんな話はいいの！　いくら嘆いたって、もうあの頃の清らかなりそなは帰ってこないんだから」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0023.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「たまにナチュラルで失礼ですよね、この兄」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[voice storage="data11/ボイス/v_yuu0148.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「それより見て、今月の『クワルツ・ド・ロッシュ』！　マラジェラのこのデザイン、いいなあ。見てこの裾の形。おかしいでしょ。こんな切り方、普通なら誰も思いつかないよ。襟元の大胆な広げ方もいいなあ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0024.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「妹、服は好きですけど、作ったひとには興味ないです」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_02.png"]
一蹴された。だけどいつものことだからめげない。僕の妹はいま反抗期まっさかりだから（たぶん）、ちょっと素直になれないだけなんだ（たぶん）。
[p]
[voice storage="data11/ボイス/v_yuu0149.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ね、少しだけでも見てよ。本当に、一目でわかるほどかっこいいデザインだから。こっちのマンコィーンの服も見て。この西洋の甲冑をそのまま柄にしたような服。これレースかな？　まず発想がすごいよね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0025.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あー……妹ちょっとゴロゴロしてて手が放せませんから、適当に心行くまで私の尻にでも話しつづけててください。どうぞ、末永くご勝手に」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu0150.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「いいの！？」
[p]
[font size="36:36"]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[playse storage="data5/効果音/se153.ogg" channel="1"]
ありがとう、りそな。僕としてはこのファッション誌から受けた感動を声にして発したいだけだから、べつに返事とか意見はなくたっていいんだ。
[p]
[font size="24:24"]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_02.png"]
[voice storage="data11/ボイス/v_yuu0151.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「いいなあ、このガッバ＆ヴァッギーナのデザインも本当にいいなあ。ウンコロも、この螺旋みたいなフレア、どうやって出してるんだろうなあ。型紙見てみたいと思わない？　描いた人本当に天才じゃないかな」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_yuu0152.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ギシアン・ウェストウッ、ドピュはいつも通りの感じだけど、このパンクな空気はブレないよね。やりたいことがはっきりしてるブランドはかっこいい――あっ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0026.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「…………」
[p]
[voice storage="data1/ボイス/v_res0027.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「どうしました？　妹、ぶっちゃけ聞いてないですから、そんな意味ありげなフェイントとか入れなくていいですよ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu0153.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そうじゃなくて、本当に驚いたんだ。ジャンのデザイン画が載ってて」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
ジャン・ピエール・スタンレー。
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_01.png"]
僕の年上の友人は、世界的に有名な若手デザイナーだった。あの夜、一度逢ったきりだけど、僕はすっかり彼のファンになっていた。
[p]
[voice storage="data1/ボイス/v_res0028.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「Ｊ・Ｐ・スタンレー……でしたっけ？　血の繋がってる兄は、そのデザイナーが本当に好きですね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0154.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うん。人間として好きだし、クリエイターとして尊敬してる。ジャンのブランドの服は、どれを見ても本当にかっこいいんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data11/ボイス/v_yuu0155.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うわあ、このデザインもいいなあ。こんなの服にしたら再現できるのかな。生地の端とかどうするんだろう。これ、型紙とかも載せてくれないかな。生地の材質なんだろう。僕もこんなの作りたいなあ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0029.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あのー」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data11/ボイス/v_yuu0156.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ん？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0030.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ちょっと核心ついていいですー？」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_02.png"]
[voice storage="data11/ボイス/v_yuu0157.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「お、お手柔らかに」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0031.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そんなに好きなら、なんで服飾の道を諦めてしまったんですか」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[voice storage="data11/ボイス/v_yuu0158.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「う……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
お手柔らかにって言ったのに。そこを衝かれると、その、しょんぼりする。
[p]
[voice storage="data11/ボイス/v_yuu0159.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「諦めたっていうか……衣遠兄さまに見限られちゃって……」
[p]
[voice storage="data11/ボイス/v_yuu0160.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「おまえには才能がないって言って……授業ぜんぶ止められちゃったんだよね……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0032.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「上の兄はハードルが高過ぎるんです。下の兄だって十分すぐれてたじゃないですか。妹てっきり、下の兄も将来デザイナーを目指すものだと思ってました」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_05.png"]
[voice storage="data11/ボイス/v_yuu0161.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ありがとう。でもデザイナーっていうのは、本当に狭き門で、その入口に一握りの天才たちが犇めいてる世界だったんだ。服飾に携わる仕事はしたいけど、デザイナーとは別の道を目指すよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0033.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そうですか」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_02.png"]
[voice storage="data1/ボイス/v_res0034.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ちゃら～ん♪　番組の途中ですが、ここで緊急ニュースが入りました。えー、このたび世界を股にかける服飾デザイナー、ＪＰなんたらー氏が、我が国に新しい服飾学校を設立いたしました」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0162.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「えっ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0035.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「調べによるとこの男は、犯行の動機について『かつてない革新的なデザインを次世代に広めたい』などと供述しております。次のニュースです。大蔵遊星容疑者が、愛する妹を様付けで呼ぶプレイについて国会は」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_04.png"]
[voice storage="data11/ボイス/v_yuu0163.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ちょ……えっ、ＪＰなんたらって……うそ、ひょっとしてＪ・Ｐ・スタンレー！？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0036.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あー、そうですね、たしかそんなような名前でした」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu0164.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うわあ、行きたいなあ、その学校……僕の身分でそんな我儘ムリだけど」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0037.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ていうか女子校です」
[p]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_09.png"]
[voice storage="data11/ボイス/v_yuu0165.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「なんで！」
[p]
[font size="36:36"]
[fx kind="effect" file="effect/effect01" motion="縦揺れ" shake="1" shake="1"]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_l_0_0_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[playse storage="data5/効果音/se310.ogg" channel="1"]
[voice storage="data1/ボイス/v_res0038.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「近いです。離れて離れて」
[p]
[font size="24:24"]
[fx kind="effect" file="effect/effect01" motion="横揺れ" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_05.png"]
[voice storage="data1/ボイス/v_res0039.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「えー、『男性デザイナーばかりが活躍して、女性デザイナーの影が薄くなっている。これからは世界に通用する女性デザイナーの育成に本気で取り組まなければいけない』」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_01.png"]
[voice storage="data1/ボイス/v_res0040.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「などと供述しており動機は不明」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_02.png"]
[voice storage="data1/ボイス/v_res0041.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「なので、妹ならともかく、あなたには無理です。残念でしたね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0166.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ううぅ……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
そんな……幼い頃からずっと憧れてたデザイナーの創設した学校、それも初年度の生徒になれる機会なのに、見逃さなくちゃいけないなんて。
[p]
[fx kind="effect" file="none"]
[voice storage="data11/ボイス/v_yuu0167.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「初年度だったら、ジャンがどんなに忙しくても、入学式の挨拶くらいには来るよね。ああ、会いたかったなあ。会っていろいろ教わりたかったなあ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0042.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「志望動機が不純かつミーハーですね。その時点で入学資格が無いように思われます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_09.png"]
[voice storage="data11/ボイス/v_yuu0168.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「女の子だけかあ。いいな、女の子。僕も女の子に生まれれば良かったなあ。ああ女の子。僕はどうして女の子じゃないんだろう。生まれ変わったら女の子になりたい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0043.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「血の繋がった兄がキモいです。正直、妹、引いてます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu0169.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「女の子になりたいなあ。今すぐ女の子になれるなら、多少の辛いことでも我慢するんだけどなあ。努力するから女の子になれないかなあ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0044.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「いや努力しても性別は……あ、いや、それほど女の子になって学校へ通いたいんですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_06.png"]
[voice storage="data11/ボイス/v_yuu0170.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うん。通いたいよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0045.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そこまで覚悟があると言うなら、いっそのこと女の子になったらどうです？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_01.png"]
大蔵りそながおかしなことを言いだした。
[p]
[voice storage="data1/ボイス/v_res0046.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「物は試しです。貸してあげるから、妹の服を着てみなさい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0171.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「りそなの服？　なに言って……もふっ！」
[p]
[fx kind="effect" file="effect/effect01" motion="横揺れ" shake="1" shake="1"]
[image layer=1 page=fore storage="data12/立ち絵/大蔵りそな/res_l_0_0_00.png"]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[playse storage="data5/効果音/se217.ogg" channel="1"]
[voice storage="data1/ボイス/v_res0047.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「妹、思うんですが。あなたは声も変声期前みたいに高いし、身体もキモいくらい華奢です。肩も撫肩、そのくせ変に尻が膨らんでいるという気味の悪い体型です」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu0172.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「傷付くよ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0048.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「この場合は運が良かったと思うべきじゃないですか？　そして何より、妹に似て整ったその美人顔！　ばばん！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0173.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「りそなに似たんじゃなくて、お父さんとお母さんに似たんだね」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[voice storage="data1/ボイス/v_res0049.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「妹、自分の発言にツッコミ入れられるの大嫌いです。頭にきました。もう下着ごと、中身まで着替えさせてくれるわ」
[p]
[fx kind="effect" file="none"]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_05.png"]
[voice storage="data11/ボイス/v_yuu0174.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ええっ！　それ、自分が損するだけじゃない！？　ていうか兄に下着穿かれるなんて、そっちの方が嫌だと思うんだけど？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[voice storage="data1/ボイス/v_res0050.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「またツッコミ入れましたね。妹、怒髪が天を衝きました。自分の下着を一枚捨てるより、血の繋がったあなたの羞恥に塗れる顔が見たい。さあお互いのためなんです、早く着替えなさい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_09.png"]
[voice storage="data1/ボイス/v_res0051.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それともＪＰ何たらーの学校へ通いたい気持ちはその程度ですか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu0175.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うっ。さすがに無理があると思うけど……わかった、やってみるよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_res0052.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ちなみに下着も穿かないと今後一切協力しません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_04.png"]
[voice storage="data11/ボイス/v_yuu0176.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「それは家族として正しいのかな……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
とは言っても、幼い頃からの夢を目の前にして、僕も多少の不条理には目を瞑る気持ちになっていた。たとえ雑用でも、服飾のデザインに関われる内容なら、それを一生の仕事にしたいと思ってたんだ。
[p]
[voice storage="data1/ボイス/v_res0053.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はいウィッグです。いってらっしゃい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu0177.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「わかったよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_07.png"]
[stopbgm]
[cm]
[image layer=0 page=back storage="data2/画像/ev/asa01a.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[voice storage="data11/ボイス/v_yuu0178.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「着替えたけど……」
[p]
[msgshow]
[playbgm storage="data1/音楽/bgm20.ogg"]
[voice storage="data1/ボイス/v_res0054.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「キモいというより気持ち悪い。妹、引いてます」酷いよ。自分でやれと言ったくせに。
[p]
[voice storage="data1/ボイス/v_res0055.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……とは言っても、それは血の繋がった妹としての意見です。主観抜きで本音を言います。このまま街を歩いても、まず女装だと疑われないレベルだと思います」
[p]
[voice storage="data11/ボイス/v_yuu0179.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「えっ？」
[p]
[voice storage="data1/ボイス/v_res0056.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「本職のオカマさんたちならわかりませんが、女性の目なら欺けます。きちんとブラも着けているみたいですね。胸の大きさはパッドでごまかせるでしょう」あ、嫌がらせだけでブラまで着けさせたわけじゃなかったんだ。ありがとう。
[p]
[voice storage="data11/ボイス/v_yuu0180.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「でもこれぶかぶかだよね。こんな大きさじゃ、どんなに固定してもすぐにずり落ちちゃうんじゃないかな」
[p]
[voice storage="data1/ボイス/v_res0057.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「妹、ツッコミが大嫌いだと言った筈なんですが。罰としてスカートめくれ。今すぐ」
[p]
[voice storage="data11/ボイス/v_yuu0181.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「嫌だよ！？　それこそただの嫌がらせだよ、兄妹ですることじゃないよ？」
[p]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[voice storage="data1/ボイス/v_res0058.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「先にセクハラ発言したのはどっちですか、この女装兄。一度でも女装した事実を上の兄にバラされたくなければ、大人しく辱めを受けなさい」うぅ……りそなならともかく、お兄様に女装したなんて知られたら、社会的に抹殺されてしまう。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/asa01b.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_yuu0182.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「これでいい……？」
[p]
[msgshow]
[playbgm storage="data1/音楽/bgm42.ogg"]
[voice storage="data1/ボイス/v_res0059.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「恥ずかしさのせいか内股になっていますね。あなたの見た目は華奢ですが、立ち方や歩き方は男然としたところがあります。その姿勢なら女性らしく見えるので、足の角度を忘れないようにしてください」あ、これもただの嫌がらせじゃなくて、女性として過ごすための授業だったんだ。ありがとう。
[p]
[voice storage="data1/ボイス/v_res0060.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「後は女性としての生活習慣を身に付けることですね。これから入学までの一ヶ月、毎日女装して過ごしましょう。化粧だったり毛を剃ったり、月のものも本当に『ある』体で生活します。でないとバレます」
[p]
[voice storage="data11/ボイス/v_yuu0183.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「それは本気で僕を受験させるつもりで言ってるの？」
[p]
[voice storage="data1/ボイス/v_res0061.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「嫌なんですか？」
[p]
[voice storage="data11/ボイス/v_yuu0184.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「いや、絶対に受かるよ。服飾の基礎を調べる試験はあるだろうけど、そのぐらいはハウススクーリングで修了してるから」
[p]
[voice storage="data1/ボイス/v_res0062.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「良い自信だと思います。キモいけど頑張ってくれるでしょう」
[p]
[voice storage="data11/ボイス/v_yuu0185.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うん。自分でもキモいと思うよ。でも夢のために三年間がんばってみる」「夢のため」が免罪符になるわけじゃないけど、世の中には迷惑を掛けずにファッションモデルを続けた男性もいる。一ヵ月このまま生活して、周りが事実を知らずにいれば迷惑が掛からないとわかったら、本気で進学をしよう。
[p]
[voice storage="data1/ボイス/v_res0063.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あと一応、犯罪行為ですから、そこだけは忘れないようにした方がいいです」
[p]
[playbgm storage="data1/音楽/bgm42.ogg"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_yuu0186.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「うん……でも夢のためだから……」
[p]
[cm]
[stopbgm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=13 page=fore visible=false]
[layopt layer=0 page=back visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C02_02A.ks" target="*MAIN"]
