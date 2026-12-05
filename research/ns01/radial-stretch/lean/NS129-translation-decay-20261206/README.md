# 原固定参数平移的共同可积支配与衰减

2026-12-06（UTC+8），基准 main 018413538aae9eb17ef8580f644fefda01ca859a，接续 #254。G/A 两个有限条件目标均通过正式五阶段验收，导出时 verified-lemma/current=true；实际仅 Classical.choice、Quot.sound、propext。

| 新目标 | Formal 任务 | 精确范围 |
| --- | --- | --- |
| [G](G/target.json) | `lean_8f2a044160ca4989ac57392ee63e289a` | 任意测度和明确 L² 信号/可测有界趋零背景输入下，真实共同 L¹ 支配、两个 T 方向和平方重叠可积、实 L→+∞ 积分趋零及所有 R 的共同阈值 |
| [A](A/target.json) | `lean_1e1016e07cca48deb1a4dce82dd83b7e` | 完整原 J/E、#254 A 的精确完整结论及完整 G 为前件，接入实际 Gaussian 场；每个真实平移 T/Q 可积，T/Qinf/Q_R 衰减，正 D 下 C 衰减，非零初始 C/正 Q_1 下同 Pi 且不同 PiQ |

只平移旋流 Tau_L F(r,z)=F(r,z-L)，固定原背景。轴向换元后 P/V 取 z+L，真实信号 a=rFp、b=J_z Fp、c=J_r Fp 固定；共同界为 DT=Kdom(|ab|+|ac|)、DQ=Kdom²a²。Kdom 从原 E 的实际 Gaussian W 推导，不是附加前提。完整非负 Qinf 控制全部 Q_R，因此可选同一个 L0 对所有 R。

原 rho/chi 为实 C∞ 偶，全部平台/支撑和 C0/C1 界保持；先固定 0<d<=1/4、任意实 gamma/sigma、ell=d^-4，再按 eta 选 L0。没有统一 d 极限，支配是在换元后的固定信号坐标。没有把非可积 Bochner 积分默认零值当作消费者极限。

正分母 D>0、初始 C≠0、Q_1>0 均显式保留。A 假设旧 A 的完整结论，旧 A 仍有原 B/Sw/RF/IT/L 五个完整前件；新文件未无前提重放整条旧链。任意 gamma 的 Valid 不等于原 X 归属或正分母已付。旧 Pi 的八标量及完整 Fourier 模长、W、Omega 结构保持；PiQ 不同由其真实 R=1 坐标见证。

[数学导读](math-guide.md)、[严格自审](self-audit.md)、[一手文献对照](literature-and-scope.md)、[当前旧证据](predecessor-current-evidence.json)、[范围索引](formal-index.json)和[执行史](execution-history.json)可独立审阅。28 个精确式、12 个具体错误对照、96 个原 Gaussian 内平台非区间局部场景通过；示意移动密度/标量重叠不冒充原完整记录的新反例。脚本独立重建公式，不读取候选证明作为推导输入。

全部 7 Explore（含 2 个故意 done 诊断）、2 Formal、3 准备的源/日志/失败均保留。完成阶段 user CPU 169.586372 秒、charged CPU 169.586372 秒，未知测量 []，模型 tokens/父进程 CPU 为 null。未改限额、未在宿主执行 Lean、未重置累计用量。带标签 unknownIdentifier 曾被工具诊断摘要遗漏，完整日志已读并修正命名空间；未以空错误摘要认定成功。

每模块含实际 proof-body、Candidate/FrozenBase、Formal 回读、五段日志和哈希索引；完整 receipt/verification-result 本地逐页重组并核验，公开保留哈希指针，完整依赖图未下载。`python verify-export.py --output verification.json` 只做离线字节/接口/范围核验，不执行 Lean或刷新 current；`python independent-audit.py` 需已有 SymPy/mpmath。

原三类 minimax 是 (C,Pi)、(|C|,Pi)、(C,PiQ)；原 eta、两个平方范数独立渐近、静态/固定正 eps 非统一能量边界不变。本轮未完成原 X/记录像/非退化条件与三类 minimax 的联合形式组合，不增 (|C|,PiQ) 下界。NS127/Gaussian 历史与并发 Xi/Pc 原门保留，新支付 0、生产五根及消费者未结。不宣称独立同行评审、原创性确认或完整 Lean/NS 认证。下一有限项接原正见证的 X/预算和记录像。
