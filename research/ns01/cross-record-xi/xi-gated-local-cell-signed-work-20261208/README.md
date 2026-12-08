# 原接收门内的栅格净功上界

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 816f58df389ad1c3aef9d5382b550f862cccd76b。承接 [#320 真实占据尾和栅格负载](../xi-signed-occupation-shell-load-20261208/README.md)、[#310 实际区间宽度](../xi-pair-width-receiver-gate-20261208/README.md) 和 [#317 同终端带符号测试](../xi-signed-late-terminal-gradient-20261208/README.md)。

## 1. 超额窗里的原读数

沿用同一三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解及正规前缀。若原 \(\mathcal R_0\le P_c/256+C\) 失效，[#308](../xi-fresh-signed-work-windows-20261208/README.md) 与 [#312](../xi-ordered-source-gaps-20261208/README.md) 在该父解上抽出趋于 \(T_*\) 的不交窗 \(W=[b,T]\)，两端都在窗内的原净功至少为 \(P_c(W)/256+1\)。选用 [#310](../xi-pair-width-receiver-gate-20261208/README.md) 已付得起的长滞后截点 \(\tau_0(W)\)。下文只读 \(s,t\in W,\ d=t-s<\tau_0(W)\) 的 #320 临界可比组。保留原 \(B,\eta_t(s)\)、径向接收内区 \(0<\rho<h_\delta(t)\)、#291 的高权条件、#295 的 \(H>L_0\) 及共同到达域 \(E\)。

在一组 \(\xi=(s,t,r,\rho,h,h',J)\) 内，\(s\in\mathcal I_j\)，\(I\) 遍历整个出生水平的区间，\(c_J\) 为接收区间 \(J\) 的中点。用 #320 的长度 \(L=2^\kappa\) 及其原可比范围 \(d\asymp L^2,\ d\le L^2,\ M_jL\asymp1,\ |J|\asymp L\)。出生外壳中点 \(z_0\in[iL,(i+1)L)\)，\(s\in[pL^2,(p+1)L^2)\)。令 \(C=(\kappa,i,p)\)、\(z_i=(i+1/2)L\)，取 #320 的局部出生区域 \(\mathcal P_C\) 和 \(P_C=\int_{\mathcal P_C}(F^2/2+r^2|\nabla F|^2)\,dr\,dz\,ds\)。它包含全部相容出生外壳，且 \(\sum_C P_C\le C_*P_c(W)\)。常数均可依赖固定的原参数和可比常数。

记 \(\alpha_I=\min(1,M_j|I|)\)、\(S_\xi=\sum_I\alpha_I\)、\(\chi=\min(1,M_j^2r^2)\)、\(\beta_J=\min(1,|J|/\sqrt d)\)。用 \(F=u^\theta/r,\ H_q=(F^2-q^2)_+,\ G_q=\partial_z H_q,\ d\mu=r\,dr\,dz\)。设 \(d\lambda=\eta_t(s)d\nu_\ell^0d\nu_k\)，其中 \(\nu_\ell^0\) 每个出生水平计一次而 \(\nu_k\) 逐 \(J\) 计。对 \(\Phi=(K_{y_L}-K_{y_R})\mathbf1_E\) 和 #295 正系数 \(a_{I,J}\)，每格原量为
\[
 R_C=\int_C\sum_I\mathcal Q_E(I,J)\,d\lambda,\qquad
 \sum_I\mathcal Q_E(I,J)=a_{I,J}\int\Phi\,d\sigma_t .
 \tag{1}
\]
\(\sigma_v\) 是 #317 通过同一真实父解传播的完整带符号出生端点和，所有 \(I\) 共用 \(a_{I,J},\Phi\)。下文的截取以完整原组为单位。

## 2. 原前缀只允许部分接收时间

固定 \(L,p\)。对满足 \(M_jL\asymp1\) 的 \(j\)，在 \(W\cap[pL^2,(p+1)L^2)\cap\mathcal I_j\) 非空时记其下、上确界为 \(s^-_{jp},s^+_{jp}\)。令 \(c_{\rm cmp}L^2\le d\) 是可比范围的固定下界，置
\[
 \begin{split}
 D_{jp}(t)&=\max(c_bM_j^{-2},c_{\rm cmp}L^2,t-s^+_{jp}),\\
 U_{jnp}
 &=\{t\in W\cap B\cap\mathcal I_n\cap[pL^2,(p+2)L^2]:
       D_{jp}(t)\le L^2,\ D_{jp}(t)<\tau_0,\ t-s^-_{jp}\ge D_{jp}(t),\\
 &\hspace{47mm} D_{jp}(t)^2<A_{\rm rec}^2\,4^{n-j}B_n Q_n(t)\}.
 \end{split}
 \tag{2}
\]
取 \(n\ge j+J_0\)，记 \(U_{\kappa p}=\bigcup_{j,n}U_{jnp}\)，空出生集对应空接收集。原有效对满足 \(D_{jp}(t)\le d\)，因此 \(t\in U_{\kappa p}\)。该并集只用于放宽非负上界。式 (1) 仍按原 \(\eta_t(s)\) 读取。原 \(N(t)=\int \rho H_k(t)\,d\mu,\ Q_n(t)=\int_{\mathcal I_n\cap[a,t]}N(v)dv,\ B_n=Q_n(T_*)\) 取自同一父解全档。[#287 原门](../xi-receiver-prefix-and-curvature-20261206/README.md)

例如设 \(T_-=\max(b,t_n,pL^2)\)，\(T_+=\min(T,t_{n+1},(p+2)L^2,s^+_{jp}+\min(L^2,\tau_0,A_{\rm rec}2^{n-j}B_n))\)。若 \(T_-\ge T_+\) 或 \(B_n=0\) 则接收质量为零。否则置 \(D_0=D_{jp}(T_-)\) 及 \(Q_0=D_0^2/(A_{\rm rec}^2 4^{n-j}B_n)\)。由 \(Q_n\le B_n\) 及原门的严格不等式，
\[
 \int_{U_{jnp}}N(t)\,dt\le
       [Q_n(T_+)-\max(Q_n(T_-),Q_0)]_+ .
 \tag{3}
\]
对 \(Q_n\) 的绝对连续链式法则给 (3)，也允许前缀有常值区间。对 \(N\) 的非负积分可用各 \(j,n\) 的和上界，实际 \(U_{\kappa p}\) 只计并集一次。

## 3. 真实可达量与出生宽度

取 \(\omega_{i,L}(\rho,z)=(1+\rho/L+|z-z_i|/L)^{-2}\)。#320 (2) 在 \(v=t\) 对支配 \(|\sigma_t|\) 的正占据给质量 \(C\chi S_\xi\)、密度 \(C\chi S_\xi L^{-3}\)，在半径和半长均为 \(C_0 2^mL\) 的原轴心柱外，有额外的 \(e^{-c2^m}\)。这些界连同 [#295 (7) 的弱核界](../xi-paired-level-interval-sign-20261206/README.md) 给
\[
 \left|\int\Phi\,d\sigma_t\right|
       \le C\chi S_\xi\,\frac{\rho\beta_J}{\sqrt d}\,\omega_{i,L}(\rho,c_J).
 \tag{4}
\]
证明令 \(D=\rho+|c_J-z_i|\)。在 \(D\le C_1L\) 直接用质量及密度。对 \(D>C_1L\) 选 \(2^m L\asymp D\)，其倍数固定足够小，使轴心柱内的点与每个 \((\rho,\zeta)\)、\(\zeta\in J\) 的三维旋转圆的距离至少 \(cD\)。这用到 \(|J|\le C L\)、\(|z_0-z_i|\le L/2\)，以及径向差或轴向差中至少一个达到 \(cD\)。#295 的接收导数逐点上界在柱内给 \(|\Phi|\le C\rho |J|/D^2\)，仍用同一个 \(E\)。柱外设支配测度的质量为 \(m_o\)、密度上界为 \(a_o\)。弱 \(L^3\) 给 \(\int|\Phi|\,d|\sigma_t|\) 的该部分至多 \(C\rho m_o^{2/3}a_o^{1/3}\)，由 \(\int_0^\infty \min(m_o,C a_o(\rho/x)^3)dx\) 得到。它至多 \(C\chi S_\xi(\rho/L)e^{-c'D/L}\)。由于 \(\beta_J\asymp1,\sqrt d\asymp L\)，两部分合成 (4)。

在局部出生区内定义完整宽度读数 \(S_C\)。它对允许的出生时间、档、半径及正水平积分
\[
 S_C=2\int \chi_j(r)\sum_I\alpha_I\,r\,dh\,dr\,ds,
 \tag{5}
\]
积分取 \(\mathcal P_C\) 的出生时间档和半径，对每个 \(s,r\) 只取全部出生区间均在该柱轴向段内的水平。因此覆盖原格的所有出生层。端点 coarea 给 \(S_C\le C P_C\)。又可用 \(\sum_I\alpha_I\le M_j\sum_I |I|\)。对出生水平积分给 \(S_C\le C\int_{\mathcal P_C}M_j\chi_j H_\ell\,d\mu\,ds\)。在实际出生档 \(\|u^\theta(s)\|_\infty\le C M_j\)，故 \(\chi_j F^2\le C M_j^4\)。柱物理体积 \(O(L^3)\)，出生时长 \(O(L^2)\)，所以 \(S_C\le C\)。同一体积分还可用 \(\chi_j\le1\) 和角向物理耗散的 \(|u^\theta/r|^2\) 项，即
\[
 S_C\le C\min\{P_C,1,L^{-1}\mathscr D_\theta(\mathcal P_C)\},\qquad
 \mathscr D_\theta(\mathcal P_C)=\int_{\mathcal P_C}|\nabla(u^\theta e_\theta)|^2\,d\mu\,ds .
 \tag{6}
\]
这里的常数支来自实际峰值和出生宽度，因而当 \(P_C\) 由高梯度变得很大时可严格缩小上界。

定义接收的带距离变差和质量
\[
 \begin{split}
 A_i(t)&=\mathbf1_B(t)\int_{\rho<h_\delta(t)}
       \omega_{i,L}(\rho,z)\rho |G_k(t)|\,d\mu,\qquad
 N_i(t)=\mathbf1_B(t)\int_{\rho<h_\delta(t)}
       \omega_{i,L}(\rho,z)\rho H_k(t)\,d\mu,\\
 \Theta_C&=L^{-1}\int_{U_{\kappa p}}\min(A_i(t),N_i(t)/L)\,dt,\qquad
 \Theta^{\rm time}_{\kappa p}=L^{-1}\int_{U_{\kappa p}}
                          \min(A_{\rm in}(t),N_{\rm in}(t)/L)\,dt .
 \end{split}
 \tag{7}
\]
\(A_{\rm in},N_{\rm in}\) 取 #310 的原接收内区读数。因 \(|J|\asymp L\)，\(\omega_{i,L}\) 在同一个 \(J\) 的端点与内部都同中点权可比。端点 coarea 得变差上界。同一权乘 \(|J|/L\) 再通过层蛋糕公式得质量上界。在 (4) 乘原 \(a_{I,J}\) 后，\(a_{I,J}\chi\rho\beta_J/\sqrt d=4H\beta_J\)。按原测度相消 \(g_I,g_J,m_a\)，得到密度 \(\eta_t(s) \chi\beta_J r\rho^2/(4\sqrt d)\,dr\,d\rho\,dh\,dh'\,ds\,dt\) 乘 \(4S_\xi\omega_{i,L}\)。因 \(\sqrt d\asymp L\)，放宽非负掩码，结合 (5) 和 (7) 得
\[
 |R_C|\le C S_C\Theta_C,\qquad
 C_C\le C L^{-1/2}S_C\Theta^{\rm time}_{\kappa p} .
 \tag{8}
\]
第二式对 #320 的原力负载 \(C_C=C_{\kappa i p}(W)\) 使用 \(\|\Phi\|_2\le C\rho\sqrt{|J|}\)，再以无距离权的同一 coarea 和时间门消去接收测度。它给原测试场平方和的一个新上界。

同一接收点的权有 \(\sum_i\omega_{i,L}(\rho,z)\le C/(1+\rho/L)\)，由对等距一维点作积分比较即得。于是 \(\sum_i\Theta_C\le C\Theta^{\rm time}_{\kappa p}\)，同尺度同时间格的空间权可求和。再以真实角向能量密度 \(\rho|G_k|\le|\partial_z u^\theta|^2+|u^\theta/\rho|^2\) 支配 \(A_i\)，所以固定 \(R_C\ge\gamma P_C>0\) 强迫带该距离权、在 (2) 时段内的真实接收耗散至少为 \(c\gamma L P_C/S_C\)。这一费用至少是 \(c'\gamma L\)，当 \(P_C\gg1\) 时至少为 \(c'\gamma L P_C\)。空间衰减可严格改进全域读数。固定出生格、接收时刻掩码及接收剖面的全域空间积分，只沿轴搬移接收剖面时，(7) 的 \(\Theta_C\) 可趋于零。这个比较只检验非负估计的读数。

## 4. 在同一格减去有符号参照

对每一原组用 [#315](../xi-moving-axial-reference-20261208/README.md) 的自然均速 \(\upsilon_*(v)\) 及其位移 \(\Delta_*\)。用一个共同平移处理同层所有出生端。设 \(dm=H\beta_J\,d\lambda\)，\(\mathcal B_C=4\int_C B_{\Delta_*}\,dm\)，其中 \(B_{\Delta_*}\) 是同一 \(\Phi\) 上的完整有符号参照。由 #315、#317，原精确式为
\[
 R_C=\mathcal B_C+\mathcal E_C+\int\nabla b:\mathsf Z_C\,d\mu\,dv,\qquad
 |\mathcal E_C|\le E_C:=C\int_C S_\xi e_{\rm early}\,dm .
 \tag{9}
\]
\(\mathcal E_C\) 是早窗有符号误差。选自然均速后 #317 (6) 的位移增量恰为零。零占据组可取 \(\Delta_*=0\)，其原功为零，参照与早窗误差互相抵消。若所有出生区间落在 \([c_J-\Delta_*-\sqrt{2d},c_J-\Delta_*+\sqrt{2d}]\)，该组参照非正。较内的出生区保有 [#314 (2a)](../xi-signed-driftless-gap-comparison-20261208/README.md) 的负裕量。计算 \(\mathcal B_C\) 时跨组也保留正负。

令 \(I_C^t=W\cap[pL^2,(p+2)L^2]\)，\(\mathcal H_C(A)=\{v\in I_C^t,\ 0<r<AL,\ |z-z_i|<AL\}\)。记 \(\mathscr D_b(\mathcal H)=\int_\mathcal H |\nabla b|^2d\mu\,dv\)，在仅标注时间区间时取全空间。对 \(A\ge1\)，可由 #320 的各层零均值力进一步得到
\[
 \|\mathsf Z_C\|_2\le C C_C,\qquad
 \|\mathbf1_{(I_C^t\times\mathbb R^3)\setminus \mathcal H_C(A)}\mathsf Z_C\|_2
       \le C A^{-3/2} C_C .
 \tag{10}
\]
证明先在格内沿原符号加总第 \(m\) 层力。普通物理三维向量积分为零，支撑在距 \(z_i e_z\) 至多 \(C 2^m L\) 的球，时间支撑在 \(I_C^t\)，由 #320 (6) 其 \(L^2_{v,X}\) 范数至多 \(C q_m C_C/L\)。对 \(Z_m=\nabla\mathcal O*f_m\) 用三维 Sobolev 对偶给全 \(L^2\) 界 \(C 2^mL\|f_m\|_2\)。当 \(2^m\le cA\)，按 [#318 §2](../xi-signed-test-cross-localization-20261208/README.md) 用零积分扣掉中心 Oseen 导数值，在外域的 \(L^2\) 界多一个 \(C(2^m/A)^{3/2}\)。具体地，点态界用 \(\|\nabla^2\mathcal O\|\lesssim |X-z_i e_z|^{-3}\) 乘 \((2^mL)^{5/2}\|f_m(v)\|_2\)，对距离至少 \(AL\) 的域积分。\(2^m>cA\) 时可用全 \(L^2\) 界并乘 \(C(2^m/A)^{3/2}\ge1\)。最后在同一格上用 \(\sum_m2^{5m/2}q_m<\infty\)。固定正规前缀取原 Bochner 极限与 #317 一致。

在 (9) 中对物理梯度分别局部及柱外使用 (10)。将 (8) 作为同一个 \(R_C\) 的另一份上界，得到
\[
 \boxed{\begin{split}
 [R_C]_+&\le\min\{C S_C\Theta_C,\,[\mathcal B_C+E_C+\mathcal L_C(A)]_+\},\\
 \mathcal L_C(A)&=C S_C\Theta^{\rm time}_{\kappa p}
 \left[
   \sqrt{\mathscr D_b(\mathcal H_C(A))/L}
     +A^{-3/2}\sqrt{\mathscr D_b(I_C^t)/L}
 \right].
 \end{split}}
 \tag{11}
\]
若参照的负裕量至少为 \(E_C+\mathcal L_C(A)\)，该格原净功非正。若 \(\mathcal B_C+E_C\le0\) 而 \(R_C\ge\gamma P_C>0\)，则局部与柱外两项无量纲子午耗散的平方根之和至少是 \(c\gamma P_C/(S_C\Theta^{\rm time}_{\kappa p})\)。给定 \(A\)，若柱外项已低于这一阈值的一半，则单是局部物理区就必须付其余的一半。柱外衰减给出测试场的范数界。不同尺度的梯度区仍可重叠，若要给出跨尺度的物理支付，还须控制重叠。

## 5. 超额窗的结论和尺度边界

对 #320 的任意高负载格族 \(\mathscr H(W)\)，若它在同一原窗实际承担 \(\sum_{C\in\mathscr H(W)}R_C\ge\kappa_0P_c(W)+\zeta\)，其中 \(\kappa_0>0,\ \zeta\ge0\)，给定 \(0<\gamma<\kappa_0/C_*\)，只需留下 (11) 两个上界都超过 \(\gamma P_C\) 的格。两者中任一上界低的格合计至多 \(\gamma C_* P_c(W)\)，故留下的原格仍须给 \((\kappa_0-\gamma C_*)P_c(W)+\zeta\)。这是同一批格同时满足及时的实际接收和带原参照的正净额门槛。使用解析上界筛格后，判断其净功仍读取 (1) 或 (9) 的精确符号。也可用 \(\sum_C C_C^2\) 的 (8) 新上界替换 #320 的全域变差负载。

用于检验量纲的标量窗可取 \(L_q=2^{-q}\)、\(P_C,S_C,\Theta_C,\Theta^{\rm time}_{\kappa p}\asymp1\)、相交的出生接收柱和 \(\mathscr D_b(\mathcal H_C(A)),\mathscr D_\theta(\mathcal P_C),\int_{U_{\kappa p}}A_i\asymp L_q\)。取接收质量 \(N\asymp1\) 在长度 \(\asymp L_q^2\) 的及时接收档内，便有 \(B_n,Q_n\asymp L_q^2\)。固定允许的档差和适当的常数幅度可通过 (2)。于是原物理耗散及接收质量可和，(11) 中的局部归一化物理项仍为常数量级。这个标量检验只涉及这些上界及必要条件，未给出能达到所需净功的同父 NS 轨道。

实质推进是从 #320 的全域集中候选进一步排除接收迟到、空间错位、出生宽度不足，以及参照负额压过全部上界的格。迟到和错位可以各自使实际净功上界变小，即使旧负载很大。当前仍需判断联合通过 (11) 的格所占的原净功，及原不可比组和其余原分账的贡献。原 \(P_c/256+C\) 与首次奇异同族 Hall 均开放，原 \(P_c/768\) 不重复使用。下一项用实际旋流输运和 \(G_k\) 耗散在同时过门的格上检验原符号，或给出只支付一次且跨尺度不可和的代价。

证据为内部解析及 [63,511 组有限有理复算](check.py)，覆盖档前缀截取、空间权、出生宽度上限、同格带符号判据、尺度尾和原分数。连续证明待独立复核。BRK 服务端未公开本解析前沿。
