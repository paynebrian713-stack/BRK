# 同一出生区间的跨滞后平方与物理重叠

2026-12-09（Asia/Shanghai），NS-01 / Ξ。基准 34e282e39542da16bf04ee7b5c2bcad82633b5e2，承接 [#352 整窗出生区间分解](../xi-whole-window-source-pair-renewal-20261209/README.md)。固定同一全空间、无外力、黏性一、有限能量、环量有界的严格轴对称强父解，固定原门 \(B,\eta\)、内区、阈值、峰值档、实际全段漂移和 \(\mathcal R_0\) 的整四端掩码。以下只在原积分中分组。证据为内部解析推导和有限复算，连续部分待独立复核。BRK 在线连接返回会话终止，未刷新形式验收。

## 1. 同一出生对上的可加接收上界

固定正规超额窗 \(W\)。沿用 #352 的 \(w_I=(\ell^2+h)/S_I\)、\(Y_I=\sqrt{w_I}\Delta_I\)、原活跃轴向耗散 \(\|X\|_2^2=P_z^>(W)\le P_c(W)\) 与 \(\mathcal R_0(W)=2\langle X,Y\rangle\)。出生对上的积分仍是 \(ds\,dr\,dh\) 加区间计数。设 \(\lambda=\sqrt{t-s}\)，以 \(j=j(s)\) 表示出生档，定义
\[
 \xi_I=\chi_j(r)\min(1,M_j|I|),\qquad
 d\Lambda=2\mathbf1_B(t)\mathbf1_{\{\rho<h_\delta(t)\}}\rho^2\,d\rho\,dh'\,dt
\]
并对接收区间 \(J\) 计数。以 \(A(t)\,dt\) 表示 \(d\Lambda\) 的时间边缘。由全变差 coarea，\(A(t)=\mathbf1_B(t)\int_{\rho<h_\delta(t)}\rho|G_k(t)|\,d\mu\)，故 \(a_W=\int_W A(t)dt\) 受同窗真实物理耗散限制。令 \(\Theta_\eta(s)=\int_{W\cap\{t>s\}}\eta_t(s)A(t)dt\)。

取原接收的任一可测分割 \(V_i(s,I)\)，每个 \(I,J\) 的两个出生端和两个接收端一起分配。只在实际原门非空的地方积分。设
\[
 \Psi(\lambda,\rho,J)=
 \min\left\{\frac1\lambda,\ \frac{1+\log_+(\rho/\lambda)}{\rho},
                         \ \frac{|J|}{\lambda^2}\right\},
 \qquad
 m_i(s,I)=\int_{V_i(s,I)}\eta_t(s)\Psi(\lambda,\rho,J)\,d\Lambda .
\]
由 #295 (7)–(8)，先冻结共同终端 \(\Phi_J=(K_{y_L}-K_{y_R})\mathbf1_E\)，再比较出生两端，得到出生因子 \(\xi_I\)，并保留另两项 \(\rho/\lambda,\rho|J|/\lambda^2\)。在同一个出生短窗末端 \(v_0\) 处，剩余传播时长与 \(t-s\) 可比。对两个非负核分别用 #346 (1)–(2) 的物理 Nash 和环向对数界，额外得到 \(C(1+\log_+(\rho/\lambda))\)。三种界都作用于同一个冻结终端，随后用同一出生短窗梯度。除掉已经进入 \(d\Lambda\) 的一个 \(\rho\)，有
\[
 |Y_{I,i}| \le C\sqrt{w_I}\,\xi_I\, m_i(s,I).
\tag{1}
\]
这一步把 #346 的圆环上界用到完整 \(\mathcal R_0\) 的原四端，而且保留了出生配对梯度。式 (1) 的上界可以放宽原掩码，实际 \(Y_{I,i}\) 保持原掩码与符号。[#295 (7)–(8)](../xi-paired-level-interval-sign-20261206/README.md) · [#346 (1)–(3)](../xi-near-transport-ring-budget-20261209/README.md)

由 \(w_I\le(\ell^2+h)/|G_\ell(z_L)|\) 和逐端 coarea，
\[
 U(s):=\int\sum_I w_I\xi_I^2\,dr\,dh
 \le \int\chi_j(r)^2 F(s,r,z)^2\,dr\,dz
 \le 2D_c(s).
\tag{2}
\]
例如同一批组的任意带符号组合 \(\sum_i c_iY_i\)，\(|c_i|\le1\)，其范数受 (1) 的正和控制。更强地，对两族 \(\mathcal A,\mathcal B\)，直接在同一出生区间取绝对值给
\[
 \sum_{i\in\mathcal A,\ j\in\mathcal B}|\langle Y_i,Y_j\rangle|
 \le C\int w_I\xi_I^2
 \Big(\sum_{i\in\mathcal A}m_i(s,I)\Big)
 \Big(\sum_{j\in\mathcal B}m_j(s,I)\Big).
\tag{3}
\]
接收各组的正包络在同一对上相乘，出生耗散只出现一次。对可数分割用非负单调极限。在正规窗，出生时差下界给统一有限包络，故极限与原配对一致。

## 2. 支付完整余项中的长滞后、大半径及薄接收对

给定 \(\epsilon>0\)，以下三部分顺次取互补，按 (1)–(2) 合计可使 \(\|\sum_{\rm out} |Y_i|\|_2\le\epsilon\sqrt{P_c(W)}\)，其中绝对值逐出生对取，删去的是原真实净功。常数 \(C_*\) 足够大且只依赖已有核界。

1. **长滞后。** \(\lambda\ge C_*\Theta_\eta(s)/\epsilon\) 的 \(m\) 合计至多 \(\epsilon/C_*\)，直接用 \(1/\lambda\) 积分。零接收质量的行贡献为零。
2. **大接收半径。** 记 \(A_R(t)=\int_{\rho\ge R} d\Lambda/dt\)、\(a_R=\|A_R\|_1,b_R=\|A_R\|_2\)。实际轴向旋流耗散给 \(Rb_R\le 2\sqrt{E_0D_{z,0}(W)}\)，其中 \(E_0=\sup_{t\in W}\|u^\theta(t)\|_{2,\mu}^2,\ D_{z,0}(W)=\int_W\|\partial_z u^\theta(t)\|_{2,\mu}^2dt\)。因 \((1+\log_+(\rho/\lambda))/\rho\) 随 \(\rho\) 非增，先把 \(t-s\) 的对数在 \(L_0=a_R/b_R\) 分开，再用 \(\int_0^\infty \log_+(L_0/\sqrt d)^2\,dd=L_0^2/2\)，得到一致的包络
\[
 \sum_{\rho\ge R}m_i(s,I)\le
 \frac{C}{R}a_W\left(1+\log_+\frac{2\sqrt{E_0D_{z,0}(W)}}{a_W}\right).
\]
零质量时取零。用了 \(a(1+\log_+(b/a))\) 对两个变量非减。故取右端的括号量乘 \(C_*/\epsilon\) 为半径 \(R_\epsilon(W)\)，该部分包络一致小。这个半径随晚窗缩至零。
3. **薄接收区间。** \(|J|\le \epsilon\lambda^2/(C_*\Theta_\eta(s))\) 的整对用 \(|J|/\lambda^2\)，对当前出生处合计同样至多 \(\epsilon/C_*\)。这项保留真实轴向接收宽度；先扣长滞后和大半径后才取它。

任何再分组都保有这些外层的**绝对平方**上界。特别地，(3) 给 \(\sum_{\rm out,out}|\langle Y_i,Y_j\rangle|\le\epsilon^2P_c(W)\)。混合项有上界 \(\epsilon\sqrt{P_c(W)}\,\|\sum_{\rm core}|Y_j|\|_2\)，其大小仍依赖核心。原预算下可直接对 \(X\) 支付外层，\(|2\langle X,Y_{\rm out}\rangle|\le2\epsilon P_c(W)\)，因此若 #352 原窗达到 \(\beta P_c(W)+K\)，核心必须有
\[
 2\langle X,Y_{\rm core}\rangle
 \ge(\beta-2\epsilon)P_c(W)+K .
\tag{4}
\]
\(X\) 仍是原出生导数，未换用各组各自的耗散。也可以保留外层平方界与 (3) 一同使用。所有费用都从原 \(1/256\) 内扣除。[原长滞后的单功支付](../xi-fresh-signed-work-windows-20261208/README.md)

## 3. 跨滞后衰减落在真实的共同出生时段

对核心按真实时差 \(t-s\in[d,2d)\) 再分组，记 \(Y_d\)。在 #352 的原接收掩码下，可以对该组保留任意接收半径子组。取 \(D\ge4d>0\)。分别以 \(\Psi\le d^{-1/2}\) 和 \(D^{-1/2}\) 放大该两组，利用 (3) 展开两个接收时刻。因为固定 \(t,t'\) 的共同出生只能在
\[
 I_{d,D}(t,t')=W\cap[t-2d,t-d]\cap[t'-2D,t'-D],
\]
得到
\[
 |\langle Y_d,Y_D\rangle|
 \le\frac{C}{\sqrt{dD}}
 \iint_{\substack{t,t'\in W\\D/2\le t'-t\le2D}}
    A(t)A(t')\int_{I_{d,D}(t,t')}U(s)\,ds\,dt\,dt'.
\tag{5}
\]
径向子组可用各自 \(A\)；共同出生的积分仍留下原 \(\xi_I^2\) 权。时间重叠长度至多 \(d\)。若能在实际重叠上控制出生密度平均 \(d^{-1}\int_{I_{d,D}}U\,ds\)，则 (5) 给出明确的 \(\sqrt{d/D}\) 衰减，乘以该尺度实际接收时差上的质量乘积。更精确地可以在 (3) 的积分内保留原门的两份权、宽度与到达要求，再证明加权平均。已有 \(U\le2D_c\) 和每窗物理耗散趋零尚未给这种局部平均。

将每个滞后档的各半径组先合计。若令 \(\mathcal M^-U(t)=\sup_{h>0}h^{-1}\int_{t-h}^t U(s)ds\)（\(U\) 在窗外取零），(5) 的内层至多 \(2d\,\mathcal M^-U(t)\)。固定 \(t,t'\)，\(D\) 由 \(t'-t\) 唯一定位到有限个相邻二进档，且 \(\sum_{d\le D/4}\sqrt{d/D}\) 有界。因此全部远隔交叉和可由一个共同的加权量控制
\[
 \sum_{D\ge4d}|\langle Y_d,Y_D\rangle|
 \le C a_W\int_W \mathcal M^-U(t)A(t)\,dt .
\tag{5a}
\]
相邻滞后档可以用两档对角平方的和控制。式 (5a) 给的是对全部远隔项的一个充分目标；它和对角项仍须合起来使用同一个 \(P_c\)。

原 \(H>L\) 还提供一个可直接用于 (3) 或 (5) 的共同出生限制。令 \(L_{\rm cut}\) 为 #295 的固定 \(H\) 阈值，\(\Gamma_*=\|\Gamma\|_{L^\infty([a,T_*))}\)。若 \(\Gamma_*>0\)，每个有读数的接收须满足
\[
 \frac{\rho}{t-s}>
 \left(\frac{m_a L_{\rm cut}}{g_I\Gamma_*}\right)^2
 \frac{r}{\chi_j(r)^2}.
\tag{6}
\]
由 \(g_J\le\Gamma_*\) 直接推出。两组读同一 \(I\) 时必须同时通过，故用两组 \(\rho/(t-s)\) 上界中较小者筛选共同出生对。\(r/\chi_j(r)^2\) 在 \(r=1/M_j\) 取最小值 \(1/M_j\)。这能严格排除部分低 \(\rho/(t-s)\) 跨组，不假设两段的读数异号。若环量为零，原高阈值源为空。

还有一份仅在接近门槛时出现的实际平方小性。对组 \(i\) 用 \(v_i(s)\) 上界该组的 \(\rho/(t-s)\)，令 \(A_i^*(s)=\Gamma_*^4 M_j v_i(s)/(m_a^2 L_{\rm cut}^2)\)。对读同一个 \(I\) 的两组 \(i,k\)，取 \(b=\min(A_i^*,A_k^*)\)。由 (6) 和 \(g_I\le\Gamma_*\)，共用出生半径满足 \(b^{-1/3}<M_jr<b\)，\(b\le1\) 时为空。令 \(q=\log r\)，\(f(q,z)=e^{q/2}F(s,e^q,z)\)，则
\[
 \|f\|_{L^2_q(L_z^2)}^2+\|\partial_qf\|_{L^2_q(L_z^2)}^2\le C D_c(s).
\]
用一维 Sobolev 的 \(L^\infty_q(L_z^2)\) 控制，以及该径向区间的对数长度 \((4/3)\log b\)，(2) 的共用项可换成 \(C\min(1,\log b)D_c(s)\)。将这个量与两组 \(m_i,m_k\) 的逐出生时刻上界一同投入 (3)，便能支付近门槛的共用出生密度，且不需要各组的空间分离或符号独立的假设。门槛远上方仍待检验。

仅凭各组接收不交与 \(\int A<\infty\)，不存在 (5) 所需的平均界。举例在包络层把接收质量 \(a_n=\sqrt{d_n}\) 放在与同一出生段对应的互不相交滞后组，\(d_n\) 几何递减，出生密度集中在宽度远小于最小 \(d_n\) 的时间段。总接收质量由最大尺度控制，每个组的 \(a_n/\sqrt{d_n}\) 同阶，共用出生的正包络乘积不会因跨度增大而变小。这个有限模型只检验用这些边缘总量推导衰减的办法；同父 NS 的原高权、环量和符号可能进一步限制它。

**实质进展。** (1)–(4) 将旧的分支单功上界提升为完整四端余项的配对平方控制，支付任意细分的外层，并保持原超额 \(K\) 在核心。核心的跨组项现在有 (5) 的真实时间交集以及 (6) 的共同出生支撑。下一次检验应把两者结合，证明或否证核心上与实际接收时差加权的出生密度平均。若该平均因实际原门的高出生档仍可过大，需在完整核心保留源与接收的有符号失配。原 \(P_c/256+C\)、续解桥和同族 Hall 仍开放。

有限复算覆盖 11,200 组原门径向不等式与共用支撑比较、4,644 组真实时差几何交集及 16,807 组绝对交叉计量。连续核估计与极限仍为解析推导。
