# 抵消后路径的局部梯度与耗散复用

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 7903496aad3640b6855eb9be2717c4e94ffc8b01。承接 [#315 共同轴向平移](../xi-moving-axial-reference-20261208/README.md)、[#314 整层参照符号](../xi-signed-driftless-gap-comparison-20261208/README.md) 与 [#313 空隙的一次物理支付](../xi-gap-depth-dissipation-payment-20261208/README.md)。

对 #315 抵消后的实际占据测度，把去除共同轴向平移后的速度量绑定到轴心圆柱内的物理梯度及柱外占据尾量。再对所有原配对求和，显式得到同一个时空梯度被读取的权重。该权重有界的部分可以加入原有限物理支付，保留高权重部分及原带外净功。

## 1. 读数与物理量

沿用同一三维全空间、无外力、黏性一、有限能量、环量有界的严格轴对称强父解，正规前缀 \(a\le T<T_*\)，以及 #312 完整出生层的 \(\mathcal R_0\)。固定一个原整层组 \(\xi=(s,t,r,\rho,h,h',J)\)。记 \(d=t-s\)，\(s\in\mathcal I_j\)，\(w=s+\delta_j\)，\(v_0=s+\delta_j/2\)，保持原 \(\delta_j=\gamma M_j^{-2}\le d/4\)、原终端 \(E,\Phi\)、原 \(B,\eta_t(s)\)、#287 的全档前缀及原宽度
\[
 S=\sum_I\min(1,M_j|I|),\quad n_\xi=\#\{I\},\quad
 \chi=\chi_j(r),\quad \beta_J=\min(1,|J|/\sqrt d).
\]
在零权层取零。#315 的实际有符号出生测度是 \(\Sigma_w\)，令 \(m_\Sigma=|\Sigma_w|(1)\)。\(m_\Sigma=0\) 的原整层已为零。对其余层定义
\[
 \omega_v=|\Sigma_w|T^b_{w,v},\quad w\le v\le t,\qquad
 a_v=\|d\omega_v/d\mu\|_\infty,\qquad d\mu=r\,dr\,dz .
\]
\(\omega_v/m_\Sigma\) 就是 #315 的 \(\pi_v\)。由真实短窗梯度及 Nash，
\[
 \omega_v(1)\le m_\Sigma\le C\chi S,\qquad
 a_v\le C\chi S(v-s)^{-3/2}.
 \tag{1}
\]
证明是 \(|\Sigma_w|T^b_{w,v}\le|\Sigma_{v_0}|T^b_{v_0,v}\)，\(\|\Sigma_{v_0}\|_{\rm TV}\le C\chi S\)，且 \(v-v_0\ge(v-s)/2\)。对 \(v>w\) 也有 \(a_v\le C m_\Sigma(v-w)^{-3/2}\)，可以在同一密度上界处取小。

记子午速度 \(b=b^re_r+b^ze_z\)，\(\mathcal E_b(v)=\int|\nabla b(v)|^2d\mu\)，\(\mathscr D_b(X)=\int_X\mathcal E_b(v)dv\)。三维轴对称分解给 \(\|\nabla u\|_2^2=\|\nabla b\|_2^2+\|\nabla(u^\theta e_\theta)\|_2^2\)（使用同一角测度归一化）。故无外力能量界给 \(\mathscr D_b([a,T_*))<\infty\)。#313 的 \(\mathscr D_z\) 读取旋流梯度，以下读取子午梯度，两份均来自同一父解的物理耗散。

## 2. 柱内梯度与柱外占据

在每个 \(v,\xi\) 选择以轴为中心的圆柱
\[
 Q=\{(r',z):0<r'<R,\ |z-z_v|<L\},\qquad
 m_{\rm out}=\omega_v(Q^c).
\]
\(R,L>0\) 及 \(z_v\) 可随实际配对可测地变化。令
\[
 V_v=\int(b^r)^2d\omega_v+
                \inf_{a_0\in\mathbb R}\int(b^z-a_0)^2d\omega_v .
\]
故 \(m_\Sigma\mathcal K_*=\int_w^t V_v\,dv\)，其中 \(\mathcal K_*\) 是 #315 从实际轴向均速得到的最小能量。以下推出统一的
\[
 V_v\le C\left[
   a_v R^2\int_Q|\partial_r b^z|^2d\mu
  +a_v(R^2+L^2)\int_Q|\partial_z b^z|^2d\mu
  +a_v^{1/3}m_{\rm out}^{2/3}\mathcal E_b(v)\right].
 \tag{2}
\]

柱内径向项通过不可压直接控制。离轴的 \( (r'b^r)_{r'}=-r'\partial_z b^z\) 与轴的零径向通量给
\[
 b^r(r',z)=-{r'}^{-1}\int_0^{r'}u\,\partial_z b^z(u,z)\,du,\qquad
 |b^r(r',z)|^2\le \tfrac12\int_0^{r'}u|\partial_z b^z(u,z)|^2\,du .
\]
对 \(\omega_v|_Q\) 积分，交换 \(r',u\) 后的实际权是
\(\frac12\int_u^R (d\omega_v/d\mu)(r',z)r'\,dr'\)，至多 \(a_v R^2/4\)。因此这一项只读同一柱内的轴向梯度。

柱内轴向项以 \(\omega_v|_Q\) 上的均速作参照。由于均值最小化平方偏差，该柱内项可用物理体积均值 \(\overline b_Q^z\) 作上界。先在每个轴切片减掉圆盘均值，对圆盘内方差使用 \(R^2\) 的 Poincaré 界。再对切片均值的轴向方差使用 \(L^2\) 的一维界，均值的导数平方用 Jensen 控制。两项相加得到 \(C(R^2\int_Q|\partial_r b^z|^2+L^2\int_Q|\partial_z b^z|^2)\)，再乘 \(a_v\)。[Poincaré 方差分解](https://www.math.u-bordeaux.fr/~mibonnef/Poincare__Toulouse.pdf#page=12)

若 \(m_{\rm out}\le\omega_v(Q)\) 且柱内质量为正，则柱外轴向项至多
\[
 2\int_{Q^c}|b|^2d\omega_v
   +2\frac{m_{\rm out}}{\omega_v(Q)}\int_Q |b|^2d\omega_v.
\]
按各部分用 \(\|\rho_v\|_{3/2}\le a_v^{1/3}\|\rho_v\|_1^{2/3}\)（\(\rho_v=d\omega_v/d\mu\)）与三维 Sobolev。由于 \(m_{\rm out}\omega_v(Q)^{-1/3}\le m_{\rm out}^{2/3}\)，上式及柱外径向项均由 (2) 的尾项支配。若 \(m_{\rm out}>\omega_v(Q)\)，全域取轴向参照零，以 \(\omega_v(1)\le2m_{\rm out}\) 同样得到尾项。零质量取零。

由此，较大的全空间物理梯度只有经过实际柱内读取或柱外占据尾量才进入这一上界。当源轨迹散落在几块区域时，还需保留不同区域均速的差。比如对两个占据子集，质量为 \(m_1,m_2\)，均速为 \(a_1,a_2\)，在各自方差之外还有 \(m_1m_2(a_1-a_2)^2/(m_1+m_2)\)。可以用光滑轴对称流函数 \(\psi(r,z)=r^2\chi_0(r)\xi_0(z)/2\) 构造这一点的瞬时诊断。径向截断 \(\chi_0=1\) 的核心内，\(\xi_0\) 取两个不同的轴向平台，径向速度在平台内为零，轴向速度分别为平台值。若一个采样同时分摊到两平台，各柱内梯度为零而共同方差可为正。这个诊断是对速度与采样的代数约束，实际 \(\omega_v\) 仍由 (1) 的父解流决定。

## 3. 汇合原配对后的耗散支付

用 \(Q_\xi^{\rm e}\) 表示 (2) 右侧对 \(w\le v\le t\) 的积分，因而
\(m_\Sigma\mathcal K_*\le Q_\xi^{\rm e}\)。将右侧在 \((v,X)\) 处的三个非负系数写成
\[
 A_{r,\xi}= C a_v R^2\mathbf1_Q,\quad
 A_{z,\xi}= C a_v(R^2+L^2)\mathbf1_Q,\quad
 A_{{\rm out},\xi}= C a_v^{1/3}m_{\rm out}^{2/3}.
\]
最后一个系数乘全域的 \(|\nabla b(v,X)|^2\)。三系数在 \(v\notin[w,t]\) 时取零。沿用出生与接收的整层测度 \(d\lambda=\eta_t(s)d\nu_\ell^0d\nu_k\)，故原 \(dm=H\beta_J\,d\lambda\)。
令
\[
 Z_\xi=H\beta_J\,m_\Sigma/\chi,\qquad
 U_\xi=\frac{Z_\xi^6}{n_\xi^5 m_\Sigma},\qquad
 \mathfrak M_i(v,X)=\int U_\xi A_{i,\xi}(v,X)\,d\lambda(\xi)
       \quad (i=r,z,\mathrm{out}).
 \tag{3}
\]
只在 \(m_\Sigma,n_\xi,\chi>0\) 的原组上使用这些分式。物理 \(v,X\) 的累计读取量 \(\mathfrak M_i\) 是对完整同父原组求和，所有后续窗口限制只缩小其非负积分。

对任意固定 \(\Lambda>0\)，在 \(Q_\xi^{\rm e}\) 内按 \(\mathfrak M_i(v,X)\le\Lambda\) 与其补分为 \(Q_\xi^{\rm pay}\) 和 \(Q_\xi^{\rm rem}\)。这一拆分施加于非负梯度上界，保留实际有符号的 \(\mathcal R_0\)。Tonelli 给同窗 \(W\) 上的
\[
 \int_W U_\xi Q_\xi^{\rm pay}d\lambda
                           \le 3\Lambda\mathscr D_b(W).
 \tag{4}
\]
这里 \(W\) 限制 \(s,t\)，故物理时间 \(v\) 也在 \(W\) 内。一个梯度点虽然可被多个 \(\xi\) 读取，(4) 的计费按 (3) 的总权一次计算。

#315 的 \(F_q(K)\le\min(1,K^{1/6})\)。将自然平移后的晚段误差按 (4) 拆开，保留所选额外位移的二次价格。由 Hölder，
\[
 \begin{split}
 \int_W Z_\xi(Q_\xi^{\rm pay}/m_\Sigma)^{1/6}d\lambda
 &=\int_W n_\xi^{5/6}(U_\xi Q_\xi^{\rm pay})^{1/6}d\lambda\\
 &\le \left(\int_W n_\xi\,d\lambda\right)^{5/6}
           (3\Lambda\mathscr D_b(W))^{1/6}.
 \end{split}
 \tag{5}
\]
完整前缀有 \(\int_{[a,T]}n_\xi d\lambda\le\nu_\ell(T)\nu_k(T)\)。按 #295 (2)，在 \(P_c(a,T)\to\infty\) 时这项为 \(o(P_c)\)。结合有限物理耗散，(5) 是 \(o(P_c)\)。当 \(P_c\) 有界时，两端测度乘积一致有界，晚窗的 (5) 随物理尾量趋零。这个支付保持原同父时序，未把按组归一的 \(K_*\) 逐次累加为真实耗散。

## 4. 正规前缀上的读取权确实有限

可选满足 \(R,L\le C_0\sqrt{v-s}\) 的圆柱族。由 (1) 得
\(A_{i,\xi}\le C_{C_0}\chi S(v-s)^{-1/2}\) 对三个分量均成立。又由 \(m_\Sigma\le C\chi S\)、\(S\le n_\xi\)，有
\[
 U_\xi A_{i,\xi}\le C_{C_0}(H\beta_J)^6 S(v-s)^{-1/2}.
\]
用 \(|\Gamma|\) 一致有界及 #295 的
\(H=(g_Ig_J/m_a\sqrt{d})\chi\sqrt{\rho/r}\)。
在 \(w\le v\) 时，\(d\ge c_b/M_j^2\)、\(v-s\ge\gamma/M_j^2\)、\(\chi/\sqrt r\le\sqrt{M_j}\)。因而后一上界至多 \(C m(v)^{10} n_\xi g_J^6\rho^3\)，其中 \(m(v)\) 是原峰值记录。在正规 \(v\)，出生侧 \(\int n_\xi d\nu_\ell^0\le\nu_\ell(v)<\infty\)。接收侧 \(g_J^6\rho^3 d\nu_k\) 由有界环量、固定接收径向外界和 coarea 支配于 \(C A_B(t)\,dt\) 的全读数。这给
\[
 \mathfrak M_i(v,X)\le C_{C_0}m(v)^{10}\nu_\ell(v)
                              \int_a^{T_*}A_B(t)\,dt<\infty .
 \tag{6}
\]
估计只使用原有效配对的正测度。它允许权重在 \(v\uparrow T_*\) 时增长。因此 (4) 的低权重支付覆盖正规前缀，并将剩余问题定位到高权重的晚段采样。

## 5. 原超额条件与实质推进

记 \(K_\Delta=(\Delta-\Delta_*)^2/\mathcal H\) 为 #315 的指定位移增量。由 \(F_q\) 的幂次界，
\[
 Z_\xi F_q(\mathcal K_*+K_\Delta)
 \le Z_\xi\min(1,K_\Delta^{1/6})
     +Z_\xi\min(1,(Q_\xi^{\rm rem}/m_\Sigma)^{1/6})
     +Z_\xi(Q_\xi^{\rm pay}/m_\Sigma)^{1/6}.
\]
设
\[
 U_\Delta^{\rm rem}=S e_{\rm early}
   +(m_\Sigma/\chi)\left[\min(1,K_\Delta^{1/6})
                      +\min(1,(Q_\xi^{\rm rem}/m_\Sigma)^{1/6})\right],
 \qquad
 Y_\Delta^{\rm rem}=\min\{Y_\Delta,\ 4[B_\Delta+C U_\Delta^{\rm rem}]_+\}.
\]
原窗 \(W\) 在 \(d<\tau_0\) 的整层估计为
\[
 \mathcal R_0(W;d<\tau_0)\le
 \int_W Y_\Delta^{\rm rem}\,dm
 +\frac{C\Lambda_g}{1-2^{-\sigma}}\mathscr D_z(W)
 +C\left(\int_W n_\xi d\lambda\right)^{5/6}
            (3\Lambda\mathscr D_b(W))^{1/6}.
 \tag{7}
\]
\(\Lambda_g\) 是 #313 的空隙阈值，\(\Lambda\) 是本轮的梯度读取阈值。原有符号 \(B_\Delta\)、早段和指定位置的误差均按原读数计。若原预算失败，对每个固定正规起点 \(b\)，当 \(P_c\to\infty\) 时 (5) 在 \(T\uparrow T_*\) 为 \(o(P_c(b,T))\)。若 \(P_c\) 一致有界，则可直接用晚窗尾量。故 #308 的抽窗可要求终点足够晚。取 \(\epsilon_1,\epsilon_2>0\) 且 \(\epsilon_1+\epsilon_2<1/256\)，分别为长滞后及 (5) 预留份额，再用晚窗小的物理尾量支付 #313 项。在重新抽取的足够晚的同父窗，有
\[
  \int_W Y_\Delta^{\rm rem}\,dm
       \ge (1/256-\epsilon_1-\epsilon_2)P_c(W)+1/2.
\]
剩余净额须由原参照正功、早段与额外位移，或高复用梯度的晚段项支付。

实质进展是用实际路径占据把径向与轴向速度差绑定到局部物理梯度，并证明有界总读取权的一段可由同一有限耗散支付。若柱内占据集中而柱外尾量小，远处的大梯度也只按 (2) 的尾权进入。原全 \(P_c/256+C\) 及首次奇异同族 Hall 仍待证。接下来在同一超额窗检验超过任意固定读取阈值的梯度，是否仍能在原有符号终端上承担临界正功。

证据为内部解析及 [11001 组有理复算](check.py)，另核对原预算分数。连续证明待独立复核，BRK 服务端未公开此解析前沿。
