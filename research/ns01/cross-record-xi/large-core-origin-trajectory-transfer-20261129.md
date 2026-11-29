# Ξ v0.26：双参数大核极限、Euler→NS 严格裕量转移与单位尺度射击门

日期：2026-11-29（Asia/Shanghai）  
任务：NS-01 / XI-FINITE-STRAIN-EULER-CORE-PERSISTENCE-01

本轮 scoped 结果：

- XI-LARGE-CORE-ORIGIN-TRAJECTORY-REDUCTION-01；
- XI-EULER-TO-NS-STRICT-MARGIN-TRANSFER-01（consumer-fixed strict-margin scope）；
- XI-FINITE-JET-SIMILARITY-NOGO-01。

直接来源：

- [Ξ v0.20 frozen far-column separator](separated-threshold-frozen-far-column-separator-20261129.md)；
- [Ξ v0.22 fixed-ratio affine 大核审计](fixed-ratio-affine-large-core-pressure-hessian-audit-20261129.md)；
- [Ξ v0.25 固定尺度双曲面补偿](fixed-scale-hyperboloid-norm-bounded-compensator-20261129.md)；
- 本轮开始时仓库 main `ff3dc673ef8d97696afd61b39b498736b5216a9d`。

证据状态：手工 Euler／NS 相似变换、有限时段小黏性稳定性与紧参数连续性论证；未 Lean、未独立同行复核、未做穷尽新颖性检索、未接入 BRK formal acceptance。本轮没有证明某个补偿根满足有限应变裕量；它把“大核心能否补救时间漂移”的问题精确化为单位尺度 Euler 原点轨道，并证明严格裕量一旦在该轨道上取得，就可转移到固定物理 cells 上的小黏性 NS。

## 1. 结论

记

\[
A_0=\operatorname{diag}(-1,-1,2),
\qquad
S_2=\frac{\log2}{2}.
\tag{1.1}
\]

固定一个光滑、紧支撑、奇对称、轴对称无旋流、散度自由 profile

\[
V(y)=A_0y
\qquad\text{于 }B_\rho,
\tag{1.2}
\]

并设其 Euler 解为 \(U\)。奇对称性保证 \(U(s,0)=0\)。定义单位尺度原点偏差

\[
d(V)
:=
\sup_{0\le s\le S_2}
\|\nabla U(s,0)-A_0\|.
\tag{1.3}
\]

令 \(U^\mu\) 为同一初值、黏性为 \(\mu\) 的 NS 解。对 \(\alpha,R,\nu>0\)，取

\[
\mu=\frac{\nu}{\alpha R^2},
\qquad
b_{\alpha,R}^\nu(t,x)
=
\alpha R\,
U^\mu(\alpha t,x/R).
\tag{1.4}
\]

则 \(b_{\alpha,R}^\nu\) 是物理黏性 \(\nu\) 的 NS 解，初始核心梯度为 \(\alpha A_0\)，而

\[
T_2=\frac{S_2}{\alpha}
=\frac{\log2}{2\alpha}.
\tag{1.5}
\]

对任意非空有界紧集 \(K\subset\mathbb R^3\)，记

\[
\mathfrak D_{\alpha,R}^\nu(K)
:=
\frac1\alpha
\sup_{0\le t\le T_2}
\sup_{x\in K}
\|\nabla b_{\alpha,R}^\nu(t,x)-\alpha A_0\|.
\tag{1.6}
\]

则存在 \(\mu_0(V,S_2)>0\)，在 \(0\le\mu\le\mu_0\)、\(R\) 足够大时，有

\[
\boxed{
\left|
\mathfrak D_{\alpha,R}^\nu(K)-d(V)
\right|
\le
C_{V,K}
\left(
\frac1R+
\frac{\nu}{\alpha R^2}
\right).
}
\tag{1.7}
\]

特别地，只要 \(\nu/(\alpha R^2)\to0\)，

\[
\boxed{
\mathfrak D_{\alpha,R}^\nu(K)
\longrightarrow d(V).
}
\tag{1.8}
\]

这给出精确分工：

- \(R\to\infty\) 消去固定物理 cells 内的空间非均匀性，并把有效黏性降到零；
- \(R\) 与 \(\alpha\) 都不缩小归一化的有限应变时间漂移 \(d(V)\)；
- 真正的动态门槛只是单位尺度 Euler 原点轨道。

若 \(\eta_{\rm H}>0\) 是从 v0.20 三区严格 Hodge margin 反向固定的消费者容差，则：

\[
d(V)<\eta_{\rm H}
\quad\Longrightarrow\quad
\mathfrak D_{\alpha,R}^\nu(K)<\eta_{\rm H}
\quad\text{对充分大 }R；
\tag{1.9}
\]

而

\[
d(V)>\eta_{\rm H}
\quad\Longrightarrow\quad
\mathfrak D_{\alpha,R}^\nu(K)>\eta_{\rm H}
\quad\text{对充分大 }R。
\tag{1.10}
\]

等号情形不能由本轮粗稳定性判定。

## 2. 双参数相似律

设 \((U^\mu,\Pi^\mu)\) 满足

\[
\partial_sU^\mu
+U^\mu\!\cdot\nabla U^\mu
+\nabla\Pi^\mu
=\mu\Delta U^\mu,
\qquad
\nabla\cdot U^\mu=0.
\tag{2.1}
\]

除 (1.4) 外定义

\[
p_{\alpha,R}^\nu(t,x)
=
\alpha^2R^2
\Pi^\mu(\alpha t,x/R).
\tag{2.2}
\]

直接计算得到

\[
\partial_tb_{\alpha,R}^\nu,
\quad
b_{\alpha,R}^\nu\!\cdot\nabla b_{\alpha,R}^\nu,
\quad
\nabla p_{\alpha,R}^\nu

=
\alpha^2R
\bigl(
\partial_sU^\mu,
U^\mu\!\cdot\nabla U^\mu,
\nabla\Pi^\mu
\bigr),
\tag{2.3}
\]

而

\[
\nu\Delta b_{\alpha,R}^\nu
=
\frac{\alpha\nu}{R}\Delta U^\mu
=
\alpha^2R\mu\Delta U^\mu.
\tag{2.4}
\]

所以 (1.4) 精确给出黏性 \(\nu\) 的 NS 解。其梯度满足

\[
\nabla b_{\alpha,R}^\nu(t,x)
=
\alpha\nabla U^\mu(\alpha t,x/R).
\tag{2.5}
\]

把 \(0\le t\le T_2\) 改写为 \(0\le s=\alpha t\le S_2\)，立刻得到

\[
\mathfrak D_{\alpha,R}^\nu(K)
=
\sup_{0\le s\le S_2}
\sup_{y\in K/R}
\|\nabla U^\mu(s,y)-A_0\|.
\tag{2.6}
\]

这就是后续极限的精确恒等式，不是量纲猜测。

## 3. 空间塌缩与小黏性稳定性

### 3.1 Euler 空间模量

令

\[
\omega_V(r)
:=
\sup_{0\le s\le S_2}
\sup_{|y|\le r}
\|\nabla U(s,y)-\nabla U(s,0)\|.
\tag{3.1}
\]

由于 \(U\) 在该紧时段内光滑，

\[
\omega_V(r)\to0
\quad(r\downarrow0),
\qquad
\omega_V(r)\le C_Vr
\tag{3.2}
\]

对小 \(r\) 成立。若 \(R_K=\sup_{x\in K}|x|\)，则 \(K/R\subset B_{R_K/R}\)。因此

\[
\left|
\sup_{s,y\in K/R}
\|\nabla U(s,y)-A_0\|
-d(V)
\right|
\le
\omega_V(R_K/R).
\tag{3.3}
\]

下界只需固定任意 \(x_K\in K\)，再在 \(y=x_K/R\) 处取 supremum；所以不要求 \(0\in K\)。

### 3.2 有限时段 inviscid stability

令 \(w=U^\mu-U\)。对任意整数 \(q\ge3\)，标准高阶能量估计给

\[
\frac d{ds}\|w\|_{H^q}
\le
C_V\|w\|_{H^q}
+\mu\|U\|_{H^{q+2}},
\qquad
w(0)=0,
\tag{3.4}
\]

其中标准 small-viscosity bootstrap 先给某个 \(\mu_0(V,S_2)>0\)，再使 \(C_V\) 可在 \([0,S_2]\) 与 \(0\le\mu\le\mu_0\) 上统一选择。这里使用同一光滑初值，并只在 Euler 已光滑的固定时段比较；当前 axisymmetric no-swirl 类覆盖该时段。Gronwall 与 \(H^q\hookrightarrow C^1\) 给

\[
\sup_{0\le s\le S_2}
\|\nabla U^\mu(s)-\nabla U(s)\|_{L^\infty}
\le C_V\mu.
\tag{3.5}
\]

把 (3.3)、(3.5) 代回 (2.6)，即得 (1.7)。

### 3.3 material cells

若 \(K_0\) 是两个初始物理 cells 的并，奇对称性给 \(b(t,0)=0\)。在相应单位尺度紧时段取局部梯度界 \(L\)，物理轨线满足

\[
|X(t)|\le e^{LS_2}|X(0)|.
\tag{3.6}
\]

所以两 cell 的整个 material tube 仍落在一个与 \(R\) 无关的有界集合 \(K_1\) 中。把 (1.7) 用于 \(K_1\)，空间塌缩结论仍成立。这里支付的是 strain 的 two-cell transfer；threshold collar、source-row、work leakage 与同父选择仍须由下游 construction 单独核对。

## 4. v0.20 的消费者容差不是自由参数

v0.20 固定了

\[
S_A>0,
\qquad
\theta N_B>0,
\qquad
\Delta:=\theta N_B-S_A>0.
\tag{4.1}
\]

先分配一个下游符号预算，例如

\[
\sigma_{\rm H}
=
\frac18
\min\{S_A,\theta N_B,\Delta\}>0.
\tag{4.2}
\]

固定 v0.20 的 \(p,a_A,b,\theta\)、threshold ratio \(m=2\)、receiver cutoffs 与 material tube。若 downstream construction 已把有限时段流映射、threshold collar 与有限配对的总扰动写成模量

\[
\Omega_{\rm down}(\eta),
\qquad
\Omega_{\rm down}(0)=0,
\tag{4.3}
\]

则定义

\[
\eta_{\rm H}
:=
\sup\left\{
0<\eta<1:
\Omega_{\rm down}(\eta)\le\sigma_{\rm H}
\right\}.
\tag{4.4}
\]

在该模量连续于零并已覆盖全部 downstream 项时，\(\eta_{\rm H}>0\)，且 near 负号、far 正号与 far-over-near 的严格余量同时保留。

本文把 \(\eta_{\rm H}\) 理解为上述**消费者固定容差**；它必须由所选 downstream 数据和误差模量计算或认证，不能为适配某个 Euler profile 临时放大。完整 \(\Omega_{\rm down}\) 的 collar／leakage 绑定并未在本轮完成，所以本轮只证明任意已经认证的严格容差可按 (1.7) 从 Euler 转移到 NS，不把 (4.2) 单独冒充全部 fixed-ratio separator 的容差。

## 5. 两个点态 pressure jets 为什么仍不控制有限应变

沿奇对称 Euler 解，原点是固定粒子。令

\[
M(s)=\nabla U(s,0),
\qquad
\mathsf P(s)=\nabla^2\Pi(s,0).
\tag{5.1}
\]

则

\[
M'+M^2+\mathsf P=0.
\tag{5.2}
\]

v0.25 的补偿条件在单位尺度写成

\[
M(0)=A_0,
\qquad
\mathsf P(0)=-A_0^2,
\qquad
\mathsf P'(0)=0.
\tag{5.3}
\]

因此

\[
M'(0)=0,
\qquad
M''(0)=0,
\qquad
M'''(0)=-\mathsf P''(0).
\tag{5.4}
\]

也就是说，v0.25 精确消去了 strain 的一阶、二阶时间漂移，但没有给 \(\mathsf P''(0)\) 或整个时段 remainder 的小量。

更一般地，物理梯度为

\[
M_{\alpha,R}(t)=\alpha M(\alpha t),
\tag{5.5}
\]

故

\[
M_{\alpha,R}^{(n)}(0)
=
\alpha^{n+1}M^{(n)}(0),
\qquad
\frac{T_2^n}{\alpha}
M_{\alpha,R}^{(n)}(0)
=
S_2^nM^{(n)}(0).
\tag{5.6}
\]

每个 Taylor 项在完整应变时段上的归一化大小都与 \(\alpha,R\) 无关。由此 scoped 支付

\[
\boxed{
\textbf{XI-FINITE-JET-SIMILARITY-NOGO-01}.
}
\]

其含义是：在当前自相似大核 family 中，继续匹配任意有限个原点时间 jet、再令 \(R\to\infty\) 或调节 \(\alpha\)，本身不产生 finite-strain remainder 的小参数。它不排除某个特别 profile 的完整轨道恰好满足小偏差，也不排除非自相似、随 \(R\) 改变的 profile family。

## 6. v0.25 根集上的紧射击问题

沿 v0.25 的固定双曲面路径写

\[
V_t=V_0+W_t,
\qquad
F(t)=\partial_{zz}\dot p_{V_t}(0).
\tag{6.1}
\]

该构造给一个有限 \(T_*\)，并保证根集

\[
Z:=\{t\in[-T_*,T_*]:F(t)=0\}
\tag{6.2}
\]

非空。由于 \(F\) 连续，\(Z\) 是紧集。对每个 \(t\in Z\)，令 \(U_t\) 为 Euler 解，并定义

\[
D(t)
=
\sup_{0\le s\le S_2}
\|\nabla U_t(s,0)-A_0\|.
\tag{6.3}
\]

有限时段 Euler 解对光滑初值连续依赖，而 \(t\mapsto V_t\) 是光滑的，所以 \(D\) 在 \(Z\) 上连续。因此

\[
\boxed{
D_*:=\min_{t\in Z}D(t)
}
\tag{6.4}
\]

存在并由某个补偿根达到。这把当前路线压成一个精确三分：

1. 若能证明 \(D_*<\eta_{\rm H}\)，则当前固定 packet family 通过 Euler 动态门，并由 (1.7) 转移到充分大核心的小黏性 NS；
2. 若能证明 \(D_*>\eta_{\rm H}\)，则当前 family 被严格排除，继续调 \(R\)、\(\alpha\) 或相同有限 jets 都无效；
3. 若只能得到 \(D_*=\eta_{\rm H}\) 或数值近似，则需要严格 enclosure 或更细的消费者误差预算，不能登记为通过或失败。

因此下一有界目标改为

\[
\boxed{
\textbf{XI-UNIT-SCALE-EULER-STRAIN-SHOOTING-01}:
\quad
\text{严格比较 }D_*\text{ 与 }\eta_{\rm H}.
}
\tag{6.5}
\]

这是真正的动态量，不再是第三、第四 pressure jet 的替代名称。

## 7. scoped 支付与未支付项

本轮支付 **XI-LARGE-CORE-ORIGIN-TRAJECTORY-REDUCTION-01**：固定物理 cells 上的归一化大核 strain 偏差收敛到单位尺度 Euler 原点偏差 \(d(V)\)。

本轮在 consumer-fixed strict-margin scope 支付 **XI-EULER-TO-NS-STRICT-MARGIN-TRANSFER-01**：若某个 profile 以严格余量通过单位尺度 Euler 门，则充分大 \(R\) 的物理 NS 也通过相同 two-cell strain 门。

以下均未支付：

- 存在补偿根满足 \(D(t)<\eta_{\rm H}\)；
- v0.20 全部 threshold collar、source-row、rest-source 与 leakage 常数；
- 大核族的统一能量预算，因为
  \[
  \|b_{\alpha,R}^\nu(0)\|_2^2
  =\alpha^2R^5\|V\|_2^2,
  \qquad
  \|\nabla b_{\alpha,R}^\nu(0)\|_2^2
  =\alpha^2R^3\|\nabla V\|_2^2;
  \]
- fixed-ratio 双初空 separator、same-parent cofinal first-singular family、AH、Gate P、Ξ 总墙或 BRK 根义务。

## 8. BRK 与工具边界

本轮重新读取在线研究 `NS_INTERACTION_DEV_V01`：contract `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`，head `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`。consumers、payments、verified results 仍为空，五项根义务未单独认证；history 仍只到 abstract-finite-model，real dynamics、infinite scale 与 cross-object binding 未建立。related-debt 文本检索本轮无命中；这不表示独立或等价。账本仍提示 representation churn／frontier stagnation 候选，因此本轮采用了 consumer-relative 极限等式与严格裕量删除测试，而没有再换一个点态表示。

本地 `python -m brk_intuition` 入口不可用（环境中没有该模块），故没有伪造 intuition 输出。本工件的策略判断来自上面的显式相似律、稳定性估计和 v0.20 消费者 margin；它不是 BRK debt migration 或 formal certificate。

## 9. 结论

\[
\boxed{
\begin{array}{c}
b_{\alpha,R}^\nu(t,x)
=\alpha R U^{\nu/(\alpha R^2)}(\alpha t,x/R),\\
\displaystyle
\mathfrak D_{\alpha,R}^\nu(K)
=
\sup_{0\le s\le S_2,\ y\in K/R}
\|\nabla U^\mu(s,y)-A_0\|,\\
\displaystyle
\left|\mathfrak D_{\alpha,R}^\nu(K)-d(V)\right|
\lesssim R^{-1}+\nu/(\alpha R^2),\\
\text{所以大核支付空间均匀性与 inviscid transfer，}\
\text{但不支付单位尺度 Euler 的时间持续性},\\
P(0)=-A_0^2,\ P'(0)=0
\Longrightarrow M'(0)=M''(0)=0,\\
\text{而 }M'''(0)=-P''(0)\text{ 及完整 remainder 仍未控制},\\
\text{且所有归一化 Taylor 项在 }T_2\text{ 上对 }\alpha,R\text{ 不变},\\
\text{v0.25 的补偿根集是紧的，动态偏差最小值 }D_*\text{ 被达到},\\
\text{下一步只需严格比较 }D_*\text{ 与 consumer-owned }\eta_{\rm H},\\
\text{但当前尚未证明 }D_*<\eta_{\rm H}\text{，也未构造 fixed-ratio NS separator}.
\end{array}
}
\]

本轮把 two-cell 空间问题和小黏性转移从 finite-strain 动态门中剥离，并停止“继续调大核心、改振幅或堆有限 jets”三条无小参数路线。剩余障碍现在是一个紧、单位尺度、可被严格上界或下界检验的 Euler 射击问题。

