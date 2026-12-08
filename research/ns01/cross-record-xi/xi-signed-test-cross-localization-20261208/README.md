# 同窗有符号测试场的空间与尺度交叉项

2026-12-08（Asia/Shanghai），NS-01 / Ξ。推导基准 main de6e7af1b7fd74c27da408c08534b05f064b9fb2。承接 [#317 原终端的带符号测试场](../xi-signed-late-terminal-gradient-20261208/README.md)、[#316 真实路径占据与梯度读取](../xi-occupation-local-dissipation-20261208/README.md) 及 [#315 移动参照](../xi-moving-axial-reference-20261208/README.md)。

在真实路径占据上截取一块轴心区域时，先重新扣除该区域的轴向均值。所得源力总积分为零。它的 Stokes 测试场可对所有轴向位置和二进尺度作平方和估计。全空间的远交叉项还有可核对的首项符号，限制到任意物理读区时则保留绝对衰减。

## 1. 真实路径切分保留源力零均值

沿用同一三维全空间、无外力、黏性一、有限能量、环量有界的严格轴对称强父解，所有正规前缀、#312 完整层 \(\mathcal R_0\)、#315 共同位移与 #317 有符号终端。原组 \(\xi=(s,t,r,\rho,h,h',J)\)，\(w=s+\delta_j\)，晚段 \(v\in[w,t]\)。令 \(\sigma_v,\omega_v,g_v=P_\upsilon(v,t)\Phi\) 如 #317，其中 \(|\sigma_v|\le\omega_v\)，\(\Phi\) 是同一原接收终端。记 \(h_v=d\sigma_v/d\mu,\ f_v=d\omega_v/d\mu,\ a_v=\|f_v\|_\infty,\ p_v=\omega_v(1)\)，并令 \(A_\xi=\int h_v\partial_z g_v\,d\mu\)。原测试源
\[
 F_\xi=h_v\nabla g_v-A_\xi(f_v/p_v)e_z
\]
的轴向总积分为零，径向分量作三维轴对称延拓后在角度上积分为零。零质量取零。

选择任一轴心圆柱 \(Q=Q_\xi(v)\)，可沿实际接收中心或 #315 移动后的参考中心取。令 \(p_Q=\omega_v(Q)\)、\(p_o=\omega_v(Q^c)\)、\(A_Q=\int_Q h_v\partial_z g_v\,d\mu\)。作精确分解
\[
 F_{\xi,Q}=\mathbf1_Q
             (h_v\nabla g_v-A_Q f_v e_z/p_Q),\qquad
 F_{\xi,o}=F_\xi-F_{\xi,Q}.
 \tag{1}
\]
\(p_Q=0\) 时核心取零。两个力的三维总积分均为零。二者的分解只施加于 #317 的真实带符号 Duhamel 项。

记 \(A_o=A_\xi-A_Q\)。在 \(p_Q>0\) 时，
\[
 F_{\xi,o}=\mathbf1_{Q^c} h_v\nabla g_v
       -A_o(f_v/p_v)e_z+
        A_Q\bigl(\mathbf1_Q f_v/p_Q-f_v/p_v\bigr)e_z.
\]
由 \(|h_v|\le f_v\le a_v\) 及 Hölder 得
\[
 \|F_{\xi,Q}\|_2\le C a_v\|\nabla g_v\|_{2,Q},
 \qquad
 \|F_{\xi,o}\|_{6/5}\le C a_v^{2/3}p_o^{1/3}\|\nabla g_v\|_2 .
 \tag{2}
\]
尾项第二部分用 \(|A_o|\le a_v^{1/2}p_o^{1/2}\|\partial_zg_v\|_{2,Q^c}\) 与 \(\|f_v/p_v\|_{6/5}\le a_v^{1/6}p_v^{-1/6}\)。第三部分在 \(Q\) 上的系数用 \(p_o p_Q^{1/3}/p_v\le p_o^{1/3}\)，在 \(Q^c\) 上用 \(p_Q^{1/2}p_o^{5/6}/p_v\le p_o^{1/3}\)。这些是乘上 \(|A_Q|\) 的 Cauchy–Schwarz 界之后的质量因子。当 \(p_Q=0\)，由 #317 (7) 直接得 (2)。这里的 \(L^p\) 范数与物理三维范数只差固定角常数。

## 2. 轴向位置与尺度的几何交叉估计

在本节使用普通三维 \(dX\) 内积和矩。回到原角归一化时，内积统一乘 \(1/(2\pi)\)。

令 \(f_i\in L^2(\mathbb R^3;\mathbb R^3)\) 为零总积分的轴对称子午力，支撑于 \(B(c_i e_z,C_0\ell_i)\)，其 Stokes 梯度为 \(Z_i=\nabla\mathcal O*f_i\)，\(\mathcal O=(-\Delta_3)^{-1}\mathbb P\) 的卷积核。记 \(u_i=\ell_i\|f_i\|_2\)、\(D=|c_i-c_j|\)、\(\ell_-=\min(\ell_i,\ell_j)\)、\(\ell_+=\max(\ell_i,\ell_j)\)。用 [三维 Oseen 核](https://math.mit.edu/~dunkel/Teach/18.S995_2017F/main.pdf#page=84)
\[
 \mathcal O_{ab}(X)=\frac{1}{8\pi}
       \left(\frac{\delta_{ab}}{|X|}+\frac{X_aX_b}{|X|^3}\right).
\]
其 \(k\) 阶导数由 \(C_k|X|^{-1-k}\) 支配。

对任意共同物理截取 \(0\le M(X)\le1\)，有
\[
 \big|\langle M Z_i,M Z_j\rangle_2\big|\le C u_i u_j
 \begin{cases}
    \ell_-/\ell_+,&D\le C_1\ell_+,\\[1mm]
    (\ell_i\ell_j)^{3/2}D^{-3}
       \bigl[1+\log(D/\ell_i)+\log(D/\ell_j)\bigr],&D>C_1\ell_+ .
 \end{cases}
 \tag{3}
\]
取 \(C_1\) 足够大于 \(C_0\)。证明先由 Sobolev 对偶及 \(L^2\) Fourier 乘子得 \(\|Z_i\|_2\le C u_i\)、\(\|Z_i\|_6\le C\|f_i\|_2\)。在核心球外用零均值减去 \(\nabla\mathcal O(X-c_i e_z)\)，得到
\[
 |Z_i(X)|\le C\ell_i^{3/2}u_i\,|X-c_i e_z|^{-3}
             \quad (|X-c_i e_z|\ge 2C_0\ell_i).
\]
核心内用 \(L^2\)，外部用此衰减，得 \(\|Z_i\|_{6/5}\le C\ell_i u_i\)。近距离按小尺度的 \(L^{6/5}\) 与大尺度的 \(L^6\) 得 (3)。远距离时分别在 \(|X-c_i e_z|<D/3\)、\(|X-c_j e_z|<D/3\) 及剩余集合积分。在第一域，\(\int |Z_i|\le C\ell_i^{3/2}u_i[1+\log(D/\ell_i)]\)，\(Z_j\) 距自身中心至少 \(2D/3\)。另一域对称。剩余域的 \( |X-c_i e_z|^{-3}|X-c_j e_z|^{-3}\) 积分为 \(O(D^{-3})\)。在这些绝对估计前乘 \(M^2\le1\) 即得任意截取版。

全空间内积还能用两侧零均值各减一次 Oseen 核，远距离无需对数。并且，由轴对称和子午方向，第一矩阵
\(D_i=\int f_i(X)\otimes(X-c_i e_z)\,dX\) 为
\(\operatorname{diag}(\alpha_i,\alpha_i,\alpha_i+\kappa_i)\)，其中
\[
 \kappa_i=\int\bigl((z-c_i)f_i^z-\tfrac12 r f_i^r\bigr)\,dX .
\]
各向同性矩的项因 \(\nabla\cdot\mathcal O=0\) 消失。对两个中心间的核做二次差分，得
\[
 \langle Z_i,Z_j\rangle_2
     =-\frac{\kappa_i\kappa_j}{2\pi D^3}
       +O\left(
          \frac{(\ell_i+\ell_j)(\ell_i\ell_j)^{3/2}}{D^4}\,u_i u_j
          \right)
                 \qquad (D>C_1\ell_+) .
 \tag{4}
\]
具体地，二次差分的首项是 \(-\partial_{kl}\mathcal O_{ab}(De_z)(D_i)_{ak}(D_j)_{bl}\)。其各向同性项消去，\(\partial_{zz}\mathcal O_{zz}(De_z)=1/(2\pi D^3)\)。三阶导数给余项。若首项绝对值压过余项，同号 \(\kappa\) 给严格负交叉项。式 (4) 的主项符号用于全空间，空间截取版使用 (3)。

## 3. 原整窗内先合并再作平方和

在每个 \(v\)，将 \(Q_\xi(v)\) 按能容纳其半径与轴向半长的二进尺度 \(\ell=2^k\)（可乘固定长度单位）分档，再按其轴向中心所在的长度 \(\ell\) 栅格编号。对同一档位与栅格 \(i=(k,m)\) 的原组先求实际带符号力
\[
 f_i(v)=\int_{\xi\ \mathrm{在}\ i}
                a_{I,J}F_{\xi,Q_\xi}(v)\,d\lambda,\qquad
 d\lambda=\eta_t(s)d\nu_\ell^0d\nu_k .
\]
积分只用原窗、原 \(d<\tau_0\) 与 \(w\le v\le t\)。因此 \(f_i\) 是轴心球内的零均值子午力。固定正规前缀可选择半径和半长一致有界的柱族，使用 (2) 和 #317 的 \(L^2\) 终端能量可得
\(a_{I,J}\|F_{\xi,Q}\|_{L^2_{v,X}}\le C_T S\)，\(\int S\,d\lambda<\infty\)。每个实际原组在每个 \(v\) 只进入一个栅格，对 \(L^2_{v,X}\) 的栅格平方和用 Minkowski，即可由这份可积界得到有限右侧。以下平方和与交叉乘积可先对有限栅格作，再取 \(L^2\) 极限。

对一般尺度对，使用 (3) 的非负系数矩阵。给尺度 \(\ell_i\) 的行权 \(\ell_i^{1/2}\)。对比尺度比 \(2^{|k-k'|}\) 的另一层，在距离 \(D\le C_1\ell_+\) 内，细层的中心数至多 \(C\ell_+/\ell_-\)，粗层至多常数。乘 Schur 行权后，(3) 近项的每层行和由 \(C2^{-|k-k'|/2}\) 支配。远处按 \(D/\ell_+\) 求和，行权及细层中心数合用后得
\(C2^{-|k-k'|}(1+|k-k'|)\) 的可和层系数。同尺度的远层同样用轴向栅格的一维计数。因此
\[
 \left\|M\sum_i Z_i\right\|_{L^2_{v,X}}^2
     \le C\mathcal B_W^2,\qquad
 \mathcal B_W^2=\int_W\sum_i \ell_i^2\|f_i(v)\|_2^2\,dv .
 \tag{5}
\]
其中 \(Z_i=\nabla\mathcal O*f_i\)，\(M(v,X)\) 可任取同一个物理截取。

还可保留近项的实际符号。固定整数 \(K\ge0\) 及 \(A>C_1\)，令近对满足 \(|k-k'|\le K\) 且 \(D\le A\ell_+\)。在 (5) 的展开中，先累加这些近对的真实内积。其余项的和绝对值至多
\[
     C\bigl(2^{-K/2}+A^{-2}(1+\log A)\bigr)\mathcal B_W^2 .
 \tag{6}
\]
尺度尾取前述几何和，空间尾用 \(\sum_{m\ge A}m^{-3}(1+\log m)
\le C A^{-2}(1+\log A)\)。式 (3) 与 (6) 同时适用于 #316 高读取权区域的共同物理截取。若用全空间内积，(4) 还可读取远项是相抵还是同向。

## 4. 原净功的适用范围

#317 整窗测试场的尾部由 (2) 及 Sobolev 对偶控制，记
\[
 \mathcal T_W=C\int_W a_{I,J}
     \left(\int_w^t a_v^{4/3}p_o(v)^{2/3}
                  \|\nabla g_v\|_2^2dv\right)^{1/2}\,d\lambda .
\]
这给 \(\|\mathsf Z_W-\sum_i Z_i\|_{L^2}\le\mathcal T_W\)。因此对原时空区 \(\mathcal A\) 的中心化晚段净功，可用
\[
 \left|\int_{\mathcal A}\nabla b:\mathsf Z_W\right|
       \le \sqrt{\mathscr D_b(\mathcal A)}
                    (C\mathcal B_W+\mathcal T_W)
 \tag{7}
\]
来检验，或按 (6) 先累加真实近对符号再取平方根。#313 及 #316 既有非负支付可按各自原预算保留，上式是对同一真实带符号晚段功的另一项估计。它可与原整体上界取小。

例如固定半径尺度下有 \(N\) 个轴向分离的等范数核心，(5) 给 \(O(\sqrt N)\) 而逐核三角估计给 \(O(N)\)；同一栅格内则使用已经合并的真实力。这个量级差检验的是交叉估计。实际父解中，若晚窗满足 \(\mathcal B_W+\mathcal T_W\le C P_c(W)\)，由 \(\mathscr D_b\) 尾量趋零，中心化晚段净功即为 \(o(P_c(W))\)。是否满足这一读数条件仍须沿原超额窗证明。

实质推进是给 #317 的交叉项一个可在真实路径占据上操作的空间及尺度界，并区分可丢入绝对小尾的远交叉和须保留符号的近交叉。原 \(P_c/256+C\) 及首次奇异同族 Hall 继续开放。下一项检验同父晚窗能否统一控制 (5) 的栅格平方和及 (2) 的占据尾。

证据为内部解析及 [7111 组有理复算](check.py)，另核对原预算分数。连续证明待独立复核，BRK 服务端未公开此解析前沿。
