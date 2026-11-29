# NS-128 / P03：原物理权重下的有限正平方积分

2026-11-30（Asia/Shanghai）。起始 main：f0154b83e0be53268b5d635fb135d31ead0d738b（PR #113）。接续[实际轴向衰减与 Ω_z 负点](NS-128-P03-axial-decay-nonzero-accepted-20261130.md)，连接[原环带非零性解析证明](NS-128-P03-annulus-nonzero-analytic-20261129.md)的连续性、支配与物理范数步骤。原[论文 v0.2](manuscript-v0.2-20261129.md)及已发布回执保留原样。

本轮原 Ω_z 的联合连续性、环带外消失、Gaussian 支配及物理加权平方积分的有限严格正性已在同一冻结目标内获得 Linux 当前证书。

## 原对象、测度与冻结量词

保留原核及角平均
\[
q(s,z)=\operatorname{Re}e^{(s+iz)^2},\qquad
Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)\,d\theta,
\]
以及实际算子 L₅f=f_rr+3f_r/r+f_zz、y=ρY、Ω=−L₅y。对任意原实偶 C∞ cutoff ρ，ρ=1 于 |r|≤1、ρ=0 于 |r|≥2，令
\[
D(r,z)=\operatorname{deriv}(\Omega(r,\cdot))(z),\qquad
W(r,z)=\begin{cases}rD(r,z)^2,&r>0,\\0,&r\le0.\end{cases}
\]
D 是原 Ω 的实际轴向导数；W 的零延拓只指定积分域，未把 r=0 的除零值用作 Ω 的物理轴值。

冻结目标同时要求：

1. D 在开半平面 r>0 上联合连续。
2. r>0 且 r<1 或 r>2 时，D(r,z)=0。
3. 存在从固定 ρ 得到的有限 C≥0，对 1≤r≤2、全部实 z 有
\[
|D(r,z)|\le C(1+z^2)e^{4-z^2}.\tag{1}
\]
4. W 在 ℝ×ℝ 的实际 Lebesgue 乘积测度上可积，且
\[
0<\int_{\mathbb R^2}W(r,z)\,d(r,z)
=\int_{r>0}\!\int_{\mathbb R}|\Omega_z(r,z)|^2\,r\,dz\,dr<\infty.\tag{2}
\]

(2) 以平方函数乘权 r 的零延拓积分编码原物理 L² 平方范数。其有限性由实际 Integrable 支付，不依赖 Lean 对不可积函数的默认积分值。没有引入五维 r³ 权重或额外 2π；这里不另作 `Lp.toLp` 范数 API 与 `withDensity` 转换定理的验收声明。

原 C∞、偶性、内恒1／外恒0前件完整保留，没有新增单调、非负、待证支配或非零性条件。N=↑(⊤:ℕ∞):WithTop ℕ∞ 表示 C∞，不是解析阶 ω。C 允许依赖一次固定 ρ；不宣称跨 cutoff 的统一预算。构造与积分不含 δ、ε、ℓ、S、σ，也不是 NS 时间轨道。

## 联合连续性与环带外消失

实际导数公式给
\[
D=-\bigl(\rho''+3\rho'/r\bigr)J-2\rho'K,
\quad J=Y_z,
\quad K=\frac2\pi\int_0^\pi\sin^2\theta\cos\theta\,q_{sz}(r\cos\theta,z)\,d\theta.
\]
J、K 的被积函数在参数与有限角区间上联合连续（候选以 ContDiff 0 验证），实际参数积分定理给 J、K 联合连续。ρ 的真实一、二阶导数连续，1/r 在 r>0 连续，所以原 D 联合连续。

在 0<r<1 或 r>2，原 cutoff 在 r 的邻域恒定。局部函数相等使真实一、二阶导数均为零，代入上述真实 D 公式得到消失。W 在正半平面由连续函数相乘得到；r≤0 的每一点都有 r<1 的邻域，那里 W 恒零，故 W 的零延拓全局连续。没有忽略轴附近的接缝条件。

## Gaussian 支配与平方可积

令 G(z)=(1+z²)e^(4−z²)。在 |s|≤2，直接从原 q 的实际导数和 |sin|、|cos|≤1 得
\[
|q_z(s,z)|\le6G(z),\qquad |q_{sz}(s,z)|\le26G(z).
\]
方便的区间积分范数界保留外因子 (2/π)π=2，给 |J|≤12G、|K|≤52G。由固定闭环带 [1,2] 上连续导数的紧性取得实际有限界 A、B≥0，使 |ρ′|≤A、|ρ″|≤B。此时 1/r≤1，可取
\[
C=12B+140A\ge0,
\]
取得 (1)。这些常数仅支付本轮有限性，不更改原 P03 锐包络或固定预算；原解析上界 (81/32)Cρ²e⁸√(π/2) 仍按其原证据层级保留。

实际恒等式
\[
G(z)^2=e^8(1+2z^2+z^4)e^{-2z^2}
\]
把轴向可积性化成三个实际 Gaussian 单项式积分。径向取 \(b(r)=2C^2\mathbf1_{[1,2]}(r)\)。环带内 r≤2、环带外 D 消失，故
\[
0\le W(r,z)\le b(r)G(z)^2.
\]
b 在真实径向 Lebesgue 测度上可积，G² 在真实轴向 Lebesgue 测度上可积；实际乘积空间定理给支配函数可积。W 的联合连续性给可测性，实际 Integrable 比较定理据此证明 W 可积。

## 严格正性来自原函数

本条证明完整重编译原调和性、cutoff 正点、轴向衰减和均值定理，得到同一 ρ 的 r_*>0 与实际 D(r_*,z_*)<0。于是 W(r_*,z_*)>0。W 全局连续且非负，Lebesgue 乘积测度对非空开集严格为正；实际积分正性定理据此给 (2) 的严格左界。这里使用原 D 的非零点，未将正包络的正范数当作原场非零。

## 复算与实际证据

[独立有理系数复算](lean/NS128-physical-l2-20261130/independent-l2-audit.json)核对 6、26 包络余量，12、52 与 140 的组合，G² 的1、2、1系数，以及物理径向权 r；辅助复算不是形式证书或外部同行评审。

当前工作区 `ws_5e46a4b6c63b457696010a459f15afed`，revision `53d3cea42098bb1dc670bce422c9718b3c556ff0160e992b29c8498d3c79d407`；
target digest `4bb2ef7eae07e233e72610b05df49a312808660cd26263768a66d0f174d9ca89`。
Formal 任务 `lean_6dbb9111ec334e7f8616091877cc21e8`，attempt `attempt_b88ef9ef1ab84a148116f1a92d9f9290`：**verified-lemma / current=true**，
五阶段均 exit 0，acceptance_committed=true；实际公理为 `Classical.choice`, `Quot.sound`, `propext`，无 sorryAx。
本正式任务 wall 118.977 秒、user CPU 83.465874 秒。

[实际 Candidate](lean/NS128-physical-l2-20261130/Candidate.lean) SHA-256 `311f3eca719738a6ed72b9e225deb14dacc1b2277231c6297b84eb5ee70c10a8`；
[实际 FrozenBase](lean/NS128-physical-l2-20261130/FrozenBase.lean) SHA-256 `dc360bf5fdf69393535189b46046e797a31ffbc57b54a63f8e1cca0dda9fb497`。
[正式回读](lean/NS128-physical-l2-20261130/formal-readback.json)、[分阶段回读](lean/NS128-physical-l2-20261130/attempts-readback.json)、
[全部字节核对](lean/NS128-physical-l2-20261130/artifact-hash-checks.json)、[源码身份检查](lean/NS128-physical-l2-20261130/source-identity-checks.json)、
[独立环境核查](lean/NS128-physical-l2-20261130/independent-environment-audit.log)、[可信内核重放](lean/NS128-physical-l2-20261130/trusted-artifact-kernel-recheck.log)
保存验收范围。Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
沿用可信冻结 imports，不宣称重新核查全部 mathlib 或最小依赖图。

以上只计正式任务；全部探索成本另见历史，parent CPU 与模型 token 成本未知。
证据摘录不冒充原始 receipt 字节；宿主只做字节、哈希与辅助精确算术核对，没有执行候选 Lean。


全部八次探索、准备及正式任务的实际身份、成本与不可变日志索引保留于[完整历史摘录](lean/NS128-physical-l2-20261130/history-readback.json)。编译修正涉及绝对值／乘号词法、函数幂的点态写法、指示函数接口和实数比较目标；完整闭合又触及单阶段总 CPU 上限。两份耗时定位修订中，一份标记缩进失败，另一份有意停止；均未送 Formal。通过通用物理积分提升引理、预先证明真实 J/K/G 性质和显式传递 G 定义与 N≥2 证明压缩闭合后，第八修订通过 Explore，再用同一保存源码独立 Formal。没有将这些已证明的中间事实变为原冻结目标的未支付前件。原数学 term、cutoff 量词、系数、执行政策与限额均不变；无宿主候选 Lean 执行。编译／资源失败不是数学反例，探索耗时输出不代替可信进程测量。

## 未结义务与下一有限目标

本轮只绑定原标量 Ω_z 的物理加权平方积分。下一有限目标是原子午速度的实际散度及 curl 身份（r>0）；轴端的完整笛卡尔光滑提升继续单列，随后再组合五项残差和原两个独立平方范数。新的有限正积分不自动完成这些连接。

完整 NS-128/129、完整 T、两个分别证明的 mS+O(1) 平方范数以及五项生产根义务仍开放。原三类 minimax、全部 η/ε 量词、同记录反射／平移、固定 ε 的能量边界、静态范畴与 NS-127 历史范围保持；不宣称完整 Lean、原创性确认、独立同行评审或 NS 定理。

整合基准 main：c6d2cac949c79dc307a6c58a127728886a7de2a6。仅追加 STATUS 的 NS-01 原行，保留并发 Ξ 和 CloudLab；本轮不选择生产消费者、不结清债务。
