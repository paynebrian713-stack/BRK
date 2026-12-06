# BL-01｜真实旧相位占用与截断范围内的全轮风险

2026-12-06（Asia/Shanghai），接手主线基准 20865a9691dcca9c6e7f5e7da56142f61e94c9ab。承接 PR #263 的无条件占用问题。延迟条件化使相隔超过 \(K\) 窗的热谱创新正交。高斯平均响应在 \((-\pi,\pi)\) 内保持实参的符号，由此闭合旧相位二阶矩。对预先选定的同一个正强度，得到覆盖明确截断范围的任意有限轮平方风险保证。[驻留与抵消阈值](https://github.com/paynebrian713-stack/BRK/blob/8115ca82d8216f20aa4bcb70637111846cf75672/research/bl01/u1-directional-phase-occupation-and-cancellation-20261206.md)

## 1. 对象与定理

沿用原零荷 \(U(1)\) 热浴、\(\beta=2\pi,\nu=1/2,N=24\)，固定 \(\alpha>0\)。物理截断为有限 \(M\)，每窗新测量后均以同一 \(p>0\) 激活原定向 Weyl 脉冲。去交错后的实际均值为 \(\psi(W_i+h_i)\)，\(\psi=\psi_{24}\)，\(W_i\) 的边缘为标准高斯，且 \(|\psi|,|\psi'|\le\nu\)。激活位 \(Z_i\) 独立于热谱和读出随机量，载体 \(L_i=Z_iY'_i\)，故 \(|L_i|=Z_i\)。负指标为零。记

\[
 K=\max\!\left(1,\left\lceil\tfrac12\log(1/p)\right\rceil\right),\quad
 A_M(z)=\sum_{\ell=1}^M z^\ell/\ell,\quad
 a(z)=\sum_{K<\ell\le M}z^\ell/\ell,\quad
 a_{\rm rec}=A_M-a .
\]

以下把生成函数和其卷积系数记作同一符号。旧相位 \(x_i=-\alpha(a*L)_i\) 就是原四窗评分要用的 \(\Theta_i\)，近期相位 \(r_i=-\alpha(a_{\rm rec}*L)_i\)，整体 \(h_i=x_i+r_i\)。\(K\) 是分析参数。原协议使用同一浴历史、实际两位擦写和原固定四项报告表 \(\widehat F\)，名义均方标定误差至多 \(H/32\)，其中 \(H>0\) 为原无脉冲名义两位增益。[原因果仪器](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md#L5-L53) · [零荷热态](https://arxiv.org/html/1109.2064v3)

令 \(g(x)=\mathbb E\psi(x+G)\)，\(G\) 为标准高斯，\(g_{\max}=\|g\|_\infty\)。**定理。** 对每个固定 \(\alpha>0\) 和 \(B>0\) 满足 \(B g_{\max}<\pi\)，存在 \(p_0>0\) 和 \(C_{\alpha,B}<\infty\)。对所有 \(0<p\le p_0\)、所有满足

\[
 \Lambda_{M,K}:=\alpha p\sum_{K<\ell\le M}1/\ell\ \le B                           \tag{1}
\]

的有限 \(M\)，及所有有限运行长度 \(J\)，在实际无条件律 \(P\) 上有

\[
 \max_{0\le i\le J}\mathbb E_P x_i^2\le C_{\alpha,B}\frac{p}{K},\qquad
 \max_{0\le i\le J}u_i=\max_{0\le i\le J}\mathbb E_P\sin^2 x_i
 \le C_{\alpha,B}\frac{p}{K}.                                                     \tag{2}
\]

每个使用两位交接的评分窗 \(3\le i\le J\)，原固定报告相对留旧两位和只读最新一位的实际最优报告，期望平方风险均至少降低 \(H/2\)。两个基线评价同一个实际目标和同一浴律。充分的显式截断范围为 \(M\le\lfloor K e^{B/(\alpha p)}\rfloor\)，因为对 \(M>K\)，\(\sum_{K<\ell\le M}1/\ell\le\log(M/K)\)。例如 \(B=9\) 适用，因为 \(g_{\max}\le\nu e^{-1/2}+2\delta_{24}<1/3\) 且 \(3<\pi\)。这里 \(p_0\) 由一次选定的 \(\alpha,B\) 和原风险余量决定。

## 2. 延迟条件化和实际驱动

记 \(\mathcal F_j=\sigma(W_0,\ldots,W_j,Y'_0,\ldots,Y'_j,Z_0,\ldots,Z_j)\)，负指标时为平凡（所列变量缺项时忽略）。\(x_i\) 对 \(\mathcal F_{i-K-1}\) 可测。固定整段共同谱并逐窗显露新随机量，创新

\[
 \xi_i=L_i-p\psi(W_i+h_i)
\]

的条件均值为零，条件方差至多 \(p\)，因为 \(L_i^2=Z_i\)。所以 \(\xi_i\) 跨窗正交。再定义

\[
 \begin{aligned}
 A_i&=\psi(W_i+x_i)-\mathbb E[\psi(W_i+x_i)\mid\mathcal F_{i-K-1}],\\
 D_i&=\mathbb E[\psi(W_i+x_i)\mid\mathcal F_{i-K-1}]-g(x_i),\\
 E_i&=\psi(W_i+h_i)-\psi(W_i+x_i),\\
 \zeta_i&=\xi_i+p(A_i+D_i+E_i).
 \end{aligned}
\]

实际载体有精确恒等式 \(L_i=p g(x_i)+\zeta_i\)。在 \(i-j\ge K+1\) 时，\(A_j\) 对 \(\mathcal F_{i-K-1}\) 可测，\(\mathbb E[A_iA_j]=0\)，且 \(|A_i|\le 2\nu\)。因此对任意确定系数的因果核 \(w\)，

\[
 \|(w*\xi)_i\|_2\le\sqrt{p}\|w\|_2,\qquad
 \|(w*A)_i\|_2\le 2\nu\sqrt{2K+1}\,\|w\|_2.                                   \tag{3}
\]

第二式将方差求和限于 \(|i-j|\le K\)，再用 \(2|w_\ell w_m|\le |w_\ell|^2+|w_m|^2\)。这里及下文，随机量的范数在实际律上计算，核的范数在确定系数空间计算。

给定 \(\mathcal F_{i-K-1}\)，\(W_i=\bar\mu_i+\bar\sigma_i G\) 在条件分布意义上成立。过去读出及旗标由对应旧谱和独立辅助量产生，因而给定旧谱后它们对当前高斯创新无额外条件。由原高斯块的延迟预测界，\(\operatorname{Var}\bar\mu_i\le v_*\chi^{2K}\)，其中 \(v_*=1/200,\chi=e^{-2}\)，\(\bar\sigma_i^2=1-\operatorname{Var}\bar\mu_i\)。用同一个 \(G\) 比较条件热平均和 \(g\)，由 Lipschitz 界得

\[
 \|D_i\|_2
 \le\nu(\|\bar\mu_i\|_2+|1-\bar\sigma_i|\,\mathbb E|G|)\le C\chi^K.               \tag{4}
\]

近期项满足 \(|E_i|\le\nu\alpha(a_{\rm rec}*Z)_i\)。用非负核 \(|w|*a_{\rm rec}\) 支配幅度，独立旗标的均值与方差给

\[
 \|\alpha p(w*E)_i\|_2
 \le \nu\alpha^2p\mathcal H_K
           \left(p\|w\|_1+\sqrt p\|w\|_2\right),\qquad
 \mathcal H_K=\sum_{\ell=1}^K 1/\ell.                                            \tag{5}
\]

对 (5)，加权旗标的均值至多 \(p\||w|*a_{\rm rec}\|_1\)，中心化标准差至多 \(\sqrt p\||w|*a_{\rm rec}\|_2\)，卷积范数由移位和 Minkowski 给出。所有上界适用于实际符号，即使各窗读出有长程反馈。[原高斯投影和 \(v_*\)](https://github.com/paynebrian713-stack/BRK/blob/b86919db000ffdad577ce440c961411a4e0aaf3d/research/bl01/u1-directional-phase-moment-horizon-20261206.md#L35-L64)

## 3. 两个核的支付

写 \(c=g'(0)>1/4\)、\(\gamma=\alpha p c\)，\(k=a/(1+\gamma a)\)。原全核解算子 \(k_M=A_M/(1+\gamma A_M)\) 给 \(\gamma\|k_M\|_1\le1+60\gamma\)。用 \(S_M=(1+\gamma A_M)^{-1}\)，\(\|S_M\|_1\le2+60\gamma\)。原近段剥离恒等式为

\[
 k-k_M=-a_{\rm rec}S_M^2(1-\gamma a_{\rm rec} S_M)^{-1}.
\]

因而只要 \(\gamma\mathcal H_K(2+60\gamma)<1\)，有保留 \(p\) 依赖的界

\[
 \gamma\|k\|_1\le
 \Gamma_{p,K}:=1+60\gamma+
 \frac{\gamma\mathcal H_K(2+60\gamma)^2}{1-\gamma\mathcal H_K(2+60\gamma)}.         \tag{6}
\]

这里 \(\Gamma_{p,K}\to1\) 随 \(p\to0\)。原旧核的 \(\ell^2\) 界为 \(\|k\|_2\le2/\sqrt K\)，来自 \(\Re a\ge-2\) 与 Parseval。原始核也有 \(\|a\|_2\le1/\sqrt K\)。两者的 \(\alpha p\|w\|_1\) 分别由 \(B\) 与 \(\Gamma_{p,K}/c\) 控制。将 (3)–(5) 用于 \(w=a,k\)，得到对任意实际窗 \(i\)

\[
 \|\alpha(w*\zeta)_i\|_2
 \le C_{\alpha,B}\left(\sqrt{p/K}+p+p\mathcal H_K+\chi^K\right)
 \le C_{\alpha,B}'\sqrt{p/K}.                                                     \tag{7}
\]

最后一步用 \(K=O(\log(1/p))\)、\(\chi^K\le p\)、\(\mathcal H_K\le1+\log K\) 和 \(\sqrt{pK}\mathcal H_K\to0\)。这里同时需要原始核和求解核的误差支付。[全核绝对和](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L24-L70) · [旧核平方和及近段恒等式](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md#L22-L52)

## 4. 平均响应的符号与二阶矩闭合

高斯平均 \(g\) 为奇函数，\(\|g'\|_\infty\le\nu<2c\)。它在 \(0<x<\pi\) 上严格为正。为核查接近 \(\pi\) 的符号，用原导数逼近 \(\|\psi'-(\nu\sin)'\|_\infty\le\epsilon'=2^{-28}\)。令 \(b_n\) 为 \(\psi-\nu\sin\) 的第 \(n\) 个正弦 Fourier 系数。该差在 0 和 \(\pi\) 为零，分部积分得 \(|b_n|\le2\epsilon'/n\)。高斯平均令系数乘 \(e^{-n^2/2}\)，再用 \(|\sin(nx)|\le n\sin x\) 对 \(0\le x\le\pi\) 成立，得到

\[
 |g(x)-\nu e^{-1/2}\sin x|
 \le 2\epsilon'\sin x\sum_{n\ge1}e^{-n^2/2}
 \le 4\epsilon'\sin x .
\]

其中正弦的倍角界可由指数差的有限几何和得到。最后一界用 \(n^2\ge n\) 和 \(e^{1/2}>3/2\)。于是对任意固定 \(0<R<\pi\)，\(g(x)/x\) 在 \(0<|x|\le R\) 为正，连续延拓到 \(x=0\) 的值为 \(c\)。由于其上界至多 \(\nu<2c\)，存在 \(0\le\rho_R<1\) 使

\[
 |g(x)-cx|\le\rho_R c\,|x|\qquad(|x|\le R).                                      \tag{8}
\]

这是对原实际有限读出的完整平均响应的界。[原有限角度导数证据](https://github.com/paynebrian713-stack/BRK/blob/dc9c1221f4d8257fa15250466e057eb195f17d72/research/bl01/u1-directional-weyl-second-response-20261205.md#L123-L142)

下面的闭合引理可分开复用。设一条实际因果轨道满足 \(x=-\alpha a*(p g(x)+\zeta)\)，\(a\) 为确定的非负严格因果核，\(k=a/(1+\alpha p c a)\)。若 \(A_{\max}=\alpha p\|a\|_1 g_{\max}<R\)，并对原始核与求解核分别有
\(\max_i\|\alpha(a*\zeta)_i\|_2\le\varepsilon_a\) 与 \(\max_i\|\alpha(k*\zeta)_i\|_2\le\varepsilon_k\)，则在 (8) 及 \(\rho_R\alpha p c\|k\|_1<1\) 下，

\[
 \max_i\|x_i\|_2\le
 \frac{\varepsilon_k+\alpha p\|k\|_1 C_R\varepsilon_a}
      {1-\rho_R\alpha p c\|k\|_1},
 \qquad C_R=c+\frac{g_{\max}+c A_{\max}}{R-A_{\max}}.                            \tag{9}
\]

极大值可在任意有限前缀上取。证明写 \(x_i=y_i+N_i\)，其中 \(y=-\alpha p a*g(x)\) 满足 \(|y_i|\le A_{\max}\)，\(N=-\alpha a*\zeta\)。当 \(|x_i|>R\)，有 \(|N_i|>R-A_{\max}\)，且 \(|g(x_i)-cx_i|\le g_{\max}+c A_{\max}+c|N_i|\le C_R |N_i|\)。合并 (8) 得
\(\|g(x_i)-cx_i\|_2\le\rho_R c\,\|x_i\|_2+C_R\varepsilon_a\)。
再从原方程精确解出
\(x=-\alpha k*\zeta-\alpha p\,k*(g(x)-cx)\)，取绝对和吸收即得 (9)。

## 5. 原协议的无条件占用及固定表

给定定理中的 \(B\)，可一次取 \(R=(B g_{\max}+\pi)/2\)。由 (1)，(9) 的 \(C_R\) 可用 \(A_{\max}\le B g_{\max}\) 统一界住。再用 (6) 选足够小的 \(p_0\)，使所有 \(0<p\le p_0\) 满足 \(\rho_R\Gamma_{p,K}\le(1+\rho_R)/2<1\)。由 (7) 在 (9) 中取 \(\varepsilon_a,\varepsilon_k=O_{\alpha,B}(\sqrt{p/K})\)，得到 (2)。在任一有限时间段内，不利相位集合 \(\sin^2 x_i\ge\eta>0\) 的期望占用窗数至多 \((\text{窗数})\, C_{\alpha,B}p/(K\eta)\)。它来自每窗边缘估计，因此段的起点与总运行时间均任意。

原四窗参考耦合使用同一个 \(K\)，第 \(i\) 窗评分时锚点为 \(s=i-3\)。其边缘代价为 \(O_\alpha(p[1+\log(1+\log(1/p))])\)，可取不超过 \(H/128\)。由 (2) 再缩小 \(p_0\)，得到各锚点 \(u_s\le u_{\rm safe}=|\Delta(0)|/(24b)\)。这正支付原固定表对两条基线的 \(H/2\) 预算。全轮量词通过有限前缀统一取得。装置的持久记录为两位，每次原局域读出的范数作用量至多 \(\pi/12\)，每次附加脉冲用一只可弃辅助位，作用量至多 \(\arcsin\sqrt p\)，局域覆盖范围由 \(M\) 决定。[原四窗耦合和误差](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md#L30-L70) · [原固定表评分条件和资源](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md#L145-L167)

## 6. 证据与剩余范围

解析推导覆盖原热谱、原有限响应、实际旗标和原固定报告。有限有理诊断核对 60 组截断核的前 56 阶系数及 6 组激活位加权和的方差算术。周期算例取独立对称 \(S_j=\pm1/4\)（包括 \(S_{-1}\)）、\(W_j=S_j+S_{j-1}/4\)，周期为 2 的读出在主值 \(w\in[-1,1)\) 上为 \(\operatorname{sgn}(w)\min(|w|,1-|w|)/2\)。取 \(\alpha=2/3,p=1/13,c=1/2\)，对 \((K,M)=(1,3),(2,4),(3,2)\) 各枚举五窗。核对 28086 个前缀的原始与求解核公式、10 个隔距窗对的零协方差及各延迟条件均值的消失，共 196608 条完成分支。原 \(U(1)\) 热谱的边缘界由解析证明给出。BRK 本轮未返回 BL-01 契约和证明前沿，独立形式验收、完整文献比较与装置实验待完成。

本轮给出无条件全轮结果的截断范围由 \(B g_{\max}<\pi\) 决定。平均响应满足 \(g(\pi)=0\)，达到该点时 (8) 的严格线性余量消失。对同一个 \(p>0\) 覆盖所有有限截断仍需控制更长滞后的占用。下一项是检验可否用有符号的相位带占用条件，替代 (9) 中对原始核驱动幅度的绝对预算。原 §5.4、不同实际截断间的概率律收敛和一般非交换观测仍有独立证明义务。
