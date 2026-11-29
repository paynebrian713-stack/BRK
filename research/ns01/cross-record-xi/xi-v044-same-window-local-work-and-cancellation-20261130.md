# Ξ v0.44 原首达窗内的局部正功与周边抵消

2026-11-30（Asia/Shanghai）。NS-01，推导基准 main 751130e32c94948b29de23b2161c9aa8f706779a。直接输入为 [Ξ v0.43 的有界热龄同窗源](xi-v043-bounded-age-swirl-source-and-labelled-arrival-20261130.md)、[实际出生与接收矩阵](radial-local-matched-balance-offdiagonal-separator-20261129.md)、[NS-154 的匹配功与耗散年龄](../radial-stretch/NS-154-matched-threshold-memory-20261129.md) 和 [NS-155 的实际传播](../radial-stretch/NS-155-two-clock-memory-20261129.md)。本轮检验 v0.43 的同一来源能否在原首达间隙内同时给出有符号到达与正压缩功，并量化相邻接收区的抵消。

## 1. 原记录上的结论

取 v0.43 的同父实际精确峰值首达，有界热龄 \(B_n(\kappa)\le A_*\)，峰值速度 \(M_n\to\infty\)。保留其假设首次不可续、正黏性取一、全空间轴对称、有限能量、环量有界及正规至记录时刻的前件。原物理窗记为 \(I_n\)。固定 v0.43 的 \(c_0\)，每窗的物理阈值允许 \(0<k\le\ell\le c_0 M_n^2\)，在该窗内固定。写 \(F=u^\theta/r\)、\(H_j=(F^2-j^2)_+\)。

从 v0.43 的实际源小窗中选一个离轴中心，取统一的小参数 \(\delta>0\)。存在宽 \(O(\delta/M_n)\)、历时 \(\delta^2/M_n^2\) 的内窗，出生截断 \(p\) 在其空间中心附近为一。响应 \(\Omega_p\) 在内窗开始时零生，只分配原高源密度 \(pH_\ell\) 的轴向导数，保留实际子午漂移和 NS-155 的全空间 Hodge 恢复 \(U_p=-\partial_z(-L_5)^{-1}\Omega_p\)。伴随标签来自其余实际密度与出生时间。

在同一内窗的后半段 \(J\subset I_n\)，有两个光滑实际接收权 \(0\le q\le Q\le1\)。\(q\) 在出生区轴向一侧，支撑与 \(p\) 不交，距离为 \(O(\delta/M_n)\)。\(Q\) 是围绕出生区、覆盖 \(q\) 的径轴截面圆形权。令 \(\sigma\) 为 v0.43 实际源小窗中 \(\partial_z H_\ell\) 的符号，\(\hat t\) 为 \(J\) 的终点，定义
\[
\mathcal A_q=\sigma\int q\,\Omega_p(\hat t)\,r\,dr\,dz,\qquad
\mathcal W_R=-\int_J\!\int R\,U_p H_k\,r^2\,dr\,dz\,dt .
\]
则有统一正数 \(c,C\)，使
\[
\mathcal A_q\ge c\delta^3,\qquad
c\delta^6\le\mathcal W_q\le C\delta^6,\qquad
\mathcal W_Q\le-c\delta^6 .
\tag{1}
\]
这些常数可在所有充分高的有界热龄记录和上述阈值范围内统一，\(\delta\) 可统一固定。原临界耗散在同一个 \(q,J\) 上为
\[
P_c^q(J)=\int_J\!\int q\bigl(r^2|\nabla F|^2+F^2/2\bigr)\,dr\,dz\,dt .
\]
它可上下夹在 \(c\delta^4\) 与 \(C\delta^4\) 之间。因此 \(\mathcal W_q/P_c^q(J)\) 的量级为 \(\delta^2\)。加回周边 \(Q-q\) 的实际接收功后，同一个出生标签在 \(Q\) 上的功严格为负。同一批内窗可取 \(\delta\) 为任一足够小的固定值，式 (1) 以其明示幂次成立。

## 2. 实际传播及 Hodge 恢复的局部极限

先用 v0.43 的峰值单位，以下本节的 \(r,z,s\) 均为该单位。\(F\) 和阈值分别是物理量除以 \(M_n^2\) 后的值，仍用 \(H_j\) 表示相应密度。取 v0.43 小窗的内点 \((r_b,z_b,s_b)\)，使各记录均有统一的空间内侧余量和后续时间余量，且 \(r_b\ge r_0>0\)。记中心密度与源为
\[
a_\ell=H_\ell(r_b,z_b,s_b),\qquad a_k=H_k(r_b,z_b,s_b),\qquad
g_\ell=\partial_z H_\ell(r_b,z_b,s_b).
\]
两密度有统一正下界，\(|g_\ell|\) 亦然。整块小窗严格超阈值，故这三个读取所需的空间和时间模量由 v0.43 使用的有界 mild 平滑一致控制。[KNSS，Proposition 4.1](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf)

在子午平面再取
\[
X=(r-r_b)/\delta,\qquad Y=(z-z_b)/\delta,\qquad \tau=(s-s_b)/\delta^2.
\]
选径轴截面上的固定光滑圆形函数 \(p_0\)，\(0\le p_0\le1\)，支撑于单位圆，在半单位圆上为一。实际 \(p=p_0(X,Y)\) 在 \(0\le\tau\le1\) 出生区间内启用。其整个 \(\partial_z(pH_\ell)=p\partial_zH_\ell+(\partial_z p)H_\ell\) 都进入传播。内核开集上源就是原 \(\partial_zH_\ell\)。为检验符号来源，再记 \(\Omega_{\rm int}\) 为仅由其中 \(p\partial_zH_\ell\) 贡献的响应。它是此标签内部的线性分项，原出生分区仍按 \(pH_\ell\) 定义。

在五维笛卡尔坐标中放大圆环上一点 \(x_b=(r_b e_1,z_b)\)，以 \(y=(x-x_b)/\delta\) 记平移放大坐标。子午平面是 \((y_1,y_5)\)。令 \(Z_\delta=\delta^{-1}\Omega_p(s_b+\delta^2\tau,x_b+\delta y)\)，\(Z_\delta^{\rm int}=\delta^{-2}\Omega_{\rm int}(s_b+\delta^2\tau,x_b+\delta y)\)。两者满足零初值和扩散 \(\Delta_5\)，漂移为 \(\delta b^\uparrow\)，有界于 \(\delta\)。前者的源是 \(\partial_{y_5}(pH_\ell)\)，后者的源是 \(p\partial_z H_\ell\)，此处的 \(\partial_z\) 在峰值单位中取导。原坐标关系 \(L_5=\partial_{rr}+(3/r)\partial_r+\partial_{zz}\)、\(U_p=-\partial_z(-L_5)^{-1}\Omega_p\) 消去轴项后就是五维热和 Newton 恢复。[Hou–Jin–Liu，式 (2.3)–(2.5)](https://users.cms.caltech.edu/~hou/papers/HJL-JNLS-2017.pdf)

在每个固定紧集上，圆环的径向坐标满足
\[
\frac{|r_be_1+\delta(y_1,\ldots,y_4)|-r_b}{\delta}\longrightarrow y_1 .
\]
两个源分别与 \(a_\ell\partial_Y p_0(y_1,y_5)\)、\(g_\ell p_0(y_1,y_5)\) 相差 \(o(1)\)。这里和下文的 \(o(1)\) 随 \(\delta\downarrow0\)，对记录、中心和所述阈值一致，允许 \(a_\ell,a_k,g_\ell\) 依实际记录取值。

为保留真实漂移，考虑任一上述零初值方程 \((\partial_\tau+\delta b^\uparrow\cdot\nabla_5-\Delta_5)Z=f\)。从 \((\tau,y)\) 读回时间，以 \(\mathcal X_\theta\) 表示由 \(y\) 出发、扩散 \(\sqrt2\,dB_\theta\)、漂移 \(-\delta b^\uparrow(\tau-\theta,\mathcal X_\theta)\,d\theta\) 的过程。对 \(Z(\tau-\theta,\mathcal X_\theta)\) 应用 Itô 公式得
\[
Z(\tau,y)=\int_0^\tau {\mathbb E}\,f(\tau-\theta,\mathcal X_\theta)\,d\theta,\qquad
|\mathcal X_\theta-y-\sqrt2 B_\theta|\le\delta\theta .
\tag{2}
\]
升维实际漂移光滑有界，且两个源在真实小窗光滑和统一有界，公式可先停在大球再由有界性取极限。由 (2) 的紧集比较与统一高斯尾，得到局部一致收敛
\[
Z_\delta=a_\ell\partial_Y B_\tau+o(1),\qquad
Z_\delta^{\rm int}=g_\ell B_\tau+o(1),
\qquad
B_\tau=\int_0^\tau e^{h\Delta_2}p_0\,dh .
\tag{3}
\]

Hodge 恢复还需要统一远端控制。令 \(R_b=r_b/\delta\)，并写
\[
d_\delta(y)^2=(|R_b e_1+(y_1,\ldots,y_4)|-R_b)^2+y_5^2.
\]
这是点到放大圆环的距离平方。真实两源都只在 \(d_\delta\le1\) 支撑。由 (2) 的位移界可得 \(|Z_\delta|+|Z_\delta^{\rm int}|\le C\exp(-c d_\delta^2)\)，对 \(0\le\tau\le1\) 一致。任意半径 \(R\ge1\) 的五维球内，此高斯权的积分至多 \(CR^3\)。证明是对 \(y_5\) 与四维径向变量积分，只须用四维半径 \(v\) 球面在任意半径 \(R\) 的球内的三维面积至多 \(CR^3\)。若 \(v\le2R\)，用总面积即可；若 \(v>2R\)，以交集内一点为中心放入弦半径 \(2R\) 的球冠，使用球冠面积界。余下两个高斯积分均为常数。

五维算子 \(-\partial_{y_5}(-\Delta_5)^{-1}\) 的核为 \(y_5/(|\mathbb S^4||y|^5)\)。其近端奇性可积，外部逐环的绝对尾由上段估计求和为 \(O(R^{-1})\)。因此 (3) 可通过这个真实全空间 Newton 导数。对极限，三维切向积分给 \(4\pi/(3(X^2+Y^2))\)，与 \(|\mathbb S^4|=8\pi^2/3\) 合并，得到核 \(Y/(2\pi(X^2+Y^2))\)，即二维算子 \(-\partial_Y(-\Delta_2)^{-1}\)。用 \(\psi_\tau=(-\Delta_2)^{-1}B_\tau\) 的径向势表示，得到
\[
\begin{split}
\delta^{-2}U_p
 &=a_\ell(-\partial_{YY}\psi_\tau)+o(1),\\
\delta^{-3}U_{\rm int}
 &=g_\ell(-\partial_Y\psi_\tau)+o(1).
\end{split}
\tag{4}
\]
式 (3)–(4) 是同一正黏性父解上的小尺度近似，\(\delta\) 选定后需使用实际响应。二维势允许对数增长，所用导数由 Newton 导数唯一给出。

## 3. 接收方向及两种符号

\(B_\tau\) 是二维圆形正函数。令 \(R=\sqrt{X^2+Y^2}\)，其势满足
\[
\psi_\tau'(R)=-R^{-1}\int_0^R v B_\tau(v)\,dv .
\]
在轴向点 \((0,\pm L)\)，\(L>1\)，
\[
-\partial_{YY}\psi_\tau=B_\tau(L)-L^{-2}\int_0^L vB_\tau(v)\,dv .
\tag{5}
\]
取 \(L=6\)。令 \(m=\int_{\mathbb R^2}p_0>0\)。当 \(0<\tau\le1\) 时，\(B_\tau(L)\le m\tau e^{-(L-1)^2/4}/(4\pi)\)，因为对 \(0<h\le1\)，热核在距离至少 \(L-1\) 处的上界由 \(h=1\) 给出。\(L\) 外热质量至多 \(m\tau e^{-(L-1)^2/4}\)，所以 \(2\pi\int_0^L vB_\tau(v)\,dv\ge m\tau(1-e^{-(L-1)^2/4})\)。代入 (5)，得 \(-\partial_{YY}\psi_\tau\le-m\tau/(8\pi L^2)\)。另由热核的轴向导数，\(\partial_Y B_\tau\) 在这两点严格与 \(Y\) 异号。

取 \(\sigma=\operatorname{sgn}g_\ell\) 以及接收点 \((0,-\sigma L)\)。在该点 \(g_\ell(-\partial_Y\psi_\tau)=-|g_\ell|L^{-1}\int_0^L vB_\tau(v)\,dv<0\)，且 \(\sigma g_\ell B_\tau>0\)。故在 \(\tau\in[1/2,1]\) 的一个统一小接收圆内，(3)–(4) 给出四个严格下界
\[
\sigma\Omega_p\ge c\delta,\qquad -U_p\ge c\delta^2,\qquad
\sigma\Omega_{\rm int}\ge c\delta^2,\qquad -U_{\rm int}\ge c\delta^3 .
\tag{6}
\]
选择固定接收函数 \(q_0\) 于此圆内，反射按 \(\sigma\) 选侧，\(q=q_0(X,Y)\)。\(\delta\) 足够小即可使源区和接收区均在原实际首达小窗内。源标签的主要局部阶数来自截断边缘。选定此侧后，实际内部源分项与全标签的到达及压缩功同号，且内部源独自产生的到达与功分别至少为 \(c\delta^4\) 与 \(c\delta^7\)。这些幂次来自 (6) 与下节的物理权重。

现在取围绕出生区的圆形非负 \(Q_0(X,Y)\)，在半径 \(L+1\) 内为一，支撑于半径 \(L+2\)，令 \(Q=Q_0(X,Y)\)。再缩小统一 \(\delta\) 可使整个支撑都留在原源小窗。在每条圆周上，\(-\partial_{YY}\psi_\tau\) 的角平均恰为 \(B_\tau/2\)。因此
\[
\int_{\mathbb R^2}Q_0(-\partial_{YY}\psi_\tau)\,dX\,dY
=\tfrac12\int_{\mathbb R^2}Q_0B_\tau\,dX\,dY>0.
\tag{7}
\]
真实权 \(r^2 H_k=r_b^2a_k+o(1)\) 在 \(Q_0\) 的支撑上一致成立。由 (4) 与 (7)，\(-\int Q U_pH_k r^2\,dr\,dz\) 的首项为负，且 \(\tau\in[1/2,1]\) 时有统一负上界 \(-c\delta^4\)。同一出生标签在同一接收时段上，\(Q-q\) 的周边负功足以抵消 \(q\) 的正功。所有接收权均乘实际接收密度 \(H_k\)。

## 4. 原物理量与比较对象

峰值单位中，\(ds=\delta^2d\tau\)，\(dr\,dz=\delta^2dX\,dY\)，并且在这些区域内 \(r\) 有正的上下界。于是到达、功、临界耗散的 \(\delta\) 幂次分别是 \(\delta^3,\delta^6,\delta^4\)。其中接收区的 \(H_k\) 与 \(F^2/2\) 有统一下界，\(|\nabla F|\) 有统一上界。还原物理单位时，\(\Omega_p\) 乘 \(M_n^3\)，\(r\,dr\,dz\) 乘 \(M_n^{-3}\)。\(U_p,H_k,r^2dr\,dz\,dt\) 分别乘 \(M_n^2,M_n^4,M_n^{-6}\)。临界耗散的两项各乘 \(M_n^4\)，而 \(dr\,dz\,dt\) 乘 \(M_n^{-4}\)。由此得到 (1) 的原物理下界及 \(\mathcal W_q/P_c^q(J)\) 的双边比较。所有出生与接收时刻均在原 \(I_n\) 内。

相对原全窗 \(P_c(I_n)\)，分母还要求局部份额 \(P_c^q(J)/P_c(I_n)\) 的下界。缩放和两符号计算只绑定瞬时空间几何及短物理时间，NS-154 的真实全局耗散年龄由整条实际历史累计。本轮控制的是接收区的同段耗散。全窗份额与相对于 NS-154 阈值的累计年龄仍需从原父解取得。

## 5. 实质进展评估

- **新成立的局部配对。** 每个足够高的有界热龄实际首达内，可用同一正黏性物理标签，在同一接收区取到带原源符号的到达和正压缩功。该功与该区同段真实临界耗散的比例在记录间统一。实际内部源与全标签在选定方向符号一致。
- **定量抵消。** 同一标签在覆盖来源与正功区的圆形接收窗上给出 \(-c\delta^6\) 的净功。扩大接收范围必须支付真实的负列，故单个正列无法直接作为覆盖整窗的净正支付。本结论把 NS-154 的瞬时自抑制推进到实际有限内窗的周边净功，并明确了这个局部正列所需支付的周边负功。
- **下一有限项。** 对同一 \(Q\) 及整个原 \(I_n\)，追踪其余出生标签的实际净功，优先计算 NS-154 长耗散年龄查询的贡献能否抵消这里的局部负量。获得全窗比例还要求临界耗散份额证据。发散热龄与早期耗散尾仍开放。
- **证据。** 核对原出生分区、实际 Hodge 方程、平面核及原物理权重。手工解析推导待独立复核。在线 BRK 未公开 NS-01 的同父历史契约，本轮依据仓库固定版本。
