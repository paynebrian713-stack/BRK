# 原 CT 的实际物理积分：保留 P02 三前件

2026-12-05（UTC+8），基准 main de4b6f26bcaf5037dfe13723f5e62d4bc859b033。Formal `lean_b938aaa38ef44bc2a7685b13658bde23` 导出时 verified-lemma/current=true，五阶段 exit0，实际仅 Classical.choice、Quot.sound、propext。

**新证书是 J→E→P→实际 CT 的条件定理，三个 P02 前件与 #240 逐字相同。** 本轮在同一证明内重放原 U 的 P02 连接及 #223 的原 Jz 完整证明，直接从原 χ/f/g/F 推导 |r²F|≤2C0|γ|，证明目标积分的绝对可积性，得到

**|∫uθ Jz Ur r dr dz|≤γ² CT，CT=2C0 CJz O/√8≥0，O=‖Ωz‖₂，uθ=rF。**

CJz=√(C0²m/2+15 I Lg)、m=3I、Lg 与原显式常数稿相同，CT 在 δ/γ/σ 前定义。对原任意 C∞ 偶 ρ、原 C1 χ、0<δ≤1/4、任意实 γ、σ²=1 成立，包含原 γ=ε/(2C0)。没有新增 χ/ρ 正性或单调性、Jz 公式／范数预算、M 点态界或输出可积性前件，没有分离变量子午场替换。

新内容是实际乘积积分的支付：Γ=r²F 连续且有界；Ur/r 的实际 L² 经 Γ 相乘仍 L²；Jz 由真实重放得到 L²。r>0 的物理 a.e. 因子恒等式将 L²×L² 可积性传回 (rF)Jz Ur，随后用真实 L² 内积 Cauchy–Schwarz。µ=r dr dz 不含 2π，P02 正轴项保留。完整三前件的当前证书读回及原文匹配支持外部组合；**本轮未无前提重放三份 P02 原证明，actual_CT_formal=false 指单份无前提完成仍未取得；actual_CT_integral_conditional_formal=true。**

[冻结目标](target.json)、[数学导读](math-guide.md)、[自审](self-audit.md)、[定向官方来源](literature-and-scope.md)、[源码来源](source-provenance.json)、[提交体](proof-body.txt)、[实际生成源](Candidate.lean)、[冻结源](FrozenBase.lean)、[正式回读](formal-readback.json)、[范围索引](formal-index.json)、[三前件回读](P02-antecedent-current-evidence.json)、[前序源核对](predecessor-current-evidence.json)和[工件摘要](artifact-hash-checks.json)可审阅。完整 receipt／verification-result 已在本地逐页重组核对；完整依赖图未下载，未重验全部 mathlib，不声称最小化依赖。`python verify-export.py --output verification.json` 仅离线核对字节与范围，不执行 Lean，也不刷新 current。

20 项独立精确式、8 个错误对照与可积诊断场的积分／范数检查通过；[实际执行史](execution-history.json)保留 3 Explore、1 Formal、1 准备的全部源和日志。v1 为绝对值后乘号连写的语法错误，v2 为 rw 已解题后的多余 rfl，v3 实际修正后另行 Formal；目标和前件未改，未把失败当作数学反例。M5 隔离及实际限额不改，无宿主 Lean。完成阶段用户 CPU 205.099355 秒、charged CPU 205.099355 秒，未知测量 []；模型 tokens／父进程 CPU 为 null，前件历史成本及缓存建设／监督开销不混作本轮测量。

下一数学项把这个原积分误差界与两平方范数、残差的实际证据接入原 S0 的完整 T 估计。单份无前提 P02/CT、全 Schwartz P02、实际完整 T/S0 组合、minimax、整篇及 NS 认证仍开放。原全部量词／常数、三类 minimax、静态／固定 ε 非统一能量边界、旧 NS-127/Gaussian 政策与修复史、并发 Ξ #198/#199/#204 和 Pc 原门保持，新支付 0、五生产根／消费者未结；不宣称独立同行评审或确认原创性。
