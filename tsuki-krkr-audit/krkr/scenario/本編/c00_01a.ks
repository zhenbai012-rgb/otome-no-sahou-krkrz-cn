; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"序章　～ぼくが死んだ日～\"|\"少年時代\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/C00_01B.ks" target="*MAIN"]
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
[qlie tag="layout" arg="\"full\""]
前略。
[p]
[playse storage="data5/効果音/se038.ogg" channel="1"]
母が死んだので、ぼくも死のうと思います。
[p]
[playbgm storage="data1/音楽/bgm30.ogg"]
[playse storage="data5/効果音/se09_42.ogg" channel="1"]
[playse storage="data5/効果音/se908.ogg" channel="2" vol="50"]
その程度のささやかな願いであれば、今ならただ一歩この地下室の外へ身を晒すだけで、無差別な凶弾が叶えてくれることでしょう。
[p]
いささか怖い気持ちはありますが、ぼくが現在このような状況に遇しているのも天が与えた機会とさえ思えるのです。
[p]
[playse storage="data5/効果音/battle_fx_71.ogg" channel="1"]
[stopse channel="2"]
闘病生活の長かった母が旅立って[ruby text="ひとつき"]一月[/ruby]が経ちました。
[p]
[cm]
もはやどなた様も望んではおられない御様子でありますし、この大蔵[ruby text="ユウセイ"]遊星[/ruby]という不肖の子がこれ以上生きながらえる理由もとくにございません。
[p]
ぼくは学校というものに行っておりませんが、来たる《出荷》に備えて終日あらゆる分野の優秀な家庭教師を付けていただいたお陰で、まったくの馬鹿者ではないのです。
[p]
ご頭首さまや旦那さまや奥さまや、そのほか輝かしい大蔵家のお歴々が、この不浄の子を少なからず持てあましておられたことは重々理解しておりました。
[p]
ゆえに数年先の《出荷》を待つことなく、いまぼくが速やかに天へ還ることで、皆さまが心安けく平らかに過ごせますならば、一族の発展を願う一人として望外の喜びでありま──
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg34d.png"]
[stopbgm]
[playse storage="data5/効果音/se237.ogg" channel="1"]
[voice storage="data1/ボイス/v_sta0001.ogg"]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「ふぅーッ、おっかねぇー……！」
[p]
突如。
[p]
遺書の文面を考えていたら、突如、闇の小部屋に騒々しい気配がなだれこんできた。
[p]
[voice storage="data11/ボイス/v_yuu0001.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「ふッ！」
[p]
[cm]
[playse storage="data5/効果音/se055.ogg" channel="1"]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュ.png"]
まだ決意の途中だったぼくは──ぼくの生存本能は──考えるよりも先に右手のキッチンナイフを投げ放っていた。
[p]
真夜中の酒蔵に小さな音が鳴る。
[p]
[fx kind="effect" motion="サイン振動" value1="3" value2="3" shake="1" shake="1"]
[playse storage="data5/効果音/se317.ogg" channel="1" vol="50"]
この暗さでは確認できないけれど、ぼくの狙い通りであれば、それは侵入者の鼻先３インチをかすめて自家製ワインの木樽に突き立ったはず。
[p]
[voice storage="data1/ボイス/v_sta0002.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「あん？」
[p]
[cm]
相手の足が止まった。無言の警告に気付いたのだろう。
[p]
[playse storage="data5/効果音/gravel_65.ogg" channel="1" vol="200"]
[cm]
[cm]
[layopt layer=0 page=back visible=false]
[playse storage="data5/効果音/se207.ogg" channel="2"]
刹那、ぼくは母の匂いが染みこんだ夜色の毛布を抜けだし、猫のように音を殺して床を蹴った。
[p]
[playbgm storage="data1/音楽/bgm33.ogg" vol="100"]
暗所戦では初手が生死を分かつ──護身術の授業で叩きこまれたイワノフ先生の言葉どおり、この不意打ちで敵の機先を制さないかぎり、非力なぼくは反撃の銃弾を受けて一巻の終わりだ。
[p]
つまり、丁度そんな結末も悪くないと考えていたぼくには、もはや一切の躊躇がない。
[p]
正面から相手のふところへ飛びこむや、樽に刺さったナイフを引きぬき、そのまま先端を闇の向こうへ突きつけた。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg34d.png"]
[playse storage="data5/効果音/se023.ogg" channel="2"]
[playse storage="data5/効果音/se035.ogg" channel="1"]
[voice storage="data11/ボイス/v_yuu0002.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「動かないでください」
[p]
[cm]
[voice storage="data1/ボイス/v_sta0003.ogg"]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「おおっ！？」
[p]
[playse storage="data5/効果音/se208.ogg" channel="2"]
頭みっつほど高い位置から、おどけたような悲鳴が返ってきた。
[p]
[voice storage="data1/ボイス/v_sta0004.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「おいおい、酒蔵だと思ったらホラーハウスかここは？　いるならいるって言ってくれよ、びっくりするだろう」
[p]
[position layer=1 page=fore left=640 top=884]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_07.png"]
[facehide]
[playse storage="data5/効果音/gravel__3.ogg" channel="1"]
[stopse channel="2"]
暗がりの先で、長身の影が短刀の間合いから一歩遠ざかった。
[p]
[position layer=1 page=fore left=$center top=$bottom]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_07.png"]
[voice storage="data11/ボイス/v_yuu0003.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「動かないでくださいと言いました」
[p]
[cm]
[playse storage="data5/効果音/飛び出しナイフ.ogg" channel="1"]
[voice storage="data1/ボイス/v_sta0005.ogg"]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「ハ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_08.png"]
フランス語のマルセル先生に厳しく叱責される通り、やはりぼくの仏語はまだまだ日本訛りが強くて聞きとりにくいのかもしれない。
[p]
[voice storage="data1/ボイス/v_sta0006.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「…………」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu0004.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「…………」
[p]
真夜中の押し込み強盗、対、地下貯蔵庫を寝床にしていたぼく。
[p]
しばし、互いの間に横たわる闇を睨みあう。
[p]
[cm]
[image layer=13 page=fore storage="data2/画像/effect/白加算.png" opacity=$50]
[faceimg show="true"]
地下通廊の非常灯から届く幽かな緑光が、闇の中に辛うじて像を浮かびあがらせる。侵入者は若い白人のようだった。
[p]
[facehide]
[voice storage="data1/ボイス/v_sta0007.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「えっと……おたく誰？　ここン家のひと？」
[p]
[position layer=1 page=fore left=$center top=0]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_03.png"]
その問いに頷くことを、ぼくはまだ許されているのだろうか。
[p]
[voice storage="data11/ボイス/v_yuu0005.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「倉庫番です」
[p]
ぼくは[ruby text="はい"]Ｏｕｉ[/ruby]とも[ruby text="いいえ"]Ｎｏｎ[/ruby]とも言わずにそう答えた。
[p]
深い密林の色をした闇に、かぼそい刃物を突き入れながら。
[p]
[playse storage="data5/効果音/飛び出しナイフ.ogg" channel="1"]
[playse storage="data5/効果音/se023.ogg" channel="2"]
[voice storage="data11/ボイス/v_yuu0006.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「私にはこの家を守る義務があります。銃を捨てて投降してください。さもなくば、刺し違えてでも貴方を止めなければなりません」
[p]
[cm]
[voice storage="data1/ボイス/v_sta0008.ogg"]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「おおっと？　こいつは勇敢なサムライのお出ましだぞ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_09.png"]
[playse storage="data5/効果音/se208.ogg" channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_sta0009.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「驚いたね。さすがは悪名高いオオクラさん家の別荘だ、うっかり迷いこんだお客様を刺激的なアトラクションでお出迎えとは趣味が悪い」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_07.png"]
彼はそれ以上踏みこんで来なかったが、こちらの覚悟をまともに受けとめていないのは明らかだった。
[p]
[voice storage="data1/ボイス/v_sta0010.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「ところで念のため確認するけど、君……」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_08.png"]
首を伸ばし、闇に慣れてきた目を凝らす。
[p]
[stopbgm]
[voice storage="data1/ボイス/v_sta0011.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「子供、だよねえ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
[voice storage="data11/ボイス/v_yuu0007.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「私は子供ですが、銃声を聞きつければすぐに大人たちが駆けつけます。撃っていただいても構いません」
[p]
ぼくはナイフを突きだしたまま悠然と進みでた。
[p]
[cm]
[layopt layer=0 page=back visible=false]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
[playbgm storage="data1/音楽/bgm34.ogg" time="2000"]
[playse storage="data5/効果音/飛び出しナイフ.ogg" channel="1" delay="50"]
撃たれても構わない。撃たれるのも悪くない。撃たれたい気もする。
[p]
撃たれたい。
[p]
[voice storage="data1/ボイス/v_sta0012.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「オーモンデュー……」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_09.png"]
彼はかぶりを振って天に祈った。
[p]
[voice storage="data1/ボイス/v_sta0013.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠フランス語の声[/font][r]「やっぱり悪趣味だなあ、ここン家の人間は。君も大変だねえ？　ろくに胸も膨らんでないうちから心身とも従順なＳＰに仕立てあげられちゃってさあ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_07.png"]
[voice storage="data11/ボイス/v_yuu0008.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「お静かに願います、ムッシュー」
[p]
[cm]
旦那さまやご当主さまを愚弄する発言は無視するわけにいかない。ぼくはフランス語より多少は自信のある英語で繰りかえした。
[p]
[voice storage="data11/ボイス/v_yuu0009.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「もう一度言います。どうぞお静かに、ミスター。私の言葉が分かりますか」
[p]
靴音を強調して床を踏む。かぼそい武器を蛇の舌のように誇示しながら。
[p]
[voice storage="data1/ボイス/v_sta0014.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠英語の声[/font][r]「Ｕｈ……ソーリィ」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_03.png"]
男からの返答も英語に変わった。
[p]
[voice storage="data1/ボイス/v_sta0015.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠英語の声[/font][r]「大丈夫だ、安心してくれ。俺は元来、美人を口説くとき以外はお静かな方なんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_04.png"]
[voice storage="data1/ボイス/v_sta0016.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠英語の声[/font][r]「もっとも、君は将来かなりの美人になる。まあ暗くて顔はよく見えないが、声を聞けば分かるさ。ゆえにわたくしの饒舌が多少過ぎたとしても、そこは寛容にお許し願いましょう、レディ」
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0010.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「私は男子です」
[p]
[voice storage="data1/ボイス/v_sta0017.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠英語の声[/font][r]「あそう？　そりゃ失礼。いや、分かんねえよ。声にぜんぜん[ruby text="カオ"]表情[/ruby]がないんだもん、君」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
[voice storage="data11/ボイス/v_yuu0011.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「貴方はたったいま、声を聞けば分かると言ったばかりです」
[p]
[cm]
[voice storage="data1/ボイス/v_sta0018.ogg"]
[font color="#99ccff"]スタンレー＠英語の声[/font][r]「おっと出たぞ、思春期名物『貴方が言ったんじゃないですか』だ。まぶしいなあ。若さの特権だぜソレ、大人の不条理に正論で立ちむかうなんてさ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_05.png"]
[voice storage="data1/ボイス/v_sta0019.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠英語の声[/font][r]「ま、勉強になったろ？　これが社会の縮図だよ。目上の者がカラスは白いと言えばカラスは白いし、イルカは魚だと言えばイルカは魚だし、下の口は正直だと言えば下の口は正直なのさ。あ、君タバコある？」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_00.png"]
歌うような調子。内ポケットを探る気配。
[p]
[playse storage="data5/効果音/se217.ogg" channel="1" vol="200"]
[voice storage="data11/ボイス/v_yuu0012.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「動かないで」
[p]
[cm]
[playse storage="data5/効果音/飛び出しナイフ.ogg" channel="1"]
ぼくは警告した。
[p]
陽気な四方山話で相手の警戒心を逸らす──状況打開のきっかけ作りだろう。耳を貸してはいけない。相手のペースに乗らないことが肝要だって、ネゴシエーターのスミス先生も言ってた。
[p]
[voice storage="data11/ボイス/v_yuu0013.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「銃を捨ててください」
[p]
[cm]
[voice storage="data1/ボイス/v_sta0020.ogg"]
[font color="#99ccff"]スタンレー＠英語の声[/font][r]「参ったな、悲しきパラドックスだ。大人として、坊やのかわいい我儘を叶えてあげたいのは山々だが、さすがの俺でも持ってない物は捨てられない。たしか東の果ての真面目な国にそんな[ruby text="ことわざ"]諺[/ruby]があったな」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_02.png"]
無い袖は振れない。
[p]
[voice storage="data11/ボイス/v_yuu0014.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「お静かに。まず両手を上げてください」
[p]
[cm]
[voice storage="data1/ボイス/v_sta0021.ogg"]
[font color="#99ccff"]スタンレー＠英語の声[/font][r]「動くな・喋るな・両手を上げろ。なかなか注文の多い酒屋さんだ、次の命令はなんだい」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_07.png"]
[voice storage="data11/ボイス/v_yuu0015.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「今夜この家に押しいった罪を、あなたの神に懺悔してください。そしておとなしく投降してください」
[p]
[voice storage="data1/ボイス/v_sta0022.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠英語の声[/font][r]「いいだろう、それぐらいなら善良な市民にも叶えられる願いだ。アーメン」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_s_0_0_00.png"]
無造作に体を沈める気配。
[p]
[cm]
[cm]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/se207.ogg" channel="1" vol="200"]
濃緑色の闇にもだいぶ目が慣れて、男が腰を落としたのだと分かった。
[p]
[voice storage="data1/ボイス/v_sta0023.ogg"]
[cm]
[font color="#99ccff"]スタンレー＠英語の声[/font][r]「やれやれ。それじゃあ大人たちとやらのお迎えが来るまで、のんびり待たせてもらおうか」
[p]
[cm]
[layopt layer=0 page=back visible=false]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_04.png"]
[voice storage="data1/ボイス/v_sta0024.ogg"]
[font color="#99ccff"]スタンレー＠英語の声[/font][r]「ああ、俺は[ruby text="ジャン"]Ｊ[/ruby]・[ruby text="ピエール"]Ｐ[/ruby]・スタンレー。短い間よろしく少年」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_05.png"]
彼はあぐらをかいて大きな息をついた。
[p]
[voice storage="data11/ボイス/v_yuu0016.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「…………」
[p]
ぼくも何故だか息をついた。
[p]
[voice storage="data11/ボイス/v_yuu0017.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「悔いあらためていただけて何よりです。迷える狼にも主の導きがあらんことを」
[p]
[cm]
英語で話していると慣用的にそんな言葉が出てくるけれど、本当は神様なんてあまり信じていない。
[p]
だって、ぼくのお母様はあんなにも敬虔な信徒だったのに、あえなく病に呑まれて死んでしまった。
[p]
[voice storage="data1/ボイス/v_sta0025.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「そう死んだ声を出すなよ、少年」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
足元から意地の悪い声がした。
[p]
[voice storage="data1/ボイス/v_sta0026.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「それじゃあ、なんだか、もっと派手に抵抗してもらいたかったみたいだぜ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_04.png"]
[voice storage="data11/ボイス/v_yuu0018.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「…………」
[p]
見上げる男の視線が、見透かしたような薄笑いを宿していた……ように見える。侵入者が投降してもなお、ぼくはまだ明かりを点けていなかった。
[p]
理由はとくにないのだけれど。
[p]
[voice storage="data11/ボイス/v_yuu0019.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「おとなしくしていてください。いま大人たちを呼んできます」
[p]
[cm]
[layopt layer=0 page=back visible=false]
[layopt layer=1 page=fore visible=false]
[playse storage="data5/効果音/gravel_65.ogg" channel="1"]
ぼくは何か縛れるものを探して、地下室の暗がりを振りかえった。
[p]
[voice storage="data1/ボイス/v_sta0027.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「おいおい、そんなあからさまに背中を向けるなよ、少年」
[p]
[cm]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_09.png"]
[voice storage="data11/ボイス/v_yuu0020.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「…………」
[p]
[voice storage="data1/ボイス/v_sta0028.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「ひょっとして、君はアレかい？　当初のプラン通り、どデカい発砲音で撃ち殺されたいのかい」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg34d.png"]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
[voice storage="data11/ボイス/v_yuu0021.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「まさか。お戯れを」
[p]
[voice storage="data1/ボイス/v_sta0029.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「あ、そう？　じゃあちょっと試してみようか」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
不意に男の声が一段低くなった。
[p]
[stopbgm]
挑発的に白い歯を覗かせたあと、たおやかな手品師じみた動作で右手を懐へ挿しいれる。
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[playse storage="data5/効果音/布～すれる音.ogg" channel="1" vol="200"]
[voice storage="data11/ボイス/v_yuu0022.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「動かないで！」
[p]
[cm]
[font size="30:30"]
[fx kind="effect" motion="サイン振動" value0="50" value1="5" value2="5" value3="3" shake="1" shake="1"]
[playse storage="data5/効果音/se035.ogg" channel="1" vol="200"]
[playse storage="data5/効果音/se207.ogg" channel="2"]
ぞっとして、ぼくは叫んでいた。
[p]
[cm]
[font size="24:24"]
[playbgm storage="data1/音楽/bgm31.ogg" time="2000"]
もう覚悟は決したつもりだったけれど、いざ死の影がよぎると身体は正直だった。
[p]
[voice storage="data1/ボイス/v_sta0030.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「動けないさ、俺はいま冷たい床にケツを据えてる。だが、君は二本の足で立ってる。そうだろ、少年」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_04.png"]
上着の内側で不吉な金属音が鳴り、こちらへ向けて乳房のように盛りあがった。
[p]
[playse storage="data5/効果音/se037.ogg" channel="1"]
[stopse channel="2"]
殺意の先端を突きつけられたその瞬間、ぼくの思考は閃光を浴びたように白く染まった。
[p]
[cm]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=12 page=fore storage="data2/画像/bg/bg_wh.png"]
[playse storage="data5/効果音/se134.ogg" channel="2"]
[playse storage="data5/効果音/se159.ogg" channel="1" loop="true"]
いざとなると、やはり、恐かった。
[p]
[voice storage="data11/ボイス/v_yuu0023.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「じゅ、じゅ、銃を、捨てなさい」
[p]
[cm]
[cm]
[layopt layer=12 page=fore visible=false]
[fx kind="effect" motion="サイン振動" value0="50" value1="5" value2="5" value3="3" shake="1" shake="1"]
喉が渇いて、舌が絡んだ。沸騰するような恐怖が、全身を駆けめぐっていた。
[p]
[voice storage="data1/ボイス/v_sta0031.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「迷ってるね。いいとも、お節介なお兄さんが楽にしてあげよう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[stopse channel="1"]
[voice storage="data1/ボイス/v_sta0032.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「おまえみたいなガキには覚えがあるんだ。ははっ、分かるよ。そんな終わったようなキャラで生きてたって、世の中なァーんも面白くないだろう。いっそ死んだ方がいいって」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_04.png"]
死んだ方がいい。
[p]
そんなこと──
[p]
[voice storage="data11/ボイス/v_yuu0024.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「──分かってます」
[p]
[cm]
[cm]
分かってるんだ。
[p]
ぼくは生まれて来ない方がよかったんだ。
[p]
生きてたって誰も喜びはしないんだ。
[p]
[voice storage="data11/ボイス/v_yuu0025.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「そんなこと、分かってます」
[p]
[voice storage="data11/ボイス/v_yuu0026.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「死んだ方がいいって、そんなこと、ずっと分かってました」
[p]
[cm]
声に出して認めてみたら、すうっと何かが抜けていった気がした。
[p]
だらり、腕が落ちる。
[p]
なんだか抗うのも震えるのも億劫になった。
[p]
青く枯れた声でぼくは言った。
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0027.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「……撃ってください」
[p]
[voice storage="data1/ボイス/v_sta0033.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「あそ。じゃあ撃と」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
覆いかくされた銃口が、着弾点を狙って上下する。
[p]
[playse storage="data5/効果音/se502.ogg" channel="2"]
力の抜けた手からぼくのナイフが滑りおちた。
[p]
[playse storage="data5/効果音/se079.ogg" channel="1"]
[voice storage="data1/ボイス/v_sta0034.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「旅立ち十秒前だ。さあ少年、天への祈りを済ませようか」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
[playse storage="data5/効果音/se207.ogg" channel="1"]
[voice storage="data11/ボイス/v_yuu0028.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「結構です」
[p]
[stopse channel="1"]
[stopse channel="2"]
[voice storage="data1/ボイス/v_sta0035.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「九秒前。家族や友人に言い遺すことは？」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu0029.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「そんなのいません」
[p]
[voice storage="data1/ボイス/v_sta0036.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「八秒前。え、家族も？　家族まったくいないの？」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_04.png"]
[voice storage="data11/ボイス/v_yuu0030.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「衣食住を提供していただいている方々には、不用意に家族だなどと吹聴してほしくないと言われています」
[p]
[voice storage="data1/ボイス/v_sta0037.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「あそう、ヘヴィだねえ。七秒前。じゃあ、誰にでもいいや、なんかこの世に言い遺しとくことないの」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
この世に言い遺すこと。
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0031.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「さっき、ちょうど遺書の文面を考えていました」
[p]
[voice storage="data1/ボイス/v_sta0038.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「さっき、ちょうど。ふうん、高尚な趣味だねえ。六秒前」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_03.png"]
[voice storage="data11/ボイス/v_yuu0032.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「でも結局、一族の皆さまへの当て付けみたいな内容になってしまって、とても後には遺せません」
[p]
[voice storage="data1/ボイス/v_sta0039.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「あそう。そしたら──」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
彼は銃を隠し持っていない方の手を、芝居じみた笑顔の横で広げた。五秒前のサイン。
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
[playse storage="data5/効果音/se215.ogg" channel="1"]
[voice storage="data1/ボイス/v_sta0040.ogg"]
[font color="#99ccff"]スタンレー[/font][r]「──そうだ、好きな子には？　いまわの[ruby text="きわ"]際[/ruby]に最期の告白なんてロマンチックだぜえ？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
そうかもしれない。いつだったか、旦那さま夫婦のお供で観たフランス映画の一幕が頭をよぎった。
[p]
それだけだった。いまわの際によみがえるロマンチックな想い出、終了。
[p]
[voice storage="data1/ボイス/v_sta0041.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「考えなくても、いるだろ？　好きな女の一人や二人」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_05.png"]
[voice storage="data11/ボイス/v_yuu0033.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「いません」
[p]
[voice storage="data1/ボイス/v_sta0042.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「この期に及んで照れンなよう。どうせ死ぬンだから言っちゃえって、クラスのみんなには内緒にしとくからさあ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
学校というところには行ったことがありません。これまで受けた教育はハウス・スクーリングでした。
[p]
男はにやにや笑いながらも、しっかり指を一本追って非情なカウントを刻んだ。四秒前。
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0034.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「すみません。いないんです、本当に」
[p]
ぼくは彼の野次馬精神を満たすことができず、肩身が狭かった。
[p]
[voice storage="data11/ボイス/v_yuu0035.ogg"]
[cm]
[font color="#99ccff"]大蔵遊星[/font][r]「恋はおろか、夢も希望も、自分の意思を持つこと一切が、私の人生には許されていませんでした」
[p]
[voice storage="data1/ボイス/v_sta0043.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「あ、そう」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
三秒前、と人差し指をいったん折りかけて──
[p]
[cm]
[voice storage="data1/ボイス/v_sta0044.ogg"]
[font color="#99ccff"]スタンレー[/font][r]「ん？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_07.png"]
──元へ戻したから、まだ四秒前だ。
[p]
[voice storage="data1/ボイス/v_sta0045.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「いや、待てよ少年。いまなんて言った？　自分の意思を持つことが許されなかった？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_08.png"]
[voice storage="data1/ボイス/v_sta0046.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「そりゃあ言い訳にならないだろう、君。恋も夢も希望も、すべて自分の内から湧いて自分の内で膨らんでゆく衝動だ。自分さえその気になりゃあ、他人が外から抑えられるもんじゃない」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
[voice storage="data11/ボイス/v_yuu0036.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「そうですね」
[p]
あまりに普遍的な一般論を振りかざしてくれるものだから、ぼくは大らかな微笑ましささえ覚えた。
[p]
三秒前テイク２。死が目前に迫ったとき、ひとはすべてを赦せる寛大な境地に至ると知った。神の愛とはこういうことだろうか。
[p]
[cm]
[voice storage="data1/ボイス/v_sta0047.ogg"]
[font color="#99ccff"]スタンレー[/font][r]「何も知らないくせに、って笑いたいんだろう？　少年」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data1/ボイス/v_sta0048.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「うん、知らないけどさ、君がどんだけ不幸だったかなんて。まあ、いいじゃない。俺はいまそんな外側の話はしてなくて、内側の話をしてるんだから」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_01.png"]
二秒前。ぼくの短い生涯は、凶悪な押し込み強盗の聖人ぶった御高説で幕を閉じる。
[p]
[voice storage="data1/ボイス/v_sta0049.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「なあ少年。自由が通らないからって自我まで放棄しちゃったら、いよいよ死人だぜソレ。どんなに理不尽だらけで制約まみれだったとしても、俺ならせめて自分っていう最低限の意思ぐらいは守りとおすね」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
[voice storage="data1/ボイス/v_sta0050.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「意思だよ、意思。自分でこうだと願う意思。意思が希望を生んで、希望が夢を育てて、夢が世界を変えるんだ」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_05.png"]
[voice storage="data1/ボイス/v_sta0051.ogg"]
[font color="#99ccff"]スタンレー[/font][r]「不幸・不条理、いいじゃないか。障害も困難もみんなその大きさに比例して自らの糧となるんだぜ。大局的に見りゃあ人生には敵なんていないんだよ、どれもみんな必要なものなんだから」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_06.png"]
[voice storage="data1/ボイス/v_sta0052a.ogg"]
[font color="#99ccff"]スタンレー[/font][r]「君はいったい誰と戦ってるんだ？　自分だろ、それ」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_01.png"]
[voice storage="data11/ボイス/v_yuu0037.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「…………」
[p]
さんざん語りつくされた、手垢まみれの言葉だ。いまさら共感も感銘もない。
[p]
それでも死の一秒前、陳腐な言葉は喉に刺さった小骨のように、ぼくの中のどこかに煩わしく引っかかった。
[p]
有り体に言えば、かちんと来た。なぜぼくは、ぼくを知りもしない身勝手な押し込み強盗に、これまでの人生を否定されなければならないのか。
[p]
[cm]
[voice storage="data11/ボイス/v_yuu0038.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「お言葉ですが」
[p]
[playse storage="data5/効果音/gravel_65.ogg" channel="1"]
[voice storage="data1/ボイス/v_sta0053.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「ゼロだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_01.png"]
[playse storage="data5/効果音/se037.ogg" channel="1"]
しかしぼくが言いかえそうと口を開いた途端──むしろぼくが口を開くまで待っていた節さえある──彼は底意地わるく最後の指を折った。
[p]
[voice storage="data1/ボイス/v_sta0054.ogg"]
[cm]
[font color="#99ccff"]スタンレー[/font][r]「じゃあな、夢なき少年。また来世」
[p]
[cm]
[image layer=1 page=fore storage="data3/立ち絵/スタンレー/sta_m_0_0_00.png"]
[stopbgm]
[voice storage="data11/ボイス/v_yuu0039.ogg"]
[font color="#99ccff"]大蔵遊星[/font][r]「えっ」
[p]
恐怖さえ越えて、もはや覚悟は決したはずだったのに、最期の最後、わずかに感情がくすぶったせいで思わず未練がましい声が口をついてしまった。
[p]
ぼくの遺言は日本人丸出しの「えっ」。
[p]
なんてひどいひとだ。
[p]
[cm]
[voice storage="data1/ボイス/v_sta0055.ogg"]
[font color="#99ccff"]スタンレー[/font][r]「バァーン！」
[p]
[cm]
[image layer=12 page=fore storage="data2/画像/effect/ホワイトアウト.png"]
[playse storage="data5/効果音/se038.ogg" channel="1" delay="500"]
銃が火を噴いて、ぼくは死んだ──
[p]
[cm]
[layopt layer=12 page=fore visible=false]
[layopt layer=0 page=back visible=false]
[layopt layer=1 page=fore visible=false]
[stopse channel="1"]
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
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/C00_01B.ks" target="*MAIN"]
