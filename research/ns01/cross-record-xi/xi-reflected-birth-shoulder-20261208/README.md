# 外侧出生的镜像抵消与共同位移费用

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 97868ac335c5f7701101da9af9fb34d7b3176ae0。承接 [#326 原接收区间的负参照](../xi-wide-receiver-reference-drift-20261208/README.md) 和 [#324 近处重组](../xi-local-endpoints-complement-work-20261208/README.md)。

在端点外侧一个扩散尺度内，镜像内侧的实际同水平出生可直接抵消外侧参照。以一个跨水平共同位移比较时，未抵消的近外侧正参照可由出生轴向变差支付，其上界随归一化外侧宽度平方缩小。共同位移所需的额外真实路径费用等于自然位移的带权方差。

## 1. 原整层的外侧与内侧配对

沿用三维全空间、黏性一、无外力、有限能量、环量有界的同一严格轴对称强父解及正规前缀。固定原 \(\mathcal R_0\)、两端均在同一 #323 晚超额窗 \(W\) 的原短滞后 \(d=t-s<\tau_0\)。保持原 \(\eta_t(s),B,\rho<h_\delta(t)\)、全档接收前缀与 #291 高权。设 \(s\in\mathcal I_j\)，\(l=\sqrt d\)，\(d\mu=r\,dr\,dz\)，\(\chi=\min(1,M_j^2r^2)\)，\(F=u^\theta/r\)，\(H_\ell=(F^2-\ell^2)_+\)，\(G_\ell=\partial_z H_\ell\)。

固定 \(s,t,r,\rho,h',J=(\zeta_L,\zeta_R)\)，逐出生水平 \(h\) 考察 \(\Omega_h=\{z:H_\ell(s,r,z)>h\}\)。每个原层 \(h\) 沿用 #295 原 \(H>L_0\)、原两端 \(K_{y_L},K_{y_R}\) 和实际共同到达域 \(E_h\)。它们允许依赖 \(h\)。终端为 \(\Phi_h=(K_{y_L}-K_{y_R})\mathbf1_{E_h}\)。参照读数 \(N_h^0(s;r,z)=P_0(s,t)\Phi_h(r,z)\) 用无漂移轴杀死核。设原 \(q=|J|/l,\ \beta_J=\min(1,q),\ U_J=\rho\beta_J/l\)，以下选 \(q\ge1\)。对总位移 \(\Delta\)，令 \(g_h(z)=N_h^0(s;r,z+\Delta)\)，并设 \(J_\Delta=[\zeta_L-\Delta,\zeta_R-\Delta]\)。实际原净额与参照均使用右端减左端的出生差。

对任一端点 \(\zeta_a\)，\(a\in\{L,R\}\)，#326 (1) 的终端反射次序给
\[
D_{a,h}(R,x)=\Phi_h(R,\zeta_a-x)-\Phi_h(R,\zeta_a+x)\ge0,\qquad x>0 .
\]
将参照在同一接收端点上反射，
\[
 p_{a,h}(x)=N_h^0(s;r,\zeta_a-x)-N_h^0(s;r,\zeta_a+x).
\]
它是以 \(D_{a,h}\) 为终端、将正轴向距离 \(x\) 在零处杀死的半线热核读数，径向仍由独立的原轴杀死核积分。由半线核 \(k_d(x,y)=g_d(x-y)-g_d(x+y)\) 的对数导数
\[
 \partial_x\log k_d(x,y)\ge \frac1x-\frac{x}{2d},
\]
得到
\[
 -N_h^{0\,\prime}(s;r,\zeta_a-x)-N_h^{0\,\prime}(s;r,\zeta_a+x)
 =p_{a,h}'(x)\ge (1/x-x/(2d))p_{a,h}(x)\ge0
 \quad(0<x\le\sqrt{2d}).
 \tag{1}
\]
这是对完整原终端的第二次反射比较。它约束端点内外的**导数之和**。[#326 终端次序](../xi-wide-receiver-reference-drift-20261208/README.md) · [#314 半线核导数](../xi-signed-driftless-gap-comparison-20261208/README.md) · [半线热核的奇延拓](https://web.math.ucsb.edu/~grigoryan/124A.pdf#page=65)

选外侧厚度 \(a_0=\lambda l\)，\(0<\lambda\le 1/2\)。左侧用外点 \(z_o=\zeta_L-\Delta-x\) 和内点 \(z_i=\zeta_L-\Delta+x\)，右侧用外点 \(z_o=\zeta_R-\Delta+x\) 和内点 \(z_i=\zeta_R-\Delta-x\)，\(0<x<a_0\)。二内侧段不交，均落在 \(J_\Delta\) 上。写 \(A_o=\mathbf1_{\Omega_h}(z_o)\)、\(A_i=\mathbf1_{\Omega_h}(z_i)\)，并定义
\[
 \begin{split}
 B_h&=(\chi U_J)^{-1}\int_{\Omega_h}g_h'(z)\,dz,\\
 S_{f,h}&=\sum_{I_f}\min(1,M_j|I_f|),\qquad
 I_f\text{ 为 }\Omega_h\setminus[\zeta_L-\Delta-a_0,\zeta_R-\Delta+a_0]\text{ 的分量}.
 \end{split}
\]
内侧导数非正。两点同时有出生时由 (1) 合计非正。外侧只有在相应内侧缺失时才可能贡献正参照。

具体可将 \(B_h\) 精确写成 \(B_{f,h}+M_h^+-\mathcal N_h\)。其中 \(B_{f,h}\) 是较远外侧有符号参照，\(M_h^+=(\chi U_J)^{-1}\sum_{L,R}\int_0^{a_0}(A_o-A_i)_+[g_h'(z_o)]_+dx\)。\(\mathcal N_h\ge0\) 收集内侧核心、匹配对、未匹配内点和具有非正导数的未匹配外点。在匹配对内可用 (1) 的负裕量。这里对的是原整层的参照恒等式。

## 2. 近外侧核差与原出生变差

在两端点处 \(N_h^{0\,\prime}\le0\)。此外
\[
 \|\partial_{zz}N_h^0(s;r,\cdot)\|_\infty\le C\chi U_J/d .
\]
证明在参照时间中点先用 #295 的弱核分层得到 \(C U_J\) 的一致读数。剩余半段的轴向热核二阶导数 \(L^1\) 范数至多 \(C/d\)，独立径向核的存活率至多 \(C\min(1,r^2/d)\le C\chi\)。这最后一步用原出生下限 \(M_jl\ge\sqrt{c_b}\)。在外点用端点导数及二阶界给出
\[
 M_h^+\le \frac{C}{d}\sum_{L,R}\int_0^{a_0}x(A_o-A_i)_+\,dx ,
 \qquad B_{f,h}\le C S_{f,h}.
 \tag{2}
\]
较远项用 #314 的轴权上确界和一阶梯度取小。对覆盖 \(\Omega_h\) 的宽区间，若它在某端点伸出长度至多 \(a_0\) 且镜像位置仍在 \(\Omega_h\)，该项没有正参照。两端同时伸出的区间也在此结论内，完整出生外壳可以超过整个 \(J\) 的长度。[原短窗与核界](../xi-paired-level-interval-sign-20261206/README.md)

固定 \(s,t,r,\rho,h',J\)，先由原门及原层掩码选定出生水平集合 \(\mathcal A\)，每个被选元素保留完整原层。然后选择全体 \(h\in\mathcal A\) 共用的**总位移** \(\Delta\)。外内两个空间坐标此时对 \(h\) 相同。\(E_h\) 仍可依赖 \(h\)。对 \(\mu_L(x),\mu_R(x)\) 分别定义
\[
 \mu_a(x)=[H_\ell(s,r,z_o(x))-H_\ell(s,r,z_i(x))]_+ .
\]
点态层蛋糕给 \(\int_\mathcal A(A_o-A_i)_+\,dh\le \mu_a(x)\)，因此
\[
 \int_\mathcal A M_h^+\,dh
 \le \frac{C}{d}\sum_{L,R}\int_0^{a_0}x\mu_a(x)\,dx
 \le \frac{C}{2d}\sum_{L,R}
    \int_{-a_0}^{a_0}(a_0^2-y^2)|G_\ell(s,r,\zeta_a-\Delta+y)|\,dy .
 \tag{3}
\]
末式是把两点间实际变差按 \(|y|\le x\) 换序。它保留两个实际位置的正向出生反差，也受 \(C\lambda^2\) 倍局部轴向变差支配。位移逐层变化时 (1)–(2) 仍成立，(3) 使用的同位置层蛋糕则需要同一个总位移。变差上界的宽度阶可用标量坡道检查。将左端移到零，取 \(H=1\) 于 \(z\le-\delta\)、\(H=0\) 于 \(z\ge\delta\)，两者间线性连接，\(0<\delta<a_0\)。总变差为一，而 \(\int_0^{a_0}x[H(-x)-H(x)]_+dx=a_0^2/2-\delta^2/6\)。这个计算检验的是变差估计，实际同父净功仍须由原方程约束。

## 3. 共同总位移的实际费用

对每个 \(h\in\mathcal A\)，保持原真实早缓冲 \(w=s+\gamma M_j^{-2}\)，用已抵消有符号出生测度的正占据读 #315。记 \(m_h=|\Sigma_{w,h}|(1)\)，\(u_h=m_h/\chi\)，\(\Delta_{*,h}\) 为原自然总位移，\(\mathcal H_h\) 为存活质量倒数的时间积分，\(\mathcal K_{*,h}\) 为原自然路径能量。零占据层原净功为零，可从 \(\mathcal A\) 中省去。给定总位移 \(\Delta\)，由 #315 每层取达到最小值的速度，其费用为
\[
 u_h\left(\mathcal K_{*,h}+\frac{(\Delta-\Delta_{*,h})^2}{\mathcal H_h}\right).
 \tag{4}
\]
每层可用自己的最小能量速度曲线，参照从出生 \(s\) 读到终端只依赖共同 \(\Delta\)。若同时要求速度曲线逐时相同，需要另计那项约束。

令 \(w_h=u_h/\mathcal H_h,\ U=\int_\mathcal A w_h\,dh\)。当 \(U>0\)，取 \(\bar\Delta=U^{-1}\int_\mathcal A w_h\Delta_{*,h}\,dh\)。实际最小费用的二次分解为
\[
 \begin{split}
 \mathcal K_{\rm stack}(\Delta)
 &=\int_\mathcal A u_h\mathcal K_{*,h}\,dh
   +\mathcal V_{\rm stack}+U(\Delta-\bar\Delta)^2,\\
 \mathcal V_{\rm stack}
 &=\int_\mathcal A w_h(\Delta_{*,h}-\bar\Delta)^2\,dh\\
    &=\frac1{2U}\iint_{\mathcal A\times\mathcal A}
       w_h w_{h_1}(\Delta_{*,h}-\Delta_{*,h_1})^2\,dh\,dh_1.
 \end{split}
 \tag{5}
\]
这是由真实存活质量决定的跨水平位移方差。不同幅度水平的趋同或偏离直接改变共享位移的代价。正规前缀内 \(u_h\le C S_h\)、\(\mathcal H_h\ge t-w>0\)、\(\Delta_{*,h}\) 统一有界，故分解在原可积层族上合法。若 \(U=0\)，所读层的原功为零。[#315 的实际最小费用](../xi-moving-axial-reference-20261208/README.md)

对 #324 (1) 物理输运范围，设 \(\mathcal S=\int_\mathcal A S_h dh\)。用 #326 与 #324 的实际早、晚段比较，以及 (2)–(5)，同一原归一化净额 \(\mathcal Q_{\mathcal A}=\int_\mathcal A Q_h/(4H_h\beta_J)\,dh\) 满足
\[
 \boxed{\begin{split}
 \mathcal Q_{\mathcal A}+\int_\mathcal A\mathcal N_h\,dh
 \ \le\ &
  \frac C d\sum_{L,R}\int_0^{a_0} x\mu_a(x)\,dx
  +C\int_\mathcal A S_{f,h}\,dh\\
 & + C_{\rm e}\sqrt\gamma\,\mathcal S
   +C_\gamma\sqrt{\mathcal S\,\mathcal K_{\rm stack}(\Delta)} .
 \end{split}}
 \tag{6}
\]
晚段项用 \(\int\sqrt{S_h u_h\mathcal K_h}dh\) 的 Cauchy–Schwarz，\(q\ge1\) 时没有接收宽度的增长因子。它在同一原 \(\mathcal Q_{\mathcal A}\) 上保留真实终端、全部符号与全部层。可将 \(\Delta=\bar\Delta\) 和其他候选共同位移比较，右侧取一个整体上界。

如果 (6) 左侧比前三项合计多出 \(\theta\mathcal S>0\)，则迫使 \(\mathcal K_{\rm stack}(\Delta)\ge c_\gamma\theta^2\mathcal S\)。最小位移费用亦有真实物理界
\[
 \mathcal K_{\rm stack}(\bar\Delta)
 \le \mathcal K_{\rm stack}(0)
 \le C_\gamma\mathcal S\,\mathscr D_b(s,t)/l ,
\]
由 #315 对零轴向参照速度的路径上界、固定缓冲及 Sobolev 得到。零速度是所有总位移为零的速度中的一个可用比较。共享费用的方差读数与同父物理能量在相同层上比较。若要认定该代价跨不同窗不可重复支付，仍须证明各次实际占据费用的联合控制。[#326 原终端晚段界](../xi-wide-receiver-reference-drift-20261208/README.md) · [#324 早段界](../xi-local-endpoints-complement-work-20261208/README.md)

## 4. 原门内近外侧参照的实际支付

恢复原测度。对固定 \(h\)，共同四端系数 \(a_{I,J}\) 消去 \(d\nu_\ell^0d\nu_k\) 中的 \(g_I,g_J,m_a\)，故 \(4H_h\beta_J\,d\lambda\) 在原掩码内的密度为
\[
 \eta_t(s)\chi\,\frac{\beta_J}{l}\,r\rho^2\,dr\,d\rho\,dh\,dh'\,ds\,dt .
 \tag{7}
\]
固定其余变量后留下原 \(dh\)。原层条件限制可读集合 \(\mathcal A\)，\(E_h\) 继续留在各层终端。即使共同 \(\Delta\) 随 \(J,h',r,s,t\) 选择，(3) 仍由同一 \(r,s\) 的全轴向变差上界。对接收 \(J\) 求和用 #310 的 \(V(t,l)\)。因 \(\chi\le1\wedge M_jr\)，在固定原源档 \(j\) 的窗内，全部近外侧正参照至多
\[
 C\lambda_j^2
 \int_{W\cap\mathcal I_j} D_j^*(s)
       \int_{W\cap(s,T]}\mathbf1_{d<\tau_0}\eta_t(s)
                          \frac{V(t,\sqrt d)}{\sqrt d}\,dt\,ds
 \le C\lambda_j^2 P_j^*(W) L_j(W;\tau_0).
 \tag{8}
\]
这里 \(D_j^*=\min(D_c,M_j\int r|G_0|\,d\mu)\)，\(P_j^*(W)=\int_{W\cap\mathcal I_j}D_j^*(s)ds\)，\(L_j\) 是 #310 (4) 的原档时限，沿用全档 \(B_nQ_n(t)\)。式 (8) 以 \(\lambda_j l\) 为半宽，\(\lambda_j\) 对固定源档和 \(W\) 选取，由此独立于出生水平 \(h\)。给定 \(\varepsilon>0\)，当 \(L_j>0\) 取
\[
 \lambda_j = \min\bigl(1/2,\sqrt{\varepsilon/(C_{\rm sh}L_j(W;\tau_0))}\bigr),
\]
零读数档取 \(1/2\)。\(C_{\rm sh}\) 吸收固定上界常数。对源档求和后，该外侧带内的未匹配正参照总额至多 \(\varepsilon P_c(W)\)。若原时限读数一致有界，可取固定的正归一化宽度。读数很大时，支付使用变窄的归一化带。固定宽度内的镜像匹配消除则直接来自 (1)，无时间读数小性要求。[#310 原接收档前缀与时限](../xi-pair-width-receiver-gate-20261208/README.md)

## 5. 回到原超额窗

在 #326 (11) 所用的可比输运组 \(\mathscr G\) 中，选任意以完整原层组成的 \(q\ge1\) 家族 \(\mathscr A\)。对此用 (6) 的共同位移与完整四端功。记 \(B_{f,\mathscr A}\) 和 \(\mathcal N_{\mathscr A}\) 为该家族的远侧有符号参照与已保留的负额，均按 (7) 原权积分。记 \(D_{\mathscr A}\) 为同一参照的实际早、晚段**有符号**差额合计，(6) 给出它的上界。在 \(\mathscr G\setminus\mathscr A\) 继续读 #324 近远净功，并只在该补集使用 \(\varepsilon_{\rm far}P_c(W)\)。于是
\[
\begin{split}
 R_{\rm other}(W)\le{}&
 R_{\rm tr}(W)+R_{\mathscr G\setminus\mathscr A}^{\rm near}(W)
 +\sum_{\rm low}(\mathcal B_C+\mathcal E_C)\\
 &+B_{f,\mathscr A}+D_{\mathscr A}-\mathcal N_{\mathscr A}
 +(\varepsilon_{\rm far}+\varepsilon)P_c(W).
\end{split}
\tag{9}
\]
式 (8) 支付的是 \(M_h^+\)，也就是所选完整层的扩散参照近外侧项。真实近远分割则仅作用于其余原层。#323 原低格的自然位移可直接用逐层 (1)–(2) 缩小参照。要在低格也用 (3)，须按同一共同位移重新核对该格的实际漂移比较。

由此，完整出生层可以同时伸出长接收区间的两端，只要它的近外侧出生在内侧得到对应，且更远外侧为空，参照仍非正。对于未匹配部分，(3) 给出可测的真实出生反差及宽度平方上界，(5) 给出何时可把这项跨水平积起来的同父代价。这补上了 #326 的外侧接缝。实际整窗仍可能由更远外侧参照、非一致位移或真实径向与轴向方差承担。下一项应在原超额窗对这些量做联合读取，检验是否至少一项达到固定比例，以及是否可由同一份物理耗散支付。整份 \(R_{\rm other}\)、原 \(P_c/256+C\) 及首次奇异同族 Hall 继续开放。

证据为内部解析及 [12,814 组有限有理复算](check.py)，覆盖符号、镜像几何、层积分、宽度平方、位移方差和原时间门的费用核对。连续推导待独立复核。BRK 实时根仍限归一化周期瞬时场。
