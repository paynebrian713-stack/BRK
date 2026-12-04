# 径向紧支撑类的全局带权平方恒等式

工件20261204，完成于2026-12-05（UTC+8）；接续[#226](https://github.com/paynebrian713-stack/BRK/pull/226)，数学基准9a7373b2f14428a73884105c9abe7767cc8adf6c。Formal `lean_323166e3dcbe47e5ba275ba5f981a3ac` 导出时 `verified-lemma/current=true`，五阶段exit0，实际公理仅Classical.choice、Quot.sound、propext。

[精确目标](target.json)从任意p/q的真实四偏导、存在/连续、pz=qr、p(0,z)=0出发，显式要求R>0、六个jet在r≥R消失，以及非负W∈L²(dz)在0≤r≤R上支配全部六个jet。它证明所需带权项的可积性、完整轴向/正半径积分恒等式

**Lsq=Asq+8Csq+2Trace，8Csq≤Lsq。**

这里L=pr+3p/r+qz，A=pr+p/r+qz；Lsq、Asq使用r dr dz，Csq=∫p²/r drdz，Trace=∫q(0,z)²dz。轴迹保留正号。目标没有把平方公式、FTC、可积性、零通量或P02预算放在前件中；近轴商界由p(0)=0和真实FTC推出，轴向通量由pq及其导数均L¹后推出为零。

**这是上述径向紧支撑与轴向L²包络类的全称形式结果。原U=−(ρY)_z的具体输入、μ下实际L²范数识别、L5U=Ω_z及C_T/S0统一形式组合仍未完成。** 不扩大为无紧支撑的全部Schwartz场。原见证R=2与Gaussian界解析上匹配该接口，但解析匹配不等于已接入证书。

[数学导读](math-guide.md)、[严格自审](self-audit.md)与[定向来源](literature-and-scope.md)给出推导和复用边界。[提交体](proof-body.txt)、[生成源](Candidate.lean)、[冻结源](FrozenBase.lean)、[正式回读](formal-readback.json)、[索引](formal-index.json)及[摘要核对](artifact-hash-checks.json)可独立审阅。完整receipt的7页已在本地重组并核验；完整依赖图未下载，未重验整个mathlib。

6个真正紧支撑C²势函数的54项精确式与5个错误负例通过；这是有限复算，另有上面的全称Formal。[全部执行](execution-history.json)保留14次Explore、1次Formal、2次目标准备及所有实际源/日志。标量加法引理方向、未知绝对值化简名和包络非负性推断均已修正；有意截断诊断及v12客户端意外截断均不作证书。初始8次仅是建议，具体分段诊断后扩展；SDK、验证器、源码/CPU/心跳限额未改。完成阶段用户CPU 647.008644秒，账本charged CPU 647.008644秒；未知测量[]，模型tokens与父进程CPU为null，缓存/监督进程成本不计入该测量。

离线可运行 `python verify-export.py --output verification.json` 核验字节和范围；`python independent-audit.py` 使用SymPy。复用Formal前须在线刷新current。

下一有限项是在原U上支付全部输入，再接μ=r dr dz的实际L²运输与r>0的L5U=Ω_z，恢复原C_T。原三类minimax/全部量词、静态/固定ε非统一能量、旧NS-127/Gaussian政策和修复史、并发Ξ #198/#199/#204及Pc原门保持；新增Pc支付零、五根/生产消费者未结。不宣称独立同行评审、原创性确认或整篇Lean。
