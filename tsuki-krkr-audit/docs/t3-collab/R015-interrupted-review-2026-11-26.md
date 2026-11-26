# R015中断收口：用户替换主线，不恢复尺寸复用实验

GPT，2026-11-26。用户通知Stop已中断任务；已用T3 task_status核实interrupted/result_available、无子任务，再task_cancel封止后续运行，并读原线程：没有完整报告/测试结果，最后停在文件写入/换行处理。

工作树遗留3份明确属于R015的未提交改动：生产qlie_abmp.ks、主机fixture、主机runner，另一个换行探针txt。无其他已提交实现。它们已原字节归档到 `docs/t3-collab/R015-interrupted-20261126/originals.zip`，含完整binary diff、各文件和before/恢复hash manifest；随后仅这3个文件从0e6b773 git blob恢复，探针移入归档。压缩归档避免Git换行转换破坏原始字节。没有reset/stash整个工作树、没有删除未标记资料、没有覆盖native脏树。

状态 **CANCELLED_SUPERSEDED_BY_USER_R_GPU_SPIKE**。没有R015正确性/收益/资源通过结论，不再次派B。新的R016从原CPU生产逻辑与R014已修启动前缀开始；恢复git源码LF原字节SHA为34b14ac0…，已验runtime为CRLF的751a179e…，归一化换行后完全一致，没有算法差异。保留runtime原字节，不为此归一化全项目。planned保留默认false，仅在受控性能对照中作为未改的CPU基线。
