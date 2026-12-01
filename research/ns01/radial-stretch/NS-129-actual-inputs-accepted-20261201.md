# NS-129 原实际输入归属：两尺度旋流与 Gaussian 背景物理能量

2026-12-01，基准 cb92cbcc28480c622fe87a62a068f0ff0005e5b6，接续[完整记录反射定理](NS-129-full-record-reflection-accepted-20261201.md)、[论文 v0.2](manuscript-v0.2-20261129.md)和[FREEZE](FREEZE.md)。

**结果：**从原实际函数证明 PR #138 的全部显式可积性输入。旋流 F、实际 J=−Fz、Jr、Jz、rF 属 L²(r dr dz)，Γ=r²F 属 L∞，全部固定半径切片属 L1(dz)；原背景真实 br、bz 属同一加权 L²，且其平方和可积。没有把待证归属加入前件。

旋流保留 a=1/4、b=1/2、0<δ≤a、ℓ=δ⁻⁴、原 f/g/A/B 和 χ 的 Hyp；只需原 C∞ 偶 cutoff 所含的 C¹ 正则接口。目标对全部实 γ、σ 成立，点态界为 |γ|C₀(1+|σ|)，原 σ=±1、γ=c₀ε 给原 M≤ε。固定δ的有限性不产生固定正ε的统一能量。背景保留原 q=Re exp((s+iz)²)、sin²θ 角平均、原 C∞ 偶ρ与真实 bz 的全部 Leibniz 项；G₄=(1+z²)exp(4−z²)只支付有限性，不改原锐性常数。

| 分件 | 正式任务 | 当前回读 |
| --- | --- | --- |
| S：原两尺度旋流 | lean_d1b8dee41120423aae4949a5c2b0e0b0 | verified-lemma，current=true，acceptance_committed=true，五阶段 exit0 |
| B：背景物理能量 | lean_c90a26e881494f23bb86bdf42fa427c6 | verified-lemma，current=true，acceptance_committed=true，五阶段 exit0 |

[旋流冻结目标](lean/NS129-actual-inputs-20261201/S/FrozenBase.lean)、[旋流候选](lean/NS129-actual-inputs-20261201/S/Candidate.lean)、[旋流回读](lean/NS129-actual-inputs-20261201/S/formal-readback.json)；[背景冻结目标](lean/NS129-actual-inputs-20261201/B/FrozenBase.lean)、[背景候选](lean/NS129-actual-inputs-20261201/B/Candidate.lean)、[背景回读](lean/NS129-actual-inputs-20261201/B/formal-readback.json)。两份实际公理均仅 propext、Classical.choice、Quot.sound。S 原 G/R 完整目标及证明体重放；B 重放旧物理证明的相关 q/Y 一阶微分、包络及连续性片段，未声称重放旧完整目标。

[有限证明与组合接口](lean/NS129-actual-inputs-20261201/manual-input-proof.md)、[严格自审](lean/NS129-actual-inputs-20261201/self-audit.md)、[24项另写符号复算](lean/NS129-actual-inputs-20261201/independent-input-audit.json)、[定向文献对照](lean/NS129-actual-inputs-20261201/literature-check.md)和[来源／定义核对](lean/NS129-actual-inputs-20261201/definition-identity.json)可独立对照。143项字节与定义检查通过；完整日志按实际返回字节校验。3次prepare（其中1次语法失败）、6次explore（其中4次编译失败）、2次formal全部保留；账面charge CPU 303.355474s、wall 466.795191s，是任务费用加和，模型tokens未知为null。未改成功冻结目标的数学前件、SDK、政策或执行上限，未在宿主执行Lean。

**范围及下一有限项：**两份接受恰好分别支付记录定理全部显式可积性前件；仍需在同一冻结目标中实际重放并组合“原输入→完整记录反射”，然后绑定原三维 Schwartz／轴正则场类、Xε,K 与原记录像。完整 T/Q 可积性、定量预算与正分母、η近饱和实例化及大平移极限逐项保留，不由收据复制自动成立。原三类 minimax、任意实预测器及可∞风险、全部量词、静态范畴与非统一能量边界不变。未宣称整篇或完整128/129 Lean、独立同行评审、原创性确认、根五义务结算或生产绑定；NS-127历史与Gaussian旧阻塞／后续接受身份保留。并发Ξ v0.51、CloudLab及全部旧证据保持。
