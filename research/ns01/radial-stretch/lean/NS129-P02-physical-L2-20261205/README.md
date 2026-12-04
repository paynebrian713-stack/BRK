# P02 的原物理 L² 范数桥

2026-12-05（UTC+8），接续[#230](https://github.com/paynebrian713-stack/BRK/pull/230)，科学基准3aaa0b084b6e72ae6bc2fe5a466deb3a0a5094ac。Formal `lean_af2fb61cad7f4a0099038a843f748705` 导出时verified-lemma/current=true，五阶段exit0，实际公理仅Classical.choice、Quot.sound、propext。

[精确目标](target.json)逐字保留[前一目标](predecessor-target.json)的全部输入与结论，追加原物理μ=r dr dz下三个实际函数的L²归属、范数平方对应和1/√8界。任意p/q为兼容C¹真实梯度jet，p(0,z)=0、R>0、径向紧支撑及非负轴向W∈L²包络全部显式，未添加目标可积性、能量恒等式或预算前件。令L=pr+3p/r+qz，A=pr+p/r+qz，C=p/r，n₂(f)=(eLpNorm f 2 μ).toReal，正式得到

**n₂(L)²=n₂(A)²+8n₂(C)²+2∫q(0,z)²dz，n₂(C)≤n₂(L)/√8。**

三个MemLp均先证明，再识别实际有限范数；原μ严格为((dr|r>0).withDensity r)×dz，无额外2π。全局加权平方的可积性、支撑运输、密度积分、Fubini和L²内积均在同一链支付；正轴端迹未删。源码重放[前一完整证明](predecessor-proof-body.txt)，旧task ID不是公理。

**本轮完成径向紧支撑/轴向L²包络类的物理范数桥。原角平均Gaussian U的具体输入、L5U=Ω_z与实际C_T/S0统一组合仍未完成。** 原Y为复Gaussian角平均，不是可分离exp(-z²)；不以有限separable诊断冒充原见证，也不扩大为全部非紧支撑Schwartz场。

[数学导读](math-guide.md)、[严格自审](self-audit.md)及[定向官方来源](literature-and-scope.md)保留这些边界。[提交体](proof-body.txt)、[生成源](Candidate.lean)、[冻结源](FrozenBase.lean)、[正式回读](formal-readback.json)、[索引](formal-index.json)、[摘要核对](artifact-hash-checks.json)可审阅。完整receipt的7页已在本地重组核验；完整依赖图未下载，未重验整个mathlib。

58项精确恒等式及5个错误负例通过，覆盖实际权重、各向同性缩放及负振幅。[全部执行](execution-history.json)保留2次Explore、1次Formal、1次准备和实际失败源/日志。第一版的密度积分引理名称空间与证明参数次序已修正；目标、7项可信导入、SDK、验证器和全部实际限额均不变。完成阶段用户CPU 84.382853秒，账本charged CPU 84.382853秒，未知测量[]；模型tokens/父进程CPU为null，缓存及监督进程开销不在该测量中。

离线可运行 `python verify-export.py --output verification.json` 检查字节/范围；`python independent-audit.py` 使用SymPy。复用证书前须在线刷新current。

下一有限项：原角平均U的六jet输入、包络/支撑/相容与Ω_z连接，再接原J_z预算和实际C_T。保留三类minimax、原量词/常数、静态/固定ε非统一能量、旧127/Gaussian政策和修复史、并发Ξ #198/#199/#204及Pc原门。新增Pc支付零，生产五根/消费者仍未结；不宣称独立同行评审、原创性确认或整篇Lean。
