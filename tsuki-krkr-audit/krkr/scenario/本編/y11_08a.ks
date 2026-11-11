; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[scenetitle arg="\"はちみつ☆百合メイド\"|\"１１月下旬\""]
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[qlie tag="syssub" name="SceneSkipjudge"]
[if exp="Q.ResultInt==1"]
[qlie tag="syssub" name="SceneSkipMenu"]
[if exp="Q.ResultBtnInt[0]==1"]
[jump storage="scenario/本編/Y12_01A.ks" target="*MAIN"]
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
[image layer=0 page=back storage="data2/画像/bg/bg21c.png"]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[voice storage="data1/ボイス/v_min6875.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「私は悟ったね――」
[p]
[playbgm storage="data1/音楽/bgm53.ogg"]
何故か湊は上級者ぶっていた。
[p]
[voice storage="data1/ボイス/v_min6876.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「エッチってのは楽しくやるべきだ！」
[p]
[voice storage="data11/ボイス/v_asa4556.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「その考え方自体に異論はないけど、どうして今それを？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min6877.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょをおちょくり、朝日を愛してみたいからだ！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
まあこんな格好させられた時点で、こんな展開がわかってはいたけど。
[p]
[voice storage="data1/ボイス/v_min6878.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「というわけで今日はイメージプレイでいこう！　私！　秋葉原という土地を詳しく知らずに来てメイド喫茶に初めて入った性質の悪い強面のお兄さん！」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[voice storage="data11/ボイス/v_asa4557.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「テンション高いなあ……」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_min6879.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日！　当店の人気ナンバー１メイド！　はいスタート！」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[voice storage="data11/ボイス/v_asa4558.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「止めるどころか、異論を挟む余地もないんだね」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min6880.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊＠強面[/font][r]「おうおう姉チャン、メイドさんなンやってなあ。メイドさんちゅうたら何でも言うこと聞いてくれるんやろ」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[voice storage="data1/ボイス/v_min6881.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊＠強面[/font][r]「脱げや」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[voice storage="data11/ボイス/v_asa4559.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「店長、警察呼んでもらえますか――」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min6882.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊＠弱面[/font][r]「それをやったらイメージプレイ終了だよ！」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_06.png"]
強面のお兄さんは慌てて僕を引きとめた。弱気な強面のお兄さんだ。
[p]
[voice storage="data1/ボイス/v_min6883.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょ？　こういうのはお互い入りこまないと楽しくないよね？　二人の協力の元に為されるべきことだと思うよ？　君は共同生活において――」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_02.png"]
何故か僕は説教をされた。
[p]
[voice storage="data1/ボイス/v_min6884.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあ設定を変えよう。私はシモネタ大好き風のレストランのエロ店長。朝日は当店の人気ナンバー１メイド。いいね？」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data11/ボイス/v_asa4560.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「人気ナンバー１っていうのは必要なの？」
[p]
[faceimg file="朝日/ASA_F_5_0_04"]
[voice storage="data1/ボイス/v_min6885.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「その方が萌えると思うんだ。はいそれじゃスタート！　あーおほんおほん。小倉君、ちょっといいかね」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[voice storage="data11/ボイス/v_asa4561.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はいなんでしょう店長」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
とにかく湊が楽しそうにしているので、僕は付きあってみることにした。
[p]
[voice storage="data1/ボイス/v_min6886.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊＠店長[/font][r]「君も当店のナンバー１になったことだし、自覚も出てきたと思う」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data1/ボイス/v_min6887.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊＠店長[/font][r]「人気が出るということは、それだけ覚悟がいるということだ。君も追われる立場として不安も多いことだろう。そこで閉店後に二人で特別レッスンをしたいと思うのだが」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_01.png"]
[voice storage="data11/ボイス/v_asa4562.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はい」
[p]
[faceimg file="朝日/ASA_F_5_0_00"]
[voice storage="data1/ボイス/v_min6888.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊＠店長[/font][r]「迷惑な客が来た際の対処法についての勉強をしよう。一流のメイドは接客も一流。どんな難題が降りかかろうと、慌てず騒がず落ちついて対処するんだ」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_00.png"]
[voice storage="data1/ボイス/v_min6889.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊＠店長[/font][r]「というわけで、まずは俺が強面の兄ちゃん役をやろう」
[p]
[voice storage="data11/ボイス/v_asa4563.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「また強面だ！」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
[voice storage="data1/ボイス/v_min6890.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊＠強面[/font][r]「脱げや」
[p]
[image layer=1 page=fore storage="data3/立ち絵/柳ヶ瀬湊/min_s_6_0_05.png"]
[voice storage="data11/ボイス/v_asa4564.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「しかも言ってることさっきと同じ！」
[p]
[faceimg file="朝日/ASA_F_5_0_10"]
[voice storage="data1/ボイス/v_min6891.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊＠強面[/font][r]「この店のために俺が新メニュー考えたったから姉チャン作ってみいや」どうしても今日はこの展開をやりたいってことなんだろうな……僕は諦めて従うことにした。
[p]
[voice storage="data1/ボイス/v_min6892.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあはい、スカートめくって」
[p]
[image layer=1 page=fore storage="data12/立ち絵/柳ヶ瀬湊/min_s_6_0_04.png"]
[voice storage="data11/ボイス/v_asa4565.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「え、ここから素……？　それは拒否権ないの？」
[p]
[faceimg file="朝日/ASA_F_5_0_05"]
[voice storage="data1/ボイス/v_min6893.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「まあまあ私を信じて。気持ちよくしてあげるから、はい座って」とりあえず湊から勧められるまま椅子に座った。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[layopt layer=1 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/ev/min19a.png"]
[stopbgm]
[qlie tag="savefilter" arg="1"]
[voice storage="data1/ボイス/v_min6894.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はいじゃあ、デコレーションします」
[p]
[playbgm storage="data1/音楽/bgm42.ogg"]
[playse storage="data5/効果音/se137.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4566.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「なにしてるの！？」湊はどこかから持ってきた生クリームの入った絞り袋で、僕の身体の一部をデコレーションし始めた。
[p]
[stopse channel="1"]
しかも生クリームだけに留まらず、チョコペン、チョコスプレーまで装備しての完全遊ぶ気満々だ。
[p]
[voice storage="data1/ボイス/v_min6895.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「実は今日、知り合いのおばちゃんとこで大量にこの手のアイテムが余っちゃったらしくて。少しお裾分けもらってきた」
[p]
[voice storage="data11/ボイス/v_asa4567.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やめようよ……食べ物粗末にしたら駄目だよ？」
[p]
[voice storage="data1/ボイス/v_min6896.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「粗末にしないよ、全部舐めとるから」
[p]
[voice storage="data11/ボイス/v_asa4568.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「…………」そういう問題なのかな、これ……。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/min19b.png"]
[voice storage="data1/ボイス/v_min6897.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあいただきます。れろり」
[p]
[msgshow]
[voice storage="data11/ボイス/v_asa4569.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んっ」う……行為自体は誉められたものじゃないけど、舐めとられるのは気持ちいい……。
[p]
[voice storage="data1/ボイス/v_min6898.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「いやこれナイスアイデアじゃない？　前からしょっぱくて舐めにくいとは思ってたんだよ！」
[p]
[image layer=0 page=back storage="data2/画像/ev/min19a.png"]
[voice storage="data1/ボイス/v_min6899.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「これならガンガンいけちゃうね。はいそれじゃあもっかい付けてー」
[p]
[voice storage="data11/ボイス/v_asa4570.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うう、なんだろうこの背徳感。やっぱりやめよう……」
[p]
[image layer=0 page=back storage="data2/画像/ev/min19b.png"]
[voice storage="data1/ボイス/v_min6900.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んー……れろっ」
[p]
[voice storage="data11/ボイス/v_asa4571.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「んっ」気持ちいい……。
[p]
[voice storage="data1/ボイス/v_min6901.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「れろ……ぴちゃ、れろっ……ん、ちゅう……れろっ、んっ、れろっ」
[p]
[voice storage="data1/ボイス/v_min6902.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うは、あまぁい……れろっ、れろ、ぺろっ……れろ、ちゅう……れろっ」
[p]
[voice storage="data1/ボイス/v_min6903.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んふふふ……最初はこのプレイに否定的だった朝日ちゃんも、随分と気持ちよそうな顔してるねえ？　ええ？」
[p]
[voice storage="data11/ボイス/v_asa4572.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「また新キャラ？　今度はなに？」
[p]
[voice storage="data1/ボイス/v_min6904.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「気持ちいいなら素直にそう言ってくれれば、もっとよくしてあげるよ？　ほらほら、ぺろりぺろり」
[p]
[voice storage="data11/ボイス/v_asa4573.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うっ……湊、上手になった？」
[p]
[voice storage="data1/ボイス/v_min6905.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「何度もしてるからね。ゆうちょの喜んでくれるツボはわかってきた。ん、れろっ……れろれろ、るろろぉ……れろっ」
[p]
[voice storage="data1/ボイス/v_min6906.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「れろん、れろっ……れろ、るろぉ……れろぉ、れろっ、んっ、れろっ……生クリーム、足りなくなってきた」
[p]
[voice storage="data11/ボイス/v_asa4574.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「あ……じゃあこのアブノーマルなのは終わり？」よかった……ちょっと気持ちよかったけど、あんまり普通じゃないことをやりすぎて癖になるのも……。まあ生クリームなんてそうそう用意できないか。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/min19c.png"]
[voice storage="data1/ボイス/v_min6907.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあ次ははちみつ祭りの開催だ！　ヒャッハー！」
[p]
[msgshow]
[playse storage="data5/効果音/se137.ogg" channel="1"]
[voice storage="data11/ボイス/v_asa4575.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ちょっと！？」今度は僕の身体の一部が飴色に覆われた。
[p]
[stopse channel="1"]
[voice storage="data11/ボイス/v_asa4576.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「や、やめようよ、はちみつ祭りとかそういうのいいから……」
[p]
[voice storage="data1/ボイス/v_min6908.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ハニー・サンライズ・フェスティバルの開催だあ！」
[p]
[voice storage="data11/ボイス/v_asa4577.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「英語もいいから……」
[p]
[voice storage="data1/ボイス/v_min6909.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ゆうちょの性欲はどこにあるの？　なにをすれば喜んでくれるの？　はちみつだよ？　普通考えなくない？　喜ぶべきだよ？」
[p]
[voice storage="data11/ボイス/v_asa4578.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「普通がいい」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/min19d.png"]
[voice storage="data1/ボイス/v_min6910.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「れろん」
[p]
[cm]
[voice storage="data11/ボイス/v_asa4579.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「うわっ……」ローションのような液体に包まれての舌の感触は滑らかだった。
[p]
[voice storage="data1/ボイス/v_min6911.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「れろ……れろぉ、ちゅぷ……あはは、あまーい。れろぉ……んむ、れろっ……」
[p]
[voice storage="data1/ボイス/v_min6912.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ぺろ、れろっ……んちゅう……れろっ、れりゅ、れろっ……ちゅぷぅ」
[p]
[voice storage="data11/ボイス/v_asa4580.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ……う、ぅ……気持ちいい、けど……」
[p]
[voice storage="data1/ボイス/v_min6913.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「しかもはちみつ効果でお肌もすべすべに違いないかもだ」
[p]
[voice storage="data11/ボイス/v_asa4581.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「こんなところすべすべにしてどうするの……やめてよ」
[p]
[voice storage="data1/ボイス/v_min6914.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あははっ。ごめん、そんなかわいい顔でやめてって言われると、昔のゆうちょみたい」
[p]
[image layer=0 page=back storage="data2/画像/ev/min19c.png"]
[voice storage="data1/ボイス/v_min6915.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だから逆効果なんだぜ。よけい可愛がってやりたくなっちゃうかもだ」またはちみつかけてる……もう全くやめる気ないこの子。
[p]
[voice storage="data11/ボイス/v_asa4582.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「でも反応してる僕にも責任あるのかな。うん。わかった認めるよ。気持ちいい」
[p]
[voice storage="data1/ボイス/v_min6916.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「よっしゃゆうちょが乗ってきた！　じゃあたっぷり気持ちよくしたげるから、まあまあ楽しんでってよ」
[p]
[image layer=0 page=back storage="data2/画像/ev/min19d.png"]
[voice storage="data1/ボイス/v_min6917.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「れろぉ……んっ、れろ……」
[p]
[voice storage="data11/ボイス/v_asa4583.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ん……気持ちいい」
[p]
[voice storage="data1/ボイス/v_min6918.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はっ、はあっ……れろ、れろっ……んちゅ、れろっ……れろぉ」
[p]
[voice storage="data1/ボイス/v_min6919.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちゅっ、ちゅ、れろぉ……れろ、れろっ……んむ、れろっ……はっ、はぁ……んちゅっ」
[p]
[voice storage="data1/ボイス/v_min6920.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「れろっ、ん、れろ、んんっ……おいし……あまぁい……へへ」
[p]
[voice storage="data11/ボイス/v_asa4584.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊はいっつも僕を楽しませようとがんばってるなあ」
[p]
[voice storage="data1/ボイス/v_min6921.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そう？　いっつもこんなもんだよ私」
[p]
[voice storage="data1/ボイス/v_min6922.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「別に深い考えとかあるわけじゃないし、せっかく一緒に暮らすなら楽しい方がいいもんね、毎日……」
[p]
[voice storage="data11/ボイス/v_asa4585.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん毎日」
[p]
[voice storage="data1/ボイス/v_min6923.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「毎日……これからずっと一緒だもんねえ。毎日楽しくしたいよね」
[p]
[voice storage="data1/ボイス/v_min6924.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ありがとねゆうちょ。私と一緒にいてくれてありがとうだよ。ほんとうに」それまでけらけら笑っていた湊の動きがぴたと止まった。
[p]
[voice storage="data1/ボイス/v_min6925.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「あー……なんでちょっぴりメランコリックになるようなこと言うかなあ……って言ってないか。楽しく暮らそうって言っただけか」
[p]
[voice storage="data11/ボイス/v_asa4586.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「そういえば僕も毎日楽しく暮らすのが夢だった」
[p]
[voice storage="data1/ボイス/v_min6926.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え？」
[p]
[voice storage="data11/ボイス/v_asa4587.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「もう遺書まで決まってるんだ。だから湊と一緒でよかった。本当、毎日が楽しくなるから」
[p]
[voice storage="data1/ボイス/v_min6927.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「おーい、はちみつ塗ったくられた状態でなにゆってんのこのひと」
[p]
[voice storage="data1/ボイス/v_min6928.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「なんだよーしんみりさせて途中でやめさせようって魂胆かよう。ちっ、少し作戦に乗っちゃったよ。そんなにはちみつが嫌かい？」
[p]
[voice storage="data11/ボイス/v_asa4588.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「うん、普通に嫌だよ。湊にされるのは嫌じゃないけど、生クリームとかはちみつはもういい」
[p]
[voice storage="data1/ボイス/v_min6929.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「せっかくゆうちょはこういうの好きかなと思って用意したのに」
[p]
[voice storage="data11/ボイス/v_asa4589.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「どうして僕がはちみつ塗られるのが好きと思ったのか聞きたい……」
[p]
[voice storage="data1/ボイス/v_min6930.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「頭きた。これから本気でイジめてやっから覚悟するんだな！」湊ははちみつをポイ捨てして、もぞもぞと僕の足の間に潜りこんできた。最後までする気満々だ。ここまで来たら、僕も、うん、湊にしてもらおう。恋人が愛しいし。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[cm]
[image layer=0 page=back storage="data2/画像/ev/min20a.png"]
今度は湊がはちみつの残りを舐めとるかのように、ぱくりと咥えこんだ。
[p]
[msgshow]
れろりと舌が絡みつく。さっきは冗談で言ったけど、本当に湊は上手くなってしまった。
[p]
[voice storage="data1/ボイス/v_min6931.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「れろ……ちゅ」
[p]
[voice storage="data1/ボイス/v_min6932.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んー、れろれろれろ……れろろ……ちゅう、ちゅぱっ」
[p]
[voice storage="data1/ボイス/v_min6933.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んむぅ……ちゅぱ、ちゅぷっ、ちゅぶっ……んちゅうぅ……ぷは」
[p]
[voice storage="data1/ボイス/v_min6934.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「はあ……うんやっぱり甘い方が舐めたときに舌が絡みつく強さは違うよ？　我ながらナイスアイデアだと思ったんだけどなあ」
[p]
[voice storage="data11/ボイス/v_asa4590.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「絶対最初はそんな狙いなかったよね？　普通に遊んでただけだよね？」
[p]
[voice storage="data1/ボイス/v_min6935.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ヘン、なんだよぅゆうちょは。朝日みたいな顔ばかりしやがって」
[p]
[voice storage="data11/ボイス/v_asa4591.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「紛うことなく朝日だからね」
[p]
[voice storage="data1/ボイス/v_min6936.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「てかまだ正体知らなかった頃に、この子かわいいなあ、将来絶対素敵な彼氏見つけて幸せになるんだろうなあ、と思ってた自分が死にたい」
[p]
[voice storage="data11/ボイス/v_asa4592.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「自分ではそこまで言われるほどだと思ってなかったけど、そういうものなの？」
[p]
[voice storage="data1/ボイス/v_min6937.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「だってこっち来ても男の子にモテてるんでしょ？　男の子に告白された数は？　女の子に告白された数は？」
[p]
[voice storage="data11/ボイス/v_asa4593.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「比較したくない……」客観的な事実として数字で比較されると一目瞭然だった。
[p]
[voice storage="data1/ボイス/v_min6938.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そんな人気の女の子を独り占めできるなんて幸せ者だね私は。はいゆうちょ声出して」
[p]
[voice storage="data11/ボイス/v_asa4594.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「絶対ヤダ」
[p]
[voice storage="data1/ボイス/v_min6939.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゃあ出させる。んむっ……ちゅぷ、ちゅうっ……」
[p]
[voice storage="data11/ボイス/v_asa4595.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う……ん、はあっ……」なんだかおかしな方向に誘導されたけど。声……はさすがに出ないよね？　湊はけっこう大きな声出す子だけど、正直、他のひとがどういう風にしてるのかわからないから、そもそも声を出すのが普通なのかどうかもわからない。
[p]
[voice storage="data1/ボイス/v_min6940.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちゅぶ、ちゅうっ、ちゅるるぅ……ちゅぱっ、んちゅ、ちゅっ……じゅる、じゅぱっ」
[p]
[voice storage="data1/ボイス/v_min6941.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゅぱっ、じゅぽっ、んじゅるる……じゅぷ、じゅるっ、んじゅるぅ……じゅぽんっ！」
[p]
[voice storage="data11/ボイス/v_asa4596.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ぅ……」気持ちいい……さっきまで何度も舐められたのもあって、もう昂ぶってきた。
[p]
[voice storage="data1/ボイス/v_min6942.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うわあ……朝日の顔でそんな切ない顔されると、本当に女の子としてるみたい。レズとか百合ってこういう感覚なんだ」喋ってる間も、湊はがっしゅがっしゅと僕の身体の一部を擦っている。
[p]
[voice storage="data1/ボイス/v_min6943.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日のこういう顔、見たいと思ってる子いっぱいいるんだろうなあ」
[p]
[voice storage="data11/ボイス/v_asa4597.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やめて……素で傷付くから」
[p]
[voice storage="data1/ボイス/v_min6944.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ああ、ごめんごめん。ちょっと私も感覚おかしくなってた。んじゃ、したげるね」再び口の中へ体の一部が呑みこまれ、僕はすぐ限界寸前まで追いこまれた。
[p]
[voice storage="data11/ボイス/v_asa4598.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、はあっ……」
[p]
[voice storage="data1/ボイス/v_min6945.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んじゅっ！　じゅるっ！　じゅぽっ、んじゅっ……れろろろ……れろっ、れろ、じゅるうっ！」
[p]
[voice storage="data1/ボイス/v_min6946.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゅっぷ、じゅぷ、んちゅっ！　んじゅううぅ……じゅぱ、じゅぽっ、んちゅっ！」
[p]
[voice storage="data1/ボイス/v_min6947.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちゅぱ、ちゅるっ……じゅぶっ！　ぢゅっ、ぢゅるっ、ちゅぱっ、じゅぽぽ……んじゅうっ！」
[p]
[voice storage="data11/ボイス/v_asa4599.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、で、出ちゃっ……！」
[p]
[voice storage="data1/ボイス/v_min6948.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゅぽ！　じゅぽっ！　ぢゅぽんっ！　ぢゅぶ、じゅぶるっ！　じゅぶんっ！」
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[cm]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh2.png"]
[voice storage="data11/ボイス/v_asa4600.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「やっ――はああっ……んっ！」
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[cm]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh.png"]
[image layer=0 page=back storage="data2/画像/ev/min20b.png"]
[voice storage="data11/ボイス/v_asa4601.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「ふああっ……あああああっ……！」
[p]
[voice storage="data1/ボイス/v_min6949.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んぶっ！？　んむっ！　んむ、んむむっ……んぐ、ごくっ……ふはっ……ふぅ……」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[voice storage="data1/ボイス/v_min6950.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふふ……ふはははは……やってしまった……あっさり朝日に声を出させてしまった」
[p]
[cm]
[msgshow]
[image layer=0 page=back storage="data2/画像/bg/bg21c.png"]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_04"]
湊は今世紀稀に見るドヤ顔で果てた僕の顔を眺めていた。それがあまりに悔しくて、僕はとても認めたくない気分になった。うんそう、声なんて出してない。
[p]
[voice storage="data11/ボイス/v_asa4602.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「違うよ。今のあれ、ただ目の前に蚊が飛んできたから驚いただけだし」
[p]
[faceimg file="朝日/ASA_F_5_0_20"]
[voice storage="data1/ボイス/v_min6951.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「え、うそ？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_07"]
[voice storage="data11/ボイス/v_asa4603.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「本当。湊にされたからとかじゃ、全然ないし」
[p]
[faceimg file="朝日/ASA_F_5_0_01"]
僕はそっぽを向いた。これを認めることは、心が犯されたのと同義だと思った。
[p]
[voice storage="data1/ボイス/v_min6952.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ていうか、冬に蚊なんて飛んでるわけないよ？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_05"]
[voice storage="data11/ボイス/v_asa4604.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「飛ぶよ。一年に一回くらい。超高速でバヒューン！って」
[p]
[faceimg file="朝日/ASA_F_5_0_09"]
[voice storage="data1/ボイス/v_min6953.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うわっ、朝日が生意気なこと言ってる……お屋敷じゃこんなこと絶対なかったのに」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_09"]
[voice storage="data11/ボイス/v_asa4605.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「つーん」
[p]
[faceimg file="朝日/ASA_F_5_0_03"]
だけどそれは新たなる戦いの火種を投下しただけだった。
[p]
[voice storage="data1/ボイス/v_min6954.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「わかった……じゃあもう一回やる」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_01"]
[voice storage="data11/ボイス/v_asa4606.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ……」
[p]
[faceimg file="朝日/ASA_F_5_0_16"]
[voice storage="data1/ボイス/v_min6955.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「もう一回やるよ。それで声出さなかったら朝日の勝ちでいいよ」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_05"]
[voice storage="data11/ボイス/v_asa4607.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「も……」
[p]
[faceimg file="朝日/ASA_F_5_0_35"]
もう一回って。いま出したばかりで、敏感になってるのに。
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
[image layer=0 page=back storage="data2/画像/ev/min20c.png"]
[voice storage="data1/ボイス/v_min6956.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゅぷっ！　じゅぽっ！　じゅるっ、んじゅっ！　じゅるっ、じゅるるっ！」
[p]
[msgshow]
[voice storage="data11/ボイス/v_asa4608.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ひっ！　だ、駄目だってば……やっ、湊、待って……んっ！　ふあ、あっ！」
[p]
[voice storage="data1/ボイス/v_min6957.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ふうっ……じゅぶっ！　じゅぽ、じゅるっ！　んじゅっ、ちゅっ、はっ……んじゅるっ！　ちゅばっ！」
[p]
[voice storage="data11/ボイス/v_asa4609.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ご、ごめんっ、やっぱ無理っ……はっ、やっ……！　んくっ……ううっ」
[p]
[voice storage="data1/ボイス/v_min6958.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んふぅー……じゅぷじゅぷじゅぷっ！　んじゅっ、じゅるっ、ちゅぱっ！」
[p]
[voice storage="data11/ボイス/v_asa4610.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、や、ごめんなさい、ごめんなさい……はっ、はあっ、んっ……やっ」
[p]
[voice storage="data1/ボイス/v_min6959.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゅぶっ！　じゅぶ！　ちゅるっ……れろれろ……んちゅっ、ちゅうっ」
[p]
[voice storage="data1/ボイス/v_min6960.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゅぽっ、じゅるっ、んちゅうぅ……ちゅばっ、ちゅぽっ、んちゅうっ」
[p]
[voice storage="data11/ボイス/v_asa4611.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「無理……声、出したから……だから、待って……」
[p]
[cm]
[image layer=0 page=back storage="data2/画像/ev/min20d.png"]
[voice storage="data1/ボイス/v_min6961.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ん……ぷはっ、あれ降参？　朝日、参ったするのはやーい」
[p]
[msgshow]
[voice storage="data11/ボイス/v_asa4612.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「だってこれ、僕が負ける条件ははっきりしてるけど、湊には負ける要素ないよね……無理だよ、勝ち目ない……」体から力が抜け、僕がくてりと体をしならせると、湊の目がキラキラ輝きはじめた。え……うそ、参ったしたのに……？
[p]
[voice storage="data1/ボイス/v_min6962.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日はかわいいなあ……これはちょっと、女でも惚れそうになる。私、自分がノーマルだと思ってたけど、ちょっと怪しいなあ、たはは……」
[p]
[voice storage="data11/ボイス/v_asa4613.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「う、うん……惚れてくれるなら許して？」
[p]
[voice storage="data1/ボイス/v_min6963.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「でもほらさっき嘘を付いたお仕置きをしないと」
[p]
[voice storage="data1/ボイス/v_min6964.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「というわけで指を入れます」
[p]
[voice storage="data11/ボイス/v_asa4614.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「やめて！」だけど湊の動きは速かった。じわじわ殺すタイプではなく、瞬殺の動きで自分の唾液を僕の後ろに付着させる。
[p]
[voice storage="data1/ボイス/v_min6965.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ダイジョブダイジョブ、前は前でちゃんとしたげるから」
[p]
[voice storage="data11/ボイス/v_asa4615.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「えっ、待って、だってされるとキツいからやめてもらったのに……んっ！」ぬぷり。湊の指が僕の体内へ侵入した。
[p]
[voice storage="data1/ボイス/v_min6966.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「うわあ……ゆうちょの中、あったかい……」
[p]
[voice storage="data11/ボイス/v_asa4616.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「ううっ、うっ……湊にこんなことされるとは思わなかった……」
[p]
[voice storage="data1/ボイス/v_min6967.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「や、ごめんね、朝日の顔見てたら目覚めちゃって。でも大丈夫、女の子と付きあうにしても朝日だけだから」
[p]
[voice storage="data11/ボイス/v_asa4617.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「男だよ」
[p]
[voice storage="data1/ボイス/v_min6968.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「そっか、男の子か。じゃあこの中途半端なままじゃ朝日も困るだろうし、最後までしてあげるから」いやもう充分してもらったけど……と言っても「大丈夫大丈夫」としか言われない気がしたから、僕はもう抵抗するのをやめた。
[p]
[image layer=0 page=back storage="data2/画像/ev/min20c.png"]
[voice storage="data1/ボイス/v_min6969.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゅぷっ！　んじゅっ、ちゅぱっ！　ちゅううぅ、んちゅっ……じゅぷ、んじゅるっ！」
[p]
[voice storage="data1/ボイス/v_min6970.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んじゅっ！　ちゅうぅ……ん？　ちゅぱっ、ちゅっ……んふふふー、ちょっとへこたれてたけど元気出た」
[p]
[voice storage="data1/ボイス/v_min6971.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゅるっ、ちゅぱっ、ちゅうっ、んちゅっ……ちゅ、んちゅっ、ちゅば、ちゅばっ！」
[p]
[voice storage="data11/ボイス/v_asa4618.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、はあっ……あ、ふあっ……ま、またっ……」込みあげてくる射精感。もう手にも力が入らず、僕は喘ぎ声をあげることしかできなかった。
[p]
[voice storage="data1/ボイス/v_min6972.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゅぶっ！　じゅぽっ！　じゅるっ！　じゅるるっ……んじゅっ！」
[p]
[voice storage="data11/ボイス/v_asa4619.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「はっ、やっ、無理っ……はっ、はあっ、んっ、くっ……！」
[p]
[voice storage="data1/ボイス/v_min6973.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ちゅぱっ！　じゅばっ！　じゅぽっ、ちゅばっ、じゅるるぅ」
[p]
[voice storage="data1/ボイス/v_min6974.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「じゅぷっ！　じゅぶぶっ！　じゅるるっ！　ぢゅうううっ！」
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh2.png"]
[image layer=0 page=back storage="data2/画像/ev/min20d.png"]
[voice storage="data11/ボイス/v_asa4620.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「出っ、ちゃ……あ、ふあああああっ！」インパクトの瞬間、湊が僕の顔を今世紀稀に見るドヤ顔（二回目）で見ていたのが悔しかった。
[p]
[cm]
[layopt layer=13 page=fore visible=false]
[image layer=0 page=back storage="data2/画像/ev/min20e.png"]
[image layer=13 page=fore storage="data2/画像/effect/フラッシュh.png"]
[voice storage="data11/ボイス/v_asa4621.ogg"]
[font color="#99ccff"]小倉朝日[/font][r]「やっ、んっ！　んんっ、やあっ……！　あ、あああああああっ！」
[p]
[voice storage="data1/ボイス/v_min6975.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「んぐっ……じゅるるっ……んぐっ！　んぐ、ごく……ごくん……ちゅうぅ……」湊は二度目の限界を超えた僕の部分を吸い、最後の一滴まで絞りつくした。
[p]
[voice storage="data1/ボイス/v_min6976.ogg"]
[cm]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「ぷは……朝日、今度は量が少ないよ？」
[p]
[voice storage="data11/ボイス/v_asa4622.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「当たり前だってば……もう無理……」
[p]
[cm]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg_wh.png"]
というよりしばらく無理……明日もし湊が誘ってくれたとしても、ごめんなさいしよう……。
[p]
[cm]
[image layer=0 page=back storage="data2/画像/bg/bg21c.png"]
[qlie tag="savefilter" arg="0"]
[voice storage="data1/ボイス/v_min6977.ogg"]
[font color="#99ccff"]柳ヶ瀬湊[/font][r]「朝日ー、私の彼女になってくれる？」
[p]
[faceimg file="柳ヶ瀬湊/MIN_F_6_0_14"]
[voice storage="data11/ボイス/v_asa4623.ogg"]
[cm]
[font color="#99ccff"]小倉朝日[/font][r]「湊様とはお友達です……」
[p]
[faceimg file="朝日/ASA_F_5_0_06"]
湊から人生三度目の告白もされたけど、今度はお断りさせてもらった。
[p]
[qlie tag="format" arg="clear:def"]
[cm]
[font size="24:24"]
[fx kind="textani" clear="def"]
[faceimg file="none"]
[stopbgm]
[stopse channel="1"]
[stopse channel="2"]
[stopse channel="3"]
[cm]
[image layer=13 page=fore storage="motion/シャッター縦"]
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
[jump storage="scenario/本編/Y12_01A.ks" target="*MAIN"]
