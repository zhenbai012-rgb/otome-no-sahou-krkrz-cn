; engine include skipped: !avg2/AvgSystem.s

*SceneReplayBegin
[eval exp='Q.copy(Q, "sys", "\\lk,_lkSave+_lkLoad")']
[eval exp='Q.copy(Q, "log", "\\i")']
[return]

*SceneReplayEnd
[qlie tag="syssub" name="SceneReplaySoundMute"]
[eval exp='Q.copy(Q, "log", "\\i")']
[eval exp='Q.copy(Q, "eff", "\\c")']
[return]

*!SceneReplaySoundMute
[eval exp='Q.declare(Q, "l", "int", "i")']
[qop name="for" arg="i=0,i<15,i++"]
[eval exp='Q.copy(Q, "snd[i]", "\\v,0,250")']
[return]
