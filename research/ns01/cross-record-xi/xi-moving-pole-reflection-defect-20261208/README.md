# 移动接收端点的出生反差与漂移缺陷

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main b7ef0428fdeab01a6945c2ccad91c460dd3c6e9a。承接 [#330 同一原窗的自身功](../xi-receiver-pole-outer-reference-20261208/README.md) 和 [#328 跨水平共同位移](../xi-reflected-birth-shoulder-20261208/README.md)。

对每个原接收端点，在同一移动平面下保留真实速度中的反射对称部分作比较传播。自身净功精确等于实际缓冲后出生测度的偶部读数，与破坏反射的速度对同一实际奇部测度所做的功。反射缺陷的漂移界只使用原真实占据及物理耗散。

## 1. 同一原端点与移动坐标

沿用同一三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解。沿用 #323 晚超额窗 \(W\)、原真实 \(\eta_t(s),B,\rho<h_\delta(t)\)、全档接收前缀、#295 到达域与 #330 一次长滞后支付。只核对 #330 \(\mathscr A\) 的原完整长接收组及其自身功。给定原组 \(\xi=(s,t,r,\rho,h,h',J)\)，\(J=(\zeta_L,\zeta_R)\)，设
\[
 d=t-s,\quad l=\sqrt d,\quad q=|J|/l\ge1,\quad \beta_J=1,\quad
 U_J=\rho/l,\quad \chi=\min(1,M_j^2r^2),\quad S=\sum_I\min(1,M_j|I|).
\]
使用物理测度 \(d\mu=r\,dr\,dz\)。#330 (1) 给 \(r+d^{1/4}\sqrt{D(s,t)}\le\Lambda l\) 与 \(M_jl\le\Lambda\)，原出生间隙给 \(M_jl\ge\sqrt{c_b}\)。取 #324 的 \(L\asymp l\)，\(d\le L^2\)，以及实际早缓冲终点 \(w=s+\gamma M_j^{-2}\le s+d/4\)，\(\gamma>0\) 固定。

沿用原带符号端点测度在 \(w\) 的实际传播 \(\Sigma_w\)，并记
\[
 \sigma_v=\Sigma_wT^b_{w,v},\qquad
 \omega_v=|\Sigma_w|T^b_{w,v},\qquad m=|\Sigma_w|(1).
\]
零占据时原自身功为零。两端的实际终端分别为 \(\Phi_a=K_{y_a}\mathbf1_{E_a}\)，\(a=L,R\)，符号 \(\epsilon_L=1,\epsilon_R=-1\)。这里只对 #330 的这两项作比较。原交叉功仍用 #330 的真实分账。

取原位移总量 \(\Delta\) 的 #315 晚段速度 \(\upsilon(v)\)，也可取自然位移对应速度。若在一组出生水平上共用总位移，沿用 #328 的费用和取法。以下比较传播使用选定的整条中心路径。令
\[
 c_a(v)=\zeta_a-\int_v^t\upsilon(u)\,du,\qquad y=z-c_a(v).
\]
从 \(w\) 到 \(t\)，该移动坐标中的实际漂移为
\[
 B_a^r(v,r,y)=b^r(v,r,y+c_a(v)),\qquad
 B_a^z(v,r,y)=b^z(v,r,y+c_a(v))-\upsilon(v).
\]
记 \(J_0(r,y)=(r,-y)\) 为轴向坐标反射，向量反射取
\[
 \mathscr R B(r,y)=(B^r(r,-y),-B^z(r,-y)).
\]
将 \(B_a\) 写成 \(\bar B_a+e_a\)，其中 \(\bar B_a=(B_a+\mathscr RB_a)/2,\ e_a=(B_a-\mathscr RB_a)/2\)。它们继承物理三维散度零。特别地，\(\bar B_a^r\) 为偶函数，\(\bar B_a^z\) 为奇函数，平移速度项从 \(\bar B_a^z\) 中消去。实际速度的反射缺陷为
\[
 e_a^r=\tfrac12(b^r(r,c_a+y)-b^r(r,c_a-y)),\qquad
 e_a^z=\tfrac12(b^z(r,c_a+y)+b^z(r,c_a-y))-\upsilon .
 \tag{1}
\]
这就是后面读取的同父速度分量。

## 2. 镜像出生与真实晚段功的恒等式

把 \(\sigma_v,\omega_v\) 平移到以 \(c_a(v)\) 为原点的坐标，记 \(\tilde\sigma_{a,v},\tilde\omega_{a,v}\)。定义
\[
 \tilde\sigma_{a,v}^{\rm ev}=(\tilde\sigma_{a,v}+J_{0*}\tilde\sigma_{a,v})/2,\qquad
 \tilde\sigma_{a,v}^{\rm od}=(\tilde\sigma_{a,v}-J_{0*}\tilde\sigma_{a,v})/2 .
\]
二者的总变差均受
\(\tilde\omega_{a,v}^{\rm av}=(\tilde\omega_{a,v}+J_{0*}\tilde\omega_{a,v})/2\) 支配。

在 \(t\) 时 \(c_a(t)=\zeta_a\)，故移到新坐标的原 \(\widetilde\Phi_a(r,y)=\Phi_a(r,\zeta_a+y)\) 是偶函数。用 \(L_{-1}+\bar B_a\cdot\nabla\) 的轴杀死比较传播，记 \(\bar g_{a,v}=\bar T_{a;v,t}\widetilde\Phi_a\)。比较算子与 \(J_0\) 对易，从而 \(\bar g_{a,v}\) 为偶函数。径向导数为偶，轴向导数为奇，因此 \(e_a\cdot\nabla\bar g_{a,v}\) 为奇函数。

设 \(Q_a=a_{I,J}\int T^b_{w,t}\Phi_a\,d\Sigma_w\) 为该原端不含 \(\epsilon_a\) 的自身功。由同一个轴杀死 Duhamel 比较，
\[
 \boxed{\qquad
 \frac{Q_a}{a_{I,J}}
  =\int \bar g_{a,w}\,d\tilde\sigma_{a,w}^{\rm ev}
    +\int_w^t\int e_a(v,X)\cdot\nabla\bar g_{a,v}(X)
                       \,d\tilde\sigma_{a,v}^{\rm od}(X)\,dv .
 \qquad}
 \tag{2}
\]
证明先把晚段真实读取变换到移动坐标。以 \(\bar g_{a,v}\) 对真实 \(\tilde\sigma_{a,v}\) 作时间配对，正好留下 \(B_a-\bar B_a=e_a\)。首项只读偶部，积分项只读奇部。两个 \(Q_a\) 以原 \(\epsilon_a\) 相加给 #330 的整层 \(Q^{\rm own}\)，仍读同一个终端和同一个实际带符号出生层。

在固定正规前缀上可先截轴和空间远端。对离轴光滑终端，\(L_{-1}r^2=0\)，而 \(\bar B_a^r/r\) 有界，比较传播的轴迹由 \(C r^2\) 控制，因而截轴时的差额趋零。原 \(K_{y_a}\mathbf1_{E_a}\) 在固定原组的 \(E_a\) 上属于物理 \(L^2\)。可用离轴、反射偶的光滑近似，按下面的带权能量及实际占据密度传递 Duhamel。移动坐标只改变轴向读数，截轴边界保持一致。[#317 的原终端比较](../xi-signed-late-terminal-gradient-20261208/README.md)

第一项读到的失配与 #330 的出生镜像有精确联系。在出生时间，把坐标原点取为 \(c_a(w)=\zeta_a-\Delta\)。若 \(A(y)=\mathbf1_{\Omega_h}(c_a(w)+y)\)，原带符号出生端点在固定半径上的轴向测度为 \(-\partial_y A\)。其偶部为 \(-\tfrac12\partial_y[A(y)-A(-y)]\)。因此原出生镜像反差决定出生时的偶部。(2) 在 \(w\) 读取实际偶部，随之保留早缓冲内真实传播生成的失配。

## 3. 物理能量与反射缺陷的上界

由 #326 的实际径向尾，移位与反射都不变径向坐标，故
\[
 \frac{d\tilde\omega_{a,v}^{\rm av}}{d\mu}\le C_{\Lambda,\gamma}\chi S L^{-3}w_L(r),\qquad
 w_L(r)=\exp[-\alpha_0(\sqrt{1+(r/L)^2}-1)].
 \tag{3}
\]
\(\tilde\omega_{a,v}^{\rm av}\) 的质量至多 \(m\le C\chi S\)，(3) 对两个端点同时成立。大出生外壳的情形沿用 #326 对径向尾的逐区间估计与真实整层合并。[#326 实际占据](../xi-wide-receiver-reference-drift-20261208/README.md)

这里的比较传播用作线性参照。其径向速度由同一父解的两个原读数平均，\(\|\bar B_a^r(v)\|_6\le\|b(v)\|_6\)。对 \(u(h)=\bar g_{a,t-h}\)，记 \(E(h)=\int w_Lu^2d\mu,\ A(h)=\int w_L|\nabla u|^2d\mu\)，在物理测度下作平方测试，
\[
 \tfrac12 E'(h)+A(h)
 =-\int w_L'uu_r\,d\mu+\int w_L'u^2\,dr\,dy
   -\tfrac12\int w_L' \bar B_a^r u^2\,d\mu .
 \tag{4}
\]
中项非正，\(|w_L'|\le C w_L/L\)。漂移项由 \(CL^{-1}\|b\|_6\|w_L^{1/2}u\|_{12/5}^2\) 控制。三维插值和 Sobolev 给
\(\|w_L^{1/2}u\|_{12/5}^2\le C E^{3/4}(A+L^{-2}E)^{1/4}\)。
用 Young 得
\[
 E'(h)+A(h)\le C\bigl(L^{-2}+L^{-4/3}\|b(t-h)\|_6^{4/3}\bigr)E(h).
\]
该系数在 \(h\in[0,t-w]\) 的积分至多
\(C(d/L^2+L^{-4/3}d^{1/3}\mathscr D_b(s,t)^{2/3})\le C_\Lambda\)，
其中 \(\mathscr D_b(s,t)=\int_s^t\|\nabla b(v)\|_{2,\mu}^2\,dv\)。轴对称子午与旋流的物理梯度正交，故 \(\mathscr D_b\le D(s,t)\)，使用 #324 (1) 的 \(D(s,t)\lesssim_\Lambda\sqrt d\)。初始 \(E(0)\le C\rho^2 L\) 是 #326 单端的径向加权 Newton 核平方界。于是
\[
 \int_w^t\int w_L|\nabla\bar g_{a,v}|^2\,d\mu\,dv\le C_\Lambda\rho^2 L .
 \tag{5}
\]
同一 \(\bar B_a\) 为物理三维无散度，故 v0.51 (51.4) 在共同截轴域的收缩和 Nash 推导适用。单端弱 \(L^3\) 核与 \(t-w\asymp d\) 给 \(\|\bar g_{a,w}\|_\infty\le C U_J\)。[物理 Nash 与轴杀死](../xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) · [单端径向平方界](../xi-wide-receiver-reference-drift-20261208/README.md)

定义实际读取
\[
 \mathcal I_a=\chi^{-1}\int_w^t\int |e_a|^2\,d|\tilde\sigma_{a,v}^{\rm od}|\,dv,\qquad
 B_{\rm sym}=(\chi U_J)^{-1}\sum_a\epsilon_a\int\bar g_{a,w}\,d\tilde\sigma_{a,w}^{\rm ev}.
\]
由 (2)–(5) 在同一测度上 Cauchy–Schwarz，
\[
 \boxed{\qquad
 \frac{Q^{\rm own}}{4H\beta_J}
 \le B_{\rm sym}+ C_{\Lambda,\gamma}\sqrt{S(\mathcal I_L+\mathcal I_R)} .
 \qquad}
 \tag{6}
\]
这里 \(a_{I,J}\chi U_J=4H\beta_J\)。\(B_{\rm sym}\) 保留符号，也可由 \(C\chi^{-1}\sum_a |(\epsilon_a\tilde\sigma_{a,w}^{\rm ev})^+|(1)\) 支配。因 \(\bar g\ge0\)，只需读取导致正功的符号。对一个端点，若实际缓冲后偶部为零且反射缺陷在实际奇部上为零，则该端实际自身功为零。这允许真实漂移的反射对称部分存在。

对 \(\upsilon=\upsilon_\Delta\) 还可核对实际耗散上界
\[
 \mathcal I_a\le C_{\Lambda,\gamma} S\,\mathscr D_b(s,t)/l
              + C (m/\chi)\,(\Delta-\Delta_*)^2/\mathcal H .
 \tag{7}
\]
由 \(|e_a|^2\le (|B_a|^2+|\mathscr RB_a|^2)/2\) 及 \(\tilde\omega^{\rm av}\) 对反射不变，先用该正占据支配。实际 \(b\) 的项以 \(\|b\|_6^2\|d\tilde\omega^{\rm av}/d\mu\|_{3/2}\) 估计，后者由质量和 (3) 至多为 \(C_{\Lambda,\gamma}\chi S/l\)。速度项只乘原存活质量 \(mp(v)\)。自然速度的平方由实际原占据上的 \(|b^z|^2\) 通过 Jensen 支付，指定总位移的增量按 #315 (5) 恰计 \((\Delta-\Delta_*)^2/\mathcal H\)。式 (7) 是同一原时段的物理上界，(6) 可以继续读更小的实际 \(\mathcal I_a\)。不同原组对同一物理时段的重复读取仍须合计。[#315 位移能量](../xi-moving-axial-reference-20261208/README.md)

## 4. 原窗中的实际耗散读权与必要量

保留 (7) 证明中的实际奇部占据。把 \(|\tilde\sigma_{a,v}^{\rm od}|\) 平移回物理坐标，记其正测度为 \(\nu_{a,v}\)，原正占据为 \(\omega_v\)。设
\[
 r_{a,v}=\frac{\nu_{a,v}(1)}{\omega_v(1)}\in[0,1],\qquad
 M_{a,\xi}(v)=\chi^{-1}
       \left(\left\|d\nu_{a,v}/d\mu\right\|_{3/2}
                    +r_{a,v}\left\|d\omega_v/d\mu\right\|_{3/2}\right).
\]
零质量处取零。由于 \(\nu_{a,v}\) 在移动平面反射下不变，(1) 的平方在 \(\nu_{a,v}\) 上至多为实际移位速度 \(B_a\) 的平方积分。把 \(\upsilon_\Delta\) 拆成原自然速度与指定总位移的增量，自然速度由 Jensen 用 \(\omega_v\) 估计时保留系数 \(r_{a,v}\)。于是
\[
 \mathcal I_a
 \le C\int_w^t M_{a,\xi}(v)\|\nabla b(v)\|_2^2\,dv
   +\frac{C m}{\chi}\int_w^t r_{a,v}p(v)|\upsilon_\Delta-\upsilon_*|^2\,dv .
 \tag{7a}
\]
这里 \(p(v)=\omega_v(1)/m\)。第二项至多为原指定总位移费用 \(C(m/\chi)(\Delta-\Delta_*)^2/\mathcal H\)。相较于 (7)，(7a) 保留了原有符号奇部在当时实际占据中的质量比例和密度。它只使用真实子午速度及原位移增量。

令 \(\mathscr A\) 为 #330 (10) 中保留的长接收完整层，\(dm=H\beta_J\,d\lambda\)。设
\[
 B_{\mathscr A}^{\rm sym}=4\int_{\mathscr A}B_{\rm sym}\,dm,\qquad
 S_{\mathscr A}=\int_{\mathscr A}S\,dm,\qquad
 \mathcal I_{\mathscr A}=\int_{\mathscr A}(\mathcal I_L+\mathcal I_R)\,dm .
\]
按同一原积分权再用 Cauchy–Schwarz，
\[
 \mathcal R_{\mathscr A}^{\rm own}(W)
 \le B_{\mathscr A}^{\rm sym}+C_{\Lambda,\gamma}\sqrt{S_{\mathscr A}\mathcal I_{\mathscr A}}.
 \tag{8}
\]
可在每个完整层上与 #330 原带符号镜像参照和全部漂移的上界取小。对 \(0<S_{\mathscr A}<\infty\)，若在扣除其余项后 \(\mathcal R_{\mathscr A}^{\rm own}(W)\ge\theta P_c(W)\)，且 \(B_{\mathscr A}^{\rm sym}\le\theta P_c(W)/2\)，则
\[
 \mathcal I_{\mathscr A}\ge c_{\Lambda,\gamma}\,
                         \theta^2 P_c(W)^2/S_{\mathscr A}.
 \tag{9}
\]
#310 的同一宽度与原档时间界给 \(S_{\mathscr A}\le C\sum_jP_j^*(W)L_j(W;\tau_0)\)。例如原门读数给 \(S_{\mathscr A}\le K P_c(W)\) 时，(9) 强迫 \(\mathcal I_{\mathscr A}\ge c_{\Lambda,\gamma}\theta^2 P_c(W)/K\)。这将所需的漂移系在奇部实际占据上。若 \(S_{\mathscr A}\) 或早缓冲留下的偶部读数过大，仍需保留各项的真实有符号读数。[#310 原档前缀](../xi-pair-width-receiver-gate-20261208/README.md)

两个原时间端都在同一 \(W\)，故 \([w,t]\subset W\)。把 (7a) 沿原组与两端求和，令
\[
 M_{\mathscr A}(v)=\int_{\mathscr A}\mathbf1_{\{w\le v\le t\}}
                 \sum_a M_{a,\xi}(v)\,dm .
\]
则 \(\mathcal I_{\mathscr A}\) 由 \(C\int_W M_{\mathscr A}(v)\|\nabla b(v)\|_2^2dv\) 和原位移增量合计支配。将 (2) 的晚段积分按这个读权的两个时间区域拆开，在 \(M_{\mathscr A}\le K_b\) 上对 (7a) 的物理耗散部分应用 (6)–(8) 的 Cauchy–Schwarz。实际耗散合计最多乘 \(CK_b\)。若同时 \(S_{\mathscr A}\le K P_c(W)\)，这部分对原净功的上界至多
\[
 C_{\Lambda,\gamma}\sqrt{K K_bP_c(W)\mathscr D_b(W)}
 \le\varepsilon P_c(W)+C_{\Lambda,\gamma,\varepsilon}K K_b\mathscr D_b(W).
 \tag{10}
\]
固定 \(K,K_b\) 时第二项随晚窗消失。式 (10) 支付的是有界读取部分。超出该读权的实际对称缺陷、原附加位移及缓冲后偶部读数仍按 (8) 保留。

回到原互补余额，只对 \(\mathscr A\) 使用 (8)。其余原不可比组继续用 #324 的近远分账，\(\mathscr A\) 的实际交叉功用 #330 的原付款。从 #330 (10) 换到 (8) 时，\(B_{\mathscr A}^{\rm mid}+D_{\mathscr A}^{\rm own}\) 和此前已扣掉的该**自身项**近端与尾部参照费用，整体换成 (8)。这是对同一个自身功的两份上界。真实交叉功、补集实远功及长滞后费用各只读一次。[#330 的原分账](../xi-receiver-pole-outer-reference-20261208/README.md) · [#323 互补余额](../../ns01-signed-budget-retrospective-20261208.md)

实质推进是用同一移动端点把原实际自身净功分到两个可计算的量上。出生侧读真实早缓冲后未抵消的偶部，晚段只读破坏反射的速度与同一真实奇部的配对。原来按全部漂移能量计算的上界可以保留作对照。剩余问题是初始镜像对称经过实际热漂移能保留多少，以及原晚窗的反射缺陷读取权如何联合支付。单一尺度的实际物理耗散仍可按 \(l\) 的量级递减并可和。整份 \(R_{\rm other}\)、原 \(P_c/256+C\) 及首次奇异同族 Hall 继续开放。

证据为手工解析及 [4,828 组有限有理复算](check.py)。连续推导待独立复核。BRK 实时根仍限归一化周期瞬时场。
