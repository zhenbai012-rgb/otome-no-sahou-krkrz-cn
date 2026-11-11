; engine include skipped: AVG2/header.s

*MAIN
[eval exp='"Scenario\\RootAfter.s"']
[eval exp='"Scenario\\selectAfter.s"']
[qlie tag="Filedmon" arg=""]
[savepoint arg="0"]
[scenetitle arg="\"百万長者と結婚する方法\"|\"９月上旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/アフター/U32_01C.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg14a.png"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[playbgm storage="data1/音楽/bgm12.ogg"]
[voice storage="data12/ボイス/v_lun33053.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ユーシェはデザインが遅れているみたいじゃないか」次の授業のため、ホールへ向かって移動していたらルナ様から尋ねられた。
[p]
[voice storage="data12/ボイス/v_lun33054.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「進みが悪いのは気付いていたが、割と深刻な問題になっているとまでは思わなかった。今朝の車内で、ユーシェが珍しく、ぽつりと一言分の弱音を漏らしていた」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
ああ……ルナ様の前では弱気な自分を隠しているユーシェが、一言とはいえ本音を口にするなんて。
[p]
[voice storage="data12/ボイス/v_lun33055.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「確か去年も同じことを言ったが、君が厳しい言葉を掛ける役を買って出てあげるべきなんじゃないか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_08.png"]
[voice storage="data13/ボイス/v_asa33119.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、私が言うまでもなく厳しいことを言われたというか……その、りそな様が」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
[voice storage="data12/ボイス/v_lun33056.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、なんだそれは。詳しく聞きたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
ルナ様に話してもいいものだろうか。とは思ったけど、ここまできて隠せるものでもないので、ユーシェの弱い部分は明かさずに、遅れていること、それについてりそなが厳しい意見を述べたことを話した。
[p]
[voice storage="data12/ボイス/v_lun33057.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ほう、りそなが。さすがは私の親友、反撃できない相手に正論を叩きつけるとは容赦無いな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
僕の妹を親友と呼んでくれて、ありがとうございます。
[p]
[voice storage="data13/ボイス/v_asa33120.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「昨年のピリピリしていた頃のユルシュール様なら、じゃあ自分で描いてみせなさいと反論しそうなものですが」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data12/ボイス/v_lun33058.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そうしたら、本当にデザイナーの役を取りあげられるかもしれないじゃないか。彼女はもう、私との勝負から逃げたりしないし、打たれ強くもなっているよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data13/ボイス/v_asa33121.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様からはそう見えるのでしょうか？」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data12/ボイス/v_lun33059.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「恋人の君では気付きにくいのかな。栄光の座を一度手にしてしまうと、どんなに辛い思いをしようと、その感動を忘れることなんてできないんだろう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data12/ボイス/v_lun33060.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「それが恋人と共に得たものなら尚さらじゃないのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data13/ボイス/v_asa33122.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そう……ですね。あの感動をもう一度味わえるのなら、どんな困難な道でも歩める気がします」
[p]
[faceimg file="朝日/ASA_F_1_0_03"]
あの輝いていたユーシェの笑顔は、僕が一生忘れることのない類の記憶だから。
[p]
[voice storage="data12/ボイス/v_lun33061.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もっとも、今年の最優秀賞自体は、私が手にするつもりだが。こちらは一年分の煮え湯を飲まされたんだ。覚悟しておけ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data13/ボイス/v_asa33123.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「は、はい」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
[voice storage="data12/ボイス/v_lun33062.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「とはいえ雪辱のためには、不戦勝なんて曖昧な結果はこちらとしても非常に困る。ユーシェには今年で一番のデザインを仕上げてもらいたい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data12/ボイス/v_lun33063.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「その為の覚悟が足りないんじゃないか。私が最優秀賞を取ったら、朝日をこちらへ返してもらうかな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data13/ボイス/v_asa33124.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そ、その話はもう、お許しください」
[p]
[faceimg file="朝日/ASA_F_1_0_22"]
[voice storage="data12/ボイス/v_lun33064.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、駄目か。ユーシェがやる気になるんじゃないかと、割と本気で思ったんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_08.png"]
それはそれとして、ルナ様が勝てば、本気で僕を取りもどすつもりなのでしょう？なんて大それたことは言えないので、ルナ様が必要としてくれていたら嬉しいな程度の妄想に留めておいた。
[p]
[voice storage="data12/ボイス/v_lun33065.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、顔が赤い。もしかして本気で口説けば、私に落とされてくれるのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data13/ボイス/v_asa33125.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様は他家のメイドの勧誘をしないと仰られました」
[p]
[faceimg file="朝日/ASA_F_1_0_21"]
[voice storage="data12/ボイス/v_lun33066.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「このメイドめ。それなら恋人として口説くのはどうだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data13/ボイス/v_asa33126.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それもルール違反だと、私の恋人に昨年仰られていました。お許しください」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data12/ボイス/v_lun33067.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はあ、自分が惨めだ。こんな未練がましい女になんて、なるつもりはなかったんだが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
[voice storage="data13/ボイス/v_asa33127.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいえ、ルナ様は私を困らせるためにからかわれているだけです。敬愛する貴女を惨めだなんて思ったことはありません」
[p]
[faceimg file="朝日/ASA_F_1_0_06"]
じとりと見つめられた。困った僕は微笑みかえした。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
今日は戯れが過ぎますので、どうかこの辺りでお許しください、お優しいルナ様。
[p]
[voice storage="data12/ボイス/v_lun33068.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data13/ボイス/v_asa33128.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data12/ボイス/v_lun33069.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「今日の夕食は私の好物を作るように。チョイスは君に任せる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data13/ボイス/v_asa33129.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_1_0_06"]
自分の奉仕で喜んでいただけるのなら、全霊を込めてご用意いたします。
[p]
[voice storage="data12/ボイス/v_lun33070.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ふん。卒業するまで、私は君をこき使ってやるんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_09.png"]
[voice storage="data13/ボイス/v_asa33130.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、楽しみにしております。なんなりとお命じください、ルナ様」
[p]
[faceimg file="朝日/ASA_F_1_0_07"]
[voice storage="data12/ボイス/v_lun33071.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「言ったな。知ってると思うが私は厳しいぞ……と言いたいが、まずは私自身のためにも、ユーシェのやる気を引きだすことを優先してほしい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data13/ボイス/v_asa33131.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。昨日からその方法を考えてはいるのですが、中々良いアイデアが思いつかず……」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
[voice storage="data12/ボイス/v_lun33072.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うーん、こちらでいくら考えてみても、結局のところはユーシェ次第だからな……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_08.png"]
割と早めに教室を出て時間があるせいか、二人して廊下で首を捻ってしまった。
[p]
[voice storage="data12/ボイス/v_aeo33001.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「デザイン以外のことに思考を割く時間があるとは、君らしくないな。桜小路ルナ」
[p]
[position layer=10 page=fore left=940 top=0]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data12/ボイス/v_lun33073.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、これもデザインの一環だ。私の想像力を掻きたてるために、良い引き立て役の準備をしなければいけない」
[p]
[position layer=1 page=fore left=$c_left top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_04.png"]
[voice storage="data13/ボイス/v_asa33132.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いいえルナ様、引き立て役ではなく、今年も勝たせていただくつもりで私たちは挑みます」
[p]
[faceimg file="朝日/ASA_F_1_0_06"]
[voice storage="data13/ボイス/v_asa33133.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「って、えええええええ。おに」
[p]
[camera gmode1="square" gtarget1="position" gfade1="out" gtime1="500" gcycle1="25" gx1="10" gy1="0" gz1="0"]
[faceimg file="朝日/ASA_F_1_0_17"]
[stopbgm]
まさかのお兄様だった。「おに」まで口から出かかって、ルナ様には自分の正体を明かしてないことを思いだした。
[p]
[playbgm storage="data1/音楽/bgm05.ogg"]
[voice storage="data13/ボイス/v_asa33134.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「鬼は外」
[p]
[faceimg file="朝日/ASA_F_1_0_07"]
[playse storage="data5/効果音/se021.ogg" channel="1"]
[voice storage="data12/ボイス/v_lun33074.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「学院長代理殿。また随分と暇そうに廊下を歩いていますね、お元気ですか？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_00.png"]
[voice storage="data12/ボイス/v_aeo33002.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「暇というわけではない。むしろ君を呼びつけた場合に、誰が行くかとごねられては時間の無駄だと思ったからこそ、俺自らが探してここまでやってきた」
[p]
[fx kind="effect" motion="def"]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_lun33075.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私を探していたのですか。ごねたりなどはしませんから、放送で呼んでくれれば良かったものを」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
いいえ、お兄様の方が正しいと思います。もし放送で呼ばれたなら、恐らくルナ様は「焦れて自分から来るまで放置してやれ」と仰っていたはずです。
[p]
[voice storage="data12/ボイス/v_lun33076.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「で、何の用でしょうか？　次の授業が控えているため、話があるなら早めに済ませてもらいたいのですが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data12/ボイス/v_aeo33003.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「その授業なら、君が到着するまで自習をして待つように指示している。つまり、時間の制限はないということだ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
ルナ様の眉がぴくりと動いた。勝手な真似をされて、文句の一つでも言おうと思ったのかもしれないけれど、相手が相手なので、言っても意味がないどころか、時間を取られると判断したみたいだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_08.png"]
[voice storage="data12/ボイス/v_lun33077.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「では尚さら手短にお願いします。みんなを待たせては申し訳ない。私自身も遅れて到着し、顰蹙をかいたくありません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data12/ボイス/v_aeo33004.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クク、こちらも忙しい身だ、手早く話そう。雑誌『プリヴィレージュ』のコンクールに応募し、デザイン選考を通過したようだな。山吹から連絡を受けた」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data12/ボイス/v_lun33078.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ああ、そのことですか。そういえば、海外のコンクールに応募したきっかけには、学院長代理のアドバイスもありましたね。礼を申しあげます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data12/ボイス/v_aeo33005.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「優れたものが評価されるのは当然の結果だ。まだ雑誌では発表されていないが、パリの編集部へ向かいデザイン画を確かめてきた」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_lun33079.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「は？　わざわざパリまで？　いやそれは……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_07.png"]
冗談でしょう。でなければ馬鹿じゃないですか、という言葉をルナ様は呑みこんだ。兄には辛辣なルナ様と言えど、フランスまでの旅行代と移動時間を考えて、哀れに思ったのだろう。
[p]
[voice storage="data12/ボイス/v_aeo33006.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それだけのためではない。十月から開催されるコレクションの打ち合わせも兼ねて、仕事で立ちよったついでだ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
それでも忙しい仕事の合間を縫って編集部まで足を運んだわけで、ルナ様の目は「暇人だな」と言いたそうに歪んでいた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data12/ボイス/v_aeo33007.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「デザイン画のコピーは学院にあるようだが、本物を見なければ、デザイナーの奥底にある意思が伝わって来ない。君のデザインにはそれだけの時間を割く価値があると思った故だ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data12/ボイス/v_lun33080.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「はい。嬉しく思います」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_02.png"]
嬉しさの欠片も伝わってこない表情でルナ様は礼を述べた。
[p]
[voice storage="data12/ボイス/v_aeo33008.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「そのデザイン画だが――実に素晴らしいものだった」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_lun33081.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data12/ボイス/v_aeo33009.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「君の作品は提出物も含め楽しみにしているが、その中でも今回のデザインは珠玉の出来と言って良いだろう。コンクールへの応募作品として相応しいものだ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data12/ボイス/v_aeo33010.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「以前、磨けば光ると君を評したが、あれから一年をかけての着実な成長を目の当たりにした。天才はその才能に溺れ、努力を怠りがちだが、その心配は無用だった。君は努力の才能も兼ねそなえている」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
その登場に動揺して気付くのが遅れたけど、兄はすでにルナ様を対等な相手として扱っている。今では僕もお兄様に恐怖を感じることはなくなったけど……とても対等とは言えない。ルナ様が少し羨ましい。
[p]
[voice storage="data12/ボイス/v_lun33082.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そこまで誉められると逆に気味の悪いものですが、今はお言葉通りに頂戴しましょう。ありがとうございます」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_03.png"]
[voice storage="data12/ボイス/v_aeo33011.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クク、俺は明らかなる才能に対して、皮肉や挑発などを口にするつもりはない。それだけは信用してもらいたいものだ……だが」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
兄の口端が僅かに曲線を描いた。これも挑発ではなく、楽しんでいるのだろうか。
[p]
[voice storage="data12/ボイス/v_aeo33012.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「コンクールで評価されるものは、デザイン画ではなく衣装だ。昨年の学院のショーでは、縫製の細かい点が残念だったものだが……今回は問題ないのだろうな？　あの完成度のままなら、とても海外では通じない」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
その指摘は耳の痛い話だったらしい。平静を保っていたルナ様が、眉間に皺を寄せた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_06.png"]
[voice storage="data12/ボイス/v_lun33083.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ここまで誉め言葉一辺倒だとは思っていましたが、やはりオチがありましたか。その方がよほど有意義ではありますが」
[p]
[voice storage="data12/ボイス/v_lun33084.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「とはいえ、まだ出来ていないものに最善を尽くしますと述べても、それは当然のことです。縫製の腕も一年で向上したつもりです。良い結果が出るのをお待ちください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_00.png"]
[voice storage="data12/ボイス/v_aeo33013.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「フン、随分と自信のない口ぶりだが、まあいいだろう。本当に技術が上がっているなら良し、もし落選したとしても、君ほどの人間ならば、敗北は己の弱点と向きあうための原動力となる」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_aeo33014.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「とはいえ、パタンナーには良い人材を確保している。昨年の衣装の型紙を引いた人間ならば、今回も心配はいらないだろう……」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data13/ボイス/v_asa33135.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ？」
[p]
[faceimg file="朝日/ASA_F_1_0_16"]
意外な言葉が出てきたから、場違いなのはわかっていたのに声をあげてしまった。
[p]
[voice storage="data12/ボイス/v_lun33085.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「いや、何を言っているのですか。昨年の衣装の型紙を引いたのは、この小倉ですが」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data12/ボイス/v_aeo33015.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「なに？」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
お兄様の目が眇められた。僕は思わず一歩下がりかけてしまった。
[p]
[voice storage="data12/ボイス/v_aeo33016.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「おまえはジャンメール家の末妹のパタンナーを務めたのではなかったのか」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_lun33086.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「元は私の班でした。が、どこぞの誰かが、後出しで妙なルールを追加したもので、班が分裂したに過ぎません。昨年の私の班のパタンナーは、一貫して小倉が務めました」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data12/ボイス/v_aeo33017.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ほう……」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
兄が品定めでもするかのように視線を向けてきた。「才能」という言葉に関してまだ自信の持てない僕は、とても目が合わせられず、彼の視線に耐えるしかなかった。その視線を遮るように移動したのはルナ様だ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data12/ボイス/v_lun33087.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「要件はこれで済みましたか？　それではそろそろ授業へ向かいたいのですが」
[p]
[position layer=1 page=fore left=540 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data12/ボイス/v_aeo33018.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ククク、最後まで友好的な姿勢は見せず、か。それもいいだろう、君は自由にするといい……が、授業には一人で向かってもらう」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_lun33088.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「なに？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_08.png"]
[voice storage="data12/ボイス/v_aeo33019.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺が探していたのは君だけではない。そこにいる者と二人で話したいことがある。このおと――」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[stopbgm]
[voice storage="data13/ボイス/v_asa33136.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わあああああーっ！」
[p]
[camera gmode1="random" gtarget1="position" gfade1="out" gtime1="infinity" gcycle1="25" gx1="10" gy1="10" gz1="0"]
[font size="40:40"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_1_0_10"]
[playbgm storage="data1/音楽/bgm21.ogg"]
お、おおお「おと」っ、弟？　男？
[p]
[camera gmode1="random" gtarget1="position" gfade1="out" gtime1="0" gcycle1="25" gx1="10" gy1="10" gz1="0"]
[font size="24:24"]
どちらにしても、兄がとんでもないことを言いだしそうになったので遮った。彼に明かされるまでもなく正体のバレそうな、男のような声が出てしまった。
[p]
[voice storage="data13/ボイス/v_asa33137.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの！　私に話があるのでしたら、場所を変えても良いでしょうか！？」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
[voice storage="data12/ボイス/v_lun33089.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「小倉と？　どういうつもりでしょうか。もしまた二人での食事などに誘うつもりなら――」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_05.png"]
[voice storage="data12/ボイス/v_aeo33020.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「食事？」
[p]
[fx kind="effect" motion="def"]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_09.png"]
[voice storage="data13/ボイス/v_asa33138.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「きゃあああああーっ！」
[p]
[camera gmode1="random" gtarget1="position" gfade1="out" gtime1="infinity" gcycle1="25" gx1="10" gy1="10" gz1="0"]
[font size="40:40"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_1_0_10"]
今度は女性らしい声が出せたと思う。
[p]
[camera gmode1="random" gtarget1="position" gfade1="out" gtime1="0" gcycle1="25" gx1="10" gy1="10" gz1="0"]
[font size="24:24"]
ただ、我を忘れてもおかしくないほど危なかった。そういえば昨年、お兄様が僕に執着する違和感の言い訳として、過去に口説かれた経験があると、いま思えばとんでもない嘘をルナ様についたままだった。
[p]
[voice storage="data13/ボイス/v_asa33139.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様、どうかお願いいたします！　学院長と二人にさせていただけないでしょうか！」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
[voice storage="data12/ボイス/v_lun33090.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「あ、ああ、構わないが……どうしてそんなに動揺するんだ。もしかして君、過去に付きあっ――」
[p]
[fx kind="effect" motion="def"]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_07.png"]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33140.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「恐らくいま、ルナ様が考えているような事実はありません。私の元主人のりそな様のお兄様に当たる方なので、恐らく大蔵家関連の話だと思われます」
[p]
[faceimg file="朝日/ASA_F_1_0_03"]
[voice storage="data12/ボイス/v_lun33091.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「うん？　それなら、まあ、私は遠慮した方が良さそうだが。他家の内情を耳にしても、ろくなことはないからな。だけど君、本当に大丈夫なのか」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_2_01.png"]
[voice storage="data13/ボイス/v_asa33141.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「大丈夫です。色々と和解しました」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
この一年の間に、お兄様とは「取り決め」を交わしました。だから問題ないのです。
[p]
[voice storage="data12/ボイス/v_lun33092.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかった。それでは一人で授業へ向かう。だがもし何かあれば、すぐ私のケータイへ連絡を入れられるようにしておけ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_1_0_01.png"]
[voice storage="data13/ボイス/v_asa33142.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ありがとうございます、お優しいルナ様」
[p]
[faceimg file="朝日/ASA_F_1_0_00"]
[layopt layer=1 page=fore visible=false]
僕に心配そうな目を向けてくれた後、ルナ様は振りかえらずにホールへ向かっていった。その颯爽とした姿が凛々しいと思う反面、お側を離れて申し訳ありませんという気持ちも残る。今世の僕はユーシェに尽くします。どうか来世ではあなたの僕でいられるようにと願った。
[p]
[voice storage="data12/ボイス/v_aeo33021.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「遊星。食事とはなんだ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_m_0_0_09.png"]
そして僕には厄介な説明が残されていた。さて、どうしたものだろう。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[position layer=10 page=fore left=$center top=0]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[stopbgm]
[voice storage="data12/ボイス/v_aeo33022.ogg"]
[font color="#99ccff"]大蔵衣遠[/font][r]「立ったままで話すには、少々長くなる――適当な椅子へ座れ」
[p]
[playbgm storage="data1/音楽/bgm34.ogg"]
生徒はホールに集まっているため、教室はどこも無人だった。誰のものかもわからない椅子を引き、兄はその上へどっかと座りつつ、長い足を組んだ。
[p]
[playse storage="data5/効果音/se310.ogg" channel="1"]
[voice storage="data13/ボイス/v_asa33143.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そ、その前にお兄様、お願いがあります。どうか学院内では、私の性別と申しますか……」
[p]
[faceimg file="朝日/ASA_F_1_0_12"]
[voice storage="data12/ボイス/v_aeo33023.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ちっ。この俺に、女の振りをするための仮の名前を呼ぶなどと、気色の悪い真似をしろというのか。昨年のショーでは進行を滞らせないために、やむを得ずその呼称を使ったが、本音を言えば気味が悪い」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_06.png"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「…………」
[p]
[faceimg file="朝日/ASA_F_1_0_13"]
[voice storage="data13/ボイス/v_asa33144.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「大蔵の名をいただいているにも関わらず、家名を汚すような真似をして申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
[voice storage="data13/ボイス/v_asa33145.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「もし話が長くなると言うのなら、学院長室へ入れてはいただけないでしょうか。そうすれば、せめてこの偽の髪だけでも外したいと思います」
[p]
[faceimg file="朝日/ASA_F_1_0_03"]
[voice storage="data12/ボイス/v_aeo33024.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「元より無駄な時間はないと言っている。それと、元の髪のままその服を着ている方が不気味だ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_02.png"]
[voice storage="data13/ボイス/v_asa33146.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_1_0_12"]
言われて当然のことだけど、やっぱりお兄様にこの姿を見られるのは辛いなあ。
[p]
[voice storage="data12/ボイス/v_aeo33025.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だが桜小路にも話していないとは予想していなかった。何故あの女に協力を求めない。あれは才能だけではない、信用できるだけの器を持っている」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33147.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい……彼女のことは信頼しています。ですが事が事なので、軽率に打ちあけられることでもなく、時期を窺っております」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data12/ボイス/v_aeo33026.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「フン。なるほど、迂闊な真似を控えていることは評価しよう」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
迂闊な真似と言えば、ルナ様にはユーシェとキスをしているところは見られてしまったけれど。
[p]
[voice storage="data13/ボイス/v_asa33148.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お兄様があれほどまで彼女を評価してくれていることに、感謝を覚えるほどです」
[p]
[faceimg file="朝日/ASA_F_1_0_00"]
[voice storage="data12/ボイス/v_aeo33027.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クク、仮にも大蔵家の人間が、他家の、それも女を相手にそこまで従属しているとはな」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data12/ボイス/v_aeo33028.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だがそれは恥ではあるまいよ。奴のそれは王者の資質。才に溺れず、鍛錬を怠らず、あとは運気を得ればどこまでも昇っていくだろう。故に敵対心を向けられていることに、俺はいささかの恐怖を覚える」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data13/ボイス/v_asa33149.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お兄様が？」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data12/ボイス/v_aeo33029.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「よしんばおまえがジャンメール家の末妹ではなく、桜小路と想いを通わせていたならば、俺はその関係を認めなかっただろう」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data12/ボイス/v_aeo33030.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「奴がその気になり、おまえを焚きつけて大蔵の家を手中にしようと乗りだせば、俺はあの輝かんばかりの才能を全力で潰さなければならなくなるところだった」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data13/ボイス/v_asa33150.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そ、そのようなことはありえません！　彼女にそのような欲があることも……この不肖の弟が、敬愛するお兄様を差しおいて、そのように大それた真似を考えることもありえません」
[p]
[faceimg file="朝日/ASA_F_1_0_15"]
[voice storage="data12/ボイス/v_aeo33031.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それはそうなってみなければわからない。可能性の話だ。だがおまえはジャンメール家の末妹を選んだ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33032.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「あの少女は才能こそあるが、至って善人であるし、純粋だ。権力に対する野心は乏しい」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data12/ボイス/v_aeo33033.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「仮におまえと結託して俺に歯向かったところで、脅威にもならない。故に交際を許した」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
そうかもしれない。ユーシェは「遊星さんは大蔵家の頭首となるくらいの気概を見せてください」程度のことを口にするものの、それは明らかに本気じゃないし、その為の政略なんて想像もしたことがないだろう。
[p]
[voice storage="data12/ボイス/v_aeo33034.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「今日はその話だ。夏季休業期間を利用して、ジャンメール伯と顔を合わせてきたらしいな」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_00.png"]
[voice storage="data13/ボイス/v_asa33151.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ……はい。ジャンメール家の皆様には、温かく迎えていただきました。その節はお口添えをいただき、ありがとうございます、衣遠兄様」
[p]
[faceimg file="朝日/ASA_F_1_0_07"]
[voice storage="data12/ボイス/v_aeo33035.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「伯爵から俺の元に連絡があった。おまえのことを大層気に入ったらしい」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
[voice storage="data12/ボイス/v_aeo33036.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「その時点で話を付けてきた。遊星、おまえは卒業と同時にジャンメール家の末妹と籍を入れ、彼の家の一員となる」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33152.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ええっ！？」
[p]
[faceimg file="朝日/ASA_F_1_0_15"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
僕の知らないところで、僕の人生が決まっていた。
[p]
[voice storage="data12/ボイス/v_aeo33037.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「おまえが正式にジャンメール家の一員となった暁には……つまり大蔵家の人間でなくなれば、家族との邂逅を認めよう。俺がその場を設けてやる」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_04.png"]
[voice storage="data12/ボイス/v_aeo33038.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「卒業時の成績次第では、俺の社でパタンナーとして使うことも考えておく。おまえが望むのなら、せいぜい励め」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_03.png"]
昨年のフィリコレの後、僕がお兄様から提示された条件がこれだった。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=10 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg15a.png"]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
曰く「約束通り、おまえが卒業するまでの間は在学を認めよう。ただし兄妹を除いて、家族との接触は許さない。これを破れば俺はおまえの安全を脅かす」。「三年の間、おまえが小倉朝日になりきれば、大蔵家の人間がどれほど探そうと、遊星として見つかることはない。それは俺にとって好都合だ」とのことだった。そして「三年ののちには、大手を振って家族と会えるようにしてやる。ただし、その為の交渉をまとめる必要がある。それまでは大人しくしていろ」と言われた僕は、兄を信じて従った。敵対した時はこれほど恐ろしい人はいなかったけど、一度味方になれば、こんなに頼もしい人もそうそういない。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=10 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
まさかユーシェと結婚しろ、なんて話になるとは思わなかったけど。だけどそれは望むところかもしれない。大蔵家の名前に拘りはない。ユーシェも一生を共にすると言ってくれているし、僕も今は彼女と歩んでいきたい。少し世間のカップルよりは結ばれるのが早いけど、望まぬ相手というわけでもない。兄の望み通りにできて、家族と顔を合わせることも許されるのなら、全てが認められている今を迷わずに選ぶべきだ。これは僕の意志だ。お膳立てをしたのが兄であっても、この道を笑いながら進むのは、紛れもない僕の意思なんだ。
[p]
[voice storage="data13/ボイス/v_asa33153.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「わかりました」
[p]
[faceimg file="朝日/ASA_F_1_0_00"]
[voice storage="data12/ボイス/v_aeo33039.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ん？」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33154.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「一度は見放したこの弟に、これほどまでの華やかな道をご用意いただき、ありがとうございます、お優しい衣遠兄様」
[p]
[faceimg file="朝日/ASA_F_1_0_06"]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33155.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「私は、笑って婿に行きます。大好きな人と結ばれて、目いっぱいの幸せをこの手で掴むことができます」
[p]
[faceimg file="朝日/ASA_F_1_0_07"]
その時には、目の前のひとと対等に話せるだろうか。兄に認めて欲しくて、僕は自分の目いっぱいの幸せをこの顔に表した。もし以前に今と同じことを言えば、兄に罵倒の言葉を浴びせられていたかもしれない。でも今のお兄様はそんな態度を示さず……。
[p]
[voice storage="data12/ボイス/v_aeo33040.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クク……」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33041.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ククッ、ククククク……ククッ、ハハハハハハ！」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33042.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ハハッ、ハハハハハハ！　ハーッハハハハハハハ！」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
大きな声で笑ってくれた。普段よりも遥かに肉親らしい色合いで。
[p]
[voice storage="data12/ボイス/v_aeo33043.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「遊星！　なんだその告白は、まるで婿ではなく嫁にいく妹のようだ！」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33156.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あ……そういえば、気味が悪いと言われておりました。申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_1_0_04"]
[voice storage="data12/ボイス/v_aeo33044.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「違う。今のは冗句だ。おまえをからかってみただけだ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33157.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「え……？」
[p]
[faceimg file="朝日/ASA_F_1_0_16"]
兄の[ruby text="かいぎゃく"]諧謔[/ruby]。それを僕は聞いたことがなかった。
[p]
[voice storage="data12/ボイス/v_aeo33045.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「大蔵家の束縛がなくなれば、おまえを粗略に扱う必要もあるまいよ。尤も、才能もないのであれば興味も持たなかっただろうが、今のおまえにはパタンナーとして使えるだけの実力があるようだ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33046.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「才能ある人間には勝利する権利がある。俺の用意した道を幸福だと言うのなら、それは自分の才能が導いた結果だ。いや……ジャンメール家の末妹と、二人でと言うべきか」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33047.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「才能ある少女に感謝するといい。あの日、あの衣装が認められなければ、俺はおまえを地の底へ落としていた」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33048.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺が大蔵家を掌握するためには、おまえを父の元へ放りこみ、共に従属させた方が都合は良かった。だがその計画を覆さざるを得ないほどに、彼女はあのステージにおいて輝きを放っていた」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33049.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「全ては才能が起こした感動ゆえだ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33158.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい。青のドレスを着た私の恋人は、誰よりも輝いていました」
[p]
[faceimg file="朝日/ASA_F_1_0_00"]
それだけは兄の計算でも予測できなかったと自信を持って言える。
[p]
[voice storage="data12/ボイス/v_aeo33050.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「これからは定まった道を行くがいい。先に用意されたものは、俺が演出した舞台だが、その上が幸せだと口にするのなら、せいぜい踊ってみせろ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33159.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いいえ、お兄様。たとえあなたが先回りしていたとしても、その道を歩むのは私の意思です。あなたの都合で用意した演出であろうとも、それを私が利用して幸せになるのです」
[p]
[faceimg file="朝日/ASA_F_1_0_00"]
[voice storage="data12/ボイス/v_aeo33050a.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「クク……おまえがこの兄を利用すると言ってみせるとはな。いいだろう。その代わり己の意思で進む限り、生易しい選択など存在しない」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33051.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「それでもおまえの意思で幸せだと言えるのか、俺たちが時代を終える時に確かめてやる」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33161.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい。いずれ私の愛する人たちと共に、青山の夜桜を観ながら盃を交わしましょう」
[p]
[faceimg file="朝日/ASA_F_1_0_07"]
[voice storage="data12/ボイス/v_aeo33052.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「小賢しい」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
兄は笑ってくれた。僕はそれを嬉しく思った。
[p]
[voice storage="data13/ボイス/v_asa33162.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ただ……近頃お兄様は、家庭の和を保つのに苦慮されていると、りそなより聞きました」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data12/ボイス/v_aeo33053.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ん？　あの愚かなる妹が、またくだらないことを口にしたか」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33163.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「もしも私がお兄様のお役に立てることがあるとすれば、そのお力になりたいと願います」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
[voice storage="data12/ボイス/v_aeo33054.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「フン、自立が手の届く場所にあると思って調子に乗るな。籠から出たばかりの小鳥が、この俺の力になることなどできるはずもない」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33164.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ボーヌにて拾いあげていただいた恩を生涯忘れるつもりはありません。たとえあなたが私を地の底へ落とそうと、です」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
[voice storage="data12/ボイス/v_aeo33055.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「図に乗るなと言っている。己を守ることすら満足にこなせるかも分からぬおまえに、ジャンメール家の末妹を支えつつ、他の人間の力になる余裕などない」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33056.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「この兄の力になりたくば、ジャンメール家を乗っとる程度の野心を見せろ。それができなければ、ただの足手まといだ。俺に関心を持つな」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
水量にして、海の上へ一滴の雫を垂らす程度だろうと、受けた恩を返せれば……と思っていたけど、それすら甘かったみたいだ。完全に拒否されてしまった。
[p]
[voice storage="data13/ボイス/v_asa33165.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「では逆に、縋ることはお許しいただけるでしょうか。お兄様のお言葉通り、恋人のみを見て生きていくのであれば、血の繋がった妹の成長だけが気がかりです」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data12/ボイス/v_aeo33057.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「案ずるな。あれは確かに愚かなる妹だが、俺にとって利用価値はある。この学院へ入れるつもりはなかったが……」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
りそなの入学には、大蔵の奥様の力が働いた。拒否しようとすれば、兄でさえ余程の体力を消費しなければいけなくなるという、彼女の最終手段だ。代償として、奥様の前でいい子を演じて観劇やお茶会に付きあわなければならない。
[p]
[voice storage="data12/ボイス/v_aeo33058.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「おまえと同じく、大蔵家からの束縛がなくなれば自由は与えてやるつもりだ。ただしこのことを奴の耳には入れるな」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33059.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「もしあの愚かなる妹が、この兄から解放される未来に縋って生きるようならば、即刻、地の底へ落とす」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33166.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「お兄様の思惑を妨害するつもりはありません。妹が無事に暮らせるのならば、余計な真似はいたしません。ですから、どうか彼女の未来を日の当たる方へ導いてあげてください」
[p]
[faceimg file="朝日/ASA_F_1_0_03"]
[voice storage="data12/ボイス/v_aeo33060.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「……それはあの女次第だ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
兄は優しくはあるけど、お人好しではなかった。機会は用意しても、わざわざそのタイミングを教えてあげるような人でもない。それでも、りそなのことを考えていてくれて安心した。本当に、心から興味がないわけではないということだ。それを知って安堵する僕を見て、兄は面倒くさそうに溜息を吐いた。
[p]
[voice storage="data12/ボイス/v_aeo33061.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「もはや愚かなる弟とは言わない……が、もう一度言っておこう。今のおまえに三人以上の未来を支える力はない」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33062.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「おまえが守るべきは、第一に己、そしてジャンメール家の末妹。その二名で定員は満たされている。そのどちらかを犠牲にするか、今以上の力を得ない限りは、全てが同時に崩れ落ちるだろうよ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33063.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「おまえは桜小路にも従属していたな。現に結果はどうだ。あの女はコンクールの審査を通過したが、お前の恋人は、昨年のショー以降、まるで成績を残せずにいると聞いている」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33167.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「さすがはお兄様、そのお耳に届いていましたか。私たちは結果が出せずに悩んでいます」
[p]
[faceimg file="朝日/ASA_F_1_0_13"]
[voice storage="data12/ボイス/v_aeo33064.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「桜小路のパタンナーはおまえだと言っていたな。俺としてはジャンメール家の末妹よりも、あの女を評価している。その才能を公の場へ出すために、おまえが奴を手伝うべきだと考えている」
[p]
[voice storage="data12/ボイス/v_aeo33065.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「だがおまえが、恋愛などという、くだらないものを優先するのであれば、自分の恋人の世話を四六時中してやることだ。[ruby text="ユルシュール"]あの女[/ruby]はその喜びを創造力に変える才能を持っている」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data12/ボイス/v_aeo33066.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ジャンメール家の末妹の作る服の魅力は、その直向な前へ進む意思が、作品に色濃く表れている点だと俺は考える」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
言われてみれば、ユーシェは、ルナ様に何度も負け、叩かれて、叩かれて、その結果、栄光を手にした。だけどその悔しさが決め手になったかというと……僕の励まし、みんなの応援、そんなものに触れたあとの方が彼女は良いデザインを生みだしていた気がする。そうだ。ユーシェは自分でも、誉めてもらえれば力が出ると言っていた。
[p]
[voice storage="data13/ボイス/v_asa33168.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そのように重要なアドバイスをいただけるとは、想像しておりませんでした」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data12/ボイス/v_aeo33067.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「昨年度のショーで最優秀賞を与えた生徒だ。学院長として成長させなければならない。それだけだ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
喋りすぎたと思ったのか、お兄様は席を立った。まさかこの兄が、気恥ずかしさを覚えるなんてことはないだろう。
[p]
[playse storage="data5/効果音/se309.ogg" channel="1"]
[voice storage="data12/ボイス/v_aeo33068.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「俺はこれからジュネーヴへ向かう。おまえが婚約を了承した件は、ジャンメール伯の元へ直に訪ねて報告をしなければなるまい。遊星、くれぐれも俺を裏切るなよ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33169.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「誓ってそのような真似はいたしません」
[p]
[faceimg file="朝日/ASA_F_1_0_09"]
[voice storage="data12/ボイス/v_aeo33069.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「その返事を真に受ける日が来るとはな。十月にはコレクションがある。次におまえと会うのは、その先になるだろう」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33170.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「文化祭にはいらっしゃらないのですか？」
[p]
[faceimg file="朝日/ASA_F_1_0_01"]
[voice storage="data12/ボイス/v_aeo33070.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「今年は昨年よりマシにはなったようだが、学生のお遊びの域を脱していない。この俺が興味をそそられるような催し物はなかった」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33171.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それでは一つだけ聞いておきたいことがあります。私の婚約者と、お母様のお墓参りに伺いたいと思います。どうか母の眠る場所を教えていただけないでしょうか」
[p]
[faceimg file="朝日/ASA_F_1_0_03"]
[voice storage="data12/ボイス/v_aeo33071.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「ん？　なるほど、そうか……だがそれも、ジャンメール家の一員となるまで待て。地図は用意しておいてやる」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[voice storage="data13/ボイス/v_asa33172.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい。ありがとうございます、お優しい衣遠兄様」
[p]
[faceimg file="朝日/ASA_F_1_0_07"]
[voice storage="data12/ボイス/v_aeo33072.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「フン、待たされておきながら『お優しい』もないものだ。まあそれも、おまえらしいのだろうよ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[cm]
[layopt layer=10 page=fore visible=false]
[stopbgm]
兄と、お互い笑顔を浮かべて別れることができるとは思わなかった。次に兄と話す時は、ユーシェも一緒……だといいな。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg15a.png"]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_09.png"]
[position layer=5 page=fore left=$left top=0]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_02.png"]
[position layer=10 page=fore left=$right top=0]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
[playbgm storage="data1/音楽/bgm23.ogg"]
だけど再会の時は１０分足らずでやってきた。
[p]
[cm]
[position layer=2 page=fore left=840 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_09.png"]
[voice storage="data12/ボイス/v_ufj33174.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「お兄様、ジュネーヴへ行かれるのですか？　これから空港までお見送りした方が良いでしょうか。あら、スーツに糸屑が。ぱっぱっ」
[p]
[voice storage="data12/ボイス/v_ufj33175.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「まだお時間があるのでしたら、今すぐに最高級の紅茶をお淹れいたします。サーシャ！　ひとっ走り行ってお兄様に相応しい最高級の茶葉を用意するのです！　さあ早く！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_09.png"]
[voice storage="data12/ボイス/v_sbj33013.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ああーら、不能には私の爪の垢でも煎じて飲ませればいいんじゃなぁい？　雑巾汁もたっぷりと絞ってあげる。ついでに唾も。ぺっぺっ」
[p]
[image layer=5 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_04.png"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_05.png"]
[voice storage="data12/ボイス/v_ufj33176.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「私のお兄様になんてことするんです！　この無礼者！」
[p]
[playse storage="data5/効果音/se022.ogg" channel="1"]
[voice storage="data12/ボイス/v_sbj33014.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「たとえお嬢様の命令でも、それだけは聞けないわぁーん！　ワッショイ・美！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_08.png"]
ユーシェとサーシャさんは、学院長室の中をところ狭しと駆けまわった。椅子に座るお兄様は、明らかな不快を示していた。
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[playse storage="data9/効果音/se013.ogg" channel="2"]
[playse storage="data5/効果音/se114.ogg" channel="3"]
[voice storage="data12/ボイス/v_aeo33073.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「遊星……これはどういうつもりだ？」
[p]
[voice storage="data13/ボイス/v_asa33173.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いえ、あの、遅れてホールへ入ろうとしたら、お腹が痛いフリをして私を探しに廊下へ出てきた彼女とばったり会いまして」
[p]
[faceimg file="朝日/ASA_F_1_0_05"]
[voice storage="data13/ボイス/v_asa33174.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ちょうど二人きりだったので婚約の件を話したら、その、見ての通りの大喜びとなりまして……お兄様が日本を旅立つ前に、どうしても会っておきたいと」
[p]
[faceimg file="朝日/ASA_F_1_0_02"]
[voice storage="data12/ボイス/v_ufj33177.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「オーッホホホホホ！　お兄様、当家の馬鹿メイドが言うことを聞かないものですから、この私自らの手でお茶をお煎れしました。急須を使うのは初めてですが、これでいかがでしょう？　お召しあがりあばずれ」
[p]
[position layer=2 page=fore left=$c_right top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_04.png"]
[voice storage="data12/ボイス/v_sbj33015.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「いま必殺の――美・鼻くそ」
[p]
[fx kind="effect" motion="フラッシュ点滅"]
[position layer=5 page=fore left=$c_left top=0]
[image layer=5 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[playse storage="data5/効果音/se127.ogg" channel="1"]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_0_15.png"]
[voice storage="data12/ボイス/v_ufj33178.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「なんてことするんです――っ！？　こっ、ここここの、馬鹿メイド！　私のお兄様にお謝りなさい！」
[p]
[voice storage="data12/ボイス/v_sbj33016.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「この男に謝るくらいなら、豚の尻の穴の皺でも舐めた方がマシよっ（♪マーシーよーっ）！」
[p]
[image layer=5 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data12/ボイス/v_ufj33179.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャ、今すぐに生豚さんを用意しなさい。私の言うことを聞かないメイドに、お尻の穴の皺を伸ばして舐めさせてあげます！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_1_1_05.png"]
お兄様のことを嫌いだと公言していたユーシェが、現金ではあっても、彼のことを好きになってくれて良かった。
[p]
[layopt layer=2 page=fore visible=false]
[layopt layer=5 page=fore visible=false]
[playse storage="data9/効果音/se013.ogg" channel="2"]
[playse storage="data5/効果音/se114.ogg" channel="3"]
[voice storage="data12/ボイス/v_aeo33074.ogg"]
[cm]
[font color="#99ccff"]大蔵衣遠[/font][r]「遊星、ジャンメール家の次女では駄目なのか？　屋敷へ行ったのなら顔を見ただろうが、末妹と同等の外見を備えていただろう。まだ独身とのことだ」
[p]
[image layer=10 page=fore storage="data3/立ち絵/大蔵衣遠/aeo_s_0_0_01.png"]
だけどお兄様からユーシェへの評価は少し下降した。すぐに戻るといいな。
[p]
[cm]
[fx kind="ef02" file="motion/シャッター縦" show="false" pri="950" rep0="bg/EC01"]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[fx kind="ef02" show="true"]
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
[jump storage="scenario/アフター/U32_01C.ks" target="*MAIN"]
