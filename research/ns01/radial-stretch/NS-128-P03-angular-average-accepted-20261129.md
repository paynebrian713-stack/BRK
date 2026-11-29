# NS-128 / P03：实际角平均的二阶求导交换与核心包络

2026-11-29（Asia/Shanghai）。起始 main 为 `e97ac893da25b9fd7ca2b909bd6c6c7bb56281a0`（PR #98），接续[实际核二阶余项](NS-128-P03-command-budget-readback-20261129.md)及[论文 v0.2](manuscript-v0.2-20261129.md) §2。本工件只处理原实际角平均与其核心轴向二阶导数，不改论文的量词或范畴。

**验收结果：实际权重、真实二阶导数交换及核心两条包络同时正式通过，`verified-lemma/current=true`。**

## 精确陈述

固定实际函数
\[
q(s,z)=\operatorname{Re}\exp((s+iz)^2),\qquad F(s,z)=\operatorname{iteratedDeriv}_z^2q(s,z),
\]
\[
Y(r,z)=\frac2\pi\int_0^\pi \sin^2\theta\,q(r\cos\theta,z)\,d\theta,
\qquad V(r,z)=-\operatorname{iteratedDeriv}_z^2Y(r,z),
\]
\[
H(z)=(2-4z^2)e^{-z^2},\quad p(z)=\tfrac14+z^2,
\]
\[
V_*(z)=e^{1/4-z^2}(2+4p(z)),\qquad
D_*(z)=\tfrac12e^{1/4-z^2}(12+48p(z)+16p(z)^2).
\]
没有把 V、F 或概率测度留作任意未绑定对象。新的冻结命题同时给出：

1. 对所有实 θ，实际权重 \(w(\theta)=(2/\pi)\sin^2\theta\ge0\)，且 \(\int_0^\pi w=1\)。
2. 对所有实 r,z（不限核心），实际二阶导数交换成立：
   \[
   \operatorname{iteratedDeriv}_z^2Y(r,z)
   =\frac2\pi\int_0^\pi\sin^2\theta\,F(r\cos\theta,z)\,d\theta.
   \]
3. 对所有实 r,z，若 \(0\le r\le1/2\)，则
   \[
   |V(r,z)-H(z)|\le r^2D_*(z),\qquad |V(r,z)|\le V_*(z).
   \]

轴向变量 z 没有有界区间限制，包含正负值；核心包含 r=0 和 r=1/2。未增加光滑性、积分可交换、核包络或目标不等式作为前件。精确 Lean 输入见 [target.json](lean/NS128-P03-angular-average-accepted-20261129/target.json)。

## 推导与严格复核

原实际核证明在本条验证链中重新编译并调用，覆盖 \(F(0,z)=-H(z)\)、实际导数链及 \(|F(s,z)-F(0,z)|\le s^2D_*(z)\)、\(|F(s,z)|\le V_*(z)\)（\(|s|\le1/2\)）。此前 task ID 只提供来源，不冒充 Lean 定理引用。核源码来自 PR #98 的 `231743df958594b5f899ee6582134d25b8bd0e3763a262c56c937579ba1198b6` 版本；本条候选把它与角平均证明组合成一个封闭目标。

求导交换使用固定版本 mathlib 的 `intervalIntegral.hasFDerivAt_integral_of_contDiffOn` 两次。先证明实际 \(\sin^2\theta\,q(r\cos\theta,z)\) 与其一阶 z 导数对 (z,θ) 联合 C¹；实际复 exp、多项式、实嵌入及实部均逐项经光滑映射组合。有限闭区间 [0,π] 提供 θ 方向的紧性与有限测度；没有把整个实 z 轴错误地当作紧集。先得到 Y′ 的真实积分式，再对该式求导，经实际 `deriv`/`iteratedDeriv` 规则得到 Y″。没有仅认证任意测度的抽象平均引理。

正权总质量由真实 \(\int_0^\pi\sin^2\theta\,d\theta=\pi/2\) 及 π>0 计算，外因子为 2/π。记 \(s=r\cos\theta\)。在原核心内，\(|s|\le r\le1/2\)、\(s^2\le r^2\)，D_*≥0，因此实际核余项经该正权平均后保持原 r²D_* 常数。这里没有额外追求更小的角矩系数，也未改原消费者。

符号核对不可省略：F(0,z)=−H，而 V=−Y″，所以
\[
V-H=-\int_0^\pi w(\theta)\,[F(r\cos\theta,z)-F(0,z)]\,d\theta.
\]
两个负号在这一式中均保留。积分差的线性化先证明实际连续 integrands 的区间可积性；范数界使用实际非负 w，不能把带符号权误作概率权。

原 y=ρY 的核心取 ρ=1，故解析上上述 V 与原核心 −y_zz 一致。新冻结目标显式定义的是 Y 及 −Y_zz，未把整个 cutoff 场、环带导数、调和性或轴正则整体升级为已形式认证。

## 实际证据、失败与依赖版本

- Research：`NS_INTERACTION_DEV_V01`；head：`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；contract：`4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`。
- Workspace：`ws_55fc666d58094dadab4ea7db543a1e8d`；target digest：`a0792dd09b3bc1b31dd5c15c323259b4cfc734c71252c93b0cce26b5336f469f`。
- 最终 revision：`9bb75fdb26caf55c46b545aed28768ab02364ef10fd7c91155a1470c379466d8`。
- Formal：`lean_5a457e1af9b347fd8ab5d4292f4e789b`；attempt：`attempt_06f0ada98c154319aa6229a24f2cb406`，`acceptance_committed=true`、`current=true`。
- 实际公理依赖：`Classical.choice`、`Quot.sound`、`propext`；不是只列允许公理。实际 scope 为独立数学命题，不替换任何已有消费者/债务。
- 数学 verifier：`79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5`；新增编译策略仍为 `032088dc21e9f501cd01ac7aeace52214326169673bb9efa532c78862c1ec082`。
- acceptance evidence identity：`27b3b5b6e5ffe2fde8ff6d8267a02a71058ac2c09460f154a52105a915e61ae1`。

| 实际阶段 | exit | wall 秒 | user CPU 秒 |
| --- | --- | --- | --- |
| candidate-build | 0 | 36.526146 | 29.984375 |
| candidate-kernel-recheck | 0 | 38.403437 | 4.21875 |
| candidate-data-extract-untrusted | 0 | 2.913465 | 1.328125 |
| independent-environment-audit | 0 | 27.019654 | 12.734375 |
| trusted-artifact-kernel-recheck | 0 | 38.950641 | 4.671875 |

本 Formal attempt 的验证 wall 为 156.125 秒、user CPU 为 52.9375 秒；不包含此前准备、探索、缓存和模型推导总成本。parent CPU/模型 token 成本未知。

[Candidate.lean](lean/NS128-P03-angular-average-accepted-20261129/Candidate.lean) 的 SHA-256 为 `255e7b8b903877f836b53705d135ca5f0c5ed854843dc97d506207690b8f59dc`；[FrozenBase.lean](lean/NS128-P03-angular-average-accepted-20261129/FrozenBase.lean) 为 `acf0299b2984c8b165ab8133389282d13c4132f65889c2d6a2ab01c7d4867c83`。源码、实际冻结 term 及[可信产物内核重放日志](lean/NS128-P03-angular-average-accepted-20261129/trusted-artifact-kernel-recheck.log)均经 MCP 实际读取并独立重算字节摘要。见[源码一致性检查](lean/NS128-P03-angular-average-accepted-20261129/source-identity-checks.json)、[产物摘要](lean/NS128-P03-angular-average-accepted-20261129/artifact-hash-checks.json)、[正式回读摘录](lean/NS128-P03-angular-average-accepted-20261129/formal-readback.json)与[实际阶段/产物索引](lean/NS128-P03-angular-average-accepted-20261129/attempts-readback.json)。

五阶段包含候选模块重放、纯表达式提取、固定程序中的独立环境重建、冻结目标匹配、实际公理审计及可信重建产物重放；依赖固定可信导入，没有重新核验全部 mathlib，也不声称得到了最小依赖图。公开 JSON 是去除原始 OS 身份标识的摘录，不冒充原始 receipt 字节。

云端连接先返回 429，本地原 broker 也未在线。通过既有受控入口恢复同一部署后，使用实际本地 MCP 调用进行恢复、提交与读取；这不是云端调用，也没有通过宿主 Lean 直接编译候选。所有候选执行仍在原 AppContainer 中，形式接受仍经过原五个独立阶段。原阶段/尝试时间、CPU、8 GiB 内存及有限 2,000,000 command heartbeats 均保持。

新依赖 `Mathlib.Analysis.Calculus.ParametricIntervalIntegral` 原无预编译缓存；使用固定 Lean 4.36.0 / mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` 的官方 cache get 补齐两份缓存，下载/解包 wall 84.563 秒。十一份数学核心源码、工具链/manifest、既有 Gaussian 模块、策略及核心研究账本摘要前后相同。见[依赖修复摘录](lean/NS128-P03-angular-average-accepted-20261129/cache-restoration.json)。未执行 lake update、后备候选宿主编译或额度重置。

修订1、3、4、5的实际编译错误依次涉及积分定理命名、实/复光滑映射、类型类实例透明度与默认测度推断，均已读取原日志后修正。修订2保存后在执行前改正括号；未运行，不算一次执行失败。修订6 Explore 实际 `exploration-compiled`，随后同一 revision 进入 Formal；所有失败和用量保留。详见[探索顺序](lean/NS128-P03-angular-average-accepted-20261129/exploration-history.json)及规范化失败日志。没有将失败搜索记为反例，也没有靠添加假设通过目标。

## 范围与下一项

本项只支付实际角平均的 z 求导交换及上述核心 V 包络。U_r 的 R_* 包络、完整 cutoff 场的形式绑定、L5 调和恒等式、完整轴正则和 Ω_z 非零仍未由本证书覆盖；五项实际残差、两个各自 mS+O(1) 平方范数、完整 T 及 NS-128/129 的组合验收继续开放。原三类 minimax、全部 η/ε 量词、同记录反射/平移、静态范畴与物理预算边界均保持。

生产契约仍为周期光滑瞬时场；该独立实际函数引理不自动绑定生产消费者、支付或全 NS 历史。生产 verified results、consumers、payments 仍为空，五根义务未单独认证，`debt_settlement=false`。较旧证书按各自 fingerprint 解释，不因本次缓存补齐或 Git 合并自动升级。

下一有限数学目标：对实际 q_sz 证明中心值零及 \(|q_{sz}(s,z)|\le |s|R_*(z)\)，再对实际角平均的混合导数作交换，得到核心 \(|U_r|\le rR_*\)。继续保留并发 Ξ 的当前主轨；不推进动态 NS-156。本记录是内部解析与 BRK 有限形式核验，不宣称独立同行评审、原创性确认或完整 Lean 认证。

整合基准与并发保留：`002603fa379727ff5b036a2772a99e889c74c0f8`；保留并发 Ξ v0.34 的全部工件和消费者，只在 NS-01/BRK-01 行追加本次证据。
