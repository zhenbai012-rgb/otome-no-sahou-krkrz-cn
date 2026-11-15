; engine include skipped: AVG/header.s

*MAIN
[savepoint arg="0"]
[eval exp='global.QScenes.checkpoint("本編/l12_04d7", 0)']
[eval exp='Q.copy(Q, "sys", "\\n2,0,"主从契约结束的证明"")']
[eval exp='Q.copy(Q, "sys", "\\n2,1,"12月下旬"")']
[eval exp='Q.declare(Q, "g", "list", "__SSText")']
[eval exp='Q.copy(Q, "__SSText", "\\i")']
[eval exp='Q.push(Q, "")']
[eval exp='global.QScenes.judge("本編/l12_04d7")']
[if exp="Q.ResultInt==1"]
[qscene file="本編/l12_04d7"]
[if exp="Q.ResultBtnInt[0]==1"]
[eval exp="0"]
[jump storage="scenario/本編/l12_05a.ks" target="*MAIN"]
[endif]
[eval exp="1"]
[endif]
[if exp="Q.AVG_SceneOnSkip==1"]
[qop name="env" arg="$base_bg,pri:900"]
[stopbgm]
[stopse buf="1"]
[stopse buf="2"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"], "render" => false], %["kind" => "image", "id" => 3, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "700"], "render" => false], %["kind" => "image", "id" => 4, "props" => %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "pri" => "800"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "560", "show" => "true"]], %["kind" => "actor", "id" => 2, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "550", "show" => "true"]], %["kind" => "actor", "id" => 3, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "540", "show" => "true"]], %["kind" => "actor", "id" => 4, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "530", "show" => "true"]], %["kind" => "actor", "id" => 5, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "520", "show" => "true"]], %["kind" => "actor", "id" => 6, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "510", "show" => "true"]], %["kind" => "actor", "id" => 7, "props" => %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "500", "show" => "true"]]], [%["autowait" => "true"]])']
[eval exp='global.QImages.update(1, %["show" => "true", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass"])']
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=false]
[layopt layer=13 page=fore visible=false]
[eval exp='global.QActors.update(1, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "560", "show" => "true"], "avg")']
[eval exp='global.QActors.update(2, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "550", "show" => "true"], "avg")']
[eval exp='global.QActors.update(3, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "540", "show" => "true"], "avg")']
[eval exp='global.QActors.update(4, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "530", "show" => "true"], "avg")']
[eval exp='global.QActors.update(5, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "520", "show" => "true"], "avg")']
[eval exp='global.QActors.update(6, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "510", "show" => "true"], "avg")']
[eval exp='global.QActors.update(7, %["base" => "motion/motion01", "x" => "640", "y" => "740", "pri" => "500", "show" => "true"], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QFx.deferEffect("file:effect/effect01,motion:縦衝撃,show:true,x:0,y:0,z:0,ax:0,ay:0,az:0,scalex:100,scaley:100,scalez:100,rotx:0,roty:0,rotz:0,pri:-10,addpri:0,align:left:top,time:0,move:linear,movepow:100,alpha:$FF,mulcolor:$FFFFFF,addcolor:$000000,blend:pass,texfilter:pass,speed:100,imgfilter:none,voltype:se,vol:100,dchannel:0")']
[playbgm storage="data1/音楽/bgm42.ogg" vol="100" loop="true" time="800" pan="50" voltype="bgm"]
[stopse buf="2"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png", "motion" => "0", "show" => "true", "x" => "640", "y" => "360", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "0", "addpri" => "0", "align" => "center:center", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "voltype" => "se", "vol" => "100", "dchannel" => "0"], "render" => true], %["kind" => "image", "id" => 2, "props" => %["file" => "none", "motion" => "0", "show" => "true", "x" => "640", "y" => "360", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "0", "addpri" => "0", "align" => "center:center", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "voltype" => "se", "vol" => "100", "dchannel" => "0"], "render" => false], %["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN19D", "motion" => "0", "show" => "true", "x" => "640", "y" => "360", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "700", "addpri" => "0", "align" => "center:center", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "voltype" => "se", "vol" => "100", "dchannel" => "0"], "render" => false], %["kind" => "image", "id" => 4, "props" => %["file" => "effect/フラッシュH", "motion" => "0", "show" => "false", "x" => "640", "y" => "360", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "800", "addpri" => "0", "align" => "center:center", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "voltype" => "se", "vol" => "100", "dchannel" => "0"], "render" => false], %["kind" => "actor", "id" => 1, "props" => %["base" => "motion/motion01", "motion" => "def", "file0" => "ルナ/", "file1" => "LUN_", "file2" => "L_", "file3" => "0_", "file4" => "0_", "file5" => "18", "file6" => "none", "show" => "false", "hide" => "false", "id" => "none", "x" => "640", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "560", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_18.png"]], %["kind" => "actor", "id" => 2, "props" => %["base" => "motion/motion01", "motion" => "def", "file0" => "none", "show" => "true", "hide" => "false", "id" => "none", "x" => "640", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "550", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => ""]], %["kind" => "actor", "id" => 3, "props" => %["base" => "motion/motion01", "motion" => "def", "file0" => "none", "show" => "true", "hide" => "false", "id" => "none", "x" => "640", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "540", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => ""]], %["kind" => "actor", "id" => 4, "props" => %["base" => "motion/motion01", "motion" => "def", "file0" => "none", "show" => "true", "hide" => "false", "id" => "none", "x" => "640", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "530", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => ""]], %["kind" => "actor", "id" => 5, "props" => %["base" => "motion/motion01", "motion" => "def", "file0" => "none", "show" => "true", "hide" => "false", "id" => "none", "x" => "640", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "520", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => ""]], %["kind" => "actor", "id" => 6, "props" => %["base" => "motion/motion01", "motion" => "def", "file0" => "none", "show" => "true", "hide" => "false", "id" => "none", "x" => "640", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "510", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => ""]], %["kind" => "actor", "id" => 7, "props" => %["base" => "motion/motion01", "motion" => "def", "file0" => "朝日/", "file1" => "ASA_", "file2" => "S_", "file3" => "0_", "file4" => "0_", "file5" => "21", "file6" => "none", "show" => "false", "hide" => "true", "id" => "none", "x" => "1100", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => ""]]], [%["fade" => "anime:300:アニメーション/シャッターオープン縦"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png", "motion" => "0", "show" => "true", "x" => "640", "y" => "360", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "0", "addpri" => "0", "align" => "center:center", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "voltype" => "se", "vol" => "100", "dchannel" => "0"])']
[layopt layer=11 page=fore visible=false]
[layopt layer=12 page=fore visible=true]
[layopt layer=12 page=fore left=640 top=360]
[image layer=12 page=fore storage="data2/画像/ev/lun19d.png" opacity=$FF]
[layopt layer=13 page=fore visible=false]
[eval exp='global.QActors.update(1, %["base" => "motion/motion01", "motion" => "def", "file0" => "ルナ/", "file1" => "LUN_", "file2" => "L_", "file3" => "0_", "file4" => "0_", "file5" => "18", "file6" => "none", "show" => "false", "hide" => "false", "id" => "none", "x" => "640", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "560", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => "dpng_fixed/data3/立ち絵/ルナ/lun_l_0_0_18.png"], "avg")']
[eval exp='global.QActors.update(2, %["base" => "motion/motion01", "motion" => "def", "file0" => "none", "show" => "true", "hide" => "false", "id" => "none", "x" => "640", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "550", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => ""], "avg")']
[eval exp='global.QActors.update(3, %["base" => "motion/motion01", "motion" => "def", "file0" => "none", "show" => "true", "hide" => "false", "id" => "none", "x" => "640", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "540", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => ""], "avg")']
[eval exp='global.QActors.update(4, %["base" => "motion/motion01", "motion" => "def", "file0" => "none", "show" => "true", "hide" => "false", "id" => "none", "x" => "640", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "530", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => ""], "avg")']
[eval exp='global.QActors.update(5, %["base" => "motion/motion01", "motion" => "def", "file0" => "none", "show" => "true", "hide" => "false", "id" => "none", "x" => "640", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "520", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => ""], "avg")']
[eval exp='global.QActors.update(6, %["base" => "motion/motion01", "motion" => "def", "file0" => "none", "show" => "true", "hide" => "false", "id" => "none", "x" => "640", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "510", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => ""], "avg")']
[eval exp='global.QActors.update(7, %["base" => "motion/motion01", "motion" => "def", "file0" => "朝日/", "file1" => "ASA_", "file2" => "S_", "file3" => "0_", "file4" => "0_", "file5" => "21", "file6" => "none", "show" => "false", "hide" => "true", "id" => "none", "x" => "1100", "y" => "740", "z" => "0", "ax" => "0", "ay" => "0", "az" => "0", "scalex" => "100", "scaley" => "100", "scalez" => "100", "rotx" => "0", "roty" => "0", "rotz" => "0", "pri" => "500", "addpri" => "0", "align" => "center:bottom", "time" => "0", "move" => "linear", "movepow" => "100", "alpha" => "$FF", "mulcolor" => "$FFFFFF", "addcolor" => "$000000", "blend" => "pass", "texfilter" => "pass", "speed" => "100", "imgfilter" => "none", "extfile" => "none", "extmotion" => "def", "extax" => "0", "extay" => "0", "extaz" => "0", "storage" => ""], "avg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[endif]
[eval exp="0"]
[qlie tag="savefilter" arg="1"]
[facehide]
[eval exp='global.QReader.unit("本編/l12_04d7", 0)']
[cm]
　自己再辛苦也就这一次而已，而露娜大人为了这件事已经两眼放光，我把她的期待作为优先事项……！
*__tsuki_read_0
[eval exp="global.QReader.arm()"]
[p page="自己再辛苦也就这一次而已，而"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3482.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 1)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露……露娜大人！」
*__tsuki_read_1
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露……露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 2)']
[cm]
　我下定决心，开始说话。
*__tsuki_read_2
[eval exp="global.QReader.arm()"]
[p page="我下定决心，开始说话。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6351.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 3)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「怎么了？我打算继续这样让你舒服」
*__tsuki_read_3
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「怎么了？我打"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3483.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 4)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那样虽然也很不错，但是难得露娜大人如此期待……那个」
*__tsuki_read_4
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那、那样虽然也"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6352.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 5)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？」
*__tsuki_read_5
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3484.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 6)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「这样下去，体力就会耗尽……初体验就无法进行了」
*__tsuki_read_6
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「这样下去，体力"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN19C"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19c.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d7", 7)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「…………」
*__tsuki_read_7
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 8)']
[cm]
　露娜大人突然停止手上动作，另一只手的手指也从我的后面拔出。
*__tsuki_read_8
[eval exp="global.QReader.arm()"]
[p page="露娜大人突然停止手上动作，另"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN19D"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun19d.png"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6353.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d7", 9)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你、该不会真的讨厌这样吧」
*__tsuki_read_9
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你、该不会真"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3485.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 10)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「什么？」
*__tsuki_read_10
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「什么？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6354.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 11)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不会真的讨厌吧。如果你什么都不说，也能顺利进行下去」
*__tsuki_read_11
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不会真的讨厌"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3486.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 12)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是……说实话，我很害怕，也讨厌疼痛。如果是其他人，我肯定忍受不住」
*__tsuki_read_12
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是……说实话，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3487.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 13)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「但是对于露娜大人……因为我从心里爱慕着露娜大人，如果您想独占我，就算把一切都奉献出来也没关系」
*__tsuki_read_13
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「但是对于露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3488.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 14)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「虽然很害羞，但是女性的初体验一定也是这种心情吧，当然我想露娜大人上次也是如此」
*__tsuki_read_14
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「虽然很害羞，但"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3489.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 15)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「既然如此，请让我尽自己所能吧……」
*__tsuki_read_15
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「既然如此，请让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 16)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「…………」
*__tsuki_read_16
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 17)']
[cm]
　露娜大人无言地抱住我的下半身，向我传来温热的气息。
*__tsuki_read_17
[eval exp="global.QReader.arm()"]
[p page="露娜大人无言地抱住我的下半身"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6355.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 18)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你真的很喜欢我啊……」
*__tsuki_read_18
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你真的很喜欢"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3490.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 19)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是的，平时会让人想要逃跑的事情我也可以忍耐」
*__tsuki_read_19
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是的，平时会让"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6356.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 20)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「谢谢，我很高兴。为了不浪费你的真情告白，现在就夺走你的全部」
*__tsuki_read_20
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「谢谢，我很高"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["show" => "false"], "render" => false]], [%["fade" => "rule:500:wipe_09:$00"]])']
[layopt layer=12 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d7", 21)']
[cm]
　露娜大人拿出一个纸袋，指示我仰面躺下。
*__tsuki_read_21
[eval exp="global.QReader.arm()"]
[p page="露娜大人拿出一个纸袋，指示我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 22)']
[cm]
　我一边望着天花板一边想，她会从哪里下手呢。
*__tsuki_read_22
[eval exp="global.QReader.arm()"]
[p page="我一边望着天花板一边想，她会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN20A", "show" => "true"], "render" => false]], [%["fade" => "anime:1500:アニメーション/シャッター夜_縦:$00"]])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun20a.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6357.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 23)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么开始吧」
*__tsuki_read_23
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么开始吧」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 24)']
[cm]
　露娜大人就像开始手术一样的语气。
*__tsuki_read_24
[eval exp="global.QReader.arm()"]
[p page="露娜大人就像开始手术一样的语"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 25)']
[cm]
　被她命令摆出这种姿势，我现在很想去死。在喜欢的人面前，没有比这更屈辱的姿势了。
*__tsuki_read_25
[eval exp="global.QReader.arm()"]
[p page="被她命令摆出这种姿势，我现在"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 26)']
[cm]
　但是告诉自己「变成露娜大人的东西」之后 ，心情不可思议地平静下来。
*__tsuki_read_26
[eval exp="global.QReader.arm()"]
[p page="但是告诉自己「变成露娜大人的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 27)']
[cm]
　她的手上拿着一个不得了的东西，那个将要进入我的身体吧。
*__tsuki_read_27
[eval exp="global.QReader.arm()"]
[p page="她的手上拿着一个不得了的东西"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3491.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 28)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我只有一个疑问，那个是从哪儿弄到的？」
*__tsuki_read_28
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我只有一个疑问"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6358.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 29)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「要说哪里……就是专卖店。我去买的，戴着假发、帽子和墨镜」
*__tsuki_read_29
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「要说哪里……"]
[eval exp="global.QReader.after()"]
[font size="36:36"]
[eval exp='global.QFx.deferEffect("motion:振動,value1:50,value2:50")']
[playse storage="data5/効果音/se810.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3492.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 30)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人亲自！？」
*__tsuki_read_30
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人亲自！"]
[eval exp="global.QReader.after()"]
[font size="24:24"]
[playse storage="data5/効果音/se221.ogg" buf="2"]
[eval exp='global.QReader.unit("本編/l12_04d7", 31)']
[cm]
　我明明处于这种姿势，仍然不停地摇头。这是为了让露娜大人看到「那是不行的」的意思。
*__tsuki_read_31
[eval exp="global.QReader.arm()"]
[p page="我明明处于这种姿势，仍然不停"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3493.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 32)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不行……樱小路露娜大人竟然去那种店……」
*__tsuki_read_32
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不行……樱小路"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6359.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 33)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你总是说这种话呢。嘛，把我神圣化也可以，心情不错。但是对于你的初体验，这个是必不可少的」
*__tsuki_read_33
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你总是说这种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6360.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 34)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「邮购会被八千代发现吧。另外为了不让你受苦，也需要一定的知识」
*__tsuki_read_34
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「邮购会被八千"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[stopse buf="2"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3494.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 35)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那您可以吩咐我啊，我自己去买来」
*__tsuki_read_35
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那您可以吩咐我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6361.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 36)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不……那就太可怜了吧。比起让囚犯自掘坟墓，更像是命令死囚制作让自己最痛苦的处刑道具一样」
*__tsuki_read_36
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不……那就太"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6362.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 37)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「唯一抱歉的是，这是把你当成女性的时候买的」
*__tsuki_read_37
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「唯一抱歉的是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6363.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 38)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以有点大，前用和后用的好像是明确分开卖的。后用的本来打算有机会再买，所以还没有买到。可能稍微有点紧，希望你原谅」
*__tsuki_read_38
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「所以有点大，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3495.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 39)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的……为了露娜大人」
*__tsuki_read_39
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好的……为了露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6364.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 40)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「另外有个无理的要求，可能的话希望你在开始阶段发出可爱的声音。太痛苦的话，果然还是无法继续下去」
*__tsuki_read_40
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「另外有个无理"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 41)']
[cm]
　露娜大人向我后面的小穴滴入粘稠的液体，那是润滑剂。
*__tsuki_read_41
[eval exp="global.QReader.arm()"]
[p page="露娜大人向我后面的小穴滴入粘"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3496.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 42)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊……」
*__tsuki_read_42
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6365.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 43)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「果然很害怕吗？」
*__tsuki_read_43
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「果然很害怕吗"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3497.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 44)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「恐惧是必然伴随的，我已经做好觉悟了。另外……如果露娜大人能够温柔一些，无论什么我都可以忍耐」
*__tsuki_read_44
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「恐惧是必然伴随"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6366.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 45)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我爱你。不管未来如何，现在我的心情是千真万确的」
*__tsuki_read_45
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我爱你。不管"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 46)']
[cm]
　露娜大人的手指插入我的体内，温柔地左右活动，将入口扩大。
*__tsuki_read_46
[eval exp="global.QReader.arm()"]
[p page="露娜大人的手指插入我的体内，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3498.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 47)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那个，露娜大人。展会的前一天，您到我的房间来迎接我。对我来说，那个光景是作为恋人的最好回忆」
*__tsuki_read_47
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那个，露娜大人"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6367.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 48)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那是我和你的初吻，为了忍住眼泪就已经倾尽全力了」
*__tsuki_read_48
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那是我和你的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 49)']
[cm]
　露娜大人亲了一下手中的东西，用舌头充分地舔拭，沾满自己的唾液。大概是为了表示「这是自己身体的一部分」的意思吧。
*__tsuki_read_49
[eval exp="global.QReader.arm()"]
[p page="露娜大人亲了一下手中的东西，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3499.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 50)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「在展会上获胜的时候当然也很感动，但是那不同于我们两个之间的秘密回忆，那个」
*__tsuki_read_50
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「在展会上获胜的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6368.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 51)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日」
*__tsuki_read_51
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 52)']
[cm]
　露娜大人把那个东西紧贴着我的入口。
*__tsuki_read_52
[eval exp="global.QReader.arm()"]
[p page="露娜大人把那个东西紧贴着我的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6369.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 53)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「再说一遍，我爱你」
*__tsuki_read_53
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「再说一遍，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 54)']
[cm]
　我的恋人和主人非常温柔地笑了。那是温柔地、异常淫靡的微笑。
*__tsuki_read_54
[eval exp="global.QReader.arm()"]
[p page="我的恋人和主人非常温柔地笑了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3500.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 55)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「我、我也对露娜大人――」
*__tsuki_read_55
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「我、我也对露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅")']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN20B"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun20b.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3501.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 56)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊————！」
*__tsuki_read_56
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊————！」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 57)']
[cm]
　故意没有发出伴随着痛苦的哀嚎，因为露娜大人说过「可爱的声音比较好」。
*__tsuki_read_57
[eval exp="global.QReader.arm()"]
[p page="故意没有发出伴随着痛苦的哀嚎"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3502.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 58)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……哈……啊……露娜大人……」
*__tsuki_read_58
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈……哈……啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6370.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 59)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「比想象的更容易进入。恭喜你，前端已经进去了」
*__tsuki_read_59
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「比想象的更容"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 60)']
[cm]
　露娜大人用手掌托住那个东西的底部，用力往里推。或许是因为事前准备比较好，刚才觉得那么大的东西，比我想象的更轻松地进去了。
*__tsuki_read_60
[eval exp="global.QReader.arm()"]
[p page="露娜大人用手掌托住那个东西的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6371.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 61)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日好可爱。那么，再稍微忍耐一下」
*__tsuki_read_61
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日好可爱。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 62)']
[cm]
　露娜大人继续往里推送。虽然有点痛，但也并非无法忍受。
*__tsuki_read_62
[eval exp="global.QReader.arm()"]
[p page="露娜大人继续往里推送。虽然有"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 63)']
[cm]
　或者说和初体验时出血的露娜大人相比……这个已经很好受了吧。
*__tsuki_read_63
[eval exp="global.QReader.arm()"]
[p page="或者说和初体验时出血的露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6372.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 64)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「很好，初体验完成」
*__tsuki_read_64
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「很好，初体验"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 65)']
[cm]
　听到露娜大人的声音之后，我总算抬起脸观看，那么大的东西竟然完全放进去了。
*__tsuki_read_65
[eval exp="global.QReader.arm()"]
[p page="听到露娜大人的声音之后，我总"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3503.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 66)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「完、完成了呢……很高兴。这样一来，全部都被夺走了，名副其实地成为露娜大人的所有物了呢」
*__tsuki_read_66
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「完、完成了呢…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6373.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 67)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这样好吗，自己承认那种事情」
*__tsuki_read_67
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这样好吗，自"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3504.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 68)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是的，没有什么后悔的，纯粹爱意满满」
*__tsuki_read_68
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是的，没有什么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6374.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 69)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「可爱的家伙……没事吧？疼吗？」
*__tsuki_read_69
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「可爱的家伙…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3505.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 70)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没事，虽然有压迫感，并不是很疼，和露娜大人连为一体让我很开心」
*__tsuki_read_70
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「没事，虽然有压"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 71)']
[cm]
　这句话让她感到高兴吗，露娜大人轻抚我的身体。
*__tsuki_read_71
[eval exp="global.QReader.arm()"]
[p page="这句话让她感到高兴吗，露娜大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6375a.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 72)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「啊……怎么回事，这种类似征服感和支配感的压倒性的独占欲……一想到这样朝日的身体和心就完全变成自己的东西，太恍惚了，好像要羽化升天一样」
*__tsuki_read_72
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「啊……怎么回"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6376.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 73)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「咳，现在这种时候，衣服的灵感不断涌出又消失真是可恶……！这是我的人生中最大级的想象力解放。但是不可能在这里结束，还不能去工作室……！」
*__tsuki_read_73
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「咳，现在这种"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 74)']
[cm]
　露娜大人在插入我的状态下，又握住了我的重要的东西。
*__tsuki_read_74
[eval exp="global.QReader.arm()"]
[p page="露娜大人在插入我的状态下，又"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 75)']
[cm]
　虽然已经完全萎了，但是被露娜大人握住以后又取回了几分硬度。
*__tsuki_read_75
[eval exp="global.QReader.arm()"]
[p page="虽然已经完全萎了，但是被露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3506.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 76)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人，露娜大人的设计就连哥哥也称之为宝，如果有灵感浮现出来的话，就这样放着我去画设计图也可以……」
*__tsuki_read_76
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人，露娜"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6377.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 77)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「对于现在的我来说，你比流传后世的设计更重要」
*__tsuki_read_77
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「对于现在的我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 78)']
[cm]
　露娜大人又开始摩擦我的身体。
*__tsuki_read_78
[eval exp="global.QReader.arm()"]
[p page="露娜大人又开始摩擦我的身体。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3507.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 79)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，嗯……怎么能这样，露娜大人竟然说、比服装更重要的东西……什么的……嗯！」
*__tsuki_read_79
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，嗯……怎么"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6378.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 80)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「现在而已。爱战胜了设计。话说回来，你好可爱啊」
*__tsuki_read_80
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「现在而已。爱"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3508.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 81)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，啊，呜呜……嗯，哈，啊，啊……」
*__tsuki_read_81
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，啊，呜呜…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 82)']
[cm]
　此前的调教已经准备充分，再加上露娜大人手的运动比预想的更加刺激，我的身体很快又昂扬起来。
*__tsuki_read_82
[eval exp="global.QReader.arm()"]
[p page="此前的调教已经准备充分，再加"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6379.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 83)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「你是为了我而有意识地发出声音的吧？看来你已经熟知怎样取悦我了呢」
*__tsuki_read_83
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「你是为了我而"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 84)']
[cm]
　发声的方式模仿了露娜大人初体验时候的叫声，这个是不能说的……如果不是有意而为，我根本不可能发出那种声音。
*__tsuki_read_84
[eval exp="global.QReader.arm()"]
[p page="发声的方式模仿了露娜大人初体"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3509.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 85)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是、是的……今后我也想一直待在您的身边……！」
*__tsuki_read_85
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是、是的……今"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3510.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 86)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……我想作为露、露娜大人的搭档，作为一个版型师前进……嗯嗯！我不想被您抛弃……哈……！」
*__tsuki_read_86
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈……我想作为"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6380.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 87)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我不会抛弃你的，无论发生什么」
*__tsuki_read_87
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我不会抛弃你"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3511.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 88)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「因为露娜大人是天才……啊……可能会找到比我更优秀的版型师……但是，我会磨练自己的技术，也会用身体为您尽忠……」
*__tsuki_read_88
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「因为露娜大人是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3512.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 89)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「恳请、永远爱我……啊！啊——！」
*__tsuki_read_89
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「恳请、永远爱我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 90)']
[cm]
　露娜大人的手终于进入高速运动状态，我也已经不能再忍耐了。
*__tsuki_read_90
[eval exp="global.QReader.arm()"]
[p page="露娜大人的手终于进入高速运动"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3513.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 91)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露、露娜大人……哈，啊，呼……」
*__tsuki_read_91
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露、露娜大人…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6381.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 92)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯？怎么了？」
*__tsuki_read_92
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯？怎么了？"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3514.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 93)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「那、那个，保持这个姿势也没关系……但是，那个，这个角度……嗯！」
*__tsuki_read_93
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「那、那个，保持"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6382.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 94)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「嗯，会射到脸上呢」
*__tsuki_read_94
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「嗯，会射到脸"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se134.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3515.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 95)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
*__tsuki_read_95
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 96)']
[cm]
　明白了她从一开始就是这种打算，我只好把身体交给露娜大人的手。
*__tsuki_read_96
[eval exp="global.QReader.arm()"]
[p page="明白了她从一开始就是这种打算"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3516.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 97)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，啊，啊……呜，呜，哈，哈……」
*__tsuki_read_97
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，啊，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 98)']
[cm]
　呜……明明是这种状态却感觉很爽。我终于感觉到自己的心和身体都被开发，变成了露娜大人的所有物。
*__tsuki_read_98
[eval exp="global.QReader.arm()"]
[p page="呜……明明是这种状态却感觉很"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3517.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 99)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，啊，啊……！呜……呀，啊，啊——！」
*__tsuki_read_99
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，啊，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 100)']
[cm]
　不如干脆……希望以后也任由露娜大人随心所欲地处置，我甚至这样想……
*__tsuki_read_100
[eval exp="global.QReader.arm()"]
[p page="不如干脆……希望以后也任由露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3518.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 101)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊，啊……露娜大人，啊，啊……把持不住了……！」
*__tsuki_read_101
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊，啊……露娜"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6383.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 102)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「足够了，这样都能忍住，我已经完全接受了你的爱」
*__tsuki_read_102
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「足够了，这样"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 103)']
[cm]
　露娜大人把我的身体吻了一下。另外不知道为什么，她又把插进去的东西往外拔。
*__tsuki_read_103
[eval exp="global.QReader.arm()"]
[p page="露娜大人把我的身体吻了一下。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3519.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 104)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈，哈，啊……呜，啊，哈……已经……！」
*__tsuki_read_104
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈，哈，啊……"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6384.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 105)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「朝日，这是今天最后的命令」
*__tsuki_read_105
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「朝日，这是今"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3520.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 106)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好、好的……」
*__tsuki_read_106
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好、好的……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 107)']
[cm]
　停止的瞬间，露娜大人一边握住我的前端，一边用力把一度拔出的东西插进最大深度。
*__tsuki_read_107
[eval exp="global.QReader.arm()"]
[p page="停止的瞬间，露娜大人一边握住"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6385.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 108)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「去吧」
*__tsuki_read_108
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「去吧」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QFx.deferEffect("motion:フラッシュ点滅2")']
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN20C"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun20c.png"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3521.ogg")']
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.unit("本編/l12_04d7", 109)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「啊——！啊，啊！啊————！」
*__tsuki_read_109
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「啊——！啊，啊"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 110)']
[cm]
　尽管今天已经射过一次，我再次喷发了，污秽物几乎到达自己的脸上。
*__tsuki_read_110
[eval exp="global.QReader.arm()"]
[p page="尽管今天已经射过一次，我再次"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 111)']
[cm]
　姑且把脸背了过去，至少躲开了正面冲击，仅仅是侧面被射到而已，但是自己被自己弄脏的事实并没有变。
*__tsuki_read_111
[eval exp="global.QReader.arm()"]
[p page="姑且把脸背了过去，至少躲开了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 3, "props" => %["file" => "ev/LUN20D"], "render" => false]], [])']
[layopt layer=12 page=fore visible=true]
[image layer=12 page=fore storage="data2/画像/ev/lun20d.png"]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3522.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 112)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈……哈，哈……露娜大人……」
*__tsuki_read_112
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈……哈，哈…"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 113)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「…………」
*__tsuki_read_113
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3523.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 114)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「露娜大人，虽然有点痛苦，但因为是露娜大人做的，所以我感觉很爽……露娜大人？」
*__tsuki_read_114
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「露娜大人，虽然"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6386.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 115)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不……」
*__tsuki_read_115
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不……」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3524.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 116)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「没事吧？怎么了？」
*__tsuki_read_116
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「没事吧？怎么了"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6387.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 117)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「我掌握到了大宇宙的真理」
*__tsuki_read_117
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「我掌握到了大"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3525.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 118)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「哈？」
*__tsuki_read_118
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「哈？」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6388.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 119)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「最后一瞬间朝日的表情太可爱了，我的脑子里窥见了众神也必须眷顾的衣服构想」
*__tsuki_read_119
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「最后一瞬间朝"]
[eval exp="global.QReader.after()"]
[playse storage="data5/効果音/se811.ogg" buf="1"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3526.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 120)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
*__tsuki_read_120
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 121)']
[cm]
　我的主人已经坏掉了。
*__tsuki_read_121
[eval exp="global.QReader.arm()"]
[p page="我的主人已经坏掉了。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6389.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 122)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「然而那就像闪光一样，真的只有一刹那的闪耀就消失了。要看见相同的东西就必须再次夺走朝日的初体验，但是那已经不可能了」
*__tsuki_read_122
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「然而那就像闪"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6390.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 123)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「这种事情还是第一次。我真是非常喜欢朝日呢。没能把那个影像留在脑子里，我很不甘心」
*__tsuki_read_123
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「这种事情还是"]
[eval exp="global.QReader.after()"]
[stopse buf="1"]
[eval exp='global.QReader.unit("本編/l12_04d7", 124)']
[cm]
　一般认为，坏掉的应该是遭受如此待遇的我才对。
*__tsuki_read_124
[eval exp="global.QReader.arm()"]
[p page="一般认为，坏掉的应该是遭受如"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6391.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 125)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「算了……迟早还会看见别的影像的」
*__tsuki_read_125
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「算了……迟早"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6392a.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 126)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「所以，当你露出最好的表情时，异想天开的创意就会降临于我。以后就拜托你了」
*__tsuki_read_126
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「所以，当你露"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3527.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 127)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「不，那个……可以的话，就今天这一次」
*__tsuki_read_127
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「不，那个……可"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6393.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 128)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「不，今后还会再做的，你知道我有多喜欢你吗」
*__tsuki_read_128
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「不，今后还会"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3528.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 129)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「…………」
*__tsuki_read_129
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「…………」"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 130)']
[cm]
　这个人真的很过分。
*__tsuki_read_130
[eval exp="global.QReader.arm()"]
[p page="这个人真的很过分。"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 131)']
[cm]
　以后只要被说了「喜欢」之后我就再也无法反抗了，不假思索地点头了。
*__tsuki_read_131
[eval exp="global.QReader.arm()"]
[p page="以后只要被说了「喜欢」之后我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6394.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 132)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「呵……莫非、我可能有点虐待倾向呢」
*__tsuki_read_132
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「呵……莫非、"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 133)']
[cm]
　到了这个时候您还在说什么呢，露娜大人……
*__tsuki_read_133
[eval exp="global.QReader.arm()"]
[p page="到了这个时候您还在说什么呢，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 134)']
[cm]
　您是货真价实的虐待狂……不是有虐待「倾向」，而是把萨德侯爵丢弃在佐渡岛然后让其一个人回到新潟这种级别的虐待狂……请有点自觉……
*__tsuki_read_134
[eval exp="global.QReader.arm()"]
[p page="您是货真价实的虐待狂……不是"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6395.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 135)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「那么接下来，保持这个样子也很可怜……我想和你一起去淋浴呢」
*__tsuki_read_135
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「那么接下来，"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3529.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 136)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「好的……我也想」
*__tsuki_read_136
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「好的……我也想"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data1/ボイス/v_lun6396.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 137)']
[cm]
[font size=20 color=0xffffff]【樱小路露娜】[resetfont][r]「但是毕竟也累了，姑且先睡一觉吧？有人来了也很麻烦，所以深夜再去浴室吧。暂时只能擦一擦脸，先忍耐一下……来，转向这边」
*__tsuki_read_137
[eval exp="global.QReader.arm()"]
[p page="【樱小路露娜】「但是毕竟也累"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.playVoice("data11/ボイス/v_asa3530.ogg")']
[eval exp='global.QReader.unit("本編/l12_04d7", 138)']
[cm]
[font size=20 color=0xffffff]【小仓朝日】[resetfont][r]「是，能得到您的亲手擦拭就已经足够了。非常感谢，温柔的露娜大人」
*__tsuki_read_138
[eval exp="global.QReader.arm()"]
[p page="【小仓朝日】「是，能得到您的"]
[eval exp="global.QReader.after()"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 1, "props" => %["file" => "data2/画像/bg/bg07c.png"], "render" => true], %["kind" => "image", "id" => 3, "props" => %["file" => "none"], "render" => false]], [%["fade" => "rule:500:wipe_09:$00"]])']
[eval exp='global.QImages.update(1, %["file" => "data2/画像/bg/bg07c.png"])']
[layopt layer=12 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="savefilter" arg="0"]
[eval exp='global.QReader.unit("本編/l12_04d7", 139)']
[cm]
　露娜大人抬起我的脸，轻轻地吻了一下，明明脸还脏着。
*__tsuki_read_139
[eval exp="global.QReader.arm()"]
[p page="露娜大人抬起我的脸，轻轻地吻"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 140)']
[cm]
她说「我不觉得你的脸脏」，我很幸福。
*__tsuki_read_140
[eval exp="global.QReader.arm()"]
[p page="她说「我不觉得你的脸脏」，我"]
[eval exp="global.QReader.after()"]
[eval exp='global.QReader.unit("本編/l12_04d7", 141)']
[cm]
　但是，之后会马上变回游星吗，我非常不安……太羞耻了，没脸见人……
*__tsuki_read_141
[eval exp="global.QReader.arm()"]
[p page="但是，之后会马上变回游星吗，"]
[eval exp="global.QReader.after()"]
[stopbgm]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "false", "x" => "640", "y" => "360", "scalex" => "100", "scaley" => "100", "align" => "center:center", "time" => "0", "texfilter" => "pass", "file" => "motion/僔儍僢僞ー廲", "pri" => "900", "rep0" => "bg/EC02"], "render" => false]], [%["fade" => "cut"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪"]
[eval exp='global.QFx.prepareUnit("avg", [%["kind" => "image", "id" => 4, "props" => %["show" => "true"], "render" => false]], [%["fade" => "cut", "wait" => "click:2000"]])']
[layopt layer=13 page=fore visible=false]
[eval exp="global.QFx.endUnit()"]
[if exp="global.QFx.unitWait>0"]
[wait time=&global.QFx.unitWait canskip=false]
[endif]
[qlie tag="include" arg="僔儍僢僞ー僄儞僪2"]
; engine include skipped: AVG/footer.s
[jump storage="scenario/本編/l12_05a.ks" target="*MAIN"]
