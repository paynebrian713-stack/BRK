# NS-128 / P03：实际混合导数与核心 U_r 包络

2026-11-29（Asia/Shanghai）。起始 main：`a1be22ee09ead0b00531e4526768b6a46a8650db`。接续 [实际角平均证书](NS-128-P03-angular-average-accepted-20261129.md)（PR #100）及 [论文 v0.2](manuscript-v0.2-20261129.md) §2。

**实际验收：全部五组结论在同一冻结目标内正式通过，`verified-lemma/current=true`。**

## 精确对象与量词

使用原实际函数
\[
q(s,z)=\operatorname{Re}\exp((s+iz)^2),\quad
B(s,z)=\operatorname{deriv}_z q(s,z),\quad
Q(s,z)=\operatorname{deriv}_s B(s,z),
\]
\[
R_*(z)=e^{1/4-z^2}\bigl[12(1+z^2)+8(1+z^2)^3\bigr],
\]
\[
Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)\,d\theta,
\qquad U(r,z)=-\operatorname{deriv}_zY(r,z).
\]
冻结目标同时证明：

- 全部实 s,z 上，两种实际混合导数次序相等：\(\partial_z\partial_s q(s,z)=Q(s,z)\)。此处 Q 按 \(\partial_s\partial_z q\) 定义，没有口头交换次序。
- 全部实 z 上，\(Q(0,z)=0\)。
- 全部实 s,z，若 \(|s|\le1/2\)，则实际 \(|\partial_sQ(s,z)|\le R_*(z)\) 且 \(|Q(s,z)|\le |s|R_*(z)\)。包含负 s、s=0 及全部正负 z。
- 全部实 r,z 上，实际混合角平均恒等式
  \[
  U_r(r,z)=-\frac2\pi\int_0^\pi\sin^2\theta\cos\theta\,Q(r\cos\theta,z)\,d\theta.
  \]
- 全部实 r,z，若 \(0\le r\le1/2\)，则 \(|U_r(r,z)|\le rR_*(z)\)。包含轴端和两个端点，不添加 z 的有界区间前件。

每个导数都是 Lean 的实际 `deriv`，U_r 按实际 \(r\mapsto U(r,z)\) 的导数定义。没有把 Q、U_r、混合次序相等、光滑性或包络留作假设。精确输入见 [target.json](lean/NS128-P03-mixed-Ur-accepted-20261129/target.json)。

## 解析推导与复核

令 E(w)=exp(w²)，P₁=2wE，P₂=(2+4w²)E，P₃=(12w+8w³)E。直接证明其实际复导数链后，实参数链式法则给
\[
B=\operatorname{Re}(iP_1),\quad Q=\operatorname{Re}(iP_2),\quad Q_s=\operatorname{Re}(iP_3).
\]
反向求导次序另行从 q_s=Re P₁ 求得相同的 Re(iP₂)，故不是未支付的一般 Schwarz 交换假设。轴上 E(iz)=exp(−z²) 为实数，P₂(iz) 为实数，故 Q(0,z)=0。这里恰有一个 z 导数，乘一个 i；不会沿用前一 q_zz 目标中的 i²=−1 而误加负号。

在 |s|≤1/2，设 a=1+z²，利用
\[
\|s+iz\|^2=s^2+z^2\le\tfrac14+z^2\le a^2,
\qquad \|e^{(s+iz)^2}\|\le e^{1/4-z^2},
\]
得到实际第三导数的界
\[
|Q_s(s,z)|\le(12a+8a^3)e^{1/4-z^2}=R_*(z).
\]
Q 的线性余项沿 t↦st（0≤t≤1）使用实际均值估计。路径仍处于原区间，路径导数界为 |s|R_*，且初值 Q(0,z)=0，所以 |Q(s,z)|≤|s|R_*。该参数化统一处理正负 s，没有引入 s>0 或除以 s 的步骤。

首先对原 q 角平均求一次 z 导数，得到 Y_z 的实际积分。再对 \(\sin^2\theta B(r\cos\theta,z)\) 证明 (r,θ) 联合 C¹，应用紧 θ 区间上的参数积分定理；径向链式法则产生必须保留的 cosθ，U=−Y_z 产生必须保留的外负号。所有光滑性在候选内从实际复 exp、多项式、实嵌入与实部映射证明；不是只对任意概率平均写条件性引理。

最后使用原实际正权 \(w=(2/\pi)\sin^2\theta\)、\(\int_0^\pi w=1\)，以及 |cosθ|≤1、|r cosθ|≤r，得到原 rR_* 常数。不改进为额外角矩常数，也不改变原静态消费者。原 cutoff y=ρY 在核心 ρ=1，故解析上此 U 与原核心 −y_z 一致；新的冻结目标没有一并认证完整 cutoff 场。

## 实际证据、版本与失败记录

- Research：`NS_INTERACTION_DEV_V01`；head：`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；contract：`4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`。
- Workspace：`ws_dc8c3b99009c42f398eaf528756ff2ce`；target digest：`2b56ed266a5bc73ddbc0fb47301046d09264d760dcf323dd330ea8578533476e`。
- 最终 revision：`78d78af4da22f3e717375a8cf3fbabacb03be52eb5755787431b8afa5149d816`。
- Formal：`lean_9321663fd32e47569048b310dd0787f5`；attempt：`attempt_40fa722a23e84969a6207a43beb1dfdd`；`acceptance_committed=true`、`current=true`、`debt_settlement=false`。
- 实际公理依赖：`Classical.choice`, `Quot.sound`, `propext`。这是实际依赖，不是允许列表。
- verifier：`79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5`；编译策略仍为 `032088dc21e9f501cd01ac7aeace52214326169673bb9efa532c78862c1ec082`。
- acceptance evidence identity：`9b59d16deab068720d87c49a36c81affecd54746f41fb7a82cfca5a819b05d3f`。

| 实际阶段 | exit | wall 秒 | user CPU 秒 |
| --- | --- | --- | --- |
| candidate-build | 0 | 53.830165 | 45.859375 |
| candidate-kernel-recheck | 0 | 41.529532 | 4.390625 |
| candidate-data-extract-untrusted | 0 | 3.677211 | 1.8125 |
| independent-environment-audit | 0 | 27.820285 | 12.21875 |
| trusted-artifact-kernel-recheck | 0 | 44.678055 | 4.453125 |

这次 Formal 的验证 wall=183.54700000000048 秒、user CPU=68.734375 秒，不代表全部研发成本；parent CPU、模型 token 成本未知。

[Candidate.lean](lean/NS128-P03-mixed-Ur-accepted-20261129/Candidate.lean) 的 SHA-256 为 `314c93600e9363a46a5c6ab3a127f49b7f5014596c6bf9b967e03aa7c697af7a`；[FrozenBase.lean](lean/NS128-P03-mixed-Ur-accepted-20261129/FrozenBase.lean) 为 `e6f0853a51e5595e5823a29623af79ce81a333a9c23a8107743d654de28c31ac`。[重放日志](lean/NS128-P03-mixed-Ur-accepted-20261129/trusted-artifact-kernel-recheck.log)连同两份源码均已通过实际 MCP 读取并独立重算完整字节摘要，见[产物核对](lean/NS128-P03-mixed-Ur-accepted-20261129/artifact-hash-checks.json)和[源码一致性](lean/NS128-P03-mixed-Ur-accepted-20261129/source-identity-checks.json)。[正式回读摘录](lean/NS128-P03-mixed-Ur-accepted-20261129/formal-readback.json)与[阶段/产物索引](lean/NS128-P03-mixed-Ur-accepted-20261129/attempts-readback.json)保留实际身份与范围。摘录删除原始 OS 身份标识，不冒充原始 receipt 字节；没有重新核验全部 mathlib 或声明最小依赖图。

首个输入因 `|s|*R` 连写而解析失败，原工作区没有形成经内核冻结的目标。补空格后建立新工作区，保留原失败及其计费；没有修改原失败记录或增加数学前件。旧工作区内保存的候选从未执行。新工作区修订1的实/复参数推断和链式法则单位因子写法未通过编译；修订2补了参数类型，仍漏掉一处乘一简化；修订3补齐后 Explore 通过，再以同一修订执行 Formal。六个较大的局部证明导出为辅助引理，资源保护保持。全部实际探索的状态、错误与成本见[历史摘录](lean/NS128-P03-mixed-Ur-accepted-20261129/history-readback.json)，不把解析失败或证明搜索失败作为数学反例。

本轮云端读取返回 `Session terminated`；实际恢复、提交、验收和产物读取通过同一部署的本地 MCP 完成，不冒充云端调用。没有在普通宿主进程编译候选，没有改 SDK、服务代码、验收政策或资源限额。AppContainer、原五阶段独立验收、阶段 90 秒 wall/60 秒 user CPU、尝试 240 秒/180 秒、8 GiB 与有限 2,000,000 command heartbeats 保持。实际形式范围为独立数学命题，不替换现有消费者/债务。

## 未结义务与接续

本项只覆盖以上实际 q 混合导数、角平均交换和核心 U_r 界。R_* 的具体 L²/范数预算尚未由本证书覆盖；完整 cutoff/环带导数、L5 调和恒等式、完整五维轴正则与 Ω_z 非零仍开放。五项实际残差、两个分别 mS+O(1) 的平方范数、完整 T 与 NS-128/129 的组合形式验收继续开放。

原三类 minimax、全部 η/ε 量词、静态范畴、同记录反射/平移与物理预算边界保持。生产契约仍为周期光滑瞬时场，消费者、支付、verified results 为空，五根未单独认证；该独立实际函数命题不构成动态 NS 或根债务结算。NS-127 和其余历史证书保留各自版本边界，不自动升级。

下一有限目标：绑定实际 R_* 的 Gaussian L² 归属与固定预算，再推进完整 cutoff 场的调和、轴正则及非零性；不重复已有抽象包络，不切换动态 NS-156。证据为内部解析与 BRK 有限形式核验，不宣称独立同行评审、原创性确认或完整 Lean 认证。

整合基准及并发保留：`a1be22ee09ead0b00531e4526768b6a46a8650db`；保留并发 Ξ v0.34、BRK CloudLab 预检及其他既有工件，本轮只在 NS-01 行追加本项结果。
