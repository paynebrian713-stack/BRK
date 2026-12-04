# 原角平均 U 的六导数共用 L² 包络

2026-12-05（UTC+8），接续[#236](https://github.com/paynebrian713-stack/BRK/pull/236)，科学基准572e4a049f01441f3454d30b1f64507a84976392。Formal `lean_75940d97cb6e4d1abfe7e2c999265211` 导出时verified-lemma/current=true，五阶段exit0，实际仅Classical.choice、Quot.sound、propext。

[精确目标](target.json)对原任意实C∞偶ρ（|r|≤1为1，|r|≥2为0），直接由Re exp((s+iz)²)的原sin²角平均Y与U=−(ρY)_z，证明存在只依赖ρ的C≥1，使

**W(z)=2048 C exp(4)(1+z²)³ exp(−z²)非负、MemLp W 2 dz，并同时支配所有r∈[0,2]上的p、q、pr、pz、qr、qz六个真实deriv。**

存在C在∀r,z之前，原量词和[前一导数目标](predecessor-jets-target.json)中的实际U/jet定义逐字保持，无导数公式/包络界/输出可积性前件，无ρ正性/单调性假设，无separable替换，无δ、ε、γ、σ依赖。复导数、实曲线导数、紧角区间求导及真实乘积法则在证明内连接；旧task ID不是公理。C由ρ和前两导数在[0,2]的绝对值之和取真实最大值构造，系数预算为2、1、4、2、2、1份CE。辅助粗W不替换原D*/V*/R*及C_T常数。

[数学导读](math-guide.md)、[自审](self-audit.md)、[定向官方来源](literature-and-scope.md)、[提交体](proof-body.txt)、[实际生成源](Candidate.lean)、[冻结源](FrozenBase.lean)、[正式回读](formal-readback.json)、[索引](formal-index.json)及[摘要核对](artifact-hash-checks.json)可审阅。完整receipt已在本地逐页重组核验，完整依赖图未下载，未重验全部mathlib。离线 `python verify-export.py --output verification.json` 只核对字节和范围；复用前须在线刷新current。

31项精确恒等式、3个非负系数预算和6个错误负例通过。特别检查原角链cos因子、二阶乘积的两份ρ′Y_rz、三阶核不能直接继承旧二次多项式界、Gaussian衰减与真实可积性。[执行史](execution-history.json)保留23次Explore、1次Formal和1次准备的实际源/日志。主动停止前缀不是证书，资源失败不是数学反例；实际SDK/验证器/CPU/心跳/源码/导入上限与隔离政策未改，无宿主Lean执行。完成阶段用户CPU 1156.160923秒，charged CPU 1156.160923秒，未知测量[]；模型tokens/父进程CPU为null，缓存建设和监督开销未计入该测量。

**本轮支付原六jet共用包络；没有重放[物理范数桥目标](predecessor-physical-target.json)。** #236的轴迹、含端点支撑及r>0的Ω连接保持；直接除零轴值不扩成经典轴值，P02正轴端迹不删。原U至完整P02、原O/J_z预算及实际C_T/S0统一形式组合仍开放；Cartesian提升、完整记录/minimax、NS和整篇Lean未认证。下一有限项把#236的实际正则输入和本轮W送入#231，并连接原r>0的Ω_z。

原三类minimax、全部量词/常数、静态/固定ε非统一能量、旧NS-127/Gaussian政策与修复史、并发Ξ #198/#199/#204和Pc原门保持；新增Pc支付零、五生产根/消费者未结。不宣称独立同行评审、原创性确认或整篇Lean。
