# 原 C_T 的有限实空间平方核

2026-12-04，接续#223，数学基准e26d3d6b9a38849f830196b2e296d7bd88ae9f12。Formal lean_289f3bfff3d64449a901b17ebc852d56 导出时verified-lemma/current=true，五阶段exit0，实际仅Classical.choice、Quot.sound、propext。

**正式范围仅为局部散度恒等式及有限矩形四边通量。原全空间P02、实际C_T及S0的统一形式组合仍未完成。** [精确目标](target.json)从任意p/q的真实四偏导、存在/连续与pz=qr出发，证明rL²−rA²−8p²/r=2∂r(p²−q²)+4∂z(pq)，以及0<a≤R、ell>0上的全部实际边界积分。没有把平方恒等式、FTC、范数界、通量消失或C_T放在前件中。

[数学导读](math-guide.md)给出原Schwartz轴正则下的解析极限：O²=‖Δ3U‖²+8‖Ur/r‖²+2‖Uz(0,·)‖²，进而复核原C_T；原Gaussian的轴项为6I。这部分是内部解析证明，有限Formal不覆盖全空间极限及实际U/Ω_z绑定。原稿已保留Fourier轴项，本轮未发现需要改动原常数的错误。[严格自审](self-audit.md)与[文献范围](literature-and-scope.md)保留该边界。

[提交体](proof-body.txt)、[生成源](Candidate.lean)、[冻结源](FrozenBase.lean)、[正式回读](formal-readback.json)、[索引](formal-index.json)及[摘要核对](artifact-hash-checks.json)可审阅。完整receipt本地分页重组并核验，完整依赖图未下载，也未重验整个mathlib。

17项精确式与5个错误负例通过，包括4个有限矩形和4个Schwartz Gaussian诊断。[全部实际执行](execution-history.json)保留5项证明任务与3次准备、所有源和日志。导入从2补3再补4，数学term逐字不变，SDK/验证器/源码/CPU/心跳策略未改；三次失败保留，未当作数学反例。完成阶段用户CPU 128.373805秒，实际总CPU128.373805秒，账本charged CPU 128.373805秒；模型tokens与父进程CPU为null。

离线可运行 python verify-export.py --output verification.json，只验字节及范围；python independent-audit.py 使用已有SymPy。复用Formal前仍需在线刷新current。

下一项从原U的Schwartz/轴正则和L5U=Ω_z完成全空间极限，再接实际C_T与原S0。三类minimax、静态/固定ε能量边界、旧127/Gaussian政策与修复史及并发Ξ #198/#199/#204/Pc原门保持，新增Pc支付零，五根/生产绑定未结。不宣称整篇Lean、独立同行评议或原创性确认。
