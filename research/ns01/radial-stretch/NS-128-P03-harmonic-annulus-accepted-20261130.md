# NS-128 / P03：实际调和恒等式与环带 Ω 正点

2026-11-30（Asia/Shanghai）。起始 main：8cda6396dfd6162f8149b60be0e44b9ab5356715（PR #107）。接续[实际轴端与 cutoff 见证](NS-128-P03-axis-jet-and-nonzero-20261129.md)，对应[原非零性解析说明](NS-128-P03-annulus-nonzero-analytic-20261129.md) 的角分部积分、径向正性与环带连接。新结果不替换[论文 v0.2](manuscript-v0.2-20261129.md) 或旧回执。

本轮四部分有限目标已在同一冻结目标内获得实际 Linux 当前证书。

## 原函数、量词与精确目标

保留原实际函数
\[
q(s,z)=\operatorname{Re}e^{(s+iz)^2},\quad
Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)\,d\theta.
\]
L₅f(r,z)=f_rr+3f_r/r+f_zz，形式源中的二阶导数均为实际 `iteratedDeriv 2`。本轮关于 L₅ 的断言只在 r>0 使用；没有在轴端采用除零默认值。轴端规范延拓及 H/4 的既有证书保留。

冻结目标有四部分：

1. 对所有实 z、所有 r>0，实际 L₅Y(r,z)=0。
2. 对所有 r≥0，实际 Yr(r,0)≥r/2；因此对 r>0 严格正。
3. 对任意实 C² 函数 ρ、任意 r>0 和实 z，实际乘积满足
\[
L_5(\rho Y)=\bigl(\rho''+3\rho'/r\bigr)Y+2\rho'Y_r.\tag{1}
\]
4. 对任意原实偶 C∞ cutoff ρ，ρ=1 于 |r|≤1、ρ=0 于 |r|≥2，定义原 y=ρY、Ω=−L₅y。存在 r_*∈[1,2]，满足
\[
\rho'(r_*)<0,\quad r_*\rho''(r_*)+3\rho'(r_*)=0,
\]
\[
\Omega(r_*,0)=-2\rho'(r_*)Y_r(r_*,0)
\ge-r_*\rho'(r_*)>0.\tag{2}
\]
未加入 cutoff 的非负、单调或解析性条件。光滑阶 N=↑(⊤:ℕ∞):WithTop ℕ∞ 为 C∞，不是解析阶 ω。第3项是适用于原 cutoff 的较一般乘积引理；第4项保留原完整 cutoff 前件。r_* 与下界只依赖固定 ρ、q、Y，不依赖 δ、ε、ℓ、S、σ；不宣称对所有 cutoff 有统一正下界。

## 调和性：实际求导与角端点

候选从实际核证明 q_ss+q_zz=0，分别对 r、z 在原有限角区间下求导；使用联合 C¹ 被积函数的实际积分求导定理，不假设导数交换已成立。所有拆分积分先有连续性和区间可积性。

令 I₁=∫₀πsin²θ cosθ q_s(r cosθ,z)dθ，I₄=∫₀πsin⁴θ q_ss(r cosθ,z)dθ。实际链式法则给
\[
\partial_\theta\{\sin^3\theta\,q_s(r\cos\theta,z)\}
=3\sin^2\theta\cos\theta\,q_s-r\sin^4\theta\,q_{ss}.
\]
两端的 sin³ 因子为零，微积分基本定理与积分线性得到 rI₄=3I₁。另一方面
\[
Y_{rr}+Y_{zz}=-(2/\pi)I_4,\qquad
Y_r=(2/\pi)I_1.
\]
仅在 r>0 时除以 r，相加得到 L₅Y=0。外因子、r 和3均保留；没有丢弃非零角端项或以轴端除零替代分部积分。

## 径向定量正性检查

在 z=0，q_s(s,0)=2s exp(s²)，所以
\[
Y_r(r,0)=2r\,\frac2\pi\int_0^\pi
\sin^2\theta\cos^2\theta\,e^{r^2\cos^2\theta}\,d\theta.
\]
平方非负给 exp(r²cos²θ)≥1；正角向积分与实际角矩
(2/π)∫₀πsin²θcos²θ=1/4，得到 Yr≥2r(1/4)=r/2（r≥0）。本界针对未截断 Y，未断言 y 的径向导数在整个空间为正，也不把 Y 当作全空间 Schwartz 函数。

## cutoff 连接与原对象覆盖

候选完整重证上一轮的实际 cutoff 见证：对 F(r)=r³ρ′，ρ(0)=1、ρ(3)=0 给一个 F<0 的内点，F(0)=F(3)=0，负极小值及 Fermat 定理给 ρ′<0、rρ″+3ρ′=0。没有用任务 ID 代替可调用的 Lean 定理。

若所得 r<1，原内区常值条件使 ρ 在该点邻域恒为1；若 r>2，则在邻域恒为0。两种情形都给 ρ′=0，与负导数矛盾，因此 r∈[1,2]。C∞ 推出所需 C²，实际两次乘积求导给 (1)。在该点消去 (ρ″+3ρ′/r) 项；负导数使 −2ρ′ 为正，合法乘以 Yr≥r/2，得到 (2)。

这里 Ω 按原标量定义 −L₅(ρY) 绑定，未引入自由抽象 Ω 或以正包络代替实际函数。与三维速度 curl 的形式身份、笛卡尔径向提升及完整物理范数组合仍需单独绑定；当前 r_*≥1 的点证据不依赖轴端除零。

## 独立复算、版本与实际证据

[独立多项式复算](lean/NS128-harmonic-annulus-20261130/independent-polynomial-audit.json)从 exp(s²−z²)(P cos(2sz)+Q sin(2sz)) 的双变量精确多项式求导生成 q_s、q_z、q_ss、q_zz，核对 q_ss+q_zz=0；另核对角矩1/4、Yr 的1/2系数与 Ω 下界系数1。复算仅为辅助计算，不能代替实际函数证书。

当前工作区 `ws_31180d822294483db2295909a3f5ea7f`，revision `684a3dea63307699c46a886dd067cb1c1d1cc25584ba959a4ce5f45ce12021e2`；
target digest `95b666b9c5ce4ea342ce74ec927e1c6d4ded01aeea4c5771e370305d6a95650a`。
Formal 任务 `lean_19229ef9c86f46ca804fa204728d1abb`，attempt `attempt_ca007efba2e04238aaf33327520d6b85`：**verified-lemma / current=true**，
五阶段均 exit 0，acceptance_committed=true；实际公理为 `Classical.choice`, `Quot.sound`, `propext`，无 sorryAx。
本正式任务 wall 75.219 秒、user CPU 41.736161 秒。

[实际 Candidate](lean/NS128-harmonic-annulus-20261130/Candidate.lean) SHA-256 `247d12f2c23265218cfb8c4cf99586b12e1d8cc68d4d99187b15f35da554cf10`；
[实际 FrozenBase](lean/NS128-harmonic-annulus-20261130/FrozenBase.lean) SHA-256 `4d0df86b12642f1375ef79c5a2ac26fa5baec9eeb3ede30f0f1935883c688f0f`。
[正式回读](lean/NS128-harmonic-annulus-20261130/formal-readback.json)、[分阶段回读](lean/NS128-harmonic-annulus-20261130/attempts-readback.json)、
[全部字节核对](lean/NS128-harmonic-annulus-20261130/artifact-hash-checks.json)、[源码身份检查](lean/NS128-harmonic-annulus-20261130/source-identity-checks.json)、
[独立环境核查](lean/NS128-harmonic-annulus-20261130/independent-environment-audit.log)、[可信内核重放](lean/NS128-harmonic-annulus-20261130/trusted-artifact-kernel-recheck.log)
保存验收范围。Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
沿用可信冻结 imports，不宣称重新核查全部 mathlib 或最小依赖图。

以上只计正式任务；全部探索成本另见历史，parent CPU 与模型 token 成本未知。
证据摘录不冒充原始 receipt 字节；宿主只做字节、哈希与辅助精确算术核对，没有执行候选 Lean。


本轮所有探索、刻意停止的诊断及正式任务均见[实际历史摘录](lean/NS128-harmonic-annulus-20261130/history-readback.json)。初版在单阶段总 CPU 上限内未完成；检查点定位到径向链式法则的隐式函数／实数实例推断，改为完整指定的实际实数链式法则，并抽取通用积分、角分部积分和二次乘积引理。编译还发现并修正函数 η 等式写法、接口命名、函数幂化简及积分单调性处缺少 volume 的问题。最终第14修订先通过 Explore，再以同一源码独立 Formal；原冻结目标、C∞ cutoff 前件、各系数和执行限额均未改变。诊断均有意失败以定位耗时，未送正式验收；资源或编译失败不是数学反例。历史保留全部实际任务身份、成本与原始不可变日志索引，不以最后一次成功代替全部研发成本。

## 未结义务与下一有限目标

本轮只覆盖同一静态构造的实际调和性、径向定量界、cutoff 乘积和 Ω 正点。它不自动证明 Ω_z 的非零点或正 L² 范数。Ω 关于 z 偶，z=0 处的 Ω 正点不能直接当作 Ω_z 正点；仍须实际轴向衰减与均值定理，再以连续性取得正测度邻域。

下一有限形式目标：绑定固定 r_* 处 Ω(r_*,z)→0 及 Ω 的实际轴向导数，取得某 z_*>0 的 Ω_z(r_*,z_*)<0；随后再绑定原 r dr dz 下可积性与严格正范数。原解析说明中的 (81/32)Cρ²exp(8)√(π/2) 上界保持其解析证据层级。

原三类 minimax、全部 η/ε 量词、同记录反射／平移、固定 ε 下能量不统一、静态对象类、两个必须独立证明的 mS+O(1) 平方范数及 NS-127 历史边界保持。完整 NS-128/129、完整 T 和五项生产根义务仍开放；不宣称独立同行评审、原创性确认、完整 Lean 或 NS 定理。

整合基准 main：d99b322629c925e49939c2122071b6d90dffe2ed。仅追加 STATUS 的 NS-01 原行，保留并发 Ξ 与 CloudLab；state/contract/frontier 同 head，生产 consumers、payments、verified_results 为空，consumer binding 未建立、debt_settlement=false。
