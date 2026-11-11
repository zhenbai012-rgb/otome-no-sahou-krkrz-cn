; 占位文件：原脚本位于未转换的 script/ 目录树（UI 层），
; 这里保证跳转目标存在，进入后立即返回，不中断流程。

*MAIN
[eval exp='Q.__stub = "scenario/AprilTitle/main.ks"']
[return]
