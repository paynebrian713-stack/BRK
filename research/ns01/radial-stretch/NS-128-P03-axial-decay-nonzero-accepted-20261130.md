# NS-128 / P03：实际轴向衰减与 Ω_z 负点

2026-11-30（Asia/Shanghai）。起始 main 为 a5e0650e11f6a1a2b38b0f52fc0dbd90ffcd893a（PR #111）。接续[实际调和与环带 Ω 正点证书](NS-128-P03-harmonic-annulus-accepted-20261130.md)，形式连接[原环带非零性解析说明](NS-128-P03-annulus-nonzero-analytic-20261129.md)中的轴向衰减及均值定理步骤。原[论文 v0.2](manuscript-v0.2-20261129.md)和已发布回执保持原样。

本轮实际轴向衰减、轴向可微性与 Ω_z 负点已在同一冻结目标内获得 Linux 当前证书。

## 原定义与冻结量词

令
\[
q(s,z)=\operatorname{Re}e^{(s+iz)^2},\qquad
Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)\,d\theta,
\]
\[
L_5f=f_{rr}+3f_r/r+f_{zz},\quad y=\rho Y,\quad\Omega=-L_5y.
\]
所有导数均是原函数的实际 `deriv` / `iteratedDeriv 2`，不是自由导数数据。

本轮冻结目标为：

1. 对每个固定实 r，Y(r,z)→0、Yr(r,z)→0（z→+∞）。这是逐 r 的极限，未将其升级成全空间或任意 cutoff 族的一致极限。
2. 对任意原实偶 C∞ cutoff ρ，ρ=1 于 |r|≤1、ρ=0 于 |r|≥2；对每个固定 r>0，原 Ω(r,z)→0，且 Ω(r,·) 在全实轴可微。
3. 对同一任意 ρ，存在 r_*∈[1,2]，满足 ρ′(r_*)<0、r_*ρ″(r_*)+3ρ′(r_*)=0，且
\[
\Omega(r_*,0)\ge-r_*\rho'(r_*)>0.
\]
还存在 Z>0 和 z_*∈(0,Z)，使
\[
\Omega(r_*,Z)<\Omega(r_*,0)/2,
\]
\[
\partial_z\Omega(r_*,z_*)
=\frac{\Omega(r_*,Z)-\Omega(r_*,0)}Z
<-\frac{\Omega(r_*,0)}{2Z}<0.\tag{1}
\]

原 cutoff 前件完整保留，没有加入非负、单调、解析性或待证衰减条件。N=↑(⊤:ℕ∞):WithTop ℕ∞ 表示 C∞，不是解析阶 ω。L₅ 与 Ω 的新断言仅在 r>0 使用，r_*≥1，未在轴端借用实数除零默认值。r_*、Z、z_* 由固定 ρ、q、Y 选择，不依赖 δ、ε、ℓ、S、σ；不宣称跨 cutoff 的统一正点下界或统一负点幅度。

## 原函数的衰减证明

实际 q_s=e^(s²−z²)(2s cos(2sz)−2z sin(2sz))。利用 |sin|、|cos|≤1、|r cosθ|≤|r|，得到有限角积分的方便界
\[
|Y(r,z)|\le2e^{r^2-z^2},\qquad
|Y_r(r,z)|\le4(|r|+|z|)e^{r^2-z^2}.\tag{2}
\]
这里使用实际区间积分的范数界及 (2/π)π=2。系数2、4只用于本轮衰减，不更改此前 P03 包络、固定预算或三类 minimax 中的常数。原解析说明中的较精细正权界仍保持其原证据范围。

当 z≥1，z²≥z，故 e^(r²−z²)≤e^(r²)e^(−z)。于是 (2) 分别由
\[
2e^{r^2}e^{-z},\qquad
4e^{r^2}\bigl(|r|e^{-z}+ze^{-z}\bigr)
\]
支配。使用实际 exp(−z)→0、z exp(−z)→0 和范数夹逼，取得两个原函数的极限。没有以正包络的正范数代替原函数的非零性。

## 真实混合导数与 Ω 的轴向可微性

候选从原核实际求导，证明
\[
q_{sz}=e^{s^2-z^2}\bigl[(4z^2-4s^2-2)\sin(2sz)-8sz\cos(2sz)\bigr].
\]
令 J=Y_z，K=(2/π)∫₀πsin²θ cosθ q_sz(r cosθ,z)dθ。有限角区间上的真实积分求导给 (Y_r)_z=K；联合 C¹ 的积分交换条件在证明中支付。

实际调和性和两次乘积求导在同条证明里重新编译，给
\[
\Omega=-c_\rho Y-2\rho'Y_r,\qquad
\Omega_z=-c_\rho J-2\rho'K,\qquad
c_\rho=\rho''+3\rho'/r.
\]
固定 r>0 时各 cutoff 系数为常数；前述两个实际极限给 Ω→0，实际导数公式给 Ω(r,·) 可微。没有用旧任务 ID 代替可调用的 Lean 定理。

## 同一环带点的均值连接

沿用并完整重证 F(r)=r³ρ′ 的负极小值论证，取得原 r_*、临界 cutoff 关系和 Ω(r_*,0)>0。记 a=Ω(r_*,0)。实际 Ω 的零极限允许选择同一条函数上的 Z>0，使 Ω(r_*,Z)<a/2。可微性给 [0,Z] 上的连续性与 (0,Z) 上的可微性，因此实际均值定理给 (1)。分母 Z>0，严格小于 a/2 的余量和外负号均保留。

Ω 关于 z 偶，z=0 的 Ω 正点并不是 Ω_z 的非零点；本轮的 z_* 严格正。所有信息来自同一固定 ρ 及其原 Ω，未更换记录、平移场或把 Ω_z 当作抽象输入。

## 独立复算与实际证据

[精确混合导数复算](lean/NS128-axial-decay-20261130/independent-axial-audit.json)使用二元有理多项式独立生成两种次序的 q_sz，核对 −8sz、4z²−4s²−2，以及均值定理的 −1/2 余量。该辅助运算不执行 Lean，不构成形式证书或外部同行评审。

当前工作区 `ws_36736f889236469f995948017070e25c`，revision `936b8f3f008157607e36d2e853f6e520048e9eebda1fd457bbc37b83b803a608`；
target digest `4633858d95ec349c26ff5c4cd44ead6b9418628d84bb6d182c28a69fa589b961`。
Formal 任务 `lean_de7ff3f3fab144c4ba28f8fb0d11e5bb`，attempt `attempt_5e64799d518846bbb110d54592e71295`：**verified-lemma / current=true**，
五阶段均 exit 0，acceptance_committed=true；实际公理为 `Classical.choice`, `Quot.sound`, `propext`，无 sorryAx。
本正式任务 wall 88.743 秒、user CPU 54.614227 秒。

[实际 Candidate](lean/NS128-axial-decay-20261130/Candidate.lean) SHA-256 `9fdc248bf71121d3680ed6d0a40b7e9a8166fc03280952d17e07cca66ed0141d`；
[实际 FrozenBase](lean/NS128-axial-decay-20261130/FrozenBase.lean) SHA-256 `6e13726b997c7dbd5e90716f759ad338e7edbe9f8613d4fe9940311ebec3baf8`。
[正式回读](lean/NS128-axial-decay-20261130/formal-readback.json)、[分阶段回读](lean/NS128-axial-decay-20261130/attempts-readback.json)、
[全部字节核对](lean/NS128-axial-decay-20261130/artifact-hash-checks.json)、[源码身份检查](lean/NS128-axial-decay-20261130/source-identity-checks.json)、
[独立环境核查](lean/NS128-axial-decay-20261130/independent-environment-audit.log)、[可信内核重放](lean/NS128-axial-decay-20261130/trusted-artifact-kernel-recheck.log)
保存验收范围。Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
沿用可信冻结 imports，不宣称重新核查全部 mathlib 或最小依赖图。

以上只计正式任务；全部探索成本另见历史，parent CPU 与模型 token 成本未知。
证据摘录不冒充原始 receipt 字节；宿主只做字节、哈希与辅助精确算术核对，没有执行候选 Lean。


首次准备请求返回 INVALID_ARGUMENT 且没有 task ID；去掉旧 imports 已涵盖的冗余 Exp 项后，同一数学 term 准备成功。该 API 拒绝没有执行测量，不按零成本处理，见[原参数拒绝记录](lean/NS128-axial-decay-20261130/request-rejection.json)。第一份探索发现绝对值闭合符与乘号相邻被词法解析成另一 token；仅补空格后第二修订通过 Explore，并以同一源码独立 Formal。冻结数学目标、cutoff 前件、各系数、执行政策和限额均未改变。准备、两次探索及正式任务的实际身份、成本与原始日志索引见[全部任务历史](lean/NS128-axial-decay-20261130/history-readback.json)。编译失败不构成数学反例；没有在宿主运行候选 Lean。

## 未结义务与下一有限目标

本轮止于实际 Ω_z 的严格负点，不自动得到原二维物理测度 r dr dz 下的可积性或正范数。下一有限目标是原 Ω_z 的联合连续性、环带外消失与 Gaussian 支配，然后证明
\[
0<\int_0^\infty\!\int_{\mathbb R}|\Omega_z(r,z)|^2\,r\,dz\,dr<\infty.
\]
保留无额外 2π 的原测度；不以五维 r³ dr dz 替代它。原内部解析上界 (81/32)Cρ²e^8√(π/2) 尚待实际对象的形式绑定。

完整笛卡尔径向提升、三维 curl 身份、NS-128/129 组合、两个分别证明的 mS+O(1) 平方范数、完整 T 及五项生产根义务仍开放。原三类 minimax、全部 η/ε 量词、同记录反射／平移、固定 ε 的能量边界、静态对象类和 NS-127 历史范围保持；不宣称完整 Lean、原创性确认、独立同行评审或 NS 定理。

整合基准 main：2fc99e686be06772aceaae82bddfb37cb4f7e488。仅追加 STATUS 的 NS-01 原行，保留并发 Ξ 和 CloudLab；本轮不建立生产消费者绑定、支付或债务结清。
