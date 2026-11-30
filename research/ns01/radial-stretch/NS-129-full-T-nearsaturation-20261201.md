# NS-129 原完整 T、另一方向项与近饱和阈值

2026-12-01，整合基准 492609cd1979a2c05f9e083ee347a9ee235583e2。承接[论文 v0.2](manuscript-v0.2-20261129.md)、[原显式常数](manuscript-v0.2-explicit-constants-20261129.md)、[轴端复核](manuscript-v0.2-p02-p03-axis-audit-20261129.md)、[五项残差](NS-129-five-residuals-L2-assembly-20261201.md)和[两个独立平方范数](NS-129-two-square-norms-20261201.md)。

**结果：**[完整有限解析证明](lean/NS129-full-T-nearsaturation-20261201/manual-full-T-proof.md)保留实际 T=E−〈j,h〉及 E=∫uθJzUr，独立支付 E 的原 γ²CT 预算，并给出
\[
 \left|\sigma T/\gamma^2-mS\right|
 \le (C_j+C_h+C_R)/2+C_T.
\]
沿用原 Lg、CJz、CJ、CF、Cλ、CT、S₀、C_*、K₀，证明 S≥S₀ 时完整 T 的 σ 符号、两个正范数和 Dε>0；近饱和比介于 1−C_R/(mS) 与1，原任意η及固定ε的量词保持。原全部ε统一的 K 选择和 √logK 归一化下界也逐步接通。没有以 signed 主项代替完整 T。

**形式范围：G/R/H 三个独立 Formal 均 verified-lemma/current=true、acceptance_committed=true，15阶段exit0，实际公理仅 propext、Classical.choice、Quot.sound。G/R 是实际函数命题，H 是明确带前件的通用 Hilbert 接口；完整实际 T 尚无整体 Lean 接受。**

| 分件及冻结目标 | 精确范围 | 正式任务 |
| --- | --- | --- |
| [G](lean/NS129-full-T-nearsaturation-20261201/G/FrozenBase.lean) | 实际 Gaussian 高阶导数、B 上界、四个平方矩和 Al 的0/1/2阶伸缩 | lean_a9de24a5f6c749c1b10071cb3d2d892e |
| [R](lean/NS129-full-T-nearsaturation-20261201/R/FrozenBase.lean) | 实际 f/g 径向 L²、原 Lg 与 f²预算及加权点态界 | lean_84c6c7bd5e79457e86e42b19c6c34c12 |
| [H](lean/NS129-full-T-nearsaturation-20261201/H/FrozenBase.lean) | 带明确前件的通用实 Hilbert 原 S₀、完整 T、正分母与任意η近饱和接口 | lean_0fdec9da662b4893849181cdbeb14d40 |

R 用正参数对数原函数直接取得原 Lg，允许更广的有符号C¹截断，不新加非负或单调条件。G 明确证明 ∥B″∥²=15I 和 Al″ 的 ℓ⁻³m 伸缩，Jz 背景仍有 δ¹⁰。H 证明原最大值 S₀、完整 T 代数误差、正分母及任意η阈值；双范数、残差与另一项预算的前件由解析证明逐项支付，不是从原实际场自动导入。

原物理 r dr dz 下，椭圆恒等式保留正的 2∫Uz(0,z)²dz 轴端项，给 ∥Ur/r∥≤O/√8；本实际轴迹 H 还给 O²≥2m>0。该分部积分、实际F/J/Jz奇偶积分、E的Holder实例、H的原场实例化及K参数拼接仍属解析层；前轮两个完整范数的形式缺口也保留。

[38项另写精确复算](lean/NS129-full-T-nearsaturation-20261201/independent-T-audit.json)覆盖导数符号、奇偶平方、Gaussian数值、δ指数、原Lg、完整椭圆散度、极化和阈值系数。实际光滑ρ/χ的四组诊断保留非零E，另作全空间椭圆诊断；它们没有区间误差认证，小S比值不冒充任意η近饱和。宽Al导数的全轴范数用精确Gaussian公式，未用截断数值替代。[严格自审](lean/NS129-full-T-nearsaturation-20261201/self-audit.md)和[文献对照](lean/NS129-full-T-nearsaturation-20261201/literature-check.md)核对 Wei Lemma2.1、Palasek式2.6及Lemma4.1和锁定版mathlib；不确认原创性或外部同行验收。

[形式索引](lean/NS129-full-T-nearsaturation-20261201/formal-index.json)、各件实际Candidate/FrozenBase、可信重放日志和[只读来源核对程序](lean/NS129-full-T-nearsaturation-20261201/verify-export.py)支持完整字节和前件范围复核；依赖全图保留工件ID/SHA引用，不称为原始签名收据或重查全部mathlib。[全部运行历史](lean/NS129-full-T-nearsaturation-20261201/history-readback.json)含3次准备、5次探索、3次正式；两次源编译失败留有完整实际日志及各版本。本轮账目user CPU 236.990683秒、wall 451.284秒，模型tokens未知。没有宿主Lean候选执行，未改SDK、验证政策、心跳或限额。

[研究边界](lean/NS129-full-T-nearsaturation-20261201/research-boundary-readback.json)仍为原周期瞬时根契约、五根义务未个别认证、生产消费者/预算/历史绑定未建立。旧127和旧Gaussian保持历史身份；新分件不结清这些根债务。原三类minimax、同记录反射/平移、静态及固定ε能量不统一边界保留，不增加abs+Pi_Q下界。

下一有限任务：按原Pi/Pi_Q逐字段审计反射与平移，明确同记录、实际范数及完整T的变换，再接三类minimax的同纤维接口；仍不扩展到abs+Pi_Q或真实同父时间历史。保留并发 Ξ v0.51 与 CloudLab，不重启动态156。
