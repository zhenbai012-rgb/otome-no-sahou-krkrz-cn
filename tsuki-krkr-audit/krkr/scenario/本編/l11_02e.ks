; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"いるべき場所へ\"|\"１１月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/L11_02F.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg32a.png"]
[playse storage="data5/効果音/se230.ogg" channel="1"]
[voice storage="data1/ボイス/v_aeo3182.ogg"]
[font color="#99ccff"]大蔵衣遠[/font][r]「さっさと入れ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
兄は苛立ち気味に扉を開いた。どんと背中を突きとばされた僕は、よろめくように何歩か前進した。
[p]
[fx kind="effect" motion="縦衝撃" shake="1" shake="1"]
[playse storage="data5/効果音/se006.ogg" channel="2"]
[voice storage="data1/ボイス/v_aeo3183.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「今日から、ここがまた貴様の部屋だ。外には出なくていい。日がな一日中寝て起きて食事をして寝ろ。豚のように過ごせ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
[playbgm storage="data1/音楽/bgm30.ogg"]
兄は機嫌が悪いみたいだった。それは学院長室を出たときから続いていた。
[p]
[voice storage="data1/ボイス/v_aeo3184.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「遊星。俺は今からすぐにヨーロッパへ向かう。一ヵ月は日本へ戻ってこられないスケジュールだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_aeo3185.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「その間に、俺は本家に行き、父親と話を付けてくる。貴様は奴に飼われろ。これほどあの雌犬の色が濃く出ていれば、息子だろうとあの男は貴様に溺れる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[stopse channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_aeo3186.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「孫のように甘えろ。奴を骨抜きにしろ。大蔵家の財産は俺が継ぐ。貴様は腑抜けになった父親の世話だけをしていればいい。奴が死んだら俺が自由を与えてやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data14/ボイス/v_yuu0418.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「……お兄様は」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_12"]
[voice storage="data1/ボイス/v_aeo3187.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「なんだ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
[voice storage="data14/ボイス/v_yuu0419.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕に才能があれば、認めてくれますか？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
兄の眉がぴくりと上がった。彼が不愉快だと思っているのはすぐにわかった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data14/ボイス/v_yuu0420.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「日本へ来る間際に、この身の内にある才能を試すと仰られました。その言葉はまだ認められるでしょうか」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_12"]
[voice storage="data1/ボイス/v_aeo3188.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「貴様に才能はない。俺が与えた機会を無駄にした貴様にはそう告げたはずだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
[voice storage="data1/ボイス/v_aeo3189.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「余計なことを考えるな。無能は思考を無駄に重ねる。故に無能。思考回路を切れ。黙って俺に従え」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data14/ボイス/v_yuu0421.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕は誰かの為になる大人になりたいと願ってきました」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_13"]
[voice storage="data1/ボイス/v_aeo3190.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ならば今のままで問題はない。俺の為に生きろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data14/ボイス/v_yuu0422.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ですがそれと同時に、いつも笑いながら楽しく生きようとも思いました」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[voice storage="data14/ボイス/v_yuu0423.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ひとを幸せにするには、自分も幸せになることが大事なのだと気付きました」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data14/ボイス/v_yuu0424.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕がお兄様の為になるのなら、あなたから愛されたいと思います」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_03"]
突然、兄の目が見開いた。罵声が飛ぶのかと思いきや、彼はそうしなかった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_08.png"]
[stopbgm]
[fx kind="effect" motion="フラッシュ点滅2"]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se015.ogg" channel="1"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg_wh.png"]
[fx kind="effect" motion="フラッシュ点滅"]
彼は言葉を口にするより、体に直接怒りをぶつけてきた。僕の喉元へ腕を突きつけ、そのまま体重を乗せて床へ押したおす。
[p]
[cm]
[layopt layer=11 page=fore visible=false]
[fx kind="effect" motion="サイン振動" shake="1" shake="1"]
苦しいけど喉を押さえつけられて咳も出せない。寸前まで顔を近付けて、兄はその表情をぎりりと歪めた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_l_0_0_06.png"]
[voice storage="data1/ボイス/v_aeo3191.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「図に乗るな雌犬の子！　俺が貴様を愛するだと？　天地がひっくり返っても有りえない！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_l_0_0_07.png"]
[playbgm storage="data1/音楽/bgm31.ogg"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_aeo3192.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺は貴様を手に入れるだけだ！　貴様が俺に施せるものなど何もない、ただ俺が一方的に与えるだけだ！」
[p]
[voice storage="data14/ボイス/v_yuu0425.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「う……けほっ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_13"]
[voice storage="data1/ボイス/v_aeo3193.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「役に立てば使ってやることも考えたが、やはり貴様は雌犬の子、母親と同じ使い方しか用途はない！　愛されるのではなく、搾取されるために生きている！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_l_0_0_06.png"]
兄はしばらく呼吸に苦しむ僕を見ていたが、抵抗がないことを知ると、興味をなくしたように立ちあがった。
[p]
[voice storage="data1/ボイス/v_aeo3194.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「愛してほしいなどと、その顔で口にするとはッ！　まるで……本当にあの雌犬だ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
兄は乱れた自分の服を直しながら息を整えた。
[p]
[voice storage="data1/ボイス/v_aeo3195.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「もう一度言うが貴様は何も考えるな。一ヵ月間、この部屋で大人しくしていろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data1/ボイス/v_aeo3196.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「もし再び俺の下から離れて、桜小路家の……桜屋敷と言ったか、あの家や他の場所へ逃げれば、俺はあの女を退学処分にする」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
[voice storage="data1/ボイス/v_aeo3197.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「他の連中も無事に済むと思うな。それが嫌なら黙ってここにいろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data14/ボイス/v_yuu0426.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お兄様」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_12"]
[voice storage="data1/ボイス/v_aeo3198.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「なんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
[voice storage="data14/ボイス/v_yuu0427.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「荷物だけは桜屋敷へ取りに戻っても良いでしょうか。あの鞄は母の形見です」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[voice storage="data1/ボイス/v_aeo3199.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「形見……？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_08.png"]
兄は首を捻った。そのようなものがあるのか、記憶を辿っているんだろう。
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
あまり真剣に考えられると困るな、と思った。形見なんていうのは嘘だから。
[p]
[voice storage="data1/ボイス/v_aeo3200.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「……貴様が取りに戻る必要はない。使いの者をやって取りに行かせる。貴様はあの屋敷へ近付くな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data14/ボイス/v_yuu0428.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「一度だけお願いします。余計なことはいたしませんので、どうか鞄だけ取りに行かせてください。母の形見を他人に触れられたくないのです」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_13"]
[voice storage="data1/ボイス/v_aeo3201.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「……あまり多くのことを要求できる立場だと思うなよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
警戒の色が濃くなった。だけど折れるわけにはいかないから、ここは縋ってでも願いを聞いてもらわないといけない。
[p]
[voice storage="data14/ボイス/v_yuu0429.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「今後は、母の面影を胸に抱いて生きていきたいと思います」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_03"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
このひとに家族愛なんてものが通じるとは思えなかったけど、それでも他に方法のない僕は頭を下げ続けた。そして、まさかその言葉に憐憫を覚えたわけではないのだろうけど――
[p]
[voice storage="data1/ボイス/v_aeo3202.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「いいだろう、愚かなる弟よ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
――兄は奇跡的に折れてくれた。
[p]
[voice storage="data1/ボイス/v_aeo3203.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ただし今後、おまえの外出には俺の部下を監視につける。それと、あの屋敷の場所なら、今日は夜までに帰れるだろう。必ずこの部屋の電話から俺に連絡を入れろ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
[voice storage="data1/ボイス/v_aeo3204.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それと今回だけだ。今後、桜屋敷へ近付けば何かを企んでいると見做す」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
兄の視線が部屋の中にあるパソコンの位置へ移動した。正確には、その周辺の配線だ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data1/ボイス/v_aeo3205.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「遊星、桜小路を人質に取られた貴様に手があるとも思えないが、つまらないことを考えるな」
[p]
[voice storage="data1/ボイス/v_aeo3206.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「貴様の通信記録はすべてチェックする。この一ヵ月でおかしな真似をすればすぐ俺の知るところになると思え」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
[voice storage="data1/ボイス/v_aeo3207.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「桜小路のもとへ戻ろうとすれば、すぐにあの女の退学処分を考える」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
兄は荷物を手にすると部屋の出口へ向かった。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_aeo3208.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「もっとも、あの女に頭を下げた貴様が、受けいれられるとも思えないがな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[layopt layer=1 page=fore visible=false]
最後に嘲笑を残して、兄はこの部屋から出ていった。
[p]
[stopbgm]
よかった。何時間も外に出ていたら気付かれるだろうけど、多少の外出程度なら可能みたいだ。もちろん、常に監視がいるかもしれないことは警戒しなくちゃいけないけど。それと問題は、この部屋に何があるかで……。部屋の中を見回してみる。久しぶりだなあ、この部屋。学院へ通ってる間は一度も来なかったのに、僕が出ていったときからそのままだ。
[p]
[playbgm storage="data1/音楽/bgm11.ogg"]
そうだ、全てがそのままか確認する必要がある。ミシンと裁縫道具だけは……あ、あった！　これがなければ何もできないから……よかった。本当に昔のままだ。違う点と言えば、いつも遊びに来てたりそながいないことくらい……あ、あれ？ベッドの中で何かが蠢いてる……もそもそと掛け布団が持ちあがって……あれは？
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_06.png"]
布団の中から出てきたのは妹だった。目を真っ赤にして、ひどくやつれてる。でもその場にいて動こうとしない。話しかけてもこないから、僕は自分で彼女のもとへ行く必要があった。
[p]
[voice storage="data14/ボイス/v_yuu0430.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「りそな……？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
返事がない。聞こえてないってことはないだろうけど……と思い近付いた僕は、その顔が見える位置でようやく気が付いた。りそなの唇が動いている。何も話しかけてこないんじゃなくて、小さな声しか出なかったんだ。
[p]
[voice storage="data1/ボイス/v_res3040.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ごめんなさい……」
[p]
[font size="18:18"]
[voice storage="data1/ボイス/v_res3041.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ごめんなさいごめんなさい、ごめんなさい……ごめんなさい」
[p]
[voice storage="data14/ボイス/v_yuu0431.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「りそな。大丈夫だから」
[p]
[font size="24:24"]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
ぽんと肩を叩くと、その体がぶるっと震えた。脅えてる。
[p]
[voice storage="data14/ボイス/v_yuu0432.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「りそな。本当に大丈夫だから。ごめんね、僕だけが目を付けられれば済む話だったのに、巻きこんじゃって」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_res3042.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「突然上の兄がやってきて……携帯電話を奪われました。よくも今まで黙って好き勝手な真似をしてくれたなと……」
[p]
[voice storage="data1/ボイス/v_res3043.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「これまでの経緯と下の兄の連絡先を聞かれて……逆らったら、地の底まで落としてやると言われて……言われるがままになってしまいました」
[p]
[voice storage="data14/ボイス/v_yuu0433.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「仕方ないよ。あのひとに逆らえるひとなんて、大蔵家の中にはいないから」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_03"]
[voice storage="data1/ボイス/v_res3044.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「ごめんなさい……怖くて、兄を酷い目に遭わせないでくださいと言うのが精一杯でした」
[p]
[voice storage="data1/ボイス/v_res3045.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「私は、大人しくしてろと言われて……下の兄をここへ連れてくるから、今後は外へ出ないように見張り、食事の手配をしろと言われました」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_03.png"]
[voice storage="data1/ボイス/v_res3046.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「携帯電話は取りあげられたままにされて……しばらくは通信も管理するとのことでした」
[p]
[image layer=2 page=fore storage="data12/立ち絵/大蔵りそな/res_s_0_0_06.png"]
だから僕が電話したとき、りそなに繋がらなかったんだ……。
[p]
[voice storage="data14/ボイス/v_yuu0434.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕を守ってくれようとしたんだよね？　見てなくてもわかるよ。怖かったよね。ありがとう、りそな」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
すすり泣くその顔を胸に押しあてる。今まであまり兄らしいことをしてあげられた覚えはないけど、こんなときくらいお兄ちゃんぶっていいのかな。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_06.png"]
[playse storage="data5/効果音/se122.ogg" channel="1"]
言いだしたのはりそなだとしても、彼女はその後もずっと無償の協力をしてくれていた。果たしてこれほど怖がっている妹にこれ以上の助力を願っていいものか迷う。だけどこれからも行動にある程度の制限が掛かっている以上、りそなの協力は不可欠だ。僕はこの妹に頭を下げて頼みこむしかなかった。
[p]
[voice storage="data14/ボイス/v_yuu0435.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「りそな」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_res3047.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「はい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_03.png"]
[voice storage="data14/ボイス/v_yuu0436.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「泣いてるりそなにこんなことを言うのは自分でも酷いとは思うけど、僕はまだ……りそなに手助けして欲しいことがあるんだ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_04"]
[voice storage="data1/ボイス/v_res3048.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_07.png"]
りそなが大きく開いた目で僕を見上げた。
[p]
[voice storage="data14/ボイス/v_yuu0437.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕は今でも桜屋敷へ帰りたい。衣遠兄さまが怖いとは思うけど、それでも意に沿わない場所へ連れていかれるよりも、同じ夢を追えるひとたちと一緒にいたい」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data14/ボイス/v_yuu0438.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ルナ様の下へ戻りたい。りそなに協力をして欲しいんだ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_03"]
[voice storage="data1/ボイス/v_res3049.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「協力……何をすればいいんですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_03.png"]
[voice storage="data14/ボイス/v_yuu0439.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕があまり頻繁に出入りしていると勘づかれそうだから、買い物や連絡をお願いしたい」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_res3050.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「勘付く？　買い物？　どういうことですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_05.png"]
[voice storage="data14/ボイス/v_yuu0440.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「僕は兄さまから逃げて、隠れていたけど、それは自分が認めてもらえないとわかってるからだった」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_03"]
[voice storage="data14/ボイス/v_yuu0441.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「でもね、やっと正面から向きあえる自信が付いたんだ。兄さまには才能が無いって言われた僕だけど、ルナ様や他のみんなが、今は認めてくれるようになったから」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_res3051.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「認めてくれてる……正面から向きあう？　上の兄と？　これ以上なにをするつもりですか……？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_06.png"]
りそなの脅えが目で見てとれた。僕たち兄妹は、兄から無能だと散々に罵倒されてきた。正面から、なんて一年前の僕なら考えられなかったと思う。
[p]
[voice storage="data14/ボイス/v_yuu0442.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「十二月のショーに僕の作った衣装を出して、兄さまのいる目の前で最優秀賞を取るんだ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data14/ボイス/v_yuu0443.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「デザインはルナ様でも、型紙を引いたのが僕で、その作品が兄さまの認める基準に達していれば、僕がこの先も服飾を学ぶことを許してくれるかもしれない」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data14/ボイス/v_yuu0444.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「最優秀賞を取ったルナ様が、兄さまに僕が何をしたか伝えてくれれば……」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_03"]
[voice storage="data14/ボイス/v_yuu0445.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あのひとは、才能を認めた相手には敬意を払ってくれるから」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_res3052.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「でも」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_03.png"]
りそなが俯いた。だけど、言いにくいとわかっていながらも、僕に現実を告げる。
[p]
[voice storage="data1/ボイス/v_res3053.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「あなたは自分で言っていた通り、上の兄から才能が無いと言われているじゃないですか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_06.png"]
そう。僕は兄を失望させ、だからこそこの八ヵ月間は隠れて学校に通うことになったんだ。でも。
[p]
[voice storage="data14/ボイス/v_yuu0446.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「でも、ルナ様のデザインが僕の実力を伸ばしてくれたんだ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data14/ボイス/v_yuu0447.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「彼女から必要とされたとき、心から力になりたいと思えて本当に頑張った。デザインをやりたかった頃は型紙を引いたり……別の道は考えたことがなかったけど」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_03"]
[voice storage="data14/ボイス/v_yuu0448.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「他に目的があって学んでいた頃と、本当にそのひとから必要とされたいと思って挑んだ自分には、完成した作品に雲泥の差があったんだ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data14/ボイス/v_yuu0449.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そして僕にはその方面の才能があった。いま出来たものを兄に見てもらえれば頷かせる自信がある」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
[voice storage="data1/ボイス/v_res3054.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「でも認められなかった場合には……」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_03.png"]
うん。一度目よりも、もっと大きな挫折を味わうだろうね。
[p]
[voice storage="data14/ボイス/v_yuu0450.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だけどあの厳しいルナ様が、僕の腕を認めてくれたんだ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[voice storage="data1/ボイス/v_res3055.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「え？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_07.png"]
[voice storage="data14/ボイス/v_yuu0451.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「嘘だと思うなら、僕の作った衣装を見てほしい。協力するか決めるのはそれからでもいい」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[voice storage="data14/ボイス/v_yuu0452.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「だけど逃げたり、機嫌を窺ったりせずに堂々と挑んで駄目なら、挫折は覚えても諦めたりはしないと思う。それなら、いつかもう一度挑むことだってできるから」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_03"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「…………」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_06.png"]
りそなはしばらく困っていた。あの兄に挑むなんて、ついさっき恐怖を叩きつけられたこの妹には、考えられなかったんだろう。だけどその震える手は、伸ばした先に頼れる力があると願って……。
[p]
[voice storage="data1/ボイス/v_res3056.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……土台、無理な話です」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_09.png"]
[voice storage="data14/ボイス/v_yuu0453.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そう思うだろうけど、今回はわりと自信があるんだ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_06"]
それだけのものを仕上げてきたから。その完成した衣装を作った自信がなければ、あの兄の威圧感の前にぺしゃんこになっているだろう。
[p]
[voice storage="data1/ボイス/v_res3057.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「……違います、そっちじゃないです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_06.png"]
[voice storage="data14/ボイス/v_yuu0454.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え？　じゃあ無理って？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_16"]
[voice storage="data1/ボイス/v_res3058.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「女装して入学を提案したときも、ルナちょむに紹介したときも、能動的に動いたのは私じゃないですか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_05.png"]
[voice storage="data1/ボイス/v_res3059.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「兄が自分から私に頼んできたことなんて、子どもの頃の日本の紹介くらいしかないんです」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_06.png"]
[voice storage="data1/ボイス/v_res3060.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「そんな兄に『協力して欲しい』なんて言われたら、妹、どんなに膝がガクガクしてても断れませんよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_01.png"]
そう話すりそなの体は、とっくに震えが治まっていた。一人称もわりと普段通りな感じだ。僕の熱意にりそなが応えてくれたみたいだ。
[p]
[voice storage="data1/ボイス/v_res3061.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「それと上の兄に脅されるまま、全てを打ち明けてしまった負い目もありますし」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_03.png"]
[voice storage="data14/ボイス/v_yuu0455.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それはいいよ。僕だってそんな状況に追いこまれたら、隠し事なんてできない。こっちこそ、りそなを一人きりのまま兄さまと向きあわせた負い目があるよ」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_05"]
[voice storage="data1/ボイス/v_res3062.ogg"]
[cm]
[font color="#99ccff"]大蔵りそな[/font][r]「じゃあ結婚でいいですよ。ほら昔の話もしたついでに、あの頃プロポーズ云々の会話があったことも思いだしましょう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_00.png"]
[voice storage="data14/ボイス/v_yuu0456.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ、ごめん……僕はいまルナ様の恋人で」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_01"]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_07.png"]
あれ？　主従関係だっけ？　でも主従関係だと今まで通りだからニュアンスが伝わらないしなあ。
[p]
[image layer=2 page=fore storage="data3/立ち絵/大蔵りそな/res_m_0_0_09.png"]
それからしばらくりそなが不貞腐れたので、機嫌を直すのが大変だった。
[p]
[layopt layer=2 page=fore visible=false]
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
[jump storage="scenario/本編/L11_02F.ks" target="*MAIN"]
