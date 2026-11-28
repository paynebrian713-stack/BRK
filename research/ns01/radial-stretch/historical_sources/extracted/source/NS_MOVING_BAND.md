# 移动频带支付：条件性控制与现有预算的缺口

日期：2026-11-28。承接候选 #13—15；保持当前消费者和冻结研究域不变。

## 本轮结果

可从原 m_R 的定义推出

\[
M_R\le B_R\|\Omega\|_2\|\partial_z\Omega\|_2.
\tag{1}
\]

但由这一充分路线吸收梯度耗散时，会产生 B_R^2 而不是 B_R 的时间系数。我们目前建立的基本预算只有 integral B_R<=E0/nu；不能直接将它升级为 integral B_R^2 有界。

本轮构造了满足**原包络定义**的可测权重和频谱测试族：integral B_R 固定、Omega 的 L2 能量至多为 1，但扣除预定梯度吸收份额后，剩余支付随频率趋于无穷。这否定的是“只凭这些包络信息就能统一支付”的一般抽象推论，不是否定真实 NS 解、原带符号消费者或一切可能路线。

## 1. 全频率插值界

沿用 dmu=r dr dz，轴向 Fourier 采用单位化约定。设 B=B_R，X=||Omega||_2，Y=||Omega_z||_2。对 k!=0，

\[
|k|^2m_R(k)\le |k|B,
\]

因为 min(1,1/(|k|r))<=1/(|k|r)。因此

\[
M_R\le B\int |k|\|\widehat\Omega(\cdot,k)\|_{L^2(rdr)}^2dk
\le BXY.
\]

最后一步为频率空间 Cauchy–Schwarz 与 Plancherel。相关量须可测并有限；若右侧无穷，该界不提供支付。此处只用轴向梯度，因此 Y<=||grad Omega||_2，不会多消耗一份径向耗散。

对任意 d>0，Young 不等式给出

\[
\boxed{M_R\le dY^2+\frac{B^2}{4d}X^2.}
\tag{2}
\]

这里 d 是这条条件估计的参数，不是已经获准支出的耗散份额。

## 2. 与带符号交互的条件性组合

已有单向估计 |T_R_z|<=sqrt(24)||J_r||_2 sqrt(M_R)。若 eta_J、eta_Omega、lambda、nu 均为固定正数，则先对 J 梯度作 Young：

\[
|T_{R,z}|\le \eta_J\nu\|\nabla J\|_2^2+
\frac6{\eta_J\nu}M_R.
\]

在 (2) 取 d=eta_J eta_Omega lambda nu^2/6，得到

\[
\boxed{|T_{R,z}|\le\eta_J\nu\|\nabla J\|_2^2
+\eta_\Omega\lambda\nu\|\nabla\Omega\|_2^2
+\frac9{\eta_J^2\eta_\Omega\lambda\nu^3} B_R^2\|\Omega\|_2^2.}
\tag{3}
\]

再用 A_lambda>=lambda ||Omega||_2^2，可将最后一项写为
g(t) A_lambda，其中

\[
g(t)=\frac9{\eta_J^2\eta_\Omega\lambda^2\nu^3} B_R(t)^2.
\]

**只有额外独立控制 integral B_R^2 才能由此取得所需的可积系数。** 本轮未证明这个预算，也未将它写入原研究假设或消费者契约。(3) 仅控制这一项；全部其他交互仍必须共同核算 eta 份额。不能把基本能量预算、J 梯度吸收与 Omega 梯度吸收各自反复支付。

## 3. 移动截止揭示同一个缺口

设 K(t)>0 是可测截止，d>0 固定。m_R(|k|,t) 随 |k| 单调不增。如果实际径向权重给出 m_R(K(t),t)<=d，则分成低频与高频后有

\[
M_R\le K(t)B_R(t)X(t)^2+dY(t)^2.
\tag{4}
\]

这里低频使用上一轮的固定时刻不等式，高频使用 m_R<=d；两部分来自同一个频谱分割，不重复计数。

一个总可使用的粗选择为 K(t)=max(K0,B_R(t)/d)，其中 K0>0 预先固定，因为 m_R(K,t)<=B_R/K。它能保证高频可吸收，却使低频系数满足

\[
K(t)B_R(t)\le K_0B_R(t)+B_R(t)^2/d.
\]

故只控制 integral B_R，仍不能控制该自动移动截止的总支付。使用固定 K0 的独立支付不能静默变成移动 K(t) 的支付。

这不表示原目标必须增加 B_R 属于 L2 的要求。若保留真实径向剖面，可能在较小 K(t) 就有 m_R(K,t)<=d；需要的是独立的 integral K(t)B_R(t) 预算，或保留实际交互结构的另一条充分路线。B_R^2 是当前粗化的成本，不是新冻结的最终消费者。

## 4. 原包络定义下的精确测试族

固定 d>0，整数 N>=2，R=1。时间活跃区间 I_N=(0,1/N)，其外所有量为零。在该区间令

\[
W_N(r)^2=4d\,\mathbf1_{[1/N,2/N]}(r).
\]

选任意归一化径向函数 h，||h||_L2(rdr)=1，例如 h(r)=2 exp(-r^2)。取轴向频谱

\[
\widehat\Omega_N(r,k)=h(r)\frac{\mathbf1_{\{N\le|k|\le2N\}}}{\sqrt{2N}}.
\]

两侧频带的对称选择可对应实值轴向函数。没有将正频率积分错算成整个实轴积分。直接计算

\[
B_N=2dN,\quad X_N^2=1,\quad Y_N^2=\tfrac73N^2.
\]

在频带上 |k|r>=1，所以原定义精确给出 m_N(k)=B_N/|k|，而不是人为指定一个不相容的频率权重。于是

\[
M_N=B_N\cdot\tfrac32N=3dN^2,
\quad M_N-dY_N^2=\tfrac23dN^2.
\]

时间积分为

\[
\int B_Ndt=2d,\quad \int B_N^2dt=4d^2N,
\quad \int(M_N-dY_N^2)dt=\tfrac23dN\longrightarrow\infty.
\tag{5}
\]

因此不能只凭共同的 integral B 预算和 X^2<=1，为所有这些数据保证 M<=dY^2+gX^2+f 且 integral(g+f) 具有共同有限上界。在活跃区间 X^2=1，任何非负 g、f 都必须覆盖 (5) 的余项。

**作用域限制：这是独立权重与频谱的包络模型，不是 NS 解轨道。** W 和 Omega 没有被构造为同一解的旋流、涡量和完整时间动力学；W 为分段常数可测权重。测试族也未提供真实 J 的共同预算，因此不能用来否定 (3) 在真实解的更多结构下可闭合，不能否定原 T 的带符号抵消，更不是奇性反例。

## 5. 实际检查和证据层级

固定脚本 examples/ns_moving_band_audit.py 实际运行 SymPy：从上述径向积分和对称频谱积分恢复 B、m、X^2、Y^2、M、时间积分及 N 趋于无穷的极限，验证三项 Young/组合代数恒等式；再对多个 N 作有理数精确检查，检出把移动 cutoff 当成固定低频支付的错误。

NSMovingBand.lean 实际核验标量 Young 不等式、低高频支付组合、两次吸收的条件性代数组合、精确余项及其正性。完整 Fourier 估计、PDE 解空间及时间可积性尚未 Lean 形式化。本轮没有形式化完整 NS。

运行工件保存于 artifacts/ns-moving-band-audit-v01：冻结 Lean 源码、实际公理日志、解析文档副本、符号结果、候选载荷和登记前后检查。报告中的编号才是实际账本编号；结果仍登记为未绑定候选，不创建传递证书或 SCC。

本轮为本地显式 AUDIT，未声称自动路由授权。当前周期冻结域与恢复的全空间 NS 域保持隔离，当前消费者、预算和研究历史均不得因此修改。模型成本未知，记为 null；没有声称独立外部评审或研究效率增益。

复现：在项目根目录运行 `python -m examples.ns_moving_band_audit --out artifacts/ns-moving-band-audit-new-run`，输出目录必须不存在，使用已有固定 Lean/mathlib 和 SymPy 环境。

## 下一项有区分力的研究

应保留径向信息，寻找 m_R(K(t),t)<=d 的实际较小截止，以及与其相配的独立时间支付；或直接控制真实 Q_R/T_R_z 中的联合响应和抵消。不能从“粗包络支付不足”推导“必须强化消费者”，也不能仅凭路径相似就删去其他可能的研究路线。
