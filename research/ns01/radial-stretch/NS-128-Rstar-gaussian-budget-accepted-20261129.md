# NS-128：实际 R_* 的 Gaussian L² 归属与精确固定预算

2026-11-29（Asia/Shanghai）。起始 main：c831f3f26de3b011cbca49c92b20fab2f307c0c4（PR #103）。接续[实际混合导数与 U_r 包络](NS-128-P03-mixed-Ur-accepted-20261129.md)，使用与该冻结目标逐字相同的实际函数
\[
R_*(z)=e^{1/4-z^2}\bigl[12(1+z^2)+8(1+z^2)^3\bigr],\qquad z\in\mathbb R.
\]
本项是论文[轴对称流涡量伸展的对数锐性与相位恢复障碍 v0.2](manuscript-v0.2-20261129.md) 的有限形式化补充，不替换原稿。

## 精确主张、量词与测度

所有积分均在整实轴 Lebesgue volume 下进行，不含角向 2π 因子。冻结目标无新增数学前件，断言
\[
\forall z\in\mathbb R,\quad R_*(z)>0,\qquad R_*\in L^2(\mathbb R),
\]
\[
R_*^2\in L^1(\mathbb R),\qquad
\int_{\mathbb R}R_*(z)^2\,dz
=\frac{169747}{64}e^{1/2}\sqrt{\pi/2}>0.\tag{1}
\]
R_* 是固定包络；它及 (1) 的常数均不依赖 δ、ε、ℓ、S 或径向参数 r。这里的 R_* 不是截断半径，也不是 Ξ 主轨中的对象。Lean 明确检查 `MemLp R 2 volume`、实际平方函数的 `Integrable`、精确等式及严格正性；没有把抽象自由函数的 Gaussian 界作为前件。

## 独立代数复算

令 t=z²，原定义中的多项式展开为
\[
12(1+t)+8(1+t)^3=20+36t+24t^2+8t^3.
\]
因此
\[
R_*^2=e^{1/2}e^{-2z^2}
(400+1440z^2+2256z^4+2048z^6+1152z^8+384z^{10}+64z^{12}).\tag{2}
\]
指数平方产生 e^(1/2) 和 e^(−2z²)，不能保留单次指数 e^(1/4−z²)。在精确有理数复算中，先独立作多项式卷积，再由 I_(2k+2)/I_(2k)=(2k+1)/4 生成偶矩，未将预期系数作为计算输入。

| 单项式次数 | 平方展开系数 | I_n/I_0 | 对总系数的贡献 |
| --- | --- | --- | --- |
| 0 | 400 | 1 | 400 |
| 2 | 1440 | 1/4 | 360 |
| 4 | 2256 | 3/16 | 423 |
| 6 | 2048 | 15/64 | 480 |
| 8 | 1152 | 105/256 | 945/2 |
| 10 | 384 | 945/1024 | 2835/8 |
| 12 | 64 | 10395/4096 | 10395/64 |

七项之和为 169747/64。复算记录只作为辅助证据；形式证明另行检查 (2)、可积性、矩递推和最终等式。未发现需要修改上一轮 R_* 定义的错误；(1) 是本轮新增的精确预算。

## 形式证明的实际依赖

令 I_n=∫z^n exp(−2z²) dz。候选先从锁定 mathlib 的 `integrable_rpow_mul_exp_neg_mul_sq` 证明每个自然数 n 的单项式 Gaussian 绝对可积，再实际求导
\[
\frac{d}{dz}\bigl(z^{n+1}e^{-2z^2}\bigr)
=(n+1)z^ne^{-2z^2}-4z^{n+2}e^{-2z^2}.
\]
原函数和导数均可积后，使用 `integral_eq_zero_of_hasDerivAt_of_integrable`，得到 4I_(n+2)=(n+1)I_n。`integral_gaussian 2` 给出 I_0=√(π/2)，递推直到 I_12。

七个单项式的可积性逐项建立后，才使用积分线性；实际函数恒等式 (2) 同时给出 R_*² 可积和 (1)。R_* 的连续性提供可测性，再用 `memLp_two_iff_integrable_sq` 得到 L² 归属。正性由原函数及 π>0 证明。候选包含矩递推的完整证明，未将[早先 D_*](NS-128-gaussian-D647-accepted-20261129.md) 或 [H/BV_*](NS-128-gaussian-H-BV-budgets-accepted-20261129.md) 的任务 ID 当作 Lean 导入。

## 核验边界与未结义务

证据类型为内部 AI 数学推导、独立精确有理数复算与隔离 Lean 核验；不是独立同行评审、原创性确认、整篇论文或完整 NS-128/129 的 Lean 认证。本次不绑定 `Lp.toLp` 范数 API。

本项给上一轮 |U_r(r,z)|≤rR_*(z) 的实际包络补上尺度无关的平方预算。跨工作区使用时仍须核对原 q、Y、U 与测度身份；本冻结目标只验收上述实际 R_*，没有将上一轮整个角积分定理重新组合成一个新证书。

P03 径向截断后的全空间光滑性、轴正则、Schwartz 衰减、Ω_z 非零性，P02 全类估计，五项实际残差、两个独立 mS+O(1) 平方范数及完整 T 的组合形式验收仍开放。保持原三类 minimax、全部 η/ε 量词、静态对象类、同记录反射/平移、固定 ε 下能量不统一，以及 NS-127 历史证书的版本边界。[FREEZE](FREEZE.md) 及旧文中的 Gaussian 依赖阻塞属于各自当时状态；实际依赖已按后续修复记录推进，本项仅在下列实际 import 和当前 verifier 范围内成立，不改写旧回执。

下一有限任务：冻结并形式核验实际径向截断 Gaussian 子午场的轴端光滑性及轴向导数非零性，显式保留 cutoff 前件和全空间场定义。不能由正的 R_* 预算推断实际 Ω_z 非零，更不能据此结清完整伸展或生产债务。并发 Ξ 主轨与 CloudLab 迁移保持。

## 当前正式验收与产物回读

实际结果为 `verified-lemma/current=true`，`acceptance_committed=true`。冻结目标的全部五项结论在同一工作区通过。Cloud 工具本轮返回 Session terminated，实际操作经连接同一已部署 broker 的本地 MCP 完成；不冒称 Cloud 调用成功。候选只在隔离 worker 执行，未在普通宿主进程执行 Lean。

- Research：`NS_INTERACTION_DEV_V01`；head：`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；contract：`4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`。
- Workspace：`ws_b2fec798e23a49ce8b5d0da81d6cc4e1`；prepare：`lean_3a546018bad84ed6ac6002a047992a39`。
- Revision：`5fdd075011d6e8f24f6b94a75b027b49648b90a3df514dfcedc6dea386dcc00e`；target digest：`28748dcac9897ce45ef7350172c3cb804fe0fc24bfd27df44cecf6eb74b3ac0d`。
- Explore：`lean_ad9d728174f64b8ca4b1f5e8435ceaa5`，exploration-compiled；Formal：`lean_da890a6fedc14cbcae7dd254b32c3229`；attempt：`attempt_ec927cd159244dc08b1ed20504feb1ed`。
- 实际公理依赖：`Classical.choice`, `Quot.sound`, `propext`，无 sorryAx。这是实际依赖，不是允许列表。
- Verifier：`79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5`；Lean 4.36.0，mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
- 编译策略 `032088dc21e9f501cd01ac7aeace52214326169673bb9efa532c78862c1ec082` 与已有执行／核验边界保持；本轮无运行时、import cache 或验收策略修改。
- Acceptance evidence identity：`0fc591800dcda63ed3d0aed08ac15571b2d525274c91b6592e07e0b9b41cf8e7`。

| 实际正式阶段 | exit | wall 秒 | user CPU 秒 |
| --- | --- | --- | --- |
| candidate-build | 0 | 40.446495 | 24.890625 |
| candidate-kernel-recheck | 0 | 51.451526 | 4.203125 |
| candidate-data-extract-untrusted | 0 | 6.794034 | 4.140625 |
| independent-environment-audit | 0 | 36.91499 | 15.1875 |
| trusted-artifact-kernel-recheck | 0 | 49.981776 | 3.828125 |

本次正式任务 wall=199.9369999999999 秒、user CPU=52.25 秒；不代表全部研发成本，parent CPU 和模型 token 成本未知。

[Candidate.lean](lean/NS128-Rstar-gaussian-budget-accepted-20261129/Candidate.lean) SHA-256：`7a5ffc3e588bdb7c246e93888fe86c94da790ef15f468705ec77f913de746180`；[FrozenBase.lean](lean/NS128-Rstar-gaussian-budget-accepted-20261129/FrozenBase.lean)：`b3f8afbf707887931d48d7dab3efbc97a9214be1a78a9257fe9467b05079acb8`。两份实际源码、[内核重放日志](lean/NS128-Rstar-gaussian-budget-accepted-20261129/trusted-artifact-kernel-recheck.log)及环境审计日志均经实际 MCP 读取、解码并重算完整字节摘要，见[产物核对](lean/NS128-Rstar-gaussian-budget-accepted-20261129/artifact-hash-checks.json)和[源码一致性](lean/NS128-Rstar-gaussian-budget-accepted-20261129/source-identity-checks.json)。冻结源码与准备阶段字节相同，候选与保存的修订相同；R_* 定义与 PR #103 实际冻结源码逐字相同。[正式回读摘录](lean/NS128-Rstar-gaussian-budget-accepted-20261129/formal-readback.json)及[阶段索引](lean/NS128-Rstar-gaussian-budget-accepted-20261129/attempts-readback.json)保留实际身份与范围，删除原始 OS 标识，不冒充原始 receipt 字节；可信 imports 沿用已安装版本，没有重新核验全部 mathlib 或声明最小依赖图。

## 探索修正、自审与整合

首轮源文本重复了 `proof_body` 包装器自动加入的 `by`，未编译证明内容；修订2删除重复开头。第二次编译在函数加法与点态加法的积分重写处失败；修订3为五个部分和的可积性显式写出点态函数类型后通过。冻结目标、R_* 定义及 169747/64 均未改变。两个失败及成本保留，见[探索历史](lean/NS128-Rstar-gaussian-budget-accepted-20261129/history-readback.json)；它们不构成数学反例。另有一次在准备完成前请求产物未取到文件，完成后才重读，不属于新增证明尝试。

[复核说明](lean/NS128-Rstar-gaussian-budget-accepted-20261129/self-audit.md)分别检查符号、测度、尺度、实际源身份、可积性和范围；[精确有理数记录](lean/NS128-Rstar-gaussian-budget-accepted-20261129/exact-rational-check.json)附[复算方法](lean/NS128-Rstar-gaussian-budget-accepted-20261129/exact-rational-check.py)。未发现本项实际 R_* 定义需要数学更正。

整合基准 main：`dbcb1bb520f89ed186653b53a2db1ba2832a39d2`，保留其全部 Ξ、CloudLab 和既有数学工件；STATUS 仅向 NS-01 原行追加结果。state/contract/frontier 在实际 MCP 回读中同 head；生产 consumers、payments、verified results 仍为空，五根未单独认证，consumer binding 未建立、debt_settlement=false。
