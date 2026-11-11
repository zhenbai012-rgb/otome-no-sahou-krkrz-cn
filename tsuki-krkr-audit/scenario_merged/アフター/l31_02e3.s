@@@AVG2\header.s
@@MAIN
\cal,_RouteFile = "Scenario\RootAfter.s"
\cal,_SelectFile = "Scenario\selectAfter.s"

































^Filedmon

















^checkpoint,0
^savescene,"待って待って","１月上旬"

















\gvar,list,__SSText		
\scp,__SSText	\i		
	\a,""				
\sub,@@!SceneSkipjudge
\if,ResultInt==1\then
^include,allclear
















\sub,@@!SceneSkipMenu,,__SSText,"bg/BG07c",""
\if,ResultBtnInt[0]==1\then
	\scp,sys	\lk,0
	\sub,@@!Avg_Create
	\cal,_RouteFile = "Scenario\RootAfter.s"
	\cal,_SelectFile = "Scenario\selectAfter.s"
	^include,allset
	\cal,AVG_SceneOnSkip=1
	\jmp,@@SecneBack
\end
















\cal,AVG_SceneOnSkip=1
















\end
















\if,AVG_SceneOnSkip==1,\then

















^include,allset
















^message,show:true,fontsize:24
^bg01,file:bg/BG07c
^chara02,file0:柳ヶ瀬湊/,file1:MIN_,file2:S_,file3:2_,file4:0_,file5:04,show:false,x:390,time:300
^chara06,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:06,show:false
^chara07,file0:名波七愛/,file1:NAN_,file2:S_,file3:0_,file4:0_,file5:09,show:false,x:890,pri:40,speed:200
^music01,file:BGM11
^se01,loop:false,vol:100,time:0
^sentence,fade:anime:$fadefast:アニメーション/シャッターオープン縦
















\end
















\cal,AVG_SceneOnSkip=0



































































































【小倉朝日＠大蔵遊星】
「…………」
^chara06,file0:朝日/,file1:ASA_,file2:S_,file3:5_,file4:0_,file5:08,show:false
















　本当？
















　だってあの状況だよ？　主従関係なんて選んだら……ルナのことだから無茶するよね？
















　本当に僕の記憶は合っているんだろうか。そんな自殺行為にも近い選択を採るものだろうか。
















　も、もう一度よく思いだしてみよう。あの日僕が選んだのは――







































































@@SecneBack
^message,show:true
















^select,思い違いだった。恋人関係だった,完全に記憶している。主従関係だった
^selectset1
^selectjmp

















^sentence,fade:cut
^ef02,$reset_ef,file:motion/シャッター縦,show:false,pri:950,rep0:bg/EC01

















^include,シャッターエンド
^sentence,fade:cut,wait:click:2000
^ef02,show:true

















^include,シャッターエンド2

















@@@AVG\footer.s
\sub,@@!FilejumpName,self,SelfFileName
\jmp,ResultStr[0],_RouteFile
