# 原接收区间内的负参照与晚段漂移

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 83a52e7600207a5154b070edcb104f8cb87870cf，整合基准 455fb39414cad8cc180ea715df1e22c4251a1467。承接 [#324 的近处端点功](../xi-local-endpoints-complement-work-20261208/README.md) 和 [#323 的互补余额](../../ns01-signed-budget-retrospective-20261208.md)。

在原共用到达域内合回接收两端，扩散参照沿整个接收区间非增。长接收区间内侧的两段给出明确负裕量。对物理输运尺度可比的原组，可用真实占据的径向尾控制参照梯度，使晚段漂移的平方根估计独立于接收区间有多长。

## 1. 整个原接收区间上的参照符号

保持同一三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解及其正规前缀。沿用完整 \(\mathcal R_0\)、\(W\) 内原短滞后 \(\eta_t(s),B,\rho<h_\delta(t)\)、#291 高权与 #295 共用到达域。对一个原组 \(\xi=(s,t,r,\rho,h,h',J)\)，\(J=(\zeta_L,\zeta_R)\)，\(c_J\) 为中点，\(d=t-s\)，\(s\in\mathcal I_j\)。令
\[
 \Phi(R,Z)=(K_{y_L}(R,Z)-K_{y_R}(R,Z))\mathbf1_E,\quad E=E_L\cup E_R .
\]
\(E_a=\{(R-\rho)^2+(Z-\zeta_a)^2\le h_E^2\}\)，其中 \(h_E=H\sqrt d/L_0>\sqrt d\) 来自原 \(H>L_0\) 分账。对无漂移、轴杀死的 \(L_{-1}=\partial_{rr}-r^{-1}\partial_r+\partial_{zz}\) 参照记 \(N^0(s;r,z)=P_0(s,t)\Phi(r,z)\)。[原到达域](../xi-paired-level-interval-sign-20261206/README.md)

**反射次序。** 固定到达半径 \(R\)。由角核正偶且随轴距递减，\(\Phi(R,Z)\) 在 \(c_J\) 左侧非负、右侧非正。固定 \(z\in[\zeta_L,\zeta_R]\) 和 \(x>0\)，记 \(Z_\pm=z\pm x\)。有
\[
 |Z_+-\zeta_L|\ge|Z_--\zeta_L|,\qquad
 |Z_+-\zeta_R|\le|Z_--\zeta_R|.
\]
若两点均在 \(E\)，两核各自的单调性给 \(\Phi(R,Z_-)\ge\Phi(R,Z_+)\)。若两点同在 \(c_J\) 左侧，\(E\) 的切片由 \(E_L\) 决定，右点在 \(E_L\) 蕴含左点在 \(E_L\)。结合左侧符号，仍得同一不等式。两点在右半侧时，左点在 \(E_R\) 蕴含右点在 \(E_R\)，结合右侧符号也给同一不等式。跨中点时直接由两侧符号得出。

令 \(\varpi_d(r,dR)\) 为无漂移轴杀死径向次概率核，\(g_d(x)=(4\pi d)^{-1/2}\exp(-x^2/(4d))\)。径向与轴向扩散独立，故
\[
 -\partial_z N^0(s;r,z)=
 \int\varpi_d(r,dR)\int_0^\infty\frac{xg_d(x)}{2d}
       [\Phi(R,z-x)-\Phi(R,z+x)]\,dx\ge0
       \quad(\zeta_L\le z\le\zeta_R).
 \tag{1}
\]
对硬到达域直接微分热核即可，弱核积分界见 #295、#317。#314 的半线热核估计另给中心两侧 \(\sqrt{2d}\) 范围的同一符号。两个范围同心，合并为
\[
 \mathcal J_\Delta=[c_J-\Delta-R_J,c_J-\Delta+R_J],
 \qquad R_J=\max\{|J|/2,\sqrt{2d}\}.
 \tag{2}
\]
因此共同轴向位移为 \(\Delta\) 时，\(N^0(s;r,z+\Delta)\) 在 (2) 上非增。全层的符号检验使用原共同 \(E\) 和两端差。只保留 #324 近处项时，可用全层原功减去该层的远处原功复原这一比较。[原角核](../xi-whole-gate-axial-sign-20261206/README.md) · [#314 中心扩散带](../xi-signed-driftless-gap-comparison-20261208/README.md)

## 2. 长区间两端的负裕量

令 \(l=\sqrt d\)，并在本节的定量部分取 \(|J|\ge 2l\)、\(r\le C_r l,\ \rho\le C_\rho l\)。在两条内侧段
\[
 \mathcal S_J=[\zeta_L+l/8,\zeta_L+l/4]
              \cup[\zeta_R-l/4,\zeta_R-l/8]
\]
有统一下界
\[
 -\partial_z N^0(s;r,z)\ge c_1\min(1,r^2/d)\,\frac{\rho}{d},
 \qquad z\in\mathcal S_J .
 \tag{3}
\]
\(c_1>0\) 只依赖固定径向界与原核常数。证明只需左段，由对称性得右段。在 (1) 保留 \(x\in[l/4,l/3]\)、\(R-\rho\in[l/8,l/4]\)。两反射点落在左半侧与 \(E_L\) 内。左端核的两个轴距平方相差 \(4(z-\zeta_L)x\ge d/8\)，右端核的贡献同号。由原相反角配对，令 \(u=\cos\vartheta\ge1/2\)，对 \(\xi^2\) 微分配对分母 \((R^2+\rho^2+\xi^2\mp2R\rho u)^{-1/2}\)。其导数差的大小至少为 \(cR\rho u/l^5\)，因为两分母的平方不超过 \(C l^2\)。乘外侧 \(Ru\) 并在固定正测度角集上积分，\(-\partial_{\xi^2}K\ge cR^2\rho/l^5\ge c\rho/l^3\)。沿轴距平方差积分给至少 \(c\rho/l\) 的终端反射差。

径向核可写成四维径向热核乘 \(r^2/R^2\)，由 \(L_{-1}(r^2f)=r^2L_5 f\) 的径向部分和轴杀死边界得到。上述径向壳在四维高斯下质量有与尺度无关的正下界。实际起始半径 \(r\le C_r l\)，壳的半径落在 \([l/8,(C_\rho+1/4)l]\)，其径向宽度为 \(l/8\)。因此四维高斯密度至少为 \(c l^{-4}\)，而壳的四维体积至少为 \(c'l^4\)。乘 \(r^2/R^2\) 后，\(\varpi_d\) 的该壳质量至少为 \(c\min(1,r^2/d)\)。在选定的 \(x\) 区间积分 \(\frac{xg_d(x)}{2d}\) 给 \(c/l\)，完成 (3)。

记 \(\Omega=\bigcup I\) 为原整个出生水平，\(\chi=\chi_j(r)=\min(1,M_j^2r^2)\)，\(S=\sum_I\min(1,M_j|I|)\)，\(q=|J|/l\)，\(\beta_J=\min(1,q)\)，\(U_J=\rho\beta_J/l\)。令 \(\mathcal M_\xi(\Delta)\) 为 (2) 内的**实际参照负额**，以 \(\chi U_J\) 归一化，
\[
 \mathcal M_\xi(\Delta)
 =\frac1{\chi U_J}\int_{\Omega\cap\mathcal J_\Delta}
            -\partial_z N^0(s;r,z+\Delta)\,dz\ge0 .
\]
再定义 \(S_{\rm out}(\Delta)\) 为 \(\Omega\setminus \mathcal J_\Delta\) 各区间的截断宽度和，端点零测差异省略。原 \(B_\Delta\) 是整个参照端点差除以 \(\chi U_J\)。由轴向绝对梯度与上确界的取小以及 (1)–(3)，
\[
 B_\Delta\le C S_{\rm out}(\Delta)-\mathcal M_\xi(\Delta).
 \tag{4}
\]
只对参照作这个空间分割，原真实配对保持完整。#324 (1) 的可比范围中 \(M_jl\asymp1\)，若另有 (3) 的接收条件，则
\[
\mathcal M_\xi(\Delta)\ge c_2\,|\Omega\cap(\mathcal S_J-\Delta)|/l .
 \tag{5}
\]

若 \(\Omega\) 的外端点为 \(z_{\min},z_{\max}\)，全层覆盖可行当且仅当 \(z_{\max}-z_{\min}\le2R_J\)。可行位移区间为 \([c_J-R_J-z_{\min},c_J+R_J-z_{\max}]\)。按 #315 把原自然位移 \(\Delta_*\) 投影到该区间，可取得覆盖所需最小附加路径费用 \((\Delta-\Delta_*)^2/\mathcal H\)，\(\mathcal H\) 仍为原真实存活权公式。当自然位移已在区间内，附加费用为零。[#315 同父最小位移费用](../xi-moving-axial-reference-20261208/README.md)

## 3. 晚段漂移的平方根估计覆盖任意接收宽度

限到 #324 (1) 的可比输运范围，取其 \(L\asymp l,\ M_jL\asymp1\)。允许完整 \(\Omega\) 有任意轴向外壳，也允许任意 \(J\) 宽度。沿用 \(w=s+\gamma M_j^{-2}\)、在 \(w\) 抵消后的实际带符号测度 \(\Sigma_w\)、\(m_\Sigma=|\Sigma_w|(1)\)、\(\sigma_v=\Sigma_wT^b_{w,v}\) 及 \(\omega_v=|\Sigma_w|T^b_{w,v}\)。固定足够小的 \(\gamma>0\) 并取固定 \(\alpha_0>0\) 足够小，设
\[
 w_L(R)=\exp[-\alpha_0(\sqrt{1+(R/L)^2}-1)] .
\]
有全轴向的实际径向密度界
\[
 \frac{d\omega_v}{d\mu}(R,Z)\le C_\gamma\chi S L^{-3} w_L(R),
 \qquad w\le v\le t .
 \tag{6}
\]
证明在固定原组上，只为估计正占据而将 \(|\Sigma_w|\) 用区间项的总变差和支配。对 \(|I|\le L\) 使用 #320 (2) 的径向部分，中心取该短 \(I\) 的中点。对 \(|I|>L\) 使用两个单端的实际径向尾，如 #324 §2。因 \(M_jL\) 有固定正下界，两单端的总质量和密度常数可由 \(C\min(1,M_j|I|)\) 支配。这些径向界对各项的轴向中心一致，相加无需限制 \(\Omega\) 的直径。\(v-s\ge\gamma M_j^{-2}\) 使占据密度因子 \((v-s)^{-3/2}\) 至多为 \(C_\gamma L^{-3}\)。带符号晚段公式依然使用未拆开的 \(\Sigma_w\)。[#320 质量与密度尾](../xi-signed-occupation-shell-load-20261208/README.md) · [#324 单端实际估计](../xi-local-endpoints-complement-work-20261208/README.md)

令 \(g_v=P_\upsilon(v,t)\Phi\)，沿用 #315 的共同轴向速度 \(\upsilon\)。参照的能量只需在真实径向占据的尺度上估计。对光滑离轴终端，用反向时间 \(h=t-v\) 作 \(w_L g^2\) 的物理平方测试，
\[
 \tfrac12\partial_h\int w_Lg^2\,d\mu+\int w_L|\nabla g|^2\,d\mu
 =-\int w_L'gg_R\,d\mu+\int w_L' g^2\,dR\,dZ .
\]
轴向平移项积分为零。末项非正，且 \(|w_L'|\le\alpha_0 w_L/L\)。用 Young 和 \(d\le L^2\) 得
\[
 \int_w^t\int w_L|\nabla g_v|^2\,d\mu\,dv
 \le C \|\Phi\|_{L^2(w_L\,d\mu)}^2
 \le C\rho^2\min(|J|,L).
 \tag{7}
\]
末界的 \(|J|\) 支由 #317 的原全空间接收差平方界得到。为证 \(L\) 支，对每个接收端用 #289 的 \(K_y(X)\le C\rho\langle|X-y_\vartheta|^{-1}\rangle_\vartheta\) 和角平均 Jensen。沿全部轴向积分倒距离平方，得二维逆距离核 \(\pi/|X_\perp-y_{\vartheta,\perp}|\)。用 \(w_L\le1\) 在距 \(y_{\vartheta,\perp}\) 不超过 \(L\) 的圆上估计，积分至多 \(CL\)。互补区域用 \(L^{-1}\int_{\mathbb R^2}w_L\,dX_\perp\le CL\)。于是每个 \(K_y\) 的径向加权平方至多 \(C\rho^2 L\)，任何同一个 \(E\) 的截取仍成立。轴迹和终端近似沿用 #317。权 \(w_L\) 仅用于平方估计，\(g_v\) 始终读取完整原 \(\Phi\)。[原正核与原平方界](../xi-whole-gate-axial-sign-20261206/README.md) · [#317 同一原终端](../xi-signed-late-terminal-gradient-20261208/README.md)

由 (6)–(7)，原实际占据梯度能量 \(\mathcal T_\xi^2=\int_w^t\int|\nabla g_v|^2\,d\omega_v\,dv\) 至多为 \(C_\gamma\chi S \rho^2 L^{-3}\min(|J|,L)\)。用 #317 的原晚段 Duhamel，并记 \(\mathcal K_\Sigma(\upsilon)\) 为 #315 的真实路径速度偏差能量。若 \(\upsilon=\upsilon_\Delta\)，它等于
\[
 K(\Delta)=\mathcal K_*+(\Delta-\Delta_*)^2/\mathcal H .
\]
因此与 #315 的熵界合用可以取
\[
 \boxed{
 \frac{|D_\xi|}{\chi U_J}
 \le
 \min\!\left\{C(m_\Sigma/\chi)F_q(K(\Delta)),\
       C_\gamma\beta_J^{-1/2}
             \sqrt{(m_\Sigma/\chi)S\,K(\Delta)}\right\}.
 }
 \tag{8}
\]
这里 \(F_q(K)=\min(\delta^{2/3},q\delta^{1/3})/\beta_J\)，\(\delta=\min(1,\sqrt K)\)。晚段漂移仍按真实 \(\omega_v\) 读取，能量包括指定平移的实际费用。\(q\ge1\) 时平方根界与接收宽度无关。原 #317 的全空间估计在这一范围还带 \(\sqrt q\)。\(q<1\) 时可继续同时使用原熵界。固定 \(\gamma\) 后的常数可以依赖 \(\gamma\)。

## 4. 检查真实净功与互补余额

记 \(Q_\xi=\sum_I\mathcal Q_E(I,J)\) 为原整层真实净功，\(d m=H\beta_J\,d\lambda\)。#324 (9) 的早段端点估计逐组给 \(C_{\rm e}\sqrt\gamma\,S\) 的归一化误差，对任意共同平移有效。记 (8) 右端为 \(V_\xi(\Delta)\)，由原有符号式给
\[
 \boxed{
 \frac{Q_\xi}{4H\beta_J}
 \le C S_{\rm out}(\Delta)-\mathcal M_\xi(\Delta)
        +C_{\rm e}\sqrt\gamma\,S+V_\xi(\Delta).
 }
 \tag{9}
\]
零占据组的原功为零，可直接省去。当宽接收区间移后覆盖全层，且实际净功 \(\frac{Q_\xi}{4H\beta_J}\ge\theta S\)，由 (8)–(9) 强迫
\[
 K(\Delta)\ge
 c_\gamma\,\frac{S}{m_\Sigma/\chi}
 \left[\theta+\frac{\mathcal M_\xi(\Delta)}{S}
                  -C_{\rm e}\sqrt\gamma\right]_+^2 ,
 \qquad q\ge1,\ S>0,\ m_\Sigma>0 .
 \tag{10}
\]
这里是实际路径代价的下界，位移选择如用自然位移则只读 \(\mathcal K_*\)。若 (5) 的内侧占据至少为 \(\lambda S l\)，自然位移已覆盖全层，先使 \(C_{\rm e}\sqrt\gamma\le c_2\lambda/2\)，负裕量便可抵过小 \(\mathcal K_*\) 的晚段扰动。更具体地，\(\mathcal K_*\,m_\Sigma\le C\chi S K_b\) 由 #315 给出，在本可比范围 \(K_b\le C_\gamma \mathscr D_b(s,t)/l\)，其中 \(\mathscr D_b(s,t)=\int_s^t\|\nabla b\|_{2,\mu}^2dv\)。这里用实际 Sobolev 及 \(v-s\ge\delta_j/2\)。因此自然位移覆盖全层时，(10) 强迫
\[
 \mathscr D_b(s,t)/l
 \ge c_\gamma\,[\theta+\mathcal M_\xi(\Delta_*)/S-C_{\rm e}\sqrt\gamma]_+^2 .
\]
充分小的真实临界子午耗散因此能在这类完整近处组上认证非正。补偿所用的是同一份实际速度场与原净功。[#315 物理路径界](../xi-moving-axial-reference-20261208/README.md)

在 #323 的原互补余额中，令 \(\mathscr G\) 为 #324 (1) 覆盖的原不可比组，取 \(\mathscr A\subset\mathscr G\) 为 (9) 认证非正的完整层。对 \(\mathscr A\) 保留完整四端功，对 \(\mathscr G\setminus\mathscr A\) 应用 #324 的近远分割。于是
\[
 R_{\rm other}(W)\le
 R_{\rm tr}(W)+R^{\rm near}_{\mathscr G\setminus\mathscr A}(W)
 +\sum_{\rm low}(\mathcal B_C+\mathcal E_C)
 +\epsilon_{\rm far}P_c(W).
 \tag{11}
\]
远处费用只对这次近远分割的完整层使用。低格仍按 #323 原格、同一缓冲与自然位移记账。其中 (2) 覆盖的组有非正参照，若负裕量还能抵过原早段上界，可在该组将两项合起来支付。其余早段部分可继续按 #324 的有界接收时间读数分账，取不交组以避免重复。#323 的晚段中心化支付直接沿用。[#323 整窗归属](../../ns01-signed-budget-retrospective-20261208.md)

## 5. 实质推进和边界

原负参照域扩到整个接收区间。此前落在中心扩散带之外、但仍在长区间内的出生功可以参与同一负参照，两个内侧段还给量化抵扣。径向平方估计使宽接收区间的真实漂移门槛可以用 (10) 检验，常数无需随 \(|J|/l\) 增长。

全区间的一致严格负裕量仍有限制。固定 \(r,\rho,d,h_E\) 并令左端在 \(0\)，把右端推远时，中点附近离两片终端支持变远，参照梯度可以趋零。在左端一个固定邻域内，另一端的角核及热传到该邻域的实际右侧到达域贡献也趋零。具体地，左侧到达域上右核用相反角的距离三次界，右侧到达域用轴向高斯尾与平移不变的局部核积分。因此参照及其轴向导数在该邻域趋于 \(P_0(K_{y_L}\mathbf1_{E_L})\) 及其导数。此单端终端在每一径向切片以左端为中心偶对称、随距离非增，且有非零切片。径向核为正，故高斯卷积在左端外侧 \(z<0\) 有严格正导数。例如在 \([-l/2,-l/4]\) 上，对足够宽的接收区间仍有正的完整参照端点差。这个外侧例子检验的是同形终端的扩散参照，真实原门上的父解实现仍是独立义务。

即使在 (10) 强迫 \(\mathscr D_b(s,t)\gtrsim l\) 的范围，递减尺度上的未归一化耗散仍可能可和。下一项是在同一原超额窗上检验带外出生、未覆盖的近处层或满足 (10) 的实际漂移能否承担固定份额。整份 \(R_{\rm other}\)、原 \(P_c/256+C\) 与首次奇异同族 Hall 仍开放。

证据为手工解析及 [19,160 组有限有理复算](check.py)，覆盖反射次序、内侧段几何、径向热变换、加权能量、原分账一次计量和位移费用。连续推导待独立复核。实时 BRK 根契约仍限归一化周期瞬时场。
