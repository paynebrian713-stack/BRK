# NS-129：原三维场、记录及完整 T/Q 积分的实际绑定

2026-12-03。数学基准 `dd01ea21603a43eb6900d790999176f7413e910b`（#190）；整合前读取了 `5b3c21e80ff64ef722c89d49179485922b736024` 的 #192 公开前沿复盘，随后又读取 `2fe55534303e8e03af890974adc5251f5012df42` 的 [#194 原门双分量配平方](https://github.com/paynebrian713-stack/BRK/blob/2fe55534303e8e03af890974adc5251f5012df42/research/ns01/cross-record-xi/long-source-age-vector-adjoint-square-20261203.md)。本步原定义未变，保留两项动态工作及并发 Ξ。

**本次完成原实际场与记录的解析连接，并取得实际 T/Q 可积性的独立形式验收。** 对原平滑偶截断、固定合法 δ 及原两尺度旋流，完整 Cartesian 场是无散度轴对称 Schwartz 场，原 Π/Π_Q 与 #189 冻结定义一致。实际完整 T 的两个方向项、完整 T、h² 和每个正半径 Q_R 均绝对可积。Cartesian 与完整记录的统一 Lean 组合另有边界，不能把本结果读成整篇认证。

## 实际形式验收

| 项目 | 实际值 |
| --- | --- |
| workspace | `ws_c03a4cbe0c244f1a817e79e963f8d3b2` |
| 准备任务 | `lean_36975602c3c24f3db70558f6dc9c5bf7` |
| 成功修订 | `f995fe5669229ac1eda97122c7bff6b17e60c39be0e34563321d96ca925d046d` |
| Explore | `lean_598b1ae830b84b0abd91646060f019df`，仅编译通过 |
| Formal | `lean_00fe9afcd7114c2f9b396035f0082d95` |
| 正式回读 | `verified-lemma / current=true / acceptance_committed=true` |
| 实际公理 | `propext, Classical.choice, Quot.sound` |
| 消费者绑定／债务结清 | `not-established / false` |

current 是本次实际回读时点的状态；后续复用仍须在线刷新，离线摘要核对不会签发或续期证书。

精确目标见 [target.json](lean/NS129-cartesian-record-integrability-20261203/target.json)。它保持原实际 q/Y/ρ、χ 的 C¹ 接口、0<δ≤1/4、ℓ=δ⁻⁴ 和任意实 γ、σ，**不把 MemLp、背景导数有界或目标积分可积性放在前件**。所需实际旋流输入从 #189 的原 S 证明正文重放，任务 ID 只作来源。

五个 Formal 阶段全部 exit0：候选编译、候选内核复检、数据提取、独立环境审计、可信产物内核复检。完整底层回执已按8页取回并核对摘要；6.6MB 依赖图保留不可变 ID/SHA 引用，未人工逐节点检查，不称为重验全部 mathlib。[有界正式回读](lean/NS129-cartesian-record-integrability-20261203/formal-readback.json)、[完整工件索引](lean/NS129-cartesian-record-integrability-20261203/formal-index.json)、[实际 Candidate](lean/NS129-cartesian-record-integrability-20261203/Candidate.lean) 和 [FrozenBase](lean/NS129-cartesian-record-integrability-20261203/FrozenBase.lean) 保留对应关系。

## 数学接口

[完整解析证明](lean/NS129-cartesian-record-integrability-20261203/manual-binding-proof.md)将原旋流写为

\[
w_c=(-x_2F(R,z),x_1F(R,z),0),\qquad R^2=x_1^2+x_2^2.
\]

轴附近 χ=1，分母 R²+δ² 严格正，因而直接在 Cartesian 坐标证明全阶光滑；紧横向支撑与 Gaussian 轴向衰减给全三维 Schwartz 性。与原实际背景相加后，curl、div、支撑及原记录逐项匹配。物理能量按分量平方和与 `dx/(2π)` 计算，未把旧 SchwartzMap 的最大范数当成物理能量数值。J_r(0,z)=0 而 J(0,z) 一般非零，原轴项与符号保持。

令 P=U_r、h=uθV。在本固定背景的旋流支撑 0≤r≤1/2 上，实际核导数给

\[
 |P|,|V|\le K_b:=12e^{1/4}.
\]

配合原实际 uθ、J_r、J_z 的 L² 归属，Hölder 给

\[
\int|u^\theta J_zP|d\mu\le K_b\|u^\theta\|_2\|J_z\|_2,
\quad\int|u^\theta J_rV|d\mu\le K_b\|u^\theta\|_2\|J_r\|_2,
\]
\[
0\le Q_R\le Q_\infty\le K_b^2\|u^\theta\|_2^2<\infty.
\]

正式目标认证的是两个实际方向项、完整 T 和全部 Q_R 的可积性、T 的合法积分拆分以及 0≤Q_R≤Q∞；上述 K_b 是接受证明内部使用的真实核界，不另称为已导出的通用背景范数定理。这使 #189 的 T/Q 反射值有实际积分含义，不只依赖 Bochner 总定义。

## 严格自审与边界

- 原 Cartesian 类使用平滑偶 χ；新可积性目标允许更广的 C¹ χ，**后者不能推出 Cartesian C∞**。本次完整类/记录连接有单独解析证明，未在同一个目标中形式组合。
- 保留三个 minimax 消费者、任意 G、原 ε/K/η 量词以及固定正 ε 下能量不统一的边界。没有新增 `(|Cε|,Π_Q)` 下界、证明 Budget 为真或分母严格正，也没有给出同一 NS 父历史。
- 该固定瞬时背景的有界导数不能拿去支付动态原门的 Pc 或长内部源龄交换项。#192、Ξ v0.62 和原 `P_bad+S_rest≤Pc/768+C` 目标均保留。
- [36项精确辅助检查、17项实际定义对齐及3个负对照](lean/NS129-cartesian-record-integrability-20261203/independent-binding-audit.json)均通过；它们不是 NS 模拟、严格数值区间证明或独立科学复现。[自审](lean/NS129-cartesian-record-integrability-20261203/self-audit.md)与[标准来源对照](lean/NS129-cartesian-record-integrability-20261203/literature-check.md)保留限制。
- 两次源编译失败、第三次 Explore 和最终 Formal 及各自原源码/日志均保留，见 [执行历史](lean/NS129-cartesian-record-integrability-20261203/execution-history.json)。未改目标、imports、心跳、验证政策或资源限额。生产周期契约、消费者/预算和五根义务不变；旧127与 Gaussian 历史不覆盖。

静态支线下一有限接口是：把原 j/h 两个完整实际平方范数分别接入各自 mS+O(1) 定量预算，再连接原 C_R 和正分母；不以残差三角不等式替代两条独立渐近。动态主轨继续按 #192/#194 和 Ξ 的原合同推进。本次不是独立同行评审、原创性确认或完整论文 Lean 认证。
