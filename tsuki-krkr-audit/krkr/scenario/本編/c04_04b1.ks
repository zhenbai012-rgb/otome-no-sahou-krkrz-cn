; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"へくちん\"|\"４月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/C04_04B2.ks" target="*MAIN"]
[endif]
[eval exp="1"]
[endif]
[if exp="Q.AVG_SceneOnSkip==1"]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[position layer=0 page=back left=640 top=360]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png" opacity=$FF]
[layopt layer=2 page=fore visible=false]
[playbgm storage="data1/音楽/bgm23.ogg" vol="100" loop="true" time="800" pan="50" voltype="bgm"]
[cm]
[endif]
[eval exp="0"]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
うん。やっぱりルナ様のモデルは僕が務めよう。
[p]
[voice storage="data11/ボイス/v_asa0687.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ユルシュール様、せっかくご指名いただいたのに申し訳ありませんが、やはり私はルナ様のメイドとしての役割を全うしたいと思います」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
[voice storage="data1/ボイス/v_ufj0293.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「あら、そうですの。私は別に朝日でもサーシャでも構いませんわ。ただ、あの二人を説得できますの？」
[p]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0688.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やってみます」
[p]
[faceimg file="朝日/ASA_F_0_0_02"]
[cm]
[cm]
[position layer=11 page=fore left=1920 top=0]
[image layer=11 page=fore storage="data2/画像/bg/bg13a.png"]
[position layer=3 page=fore left=1670 top=0]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[position layer=4 page=fore left=2170 top=950]
[image layer=4 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_19.png"]
[layopt layer=0 page=back visible=false]
[layopt layer=11 page=fore visible=false]
[position layer=2 page=fore left=-640 top=0]
[image layer=2 page=fore storage="data3/立ち絵/ユルシュール/ufj_s_0_0_01.png"]
[position layer=3 page=fore left=390 top=0]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[position layer=4 page=fore left=890 top=0]
[image layer=4 page=fore storage="data3/立ち絵/サーシャ/sbj_s_0_0_19.png"]
既に指示を始めているルナ様の元へ近付いた。その足元でサーシャさんが寝転がりながら、アルカイック・スマイルを浮かべていた。
[p]
[cm]
[playbgm storage="data1/音楽/bgm01.ogg"]
[voice storage="data11/ボイス/v_asa0689.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様」
[p]
[layopt layer=2 page=fore visible=false]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_lun0429.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　どうした朝日。君はユーシェのモデルを務めるんじゃなかったのか？　何も強制されて嫌なポーズをとる必要はない」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_09.png"]
声を掛けた時点で、僕は半ば降参してるようなものなのに。ルナ様は意地悪だ。
[p]
[voice storage="data11/ボイス/v_asa0690.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、全裸は無理ですが、ゴヤでもグレコでもベラスケスの絵でもルナ様の希望するポーズをとります。だから私をモデルにしてください」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_lun0430.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「とても気分がいい」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
降参どころか降伏の体をなした僕の言葉を受けいれて、ルナ様は優しげに微笑んだ。
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_04.png"]
[layopt layer=4 page=fore visible=false]
[voice storage="data1/ボイス/v_lun0431.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「安心しろ。最初から私の付き人の肌を赤の他人に見せるつもりはない」
[p]
[layopt layer=0 page=back visible=false]
[layopt layer=2 page=fore visible=false]
[position layer=3 page=fore left=640 top=0]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_04.png"]
[voice storage="data11/ボイス/v_asa0691.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます、お優しいルナ様」
[p]
[faceimg file="朝日/ASA_F_0_0_06"]
[voice storage="data1/ボイス/v_lun0432.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただし朝日の困る顔は見たい。というわけで足だけで妥協する」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0692.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こう……いう感じで」
[p]
[faceimg file="朝日/ASA_F_0_0_04"]
以前にさせられたように、ぎりぎり下着が見えない位置までスカートを持ちあげてみた。一部の女生徒が「きゃっ」と声をあげた。
[p]
[playse storage="data5/効果音/se207.ogg" channel="1"]
あ、でも、今は居ないからいいけど、来週には湊の前でこのポーズをしないといけないんだ。ルナ様のデッサンが終わるまで、この格好は続く。でも今さら引けないし、このままで描いてもらうしかないかなあ。
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_miz0150.ogg"]
[cm]
[font color="#99ccff"]花之宮瑞穂[/font][r]「わあ朝日、かわいい。アイドルの写真集の１ページみたい」
[p]
[faceimg file="花之宮瑞穂/MIZ_F_0_1_19"]
[voice storage="data1/ボイス/v_ufj0294.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「ス、スカートを持ちあげさせて、学校で何を始めるつもりなんですの、この二人は」
[p]
[faceimg file="ユルシュール/UFJ_F_0_0_03"]
[voice storage="data1/ボイス/v_lun0433.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は朝日を恥ずかしがらせたかっただけで、同性愛のケはない。もっとも男性相手にもケはないつもりだ。つまり恋愛に興味がない」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_02.png"]
[voice storage="data1/ボイス/v_lun0434.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただし朝日の困った顔は、私の創作意欲を刺激する。これはとても重要なことで、クリエイティブな発想を求められる私には、日々の活力として必要なものだ」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_04.png"]
[voice storage="data1/ボイス/v_ufj0295.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「もっともらしい理屈をつけたところで、あなたたちが変態に見える事実は変わりませんわよ」
[p]
[faceimg file="ユルシュール/UFJ_F_0_0_03"]
[voice storage="data1/ボイス/v_lun0435.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「そちらも大概だと思うが。これからユーシェは、涅槃の境地に達したサーシャをデッサンするんだぞ？」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_2_00.png"]
[voice storage="data1/ボイス/v_sbj0041.ogg"]
[cm]
[font color="#99ccff"]サーシャ[/font][r]「うふ。綺麗に描いてくださいね、お嬢様」
[p]
[faceimg file="サーシャ/SBJ_F_0_0_05"]
[voice storage="data1/ボイス/v_ufj0296.ogg"]
[cm]
[font color="#99ccff"]ユルシュール[/font][r]「え、この仏像のように横たわった半裸のサーシャを私が描くんですの？　この変態ポージングを……私が？」
[p]
[faceimg file="ユルシュール/UFJ_F_0_1_03"]
ユルシュール様は寝転がるサーシャさんを見て、しばらく途方に暮れていた。ルナ様の言うとおり、スカートをたくし上げてる僕よりも、半裸のサーシャさんの方が見た目的には問題があると思う。
[p]
[voice storage="data1/ボイス/v_lun0436.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「さ、それじゃ私たちも始めるか」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_00.png"]
[voice storage="data11/ボイス/v_asa0693.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あの、やはりこのポーズのままで？　スカートを摘むと思っていたより重たくて……うっかり手を離しては、ルナ様のデッサンの邪魔になるのではないかと不安です」
[p]
[faceimg file="朝日/ASA_F_0_0_01"]
[voice storage="data1/ボイス/v_lun0437.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私が下半身を描く時だけ持ちあげればいい」
[p]
[image layer=3 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_01.png"]
[voice storage="data11/ボイス/v_asa0694.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_0_0_00"]
とりあえず疲れるまでは、スカートを持ちあげたままでいることにした。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/ev/lun04a.png"]
[layopt layer=11 page=fore visible=false]
[layopt layer=3 page=fore visible=false]
でもよく考えたら、こうしてじっと見つめられるのは危険かもしれない。授業だからモデルを務めるのは、どのみち仕方ないことなんだけど。
[p]
[cm]
今までバレなかったのが不思議なくらいだけど、どうしたって僕は男なんだ。こうして観察されると、思わぬところでボロが出るかもしれない。ルナ様の特徴的な色をした瞳に見つめられると、全てを見透かされそうで怖い……。
[p]
[voice storage="data1/ボイス/v_lun0438.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「朝日、そう不安そうな顔をするな。私はデッサンに自信がある。決して元よりブサイクには描かない」不安の理由を勘違いされてるし……むしろ都合が良いから助かるけど。
[p]
[voice storage="data1/ボイス/v_lun0439.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「私は昔から表に出ない子だったからな。一人でもできることを探して、一時期はデッサンにハマっていた。部屋の中にあるものを手当たり次第になんでも描いたものだ。孤独も悪い面ばかりではないのだな」
[p]
[voice storage="data11/ボイス/v_asa0695.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「へくち」
[p]
[fx kind="effect" motion="横衝撃" mulcolor="$FFFFFF" shake="1" shake="1"]
[voice storage="data1/ボイス/v_lun0440.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は。人がそこそこ浸って思い出話をしていたのに、くしゃみをして気分を台無しにするな」
[p]
[voice storage="data11/ボイス/v_asa0696.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありません。ですがスカートを持ちあげて寒かったもので。生理現象はお許しください」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/lun04b.png"]
[voice storage="data1/ボイス/v_lun0441.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「頭に来た。鼻毛描いてやれ」
[p]
[cm]
[voice storage="data11/ボイス/v_asa0697.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「お許しください。へくち」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[voice storage="data1/ボイス/v_lun0442.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「くっ、またくしゃみを……！」ルナ様の筆運びが荒くなった。メンタル面は崩れやすいのかもしれない。
[p]
[voice storage="data11/ボイス/v_asa0698.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ、それで話の続きですが、どのようなものをデッサンされていたのですか？」
[p]
[image layer=0 page=back storage="data2/画像/ev/lun04a.png"]
[voice storage="data1/ボイス/v_lun0443.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん？　そうだな、部屋の中にあるものは何でも描いた。欲しい玩具があれば大抵のものは与えられたし、時間も無駄にあったからな。年相応にぬいぐるみも買ってもらったし、ゲーム機のような機械類もあった」
[p]
[voice storage="data1/ボイス/v_lun0444.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただ、生物だけはほとんど描かなかったな。私の肌に傷を付けるわけにはいかないから、ペットは与えられなかったんだ。むろん人間なんて、幼い頃の私は接する機会がほとんどなかった」
[p]
[voice storage="data11/ボイス/v_asa0699.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ルナ様……その時に私が居れば」
[p]
[voice storage="data1/ボイス/v_lun0445.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「しんみりした話にするな。そういうことが言いたかったわけではなく、私はデッサン力がそこそこあるという自慢だ」
[p]
[voice storage="data1/ボイス/v_lun0446.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ただ、まあ、なんだろう。人物を描くのは静物……静かな物の方だ。静物を描くよりも、常に表情が変わるから楽しいな。ふふ、ありがとう朝日」
[p]
[voice storage="data11/ボイス/v_asa0700.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「へくち」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[voice storage="data1/ボイス/v_lun0447.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は。確かに私はしんみりした話にするなと言ったが、お礼のあとにくしゃみはあんまりじゃないか。どうして今日はそんなに挑発的なんだ。普段はもっと素直だろう」
[p]
[image layer=0 page=back storage="data2/画像/ev/lun04b.png"]
[voice storage="data11/ボイス/v_asa0701.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ですから生理現象は時と場合を選んでくれないものなので……へくち。足が剥きだしになっているため、とても肌が冷えるんです」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[voice storage="data1/ボイス/v_lun0448.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「わかった、もういい。スカートを下ろせ。これじゃ話もできない」
[p]
[voice storage="data11/ボイス/v_asa0702.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ありがとうございます、お優しいルナ様」そんなに長いスカートじゃないけど、下ろしてるのと持ちあげているのじゃ温かさが全然違う。ほっと一息つけた心地だった。
[p]
[voice storage="data11/ボイス/v_asa0703.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「申し訳ありませんでした。もう邪魔はいたしませんので、お話を続けてください」
[p]
[image layer=0 page=back storage="data2/画像/ev/lun04a.png"]
[voice storage="data1/ボイス/v_lun0449.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「もういい、話す気をなくした。というより長く話しすぎた。そろそろ集中しないと提出日に間に合わなくなるから、黙って進めることにする」
[p]
[voice storage="data11/ボイス/v_asa0704.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい。よろしくお願いいたします」それからルナ様は、一言も喋らずに筆を進めた。見破られることに脅えていたけど、ルナ様と話してたら緊張感が取れた。後半はリラックスしながらモデルを務めることができた。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/ev/lun04a.png"]
[voice storage="data1/ボイス/v_lun0450.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「できた」
[p]
[cm]
まだチャイムが鳴るまで４、５分ある。提出だって再来週が期限なのに早過ぎる。
[p]
[voice storage="data11/ボイス/v_asa0705.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もう完成したんですか？　来週の授業が暇になってしまいますね」
[p]
[voice storage="data1/ボイス/v_lun0451.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「余計なものは省いた。それと朝日を見て描いたわけじゃないからな」
[p]
[voice storage="data11/ボイス/v_asa0706.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「と、言いますと？」できたって言ってたから、もう動いてもいいのかな。ルナ様の下まで行き、スケッチブックを覗きこんでみた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/lun04c.png"]
[voice storage="data1/ボイス/v_lun0452.ogg"]
[font color="#99ccff"]桜小路ルナ[/font][r]「ちょっと朝日が生意気だから、全裸に剥いてみた。顔から下を想像だけで描いてみたんだが、中々よくできてると思う」
[p]
[cm]
うわあああー！　顔は僕なのに胸が膨らんで、なんか女の子の体になってるうううー！
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se812.ogg" channel="1"]
自分で言うだけあって、ルナ様のデッサン力は高かった。それだけに、自分が女の子になったこの絵は、今の女装してる状況も相まってとても見るに耐えない。この絵を見た後じゃ、男として本当に自信をなくしてしまいそうだ。でも胸が心持ち小さく描かれてるのは気のせいかな……。
[p]
[layopt layer=1 page=fore visible=false]
[voice storage="data1/ボイス/v_lun0453.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「ん、相当落ちこんでるな。ちょっと性質が悪いというか、度が過ぎたみたいだ。すまなかった、すぐに消すから許して欲しい」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg13a.png"]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa0707.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「へくち」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_0_0_03"]
[voice storage="data1/ボイス/v_lun0454.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「君は。もういい、体とかしならせて、ちょっと官能的な雰囲気にしてやる」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_09.png"]
[voice storage="data11/ボイス/v_asa0708.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ごめんなさいごめんなさい！　でも生理現象は仕方ないんです！」
[p]
[faceimg file="朝日/ASA_F_0_0_05"]
優しいルナ様はすぐに首から下を消してくれた。でも一時間分の授業が無駄になった。
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_09.png"]
[voice storage="data11/ボイス/v_asa0709.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「へくち」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[faceimg file="朝日/ASA_F_0_0_03"]
[voice storage="data1/ボイス/v_lun0455.ogg"]
[cm]
[font color="#99ccff"]桜小路ルナ[/font][r]「くっ、またしても……！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_s_0_0_09.png"]
ごめんなさい。生理現象だから許してください。
[p]
[cm]
[stopbgm]
[image layer=13 page=fore storage="motion/シャッター縦"]
[layopt layer=0 page=back visible=false]
[layopt layer=13 page=fore visible=false]
[layopt layer=1 page=fore visible=false]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C04_04B2.ks" target="*MAIN"]
