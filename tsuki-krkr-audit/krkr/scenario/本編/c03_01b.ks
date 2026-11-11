; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"今日から僕は！\"|\"３月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C03_01C.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg08a.png"]
[position layer=1 page=fore left=390 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[position layer=2 page=fore left=890 top=0]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[playbgm storage="data1/音楽/bgm13.ogg"]
[voice storage="data1/ボイス/v_yat0041.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「初日から遅刻とは、大した重役出勤ぶりですね」
[p]
[voice storage="data11/ボイス/v_asa0079.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありませんでした……言い訳はいたしません」
[p]
[layopt layer=3 page=fore visible=false]
[voice storage="data1/ボイス/v_lun0041.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言い訳して構わない。君はどんな御託を並べるのか興味がある。さあ言ってみろ」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_09.png"]
遅刻したせいか、ルナ様は以前に会った時よりも攻撃的だ。怖いよ。
[p]
[voice storage="data11/ボイス/v_asa0080.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ここへ来る途中でガールハントされまして……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0042.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ガールハント？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_03.png"]
[voice storage="data1/ボイス/v_yat0042.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「いわゆるナンパのことかと」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0043.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「随分と古風な言い方だな。お爺ちゃんか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_05.png"]
[voice storage="data11/ボイス/v_asa0081.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ガールハントで声を掛けられたあと、犬にスカートをめくられたり、犬がスカートをめくったりする事件に巻きこまれました」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0044.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ナンパは振りはらえ。犬は追いかえせ。はい論破。遅刻の言い訳として成りたたないから、別の詭弁を弄しろ。顔を真っ赤にしつつ高い声を出してこの場を取り繕ってみせろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa0082.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「言い訳は思いつきません！　本当に申し訳ありませんでした、どうかお許しください。これからも桜小路家へご奉公させてください」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0045.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「勘違いするな、私は君を解雇するつもりなんてない。ただ、せっかく君がミスをしたんだ。謝っても許してもらえずに困っている君を見たい。学校へ通いたいのなら、地べたに額を擦りつけながらこの私を拝め」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_09.png"]
[voice storage="data11/ボイス/v_asa0083.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「畏まりかけました。もうワンランクだけ下げていただけないでしょうか」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0046.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「三回まわってアンと鳴け」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_04.png"]
[cm]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[voice storage="data11/ボイス/v_asa0084.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「アァン」
[p]
[cm]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0047.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「全然なってないな。処女だろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa0085.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ――」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
「男だから処『女』ではないです」と言いかけたところで、性別を言っちゃ駄目だと気付き、慌てて途中で止めた。でもそれは大失敗だった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_17.png"]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_17.png"]
[voice storage="data1/ボイス/v_lun0048.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そ、そうか……うん。君もモテるだろうからな。恋人の一人や二人や三、四人いても驚かない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_13.png"]
[voice storage="data1/ボイス/v_yat0043.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はい。今のは質問者であるルナ様に責任があります。以後、人を見かけだけで判断した挙句、セクハラ質問で困らせようとして、自分が困るのはやめてください。私も困ります」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_03.png"]
[voice storage="data11/ボイス/v_asa0086.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「違います！　今のは否定の意味ではなく、言い間違えただけで……あの、私は……しょ、しょしょしょ、処女、です……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
うわあああああ。自分のミスとは言え「私は処女です」なんて言いたくなかった。まだ初日の、それも屋敷について数分間しか経ってないのに、かなり挫けてきた。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun0049.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、私は男性経験の有無で人を判断したりはしない。むしろ人間経験を積んでいるのは良いことじゃないか。ん、んんッ……それで、女性は初めての場合、往々にして痛みが伴うと聞くが朝日は……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[voice storage="data1/ボイス/v_yat0044.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ルナ様、いけません！　そういう不健全な話は、他の使用人に聞こえたら印象が悪いのでやめてください。どうしても聞きたければ、夜更けに隠れて話してください。ところで私も興味がないわけではありません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_05.png"]
[voice storage="data11/ボイス/v_asa0087.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「処女です……ごめんなさい、経験なんてありません……処女なんです……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
男の尊厳なんて、存外簡単に捨てられるものなんだなと今この場で知った。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data1/ボイス/v_lun0050.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかった、今日のところは君を信じよう。ところで男性と女性の体の違いについて聞きたいことが二、三点あるんだが――」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
[voice storage="data1/ボイス/v_yat0045.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ルナ様、セクハラ質問はその程度でおやめください。今は時間がないことを忘れていました」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0051.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああそうだった。朝日、今から客が二人来る。私の幼い頃からの知人だが、知っての通り私は人と話すのが嫌いだ。非常にめんどくさい。できれば一生誰とも会いたくない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
このままの調子で、ルナ様は集団行動が求められる学校という機関に通えるのかな。
[p]
[voice storage="data1/ボイス/v_lun0052.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しかしその客人と、これから三年間をこの屋敷で共に暮らすとなれば、初日は屋敷の主である私がホストを務めなければならないだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[voice storage="data11/ボイス/v_asa0088.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？　共に暮らす？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0053.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「というわけだ朝日。私は極力ひとと話をしたくない。会話は君に任せた、彼女たちが寝るまで適当に場を持たせろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_02.png"]
[voice storage="data11/ボイス/v_asa0089.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ルナ様……今のは？　共に暮らすという……」
[p]
[voice storage="data1/ボイス/v_lun0054.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私の知人とはいえ、一人は変人だ。間を持たせるだけでも苦労すると思うが、これも役目の一つだと思って、主人が一切口を開かなくてもいいように努めろ。間違ってもこっちには話を振るなよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[voice storage="data11/ボイス/v_asa0090.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もちろんお客様を退屈させないようには努めます。ただ、その前にルナ様が仰られた言葉の内容を詳しくお聞かせください。お客様と一つ屋根の下で暮らすというのは？　しかも二人？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0046.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「そのままの意味です。事前に連絡ができなかったことについては気の毒だと思います。が、私たちはお嬢様を取り巻く有為転変の世界の中を臨機応変に対処していかなくてはなりません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data1/ボイス/v_yat0047.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「本日より、お嬢様のご友人二名が、この屋敷へ住むことが決まりました。きのう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0091.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「昨日！」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[playse storage="data5/効果音/se814.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0092.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは何故でしょう？　ルナ様の決定されたことに口を挟むわけではありませんが、自ら人間嫌いだと仰られていたお嬢様が、ご友人を屋敷へ招かざるをえなかった理由とはなんでしょう？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0048.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「えー、それは……私が軽くズルをしてしまいまして」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_09.png"]
[voice storage="data11/ボイス/v_asa0093.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ずる？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0049.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ズルです。ほら私、来月から講師をやるでしょう。ですから先週、何回目かの説明会へ行ってきたんです。その時の内容を他の生徒に先んじてお嬢様にリークしたと言いますか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data1/ボイス/v_yat0050.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「教科によってはグループでの作業があることを耳にしてしまいまして。お嬢様の立場なら小倉さんに任せても良いのですが、他のメイド付きの皆様とは違い、お嬢様はご自分でなさりたい方でしょう？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0055.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「グループでの授業となると、良い成果物を作る為には協調性が必要だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
ルナ様、協調性という言葉に理解があったんですね。ちょっぴり感動しました。
[p]
[voice storage="data1/ボイス/v_lun0056.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「かといって、新しい人間関係は構築するのが面倒だ。それならあらかじめ、友好関係にある相手と事前に結託……いや同盟だな。良好な相互扶助の関係を結んでおこうと思ったわけだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_01.png"]
[voice storage="data1/ボイス/v_lun0057.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「幸い、同じ学校へ入学する友人がいる。一人は欧州出身。私と同程度の資産を抱える実家を持った娘だ。血筋も良い。旧伯爵家の出だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[voice storage="data1/ボイス/v_lun0058.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その格式は私も認めている。問題は本人の方なんだ。貴族の誇りを間違った方向に拡大解釈している残念な頭の持ち主で、よく我儘を言いたがる女だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
わあ。
[p]
[voice storage="data1/ボイス/v_lun0059.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「住む場所は学校から車で五分圏内でなくては嫌だとか、風格ある建物でなくては気に入らないだとか、とにかく注文が多い。彼女の執事が選んできた、国内では格別の良物件の尽くを蹴ったそうだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_03.png"]
[voice storage="data1/ボイス/v_lun0060.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その上で『学校へ通うための住居が決まらないのですの』などと、ふざけた愚痴を言うためにわざわざ電話を私にかけてきた。それならこの屋敷の一室を貸してもいいと提案したところ、喜んで食いついてきた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_08.png"]
[voice storage="data11/ボイス/v_asa0094.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私はそのお嬢様と上手くやっていけるでしょうか……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0061.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ、うん。彼女のものの考え方は愉快だな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_02.png"]
ルナ様はフォローしてくれなかった。むしろ不安を煽られた。
[p]
[voice storage="data1/ボイス/v_lun0062.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「だが腕は確かだ。少し言動がアレなだけで、学ぶべきところは多々ある。だからある程度は我慢しよう。うん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
ルナ様が口にした「グループ授業のために我慢しよう」という言葉は、自分に言い聞かせてる節がある。その女性は、それほどエキセントリックなお嬢様なんだろうか。
[p]
[voice storage="data11/ボイス/v_asa0095.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「酷い言われようですけど、大丈夫なんでしょうか」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0051.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「お嬢様が大げさに言っているだけで、素直で優しい方ですよ。傍から見ている分には」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
僕は傍ではなく、正面からお付き合いしなくちゃいけないんですけど……。
[p]
[voice storage="data1/ボイス/v_lun0063.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「まあ彼女のことは一先ずおいておこう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_02.png"]
おいといていいのでしょうか。
[p]
[voice storage="data1/ボイス/v_lun0064.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今日訪ねてくる客は、もう一人いる。私が同じ空間に一日いても苦痛じゃない相手だ。涼やかな風貌に無邪気な空気を纏い、たとえるなら初夏に咲くアヤメのような女性だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[voice storage="data11/ボイス/v_asa0096.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「人物評が辛口なルナ様にしては、随分とポイントの高い方なんですね。安心しました」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0065.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ。性格には全く問題ない。ただ、それこそ地元の土地を一歩も出たことがないほどの箱入りだから、私が腰を抜かすほど天然な部分がたまにある。パンがなければ製パン会社を買えばいいじゃない。の人だ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data11/ボイス/v_asa0097.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うう……」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0066.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「彼女の付き人が留守の時は、朝日が言いつけを聞くことになる。『不便はございませんか』の問いに『では部屋を和室にしても良ろしいでしょうか』程度の答えは覚悟しておけよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[voice storage="data11/ボイス/v_asa0098.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「実際に、和室に改造しても良いのでしょうか」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0067.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「判断は朝日に任せる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_02.png"]
このロココな邸宅の中に純和室……僕の判断に委ねられても困るなあ。いつ腰を抜かしてもいいように、今日から腰回りの筋肉を鍛えよう。
[p]
[voice storage="data1/ボイス/v_yat0053.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ルナ様のお付きとして、くれぐれも振り回されることのないように心掛けてください。小倉さんに教えることは山程ありますが、屋敷内のことよりもお客様の対応が優先です」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0099.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、畏まりました」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
手にしていた荷物がどっと重くなった。使われる側の人間として、重労働に対する覚悟はできてたつもりだけど、ルナ様の人間嫌いを計算に入れてしまったせいで、人が居つくことになる想像はしてなかった。ただでさえ女性らしく振舞わなくちゃいけないのに、人数が増えれば、単純計算でバレる要素が二倍になるってことだ。もっと神経を尖らせなくちゃいけない。仕草、行動、言葉遣いに。
[p]
[voice storage="data1/ボイス/v_lun0068.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「と、まあ、朝日を脅かしすぎた。八千代、遅刻の説教は後にして、朝日を一度部屋まで連れていってやれ。あの二人に、荷物を持ったまま仕事をさせる家だと思われては困る」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_00.png"]
[voice storage="data1/ボイス/v_yat0054.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「あ、はい。では小倉さん、こちらへ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0100.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0069.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「よし行くぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_09.png"]
[voice storage="data11/ボイス/v_asa0101.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[cm]
[font color="#99ccff"]朝日・八千代[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_07.png"]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[faceimg file="朝日/ASA_F_2_0_16"]
[voice storage="data1/ボイス/v_lun0070.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_05.png"]
どうして僕の部屋を見に行くのに、主のルナ様が付いてくるんだろう。
[p]
[voice storage="data1/ボイス/v_lun0071.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日が私から部屋を与えられて、どんな感謝の言葉を口にするのか聞きたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_00.png"]
[voice storage="data1/ボイス/v_yat0055.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さん、貴女は期待されています。歩いている間に、お嬢様を喜ばせるリアクションを考えてください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_m_0_0_08.png"]
[voice storage="data11/ボイス/v_asa0102.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「畏まりました」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
ルナ様を喜ばせる方法か。自信ないなあ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se235.ogg" channel="1"]
[image layer=0 page=back storage="data2/画像/bg/bg07f.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_2_01.png"]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[stopse channel="1"]
[playse storage="data5/効果音/se234.ogg" channel="1"]
[voice storage="data1/ボイス/v_yat0056.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「ここが小倉さんの部屋です」
[p]
[cm]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa0103.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「私めごときに、このような素晴らしい部屋を宛てがってくださり、ありがとうございまあーす！　神様ルナ様仏様でございまーす！」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[playse storage="data5/効果音/se686.ogg" channel="1"]
僕はルナ様の足元に額を擦りつけながら彼女を拝んだ。
[p]
[voice storage="data1/ボイス/v_lun0072.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「とても気分がいい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_2_0_09.png"]
[playse storage="data5/効果音/se153.ogg" channel="1"]
ルナ様はご満悦だった。髪をふさりと掻きあげる様は、あたかも世界の女王様だ。
[p]
[voice storage="data1/ボイス/v_lun0073.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日はこの屋敷での過ごし方がわかってきたじゃないか。それが正しい、私に媚びて損することは一つもない。このメイド、愛い奴。ははは」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_0_04.png"]
ルナ様にぽんと肩を撫でられた。
[p]
[stopse channel="1"]
距離が近づくと、ルナ様の小ささがよくわかるなあ。口にしたら怒られそうで言えないけど。
[p]
[voice storage="data1/ボイス/v_lun0074.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日。もう少し虐めていいか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_0_00.png"]
[voice storage="data11/ボイス/v_asa0104.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0105.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい？　あの、いまの日本語がよくわかりませんでした。聞き間違えたかもしれませんので、申し訳ありません、もう一度お願いします」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0075.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「虐めていいかと聞いている。酷いことをさせてくれ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_0_09.png"]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_08.png"]
ええー。酷いことさせろと頼まれて、いいですよっていう人いるんですかー。しかも満面の笑顔でー。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
それとも、僕が日本語の捉え方を間違えてるのかなあ。
[p]
[voice storage="data11/ボイス/v_asa0106.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません、私はＭではありません」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0076.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日の困っている顔を見ていたら、普段はローギアな私のテンションがぐいぐいアガってきたんだ。創作意欲が湧いたというか、やらなくてはいけないことをまとめて片付けたい気分になってきた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_0_04.png"]
[voice storage="data11/ボイス/v_asa0107.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……あの、今のはネタではなく……私は真面目にお願いされているんですか」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0077.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そのつもりだが。ん？　私はいま、ネタだと受けとられるようなことを言ったか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_2_01.png"]
[voice storage="data11/ボイス/v_asa0108.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「虐めるとは、具体的に何をされるんですか。あの、ルナ様のお役に立てるなら、痛いことや恥ずかしいことでなければ構いません、けど」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0078.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「恥ずかしくない虐めなんてあるか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_2_09.png"]
笑われた。でも恥ずかしいことしていいですよ、なんて言う人いないよ。
[p]
[voice storage="data1/ボイス/v_lun0079.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうだな、今から裸体のデッサンをしたい。朝日にモデルを務めてもらうか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_2_00.png"]
[playse storage="data5/効果音/se156.ogg" channel="1" vol="50" loop="true"]
[voice storage="data11/ボイス/v_asa0109.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「駄目ですうううぅ――！！」
[p]
[font size="29:29"]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[font size="24:24"]
[playse storage="data5/効果音/se157.ogg" channel="1" loop="true"]
それだけは駄目！　他のことならともかく、ヌードになったら男だって一発バレする！
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun0080.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いい反応だな。安心しろ、ヌードモデルなんて実際にやらせるつもりはちょっぴりしかない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_2_09.png"]
[voice storage="data1/ボイス/v_yat0057.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「あるんじゃないですか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0081.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日のリアクションは微笑ましくて良いな。うん、デザイン画を描きたくてうずうずしてきた。いま頭の中に浮かんだものを、輪郭だけでも形にしてしまいたい。私は自分の部屋へ戻る」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_m_2_2_00.png"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se235.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0110.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい……あとでお茶をお持ちいたします」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0082.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ニルギリで。ストレートな」
[p]
[layopt layer=1 page=fore visible=false]
行っちゃった……あの口ぶりだと、ヌードモデルは冗談だったのかな。
[p]
[layopt layer=1 page=fore visible=false]
でも、いつかやらされる可能性あるのかな……それだけは断固拒否しないと。
[p]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data1/ボイス/v_yat0058.ogg"]
[font color="#99ccff"]山吹八千代[/font][r]「お嬢様……ノっていらっしゃいましたね」
[p]
[position layer=2 page=fore left=640 top=0]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa0111.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0059.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「楽しそうだったなと思いまして。しかし今日はお嬢様のおイタが過ぎていたため、小倉さんが初日から参ってしまわないか心配です」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
[voice storage="data11/ボイス/v_asa0112.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんな！　遅刻してきたのに自分から根をあげるなんて。学校にも通わせてもらえるのに、ヤワなことは言ってられません」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0060.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ご苦労様です。それにしても今日のお嬢様の楽しまれ方は過剰でした」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0113.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「楽しんでいただいていたんですか」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0061.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「はい。途中で止めようかとも思いましたが、小倉さんの表情が困ってはいても嫌そうではなかったので、お嬢様の創作意欲が湧けばと思い、つい放置してしまいました。申し訳ありません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data1/ボイス/v_yat0062.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「クリエイターと呼ばれる職種に携わる方々の、モチベーションの高め方は人それぞれだと思いますが、お嬢様の場合はＳっ気が出ると想像力が増すようで」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0114.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……お屋敷勤めをする皆様が困りそうですね」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0063.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「そうでもないんです。お嬢様はキホン一見さんお断りの方ですから、そもそも気に入った相手じゃないとＳっ気をお見せにならないんです。被害者は現在若干名のみです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0115.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私と、八千代さんですか？」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0064.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「私にはあまりＳっ気は見せてくださいませんね。性格的に、あまりそそられないのでしょう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_02.png"]
僕はルナ様の荒ぶる何かをそそらせる性格だということでしょうか。
[p]
[voice storage="data1/ボイス/v_yat0065.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「これから親しみが増えていくにつれ、要求の過激さの度合いも増していくと思いますが、耐えられなくなる前に私のところへ相談に来てください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0116.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ヌ、ヌードモデル以外なら、大抵のことは我慢できると思います」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
その犠牲のせめてもの代償として、ルナ様のデザインを見せてもらおう。才能あるとりそなが認めているんだから、きっと得るものが大きいはずだ。
[p]
[voice storage="data1/ボイス/v_yat0066.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「さて、それではお客様が来るまで、残り一時間です。その間に支度を整えたいので、まずは使用人の服に着替えて下さい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0117.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0067.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さんが着替えている間に、私はもう一度客室のチェックをしておきます。準備ができたら一階のエントランスで待っていてください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0118.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。可及的速やかに支度を済ませておきます」
[p]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se235.ogg" channel="1"]
ふぅー……。はあ、疲れた。八千代さんの前では大丈夫だと強がってみせたけど、家を出てから色々なことがありすぎた。スナップ撮影の人に声を掛けられて、犬にスカートをめくられて。新しく暮らす家へやってきて、それなりに緊張だってしてる。本当ならベッドへ寝転がって五分だけでも休みたい。でも今は使用人の立場なんだ。初日が肝心だし、五分休むどころか、五分で支度を済ませて八千代さんの元へ行かなくちゃ。
[p]
[stopse channel="1"]
よし、やろう！　まずはこのメイド服に着替えて……！
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
メイド服……。これ、着るんだ……いや、下着を身につけた時点で大抵のことは諦めたけど……メイド服……。どうせなら大衆的なメイド服じゃなくて、クラシカルな衣装が良かったな。英国調でリアル路線の女中みたいな……あ、でもこの衣装、縫製はすごく綺麗。イタリア製……へえ？あっ。もしかして、ルナ様がデザインした衣装なのかな？　よく見れば装飾は過多じゃないし、とてもかわいらしく見えてきた。そう考えると嬉しいな、すぐにでも着替えたくなった。鏡、鏡っと。ぱっぱと脱いで着替えちゃおう……。
[p]
[layopt layer=11 page=fore visible=false]
[playse storage="data5/効果音/se618.ogg" channel="1"]
あれ、チャイムの音？　ていうかこれって……。
[p]
[playse storage="data5/効果音/se234a.ogg" channel="1"]
[voice storage="data1/ボイス/v_yat0068.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「小倉さん、お客様が予定より早くお見えになりました！　急いで着替えて！」
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_05.png"]
[fx kind="effect" motion="振動" value0="500" value1="50" value2="50" shake="1" shake="1"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa0119.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わああああ――っ！」
[p]
[font size="36:36"]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[playbgm storage="data1/音楽/bgm21.ogg"]
むっ、むむむ胸っ！　見らっ、見られたっ！？　それと、下っ……！
[p]
[font size="24:24"]
[playse storage="data5/効果音/se134.ogg" channel="1" loop="true"]
[voice storage="data1/ボイス/v_yat0069.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「まだ靴下も穿いていないんですか！？　それと何ですか今の声は！　品がありませんよ！」
[p]
[stopse channel="1"]
あ、ああ……大丈夫だった……良かった。咄嗟に隠したから見つからずに済んだみたいだ……邪魔だからと言って、ブラを外さなくて良かった……。
[p]
[voice storage="data1/ボイス/v_yat0070.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「速やかに支度をすると言っていたでしょう？　今まで何をやっていたんですか！」
[p]
[voice storage="data11/ボイス/v_asa0120.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ごめんなさいっ！　この衣装が素敵だなと思って、見とれてました！」
[p]
[image layer=3 page=fore storage="data12/立ち絵/エッテ/bnp_s_0_0_02.png"]
[voice storage="data1/ボイス/v_yat0071.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「ま、まあ……まだ新しい衣装に着替え慣れていないのだから仕方ありませんね。私が対応しておきますから、急いで玄関まで下りてきてください」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_12.png"]
[playbgm storage="data1/音楽/bgm13.ogg"]
[playse storage="data5/効果音/se809.ogg" channel="1"]
この服デザインしたの八千代さんだ！
[p]
[voice storage="data1/ボイス/v_yat0072.ogg"]
[cm]
[font color="#99ccff"]山吹八千代[/font][r]「それとこれは屋敷内の地図です。小倉さんが案内することになりますから、必ず頭の中へ叩きこんでくるように。間違えることは許しません」
[p]
[image layer=2 page=fore storage="data3/立ち絵/山吹八千代/yat_s_0_0_01.png"]
そんなあ……屋敷に着いてまだ一時間も経ってないのに。すぐ覚えるなんて無茶だよ。
[p]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[cm]
[stopbgm]
[stopse channel="1"]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=13 page=fore visible=false]
[layopt layer=0 page=back visible=false]
[layopt layer=2 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C03_01C.ks" target="*MAIN"]
