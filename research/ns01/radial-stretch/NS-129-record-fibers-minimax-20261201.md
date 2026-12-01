# NS-129 原记录全字段、反射平移与三类 minimax

2026-12-01，基准 main dc2b0e2ce3498e09aa7d63eb31ef59aaae472ab6。承接[论文 v0.2](manuscript-v0.2-20261129.md)、[FREEZE](FREEZE.md)、[原解析闭合](NS-128-129-static-analytic-closure-20261129.md)、[两个独立平方范数](NS-129-two-square-norms-20261201.md)和[完整 T 与阈值](NS-129-full-T-nearsaturation-20261201.md)。

**本次结果：**[逐字段解析证明](lean/NS129-record-fibers-20261201/manual-record-fiber-proof.md)在同一实际 Gaussian 子午场下，只变换旋流；完整 Ω、原 Π 的所有函数与八个 N 标量保持。反射精确保持全部 Q_R，且完整 T 的两个方向分别反号。固定 ε,K,δ 后的大平移保持 Π 并使完整 T 趋零，而 Q₁ 也趋零且原值严格正，因此该平移配对明确破坏 Π_Q。由此接通原三类 minimax 下界，统一常数为前轮 c_wit/4，原量词与上界不变；不新增第四类 abs+Π_Q 结论。

**明确修正：**原任意实预测器可能有无穷最坏误差。使用 ENNReal 风险保留全部预测器，G=0 原全类上界再保证最终 minimax 有限；不能擅加预测器有界或有限风险前件。

**形式范围：D/F/I/M 四个独立 formal 均 verified-lemma/current=true、acceptance_committed=true；20阶段 exit0，实际公理仅 propext、Classical.choice、Quot.sound。** I 的 P 奇、V 偶是显式前件，实际 P=Ur 与 V 由 D 支付。原记录的全字段拼接、实际类和常数实例化、全类 P02 上界及大平移支配收敛仍在解析层，尚无整篇或完整128/129 Lean 认证。

| 分件及冻结目标 | 精确范围 | 正式任务 |
| --- | --- | --- |
| [D](lean/NS129-record-fibers-20261201/D/FrozenBase.lean) | 实际 q/Y/ρ 的奇偶，实际 J/Jr/Jz 反射及平移，Γ 值域 | lean_55d0b2bbbe5b4e2385f7e6e497aa0078 |
| [F](lean/NS129-record-fibers-20261201/F/FrozenBase.lean) | 原单位化角频率积分的反射、共轭、平移及模长 | lean_99006316778f4be7baa9f42658648881 |
| [I](lean/NS129-record-fibers-20261201/I/FrozenBase.lean) | 正半轴物理测度保测、L²与完整 T/Q 反射；显式背景奇偶前件 | lean_d4a6c3022ff94711b05db7527b1b1492 |
| [M](lean/NS129-record-fibers-20261201/M/FrozenBase.lean) | 全部实预测器的 ENNReal minimax、同纤维直径与 G=0 上界 | lean_458bcb4bcb9149158ebb9fe884689048 |

复核材料：[严格自审](lean/NS129-record-fibers-20261201/self-audit.md)、[31项符号与实际场数值诊断](lean/NS129-record-fibers-20261201/independent-fiber-audit.json)、[定向文献对照](lean/NS129-record-fibers-20261201/literature-check.md)、[定义同一性](lean/NS129-record-fibers-20261201/definition-identity.json)、[实际尝试历史](lean/NS129-record-fibers-20261201/history-readback.json)及[核验器](lean/NS129-record-fibers-20261201/verify-export.py)。数值诊断没有严格误差区间，也不认证原尺度阈值或宽尺度全局范数。

本次11次 prepare、21次 explore、4次 formal 的实际账面 charge 合计 CPU 772.137916s、wall 1198.047812s；这是各任务阶段费用的加和，不是本会话经过时间或模型成本。8次资源失败、5次准备失败、截断诊断、编译修订均完整保留。没有提高执行上限或改 SDK；模型 token 未知为 null。

本次证据属于同一 AI 自审、符号复算及精确范围的隔离核接受，不是独立同行评审、原创性确认、整篇 Lean 或生产绑定。旧 NS-127 历史状态、Gaussian 原缺依赖失败及后续局部接受均不改写；原静态范畴、任意η近饱和量词、固定正ε的非统一能量边界、五根义务和 consumer binding 保留。并发 Ξ v0.51、CloudLab 及其余旧工件保留。

**下一有限任务：**把原 Π/Π_Q 作为完整 Lean 记录，实例化已接受的 D/F/I/M，先核验反射配对的全字段相等和完整归一化消费者反号；大平移支配收敛随后单列，不把现有分件当作该整体证书。
