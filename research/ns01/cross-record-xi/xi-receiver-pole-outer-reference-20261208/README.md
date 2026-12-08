# 长接收区间两端的交叉功与带外参照

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 39f8d02d546361ca78699b7815440ae664e0489b，整合基准 4c1378a615bb2e6dfd4f0f55108961c19d824ceb。承接 [#328 近外侧镜像抵消](../xi-reflected-birth-shoulder-20261208/README.md)、[#326 晚段漂移](../xi-wide-receiver-reference-drift-20261208/README.md) 和 [#324 近远重组](../xi-local-endpoints-complement-work-20261208/README.md)。

对可比输运尺度且接收区间长的原组，把原到达并集上的四端功精确分成各端在自身到达域的功和交叉功。实际交叉功有接收宽度的三次衰减。各端自身的扩散参照在所有轴距上具有镜像次序，剩下的正参照可按整个外侧出生反差读取，其远侧可付任意固定份额。

## 1. 原整层与两端交叉功

沿用同一三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解以及 #323 的同父超额窗 \(W\)。固定原 \(\mathcal R_0\)、两端都在 \(W\) 及 \(\eta_t(s)\)、\(B\)、\(\rho<h_\delta(t)\)、#291 高权、#295 的 \(H>L_0\)。保留全档 \(B_nQ_n(t)\)，仍只读已按 #310 付去长滞后后的 \(d=t-s<\tau_0(W)\)。设
\[
 l=\sqrt d,\quad s\in\mathcal I_j,\quad
 \chi=\min(1,M_j^2r^2),\quad
 S=\sum_I\min(1,M_j|I|),\quad q=|J|/l,\quad J=(\zeta_L,\zeta_R).
\]
\(I\) 取同一出生水平 \(h\) 的所有区间。重点在 #324 (1) 的输运范围
\[
 r+d^{1/4}\sqrt{D(s,t)}\le\Lambda l,\qquad M_jl\le\Lambda ,
 \qquad D(s,t)=\int_s^t\|\nabla u(v)\|_{2,\mu}^2\,dv ,
 \tag{1}
\]
并取 \(q\ge1\)。原出生间隙仍给 \(M_jl\ge\sqrt{c_b}\)。出生水平外壳可任意。

令 \(K_a=K_{(\rho,\zeta_a)}\)，\(E_a=\{(R-\rho)^2+(Z-\zeta_a)^2\le h_E^2\}\)，其中原 \(h_E=H l/L_0\)，\(E=E_L\cup E_R\)。有精确的终端分解
\[
\begin{split}
 \Phi&=(K_L-K_R)\mathbf1_E=\Phi_{\rm own}+\Phi_{\rm cross},\\
 \Phi_{\rm own}&=K_L\mathbf1_{E_L}-K_R\mathbf1_{E_R},\\
 \Phi_{\rm cross}&=K_L\mathbf1_{E_R\setminus E_L}
                    -K_R\mathbf1_{E_L\setminus E_R}.
\end{split}
\tag{2}
\]
两项均用原真实 \(T^b\)、原系数 \(a_{I,J}\) 和完整出生端点差。交集部分在 (2) 展开后恰与原配对相同。以 \(\Sigma_t\) 记完整带符号出生端点和在 \(t\) 的实际传播，置 \(L_{\rm path}=r+l+d^{1/4}\sqrt{D(s,t)}\)。#320 (2) 的径向部分给
\[
 \int R^2\,d|\Sigma_t|\le C\chi S L_{\rm path}^2 .
\]
这里可只为上界把 \(\Sigma_t\) 的总变差支配到长度至多 \(L_{\rm path}\) 的出生区间差与更长区间的单端之和，然后对各项用径向矩。每项所需的 #320 初始柱长度仍与 \(L_{\rm path}\) 可比。把长区间拆成两端的额外常数由 \(M_jL_{\rm path}\ge M_jl\) 的固定下界支付。此上界与出生层外壳无关，也覆盖违反 (1) 的原组。

在 \(E_R\setminus E_L\) 上 \(Z\ge(\zeta_L+\zeta_R)/2\)，因为两到达域半径相同。故左核的轴距至少 \(|J|/2\)。右核的对应结论对称。原反角 Newton 核在 \(\xi\ne0\) 时满足
\[
 0\le K(R,\rho,\xi)\le C\rho R^2/|\xi|^3 .
\]
确实 \(R^2+\rho^2+\xi^2\pm2R\rho u\ge \xi^2\)，对倒平方根作差并乘外面的 \(Ru\) 即可。因此在 (1) 上，原交叉净功 \(Q_{\rm cross}=a_{I,J}\int\Phi_{\rm cross}\,d\Sigma_t\) 有
\[
 \boxed{\qquad |Q_{\rm cross}|\le C_\Lambda\,4H\beta_J\,S\,q^{-3}.\qquad}
 \tag{3}
\]
这里用 \(a_{I,J}\chi U_J=4H\beta_J,\ U_J=\rho\beta_J/l,\ \beta_J=1\)。更一般地，\(q\ge1\) 时 (3) 的 \(q^{-3}\) 可换为 \(l L_{\rm path}^2/|J|^3\)，常数无需 (1)。所以满足 \(|J|\ge q_{0,j}L_{\rm path}\) 的其他原组，也具有第 4 节同样的实际交叉支付，剩余的自身项仍须各自控制。下文的整窗推论保守地限于 (1)。[原共用到达域](../xi-paired-level-interval-sign-20261206/README.md) · [旋向核公式](../xi-whole-gate-axial-sign-20261206/README.md) · [原径向尾](../xi-signed-occupation-shell-load-20261208/README.md)

## 2. 各端自身参照的全距离镜像

令 \(N_a(r,z)=P_0(s,t)(K_a\mathbf1_{E_a})(r,z)\)，\(a\in\{L,R\}\)。对每个到达半径 \(R\)，\(K_a\mathbf1_{E_a}\) 关于 \(Z=\zeta_a\) 偶对称且随 \(|Z-\zeta_a|\) 非增。无漂移轴杀死参照的径向核 \(\varpi_d(r,dR)\) 为正，轴向为独立高斯。初始对称递减剖面可按正水平写成中心区间的叠加。对一个中心区间 \([-b,b]\)，热卷积在 \(x>0\) 的导数是 \(g_d(x+b)-g_d(x-b)\le0\)，其中 \(g_d(x)=(4\pi d)^{-1/2}e^{-x^2/(4d)}\)。由此对 \(x>0\)
\[
 W_a(x)=-\frac{\partial_z N_a(r,\zeta_a+x)}{\chi U_J}\ge0 .
\]
导数在两个镜像点正负相反。令
\[
 \psi(u)=\min\{u,(1+u)^{-3}\}.
\]
在 (1) 上有
\[
 W_a(x)\le \frac{C_\Lambda}{l}\psi(x/l).
 \tag{4}
\]
靠近端点用偶对称性及 \(\|\partial_{zz}N_a\|_\infty\le C\chi\rho/l^3\)。二阶界由后半段的弱 \(L^3\) 核读数 \(C\rho/l\)，配合前半段的高斯二阶导数 \(L^1\) 界 \(C/l^2\) 与径向存活因子 \(\chi\) 给出。

对 \(x\ge l\)，用 \(|g'_d(u)|\le C l^{-1}g_{2d}(u)\)。径向核时间仍为 \(d\)，额外轴向卷积只用于估计导数绝对值。按轴向位移不超过 \(x/2\) 与其补事件分割。前者可用 \(C\rho R^2/x^3\) 支配 \(K_a\)，再用 \(\int R^2\varpi_d(r,dR)\le r^2\le C_\Lambda\chi l^2\)。该径向矩也可由 \(L_{-1}R^2=0\) 与截轴停止得到。补事件的质量至多 \(C\chi e^{-c x^2/d}\)，密度至多 \(C\chi l^{-3}\)。密度使用半时刻径向存活和后半段原无漂移 Nash，额外轴向卷积保持密度上界。对 \(K_a\) 用弱 \(L^3\) 分层，补事件的读数至多 \(C\chi(\rho/l)e^{-c' x^2/d}\)。再乘导数的 \(C/l\) 得到 (4) 的远侧支。整个论证允许原 \(E_a\) 为硬截取。[原弱核与 Nash](../xi-whole-gate-axial-sign-20261206/README.md)

对一个原出生层 \(\Omega_h=\bigcup I\)，总平移 \(\Delta\) 后，左端取外点 \(\zeta_L-\Delta-x\)、镜像点 \(\zeta_L-\Delta+x\)，右端取外点 \(\zeta_R-\Delta+x\)、镜像点 \(\zeta_R-\Delta-x\)。各以 \(A_{o,a},A_{i,a}\) 表示两个位置的 \(\Omega_h\) 指示函数。令 \(B_h^{\rm own}\) 为 \(\Phi_{\rm own}\) 的原出生端点参照差除以 \(\chi U_J\)。对每个 \(I\) 以导数积分读端点差，再按两个核各自的轴向中心反射，得到
\[
 \boxed{\qquad
 B_h^{\rm own}(\Delta)
   =\sum_{a=L,R}\int_0^\infty W_a(x)
                        [A_{o,a}(x)-A_{i,a}(x)]\,dx .
 \qquad}
 \tag{5}
\]
这是分开两核后对原两端之差的精确读取。对 \(x>|J|\)，内点指相对于该端的镜像点，空间上可能已越过另一个端点。式 (5) 的符号适用于所有 \(x\)。一次原工作内各接收端的项各自保留，出生在两个接收端的作用不是同一条配对。

## 3. 跨水平读取和同一终端的漂移费用

固定 \(s,t,r,\rho,h',J\) 所对应的原层集合 \(\mathcal A_0\)，选同一总位移 \(\Delta\)，并使用 #328 的实际最小路径费用 \(\mathcal K_{\rm stack}(\Delta)\)。它包含各层自然位移的带权方差。设 \(H_\ell=(F^2-\ell^2)_+\)，\(G_\ell=\partial_z H_\ell\)，\(F=u^\theta/r\)。在两个镜像位置定义实际出生反差 \(\mu_a(x;\Delta)=[H_\ell(s,r,z_{o,a})-H_\ell(s,r,z_{i,a})]_+\)。因 (4) 对原层的到达半径任何取值都有效，在选定层上按正量读取 (5) 并扩大层积分，得到
\[
 \int_{\mathcal A_0} B_h^{\rm own}(\Delta)\,dh
 \le \frac{C_\Lambda}{l}\sum_{a=L,R}\int_0^\infty
                         \psi(x/l)\mu_a(x;\Delta)\,dx .
 \tag{6}
\]
这里沿用 #328 同一底层坐标的层蛋糕。需要保留实际净额时，直接用 (5) 的负项。特别地，若对整个外侧支持都有镜像出生，则该层的自身参照非正，即使其出生层长度大于扩散带与接收宽度。只读 \(0<x<A l\) 时，也可把 (6) 上界改写为局部变差。沿镜像两点间用 \(|G_\ell|\)，再换序，得到以 \(z_a=\zeta_a-\Delta\) 为中心的权
\[
 C_\Lambda \sum_{a=L,R}\int_{|y|<A l}
     |G_\ell(s,r,z_a+y)|\int_{|y|/l}^{A}\psi(u)\,du\,dy .
\]
内核至多为 \(C(1+|y|/l)^{-2}\)。因而 \(A l\) 之外的出生变差不出现在这份局部上界内。

早晚段比较在 \(\Phi_{\rm own}\) 上重读一次。#324 早段证明只需 \(\|P_0(d/2)\Phi_{\rm own}\|_\infty\le C\rho/l\) 及其热梯度轴权，这在 \(q\ge1\) 时由单端弱核与同一半段存活率给出。沿用固定早缓冲 \(\delta_j=\gamma M_j^{-2}\) 后，其归一化误差仍至多 \(C_{\rm e}\sqrt\gamma\,S_h\)。#326 晚段径向权 \(w_L\) 下，每个 \(K_a\mathbf1_{E_a}\) 的平方范数至多 \(C\rho^2 L\)，故同一能量证明对 \(\Phi_{\rm own}\) 给出归一化误差至多
\[
 C_\gamma\sqrt{(m_h/\chi)S_h \mathcal K_{\Sigma,h}(\upsilon_\Delta)} .
\]
这里占据 \(\Sigma_w,\omega_v\) 由原真实出生决定，两个终端读数使用同一出生测度。对 \(h\) 做 Cauchy–Schwarz，\(\mathcal S=\int_{\mathcal A_0} S_h\,dh\)，自身项的早、晚段差额有带符号合计上界
\[
 C_{\rm e}\sqrt\gamma\,\mathcal S+
 C_\gamma\sqrt{\mathcal S\,\mathcal K_{\rm stack}(\Delta)} .
 \tag{7}
\]
因此一旦实际自身净功超过 (6) 的镜像反差与早段预算，(7) 强迫同一组的真实迟段路径代价达到对应平方门槛。交叉项在真实传播上已另由 (3) 约束。[#326 径向加权条件](../xi-wide-receiver-reference-drift-20261208/README.md) · [#328 同一位移费用](../xi-reflected-birth-shoulder-20261208/README.md)

## 4. 原窗内的三项支付

沿用 #310 的 \(V(t,l)\)、\(L_j(W;\tau_0)\) 与 \(P_j^*(W)\)。写 \(L_j=L_j(W;\tau_0)\)。给定正的 \(\epsilon_{\rm cross},\epsilon_{\rm tail},\epsilon_{\rm end}\)，对每个实际原源档选
\[
\begin{split}
 q_{0,j}&=\max\{1,(C_1 L_j/\epsilon_{\rm cross})^{1/3}\},\\
 A_j&=\max\{1,(C_2 L_j/\epsilon_{\rm tail})^{1/2}\},\\
 \lambda_j&=\min\{1/2,(\epsilon_{\rm end}/(C_3 L_j))^{1/2}\}.
\end{split}
\tag{8}
\]
\(L_j=0\) 时第三项取 \(1/2\)。\(C_1,C_2,C_3\) 由以下实际常数及原出生变差和控制选择。只在 (1) 且 \(q\ge q_{0,j}\) 的完整原组上应用本稿的交叉与自身分解。

- **实际交叉功。** (3) 对该原组的绝对功用 \(Cq_{0,j}^{-3}4H\beta_J S\) 支配。从原 \(4H\beta_J\,d\lambda\) 积分，消去四端系数中的水平因子，出生用 \(D_j^*(s)=\min(D_c,M_j\int r|G_0|d\mu)\)，接收用 \(V(t,l)/l\)。保留原门，按 #310 得 \(C\sum_j q_{0,j}^{-3}P_j^*L_j\le\epsilon_{\rm cross}P_c(W)\)。
- **自身参照的远镜像差。** \(x\ge A_j l\) 时，(6) 以 \(\sum_a\int_{\mathbb R}|G_\ell(s,r,z)|dz\) 支配固定两点的正差。尾核积分为 \(\int_{A_j}^\infty(1+u)^{-3}du=1/[2(1+A_j)^2]\)。同样经过原门得 \(C\sum_j (1+A_j)^{-2}P_j^*L_j\le\epsilon_{\rm tail}P_c(W)\)。
- **自身参照的近端镜像差。** \(0<x<\lambda_j l\) 时用 \(\psi(x/l)\le x/l\)，积分给 \(\lambda_j^2/2\)。这付得至多 \(C\sum_j\lambda_j^2P_j^*L_j\le\epsilon_{\rm end}P_c(W)\)。

后一、二项在同一端的镜像距离域不交。在这两个范围，对原参照用非负上界。中间 \(\lambda_jl\le x\le A_jl\) 的参照仍读取 (5) 的正负差。三项均使用原全档 \(B_nQ_n(t)\) 和实际选中时间，尺度阈值只用于上述完整原组或其参照内的精确分账。

令 \(a_W=\int_W A_{\rm in}\)。沿 #324 取 \(\sqrt{\tau_0}=C_{\rm lag}a_W/\epsilon_{\rm lag}\)，已在外层支付 \(\epsilon_{\rm lag}P_c(W)\)。由 \(d_{jn}\ge c_bM_j^{-2}\) 及 \(V\le A_{\rm in}\)，有 \(L_j\le C M_ja_W\)。在 (1) 下 \(l\le \sqrt{\tau_0}\)，且 \(M_jl\le\Lambda\)，因此
\[
 A_jl\le l+C_{\Lambda,\epsilon_{\rm tail}}\sqrt{a_W l}
          \le C_{\Lambda,\epsilon_{\rm tail},\epsilon_{\rm lag}}a_W .
 \tag{9}
\]
同理 \(q_{0,j}l\le l+C_{\Lambda,\epsilon_{\rm cross}}a_W^{1/3}l^{2/3}
\le C a_W\)。这里的物理距离相对于相应移后接收端点测量。沿原不交晚窗，\(A_{\rm in}\) 受实际旋流梯度耗散控制，故 \(a_W\to0\)。尺度倍数 \(A_j,q_{0,j}\) 可以增大。[#310 实际接收时限](../xi-pair-width-receiver-gate-20261208/README.md) · [#324 实际滞后支付](../xi-local-endpoints-complement-work-20261208/README.md)

## 5. 互补余额的原读数

依 #328 保留 #323 的原互补项 \(R_{\rm other}\)。令 \(\mathscr G\) 为原不可比部分中满足 (1) 的原组，\(\mathscr A\subset\mathscr G\) 为其中 \(q\ge q_{0,j}\) 的完整原层。对 \(\mathscr A\) 使用 (2)，对 \(\mathscr G\setminus\mathscr A\) 保留 #324 的近远净功。令 \(B_{\mathscr A}^{\rm mid}\) 为 \(\mathscr A\) 的所有 (5) 中间镜像距离上的有符号参照，\(D_{\mathscr A}^{\rm own}\) 为同一终端 \(\Phi_{\rm own}\) 的实际早、晚段有符号差额。全部按原积分权计量。则
\[
\begin{split}
 R_{\rm other}(W)\le{}&
 R_{\rm tr}(W)+R_{\mathscr G\setminus\mathscr A}^{\rm near}(W)
 +\sum_{\rm low}(\mathcal B_C+\mathcal E_C)\\
 &+B_{\mathscr A}^{\rm mid}+D_{\mathscr A}^{\rm own}
 +(\epsilon_{\rm far}+\epsilon_{\rm cross}+\epsilon_{\rm tail}
       +\epsilon_{\rm end})P_c(W).
\end{split}
\tag{10}
\]
\(\epsilon_{\rm far}\) 仅在 \(\mathscr G\setminus\mathscr A\) 上使用，长滞后的 \(\epsilon_{\rm lag}\) 仍在 #323 外层。新参照上的三段与旧真实近远支付作用于不同的精确积分。只有 (5) 的中间镜像差额和 (7) 的真实漂移需要在 \(\mathscr A\) 这一长接收范围继续承担余功。[#323 互补余额](../../ns01-signed-budget-retrospective-20261208.md) · [#328 原计量](../xi-reflected-birth-shoulder-20261208/README.md)

实质推进是把长接收区间的任意远外侧参照改写为对称位置的出生反差，并在原超额窗上支付实际交叉、远镜像差和薄近端参照。未匹配的中间轴距可以继续为正。考虑只在左端外侧一段、镜像位置没有出生的剖面，即使另一接收端趋于很远，左端自身参照也仍可给正功。这是核与切片范围的检验。持续同父净功仍需实际旋流演化来判断。下一项应把中间镜像差额与真实漂移读到同一源档覆盖上，查二者在原晚窗是否能同时累计到固定份额。整份 \(R_{\rm other}\)、原 \(P_c/256+C\) 及首次奇异同族 Hall 仍开放。

证据为内部解析及 [25,825 组有限有理复算](check.py)，覆盖原到达并集、交叉核几何、全距离带符号镜像、局部积分权与原窗费用。连续推导待独立复核。实时 BRK 根契约仍限归一化周期瞬时场。
