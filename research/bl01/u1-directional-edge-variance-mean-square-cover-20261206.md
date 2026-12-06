# BL-01｜移动截断处的载体方差与均方相位摘要

2026-12-06（Asia/Shanghai）。接手及提交基准为 61b239280ba03e99d2011e59f09cee01e5412331。承接 #298 的切口相位覆盖。在同一个实际定向 \(U(1)\) 浴上，先核查移动截断处的载体块方差，再用已证的均方尺度压低边缘摘要的熵预算。另证明保留一个旧块均值后，边缘只对一个可由实际读出检验的频带权重付费。[#298 原切口覆盖](https://github.com/paynebrian713-stack/BRK/blob/4c1122fb849a696f3fad97dcb2009b1be3540d6b/research/bl01/u1-directional-phase-cover-memory-rate-20261206.md)

## 1. 结论与量词

沿用零荷热浴、\(\beta=2\pi,\nu=1/2\)、原 \(N=24\) 读出方案和谐和定向脉冲。去交错后 \(L_j=Z_jY_j\)，\(h_j=-\alpha\sum_{\ell=1}^{M}L_{j-\ell}/\ell\)，\(Y_j\) 为实际二值读出，\(Z_j\) 为读出后独立产生的未读旗标，激活率为 \(p\)。原响应 \(\psi\) 的周期是 \(2\pi\)。普通启动的负窗载体为零。平稳律由同一实际驱动的静默块构造。

固定 \(\alpha>0\)、\(0<B<B_*\)，其中 \(B_*\) 为原平均响应的相位阈值。取充分小的同一个 \(p_0>0\)。以下阈下结论对全部 \(0<p\le p_0\) 和有限 \(M\ge1\) 满足
\(\Lambda_0=\alpha p\sum_{\lceil1/p\rceil<\ell\le M}\ell^{-1}\le B\) 统一。令 \(\ell_p=1+\log(1/p)\)。给定切口 \(a\) 及一个正整数 \(n\)，置 \(N=\min(n,M)\)，\(X_u=L_{a-M+u-1}\)（\(1\le u\le N\)）。这里 \(X_u\) 按时间从旧到新排列。这一段载体在前 \(N\) 窗依次越过物理截止。证明以下真实块方差界

\[
 \boxed{\displaystyle
 \mathbb E\left|\sum_{u=1}^r X_u\right|^2
 \le C_{\alpha,B}\big[p r+p^6\ell_p^4 r^2\big],
 \qquad 1\le r\le N.}
\tag{1}
\]

平稳和普通启动均适用，且对切口位置统一。所有载体均由原浴和原独立旗标生成。特别地，当 \(r\le p^{-5}\ell_p^{-4}\) 时有 \(O_{\alpha,B}(p r)\)，即使整个物理支持 \(M\) 已超出原绝对反馈预算也成立。其余 \(r^2\) 项来自尚未取得长块控制的实际漂移。

令 \(D_{<a}\) 为切口前的原共同热谱与辅助量，定义

\[
 {\cal U}(n,M,p)=C_W+C_{\alpha,B}
 \left[(1+\log N)^3+p^2\ell_p^{4/3}\frac{N}{M^{2/3}}\right],
 \qquad C_W=\frac{2401}{819200}.
\tag{2}
\]

证明 \(I(D_{<a};Y_{a:a+n-1})\le{\cal U}(n,M,p)\)。原实际平方风险差因而满足

\[
 \Delta_m^\star\le\frac{2{\cal U}(m+1,M,p)}{m+1},
 \qquad
 \sum_{i=0}^{n-1}\Delta^0_{a+i,m}\le2{\cal U}(n,M,p)
 \quad (1\le n\le m+1).
\tag{3}
\]

第一项是平稳逐窗风险。第二项是普通启动对任意连续块的总风险。普通启动的逐窗界还需 #292 的静默项。对 \(M\) 与 \(m\) 同阶，(2) 使边缘的原 \(N^{1/3}\) 费用多得一个 \(p^2\ell_p^{4/3}\) 因子。对整个上述阈下族取上确界也有

\[
 \sup_{p,M}\Delta_m^\star\,,\quad
 \sup_{p,M}\sup_{a\ge0}\frac1{m+1}\sum_{i=0}^{m}\Delta^0_{a+i,m}
 \ \le\
 C_{\alpha,B}\frac{(1+\log\log(m+e^e))^{4/3}}
 {(m+1)^{2/3}(1+\log(m+1))^2}.
\tag{4}
\]

原全 \(0<p<1\) 的上界仍由 #298 支付。§4 的均值扣除判据也适用于全 \(0<p<1\) 的平稳实际律。[阈下原假设](https://github.com/paynebrian713-stack/BRK/blob/00ac1b225d3659777410f2c162687ca2ff4bfdcf/research/bl01/u1-directional-delayed-drift-uniform-decay-20261206.md#L5) · [同一风险消费者及静默项](https://github.com/paynebrian713-stack/BRK/blob/4c1122fb849a696f3fad97dcb2009b1be3540d6b/research/bl01/u1-directional-phase-cover-memory-rate-20261206.md#L103)

## 2. 实际载体的块方差

设 \(c=\mathbb E\psi'(G)>1/4\)，\(G\) 是标准高斯，\(A_M(z)=\sum_{\ell=1}^M z^\ell/\ell\)，\(S_M=(1+\alpha p c A_M)^{-1}\)。取 \(p_0\) 使 \(\alpha pc\le1/24\)，原因果解算核满足 \(\|S_M\|_{\ell^1}\le2+60\alpha pc\)。#294 在同一实际律给 \(L=S_M*(V+pe)\)，其中 \(V\) 是共同热谱、读出创新与非线性鞅差的和，\(e\) 为实际可预测漂移。对确定有限权 \(w\)，
\(\|\sum_j w_j V_j\|_2\le3\sqrt p\,\|w\|_{\ell^2}\)。这个估计来自条件方差、正交性和高斯 Poincaré，在普通启动也逐项成立。[原因果解算核](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L17) · [实际分解及确定权界](https://github.com/paynebrian713-stack/BRK/blob/752b2bd21e7dc536c7f5c5b653733fc82d5d79ab/research/bl01/u1-directional-cut-energy-signed-spectrum-20261206.md#L80)

沿用 #297 的 \(K=\lceil(p^2\ell_p)^{-1}\rceil\)，\(x_i=-\alpha\sum_{K<\ell\le M}L_{i-\ell}/\ell\) 和实际漂移恒等式

\[
 e_i=J_i+D_i+[R(x_i)-\widetilde R_p(x_i)]+[C_i+\widetilde R_p(x_i)].
\]

\(J_i\) 给到第 \(i-K-1\) 窗的驱动时中心化，且由截至 \(i-1\) 窗的驱动决定。因而相隔至少 \(K\) 的 \(J_i\) 正交。各窗 \(\|J_i\|_2^2\le C_{\alpha,B}p\)。对有限确定权 \(w\)，把协方差限制于 \(|i-j|<K\) 再用 Cauchy–Schwarz，得

\[
 \Big\|\sum_i w_i J_i\Big\|_2 \le C_{\alpha,B}\sqrt{Kp}\,\|w\|_{\ell^2}.
\]

送进 \(pS_M\) 后平方常数为 \(O_{\alpha,B}(p^3K)=O_{\alpha,B}(p/\ell_p)\)。因此 \(V\) 与 \(pJ\) 的实际线性响应一起给 \(O_{\alpha,B}(\sqrt p\,\|w\|_{\ell^2})\)。

原远热谱项满足 \(\|D_i\|_2\le C2^{-K}\)。裁剪例外满足 \(\|R(x_i)-\widetilde R_p(x_i)\|_2^2\le C_{\alpha,B}p^{-2}e^{-s_p}\)，\(s_p=\lceil(2+B/\alpha)/p\rceil\)。由 \(M\le(2/p)e^{B/(\alpha p)}\)，

\[
 M\big[p^2\,2^{-2K}+e^{-s_p}\big]\le C_{\alpha,B}p .
\]

所以这两项乘 \(p\) 后对支撑长度至多 \(M\) 的权重和，给 \(O_{\alpha,B}(\sqrt p\,\|w\|_{\ell^2})\)。在这里先用 \(\|S_M\|_{\ell^1}\) 控制滤波后各窗的均方，再用 \(\|w\|_{\ell^1}\le\sqrt M\|w\|_{\ell^2}\)。[原延迟正交及例外预算](https://github.com/paynebrian713-stack/BRK/blob/00ac1b225d3659777410f2c162687ca2ff4bfdcf/research/bl01/u1-directional-delayed-drift-uniform-decay-20261206.md#L105)

最后 #298 用单旗标的反号抵消给 \(\|C_i\|_2\le C_{\alpha,B}p^2\ell_p^2\)，且 \(\|\widetilde R_p(x_i)\|_2\le C_{\alpha,B}p^3\ell_p^3\)。同一推导用于普通启动时，单旗标和双旗标只枚举实际存在的非负窗。对于 \(i-K-1<0\)，给定原负窗热谱仍能使用相同的条件高斯比较，负窗载体恒为零，且旧相位为零。延迟中心化的 \(J_i\) 仍给正交。令

\[
 L^{(0)}=S_M*\{V+pJ+pD+p[R(x)-\widetilde R_p(x)]\},\qquad
 L^{(1)}=pS_M*\{C+\widetilde R_p(x)\}.
\tag{5}
\]

有 \(L=L^{(0)}+L^{(1)}\)，且
\(\|\sum_j w_jL_j^{(0)}\|_2\le C_{\alpha,B}\sqrt p\,\|w\|_{\ell^2}\) 对支撑长度至多 \(M\) 的确定权成立，\(\sup_j\|L_j^{(1)}\|_2\le C_{\alpha,B}p^3\ell_p^2\)。普通启动中先将等式右侧源项在负窗置零，再作因果卷积。两序列的切口前取值由原切口前驱动决定。对长度 \(r\) 的单位块权用三角不等式即得 (1)。[原短段反号抵消](https://github.com/paynebrian713-stack/BRK/blob/4c1122fb849a696f3fad97dcb2009b1be3540d6b/research/bl01/u1-directional-phase-cover-memory-rate-20261206.md#L120)

## 3. 只为剩余均方位移付摘要熵

在 #298 的相位拆分中，\(E_i(X)=\alpha\sum_{u=1}^{i}X_u/(M+i-u+1)\) 是物理截止造成的边缘项（\(0\le i<N\)）。在 \(1\le u\le N\) 上用 (5) 划分实际载体。由确定权方差界，

\[
 \sum_{i=0}^{N-1}\|E_i(L^{(0)})\|_2^2
 \le C_{\alpha,B}p\,N^2/M^2.
\]

对余项设 \(A=C_{\alpha,B}p^3\ell_p^2\)，使 \(\sup_u\|L_u^{(1)}\|_2\le A\)。移动边缘的相邻一窗增量含一个新权重和已发权重的差。新增权重至多 \(1/M\)，所有权重差的绝对和也至多 \(1/M\)。故 \(\|E_{i+1}(L^{(1)})-E_i(L^{(1)})\|_2\le2\alpha A/M\)，且 \(E_0=0\)。

将前 \(N\) 窗按长 \(\lceil N/v\rceil\) 切段，\(v=\max(1,\lceil A^{2/3}N/M^{2/3}\rceil)\)，缩小 \(p_0\) 使 \(A\le1\) 从而 \(v\le N\)。将各段首的实相位量化为格距 \(\delta=AN/(Mv)\) 的格点，用同一格点代表该段。期望总平方误差至多 \(C_\alpha A^2 N^3/(M^2v^2)\)。这是均方保证，实际格点编号可以无界。对相邻段首的整数编号之差 \(U\)，由上述均方增量和量化误差有 \(\mathbb E|U|\le C_\alpha\)。整数分布到参考律 \(q(u)=2^{-|u|}/3\) 的 KL 非负，故 \(H(U)\le\log3+(\log2)\mathbb E|U|\)。首编号为零，全部编号的联合熵至多 \(C_\alpha v\)。这给相位摘要熵加平方误差的上界

\[
 C_\alpha\left(v+\frac{A^2 N^3}{M^2v^2}\right)
 \le C_{\alpha,B}\left[1+p^2\ell_p^{4/3}\frac{N}{M^{2/3}}\right].
\tag{6}
\]

在 #298 的互信息链式估计中，有限标签的 \(\log|\operatorname{ran}Q|\) 本来就是 \(H(Q)\) 的上界。这里直接用有限熵的可数标签。条件于标签和未来共同热谱，KL 中仍用真实窗内递推和同一个输出词前缀。解析谐和部分照原 Taylor 圆周摘要支付 \(C_\alpha(1+\log N)^3\)。加入 (6) 与已付项的均方费用即得 (2)。平稳条件信息单调和普通启动块内的条件信息求和接回 (3)。[原切口链式估计](https://github.com/paynebrian713-stack/BRK/blob/4c1122fb849a696f3fad97dcb2009b1be3540d6b/research/bl01/u1-directional-phase-cover-memory-rate-20261206.md#L40) · [互信息与编码的背景](https://tr.soe.ucsc.edu/sites/default/files/technical-reports/UCSC-CRL-96-27.pdf)

为得 (4)，由 \(M\le(2/p)e^{B/(\alpha p)}\) 得 \(p(1+\log M)\le C_{\alpha,B}\)。因为 \(p^2(1+\log(1/p))^{4/3}\) 在 \(0<p\le1\) 单调增加，\(M\ge\sqrt{m+1}\) 时该因子至多 \(C_{\alpha,B}(1+\log\log(m+e^e))^{4/3}/(1+\log(m+1))^2\)。又 \(N/M^{2/3}\le(m+1)^{1/3}\) 对 \(n=m+1\) 恒成立。当 \(M<\sqrt{m+1}\)，该边缘项至多常数乘 \((m+1)^{1/6}\)。解析项则至多为 \(C_\alpha(1+\log(m+1))^3\)。除以 \(m+1\) 后，后二者均可吸收到 (4) 的常数内。

## 4. 扣除旧块均值后的真实边缘判据

这一节的确定恒等式与谱权适用于任意 \(0<p<1\) 的原平稳律，亦适用于任意平稳中心化实序列 \(X\) 的同一边缘权。设 \(N\ge2\)，\(S_i^X=\sum_{u=1}^{i}X_u\)、\(\bar X=S_N^X/N\) 和 \(R_i^X=S_i^X-i\bar X\)。用原边缘公式定义

\[
 \mathcal B_{N,M}(X)=\sum_{i=0}^{N-1}\mathbb E\left|\alpha\sum_{u=1}^i
                \frac{X_u-\bar X}{M+i-u+1}\right|^2 .
\tag{7}
\]

对 \(X=L\)，旧块均值在 \([-1,1]\) 内。以间距 \(N^{-1/2}\) 量化后放入切口标签，其熵至多 \(O(\log(2+N))\)，量化本身的总相位平方误差至多 \(C_\alpha\)。因而 (7) 给一个直接可用的边缘误差预算。若 \(N=1\)，边缘项本来为零。

逐项求和分部，括号内的带权量恰为

\[
 \frac{\alpha}{M+1}\left[R_i^X-\sum_{u<i}d_{i-u}R_u^X\right],
 \qquad d_k=\frac{M+1}{(M+k)(M+k+1)}.
\]

对 \(1\le k\le N-1\)，\(\sum d_k=(N-1)/(M+N)\le1/2\)。因此 (7) 双向等价于 \(\alpha^2 M^{-2}\sum_{i<N}\|R_i^X\|_2^2\)，常数绝对。令 \(\sigma_X\) 为原平方可积平稳序列的谱测度，\(\rho(0)=0\)，\(\rho(t)=\min(t^2,t^{-2})\)（\(t>0\)）。有

\[
 \boxed{\displaystyle
 \mathcal B_{N,M}(X)\asymp
     \alpha^2\,\frac{N^3}{M^2}
     \int_{-\pi}^{\pi}\rho(N|\theta|)\,d\sigma_X(\theta).}
\tag{8}
\]

证明看单位模输入 \(z^u=e^{\mathrm i u\theta}\)。它给去均值部分和
\(b_i(z)=\sum_{u=1}^i z^u-\frac{i}{N}\sum_{u=1}^Nz^u\)。在 \(N|\theta|\le1\) 时，\(|z^u-z^v|\le N|\theta|\) 给 \(|b_i|\le N^2|\theta|\)。在 \(N|\theta|\ge1\) 时，两段几何和给 \(|b_i|\le 2\pi/|\theta|\)。两者给 \(\sum_i|b_i|^2\le C N^3\rho(N|\theta|)\)。

下界分三段。若 \(N|\theta|\le1/128\)，Taylor 首项为 \(\mathrm i\theta\,i(i-N)/2\)，余差绝对值至多 \(N^3\theta^2\)。对 \(N/4\le i\le3N/4\) 有 \(|b_i|\ge c N^2|\theta|\)，此区间有至少 \(N/4\) 个取值（\(0\le i<N\)）。若 \(N|\theta|\ge16\pi\)，写 \(b_i=z(a_i-z^i)/(1-z)\)，其中 \(a_i=1+(i/N)(z^N-1)\)。因为 \(|a_i|\le1\)、\(\sum_i|a_{i+1}-a_i|\le2\)，Abel 求和给 \(|\sum_{i<N}\bar a_i z^i|\le3\pi/|\theta|\)，故 \(\sum_{i<N}|a_i-z^i|^2\ge N/2\)。余下 \(N|\theta|\in[1/128,16\pi]\) 时，令 \(u=N\theta\)。归一化的 \(\sum_i|a_i-z^i|^2\) 是 \(\int_0^1|1+x(e^{\mathrm i u}-1)-e^{\mathrm i ux}|^2dx\) 的一致 Riemann 和。该积分在此紧集有正最小值，因为非零 \(u\) 的指数曲线在整个区间无法等于直线。有限个较小 \(N\) 可由连续性取最小值。对 \(N\ge3\)，同时 \(b_1=b_2=0\) 即 \(z=z^2\) 从而 \(z=1\)。对 \(N=2\)，\(b_1=z(1-z)/2\) 也只能在零角消失。于是所有 \(N\ge2\) 的下界一致。代入平稳谱表示得到 (8)。[平稳部分和方差的谱背景](https://arxiv.org/abs/1205.4172)

用原未读旗标写 \(L=pY+\eta\)，\(\eta_i=(Z_i-p)Y_i\)。\(\eta\) 两两正交且方差为 \(p(1-p)\)，由 (8) 的上界和 \(\int_0^\infty\rho(t)\,dt<\infty\) 得

\[
 \left|\sqrt{\mathcal B_{N,M}(L)}-p\sqrt{\mathcal B_{N,M}(Y)}\right|
 \le C\alpha\,\frac{N}{M}\sqrt{p(1-p)}.
\tag{9}
\]

因此对固定 \(\alpha\)，在任意原参数族中，(7) 一致有界与实际可见输出的 \(p^2\mathcal B_{N,M}(Y)\) 一致有界等价。它支付的是把一个旧块均值的标签费用另计之后的变动。对 \(M\asymp N\)，最重的频率尺度是 \(1/N\)，零频权重为零。

一个平稳对照说明这一区分。令公平符号链每窗以 \(M^{-2}\) 的概率反号，取 \(N=M\ge4\)。其原 \(\operatorname{Var}(S_M^X)/M\ge M/2\)，因为块内相关均至少 \(1/2\)。但若块中未反号，(7) 为零。反号的概率至多 \(1/M\)，且在该事件上每窗差值绝对值至多 \(2\alpha\)，故 (7) 至多 \(4\alpha^2\)。这是判据的对照过程。原实际 \(U(1)\) 是否还有 \(1/N\) 尺度的额外漂移，需由 (9) 中的实际输出检验。若在这一尺度支付了 (7)，§3 的均方边缘费用可换成 \(O_\alpha(\log(2+N))+O(1)\)，解析谐和部分仍保留原对数立方预算。

## 5. 证据、资源和接续

有理复核使用 \(M\le5\) 的三值短块及最长至 \(M=64\) 的对照块，核查 4818 个去均值求和分部恒等式、1314 个范数双向比较、189 个常值块及 63 个有理单位圆频点。另以含稀有较大位移的有限分布核查 1776 个均方重建误差项、18 个总误差界及 10 个整数编号增量的绝对一阶矩。真实 \(U(1)\) 的块方差和风险界由解析证明给出。

BRK 服务本轮无法刷新 BL-01 契约与前沿，独立形式验收和装置实测待完成。实际输出、旗标、共同热谱和原 \(M\) 上的物理作用按原协议定义。两位持久记录先报告再擦写，原局域读出和激活作用量分别至多 \(\pi/12\) 与 \(\arcsin\sqrt p\)。可数相位标签、旧块均值和去均值曲线用于证明中的互信息比较。

下一项可直接估计实际 \(Y\) 在 \(1/N\) 附近的加权块波动，或从实际预测条件均值推出 (9) 的一致界。式 (8) 已将近常值旧相位的贡献压到随频率平方减小。全物理截断的统一 \(1/m\)、超阈值的进一步速率、普通启动无静默项的逐窗界与原稿 §5.4 各保留其证明义务。
