# 原 NS 独立预算与椭圆响应审计

日期：2026-11-28。来源：历史恢复候选 #13；本轮审计候选 #14。

## 结论和验收范围

在下面明确列出的全空间轴对称假设下，可以解析推出

\[
\int_0^T B_R(t)\,dt\le E_0/\nu.
\]

这条推导不使用待证明的 J、Omega 联合高阶能量有界性，常数亦不依赖 R。这里恢复的是 B_R 这一项的独立预算，不是全部伸展项的吸收，也不证明完整消费者对 R 趋零一致。

实际运行了 SymPy 和 Lean 4.36.0。Lean 核验三个条件性子引理：实数预算组合、抽象测度上的时间预算传递、正频率权重不等式。轴向 Sobolev 估计、柱坐标梯度分解和 NS 能量不等式的实例化仍是本文的解析推导，没有声称整条 PDE 定理已形式化。

Q_R 到 M_R 的路线仅完成明确的条件性归约。其关键一致径向预解算子估计仍未证明，不能升级为传递证书。

## B_R 的独立支付来源

取无外力轴对称速度，仍在全空间，轴向 z 属于实直线。以下量使用省略共同角向因子 2pi 的测度 dmu=r dr dz。设 f=u_theta，几乎处处的轴向切片属于 H1(R)，且下述加权导数积分有限；对能量类解，论证只要求这些条件在几乎处处时间成立。

一维基本估计为

\[
\|f(r,\cdot)\|_\infty^2
\le 2\|f(r,\cdot)\|_{L_z^2}\|\partial_z f(r,\cdot)\|_{L_z^2}.
\]

对紧支撑光滑切片，写 f(z)^2=2 integral_{-infinity}^z f f' 即得；一般 H1 切片由稠密逼近取得。使用较松的常数 2 已足够，无须追求最优常数。由于 Gamma=r f，W=r esssup_z|f|，原预算恰为

\[
B_R=\int_0^R\|f(r,\cdot)\|_\infty^2\,dr.
\]

定义两个基本耗散分量

\[
H_R=\int_{r<R}\frac{|f|^2}{r^2}\,d\mu,
\qquad Z_R=\int_{r<R}|\partial_z f|^2\,d\mu.
\]

先将径向 Cauchy-Schwarz 的两个因子分别写为
\(r^{-1/2}\|f(r,\cdot)\|_2\) 与
\(r^{1/2}\|f_z(r,\cdot)\|_2\)，得到

\[
B_R\le2\sqrt{H_RZ_R}\le H_R+Z_R.
\]

其中 H_R 来自角向单位基向量的变化，不应遗漏。对轴对称向量场，完整笛卡尔梯度的平方为

\[
|\nabla u|^2=|\partial_r u^r|^2+|\partial_z u^r|^2
+|\partial_r u^\theta|^2+|\partial_z u^\theta|^2
+|\partial_r u^z|^2+|\partial_z u^z|^2
+\frac{|u^r|^2+|u^\theta|^2}{r^2}.
\]

因此 H_R+Z_R 不超过全空间 D(t)=integral |grad u|^2 dmu。若基本能量不等式以一致归一化写为

\[
\tfrac12\|u(t)\|_2^2+\nu\int_0^tD(s)\,ds\le E_0,
\qquad E_0=\tfrac12\|u(0)\|_2^2,
\]

便有所述预算。没有使用旋流小性、旋流衰减指数或 A_lambda 的先验有界性。也没有将候选 B_R 预算悄悄当作额外一份可重复分配的黏性耗散：这是用既有基本能量预算估计一个时间可积系数。

必需的可测性、切片和 Tonelli 条件在此作为分析假设披露。没有将任意标量函数自动认作实际 NS 解；对弱解亦未声称每个时间点都满足上述切片结论。

## 固定低频估计可单独核对

采用单位化轴向 Fourier 变换。令 s=|k|>0，则

\[
s^2\min\{1,(sr)^{-1}\}\le s/r\le K_0/r
\quad(0<s\le K_0).
\]

乘 W^2 dr/r 后得到 k^2 m_R(k,t) <= K0 B_R(t)，再作非负积分并用 Plancherel，得到历史材料中的固定低频不等式。零频对 k^2 m_R 的贡献按零值处理；它是实轴积分的零测集，不能把 Lean 中倒数零的代数约定误当作原 m_R 的解析定义。

因此 integral_0^T K0 B_R <= K0 E0/nu，前提是 K0 预先固定。若改成 K(t)，只有 integral B_R 有界并不能自动控制 integral K(t) B_R。更不能从这条标量权重界跳过 Q_R 到 M_R 的椭圆桥接，声称已控制原带符号伸展项。

## Q_R 到 M_R：尚缺的精确估计

后续补记：本节描述候选 #14 当时的证明缺口。新审计 #15 已给出径向点值估计的解析证明及条件性子引理核验，见 [NS_RADIAL_ENVELOPE.md](NS_RADIAL_ENVELOPE.md) 和 [验收报告](NS_RADIAL_ACCEPTANCE.md)。完整算子定理仍未 Lean 形式化，原消费者绑定与核心结清状态没有改变。

从无散度及 omega_theta=partial_z u_r-partial_r u_z 直接得

\[
(\partial_r^2+3r^{-1}\partial_r+\partial_z^2)U=\partial_z\Omega.
\]

本轮用任意符号流函数 phi 核对了这一恒等式：取
u_r=-r phi_z、u_z=2 phi+r phi_r、U=-phi_z。无散度残差和椭圆恒等式残差均严格化简为零。它检查符号与系数，不建立全部解空间上的椭圆可逆性。

令 A_r=partial_r^2+3/r partial_r。对非零频率并选择轴上正则、无穷远衰减的逆算子，形式上有

\[
\widehat{U_z}(r,k)=k^2(k^2-A_r)^{-1}\widehat\Omega(r,k).
\]

足以推出原路线的一条具体引理是：存在同一个绝对常数 C，使所有 r>0、k!=0 和适当源 h 满足

\[
\left|k^2(k^2-A_r)^{-1}h(r)\right|^2
\le C k^2\min\{1,(|k|r)^{-1}\}\|h\|_{L^2(r\,dr)}^2.
\]

**这个径向点值算子估计本轮没有证明。** 必须核对小半径、大半径两个区域、源范数确为 r dr 而非 r^3 dr，以及逆算子的边界选择。形式上的五维径向算子并不授权偷换三维涡量范数。

若此引理成立，则逐项使用 |u_theta(r,z)|<=W(r)/r、轴向 Plancherel、该点值估计及非负积分，可得 Q_R<=C M_R。这是明确的充分关系；不证明逆向关系，不认定 SCC，不替换原消费者。当前记录的原正式消费者绑定、逐时或累计验收、联合耗散份额等仍开放。

## 实际运行与证据

- Lean 源码：analysis_case/NSIndependentBudget.lean。实际通过三个子引理，逐个打印公理依赖，仅涉及 propext、Classical.choice、Quot.sound；没有 sorry 或新增公理。
- 符号检查：一般流函数恒等式；以及瞬时纯旋流 f=r exp(-r^2-z^2)，直接积分得 H_infinity+Z_infinity=3 B_infinity，验证本例预算的权重与常数。该速度场只作为光滑有限能量瞬时场，不是假造的 NS 时间轨道。
- 工件：artifacts/ns-budget-audit-v01 中保存冻结 Lean 源码、实际运行日志、符号输出、候选载荷和前后状态报告。
- 本地候选 #14 登记成功；冻结状态及全部非候选表不变。没有改变周期研究消费者，没有修改研究分支历史，也没有进行自动路由授权或历史剪枝。此次为本地显式 AUDIT。
- 当前未提供将这些子引理绑定为核心 PDE 结清证书的适配器，故核心 verified_results 未增加。

复现：在项目目录运行 `python -m examples.ns_budget_audit --out artifacts/ns-budget-audit-new-run`，使用具备 SymPy 的环境及已固定的 Lean/mathlib。输出目录必须不存在。每次重新运行产生带实际耗时的新审计候选，不能把其当作独立专家复核。

背景核对采用 Ożański–Palasek 的原始论文 [Quantitative Control of Solutions to the Axisymmetric Navier–Stokes Equations in Terms of the Weak L3 Norm](https://link.springer.com/article/10.1007/s40818-023-00156-7)，其轴对称变量、旋流方程和联合涡量能量提供上下文。本报告的 B_R 推导与未完成的径向点值引理均已分别说明，未将论文链接当作该精确引理的证明。
