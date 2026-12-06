# BL-01｜真实定向浴中的非零相位维持与固定表风险

2026-12-06（Asia/Shanghai）。接手主线为 0f4c68ff768dea0455a3654afbbf2205f0ca38c5，提交基准为 0a1472f3243d21681fca61da6b78576a9a5396b3。原问题是固定正强度下，大截断的非线性漂移能否靠负反馈持续抵消。PR #265 找到了平均方程的非零平衡阈值，并用外加输入检验了逐窗二阶矩法。PR #263 给出了真实远脉冲支持的条件驻留。本轮检验平均方程的上支能否在真实反馈中越过一个完整的记忆更替，随后评价同一浴历史上的原固定表。[平均方程阈值](https://github.com/paynebrian713-stack/BRK/pull/265) · [真实远历史驻留](https://github.com/paynebrian713-stack/BRK/pull/263) · [原因果热谱](https://github.com/paynebrian713-stack/BRK/pull/276)

## 1. 精确命题

使用原零荷 \(U(1)\) 热浴、\(\beta=2\pi,\nu=1/2,N=24\)，固定 \(\alpha>0\)。去交错记可见读出为 \(Y_i\in\{\pm1\}\)，独立未读激活旗标为 \(Z_i\sim{\rm Bernoulli}(p)\)，载体 \(L_i=Z_iY_i\)。分离热谱是原中心单位方差高斯序列 \(W_i\)。给定共同谱和过去，当前均值为 \(\psi(W_i+h_i)\)，\(\psi=\psi_{24}\)，\(h_i=-\alpha\sum_{1\le\ell\le M}L_{i-\ell}/\ell\)。选长滞后 \(K\)，写

\[
 a_\ell=\frac{\mathbf1_{\{K<\ell\le M\}}}{\ell},\qquad
 x_i=-\alpha(a*L)_i,\qquad
 \Lambda=\alpha p\sum_\ell a_\ell,\qquad
 g(x)=\mathbb E\psi(G+x)
\]

其中 \(G\) 是标准高斯。定义 \(B_*=(\max_{\pi<s<2\pi}[-g(s)/s])^{-1}\)，原解析夹逼为 \(15<B_*<16\)。[原实际顺序概率律](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L5) · [零荷热态的 Weyl 公式](https://arxiv.org/html/1109.2064v3#S4.SS2)

**真实维持定理。** 对每个固定 \(\alpha>0,B>B_*\)，存在 \(p_0,\kappa,c_0,d>0\)。取任意固定 \(0<p\le p_0\)，取 \(K=\lfloor e^{\kappa/(\alpha p)}\rfloor\)，并取最小的有限 \(M>K\) 使 \(\Lambda\ge B\)。设 \(s=s_+(\Lambda)\in(\pi,2\pi)\) 为 \(s+\Lambda g(s)=0\) 的较大根。原协议从热态启动时存在两个符号相反的真实事件 \(E_\pm\)，发生在最初 \(M\) 窗，且 \(\mathbb P(E_+)=\mathbb P(E_-)\ge(p/4)^M\)。以第 \(M\) 窗为锚点，有

\[
 \mathbb P\!\left(\max_{0\le i\le T}|x_{M+i}\mp s|>d\ \middle|\ E_\pm\right)
 \le e^{-c_0K},\qquad
 T=\lfloor e^{c_0 K}\rfloor .
\tag{1}
\]

可取 \(T\ge2M+4\)。相对锚点的 \(i\ge M\) 时刻，初始指定的每个载体都已退出当前相移。此时相位的维持来自按原协议继续生成的载体。对 \(0\le i\le T\)，还可取条件读出均值满足

\[
 \mathbb E[Y_{M+i}\mid E_+]\le-\frac{\pi}{2(B+1)},\qquad
 \mathbb E[Y_{M+i}\mid E_-]\ge\frac{\pi}{2(B+1)}.
\tag{2}
\]

因而在 \(E=E_+\cup E_-\) 条件律上，对 \(M\le i\le T\) 内的任意连续块 \(I\) 有 \(\operatorname{Var}(\sum_{i\in I}Y_{M+i}\mid E)\ge\pi^2|I|^2/[4(B+1)^2]\)。在实际无条件律上可再乘 \(\mathbb P(E)\) 得二阶矩下界。

对于 \(B=18\)，在 \(M+2\le i\le T\) 的各个评分窗，原无脉冲标定固定表的平方风险比最新一位可达到的最优风险更高。在 \(E_\pm\) 各自的条件律上风险差至少为 \(1/50\)，在 \(E\) 的等权条件混合律上至少为 \(3/2000\)。在后一项比较中，预测者使用的一位和两位都是原装置的可见输入，前史符号仍未读。[固定报告及其标定条件](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md#L148)

## 2. 两个平衡的反馈符号

令 \(g_\infty(s)=\nu e^{-1/2}\sin s\)，\(\epsilon=\|\psi-\nu\sin\|_\infty\le2^{-49}/3\)。该界由 \(\psi(x)=\sin P_{24}(\nu\sin x)\)、正弦的 Lipschitz 界及 \(\arcsin\) 级数从 51 次项开始的几何尾给出。高斯卷积的三阶导数给 \(\|g'''-g_\infty'''\|_\infty\le\sqrt6\,\epsilon\)，因为第三个概率 Hermite 多项式的平方均值为 6。\(g''-g_\infty''\) 因奇性和周期性在 \(\pi,2\pi\) 为零。对 \(\pi<s<2\pi\)，到这两个端点的最短距离至多 \((\pi/2)(-\sin s)\)，因此 \(g''(s)\ge(\nu e^{-1/2}-(\pi/2)\sqrt6\,\epsilon)(-\sin s)>0\)。[原有限响应及导数界](https://github.com/paynebrian713-stack/BRK/blob/40f939a9d7f385830676fdce7253946e524235cd/research/bl01/u1-directional-block-variance-20261206.md#L14)

当 \(\Lambda>B_*\)，\(s+\Lambda g(s)\) 在两端为正，内部有负值，且严格凸，故恰有两个根 \(s_-<s_+\)。在上根 \(1+\Lambda g'(s_+)>0\)，在下根 \(1+\Lambda g'(s_-)<0\)。下根的平均方程线性化为正卷积增益，质量为 \(\Lambda|g'(s_-)|>1\)。其特征方程 \(1-\alpha p|g'(s_-)|\sum_\ell a_\ell z^\ell=0\) 在 \(0<z<1\) 有根，给出线性增长模。下面对上根的真实稳定估计保留系数 \(c_s=g'(s_+)\) 的符号。

令

\[
 k=\frac{a}{1+\alpha p c_s a},\qquad S=\frac1{1+\alpha p c_s a}=1-\alpha p c_s k .
 \tag{3}
\]

卷积核用同一记号。小 \(p\) 使 \(\Lambda\in[B,B+1]\)。按根的连续性，这个紧区间上的 \(1+\Lambda g'(s_+)\) 有正下界。当 \(c_s\le0\) 时，\(S\) 的非负 Neumann 级数给 \(\|S\|_1=(1+\Lambda c_s)^{-1}\)。当 \(c_s>0\) 时，取 \(p,\kappa\) 足够小，使 \(\gamma_s=\alpha p c_s\le1/120\)、\(\gamma_s\mathcal H_K\le1/60\)。原保留符号的旧核估计给 \(\gamma_s\|k\|_1\le2\)，故 \(\|S\|_1\le3\)。两种情形因此有统一于小 \(p\) 的常数 \(C_B\) 使

\[
 \|S\|_1\le C_B,\qquad
 \alpha p\|k\|_1\le L_B:=(B+1)C_B,\qquad
 \|k\|_2\le C_B/\sqrt K,\qquad \|k\|_\infty\le C_B/(K+1).
\tag{4}
\]

后三式用 \(k=a*S\)。即使正斜率分支的 \(\Lambda c_s\) 超过 1，此处的稳定界仍由有符号分母给出。[旧核的有符号界](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md#L20)

## 3. 真实前史与热谱条件化

令 \(\beta_s=p g(s)<0\)。在最早的 \(M-K\) 窗指定载体为平衡字

\[
 \ell_j=-\big(\lfloor(j+1)|\beta_s|\rfloor-\lfloor j|\beta_s|\rfloor\big),
 \qquad j=0,\ldots,M-K-1.
\]

接下来 \(K\) 窗指定 \(Z_j=0\)，形成事件 \(E_+\)。事件 \(E_-\) 采用反号载体字，最后 \(K\) 窗同样静默。给定完整共同谱和实际过去，指定的非零载体概率至少 \(p/4\)，指定零载体的概率为 \(1-p\)，所以 \(\mathbb P(E_\pm)\ge(p/4)^M\) 对小 \(p\) 成立。全谱及读出反号使两事件等概率。因 \(M/K\ge e^{B/(\alpha p)}\) 且 \(|\beta_s|\ge p\pi/(B+1)\)，小 \(p\) 时字内有非零载体，两事件互斥。

以物理窗 \(M\) 为锚点，暂将其索引改为 0。前史载体在 \(-M,\ldots,-1\) 已指定。令 \(u_i=x_i-s\)。把前史和常值 \(\beta_s\) 的差对后续窗的贡献记为

\[
 d_i=-\alpha\sum_{\ell>i}a_\ell(L_{i-\ell}-\beta_s).
\]

平衡字在每段内的累计偏差绝对值小于 1。Abel 求和给旧字的贡献至多 \(\alpha/(K+1)\)，静默段的贡献至多 \(\alpha p\nu K/(K+1)\)。故 \(\|d\|_\infty\le\alpha/(K+1)+\alpha p\nu\)，且 \(i\ge M\) 后 \(d_i=0\)。

条件于 \(E_+\) 的实际未来热谱可以与未条件化的同位热谱块比较。令 \(A\) 为最初 \(M-K\) 窗的谱，\(V\) 为从物理窗 \(M\) 到任意有限末窗的热谱。给定 \(A\)，写 \(V=\mu(A)+V_\perp\)，高斯残差 \(V_\perp\) 与 \(A,E_+\) 独立，因静默旗标独立于这些谱，指定载体字只使用 \(A\) 和早窗辅助量。跨间隔 \(K\) 的协方差绝对值具有几何尾 \(\chi=e^{-2}\)。因此

\[
 {\rm tr}\operatorname{Cov}(\mu)\le C\chi^{2K},\qquad
 \operatorname{Cov}(V_\perp)\succeq(5/6)I .
\]

第一式将跨块协方差的平方和按两个离边界的距离作几何求和，再乘旧块逆协方差范数上界 \(6/5\)。第二式由整体协方差的下谱界及 Schur 补得到。每个正方差的中心高斯坐标 \(X\) 满足 \(\mathbb E e^{X^2/(4\operatorname{Var}X)}=\sqrt2\)，零方差坐标为零。条件 Jensen 后逐坐标求和，给 \(\mathbb E[\|\mu\|^2\mid E_+]\le4\,{\rm tr}\operatorname{Cov}(\mu)\log(\sqrt2/\mathbb P(E_+))\)。

同协方差高斯的 TV 距离至多两均值在逆平方根协方差范数下距离的一半，由沿平移线积分密度导数得到。给条件与无条件的高斯均值分别取样并用混合的 TV 上界，故无论未来块多长，

\[
 \|\mathcal L(V\mid E_+)-\mathcal L(V)\|_{\rm TV}
 \le C\chi^K\sqrt{1+M\log(4/p)}.
\tag{5}
\]

比较过程沿用事件上规定的载体前史，从锚点起以未条件化的共同谱和原未来辅助量执行原仪器。对两谱律施加同一顺序核，(5) 同时控制未来实际读出与相移事件的差。该比较只用于证明，条件事件内的真实浴一直沿原物理历史运行。由 \(\Lambda\le B+1\) 与调和和的积分下界，\(M+1\le(K+1)e^{(B+1)/(\alpha p)}\)，所以小 \(p\) 时 (5) 至多 \(e^{-K}\)。[原高斯谱的几何相关与下谱界](https://github.com/paynebrian713-stack/BRK/blob/b86919db000ffdad577ce440c961411a4e0aaf3d/research/bl01/u1-directional-phase-moment-horizon-20261206.md#L34)

## 4. 维持上根直到指定载体全部退出

以下先在上述比较过程内估计。锚点之后将热谱写为 \(W_i=\sum_{\ell\ge0}t_\ell G_{i-\ell}\)，\(G_j\) 独立标准高斯。PR #276 的谱因子也在系数权重 \(2^{|j|}\) 的卷积代数中可取。因为协方差非对角的加权和小于 \(1/2\)，\(\|\log f\|_{2^{|\cdot|}}\le\log2\)。取其因果半部再取指数，得到 \(\sum_{\ell\ge0}2^\ell|t_\ell|\le\sqrt2\)。[原谱因子构造](https://github.com/paynebrian713-stack/BRK/blob/18ca2a3065a1cd3a8d319ecb9fff02a845caedda/research/bl01/u1-directional-drift-thermal-innovations-20261206.md#L40)

令 \(\mathcal G_j\) 含到 \(j\) 为止的热创新及锚点后已经发生的辅助量。\(x_i\) 对 \(\mathcal G_{i-K-1}\) 可测。记 \(r_i=h_i-x_i\)，写 \(L_i=p g(x_i)+\zeta_i\)，其中

\[
 \begin{aligned}
 \xi_i&=L_i-p\psi(W_i+h_i),\\
 A_i&=\psi(W_i+x_i)-\mathbb E[\psi(W_i+x_i)\mid\mathcal G_{i-K-1}],\\
 D_i&=\mathbb E[\psi(W_i+x_i)\mid\mathcal G_{i-K-1}]-g(x_i),\\
 E_i&=\psi(W_i+x_i+r_i)-\psi(W_i+x_i),\qquad
 \zeta_i=\xi_i+p(A_i+D_i+E_i).
 \end{aligned}
\]

对每个有限 \(i\)，\(\alpha(k*\zeta)_i\) 的以下四项各可在高概率下支付 \(d/8\)。

1. 给定完整热谱后，\(\xi_j\) 是有界鞅差。对确定权重 \(\alpha k\) 用条件 Hoeffding 指数界，因 \(\|k\|_2\le C_B/\sqrt K\)，该项例外率至多 \(2e^{-cK}\)。
2. \(A_i\) 可以展开为第 \(i-K,\ldots,i\) 个热创新的 Doob 差。对其中窗 \(j\)，\(x_i\) 已知，相应的条件期望关于新 \(G_j\) 的 Lipschitz 常数至多 \(\nu|t_{i-j}|\)。对确定权重 \(w_i\) 求和，再按 \(j\) 分组，差的 Lipschitz 常数的平方和至多 \(\nu^2\|t\|_1^2\|w\|_2^2\)。标量高斯的 Lipschitz 函数中心化后，条件矩母函数至多 \(e^{L^2u^2}\)。这是先用独立副本和 Jensen，再用差的对称性及 \(\cosh(uL(G-G'))\) 上界。逐个创新迭代并取 \(w=\alpha p k\)，得到 \(2e^{-cK}\) 的例外率。这里用的是因果热创新的可求和系数。
3. \(\bar\mu_i=\sum_{\ell>K}t_\ell G_{i-\ell}\) 是延迟热均值，方差至多 \(2^{-2K}\)。有 \(|D_i|\le C(|\bar\mu_i|+2^{-2K})\)。在到达 \(i\) 的所有 \(|\bar\mu_j|\le2^{-K/2}\) 的事件上，\(\alpha p(k*D)_i\) 由 (4) 及 \(\alpha p\|k\|_1\le L_B\) 支付。到 \(J\) 的这些事件同时成立的例外率至多 \(2(J+1)e^{-c2^K}\)。
4. \(|E_i|\le\nu\alpha(a_{\rm rec}*Z)_i\)，其中 \(a_{\rm rec}\) 支撑在 \(1,\ldots,K\)。锚点前的这 \(K\) 窗已静默。用独立的未来旗标支配后，有 \(|\alpha p(k*E)_i|\le\nu\alpha^2p(|k|*a_{\rm rec}*Z)_i\)。这个和的均值至多 \(\nu L_B\alpha p\mathcal H_K\)，平方权重和至多 \(C_{\alpha,B}/K\)。取 \(\kappa\) 小且 \(p\) 小，使均值至多 \(d/32\)。独立变量的 Hoeffding 界给 \(e^{-cK}\) 的例外率。

这里的所有 \(c>0\) 可取仅依赖 \(\alpha,B,d,\kappa\) 的常数。原方程在锚点后精确写成

\[
 u=S*d-\alpha k*\zeta-\alpha p\,k*R(u),\qquad
 R(u)=g(s+u)-g(s)-c_s u .
\tag{6}
\]

取固定 \(d>0\) 足够小，使 \(d<\frac12\min_{\Lambda\in[B,B+1]}(s_+(\Lambda)-\pi)\)、\(L_B\sup|g''|\,d^2/2\le d/16\)，并满足下文的偏离与风险比较。再取足够小的 \(\kappa\) 及 \(p_0\)，使第 4 项的均值条件和 (4) 的 \(K\) 条件同时成立。小 \(p\) 时，确定性前史项 \(\|S*d\|_\infty\) 至多 \(d/8\)。若此前各窗 \(|u_j|\le d\)，(6) 的非线性项由严格因果核支付至多 \(d/16\)。在四项预算成立时，(6) 给 \(|u_i|\le 11d/16\)。由归纳，联合例外概率至多 \(C(J+1)e^{-cK}+2(J+1)e^{-c2^K}\)。选 \(0<c_0<\min(c/3,1/3)\) 并令 \(J=T=\lfloor e^{c_0K}\rfloor\)，小 \(p\) 时联合例外率加上 (5) 至多 \(e^{-c_0K}\)，得到 (1)。因为 \(\log(M+1)=O_{\alpha,B,\kappa}(1/p)\)，小 \(p\) 时有 \(T\ge 2M+4\)。

## 5. 实际读出偏置与原固定表

在比较过程中，\(W_i\) 的边缘为标准高斯，近段相移的绝对均值至多 \(\alpha p\mathcal H_K\le2\kappa\)。由有界 Lipschitz 响应和 (1) 在比较过程中的版本，有

\[
 \left|\mathbb E[Y_i]-g(s)\right|
 \le \nu(d+2\kappa)+2\nu e^{-c_0K}.
\]

对真实条件律再支付 (5) 的两倍。用 \(g(s)=-s/\Lambda\le-\pi/(B+1)\) 并使 \(d,\kappa\) 足够小，得到 (2)。反号对称给 \(E_-\) 的结论。对事件的等权混合，块和的条件均值为零，由两个方向的条件均值给出所述二阶矩下界。

当 \(B=18\) 时，\(g(3\pi/2)<-29/100\)，故 \(3\pi/2+\Lambda g(3\pi/2)<0\)，上根在 \(3\pi/2\) 右侧。于是 \(|g(s)|>9/38\)。取 \(d,\kappa,p_0\) 足够小，使读出均值误差小于 \(1/32\)，得到 \(|\mathbb E[Y_{M+i}\mid E_\pm]|>1/5\)。

原名义无脉冲二位表为 \(F_0(b,c)=(q_0b+r_0c)/(1+r_0bc)\)，标定误差至多 \(H/32\)，其中 \(H=(q_0-r_0^2)^2/(1-r_0^2)\)。去交错相关满足 \(0<\rho_1\le1/16\)、\(-1/64<\rho_2<0\)。由正弦相关公式、\(e>8/3\) 和 \(\sinh x\le(9/8)x\)（\(0\le x\le1/16\)），得 \(0<r_0<1/150\)、\(-1/600<q_0<0\)。于是 \(\|F_0\|_\infty\le(1/150+1/600)/(1-1/150)\)、\(\sqrt H<1/550\)。每个名义两位输入的概率超过 \(1/5\)，故 \(\|\widehat F-F_0\|_\infty<\sqrt H/2\)，从而 \(\|\widehat F\|_\infty<1/100\)。[名义相关和固定表标定](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md#L64)

记 \(R_A\) 为事件 \(A\) 条件下的平方风险。在 \(E_\pm\) 各自的条件律下，常数条件均值 \(\mu=\mathbb E[Y\mid E_\pm]\) 是最新一位报告允许的一个选择。对同一评分量 \(Y\)，

\[
 R_{E_\pm}(\widehat F)-R_{E_\pm}^*({\rm 最新一位})
 \ge R_{E_\pm}(\widehat F)-R_{E_\pm}(\mu)
 =\mu^2+\mathbb E[\widehat F^2-2Y\widehat F\mid E_\pm]
 \ge \frac1{25}-\frac1{50}=\frac1{50}.
\tag{7}
\]

现在令 \(E=E_+\cup E_-\)，写 \((B_1,C_1,Y)=(Y_{M+i-2},Y_{M+i-1},Y_{M+i})\)。在比较过程内，定义用同一窗均匀量生成的辅助符号 \(\widetilde Y_j\)，响应取 \(\psi(W_j+s)\)。给定共同谱，这些辅助符号独立。单窗的符号分歧概率至多 \(\nu(d+2\kappa)/2+\nu e^{-c_0K}\)，因为给定当前谱和此前辅助量时，两个阈值之差为两个响应之差的一半。再用 (5)，两窗乘积均值在 \(E_+\) 条件律下与辅助符号律的差可取小于 \(1/400\)。反号对称使偶次矩在 \(E_-\) 条件律和 \(E\) 混合律下有同一估计。

对相邻或隔一窗的两个辅助符号，乘积均值为 \(\sum_{n\ge0}a_n^2\rho_\ell^n\)，其中 \(a_n\) 为 \(\psi(\cdot+s)\) 的标准正交 Hermite 系数，\(a_0=g(s)\)。相邻窗的 \(\rho_1>0\) 给出下界 \(g(s)^2\)，隔一窗的下界为 \(g(s)^2-|\rho_2|\nu^2\)。因此

\[
 r_E=\mathbb E[C_1Y\mid E]>\Big(\frac9{38}\Big)^2-\frac1{400}>\frac1{20},
 \qquad
 q_E=\mathbb E[B_1Y\mid E]>\Big(\frac9{38}\Big)^2-\frac1{256}-\frac1{400}>0 .
\]

全局反号下，混合律的单符号均值为零，最新一位最优报告为 \(r_E C_1\)。\(\widehat F\) 的奇部分写为 \(a_1 B_1+b_1 C_1\)，偶部分与 \(Y\) 的协方差为零。名义 \(B_1\) 系数为 \((q_0-r_0^2)/(1-r_0^2)\le-\sqrt H\)，标定误差使 \(a_1<0\)。同时 \(|b_1|\le\|\widehat F\|_\infty<1/100\)。于是

\[
 \begin{aligned}
 R_E(\widehat F)-R_E^*(C_1)
 &=r_E^2+\mathbb E[\widehat F^2\mid E]-2(a_1q_E+b_1r_E)\\
 &\ge r_E(r_E-1/50)>\frac3{2000}.
 \end{aligned}
 \tag{8}
\]

这是同一个条件混合律上的两位固定规则与一位最优规则的比较。两种规则在评分窗中的输入都来自真实滚动写入。Hermite 乘积公式也用于原共同相位稿的抵消例。[原 Hermite 公式与混合例](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md#L146)

## 6. 证据、资源与后续

本轮区分了阈值上方的平均根、给定真实且有正概率的前史后的维持，以及从未条件化初态进入该状态的频率。式 (8) 显示，即使合并符号相反的前史，原固定规则仍可输给只读实际最新一位的条件最优规则。持久装置保留两位，继续使用覆盖 \(M\) 个后继窗的定向控制。每窗先用已写入的位报告，再作原局域读出并擦旧写新。读出的积分算子范数至多 \(\pi/12\)，脉冲耗一只随后丢弃的辅助位，积分生成元范数至多 \(\arcsin\sqrt p\)。事件标签和谱因子均为证明变量。[原资源口径](https://github.com/paynebrian713-stack/BRK/blob/2c3a6fb34a63e55b7e7d2bda8292bf5b39a839d2/research/bl01/u1-directional-scheduled-positive-strength-20261205.md#L63)

内部有理复算检查了 1839 个平衡字子区间、288 个锚点后的前史项和 4860 个有符号卷积恒等式。有限离散热创新代理检查了 448 条路径上的分组中心化及 2880 项 Doob 差，另核对 \(B=18\) 的有理风险余量。证明使用原高斯谱和原有限响应。BRK 接口返回 BL-01 未开放，独立形式验收和物理实测待完成。

下一项可在同一无条件律上联合估计实际非零上支的进入概率和离开时间。式 (1) 的驻留尺度与 \((p/4)^M\) 的发生概率下界合用，目前只给一个很小的无条件下界。全截断无条件风险、全史与后缀风险差，以及原稿 §5.4 的独立证明仍待推进。
