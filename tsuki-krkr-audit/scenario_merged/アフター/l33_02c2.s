@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootAfter.s"
\cal,_SelectFile = "Scenario\selectAfter.s"

































^Filedmon

















^checkpoint,0
^savescene,"そして麗しき日々を","３月下旬"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG58aS","小倉朝日／桜小路ルナ／山吹八千代／大蔵衣遠／桜小路家メイド"
\if,ResultBtnInt[0]==1\then
	\cal,AVG_SceneOnSkip=0
	\sub,@@!FilejumpName,self,SelfFileName
	\cal,ResultStr[0]=ResultStr[0] + "_skip" 
	\jmp,ResultStr[0],_RouteFile
\end
















\cal,AVG_SceneOnSkip=1
















\end
















\if,AVG_SceneOnSkip==1,\then

















^include,allset
















^message,show:true
^bg01,file:bg/BG58aS
^chara01,file0:ルナ/,file1:LUN_,file2:M_,file3:6_,file4:0_,file5:04
^chara06,file0:朝日/,file1:ASA_,file2:S_,file3:8_,file4:1_,file5:06,show:false
^chara07,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:04,show:false
^music01,file:BGM90
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
















\end
















\cal,AVG_SceneOnSkip=0



















@@REPLAY01
\scp,sys	\?sr
\if,ResultStr!=""\then

















^include,allset
















^message,show:true
^bg01,file:bg/BG58aS
^chara01,file0:ルナ/,file1:LUN_,file2:M_,file3:6_,file4:0_,file5:04
^chara06,file0:朝日/,file1:ASA_,file2:S_,file3:8_,file4:1_,file5:06,show:false
^chara07,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:04,show:false
^music01,file:BGM90
















\end



































































































　その意地悪な表情を見ていたら、彼女に喜んでもらえる提案が思いついた。
















　恐らくルナの許可はなくても大丈夫。僕は兄のもとへ行き、この輪から一度外れたいと告げた。
^chara01,show:false
















％v_asa31744
【小倉朝日＠大蔵遊星】
「お兄様。皆様にご紹介いただき、ありがとうございました。これから皆様にご挨拶をして回れればと思います」
^chara06,file0:朝日/,file1:ASA_,file2:S_,file3:8_,file4:1_,file5:06,show:false
^chara07,file0:大蔵衣遠/,file1:AEO_,file2:S_,file3:0_,file4:0_,file5:00,show:true
















％v_asa31745
【小倉朝日＠大蔵遊星】
「ですがその前に、休憩をいただいても良いでしょうか。彼女はあのドレスです。歩くのにも苦労があり、体力をかなり消耗しているのです」
^chara06,file5:07
















　僕の声が聞こえたのか、ルナはきょとんとしたように目を開いていた。
















％v_aeo31237
【大蔵衣遠】
「なるほど、休憩を取ることは何も問題がない。一度屋敷の中へ入るといい」
^chara07,file5:03
















％v_asa31746
【小倉朝日＠大蔵遊星】
「ありがとうございます」
^chara06,file5:08
















　お兄様が話をしてくれている間に、ルナを誘って屋敷へ向かった。彼女はまだきょとんとした顔のままだ。
^chara07,show:false
















％v_lun31601
【桜小路ルナ】
「どうした急に？　ありがたいが、まだ別に疲れたというほどでもない」
^chara01,file0:ルナ/,file1:LUN_,file2:S_,file3:6_,file4:0_,file5:07,show:true
















％v_asa31747
【小倉朝日＠大蔵遊星】
「え？　本気で言ってるの？」
^chara06,file5:00
















％v_lun31602
【桜小路ルナ】
「どういう意味だろう」
^chara01,file5:08
















　普段は敏感で、僕の心をすぐに読むルナが、こんな簡単なことを察せずにいる。
















　家族に認められた嬉しさで動揺しているんだろうか。くすりと息を漏らしながら、僕は恋人に答えを教えてあげた。
















％v_asa31748
【小倉朝日＠大蔵遊星】
「二人きりになりたいから」
^chara06,file5:06
















　ルナは丸くなっていた目をさらに大きく開いて驚いていた。
^chara01,file5:07
















　でもすぐに「恋人の家で大胆なひとだ」と笑いながら僕の腕を叩いた。だけど彼女の言うことはもっともだから、腕を叩かれるままに何も言いかえしたりはしなかった。
^chara01,file5:03
















^sentence,$wipe_08,fade:rule:1000:wipe_01:$01
^message,show:false
^bg01,file:bg/BG_wh
^chara01,show:false
^music01,file:none,time:3000


















^sentence,$wipe_08,fade:rule:1000:wipe_01:$01
^bg01,file:bg/BG_bl
^se01,file:SE707,loop:infinity
















％v_lun31603
【桜小路ルナ】
「あー……屋敷の中へ入るのは懐かしいな。本当に、何年ぶりというレベルだ」
^chara01,file5:02

































％v_asa31749
【小倉朝日】
「そうなのですか？　用事で訪れたりもしなかったのでしょうか」
^chara06,file3:5_,file4:0_,file5:00
















％v_lun31604
【桜小路ルナ】
「年に一度も来てないな。今までは母親のことがあったんだ。まあ仕方ない」
^chara01,file5:01
















％v_lun31605
【桜小路ルナ】
「だが造りは変わっていないから、迷うことはない……ここだ」
^chara01,file5:00
^se01,file:none
















％v_asa31750
【小倉朝日】
「ここが……ルナ様の」
^chara06,file5:03
















％v_lun31606
【桜小路ルナ】
「ああ。私が子どもの頃を過ごした部屋だ」
^chara01,file5:01
















^sentence,$wipe_08,fade:rule:1000:wipe_01:$01
^message,show:false
^bg01,file:bg/BG_wh
^face,show:false
^music01,file:BGM40

















^sentence,$wipe_08,fade:rule:1000:wipe_01:$01
^bg01,file:ev_after/LUN38A
















％v_lun31607
【桜小路ルナ】
「もう何も残っていないな。全て片付けられてしまった」
















％v_asa31751
【小倉朝日】
「はい。ですが、この部屋へ来ることができただけでも、私は幸せです」
















％v_asa31752
【小倉朝日】
「いつかルナ様の心を訪ねた時にたとえた、この部屋を知ることができて満足です」
















％v_lun31608
【桜小路ルナ】
「良い思い出などはない場所だがな。株を当てて、それから成功したことくらいか」
















％v_asa31753
【小倉朝日】
「いいえ。ここで過ごした日々が、今の貴女の心にほんの欠片でも生かされているのだとすれば、私にとってこの部屋で起きた出来事の全てが良い思い出です」
















％v_asa31754
【小倉朝日】
「貴女の過ごしたこの部屋で、貴女と話すことが出来て本当に嬉しい」
















％v_lun31609
【桜小路ルナ】
「いや、意外と恥ずかしいぞこれは。次はマンチェスターで、君がお母様と過ごした場所へ私が行くんだ。その時になれば、今の私の気持ちがわかるだろう」
















％v_asa31755
【小倉朝日】
「はい。楽しみにしています」
















％v_lun31610
【桜小路ルナ】
「だから楽しいわけではないのに……全く、たまに私の言葉ですら耳に届かなくなるな、君は」
















　仕方ありません。実は感激しているのです。
















　貴女の過ごした時間を感じられるというだけで、これほどの悦びが胸を締めつけるとは思いませんでした。
















　その時に私がいることは叶いませんでしたが、今ではこうして側にいられると思うと、出会うことが出来てよかったと心から思えるのです。
















％v_lun31611
【桜小路ルナ】
「しかし君の方から朝日になって話したいと言うとは。もう心から私の従者でいてくれるんだな、君は」
















％v_asa31756
【小倉朝日】
「何を今さら仰っているのですか？　身も心も捧げたではありませんか」
















％v_lun31612
【桜小路ルナ】
「そういうぎりぎりの発言をするな。こんな場所なのにキスをしたくなる。子どもの頃の私が、女性とキスしてる私を見たら腰抜かすぞ」
















　だけどきっとこの後で僕たちは我慢できなくなる。それほどの愛しさを覚えて、腕の中の人を抱きしめた。
















％v_asa31757
【小倉朝日】
「はあ。これでやっと、八千代さんしか知らないルナ様の一部を手に入れることができました」
















％v_lun31613
【桜小路ルナ】
「それが目的か！」
















　そんなに驚くことだろうか。もうとっくにバレてるのかと思っていたから意外だった。
















^message,show:false
^bg01,file:ev_after/LUN38B
















％v_asa31758
【小倉朝日】
「大好きですルナ様。いつかあなたの全てを独り占めさせてください」
















％v_lun31614
【桜小路ルナ】
「君……ちょっと怖いぞ。病んだりはするなよ」
















　今さらです。そんなことを思ったら、やっぱり我慢できなくなってキスしてしまった。



















































^include,last1
















^include,last2
















^checkpoint,1

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
