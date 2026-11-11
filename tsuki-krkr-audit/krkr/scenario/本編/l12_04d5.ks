; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"レ・ミゼラブル\"|\"１２月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp='Q.copy(Q, "sys", "\\lk,0")']
[qlie tag="syssub" name="Avg_Create"]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[eval exp="1"]
[jump target="*SecneBack"]
[endif]
[eval exp="1"]
[endif]

*REPLAY1
[eval exp='Q.copy(Q, "sys", "\\?sr")']
[if exp="Q.ResultStr[0]!=\"\""]
[eval exp="1"]
[endif]
[if exp="Q.AVG_SceneOnSkip==1"]
[cm]
[layopt layer=base page=fore visible=false]
[layopt layer=11 page=fore visible=false]
[fx kind="ef02" addpri="10"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[fx kind="effect" file="effect/effect01" motion="def" show="true" x="0" y="0" z="0" ax="0" ay="0" az="0" scalex="100" scaley="100" scalez="100" rotx="0" roty="0" rotz="0" pri="-10" addpri="0" align="left:top" time="0" move="linear" movepow="100" alpha="$FF" mulcolor="$FFFFFF" addcolor="$000000" blend="pass" texfilter="pass" speed="100" imgfilter="none" voltype="se" vol="100" dchannel="0"]
[layopt layer=13 page=fore visible=true]
[layopt layer=13 page=fore visible=true]
[image layer=13 page=fore storage="data2/画像/ev/lun11c.png"]
[layopt layer=base page=fore visible=true]
[layopt layer=base page=fore visible=true]
[image layer=base page=fore storage="data2/画像/bg/bg07c.png"]
[playbgm storage="data1/音楽/bgm01.ogg" vol="100" loop="true" time="800" pan="50" voltype="bgm"]
[endif]
[eval exp="0"]
[qlie tag="savefilter" arg="1"]
[voice storage="data14/ボイス/v_yuu0821.ogg"]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「これだけは確かめておきたいんだけど」
[p]
[facehide]
[voice storage="data1/ボイス/v_lun6198.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「なんだろう」
[p]
[voice storage="data14/ボイス/v_yuu0822.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「朝日だけじゃなくて、僕のことも、もっと好きになってくれるんだよね？」
[p]
[voice storage="data1/ボイス/v_lun6199.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「乙女だな」
[p]
[cm]
[cm]
[layopt layer=13 page=fore visible=false]
[faceimg show="true"]
僕の初めてを奪うと言ってるひとから、むしろ呆れられた。
[p]
[voice storage="data1/ボイス/v_lun6200.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「もちろんだ。君のことをより深く愛したいから言っている」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data5/立ち絵/ルナ/lun_l_2_0_04.png"]
[voice storage="data14/ボイス/v_yuu0823.ogg"]
[cm]
[font size=20 color=0xffffff]【大蔵遊星】[/font][r]「じゃあ着替えるから一度外に出て待っててもらってもいい？」
[p]
[faceimg file="大蔵遊星/ASA_F_6_1_00"]
[cm]
僕がルナの要望を聞きとげると、彼女はこちらの想像以上に喜んでくれた。
[p]
[voice storage="data1/ボイス/v_lun6201.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「良かった。以前の約束が気になっていたんだ。これでようやく朝日との誓いを果たせる」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_0_00.png"]
[cm]
僕と結ばれたいってルナから言われたときのことかな？　だとすれば、当時の僕はとんでもない約束をしてしまったんだ。でも彼女が喜んでくれるなら、それもいいのかなあ、なんて思ってしまった。あまり深く考えず。
[p]
[voice storage="data1/ボイス/v_lun6202.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「では今から私も部屋へ一度戻って準備をしてくる。さて、あの道具はどこへしまったかな……なにぶん二ヵ月前の話だからな」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_0_02.png"]
[cm]
でももう少し深く考えれば良かったといま思った。
[p]
[voice storage="data1/ボイス/v_lun6203.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あ、それと私は朝日との初めてのキスが最高の思い出なんだ。あの日の雰囲気を出すため、制服で待っているように」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_2_2_00.png"]
[cm]
しかも注文が多くなってきた。本当に大丈夫なのかな僕。
[p]
[stopbgm]
[cm]
[cm]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data5/立ち絵/ルナ/lun_l_0_2_01.png"]
[voice storage="data1/ボイス/v_lun6204.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「まあ本来なら夏服なんだが……脱ぐと寒いだろうし今回はこれでいく」
[p]
[playbgm storage="data1/音楽/bgm42.ogg"]
[cm]
ルナ様はいつになく積極的だった。腕を組んで仁王立ち。普段のやる気のなさが嘘みたい。でもちょっとかっこいい。
[p]
[voice storage="data1/ボイス/v_lun6205.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「さて朝日」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_0_04.png"]
[voice storage="data11/ボイス/v_asa3368.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい」
[p]
[layopt layer=7 page=fore visible=false]
[voice storage="data1/ボイス/v_lun6206.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「今日は私の方がリードする立場ということで、君には色々無理なことを言うかもしれない。だから先に言っておく」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_0_00.png"]
[voice storage="data11/ボイス/v_asa3369.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun6207.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私は君が好きだ」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_0_04.png"]
[voice storage="data11/ボイス/v_asa3370.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は、はい」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun6208.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「どのくらい好きかと言えば、君にならいま以上の全てを捧げてもいいくらい好きだ。だから君も全てを私に捧げて欲しい」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data5/立ち絵/ルナ/lun_l_0_2_00.png"]
[voice storage="data11/ボイス/v_asa3371.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい。でも何故いまそんなことを？」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun6209.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ちょっと強引なことをするかもしれないが、私が君を愛していることだけは疑わないで欲しいという意味だ」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data5/立ち絵/ルナ/lun_l_0_2_01.png"]
[voice storage="data11/ボイス/v_asa3372.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
ルナ様は本当に僕をその気にさせるのが上手だなと思った。今なら痛いこと以外は我慢できると思う。
[p]
[voice storage="data1/ボイス/v_lun6210.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「じゃ、まずは――」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data5/立ち絵/ルナ/lun_l_0_2_02.png"]
[cm]
ちらりとルナ様の視線が僕のスカートを見た。う、いきなり何かきそうな予感。
[p]
[voice storage="data1/ボイス/v_lun6211.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「その状態で下着を膝まで下ろしてもらおう」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data5/立ち絵/ルナ/lun_l_0_2_01.png"]
[voice storage="data11/ボイス/v_asa3373.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「いきなりヘンタイちっくですね」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
どうせ脱がされると思って、タイツじゃなくてニーソにして良かった。タイツごと脱ぐと変態度が上がる気がする。
[p]
[voice storage="data1/ボイス/v_lun6212.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私が歯で脱がせたりしないだけマシだと思ってほしい」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_0_01.png"]
[voice storage="data11/ボイス/v_asa3374.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ええと……」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
時間を引きのばそうかと思ったけど、ルナ様は未だ仁王立ちだ。これは甘やかしてくれそうもない。とりあえず愛してると言ってくれたし、最初は素直に言うことを聞こう。僕はスカートの中へ手を入れ、するすると膝まで下着を下ろした。
[p]
[voice storage="data1/ボイス/v_lun6213.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そういう仕草も練習したのか？」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_0_08.png"]
[voice storage="data11/ボイス/v_asa3375.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「一応、女性らしく歩いたりするための練習くらいは。でもそれ以外は素です」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun6214.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「なるほど。じゃあ次はベッドに腰掛けろ」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data5/立ち絵/ルナ/lun_l_0_2_00.png"]
[voice storage="data11/ボイス/v_asa3376.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい。普通に座ればいいんですか？」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun6215.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そう。そして座ったらスカートを持ちあげてもらう」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data5/立ち絵/ルナ/lun_l_0_2_01.png"]
[voice storage="data11/ボイス/v_asa3377.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「な、なんだかヘンタイ度が増してきましたね……」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
しかもルナ様は僕の目の前にぺたんと腰を落とした。真ん前だ。
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_0_00.png"]
[voice storage="data11/ボイス/v_asa3378.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あの、その距離だと恥ずかしいのですが……」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[voice storage="data1/ボイス/v_lun6216.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「では君は、私が君と初めて結ばれたときに服を脱がされて恥ずかしくなかったとでも？」
[p]
[layopt layer=1 page=fore visible=true]
[layopt layer=1 page=fore visible=true]
[image layer=1 page=fore storage="data3/立ち絵/ルナ/lun_l_0_0_01.png"]
[voice storage="data11/ボイス/v_asa3379.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はい。脱がせたの私でした……」
[p]
[layopt layer=7 page=fore visible=true]
[layopt layer=7 page=fore visible=true]
[image layer=7 page=fore storage="data12/立ち絵/朝日/asa_s_1_0_20.png"]
[cm]
そっか、言われてみればおあいこだったんだ。自分がした時は罪悪感がなかったなと今更ながらに反省した。
[p]
[cm]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18a.png"]
[layopt layer=1 page=fore visible=false]
[layopt layer=7 page=fore visible=false]
でもやはり目の前にいられるのは、とても恥ずかしい思いをした。
[p]
[voice storage="data11/ボイス/v_asa3380.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様」
[p]
[voice storage="data1/ボイス/v_lun6217.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「なんだ」
[p]
[voice storage="data11/ボイス/v_asa3381.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「恥ずかしいのであまり見ないでください」
[p]
[voice storage="data1/ボイス/v_lun6218.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「乙女か」
[p]
[voice storage="data11/ボイス/v_asa3382.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「というよりもどうして電気が点いてるんですか。恥ずかしいので消してください」
[p]
[voice storage="data1/ボイス/v_lun6219.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「少女か」ツッコミ代わりに手の中のものをぎゅっと握られた。ルナ様に触れられてると思うだけで、不思議と硬くなってしまっていた。
[p]
[voice storage="data1/ボイス/v_lun4812a.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「しかしあの日は、君にこんなものが付いていたのかと思い、正直げんなりしたものだが……」
[p]
[voice storage="data11/ボイス/v_asa3383.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「申し訳ありません」
[p]
[voice storage="data1/ボイス/v_lun6221.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いや、謝ることじゃない。ただこうして自分に余裕がある状態だと、そこまで嫌なものでもないな」ルナ様は右へ左へ僕の大切な場所を動かした。とても恥ずかしいです。
[p]
[voice storage="data1/ボイス/v_lun6222.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あ、痛くなかったか。すまない」
[p]
[voice storage="data11/ボイス/v_asa3384.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「いえあまり……というより全然。それどころか、その……」
[p]
[voice storage="data1/ボイス/v_lun6223.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「気持ちいいのか？」小さく縦に頷いた。ルナ様に主導権を握られている以上、嘘をついても意味がない。
[p]
[voice storage="data1/ボイス/v_lun6224.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日、大変だ」
[p]
[voice storage="data11/ボイス/v_asa3385.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「こ、今度はなんでしょう」
[p]
[voice storage="data1/ボイス/v_lun6225.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「さっきまで『そこまで嫌なものでもない』だったものが『愛しくて仕方ない』ものに変化した」
[p]
[voice storage="data11/ボイス/v_asa3386.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「微妙な光栄です」
[p]
[voice storage="data1/ボイス/v_lun6226.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「好きなひとが気持ちよくなるというのは、非常に嬉しいことだな……なんだか胸がきゅっとなる」ルナ様、その言葉にこちらもきゅっとなりました。
[p]
[voice storage="data1/ボイス/v_lun6227.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「で、実はその、気持ちよくなる方法というものを調べてみたんだ」
[p]
[voice storage="data11/ボイス/v_asa3387.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は？」
[p]
[voice storage="data1/ボイス/v_lun6228.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いやだから、前回私たちはあまりにも無知だっただろう。だからどうすればいいのか……調べたんだ」
[p]
[voice storage="data11/ボイス/v_asa3388.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「し、調べたとはどうやって？」
[p]
[voice storage="data1/ボイス/v_lun6229.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「まあその……ネットで」愕然とした。
[p]
[playse storage="data5/効果音/se811.ogg" channel="1"]
[cm]
あの誇り高き僕の主人が、ネットで……何を調べたって……。
[p]
[voice storage="data1/ボイス/v_lun6230.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日、大変だ。どんどん萎びてきたんだが、これは私の責任なのか。非常に申し訳ない気持ちになってきたんだが」
[p]
[voice storage="data11/ボイス/v_asa3389.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「うう、いけませんルナ様……あの美しくも気高いルナ様が、インターネットで中学生が検索するようなワードを打ちこんでいたのかと思うと、そのようなことをさせてしまった自分の不甲斐なさに涙が……」
[p]
[voice storage="data1/ボイス/v_lun6231.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君……朝日になると本当に入りこむな。もはや遊星さんの面影が欠片もないぞ」
[p]
[voice storage="data11/ボイス/v_asa3390.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ごめんなさい、今日はもう無理です……私の愛しいルナ様が……検索ワード……」
[p]
[playse storage="data5/効果音/se146.ogg" channel="1"]
[cm]
いまルナ様の検索エンジンを空の状態でクリックするとどんな単語が並ぶんだろう。想像するだけで胸が切ない。
[p]
[voice storage="data1/ボイス/v_lun6232.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あー……どうも私の責任みたいだな。わかった、私が悪かった。いまネットで見た気持ちいいことをしてあげるから期待しろ。というか期待されないと悲しい」
[p]
[voice storage="data11/ボイス/v_asa3391.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様が……あんな動画やそんな動画を……」
[p]
[voice storage="data1/ボイス/v_lun6233.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日の悪いところは入りこむと私の言うことですら聞かないところだな。まあいい、こっちも朝日を愛でたくて仕方ないんだ。いくぞ」僕にもはや意識はなく、虚ろな人形のようになっていた。糸の切れた操り人形だ。
[p]
[stopse channel="1"]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
だけどその糸をルナ様が無理やり括りつけて操り人形を復活させた。
[p]
[voice storage="data11/ボイス/v_asa3392.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「えっ……」
[p]
[voice storage="data1/ボイス/v_lun6234.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あむっ……んむ、んんんん」
[p]
[voice storage="data11/ボイス/v_asa3393.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「えっ、ええっ！？　えええええっ！？」
[p]
[playse storage="data5/効果音/se809.ogg" channel="2"]
[cm]
僕びっくり。びっくり通り越してぽっくりいきそう。ルナ様が？　僕の愛しいルナ様が？　何を！？
[p]
[fx kind="effect" motion="フラッシュ点滅2"]
[playse storage="data5/効果音/se127.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3394.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「頭がおかしくなってしまわれたのですか！？」
[p]
[font size="29:29"]
[cm]
べれろり。
[p]
[font size="24:24"]
[voice storage="data11/ボイス/v_asa3395.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「んッ……！」
[p]
[fx kind="effect" motion="横衝撃" shake="1" shake="1"]
[cm]
ルナ様の舌が僕の敏感に部分にべたりと貼りついた。今までに知らない快感が僕の芯をビンと震わせた。
[p]
[stopse channel="1"]
[stopse channel="2"]
[voice storage="data11/ボイス/v_asa3396.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ル、ルナ様いけませんっ……桜小路ルナ様ともあろうお方が」
[p]
[voice storage="data1/ボイス/v_lun6235.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んむっ……ぷはぁ。私はそんな大層な者じゃないぞ」
[p]
[voice storage="data11/ボイス/v_asa3397.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ですがルナ様がそんな、口っ……く、口で、その……私の……」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18a.png"]
[voice storage="data1/ボイス/v_lun6236.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「驚いたか」こくこくと何度も頷く。ルナ様は心から満足そうに微笑んでいた。
[p]
[voice storage="data1/ボイス/v_lun6237.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「これはとても気持ちいいらしい。しかもこちらが主導権を握れるという優れものだ」
[p]
[voice storage="data1/ボイス/v_lun6238.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「さらに、ここから朝日の顔を眺められると思うと……悪い、ぞくぞくしてきた」ドＳですね。
[p]
[voice storage="data1/ボイス/v_lun6239.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日にするのを楽しみにしていたんだ。邪魔をするなよ」
[p]
[voice storage="data11/ボイス/v_asa3398.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「でっ、ですがその、きたな……ぃものを……」
[p]
[voice storage="data1/ボイス/v_lun6240.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ふん」ぴち！　と指で先端を突っつかれた。また僕の芯にぶるりと震えが走った。
[p]
[voice storage="data1/ボイス/v_lun6241.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私だって他の人間のものなら想像するのも嫌だ。誰が触るか。見せられたらギロチンにかけて切りおとすレベルだ」
[p]
[voice storage="data1/ボイス/v_lun6242.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「だが先程も言ったが、朝日のはこう……愛しいな。全く汚くない。むしろいま愛情が膨らんでヤバいくらいだ。あぁ……むっ」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[cm]
ルナ様は再び僕の体の一部分を咥えこんだ。ねちょりと唾液が付着する。
[p]
[voice storage="data1/ボイス/v_lun6243.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んむ……んむ、ちゅっ……れろ、んれおっ……れろ、れろおっ……」
[p]
[voice storage="data1/ボイス/v_lun6244.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んちゅ、ちゅっ、んむ、れろぉ……んるるぅ……ちゅっ、れろ、れりゅっ……ん、ちゅっ」
[p]
[voice storage="data1/ボイス/v_lun6245.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んふふふふ……んちゅ、ちゅっ、れろっ……れろ、れろんっ……れおっ、れっ、れろぉ……」
[p]
[voice storage="data11/ボイス/v_asa3399.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「う、うぅゎ……」考えられない。想像できない。いまされていることが信じられない。あのルナ様が。プライドの高く僕の主人であるルナ様が、僕の汚い部分を咥えている。ここから見るルナ様の姿は怖いほどに妖艶だ。元から妖しい空気も纏っていたひとだけど……今日の空気は特別蠱惑的だ。
[p]
[voice storage="data1/ボイス/v_lun6246.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んむっ、じゅっ、ちゅうっ……れろぉ、れろっ、んれろ……じゅるっ」
[p]
[voice storage="data1/ボイス/v_lun6247.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「れろ、ちゅぱっ、んちゅうぅ……れっろ、れお、んむぅ、れろんっ、ちゅぱっ……ん、むむっ……ちゅ」しかも何が一番怖いって……こんなことをされた僕自身がいま……とても、気持ちいい。ルナ様の咥えている箇所が硬くなりきってる。痛いくらいに張りつめてる。僕はつまりルナ様にもっとして欲しいと思っている。気持ちいい……でもそれを口にしたら、ルナ様にこの行為を求めることになる。
[p]
[voice storage="data1/ボイス/v_lun6248.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んちゅっ、ちゅっ、じゅぶ、んっ、れろっ……んぷ、ちゅ、じゅうぅ……ちゅば、ちゅばっ、ちゅぶ」
[p]
[voice storage="data1/ボイス/v_lun6249.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んじゅぶっ、じゅっ、じゅるっ……れろれろ、んむぅ……れろ、ろれっ……んちゅ」僕の中で神聖な位置にあったひとが、僕のためにこんなことを……どう対応していいかわからない。でも、自分から求めていいものかはわからない。どうしよう……ルナ様、気持ちいい、です……。その時、思わずルナ様の顔を見てしまったせいで、僕の表情を窺っていたその目と視線がぶつかった。とても目を合わせつづけることができず、僕は目を逸らした。それを見たルナ様がにたりと笑う。
[p]
[voice storage="data1/ボイス/v_lun6250.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ぷは……君、恥ずかしいのか？」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18a.png"]
[voice storage="data11/ボイス/v_asa3400.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「…………」黙って頷いた。嫌な予感がする。
[p]
[voice storage="data1/ボイス/v_lun6251.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「気持ちいいのか？」もう一度黙って頷いた。れろ、と舌の先端で舐められた。
[p]
[voice storage="data1/ボイス/v_lun6252.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「反応が大きくないから詰まらない……」じろ、と睨まれる。そんなこと言われても。
[p]
[voice storage="data1/ボイス/v_lun6253.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日、これは命令だ。声をあげろ」
[p]
[voice storage="data11/ボイス/v_asa3401.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ！？」嫌な予感は的中した。めちゃくちゃな注文が飛んできた。
[p]
[voice storage="data1/ボイス/v_lun6254.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「感じたら声をあげろ。我慢したら許さない。私にはわかるんだ。君のここ、反応するからな」ぶんぶんと首を横に振った。ルナ様はそんな僕を嬉しそうに見ていた。
[p]
[voice storage="data1/ボイス/v_lun6255.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「我慢したら」ルナ様の指が伸びてきた。触れてはいけない場所に先端が当たる。
[p]
[fx kind="effect" motion="フラッシュ"]
[playse storage="data5/効果音/se860.ogg" channel="1"]
[playse storage="data5/効果音/se132.ogg" channel="2"]
[voice storage="data1/ボイス/v_lun6256.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「挿す」このひと本気だ……。
[p]
[playse storage="data5/効果音/se826.ogg" channel="2"]
[voice storage="data1/ボイス/v_lun6257.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「では再開だ。あー……れろれぉれろ」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[voice storage="data11/ボイス/v_asa3402.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「んッ……」
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18c.png"]
[voice storage="data1/ボイス/v_lun6258.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「声」つぷり、とルナ様の人差し指が進行した。僕は観念した。
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[voice storage="data1/ボイス/v_lun6259.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んむっ……ちゅう、ちゅぷっ……れろ、れぉ、れおんっ……んちゅ、んぷぅ……れろれろ、んちゅっ、ちゅっ」
[p]
[voice storage="data1/ボイス/v_lun6260.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「れろ、んちゅっ、んちゅっ……れろ、んっ、んむっ、ぐっ、んぐっ……んじゅぶううっ……んちゅう」
[p]
[voice storage="data11/ボイス/v_asa3403.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はッ……」つぷり。声を出さないと殺られる予感。だけど声を出すって、どんな風に出せばいいんだろう。よくネタで聞く「あん」とか「うん」でいいのかな。
[p]
[voice storage="data1/ボイス/v_lun6261.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んじゅるる、れろれろれろ、んぬるるるるっ……」
[p]
[stopse channel="2"]
[voice storage="data11/ボイス/v_asa3404.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あはん、あんあんあ、ああんあん」
[p]
[voice storage="data11/ボイス/v_asa3405.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あっあー。ああっーあー。うんうん。うっふん」ズブリ！
[p]
[font size="36:36"]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18c.png"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3406.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「……――～っ！！」
[p]
[font size="24:24"]
[cm]
第一関節までは、いったと思う。
[p]
[voice storage="data1/ボイス/v_lun6262.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んじゅっ、じゅぷっ、んっ、るれれれっ……んぬるぅ……じゅるぅっ、んっ、れろっ」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18b.png"]
[cm]
ルナ様はもはや言葉では注意しない。ふざけたら挿すという無言の威圧感だけが伝わってきた。そんなこと言われても……本当にどうすればいいかわかりません。
[p]
[voice storage="data1/ボイス/v_lun6263.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んぷっ、んちゅ、じゅるっ……んちゅ、んじゅるっ……はっ、ちゅぱっ、んむっ……じゅぷ！　じゅるっ」
[p]
[voice storage="data11/ボイス/v_asa3407.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あっ、はッ……あ、ああっ、ふッ……んっ」仕方なく、それっぽいと思われる演技をしてみた。第一関節以上は刺さってこない。
[p]
[voice storage="data1/ボイス/v_lun6264.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「じゅるっ、じゅりっ、んじゅるっ……ちゅぱ、じゅぽっ、じゅぽ！　じゅぷっ！」
[p]
[voice storage="data1/ボイス/v_lun6265.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んれっ、れろっ、じゅるるぅぅ……るれれれ、ちゅうっ……れろれろ、んじゅるっ」
[p]
[voice storage="data11/ボイス/v_asa3408.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ、はあっ、ふッ……あ、んっ、ふはッ……んっ、あっ」声を出していたら、ルナ様が僕をじっと見上げているのがわかった。
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18c.png"]
[cm]
明らかに口の動きを観察してる。酷い。声なんて出したくないのに。
[p]
[voice storage="data1/ボイス/v_lun6266.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「じゅぱっ、じゅぷ、んじゅ、ちゅっ……じゅっ！　んじゅっ、ちゅ、じゅうっ！」
[p]
[voice storage="data11/ボイス/v_asa3409.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あっ、やっ、んんっ……はッ、んっ、あっ……やっ、はッ……」
[p]
[voice storage="data1/ボイス/v_lun6267.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「れろれろォ……んじゅっ！　じゅぷっ！　じゅるんっ！　んちゅっ、ちゅ、じゅるううっ！」
[p]
[voice storage="data11/ボイス/v_asa3410.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ふっ、はッ……あ、ああっ、んっ……ふあっ、あっ、なん、かっ……あっ」ルナ様の指が体内でぐにぐにと動く。恐らく「なんだ？」と言ってるっぽい。指で話すのやめてください。
[p]
[voice storage="data11/ボイス/v_asa3411.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あの、前にした、ときのっ……出そうな、感じでっ……」
[p]
[voice storage="data1/ボイス/v_lun6268.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んじゅっ！　じゅぽっ！　じゅるんっ！　じゅぽ！　じゅぽぽっ！　じゅぽんっ！」
[p]
[playse storage="data5/効果音/se809.ogg" channel="1"]
[cm]
出そうって言ったら激しくなった！ここにきて、ルナ様の手が僕の部分を握って、ごしごしと扱きはじめた。
[p]
[voice storage="data11/ボイス/v_asa3412.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「なんッ……！　それっ、駄目、ですっ……おねがっ……お願い、しますっ……！」
[p]
[voice storage="data1/ボイス/v_lun6269.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「じゅぽっ！　じゅぽんっ！　ぢゅぽ！　じゅぶるっ！　じゅぽおっ！　じゅぽ！　じゅぷううぅ！」
[p]
[voice storage="data1/ボイス/v_lun6270.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「じゅるるっ！　ぢゅぽんっ！　ぢゅぽ！　じゅぽんっ！　じゅぷ！　ぢゅぶるっ！　ぢゅっ！　じゅんっ！」ルナ様は僕のお願いなんてまるで聞いてくれなかった。唾液に塗れたぐちょぐちょの部分を扱かれ、先端は咥えられ、止めに指でぐりぐりされた。声を出すのを忘れていた。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa3413.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はッ、でちゃっ、あっ、あっ！　やっ、ふあっ。あ、ルナ、さまっ……ふあっ、あっ！」
[p]
[voice storage="data1/ボイス/v_lun6271.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「じゅぷるっ！　じゅぷじゅぽっ、じゅぶんっ！　ぢゅるるる、んじゅっ！　ちゅ、じゅぽっ！」
[p]
[voice storage="data1/ボイス/v_lun6272.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「じゅぱっ！　じゅぶじゅぶっ、んじゅっ！　ぢゅぱあぅ！　じゅるっ、んじゅっ！　じゅるっ！」
[p]
[voice storage="data11/ボイス/v_asa3414.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あ、ああっ、ひうっ……！　はッ、あ、ああっ、でま、でますっ……だから、くちっ……！」
[p]
[voice storage="data1/ボイス/v_lun6273.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「じゅぶるっ！　じゅぶんっ！　じゅぶる、じゅぼっ……ぢゅるうっ！　ぢゅくっ、んじゅるっ！」
[p]
[voice storage="data11/ボイス/v_asa3415.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「だっ、だから、でちゃいまっ――」手でルナ様を押さえようとした。だけどその瞬間、指が第二関節まで突っこまれ、僕は絶句した。酷い。
[p]
[fx kind="effect" motion="振動" shake="1" shake="1"]
[playse storage="data5/効果音/se135.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3416.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あううううっ――！？」
[p]
[voice storage="data1/ボイス/v_lun6274.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「じゅぶるっ！　じゅぶんっ！　じゅぽっ！　じゅぶるっ、じゅうっ！　ぢゅるっ！」
[p]
[voice storage="data1/ボイス/v_lun6275.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ぢゅぼ、じゅぽっ！　じゅぽん！　じゅぷるぅ、じゅぱっ！　じゅぼおっ！」
[p]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data11/ボイス/v_asa3417.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「あ、あ、ああああ――っ！　で、でまっ――！」
[p]
[cm]
[fx kind="effect" motion="フラッシュ点滅2"]
[stopse channel="1"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data11/ボイス/v_asa3418.ogg"]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ふあっ！　あっ！　ああああああぁ――っ！」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18d.png"]
[fx kind="effect" motion="フラッシュ点滅2"]
[voice storage="data1/ボイス/v_lun6276.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んむっ！？　んむっ、ぐっ、んむむっ……！　んむっ……じゅるっ、じゅるぅ……ごくん」
[p]
[voice storage="data1/ボイス/v_lun6277.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ちゅっ、ちゅう、ちゅうぅ……ちゅっ、ちゅむ、じゅるううぅ……ごくん」発射させられた上、出したものを全部飲まれ……おまけに吸いあげられて、本当に全部を飲まれてしまった。
[p]
[voice storage="data11/ボイス/v_asa3419.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はあっ……はぁ、はっ……ふぁ」
[p]
[voice storage="data1/ボイス/v_lun6278.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「はッ、はあっ、ふはっ……はは、ははは……よーしよし、よくがんばった……」
[p]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun18e.png"]
[cm]
ルナ様の中で、僕の扱いは芸をひとつ覚えた犬のようだった。
[p]
[voice storage="data11/ボイス/v_asa3420.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ひどい、です……こんなの……普通、本当にするんですか……？」
[p]
[voice storage="data1/ボイス/v_lun6279.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「気持ちよくなかったか？」
[p]
[voice storage="data11/ボイス/v_asa3421.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「…………」僕は沈黙した。出してしまった以上、言い訳ができない。
[p]
[voice storage="data1/ボイス/v_lun6280.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君が良かったのなら、みんなするんだろう。私も見ていて楽しかった」
[p]
[voice storage="data11/ボイス/v_asa3422.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「いえ、この際、快感があるかどうかは別としても……ルナ様の、口に……口の中に」
[p]
[voice storage="data1/ボイス/v_lun6281.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん？」
[p]
[voice storage="data11/ボイス/v_asa3423.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「出してしまいました……申し訳ありません」何度も伝えたつもりだったけど、結局はルナ様の口の中に出してしまった。あんなものを出されて嫌じゃないひとはいないだろう。
[p]
[voice storage="data1/ボイス/v_lun6282.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「非常にまずかった」
[p]
[voice storage="data11/ボイス/v_asa3424.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「申し訳ありません……」
[p]
[voice storage="data1/ボイス/v_lun6283.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「でもとても愛しかった」
[p]
[voice storage="data11/ボイス/v_asa3425.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「え？」
[p]
[voice storage="data1/ボイス/v_lun6284.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「愛しくなって止められなかった。朝日、好きだ……かわいい。私にとって君以上に愛しいひとなどいない」
[p]
[voice storage="data1/ボイス/v_lun6285.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「だから全く嫌じゃなかった。むしろ口の中に出してほしかった。だから無理やり出させた」あんなもの出されて嫌じゃないひと……いた……。
[p]
[voice storage="data11/ボイス/v_asa3426.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「だけどやっぱり恥ずかしいです……それと申し訳ない気持ちでいっぱいになりました」
[p]
[voice storage="data1/ボイス/v_lun6286.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「許せ」ルナ様は僕の下半身に抱きついて、内腿や足の付根や、時には萎びた部分にキスを加えた。どうやら敏感になっているみたいで、ルナ様の唇が触れると思わず震えた。それを見たルナ様が、またくすりと笑う。
[p]
[voice storage="data1/ボイス/v_lun6287.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君は本当にかわいいな。もうずっと朝日のままでいいんじゃないか」
[p]
[voice storage="data11/ボイス/v_asa3427.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「それは……嫌です」
[p]
[voice storage="data1/ボイス/v_lun6288.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん？　もしかして本当に嫌だったのか？　それなら悪かった……正直に言ってほしい」これはからかわれているんだろうか。それとも天然で言ってるなら……でもルナ様はこういったことにはまるで無知みたいだし。
[p]
[voice storage="data1/ボイス/v_lun6289.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日？」
[p]
[voice storage="data11/ボイス/v_asa3428.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「き、気持ちよかったです……」
[p]
[voice storage="data1/ボイス/v_lun6290.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んん？」
[p]
[voice storage="data11/ボイス/v_asa3429.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様に求めてしまうくらい気持ちよかったです……だから、怖いんです」
[p]
[voice storage="data11/ボイス/v_asa3430.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「こんなことをしてくださいと、ねだるわけにはいきません。ですからあまり追いつめるのは……」
[p]
[voice storage="data1/ボイス/v_lun6291.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「追いつめてない。普通に求めてくれればいいじゃないか。気持ちいいなら言ってくれ」
[p]
[voice storage="data11/ボイス/v_asa3431.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「無理です。ルナ様に、もっと激しくとか、こうして欲しい、ああして欲しいなんて言えません」
[p]
[voice storage="data1/ボイス/v_lun6292.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そこは遠慮しなくていいと言っているのに」
[p]
[voice storage="data11/ボイス/v_asa3432.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「で、ではルナ様は私に求められますか？」
[p]
[voice storage="data1/ボイス/v_lun6293.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「――あン？」
[p]
[voice storage="data11/ボイス/v_asa3433.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「前回は恥ずかしがっていらしたので……私にこうして欲しい、ああして欲しいと言えますか？」少し強引気味に最後まで持っていかれたことと、羞恥心が相まって、僕は拗ねた口の利き方をしてしまった。それはもちろん大失敗だった。
[p]
[voice storage="data1/ボイス/v_lun6294.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日……せっかく可愛かったのに、そういうことを言うのか……君はわかっていないようだが、私と君には主人と従者という違いがある。君がその関係でいたいと言ったんだ」
[p]
[voice storage="data11/ボイス/v_asa3434.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は、はい」
[p]
[voice storage="data1/ボイス/v_lun6295.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「まだ私の言うことは聞くんだよな？」
[p]
[voice storage="data11/ボイス/v_asa3435.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「そのつもりです」
[p]
[voice storage="data1/ボイス/v_lun6296.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ではちょっぴりお仕置きをしよう。まだ最終目的まで達してないしな」
[p]
[voice storage="data11/ボイス/v_asa3436.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「さ、最終目的……」そうだった。ルナ様の目標は別のところにあったんだ。それを叶えてあげる目的で始めたことだった。
[p]
[voice storage="data1/ボイス/v_lun6297.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日、四つん這いになれ」
[p]
[voice storage="data11/ボイス/v_asa3437.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は？」
[p]
[voice storage="data1/ボイス/v_lun6298.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「四つん這い。ギャグじゃないぞ。さあほらほら」あ、もしかして僕……触れちゃいけないルナ様のスイッチ押しちゃってる？だけど彼女の命令に逆らえるはずもなく、僕は両手両膝を付いて犬のような格好をした。
[p]
[cm]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19a.png"]
[voice storage="data1/ボイス/v_lun6299.ogg"]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「いいなこれ」僕はあまりのことに体を震わせていた。
[p]
[voice storage="data1/ボイス/v_lun6300.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日の大切なところが丸見えだ。支配感がすごい」僕がいま見ているのは自分のベッドだ。愛しいはずの主人はいない。ルナ様は僕の後ろ側へ周り、下着を脱いだ下半身のスカートを捲りあげていた。つまりなにも着ていない。ルナ様の前で、自分の一番恥ずかしい部分を見せている。嫌なわけじゃない。だけどとても恥ずかしくて、ルナ様に見られている、見せてしまっているという罪悪感でいっぱいだった。
[p]
[voice storage="data1/ボイス/v_lun6301.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「これはまずどうしようか？」つん、と剥きだしの先端をつつかれた。抵抗ができない。
[p]
[voice storage="data11/ボイス/v_asa3438.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ル、ルナ様」
[p]
[voice storage="data1/ボイス/v_lun6302.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「なんだろう」
[p]
[voice storage="data11/ボイス/v_asa3439.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様は嫌ではありませんか」
[p]
[voice storage="data1/ボイス/v_lun6303.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「全く。さっきも言ったが、君の体である限り、どの部分だろうととても愛しい」ちゅ、とキスをする音が聞こえた。普通にしただけなら聞こえるはずがないから、わざと音を立てたんだ。
[p]
[voice storage="data1/ボイス/v_lun6304.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「では続きをするが、絶対に逃げるなよ。逃げたら挿す」また挿されるんだ。
[p]
[voice storage="data1/ボイス/v_lun6305.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ではー……れろっ」
[p]
[voice storage="data11/ボイス/v_asa3440.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「――！！」どっ、こっ、をっ、舐っ、めっ……！僕のお尻の中心部を艶めかしい感触が襲った。気を抜けば全身の力が抜けてしまいそうだ。
[p]
[voice storage="data11/ボイス/v_asa3441.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルっ、ルナっ、ルナルナルナ、ルナ様……！」
[p]
[voice storage="data1/ボイス/v_lun6306.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「誰だルナルナ様。何をされているのかわかっていなければそれでいい。続きをする」
[p]
[voice storage="data1/ボイス/v_lun6307.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「んー……れろ、れろっ……れろんっ、れろっ」
[p]
[voice storage="data11/ボイス/v_asa3442.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様、それだけはっ……ひうっ、愛しい、ルナ様に……そんな……」
[p]
[voice storage="data11/ボイス/v_asa3443.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「一番、汚いところを……ひっ、ううっ……ひうっ！」
[p]
[voice storage="data1/ボイス/v_lun6308.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「遅かれ早かれ、君の体の全ての場所に舌を這わせるつもりだ」
[p]
[voice storage="data1/ボイス/v_lun6309.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私の指と舌で触れていない部分がない体にする。君の全ては私のものだ」
[p]
[voice storage="data11/ボイス/v_asa3444.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナさま……元より全てを捧げるつもりでいましたけど……」ショーの日の夜に全てを捧げると告白した時から。
[p]
[voice storage="data1/ボイス/v_lun6310.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「れろっ、れろ、れちゅ……んちゅ、ちゅっ、れろっ……」
[p]
[voice storage="data11/ボイス/v_asa3445.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ふあっ、ひっ、ううっ……あっ、ひあっ、んっ……！」愛しいひとに汚い場所を舐めさせている罪悪感と背徳感は、僕の体をより敏感にさせた。
[p]
[voice storage="data1/ボイス/v_lun6311.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん、んー……ちゅっ、ちゅっ、れろ……そろそろいいか」
[p]
[voice storage="data11/ボイス/v_asa3446.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「えっ……？」
[p]
[voice storage="data1/ボイス/v_lun6312.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「次の段階へ進む。最終目的は忘れるなよ」う……ここまで来たら逃げられるとも思えないけど、次はもしかして……。
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19b.png"]
ぬぷり。
[p]
[voice storage="data11/ボイス/v_asa3447.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様――っ！？　逃げたら挿すって言ったのに、私まだ逃げてませんよ！？」
[p]
[playse storage="data5/効果音/se149.ogg" channel="1"]
[voice storage="data1/ボイス/v_lun6313.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「違う、待て、落ちつけ。事実を確かめるまでは現実を受けいれるべきじゃない！」
[p]
[voice storage="data11/ボイス/v_asa3448.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「現実ってなんです！？」
[p]
[voice storage="data1/ボイス/v_lun6314.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君は前を見ていろと言っただろう。目で見えるものが真実だ。君の主人を疑うな」そんなこと言ってる間にも、ルナ様の指はずぶり、ずぶりと入りこんできた。
[p]
[voice storage="data11/ボイス/v_asa3449.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ、様っ……ちょっと、痛いです……」
[p]
[stopse channel="1"]
[voice storage="data1/ボイス/v_lun6315.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「知っている。私も最初は痛かった。体内へ異物を挿入されるというのは中々に恐怖だろう」
[p]
[voice storage="data11/ボイス/v_asa3450.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「うう……ルナ様、信じてます……」指が進む度に舌がべろりとそこ付近を舐める。潤滑油にしてくれてるんだ。しかも侵入してきた指が、ぐにりぐにりと尺取虫のように動いている。中を拡げられてる感覚だ。
[p]
[voice storage="data11/ボイス/v_asa3451.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様……あまり、気持ちよくはありません……」
[p]
[voice storage="data1/ボイス/v_lun6316.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん、そうかおかしいな……もう少し時間がかかるのかもしれない。少し待て」ぐにぐにと動くルナ様の指。だけど実際に反応がないとわかったんだろう。ルナ様の指の動きが緩慢になってきた。
[p]
[voice storage="data1/ボイス/v_lun6317.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「……詰まらないな」
[p]
[font size="18:18"]
[voice storage="data11/ボイス/v_asa3452.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は？」
[p]
[font size="24:24"]
[playse storage="data5/効果音/se826.ogg" channel="1"]
[cm]
とんでもない声が聞こえた。
[p]
[voice storage="data11/ボイス/v_asa3453.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様……あのいま私、けっこうとんでもないことされてるんですけど、それで詰まらないと言うのはあまりといえばあんまり……」
[p]
[voice storage="data1/ボイス/v_lun6318.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「じゃあなにか君が喜ぶ方法はないか教えてほしい」
[p]
[voice storage="data11/ボイス/v_asa3454.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「わかりません……申し訳ありません、私も初めてなもので」
[p]
[voice storage="data1/ボイス/v_lun6319.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「そうか、そうだったな」ルナ様が動きを止めて、じーっと観察を始めている。
[p]
[stopse channel="1"]
[cm]
なんかこの格好のまま待機するのって、ちょっと間抜けっぽい……。
[p]
[voice storage="data1/ボイス/v_lun6320.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「やはり本丸か」
[p]
[voice storage="data11/ボイス/v_asa3455.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「は？」ルナ様は指を挿したのとは別の手で、わっしと僕の体の一部を擦りはじめた。
[p]
[voice storage="data11/ボイス/v_asa3456.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「なっ……？」
[p]
[voice storage="data1/ボイス/v_lun6321.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ここが気持ちいいのは確かだろう」わしわしと上下に擦られている。わりとその力に手加減はない。
[p]
[voice storage="data11/ボイス/v_asa3457.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「なっ、なんっ、待っ……ルナ様っ……！？」
[p]
[fx kind="effect" motion="横揺れ" shake="1" shake="1"]
[voice storage="data1/ボイス/v_lun6322.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日、声をあげろ。命令だ」
[p]
[voice storage="data11/ボイス/v_asa3458.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「うう～ッ……！」わしわしと上下に動く手。ぐにりぐにりと中を動かす指。完全にルナ様の手で弄ばれている感覚が、惨めではないけどどうしようもない屈服感に僕を苛ませていた。
[p]
[voice storage="data11/ボイス/v_asa3459.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ、はあっ、はッ……」
[p]
[voice storage="data11/ボイス/v_asa3460.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「やっ、くっ……ルナ様、これ……いつまでっ……！」
[p]
[voice storage="data1/ボイス/v_lun6323.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「私の最終目的は君の初めてだと言っただろう」
[p]
[voice storage="data11/ボイス/v_asa3461.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ふあッ……！」しかも恐ろしいことに、ルナ様の手で弄られたそこは、一度出したばかりなのに大きく硬くなりはじめた。
[p]
[voice storage="data1/ボイス/v_lun6324.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん？　朝日、反応してるみたいだぞ？　楽しくなってきたかもしれない」
[p]
[voice storage="data11/ボイス/v_asa3462.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ、はあっ……ルナ様……あの、こんなのっ……！」
[p]
[voice storage="data1/ボイス/v_lun6325.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「二本目を挿れる」
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19c.png"]
[voice storage="data11/ボイス/v_asa3463.ogg"]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「うううっ……うくっ、ひうっ……！」
[p]
[voice storage="data1/ボイス/v_lun6326.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日……とても楽しい。君の体が反応しているとよくわかる」
[p]
[voice storage="data11/ボイス/v_asa3464.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「そう、いうのはっ……ううっ、普通逆、ですっ……！」
[p]
[voice storage="data1/ボイス/v_lun6327.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「君が主従関係を選んだんだろう。私は念も押したし、好き勝手にすると言ったはずだ」反論できない。確かにルナ様から事前に提案はあった。選んでしまったのは僕の方だ。わしわしと上下に擦られる場所が気持ちいい。あのルナ様の綺麗な細い指で掴まれてるのかと思うと……。
[p]
[voice storage="data1/ボイス/v_lun6328.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「あ、また大きくなった」
[p]
[voice storage="data11/ボイス/v_asa3465.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ごめんなさいっ……！」
[p]
[voice storage="data1/ボイス/v_lun6329.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「謝らなくていいと言ってるのに……じゃあこういうことされたらどうするんだ？」
[p]
[voice storage="data1/ボイス/v_lun6330.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「れろっ……ちゅ」
[p]
[voice storage="data11/ボイス/v_asa3466.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ひっ……！」先端を舐められた。あの唾液と粘膜の感触が、僕の敏感な場所を刺激する。
[p]
[voice storage="data1/ボイス/v_lun6331.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「れろっ、ちゅっ……ん、また大きくなった。しかもぴくぴく震えてる」
[p]
[voice storage="data1/ボイス/v_lun6332.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日、私はこういう反応が見たかったんだ。切なそうに、もどかしそうに、私の手の中で踊る君の体を弄りたかったんだ。愛しい」このひと本物のドＳだ……もう今さらすぎて諦めがついてきたけどっ……！
[p]
[playse storage="data5/効果音/se810.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa3467.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様に……」
[p]
[voice storage="data1/ボイス/v_lun6333.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「ん？」
[p]
[voice storage="data11/ボイス/v_asa3468.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「ルナ様に喜んでもらえるなら……それが私の喜びです」
[p]
[voice storage="data1/ボイス/v_lun6334.ogg"]
[cm]
[font size=20 color=0xffffff]【桜小路ルナ】[/font][r]「朝日…………いやそんな格好できゅんとさせられても」ちゅ、とまたキスをされた。敏感な場所に。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa3469.ogg"]
[cm]
[font size=20 color=0xffffff]【小倉朝日】[/font][r]「はっ……はっ、あっ……」
[p]
[cm]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19d.png"]
どうしよう。このままだと多分果てて、そのまま終わりにできそうな気がする。だけどルナ様は僕の初体験を楽しみにしてくれていたし……しかも相当。でもここまでで、かなり痛々しいほどのことをされてるのに、これ以上のことがあるのかと思うと……。ここが最後の分かれ目だと思う。黙っていればここで終われる。ルナ様に言えばいま以上の大惨事が待っている。僕はそれでも……？
[p]

*SecneBack
[msgshow]
[link target="*Qsel1_0"]ここでギブアップ[endlink]
[link target="*Qsel1_1"]ルナの楽しみを優先[endlink]
[p]
*Qseldone_1
[cm]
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
[layopt layer=base page=fore visible=false]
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
[jump storage="scenario/本編/L12_04D6.ks" target="*MAIN"]

*Qsel1_0
[call storage="scenario/select.ks" target="*L12_04D5_sel1_0"]
[jump target="*Qseldone_1"]

*Qsel1_1
[call storage="scenario/select.ks" target="*L12_04D5_sel1_1"]
[jump target="*Qseldone_1"]
