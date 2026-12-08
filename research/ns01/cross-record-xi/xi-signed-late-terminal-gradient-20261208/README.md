# 晚段漂移在原终端上的有符号功

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main 419229c19c6f97e72355acd67f2bed9afcef6ae8。承接 [#316 局部耗散与总读取权](../xi-occupation-local-dissipation-20261208/README.md)、[#315 合并出生端点及共同平移](../xi-moving-axial-reference-20261208/README.md) 和 [#314 原参照净额](../xi-signed-driftless-gap-comparison-20261208/README.md)。

晚段差额可精确读取实际的带符号出生测度、去除共同平移后的漂移和参照终端梯度。此读数给临界可比范围内的平方根误差界。把各配对的有符号物理测试场先相加，可以检验高读取权区域里真正进入原净功的梯度。

## 1. 同一原终端的精确晚段公式

沿用同一三维全空间、无外力、黏性一、有限能量、环量有界、严格轴对称强父解及全部正规前缀。保留 #312 完整出生层的 \(\mathcal R_0\)、#295 共用 \(E\)、\(B,\eta_t(s)\) 以及实际接收前缀。固定原组 \(\xi=(s,t,r,\rho,h,h',J)\)，令 \(d=t-s\)、\(w=s+\delta_j\)、\(v_0=s+\delta_j/2\)，其中 \(s\in\mathcal I_j\)、\(\delta_j=\gamma M_j^{-2}\le d/4\)。沿用
\[
 \Phi=(K_{y_L}-K_{y_R})\mathbf1_E,\quad q=|J|/\sqrt d,\quad
 \beta_J=\min(1,q),\quad U_J=\rho\beta_J/\sqrt d,\quad
 \chi=\chi_j(r),\quad S=\sum_I\min(1,M_j|I|).
\]
记 \(\Sigma_w\) 为 #315 实际短窗内合并端点后的有符号测度，\(m_\Sigma=|\Sigma_w|(1)\)。在 \(v\in[w,t]\) 设
\[
 \sigma_v=\Sigma_w T^b_{w,v},\qquad
 \omega_v=|\Sigma_w|T^b_{w,v},\qquad |\sigma_v|\le\omega_v .
\]
零测度组原整层功为零。其余层用 #315 的共同轴向参照 \(\upsilon(v)\)，可取自然均速或指定总位移的最小能量速度。早段 \(\upsilon=0\)。令 \(g_v=P_\upsilon(v,t)\Phi\) 为相同终端的参照读数。晚段差额是
\[
 \boxed{\quad
 D_\xi:=\int (T^b_{w,t}-P_\upsilon(w,t))\Phi\,d\Sigma_w
       =\int_w^t\int (b(v,X)-\upsilon(v)e_z)\cdot\nabla g_v(X)
                                                      \,d\sigma_v(X)\,dv .
 \quad}
 \tag{1}
\]
对光滑紧支撑离轴的终端，沿实际过程到截轴为止对 \(P_\upsilon(v,t)\Phi\) 使用 Itô，两个扩散生成元相消，余下 \(b-\upsilon e_z\)。这种终端满足 \(|\Phi|\le C_\Phi r^2\)，而零径向漂移的轴杀死核使 \(P_\upsilon(v,t)r^2\le r^2\)，因为 \(L_{-1}r^2=0\)。所以截轴端的边值为 \(O_\Phi(\varepsilon^2)\)，可取原轴极限。对实际终端，下节的能量估计允许作 \(L^2\) 近似。这给出了同一终端的 Duhamel 差。[Duhamel 公式](https://www.ceremade.dauphine.fr/~mischler/Enseignements/M2evol2023/chap5.pdf#page=6) · [原实际核](../xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md)

## 2. 原接收差的能量与平方根误差

#295 的两个弱核尾界在共用 \(E\) 上给下式。接收导数先对任意有限测度集积分再对 \(J\) 内参数积分，所得弱 \(L^{3/2}\) 常数乘 \(|J|\)。
\[
 \mu\{|\Phi|>\lambda\}\le C\min\bigl\{
    (\rho/\lambda)^3,\ (\rho |J|/\lambda)^{3/2}\bigr\}.
\]
在 \(\lambda=\rho/|J|\) 分割 \(\int 2\lambda\,\mu\{|\Phi|>\lambda\}d\lambda\)，得
\(\|\Phi\|_{2,\mu}^2\le C\rho^2|J|\)。早于终端的 \(g_v\) 服从 \(L_{-1}+\upsilon(v)\partial_z\) 的反向热方程。在物理测度 \(d\mu=r\,dr\,dz\) 下，其轴向平移项在平方测试中为零，\(L_{-1}\) 的额外径向边项由 Dirichlet 轴迹消去。因此
\[
 2\int_w^t\|\nabla g_v\|_{2,\mu}^2dv\le\|\Phi\|_{2,\mu}^2.
 \tag{2}
\]
该式也给正规时间下的 \(L^2\) 终端近似。截轴核的生存终端一致趋于物理轴杀死核，密度与弱核界保持，故可将 (1)–(2) 一起通过近似传递。

以
\[
 \mathcal T_\xi^2=\int_w^t\int|\nabla g_v|^2d\omega_v\,dv
\]
读取参照梯度在真实占据上的二次量。#316 (1) 给
\(\|d\omega_v/d\mu\|_\infty\le C\chi S(v-s)^{-3/2}\)。由于 \(v\ge w\)，(2) 给
\[
 \mathcal T_\xi^2\le C\chi S M_j^3\rho^2|J|.
 \tag{3}
\]
对 (1) 用 Cauchy–Schwarz，且 \(\int\omega_v(|b-\upsilon e_z|^2)dv=m_\Sigma\mathcal K_\Sigma(\upsilon)\)，得到实际误差界
\[
 |D_\xi|\le\sqrt{m_\Sigma\mathcal K_\Sigma(\upsilon)}\,\mathcal T_\xi.
\]
与 #315 的熵界合用时，有
\[
 \frac{|D_\xi|}{\chi U_J}\le C\min\left\{
 \frac{m_\Sigma}{\chi} F_q(\mathcal K_\Sigma(\upsilon)),\
 (M_j\sqrt d)^{3/2}\frac{\sqrt q}{\beta_J}
       \sqrt{\frac{m_\Sigma}{\chi}\,S\,\mathcal K_\Sigma(\upsilon)}
 \right\}.
 \tag{4}
\]
当 \(d\asymp M_j^{-2}\)、\(q\asymp1\)、且 \(m_\Sigma/\chi\asymp S\)，小的漂移能量给 \(S\mathcal K_\Sigma^{1/2}\) 的误差上界。这比同一范围内的 \(S\mathcal K_\Sigma^{1/6}\) 熵界有更强的小能量衰减。对很窄的接收宽度、很长的滞后或很小的抵消后质量，保留两界取小。公式 (1) 的符号始终可直接使用。

## 3. 先按符号合并物理梯度测试

下列物理矢量量用轴对称三维延拓，角测度沿用原归一化。记
\[
 \upsilon_*(v)=\frac{\omega_v(b^z)}{\omega_v(1)},\qquad
 A_\xi(v)=\int\partial_z g_v\,d\sigma_v,\qquad
 F_\xi=\frac{d\sigma_v}{d\mu}\nabla g_v
                 -A_\xi(v)\frac{d\omega_v/d\mu}{\omega_v(1)}e_z .
 \tag{5}
\]
零质量取零。则 (1) 等于
\[
 D_\xi=\int_w^t\int b(v,X)\cdot F_\xi(v,X)\,d\mu\,dv
                   -\int_w^t(\upsilon-\upsilon_*) A_\xi(v)\,dv .
 \tag{6}
\]
轴向常量扣在同一个真实占据均值上。还可在终端方向上使用同一零均值。记 \(h_v=d\sigma_v/d\omega_v\) 与 \(p_v=\omega_v(1)\)，定义
\[
 \begin{split}
 \mathcal T_{\rm cen}^2
   &=\int_w^t\int
         \bigl(|h_v\partial_r g_v|^2+
                 |h_v\partial_z g_v-A_\xi/p_v|^2\bigr)d\omega_v\,dv,\\
 \mathcal T_{\rm shift}^2&=\int_w^t A_\xi^2/p_v\,dv .
 \end{split}
\]
两者之和至多 \(\mathcal T_\xi^2\)。由 (6) 的真实占据配对，
\[
 |D_\xi|\le \sqrt{m_\Sigma\mathcal K_*}\,\mathcal T_{\rm cen}
            +\sqrt{m_\Sigma K_\Delta}\,\mathcal T_{\rm shift},
\]
其中 \(\mathcal K_*,K_\Delta=(\Delta-\Delta_*)^2/\mathcal H\) 如 #315 (5)。第一项使用轴向速度与带符号终端梯度都扣去其均值的协方差。第二项只读指定位置的代价与终端梯度的均值。

设 \(a_v=\|d\omega_v/d\mu\|_\infty\)。由插值
\[
 \|F_\xi(v)\|_{6/5,\mu}
 \le C a_v^{2/3}p_v^{1/3}\|\nabla g_v\|_{2,\mu}.
 \tag{7}
\]
首项用 \(\|d\sigma_v/d\mu\|_3\le a_v^{2/3}p_v^{1/3}\)。第二项用 \(|A_\xi|\le a_v^{1/2}p_v^{1/2}\|\partial_z g_v\|_2\) 与
\(\|(d\omega_v/d\mu)/p_v\|_{6/5}\le a_v^{1/6}p_v^{-1/6}\)。

在三维无散 \(\dot H^1\) 上作 Sobolev 对偶的 Riesz 表示。即以 \(\mathsf Z_\xi(v)\) 为无散解的梯度，使每个无散 \(b\) 满足
\(\int b\cdot F_\xi\,d\mu=\int\nabla b:\mathsf Z_\xi\,d\mu\)，且 \(\|\mathsf Z_\xi\|_2\le C\|F_\xi\|_{6/5}\)。这也可以写成 \(\mathsf Z_\xi=\nabla(-\Delta_3)^{-1}\mathbb P F_\xi\)，\(\mathbb P\) 是物理 Leray 投影。共用终端 \(E\) 留在 \(F_\xi\)，原时间门仍在整层测度内，投影发生在物理速度配对上。

令 \(d\lambda=\eta_t(s)d\nu_\ell^0d\nu_k\)，并以 \(W,d<\tau_0\) 限制原组。令
\[
 \mathsf Z_W(v,X)=\int_{W,\ d<\tau_0} a_{I,J}\mathsf Z_\xi(v,X)\,d\lambda .
\]
各 \(\mathsf Z_\xi\) 延零于 \(v\notin[w,t]\)。在固定正规前缀上，这个带符号积在 \(L^2_{v,X}\) 合法。确实 \(v-s\) 有固定正下限并有 \(\|F_\xi\|_{L^2_vL^{6/5}_X}\le C_T\chi S\|\Phi\|_2\)。原近到达 \(E\) 为两个子午邻域，半径 \(h_L=H\sqrt d/L\)，在固定正规前缀上 \(\rho+h_L\) 有一致界。其三维体积由 \(C(\rho+h_L)^3\) 控制，弱 \(L^3\) 给 \(\|\Phi\|_2\le C_T\rho\)。于是 \(a_{I,J}\|\mathsf Z_\xi\|_{L^2}\le C_T S\)，而 \(\int S d\lambda\le\nu_\ell(T)\nu_k(T)<\infty\)。

因此，整窗晚段中心化后的真实符号功正好是
\[
 \int_W\int\nabla b(v,X):\mathsf Z_W(v,X)\,d\mu\,dv.
 \tag{8}
\]
必须在 (8) 形成 \(\mathsf Z_W\) 时先对原组带符号相加。例如设 \(\mathcal A\) 是任意物理时空区域，\(\mathcal Z_\xi=a_{I,J}\mathsf Z_\xi\)。则
\[
 \|\mathbf1_\mathcal A\mathsf Z_W\|_2^2
    =\iint_{W,\ d<\tau_0}
       \langle\mathbf1_\mathcal A\mathcal Z_\xi,
              \mathbf1_\mathcal A\mathcal Z_{\xi'}\rangle_{L^2}
                   \,d\lambda(\xi)d\lambda(\xi').
\]
右侧保留交叉项的符号。

## 4. 高读取权区域的判据与原预算

(8) 对任意物理区域 \(\mathcal A\subset W\times\mathbb R^3\) 有精确的互补拆分。可把 #316 \(\max_i\mathfrak M_i(v,X)>\Lambda\) 的区域取为 \(\mathcal A\)，在该区域的这份带符号功至多
\[
 \left(\int_{\mathcal A}|\nabla b|^2\,d\mu dv\right)^{1/2}
       \|\mathbf1_{\mathcal A}\mathsf Z_W\|_{L^2}.
 \tag{9}
\]
这给高权梯度的实际测试场。#316 对非负能量上界的分割和 (8) 对带符号功的分割各有自己的证明，前者的低权支付不能直接用于后者的互补项。

把原窗的参照净额、早窗实际差和位移增量按 #315 保留。在 #312 的同一原分账上，逐组使用 (4) 后仍可与 #316 的原上界取小；也可先用 (8) 求整个晚段中心化的净额，再与这些整体备选上界取小。特别地，若某族晚窗上
\(\|\mathsf Z_W\|_{L^2}\le C P_c(W)\)，则由有限物理耗散尾，中心化晚段功为 \(o(P_c(W))\)。若原超额窗的其余带符号贡献已付，则仍活跃的中心化晚段至少需要正相关，并强迫 \(\|\mathsf Z_W\|_2\) 达到相应净额除以 \(\sqrt{\mathscr D_b(W)}\)。这比只要求非负读取权够大多出真实终端的方向与符号约束。

原 \(P_c/256+C\) 与同族 Hall 仍待证。主要进展是 (1) 和 (8) 的真实符号绑定，以及 (4) 在临界可比尺度对小漂移能量的平方根估计。接下来可检验同一批原组的测试场交叉项是否实现足够相消，或将 (9) 中真正同向的高权梯度进一步接回有限物理耗散。

证据为内部解析及 [111564 组有理复算](check.py)，另核对原预算分数。连续证明待独立复核，BRK 服务端未公开此解析前沿。
