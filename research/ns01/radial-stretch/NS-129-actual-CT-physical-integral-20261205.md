# NS-129：原 CT 的实际物理积分连接

2026-12-05，基准 de4b6f26bcaf5037dfe13723f5e62d4bc859b033，接续 #240/#223/#221。[审阅包](lean/NS129-actual-CT-integral-20261205/README.md)给出精确目标、真实源、依赖、执行史、数学推导与自审。

本轮证明 J→E→P→实际 CT，其中三个完整 P02 前件与 #240 逐字相同。在同一新证明中重放 #240 原 U 连接和 #223 原 Jz 完整证明，直接从原 χ/f/g/F 得 |r²F|≤2C0|γ|，支付 (rF)Jz Ur 在原 µ=r dr dz 下的 Integrable、a.e. 因子恒等式和 Cauchy–Schwarz，从而 |∫uθ Jz Ur dµ|≤γ² CT，CT=2C0 CJz O/√8≥0。CJz/Lg/m/CT 保持原值，无额外因子2或2π。

原 ρ、角平均 U、χ、f/g/F/J/实际 deriv Jz 与全部量词保持；0<δ≤1/4、任意实 γ、σ²=1，包含原 ε 校准，CT 位于 δ/γ/σ 前。Jz 的实际成员／定量结果与 M 点态推导在证明内支付，不作为新前件；积分可积性是输出。P02 正轴迹不删，Ω 联结只按 r>0 a.e. 使用。

Formal `lean_b938aaa38ef44bc2a7685b13658bde23` 导出时 verified-lemma/current=true、五阶段 exit0、实际仅标准三公理。20 项精确式和 8 个错误对照通过，全部 3 Explore/1 Formal/1准备源／日志与成本保留。完整 receipt 本地逐页核对，未重验全部 mathlib。证书仍明确有三个 P02 前件，三者 current=true 且原文匹配；没有无前提重放三原证明，故 `actual_CT_integral_conditional_formal=true`、`actual_CT_formal=false`（单份无前提）、`actual_S0_formal=false`。

下一有限数学项连接两平方范数、残差与此原积分误差界，接入原 S0 的完整 T 估计；不将标量阈值单独记为实际组合。单份无前提 P02/CT、全 Schwartz P02、完整 T/S0、整篇及 NS 保持开放。原三类 minimax、量词常数、静态能量边界、旧127/Gaussian历史及并发 Ξ #198/#199/#204 和 Pc 门保持，新支付零、五生产根／消费者未结，不宣称独立同行评审或确认原创性。
