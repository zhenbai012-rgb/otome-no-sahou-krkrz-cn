; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"実録・アホの子ができるまで\"|\"７月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[qjump from="ResultStr[0]" root="_RouteFile"]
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
[image layer=0 page=back storage="data2/画像/bg/bg01d.png"]
[playbgm storage="data1/音楽/bgm11.ogg"]
フリルとレースだけで作ったブラウスに、箇所箇所で円形のカットを入れて大胆に。逆にスカートは短くタイトなチューリップで────いや、これだと舞台の上では、思ったより映えないかもしれない。客席からの興味を集めるには、そうだな、スカートは引きずるのを前提に裾を５ｍ伸ばして……うん、生地を幾層にも重ねることで、あえてフロアに立ったときのデコボコなフォルムを────いや、それでは鑑賞用に過ぎるか。審査には一般のお客さんも参加するんだ、美観ばかり追求して実用性に乏しいと悪印象を与えてしまうかもしれない。ではテーマ性を持たせてみるとか。たとえば……人生？　シンプルなワンピースをベースに、あちこちメジャーやＤカーブルーラーといったツール類をくくりつけ、全身で僕らの目指す道を表現────うん、テーマはともかく、縫製まったく関係ないね。図工だね。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
駄目だ。やる気だけはあるのに、気持ちがはやりすぎて空回りしてる。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
はあ。一度、机から離れてベッドへ寝転んだ。その休憩時間すらもったいないと焦る自分を抑えつける。今日から衣装製作が始まった。そのためのデザインを来週に決めることを考えれば、普段の授業でどんな課題を出されるよりも時間が足りない。一週間でどれだけのデザイン画を描けるだろう。そして数を描いたとして、その中から幾つ、ルナ様やユルシュール様に通用するものが生まれるだろう。その、デザインを決める日をＸデーに、自分のデザイナーとしての未来を賭けることにした。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
何も悲観的になっているわけではなく、衣装製作が始まれば、しばらくはデザインどころじゃなくなるからだ。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg30c.png"]
僕自身、クワルツ賞の時に任されたパタンナーの役割を務めたい気持ちがあって、そうなれば数ヵ月はデザインどころじゃない。それなら今後三年間、どっちつかずでいるよりも、可能性があればデザイン、もし何も見いだせなければパターンに打ちこむ。それがこの世界に残るための最善だと判断した。だから今回のデザインに、過去の自分の全てを出し切りたいし、悔いの残る時間を過ごしたくない。やる気だって充分だ。そう、そのくらいの覚悟をしてる。して……はいるんだけど。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
だけど盛りあがる気持ちとは裏腹に、描いたデザイン画の出来は一向に芳しくない。どうしてだろう。必死になればなるほど、想像力が貧弱になっていく錯覚にとらわれるのは。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg07c.png"]
人間は追いつめられると、感覚が閉じていくものなんだろうか。しばしばアーティストの人が吸ってはいけないものを吸ったりする事件が耳に入るけど、彼らは心身とも弛緩させることで何かの扉を開こうと思ったのかもしれない。でも僕は今のところ良くないことをするつもりがないので、別のストレスコーピングが必要になる。僕の癒し術はお風呂。それと料理──おいしいものが出来ればモアベター。うん。何か冷たいデザートでも作ろう。夏だし。そんなことをしてる暇はないよと、頭の何処かがうるさく警報を鳴らすけど、今はデザインと別のことに意識を向かわせるのが重要だと思いこんでみた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
そんな理由で始めた深夜の気分転換は──
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg31d.png"]
[position layer=12 page=fore left=1600 top=0]
[image layer=12 page=fore storage="data2/画像/cutin/cut015.png"]
──大当たり。
[p]
[layopt layer=12 page=fore visible=false]
[playse storage="data5/効果音/se153.ogg" channel="1"]
我ながらプチ感動した。葡萄のゼリーを作ってみたら、思いの外よく出来た。このまま自分だけで楽しむのが勿体ないくらい。もう一つ作って、ルナ様に持っていこう……あ、でも２時だ。もう寝ちゃってるかなあ。
[p]
[layopt layer=12 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj3403.ogg"]
[cm]
[font color="#99ccff"]ユルシュール＠女性の声[/font][r]「―――――――、――――。―――――？　――――――――？」
[p]
[cm]
[font size="12:12"]
[voice storage="data1/ボイス/v_sbj3070.ogg"]
[font color="#99ccff"]サーシャ＠中性的な声[/font][r]「――――、―――。――――――、―――――――――――――――――――？」ん？
[p]
[cm]
[font size="24:24"]
玄関の方から声がしたような？　でも今はゼラチンを混ぜてるから、キッチンを離れられない。
[p]
[voice storage="data1/ボイス/v_ufj3404.ogg"]
[cm]
[font color="#99ccff"]ユルシュール＠女性の声[/font][r]「―――――――――！　――――――――――――――――――――――。――――――――――」
[p]
[cm]
[font size="12:12"]
[voice storage="data1/ボイス/v_sbj3071.ogg"]
[font color="#99ccff"]サーシャ＠中性的な声[/font][r]「―、―、―。――――――――――――――。―――――――――――――――――、――――――――――――――――――――――――、―――――――――――――――――？」やっぱり声が聞こえる……こんな時間に誰だろう。
[p]
[font size="24:24"]
[msgshow]
とりあえずゼリーの準備は終わったので、冷蔵庫に入れて冷やすだけの状態にした。声のする方へ向かおう。
[p]
[voice storage="data1/ボイス/v_ufj3405.ogg"]
[cm]
[font color="#99ccff"]ユルシュール＠女性の声[/font][r]「―――――――！　――――――――――、―――――――――――――――。―――――――――――――――――――――――――！」
[p]
[voice storage="data1/ボイス/v_sbj3072.ogg"]
[cm]
[font color="#99ccff"]サーシャ＠中性的な声[/font][r]「――――――――――――――――、――――――――――――――――？」
[p]
[voice storage="data1/ボイス/v_ufj3406.ogg"]
[cm]
[font color="#99ccff"]ユルシュール＠女性の声[/font][r]「―――――――――――……！　――――――――――――！」
[p]
[voice storage="data1/ボイス/v_sbj3073.ogg"]
[cm]
[font color="#99ccff"]サーシャ＠中性的な声[/font][r]「　（／ω＼＊）　」
[p]
[playse storage="data5/効果音/se023.ogg" channel="1"]
[stopbgm]
わっ！
[p]
[font size="36:36"]
[playse storage="data5/効果音/se509.ogg" channel="1"]
な、なんだろう、壁になにかを投げつけた？　もしかしてただ事じゃない雰囲気？　喧嘩でもしてるなら止めに行かないと。
[p]
[font size="24:24"]
でも急ごうとしていた足は途中で止まった。玄関へ近付くにつれ、声がはっきりと聞きとれるようになり、その会話主たちが喧嘩をする間柄ではないと気付いたからだ。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/bg/bg03d.png"]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_05.png"]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data1/ボイス/v_ufj3407.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャ、私の言うことが聞けないんですの？　いまは一枚でも多くのデザイン画を描かなければなりませんの。そう、今からなら……明け方までに最低でも１０枚。普段の倍のスピードで描かないといけませんわ」
[p]
[playbgm storage="data1/音楽/bgm32.ogg"]
普段？　天才肌のユルシュール様が、そんなに普段からせっせとデザイン画を描いてる印象ってないけど……シャシャっと一発で決めちゃうイメージだ。
[p]
[voice storage="data1/ボイス/v_sbj3074.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ですが用紙がなければ何もできないでしょう？　お嬢様が目覚めた頃には枕元へ用意しておきます。さ、おやすみなさいプリンセス」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_06.png"]
[voice storage="data1/ボイス/v_ufj3408.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いいえ、寝ませんわ。私のような凡人が、ルナのような天才に挑むんですのよ？　普段通りの生活を送って勝てるとでも思っているんですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
凡人？　ユルシュール様は謙遜してるのだろうか。だけどサーシャさん相手に謙遜……するかなあ。あ、思わず聞き耳立ててた。人の会話を盗み聞きなんてよくない。
[p]
[voice storage="data1/ボイス/v_ufj3409.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「描いて描いて、倒れるまでは描きつづけますわ！　眠るのはその時で構いませんの。今回を逃せば、製作が終わるまではルナと勝負する機会がありませんわ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"]
[voice storage="data1/ボイス/v_ufj3410.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私はクワルツ賞のときのような思いは二度としたくないのですわ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_05.png"]
[voice storage="data1/ボイス/v_sbj3075.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お静かに、お嬢様。この時間とは言え、誰が突然来るかわかりませんよ？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_09.png"]
[voice storage="data1/ボイス/v_ufj3411.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「誰もいませんわ。そこの階段から下りてこない限り、ここには誰も来ないはず――」
[p]
[voice storage="data11/ボイス/v_asa3548.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あのー、いかがなさいましたか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[stopbgm]
[voice storage="data1/ボイス/v_ufj3412.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「！？」
[p]
[font size="36:36"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
[voice storage="data1/ボイス/v_sbj3076.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あ……そういえばダイニングの奥は、朝日さんの部屋でしたね。あれまお嬢様、大・失・敗」
[p]
[font size="24:24"]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_05.png"]
[playbgm storage="data1/音楽/bgm22.ogg"]
[voice storage="data11/ボイス/v_asa3549.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「用紙とおっしゃられていましたが、デザイン画を描くための用紙ですか？　でしたら私の部屋にございますから、お分けして……」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3413.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「よっ、用紙の買い物の話を知っている……どっ、どこから聞いていましたの！？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_05.png"]
[voice storage="data11/ボイス/v_asa3550.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どこから……今までキッチンに居たのですが、こちらの方から大きな音が聞こえてきたので、ダイニングへ移動しました。たしか普段の倍、デザイン画を描くというお話だったような……」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
[voice storage="data1/ボイス/v_ufj3414.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_17.png"]
[voice storage="data1/ボイス/v_sbj3077.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ああ……あの、お嬢様が机を叩いて、花瓶をひっくり返したときですか。ごめんね朝日さん、後片付けは済ませておいたので、花瓶代を倍額弁償で許してもらえるかな。八千代さんには明日話しておくよ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data1/ボイス/v_ufj3415.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャ……それっ、それどころではありませんわ。朝日に、私たちの会話を聞かれたかもしれませんのよ……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_15.png"]
[voice storage="data11/ボイス/v_asa3551.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、お顔の色が優れないようですが……本日はサーシャさんの勧めに従って、お休みになられた方がよろしいのでは？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
ユルシュール様は驚愕の顔を浮かべたまま固まっていて、僕の問いかけにも返事がない。しばらくそのまま見守っていた。サーシャさんもにこにこ笑っていた。
[p]
[voice storage="data11/ボイス/v_asa3552.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……そういえばご自分のことを凡人と仰られていましたが、そんな謙遜をなさらなくてもユルシュール様には才能があると思います」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[playse storage="data5/効果音/se149.ogg" channel="1"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_07.png"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_07.png"]
[voice storage="data1/ボイス/v_ufj3416.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「！！！」
[p]
[font size="29:29"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_07.png"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_07.png"]
[voice storage="data1/ボイス/v_ufj3417.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャ、今すぐ朝日を私の部屋へ連行しますわよ！　拘束してよ！」
[p]
[font size="24:24"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_07.png"]
[voice storage="data11/ボイス/v_asa3553.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様、最後だけ子どもみたいな言葉になってしまって……え、あれっ？　わわっ、サーシャさん待って、担がないで――わ、わーっ……むぐっ！」
[p]
[fx kind="effect" file="effect/effect01" motion="振動" value1="0" value2="30" shake="1" shake="1"]
[layopt layer=2 page=fore visible=false]
[faceimg file="朝日/ASA_F_5_0_15"]
[playse storage="data5/効果音/se215.ogg" channel="1"]
[voice storage="data1/ボイス/v_sbj3078.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「深夜に大声を出しちゃ駄目だよ」
[p]
[faceimg file="サーシャ/SBJ_F_1_0_04"]
サーシャさんが僕の体を優しく、しかし有無を言わさず担ぎあげた。
[p]
[fx kind="effect" motion="def"]
場合によっては退避ないし抵抗という選択肢もあったけれど、ひとまず悪意だけは感じられなかったので為すがままに任せてみた。
[p]
[fx kind="effect" motion="def"]
[cm]
[stopbgm]
[image layer=0 page=back storage="data2/画像/bg/bg10c.png"]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_06.png"]
[voice storage="data1/ボイス/v_ufj3418.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「ですわ」ユルシュール様は困惑を浮かべた表情で、自分の顎をつまんでいた。
[p]
[playbgm storage="data1/音楽/bgm03.ogg"]
だけど困惑しているのは僕も同じで、一体なぜ彼女の私室へ連れて来られたのだろう。凡人とか謙遜の話をした辺りで、連行するのを決めたみたいだけど……普段が自信家だから、ちょっとでも謙遜したなどとは思われたくないのかもしれない。
[p]
[voice storage="data1/ボイス/v_ufj3419.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「困りましたわ……実に困りましたの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"]
[voice storage="data11/ボイス/v_asa3554.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、今日のことは話すなと言われれば、一切口外はいたしません」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3420.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「信用できませんの。朝日はルナのメイドですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_09.png"]
[voice storage="data11/ボイス/v_asa3555.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、いくらルナ様と言えど、他人のプライバシーの侵害になるようなことは話しません」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3421.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「では実はいまルナが起きていて、明日の朝に『深夜に騒がしいようだが何があった？』と聞かれたら、なんて答えるんですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
[voice storage="data11/ボイス/v_asa3556.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様にお会いしましたと伝えるだけで、特に会話の内容までは話しません」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3422.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「では会話の一部が聞こえていて、デザイン画やルナに勝てないという[ruby text="くだり"]件[/ruby]が聞こえていたら、なんと説明するんですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
[voice storage="data11/ボイス/v_asa3557.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
[stopbgm]
[playse storage="data5/効果音/se1010.ogg" channel="1"]
[voice storage="data1/ボイス/v_ufj3423.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「やはり信用できませんわーっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_05.png"]
[stopbgm]
[playse storage="data5/効果音/se029.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3558.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ももも申し訳ありません！　違うんです、ちょっと言い訳を考えただけで、咄嗟に言葉を思いつかなかっただけなんです！」
[p]
[fx kind="effect" motion="ぴょこ" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_15"]
[voice storage="data1/ボイス/v_ufj3424.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんな様子をルナの前で見せたら、即座に隠し事をしているとバレますわ。もっと必死に隠してもらわないと困りますわ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
[voice storage="data11/ボイス/v_asa3559.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……最善は尽くします」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
だけどそれで信用できないと言われても、事実に対して嘘を付けばどうしたって矛盾は出てくるし、僕にだってどうしようもない。
[p]
[voice storage="data1/ボイス/v_ufj3425.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「一応聞いておきますけど、今すぐ私に仕える気はありませんわよね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_05.png"]
[voice storage="data11/ボイス/v_asa3560.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……はい、できません。申し訳ありません」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
特に今は最後になるかもしれない覚悟でデザインに挑んでる。ルナ様の付き人を辞めて、学校から去るわけにはいかない。
[p]
[voice storage="data1/ボイス/v_ufj3426.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わかりましたわ……では、こういたしますわ。サーシャ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
[voice storage="data1/ボイス/v_sbj3079.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ウィ」
[p]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_00.png"]
[voice storage="data1/ボイス/v_ufj3427.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「今すぐ朝日の部屋を捜索して、何か人に言えないような秘密を探してくるのですわ。それを以て、お互いの口封じにいたしますの」
[p]
[position layer=1 page=fore left=890 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_00.png"]
[voice storage="data11/ボイス/v_asa3561.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「駄目ですーっ」
[p]
[font size="29:29"]
[fx kind="effect" motion="振動継続" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_07.png"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_07.png"]
[faceimg file="朝日/ASA_F_5_0_15"]
仮に部屋を徹底的に調べられたら、男である物的証拠が出てくる。基本的にバレるようなものは持ちこんでないけど、万が一のための替えのウィッグ。あれだけは良くない。
[p]
[font size="24:24"]
[fx kind="effect" motion="def"]
[voice storage="data11/ボイス/v_asa3562.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「部屋だけはどうか……むぐっ！」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_sbj3080.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「大声は駄目だって。隣の部屋は僕だからいいけど、さらにその隣は北斗なんだ。あの子は音に敏感だよ」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_03.png"]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_06.png"]
[voice storage="data1/ボイス/v_ufj3428.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「うー……ん、勝手に部屋を調べるのは気が引けてきましたわ。ただでさえ今は、お互いにデザインで競いあっている身ですし……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_03.png"]
[voice storage="data1/ボイス/v_ufj3429.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日。自分の落ち度とは言え、私は人に知られたくない話を聞かれてしまいましたの。というよりも、ルナにだけは知られるわけにはいきませんわ。それは私がこの国へ来た意味がなくなることと同じですの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
もがいていたら憐れに思ってくれたのか、ユルシュール様の口調が頼みこむ風に変化した。
[p]
[voice storage="data1/ボイス/v_ufj3430.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私はどうしても安心したいのですわ。そのために貴女の秘密を一つだけ教えていただきたいんですの。私も自分の秘密があるから人には決して喋りませんわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_03.png"]
[voice storage="data1/ボイス/v_sbj3081.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お嬢様は秘密を守るためなら、口止め料でもお支払いになるでしょう」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data1/ボイス/v_ufj3431.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、それでも構いません。ですが、金銭の繋がりでは必ずうっかりが生まれてしまいますわ。人に心からの注意を求めるためには、秘密の共有が一番の鎖になると思いますの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_00.png"]
ユルシュール様の必死さが伝わってきた。そこまで下手に出られると、僕も本当に申し訳ない気持ちになるんだけど……。でも、でもごめんなさい。僕の秘密だけは、話すわけにいかないんです。
[p]
[voice storage="data1/ボイス/v_ufj3432.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「無理強いしていることは承知ですわ。慰謝料が必要なら、在学中はお支払いいたします。どうか貴女の秘密を教えてください」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_03.png"]
[voice storage="data11/ボイス/v_asa3563.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様……先ほど玄関で聞いた話ですが、それほど必死になって隠すような秘密だとは思えません。ただユルシュール様が努力をして、ルナ様の実力を認めている。それだけのことではありませんか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3433.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、それだけですわ。それだけのことをルナに知られるわけにはいきませんの。私が必死に努力をしているなんてことは……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_06.png"]
[voice storage="data11/ボイス/v_asa3564.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「私には、ユルシュール様が何を恐れるのかわかりません。努力をして、それを知られることをなぜ恐れるのですか」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3434.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですから、全て聞こえていたのでしょう？　私には才能が無いからですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_00.png"]
[stopbgm]
[voice storage="data11/ボイス/v_asa3565.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは、謙遜でしょうか？　私もユルシュール様のデザイン画は見たことがあります。その才能に憧れました。羨ましいと思っています。ルナ様と同じほどの才能を持った方だと思っています」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3435.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それは、何百、何千と描いたものの中から、特に優れたものしか人には見せていないからですの。見栄と思っていただいて構いませんわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
[voice storage="data11/ボイス/v_asa3566.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それを見栄と言われても、誰でも同じことをすると思います。失敗もあれば、期日に間に合わせようとして、無理やり搾りだしたデザインを使わざるを得ないときも……」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3436.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あの子に、それがありますの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
[playbgm storage="data1/音楽/bgm32.ogg"]
[voice storage="data11/ボイス/v_asa3567.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3437.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナにそれがありますの？　朝日が部屋へ行った時、あの子が当たり前のように描いているデザイン画が、人より一度でも劣っていたことがありますの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
あ……。ない。言われてみれば、ルナ様のデザインを見て、僕が口を出せると思ったことは一度もない。あまりに自然と才能の形が生みだされるから、違和感を覚えることも忘れていた。僕が普通だと考えた「失敗作」が、あの人の手で描かれたことはなかった。たとえ本人が気に入らない作品でも、僕から見れば垂涎の一品だ。ルナ様が普通じゃないことに気付いたと察したのか、ユルシュール様はサーシャさんに命じて、棚から一冊のファイルを持ってこさせた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_06.png"]
[voice storage="data1/ボイス/v_sbj3082.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「開いていただけますか」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa3568.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え……あ、はい……」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3438.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それは、私が先週描いたデザインの一部ですわ。遠慮はいりません。感想を聞かせていただきたいんですの」言われるままにぱらぱらとファイルをめくってみる。決して人より劣ってはいないけれど、その先を生みだすための下敷きとなるデザインだったり、どこかで見たことのあるデザインばかりだった。たとえばこれ……今月のクワルツ・ド・ロッシュに載っていたものと似てる気がする。
[p]
[voice storage="data1/ボイス/v_ufj3439.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日は同じ雑誌を見ているからわかりますわよね？　それは、今月の記事で見たデザインが気に入ってしまい、その影響が頭から離れないまま、それでも無理やり描こうとして生まれたものですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
[voice storage="data1/ボイス/v_ufj3440.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですからその『表に出さないもの』のファイルに入れたんですの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_06.png"]
[voice storage="data1/ボイス/v_ufj3441.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いま見ても悔しく思いますわ。雑誌の服を作ったパタンナーと同じ方にそのデザイン画を見せれば、一度世の中に生みだされたものと同じ服ができるでしょうね。これでは猿真似と変わりませんわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_03.png"]
僕にも覚えのある話だ。だけどデザイン画に限らず、人の影響を受けた「まま」の作品を世に出してしまうのは、誰でも一度は経験をしたことがあると思う。それでもユルシュール様は自らの才能を恥じるように目蓋を伏せた。悔しさよりも、悲しさが表れた顔をしていた。
[p]
[voice storage="data1/ボイス/v_ufj3442.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナは天才ですわ。それは間違いありません」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
[voice storage="data1/ボイス/v_ufj3443.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それをわかっていても、私はあの子に負けたくないのですわ。だけど自分の才能が及ばないことも自覚してしまいました。ですから彼女の倍以上の努力をするしかないのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
[voice storage="data1/ボイス/v_ufj3444.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でもあの子の前で、ボロを着て泥の中を進むような姿は見せたくないのですわ。私はあくまで白鳥でなければいけませんの。たとえ水の中でもがいていても、優雅な姿で毎日を送らなければならないのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_06.png"]
[voice storage="data11/ボイス/v_asa3569.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……先ほどおっしゃっていた見栄、なのでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
自分で聞きながら、僕は「違う」とはっきり思った。女性の見栄は時として大きな力になるし、その心をネガティブに捉えようとは思わない。だけど、ユルシュール様の表情は、それだけじゃないことを語っている。
[p]
[voice storage="data1/ボイス/v_ufj3445.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もちろん見栄もありますわ。ですがそれ以上に、悔しいんですの。私は、スイスの服飾学校へ通っていた時に――むぐっ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_03.png"]
[voice storage="data1/ボイス/v_sbj3083.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「お嬢様、待って」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_07.png"]
[position layer=2 page=fore left=618 top=740]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_02.png"]
サーシャさんは手近にあったクッションをユルシュール様の口へ押しつけた。小さく首を振ってユルシュール様の言葉を遮る。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_06.png"]
[voice storage="data1/ボイス/v_sbj3084.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「彼はルナ様の従者ですよ。今から話そうとしていることは、貴女が、この国へ来た理由の全てです。打ち明けてしまって良いのですか？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_06.png"]
サーシャさんは、僕を警戒しているわけではなく、ユルシュール様の確認のために話を止めたみたいだ。その証拠にこちらは見向きもしない。自分の主人だけを見ている。僕も、半ば脅迫紛いにここへ連れて来られたと思っていた。こんな真剣な話を打ち明けられるとは思っていなかったから、ユルシュール様に確認しておくことにした。
[p]
[cm]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa3570.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様。私は、話が聞こえてしまったとは言っても、ユルシュール様の才能を疑ったりはしていませんでした」
[p]
[position layer=2 page=fore left=390 top=0]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_01.png"]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data11/ボイス/v_asa3571.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「自分がルナ様に及ばないと謙遜したことを聞かれ、恥じて、怒っているものだと勘違いしていました。ですから今までの話も、打ち明けられなければ気付くことはなかったかもしれません」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
そう。サーシャさんはこの先を止めたけど、ここまでの話の時点で、軽々しく部外者に話せる内容じゃなかったはずだ。
[p]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_01.png"]
それなのに打ち明けてくれたのには理由がある？　それを確かめてたくて聞いてみた。
[p]
[voice storage="data11/ボイス/v_asa3572.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうして私に？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3446.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……朝日はいま、勘違いをしたと言いましたけど」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_06.png"]
[voice storage="data1/ボイス/v_ufj3447.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その朝日の勘違いが、長続きしないからですわ。だって用紙を買いに行かせたあとの話を全て聞いていたのでしょう？　私には自分の才能がないことを晒すしかなかったのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"]
[voice storage="data11/ボイス/v_asa3573.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「い、いえ、ユルシュール様に才能がないだなんて、言われなければ思いもよらないと言いますか……正直に言えば、今でも素晴らしいデザインを生みだせる方だと思っています」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3448.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それは買いかぶりというものですの。朝日は一時的に忘れているだけですわ。私が口にしたことを思いだせば、ルナより劣っていることに気付くはずです」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_02.png"]
[voice storage="data11/ボイス/v_asa3574.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様が口にしたこと？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
なんだろう。思いだそうとはするけど、情報量が多かった上に、そのあと慌てさせられたからすぐには出てこない。
[p]
[voice storage="data1/ボイス/v_ufj3449.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「思いだせませんの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_03.png"]
[voice storage="data11/ボイス/v_asa3575.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい……申し訳ありません、すぐには」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3450.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「時間が経てばきっと思いだすのですわ。でもいま思いだしてもらわなくては、私がもう一度言わなくてはならなくなりますの。だからもう一度よく考えていただきたいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
[voice storage="data11/ボイス/v_asa3576.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うー……ん。申し訳ありません、思い当たりません」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_ufj3451.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……仕方ありませんわね。ではもう一度言いますわ。私は、クワルツ賞のときのような思いは二度としたくない、と言ったのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_09.png"]
[voice storage="data11/ボイス/v_asa3577.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「クワルツ賞のとき……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
そういえば言ってたような？でもクワルツ賞のときに辞退したのはルナ様で、ユルシュール様が辛い思いをする理由はなかったような？
[p]
[voice storage="data11/ボイス/v_asa3578.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ライバルであるルナ様の辞退を悲しく思った……とか」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3452.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、朝日は意外と鈍かったんですのね。これなら黙っていてもバレなかったかしら」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
[voice storage="data1/ボイス/v_sbj3085.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「いいえ。放っていたら気付いたでしょう。情報を整理していけば、すぐに」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_06.png"]
情報……ユルシュール様は衣装製作に関わらず、一人でデザイン画を描いていて……あ、そういえば八千代さんから受賞の話を聞いたときに、気付けばいなくなっていたような？さらにはその前……桜屋敷で古雑誌を整理していたとき、やけにクワルツ・ド・ロッシュ誌の発売日を気にしていたような……随分とクワルツ賞について詳しくご存知だったし、あまつさえ参加してもいいとまで言っていたけれど……。
[p]
[voice storage="data11/ボイス/v_asa3579.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もしかして、ルナ様が受賞したあの回に、ユルシュール様も応募していたのですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
口にしてから配慮が足りなかったと気が付いた。でもユルシュール様は怒らずにいてくれて、その代わりに、苦みの混じった笑顔を浮かべながら目を逸らした。
[p]
[voice storage="data1/ボイス/v_ufj3453.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナは初めて応募したコンテストで一次審査通過。私はスイスに居た頃から、欧州のコンテストに何度も応募して、未だに一度の受賞経験もありませんの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
[voice storage="data1/ボイス/v_ufj3454.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「公の場で二人の結果が出たのは初めてでしたから……悔しかったですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_06.png"]
ユルシュール様は過去のこととして余裕を見せようとしたんだと思う。でも失敗した。その可憐な唇を赤くなるほど噛みしめる。
[p]
[voice storage="data1/ボイス/v_ufj3455.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私はこのことをルナはおろか、八千代にも話していませんの。もう気付いているとは思いますけど、はっきりとした形で負けるのが怖かったのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_02.png"]
[voice storage="data1/ボイス/v_ufj3456.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「笑ってしまいますわね。普段あれほど強がっている私が、公の場で負けるのを恐れて、応募したことすら付き人であるサーシャにしか話せなかったんですもの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_09.png"]
応募してから発表までは二カ月間。三月と言えば、ユルシュール様が日本へ着いたばかりの頃で、自信と希望に満ちあふれていた時期のはずだ。それでも、勝負の開始のゴングを避けた。それもルナ様には隠して一方的に。人によっては卑怯だと捉えるかもしれない。だけどプライドの高い彼女が、その間にどれほど自らを恥じて傷ついていたかは、想像するにあまりある。
[p]
[voice storage="data1/ボイス/v_ufj3457.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そんな私の器の小ささを知っているのは、自分と、サーシャ、それといま知った朝日だけですの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_06.png"]
[voice storage="data1/ボイス/v_ufj3457a.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「このことをルナに知られるくらいなら、死んだほうがマシですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_05.png"]
[voice storage="data11/ボイス/v_asa3580.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「器が小さいなどとは思いません。ですが、勝負を避けた理由を知りたいとは思います」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[voice storage="data11/ボイス/v_asa3581.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「正直に言えば、私はまだルナ様とユルシュール様に決定的な差があるとは思っていません。たとえ十枚の中からでも、千枚の中の一枚でも、優れたデザインを生みだせることに変わりはありません」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data11/ボイス/v_asa3582.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そのユルシュール様が、ルナ様に負けるのを恐れた理由はなんですか？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_sbj3086.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「その理由は、お嬢様が先ほど君に聞いてもらおうとした話だよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_01.png"]
サーシャさんはまだ情報の開示を認めなかった。ユルシュール様に向けて首を振る。
[p]
[voice storage="data1/ボイス/v_sbj3087.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「それはお嬢様の内心に関わる大切な話だと僕は思ってるんだ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_09.png"]
[voice storage="data1/ボイス/v_sbj3088.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「だからこちらの勝手な都合を押しつけて申し訳ないけれど、君にも協力を求めたいんだ。この話を聞いたら、お嬢様の言うとおりに秘密を一つ教えて欲しい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_01.png"]
[voice storage="data11/ボイス/v_asa3583.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_sbj3089.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「些細なことでもいい。僕のお嬢様を安心させるための、誓いの証が欲しい」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_09.png"]
[voice storage="data11/ボイス/v_asa3584.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
困った。サーシャさんの言うとおり、僕は彼女たちに従う義務はなくて、一方的に断ることもできる。
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_01.png"]
[stopbgm]
でもそうすれば、露見を恐れてユルシュール様は間違いなくスイスへ帰る。ひょっとしたらルナ様とも疎遠になってしまうかもしれない。今の彼女はそれほど弱い人に見える。そしてもう一つ。卑怯な真似をしてでも服飾の世界で勝負をしたいという気持ちが、こんな格好で性別を偽る自分の姿と重なった。話の内容によっては性別のことではなく、大蔵の人間であることを明かそう。それだけで秘密の価値としては充分なはずだ。
[p]
[voice storage="data11/ボイス/v_asa3585.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「わかりました。ユルシュール様のお話のあとに、私の秘密を打ち明けます」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3458.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ありがとう。本当に勝手を押しつけているのに……感謝いたしますわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_08.png"]
普段の彼女は鳴りを潜めて、ごく普通の、自分の未来に悩める女の子がそこにいた。
[p]
[voice storage="data1/ボイス/v_ufj3459.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私が逃げた原因は、自分の思い上がりと劣等感によるものですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_06.png"]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_06.png"]
[playbgm storage="data1/音楽/bgm40.ogg"]
[voice storage="data1/ボイス/v_ufj3460.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「スイスの服飾学校にいた頃、私はクラスの中でも成績優秀者に入る部類でしたの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
それは……どこかで聞いたことのあるような話だ……。
[p]
[voice storage="data1/ボイス/v_ufj3461.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ファッションの本場、欧州の学校で成績が良いことに気を良くして、私は家でも学校でも今以上の自信家だったのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_02.png"]
[voice storage="data1/ボイス/v_ufj3462.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「本当に、あの頃は気付いていなかったんですの。校内では持て囃されていても、応募したコンテストは悉く落選。それすらも、審査員の見る目がないものだと思っていましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_00.png"]
なんだか……すごく僕と似た環境にいるような……。違う部分と言えば、僕には完璧すぎる兄がいて、ユルシュール様のような自信は持てなかったことだ。あ、ということは、ユルシュール様が劣等感を覚える対象になるのは……。
[p]
[voice storage="data1/ボイス/v_ufj3463.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「事実、担任はいつも私のデザインを褒めていましたわ。コンテストに出せば優勝間違いなし、落選しても、欧州は広いですからと慰めを言いそえて」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
[voice storage="data1/ボイス/v_ufj3464.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも私が三年生になって半年たった頃、ルナがデザインの勉強を始めましたの。メールでやり取りをしていた私は、先輩として純粋に彼女を応援しましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_02.png"]
[voice storage="data1/ボイス/v_ufj3465.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そしてある日。学校に入りたいと言っていた彼女を驚かせようと、そのデザインをデータでもらい、学校へ持っていったんですの。私の作品として提出し、教師からのアドバイスを伝えてあげようと思ったんですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_01.png"]
[voice storage="data11/ボイス/v_asa3586.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「それは、親切だったんですね？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3466.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ。朝日も人に贈り物をするときは驚かせてあげたいと思うでしょう？　その程度の軽い気持ちだったのですわ。まだデザインの勉強を始めて一ヵ月目のルナを喜ばせようと思ったんですの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_00.png"]
その先を聞くことに、一度待ったをかけたかった。でも話し手はユルシュール様だ。彼女の語りは止まらない。
[p]
[voice storage="data1/ボイス/v_ufj3467.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナのデザインを見た担任はまず驚き、次に、目を輝かせて私を褒めたたえましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_02.png"]
[voice storage="data1/ボイス/v_ufj3468.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「本当に感動した眼差しというものを初めて知りましたわ。今までのデザインで、一番素晴らしいと言われましたの。これが本当に優れたものを見た人間の反応なのだと、ただ呆然としましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
ごくりと唾を飲みこんだ。ユルシュール様の話のはずなのに、僕は自分がその場にいることを想像した。
[p]
[voice storage="data1/ボイス/v_ufj3469.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「何度も何度も絶賛されましたの。その声を聞いた他の教師たちも集まってきて、まるでパーティーの主役のようでしたわ。数枚の中からならともかく、たった一枚で、ですのよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_03.png"]
[voice storage="data1/ボイス/v_ufj3470.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それは、私が人生で初めて味わった屈辱でしたわ。まるで、魔法のドレスと共に、顔まで別人に変えられたシンデレラのように。唖然としていた私も、次第に悔しさが込みあげてきましたの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_06.png"]
[voice storage="data1/ボイス/v_ufj3471.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「教師たちは、その作品をコンテストに出そうと言いました。私は怒るわけにもいかず、まだ未完成だからと断りましたわ。逃げるように職員室を出る私を、教師たちはさぞ不思議に思ったことでしょう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_02.png"]
救いを求めるようにサーシャさんに視線を向ける。だけど彼は目を閉じて、黙って彼女の思い出を聞いていた。
[p]
[voice storage="data1/ボイス/v_ufj3472.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私はそのとき初めて卑怯な真似を……ルナを喜ばせようとして、したことなのに……その事実を伝えなかったんですの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_06.png"]
[voice storage="data1/ボイス/v_ufj3473.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それどころか、なんとかして担任のあの目を私に向けさせようと、必死になってデザイン画を描きましたわ。普段の何倍も描きました。悔しさが私に疲れを感じさせなかったのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_05.png"]
[voice storage="data1/ボイス/v_ufj3474.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも教師たちの反応は、いつもの優しい言葉ばかり。ルナのデザインを見た時のように、本物の感動は卒業まで得られませんでしたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"]
[voice storage="data1/ボイス/v_ufj3475.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それまでの私が、いかに教師から甘やかされていたかわかりましたわ。それは家柄のこともあるでしょうし、単に期待をされていなかったのかもしれませんわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_06.png"]
[voice storage="data11/ボイス/v_asa3587.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも、今のユルシュール様は……ルナ様に及ぶほどのデザインを描けています」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3476.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ええ、努力しましたもの。私もただ落ちこんでいたわけではありませんの。スイスの学校を卒業したのが九月。日本の学校の入学式が三月と聞いて、その半年間は死に物狂いでデザイン画を描きつづけましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_05.png"]
[voice storage="data1/ボイス/v_ufj3477.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その努力が報われたのか、その半年間で、少しは周りに認められるものを描けるようになりましたわ。卒業してからも何度も学校へ通って、何十枚かに一枚は、教師たちを驚かせることができましたの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_00.png"]
ここからが僕とユルシュール様の違いだ。僕はこの道を諦めようとしたけど、彼女はボロを着て、泥の道へ足を踏みいれてでも前に進んだ。
[p]
[voice storage="data1/ボイス/v_ufj3478.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「私はスイスでの進学を捨てて、ルナのいる日本へやってきましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
[voice storage="data1/ボイス/v_ufj3479.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その時は既に、劣等感に潰されそうだったんですの。ルナのデザインを超えられない、ルナのデザインのように感動されないと思う気持ちが、強烈なライバル心を生んだのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_02.png"]
[voice storage="data1/ボイス/v_ufj3480.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ルナ自身も、私がライバル視することを喜んでくれましたの。目標にし甲斐があると言ってくれて……彼女の知らないところで、どちらが優れているかは決着が付いているのに、ですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_00.png"]
[voice storage="data11/ボイス/v_asa3588.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「さすがルナ様、口は悪くてもお優しい」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_ufj3481.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「とはいえ私も劣等感の塊になっていましたから、ルナに弱気なところは見せられず、あの子もあの性格だから、今のような言い争いをする状態になってしまったのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_03.png"]
[voice storage="data11/ボイス/v_asa3589.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ああ……上手く噛みあえば、とても仲良くなれる二人なのに」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3482.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そういうわけで、私はルナの前で醜態を晒すわけにはいきませんの。そんなことになれば、いま自分を支えている気持ちが折れてしまいそうなんですもの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_05.png"]
[voice storage="data1/ボイス/v_ufj3483.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「本音を言えば、毎日水の中でもがいているようなものですわ。ルナの前では余裕を崩すわけにはいきませんし、夜になれば寝る時間を削ってデザイン画を描いて、それも彼女の倍は描かなければならないのですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_06.png"]
[voice storage="data1/ボイス/v_ufj3484.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あの子の側にいるのも、自分とどれだけ差が付いているかが、見えていないと不安なだけなのですわ。だけど、今でも、差は開いている気がして……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_06.png"]
[voice storage="data11/ボイス/v_asa3590.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そんなことはありません、私はユルシュール様のデザインが好きです」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3485.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ありがとう。朝日は、初めて私の部屋でデザイン画を見せたときにも、本物の輝いた目で褒めてくれましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_08.png"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa3591.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[cm]
[msgshow]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg04c.png"]
[image layer=3 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
そういえばリビングにいたユルシュール様は、デザイン画を見て感動した僕に「お互いがんばろう」と言ってくれた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=3 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/bg/bg10c.png"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_03.png"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data1/ボイス/v_ufj3486a.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「スイス時代の教師の目に劣等感を覚えて以来、人にデザインを見せる時は、相手の目を気にしてしまうようになりましたの」
[p]
[voice storage="data1/ボイス/v_ufj3487.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「その点、朝日は本物でしたから信頼できますわ。それと、その時に聞いた天才と呼ばれた兄と比較されるという話……少し、自分の姿と重ねあわせてしまいましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_08.png"]
くすりと自嘲気味に笑うユルシュール様は、ようやく普段の調子を取りもどしてきたように見える。
[p]
[voice storage="data1/ボイス/v_ufj3488.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「さ、これが今まで隠していた、本当は弱くて才能のない私ですわ。なにか聞きたいことはありまして？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_00.png"]
[playbgm storage="data1/音楽/bgm03.ogg"]
[voice storage="data11/ボイス/v_asa3592.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ええと、聞きたいことというわけではないのですけど」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_ufj3489.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですわ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_01.png"]
[voice storage="data11/ボイス/v_asa3593.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様が仰ってくださったように、恐縮ですが、自分と重ねあわせてしまいました」
[p]
[faceimg file="朝日/ASA_F_5_0_02"]
[voice storage="data11/ボイス/v_asa3594.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様のことを応援したくなりました。今度はこちらからお願いします。一緒にがんばりましょう」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「…………」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_1_11.png"]
[faceimg file="ユルシュール/UFJ_F_5_0_11"]
[voice storage="data1/ボイス/v_ufj3490.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「相変わらず朝日は素直ですわね。ルナと大違いですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_14.png"]
[voice storage="data1/ボイス/v_sbj3090.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「主人と性格が同じでは従者は務まらないと思うのですよ。同属嫌悪というじゃない」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_04.png"]
珍しく真顔でいたサーシャさんも、普段のおどけた調子に戻ってる。ユルシュール様の劣等感を覚える話は完全に終わったみたいだ。
[p]
[voice storage="data1/ボイス/v_sbj3091.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「さて、それじゃ朝日くんの秘密を教えてもらおうかな？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_03.png"]
うっ。そしてまたしても重い雰囲気になりそうな流れ。
[p]
[fx kind="effect" motion="ぴょこ" shake="1" shake="1"]
[playse storage="data5/効果音/se134.ogg" channel="1"]
どうしよう。ここまで打ち明けてくれたユルシュール様の誠意に応えるなら、自分が男だと言うべきだ。でも今後の共同生活について「それはさすがに無理ですわ」と一刀両断されたら返す言葉もない。そこを受けいれられなかったら、せっかく和解したのにすべてが崩壊する。やはりここは性別のことより、大蔵の子であることを明かしてお茶を濁すべきか……だけど、一番の秘密を告白してくれた彼女の気持ちには応えたい……！
[p]
[voice storage="data1/ボイス/v_sbj3092.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「なにを悩んでるの？　大丈夫、うちのお嬢様はグローバルな世界で生きてきてるから、大抵のことには寛容だよ。性別とか」
[p]
[position layer=2 page=fore left=$center top=0]
[image layer=2 page=fore storage="data9/立ち絵/サーシャ/sbj_m_1_0_00.png"]
[voice storage="data11/ボイス/v_asa3595.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ユルシュール様がお優しいのは、今の話を聞いていてよくわかりました。ですが私にも相当の覚悟がいる話で……」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
……あれ？　性別？
[p]
[stopbgm]
[playse storage="data5/効果音/se138.ogg" channel="1"]
引きつった笑いの僕に向けて、サーシャさんは自分の胸をぱんと叩いた。
[p]
[fx kind="effect" motion="ぴょこ" shake="1" shake="1"]
[voice storage="data1/ボイス/v_sbj3093.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ちなみに僕は知ってるよ。だって君、その道に入ってせいぜい半年か一年でしょ？　幼い頃からガチで続けてる僕から見れば、全然ぬるいもん」
[p]
[image layer=2 page=fore storage="data9/立ち絵/サーシャ/sbj_m_1_0_05.png"]
その道……ガチで続けてる……そういえばサーシャさん、学校では女装してたりしたから……。僕の[ruby text="ひみつ"]性別[/ruby]バレてる！
[p]
[font size="29:29"]
[layopt layer=0 page=back visible=false]
[image layer=2 page=fore storage="data9/立ち絵/サーシャ/sbj_m_1_0_04.png"]
[playse storage="data5/効果音/se149.ogg" channel="1"]
どどっ、どうしよう。というよりバレてるものはどうしようもないんだけど、この格好をして初めて他人から指摘された。
[p]
[font size="24:24"]
[layopt layer=0 page=back visible=false]
[layopt layer=1 page=fore visible=false]
[playbgm storage="data1/音楽/bgm20.ogg"]
[playse storage="data5/効果音/se159.ogg" channel="2"]
サーシャさんもやってることだから恥ずかしく思う必要はないんだけど、今まで自分が必死に隠そうとしてたのも気付かれてたと思うと、ははははは恥ずかしいいいいぃー！
[p]
[voice storage="data1/ボイス/v_ufj3491.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、なんですの？　何を二人で分かりあってますの？　そうだ、決めましたわ。朝日はその秘密を打ちあけていただきたいですわ。それ以外、認めませんわよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[stopse channel="2"]
お、追いつめられた……自分で言わなくても、もはやサーシャさんがバラす気満々だ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_05.png"]
何かがごくんと喉を下っていった。な、何から話そう。
[p]
[voice storage="data11/ボイス/v_asa3596.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、あの。ぼぼ、ぼ、僕は」
[p]
[fx kind="effect" motion="ぴょこ" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_17"]
[voice storage="data1/ボイス/v_ufj3492.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんですの？　よく聞こえませんわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3597.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぼぼっ、ぼっ、僕はですねっ。その、あのっ……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_ufj3493.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「なんですの？　というよりぼそぼそ話していて何も聞こえませんわ。ぼぼぼ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3598.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でっ、ですから僕はっ！　男なんです！」
[p]
[faceimg file="朝日/ASA_F_5_0_28"]
[voice storage="data1/ボイス/v_ufj3494.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「オホホホ、ほんとですの？　あら、すごいですわね。じゃあ男の体をしてるんですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
うん。今まで女と信じてくれていたなら、こんなものだよね。僕もルナ様から「私は男だ」って言われたら、似たような反応になると思う。
[p]
[voice storage="data11/ボイス/v_asa3599.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい、男の体です。まずはウィッグを取ります」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_ufj3495.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いいですわよ。どうぞ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data14/ボイス/v_yuu0840.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「←こんな感じです」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_04"]
[playse storage="data5/効果音/se215.ogg" channel="1"]
[cm]
[image layer=11 page=fore storage="data2/画像/bg/bg01c.png"]
[fx kind="effect" motion="振動継続" value1="20" value2="20" shake="1" shake="1"]
[layopt layer=1 page=fore visible=false]
[layopt layer=2 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj3496.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「ですのーっ！？」
[p]
[cm]
[cm]
[font size="36:36"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
[playse storage="data5/効果音/se_153.ogg" channel="2"]
[font size="24:24"]
[layopt layer=11 page=fore visible=false]
[fx kind="effect" motion="def"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_00.png"]
[voice storage="data11/ボイス/v_asa3600.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「男に戻ると、今まで着ていたメイド服が恥ずかしいのでウィッグを着けます」
[p]
[faceimg file="大蔵遊星/ASA_F_5_1_27"]
[voice storage="data11/ボイス/v_asa3601.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうでしょう。これで信じていただけたでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[playse storage="data5/効果音/se215.ogg" channel="1"]
[cm]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_ufj3497.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「ででっ、で、ですのですわですのですの……全く気付きませんでしたわ。胸は？」
[p]
[voice storage="data11/ボイス/v_asa3602.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「パ、パッドです」
[p]
[faceimg file="朝日/ASA_F_5_0_20"]
[voice storage="data1/ボイス/v_ufj3498.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「見せなさいですわ」
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3603.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
[playse storage="data5/効果音/se211.ogg" channel="1"]
僕がエプロンを脱ぎ、上半身を露にしてブラを外すと、ユルシュール様はですわですわと何度も繰りかえした。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3604.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「というわけで、恥ずかしいから着ます。そんなわけで、これが僕の秘密です」
[p]
[faceimg file="朝日/ASA_F_5_0_22"]
[voice storage="data1/ボイス/v_ufj3499.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「驚きましたわ……サーシャは気付いていたんですの？」
[p]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_sbj3094.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ウィ。恐らく深い事情があるのかと思い、彼の気持ちもよくわかるので今まで黙っていました。あと数年すれば僕たちでも騙せるようになりそうだけど、フッ、まだまだ甘いね」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_1_0_05.png"]
[voice storage="data11/ボイス/v_asa3605.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。甘くていいです。卒業したら男に戻るつもりなので」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3500.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それはやはり、フィリア女学院で学ぶために変装したんですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3606.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その通りです。女性しか募集がなかったので、やむを得ず女装したのですが、自分でもここまで上手くいくとは思っていませんでした」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3501.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「充分ですわよ。サーシャはわけのわからないことを言っていますけど、朝日の方がよほど女性に見えましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_sbj3095.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「キーッ！」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_1_0_08.png"]
[playse storage="data5/効果音/se124.ogg" channel="2" vol="200"]
サーシャさんはハンカチをぎりぎり噛んだ後、急に女装を始めた。女装道の先輩としてのプライドがあるみたいだ。
[p]
[playse storage="data5/効果音/se112.ogg" channel="1"]
[voice storage="data1/ボイス/v_sbj3096.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「やはり私の方が美しいよねえ……！　フフフ、フィリア女学院でも自ら正体を明かすまで、誰も気付かなかったしねえ？」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3607.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「というよりもショックでした。サーシャさんが男性だと明かしてもユルシュール様の同伴が認められているので、それなら僕も性別を偽る必要がなかったのかと……」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3502.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「サーシャは肉体はどうあれ、本国では『女性』と認められていますけど……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
お兄様に気付かれたら終わりだし、結局はこのままだっただろうけど。
[p]
[voice storage="data1/ボイス/v_ufj3503.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「というよりも、どうしてまだ女装しているんですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3608.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、はい。採寸などもあったので、今さら引くに引けなくなったと申しますか」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3504.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ああ、そうですわよね。私も下着でしたし……」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
ユルシュール様はそこまで言いかけて、はたと何かに気付いた。恐らく僕がいま考えているのと同じことだ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_ufj3505.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日は男性なのですよね？　見ましたの？」
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3609.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありませんとしか申し開きようがありませんと申しますか」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_ufj3506.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ありませんではありませんわよ？　サーシャ？　あなたも朝日が男性だと気付いていて、どうして私が下着姿になっているのを止めなかったんですの？」
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[playse storage="data5/効果音/se314.ogg" channel="1"]
[voice storage="data1/ボイス/v_sbj3097.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「私は全ての女装男子の味方……彼の正体を明かすなんて、その時点ではできませんでした。同じ苦しみを分かち合う私たちの誇りに賭けて……！」
[p]
[image layer=2 page=fore storage="data12/立ち絵/サーシャ/sbj_s_0_0_05.png"]
[voice storage="data1/ボイス/v_ufj3507.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「女装男子の誇りよりも大切な、ジャンメール家の使用人としての誇りを忘れているんじゃありませんの！？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
ユルシュール様は手近にあったＨカーブ[ruby text="ルーラー"]定規[/ruby]をサーシャさんの股間へ叩きこんだ。
[p]
[playse storage="data5/効果音/se023.ogg" channel="1"]
[playse storage="data9/効果音/se058.ogg" channel="1"]
[voice storage="data1/ボイス/v_sbj3098.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「ヘヴンッ……！」
[p]
[font size="36:36"]
[fx kind="effect" motion="フラッシュ"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_08.png"]
[playse storage="data5/効果音/se018.ogg" channel="2" delay="800"]
[voice storage="data1/ボイス/v_ufj3508.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日っ！」
[p]
[font size="24:24"]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[layopt layer=2 page=fore visible=false]
[playse storage="data5/効果音/se023.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3610.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ははははははい」
[p]
[fx kind="effect" motion="サイン振動" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_5_0_17"]
まさか僕も同じものを叩きこまれるんだろうか。恐怖で背筋が伸びきった。
[p]
[voice storage="data1/ボイス/v_ufj3509.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「敬虔な神の[ruby text="しもべ"]僕[/ruby]である私を穢した覚悟はできていますのね？　ジャンメール家では、ナルシスト過ぎて女性に害のないサーシャですら、緊急時以外は私の肌に触れるのを禁じていますわよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
神の[ruby text="しもべ"]僕[/ruby]の悪魔がいる……！　ユルシュール様の手にはＤカーブ[ruby text="ルーラー"]定規[/ruby]。Ｈカーブよりも形状が攻撃に適している。
[p]
[voice storage="data1/ボイス/v_ufj3510.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「しかも私だけではなく、他のクラスメイトのものも見ていますわね？　瑞穂や湊に至っては、一緒に入浴したと聞いていますけど、間違いありませんわね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3611.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。償っても償いきれるものではありませんが、入浴の一件以来、そういった事故は避けるようにしています。今後はいっそう気を付けますので、どうか卒業までは見逃していただけないでしょうか」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_ufj3511.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「許せと言われても、瑞穂が知ったらトラウマになりかねませんのよ？　大体、ルナは何を考えているんですの？　あの子がそんなことを許すなんて……」
[p]
[voice storage="data11/ボイス/v_asa3612.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、ルナ様にも本当の性別は話しておりません。僕は主人も欺いていることになります」
[p]
[faceimg file="朝日/ASA_F_5_0_13"]
[voice storage="data1/ボイス/v_ufj3512.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「……ですわ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[stopbgm]
深く頭を垂れる僕に対して、ユルシュール様は意外そうな声を発した。
[p]
[voice storage="data1/ボイス/v_ufj3513.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ……ルナも知らないことですの？　あの子にも話していない秘密でしたの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3613.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。このことを知っているのは、僕の妹と、幼なじみの湊……様。それとユルシュール様だけです」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3514.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そ、そうですの……ルナも知らない秘密を私に……ふうん」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
まだ機嫌が直ったとは言えないけど、ユルシュール様は小さく微笑みながらしばらく何事かを考えていた。
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
そして口を引き締めたと思ったら、頭を下げていた僕と同じ高さに視線を合わせてくれた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_ufj3515.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「貴方のしたことは許されることではありませんけど……今後、女性に迷惑が掛かることを一切しないと誓うなら、卒業までは黙っていてあげますわ」
[p]
[playbgm storage="data1/音楽/bgm03.ogg"]
[voice storage="data11/ボイス/v_asa3614.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3516.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「本来ならルナに話して放逐するところですけど、私もサーシャを女性として学校へ届け出ていますから、あまり人のことを責められる立場でもありませんの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_ufj3517.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いま全てを明らかにしても、瑞穂が塞ぎこんで、桜小路家の名前に傷が付くだけですわ。隠すなら、卒業まで徹底して隠し通しなさい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_ufj3518.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それに加えて、卒業後は１０年間、女性のための慈善活動を行うこと。これが私からの条件ですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3615.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ありがとうございます」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
湊は好意のみで許してくれたけど、ユルシュール様が寛容でいてくれたことには感謝しなくちゃいけない。もう一度深く頭を下げた。
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_ufj3519.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「……まあ、ルナの知らない秘密を話してくれたことは気分が良かったですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3616.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3520.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですから、ルナの知らないことを私が知ってると思うだけで心地いいのですわ。オホホホ、精神的な部分で優位に立った気分ですわー」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
ルナ様に対して、ライバル心が本当に強いんだなあ。ユルシュール様はにこにこしながら僕の頭をよしよしと撫でた。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_ufj3521.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「これからは私が影の保護者になってあげますわよ。いつでも頼るといいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3617.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。感謝いたします」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3522.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「それと朝日からも私にパタンナーとして協力を……あ、デザイナーとしてでも構いませんわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3618.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「いえ、ユルシュール様には見逃していただいた形ですし、今回は自分のデザインを捨てて、全面的に協力いたします」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3523.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3619.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その、本当は、今回でデザイナーとしての見込みがなければ、デザインの道は諦めて、パタンナーとして頑張ろうと思っていたんです」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data11/ボイス/v_asa3620.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですが先ほどのユルシュール様の話を聞いて、努力をすれば才能に勝てるという場面を見てみたくなりました。僕の今のままではとてもルナ様に及ぶデザインは描けませんが、ユルシュール様ならと思って」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data11/ボイス/v_asa3621.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様がルナ様に勝つ場面を見てみたいというのが今の本音です。それが自分のためにもなるのだと思います」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3524.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「勝手に朝日の将来を押し付けられても困りますけど、どうせルナには勝つつもりなのですわ。協力してくれるというなら、喜んでお受けいたしますわよ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3622.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。ユルシュール様のデザインが勝れば、僕のお兄様に対する劣等感も少しは消えると思うんです」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
ふふっ、とユルシュール様は微笑んでくれた。同盟成立だ。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
僕もユルシュール様も才能がないわけじゃない。だからこの道にしがみつきたい。でも本物には勝てない。そんな弱い物同士の肩の寄せ合いだった。
[p]
[voice storage="data1/ボイス/v_ufj3525.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「でも本当にいいんですの？　あなたは主人と敵対することになるんですのよ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3623.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様のデザインが選ばれたときは、製作にお尽くしいたします。それに元々は、僕一人でも戦うつもりでしたから。ルナ様も今回は対等に戦うことを認めてくれています」
[p]
[faceimg file="朝日/ASA_F_5_0_07"]
[voice storage="data1/ボイス/v_ufj3526.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、そうでしたわ。朝日もデザインを出すつもりでしたわね。では対等な相手に協力していただくのですから、私も朝日のことを使用人としてではなく、同じ目線で協力してもらわなくてはいけませんわね……あ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3624.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうされましたか？」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3527.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「いま気付いたのですけど、女装してまで潜入したということは、朝日の名前はもしかして仮のものですの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data11/ボイス/v_asa3625.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3528.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、そうでしたの。サーシャは本名のままで通していましたから気付きませんでしたわ。朝日の名前はなんて言うのかしら？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
大蔵遊星……でもこれを言うと、大蔵家のことも知られちゃうな。だけど仮で付ける男の名前も思いつかないし、ここまで話してるなら打ち明けてもいいだろう。ユルシュール様が黙っていてくれる条件は、卒業後も付きあっていくことが前提になっているし。
[p]
[voice storage="data14/ボイス/v_yuu0841.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「大蔵遊星です」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3529.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ユウセイさんですわね。覚えましたわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_sbj3099.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「大蔵遊星。『華麗なる一族』大蔵家の一員じゃないですか。君はジャンメール家にまるで劣らないセレブな人間だったんだね」
[p]
[position layer=2 page=fore left=$c_left top=0]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_07.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data1/ボイス/v_ufj3530.ogg"]
[font color="#99ccff"]ユルシュール[/font][r]「は？」
[p]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data14/ボイス/v_yuu0842.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そんなことはありません。僕はしょせん妾の子ですから」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_ufj3531.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「お待ちになって。え、よくわかりませんでしたわ。ジャンメール家に劣らない？　大蔵家というのは、どれほどの家柄なんですの？」
[p]
[voice storage="data1/ボイス/v_sbj3100.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「現在だけで比較するなら、桜小路家では比較対象にならない程の財産を持った家ですよ。はいこれお嬢様、去年の世界長者番付のここ」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
ユルシュール様の目が彼女の故郷までふっ飛んだ。ついでに両脇の髪束までまっすぐ跳ねあがったように見えた。
[p]
[position layer=1 page=fore left=2000 top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[playse storage="data5/効果音/se027.ogg" channel="1"]
しばらく固まっていた彼女は、我に返ると手にしていた[ruby text="ルーラー"]定規[/ruby]を放って、ぱたぱたと自分の服を叩いて埃を落とす仕草をしてみせた。
[p]
[playse storage="data9/効果音/se212.ogg" channel="2" vol="200"]
[voice storage="data1/ボイス/v_ufj3532.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「今まで数々の失礼を口にしてごめんあばずれ。それほどの家の出の方だとも知らず、私ったらお恥ずかしい真似をしてしまいましたわ」
[p]
[position layer=1 page=fore left=$c_right top=0]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[stopse channel="2"]
[voice storage="data14/ボイス/v_yuu0843.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「ごめんあそばせです。あと通常ご自身の感情に『お』は付けません。あと僕は苗字が大蔵というだけの人間です、畏まっていただくような立場ではありません」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3533.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そ、そうですの？　それでもあの、今後は対応を改めますわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data14/ボイス/v_yuu0844.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「それだとルナ様に勘づかれてしまう危険性があるので、どうかこれまでと同じ扱いをしてください。うっかり出てしまうと困るので、二人きりの時も朝日の名でお呼びください」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3534.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あ、あら、そうなんですの？　というよりも、普段から使用人として扱われて嫌だったりしませんの？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data14/ボイス/v_yuu0845.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「昔からの性分ですし、このお屋敷に入ってからも四ヵ月経ってます。もう慣れちゃいました。こんな生活も意外と楽しいですよ」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_ufj3535.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「朝日さんは心が広いんですのね、オホホホホ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data14/ボイス/v_yuu0846.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「あの、さん付けはやめてください。今まで通りの対応をお願いします」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3536.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「わ、わかってますわ！　わかってはいますけど、こちらも緊張してしまいますの。その、しばらくは許していただきたいですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
緊張しちゃ駄目なんだけど……。
[p]
[voice storage="data1/ボイス/v_sbj3101.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「あ、もしかして？　遊星さんが比較された天才の兄とは、大蔵[ruby text="イオン"]衣遠[/ruby]学院長代理のことですか？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_07.png"]
[voice storage="data14/ボイス/v_yuu0847.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
[voice storage="data1/ボイス/v_ufj3537.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そうなんですの！？」
[p]
[font size="24:48"]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[playse storage="data9/効果音/se806.ogg" channel="1"]
[voice storage="data1/ボイス/v_sbj3102.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「へえ……」
[p]
[font size="24:24"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_02.png"]
[voice storage="data1/ボイス/v_ufj3538.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「そ、それは比較対象とされるには、私以上の手強い相手ですわね……今まで知らない相手だからはっきりとした苦労までは掴みにくかったですけど、あの人と比べられるなんて……朝日が不憫ですわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[voice storage="data14/ボイス/v_yuu0848.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「そんなことないですよ。割と元気です」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_ufj3539.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「これから二人きりのときは、朝日の扱いは気を使うようにいたしますわ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_5_0_04.png"]
[image layer=2 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_00.png"]
[voice storage="data14/ボイス/v_yuu0849.ogg"]
[cm]
[font color="#99ccff"]小倉朝日＠大蔵遊星[/font][r]「いえあの……ほんと今まで通りでお願いします」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
その後もユルシュール様の対応は丁寧で、あらゆる言動がこれまでより控えめだった。
[p]
[stopbgm]
やっぱり大蔵のことは話すべきじゃなかったのかなあ……。
[p]
[cm]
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
[qjump from="ResultStr[0]" root="_RouteFile"]
