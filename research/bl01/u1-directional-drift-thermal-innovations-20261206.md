# BL-01｜用热谱创新控制定向协议的实际非线性漂移

2026-12-06（Asia/Shanghai）。接手主线为 3ccf6e62ad3b8588825aba61783854756f0977e1。PR #274 将全截断的旧相位估计归约到实际可预测非线性漂移的带权和。该稿先固定整个共同谱，正向耦合使用读出响应的全域 Lipschitz 常数。此处在相同的实际顺序律上把热谱也按窗揭示，在耦合时对本窗新获得的高斯分量取平均。研究问题是，这能否直接控制原来定义的漂移以及扩大截断范围。[原带权漂移归约](https://github.com/paynebrian713-stack/BRK/blob/40f939a9d7f385830676fdce7253946e524235cd/research/bl01/u1-directional-block-variance-20261206.md#L116) · [原零荷 U(1) 热态](https://arxiv.org/html/1109.2064v3#S4.SS2)

## 1. 对象和定理

保留原 \(\beta=2\pi,\nu=1/2,N=24\) 读出，固定 \(\alpha>0\)、\(0<p<1\)、有限物理截断 \(M\ge1\)。去交错后写 \(Y_i\in\{\pm1\}\)、当窗读出后独立生成的 Bernoulli\((p)\) 旗标 \(Z_i\)、载体 \(L_i=Z_iY_i\) 与共同热谱 \(W_i\)。置 \(a_\ell=\ell^{-1}\mathbf1_{\{1\le\ell\le M\}}\)、\(\mathcal H_M=\sum_{\ell=1}^M1/\ell\)、\(h_i=-\alpha(a*L)_i\)，负窗载体为零。给定共同谱和过去，当前读出均值为 \(\psi(W_i+h_i)\)，\(\psi=\psi_{24}\)。在 \(\mathcal F_{i-1}=\sigma(W_{<i},Y_{<i},Z_{<i})\) 中只有非负窗，原漂移是

\[
 c=\mathbb E\psi'(G),\qquad
 e_i=\mathbb E[\psi(W_i+h_i)-\psi(W_i)-c h_i\mid\mathcal F_{i-1}],
 \qquad G\sim N(0,1).
\tag{1}
\]

**定理。** 写 \(\lambda=2/5\)、\(\tau=\lambda\alpha p\mathcal H_M\)，并设 \(\tau<1\)。对任意有限前缀及确定实权重 \(w\)，

\[
 \left\|\sum_i w_i e_i\right\|_2
 \le C_e(p,\tau)\,\|w\|_2,\qquad
 C_e(p,\tau)=\frac{2\tau}{\sqrt p(1-\tau)}
          +\frac{4\tau}{25(1-\tau)}+\frac{11}{125}.
\tag{2}
\]

因而原漂移在任意起点的 \(n\) 窗块上的二阶矩至多 \(C_e(p,\tau_0)^2 n\)，同时覆盖 \(\tau\le\tau_0<1\) 的所有有限截断。实际读出与载体也分别满足

\[
 \begin{aligned}
 \left\|\sum_iw_iY_i\right\|_2
 &\le \left(1+\frac{\tau/\sqrt p+2/25}{1-\tau}\right)\|w\|_2,\\
 \left\|\sum_iw_iL_i\right\|_2
 &\le \frac{\sqrt p+2p/25}{1-\tau}\,\|w\|_2 .
 \end{aligned}
\tag{3}
\]

同一个 \(\alpha,p\) 下，\(\tau\le1/2\) 现在允许 \(\alpha p\mathcal H_M\le5/4\)，PR #274 的同一余量允许 \(\alpha p\mathcal H_M\le1\)。例如 \(\alpha=1,p=1/10,M=2^{16}\) 时，由 \(2/3<\log 2<7/10\) 与调和和式的积分界，得到 \(1<\alpha p\mathcal H_M<61/50<5/4\)。两处均按真实读出、原有限仪器和原局域作用范围计量。[原块方差预算](https://github.com/paynebrian713-stack/BRK/blob/40f939a9d7f385830676fdce7253946e524235cd/research/bl01/u1-directional-block-variance-20261206.md#L24)

## 2. 原热谱按真实窗序表示

去交错后的平稳高斯谱有 \(r_0=1\)，且 \(|r_k|\le(1/16)e^{-2(k-1)}\)（\(k\ge1\)）。令 \(f(z)=1+\sum_{k\ge1}r_k(z^k+z^{-k})\)。其双边系数的 \(\ell^1\) 范数满足 \(\|f-1\|_1\le1/6\)。在这个卷积代数中展开 \(\log f\)，有 \(\|\log f\|_1\le\log(6/5)\)，系数 \(q_j\) 实且关于零对称。定义实因果系数

\[
 T(z)=\exp\!\left(\frac{q_0}{2}+\sum_{j\ge1}q_jz^j\right)
     =\sum_{j\ge0} t_jz^j.
\]

在单位圆上 \(|T|^2=f\)，且

\[
 t_0^2\ge5/6,\qquad
 \|t\|_1\le\sqrt{6/5}<11/10,\qquad
 \sum_{j\ge1}|t_j|\le\sqrt{6/5}-\sqrt{5/6}<1/5 .
\tag{4}
\]

因此可以用 \(W_i=\sum_{j\ge0}t_j G_{i-j}\) 生成同一个共同高斯谱，其中 \(G_j\) 是双边独立标准高斯。绝对可和保证级数几乎处处绝对收敛，\(|T|^2=f\) 保证每个有限热谱块的协方差完全一致。此表示保留真实浴中原已给定的热谱相关。[原相关界与高斯投影](https://github.com/paynebrian713-stack/BRK/blob/b86919db000ffdad577ce440c961411a4e0aaf3d/research/bl01/u1-directional-phase-moment-horizon-20261206.md#L34)

若 \(\sigma^2\ge5/6\)，对任意实 \(u\) 有

\[
 \mathbb E|\psi'(u+\sigma G)|
 \le \frac12\sqrt{\frac{1+e^{-2\sigma^2}}{2}}+2^{-28}
 <\lambda.
\tag{5}
\]

平方根来自余弦的二阶矩，余项为原有限角度的导数尾。用 \(e^{5/3}>5\)（指数级数前五项即已超过 5）可核对 \(\sqrt{3/20}+2^{-28}<2/5\)。这控制的是同一个新高斯分量下实际响应的平均绝对变化。因此在给定已发生的窗后，两个输入只差一个由过去决定的平移时，可以用 (5) 控制未来读出差。[原 \(N=24\) 导数误差](https://github.com/paynebrian713-stack/BRK/blob/dc9c1221f4d8257fa15250466e057eb195f17d72/research/bl01/u1-directional-weyl-second-response-20261205.md#L127)

## 3. 原漂移中有限过去的热谱回归

给定 \(W_{0:i-1}\)，同一过去的读出和旗标只由这些谱坐标与独立辅助量产生。因此 \(\mathcal F_{i-1}\) 下的高斯预测均值就是原有限回归 \(\mu_i=\sum_{k<i}\beta_{ik}W_k\)，条件方差为确定的 \(\sigma_i^2\ge5/6\)。下界由过去和当前的协方差矩阵 \(\Sigma\succeq (5/6)I\) 及 Schur 补给出，\(i=0\) 时取 \(\mu_0=0\)。写 \(g_\sigma(x)=\mathbb E\psi(x+\sigma G)\)，则

\[
 e_i=g_{\sigma_i}(\mu_i+h_i)-g_{\sigma_i}(\mu_i)-ch_i .
\tag{6}
\]

这保留了 (1) 的有限过去信息。双边谱因子的负窗创新只用于构造同一高斯过程。

有限回归有可求和的逐滞后包络。令 \(r^+_k=|r_k|\)（\(k\ge1\)，否则为零），\(\bar r_k=|r_{|k|}|\)（\(k\ne0\)，否则为零）。将过去协方差的逆矩阵用 Neumann 展开，再把有限路径包含在整数线的卷积路径中，得到

\[
 |\beta_{ik}|\le B_{i-k},\qquad
 B=\left(r^+*\sum_{n\ge0}\bar r^{*n}\right)_{\!>0},\qquad
 \|B\|_1\le \frac{1/12}{1-1/6}=\frac1{10}.
\tag{7}
\]

只改变一个热谱创新 \(G_j\) 后，\(i>j\) 的两条有限回归均值相差至多 \((B*|t|)_{i-j}|\Delta G_j|\)，此包络的绝对和小于 \(11/100\)。由 (5)，\(\|g_{\sigma_i}'\|_\infty\le\lambda\)，且 \(0<c\le\lambda\)。式 (6) 关于 \(h_i,\mu_i\) 的各自 Lipschitz 常数均至多 \(2\lambda\)。

## 4. 按窗共用未来创新的方差估计

为控制一次改变，令两条实现只在揭示窗 \(j\) 取不同的创新。未来共同使用 \(G_i\)、读出均匀量 \(U_i\) 与旗标 \(Z_i\)。对于 \(j\ge0\)，可以改变整组三个当前创新，记实际当前载体差为 \(\Delta L_j\)。在 \(j<0\) 时只有热谱创新，取这一载体差为零。令 \(t_+\) 表示正滞后的 \(|t|\)，并定义非负因果核

\[
 k=\sum_{n\ge0}(\lambda\alpha p\,a)^{*n},\qquad
 \|k\|_1=(1-\tau)^{-1},\qquad \|t_+\|_1<1/5.
\]

对 \(i>j,\ i\ge0\)，令 \(d_i\) 为两个实际读出的期望绝对差，\(v_i\) 为两个相移的期望绝对差，期望取共同未来随机量。当前 \(G_i\) 独立于两边过去，条件热场差的过去部分为 \(t_{i-j}\Delta G_j\)。共用 \(U_i\) 的二值耦合结合 (5) 给 \(d_i\le\lambda(v_i+|t_{i-j}\Delta G_j|)\)。由于 \(Z_i\) 在读出后独立给出，两边未来载体的期望绝对差恰为 \(p\,d_i\)。因而 \(v_i\le \alpha a_{i-j}|\Delta L_j|+\alpha p\sum_{j<\ell<i}a_{i-\ell}d_\ell\)。迭代这个因果不等式给

\[
 \begin{aligned}
 v_i&\le \alpha(a*k)_{i-j}|\Delta L_j|
       +(\lambda\alpha p\,a*k*t_+)_{i-j}|\Delta G_j|,\\
 d_i&\le \lambda\alpha(a*k)_{i-j}|\Delta L_j|
       +\lambda(k*t_+)_{i-j}|\Delta G_j|.
 \end{aligned}
\tag{8}
\]

负窗没有实际脉冲和读出，可把对应的 \(v_i,d_i\) 填零后作同一非负卷积比较。结合 (7)，未来 \(\mathbb E|e_i-\tilde e_i|\) 至多 \(2\lambda[v_i+(B*|t|)_{i-j}|\Delta G_j|]\)。当前 \(e_j\) 只依赖前窗，故不随第 \(j\) 组创新重抽而变。

逐窗揭示独立创新，对任意带权和作 Doob 方差分解。给定此前的创新，第 \(j\) 个增量方差是两个独立当前创新下条件报告差平方的一半。重抽时，\(\Delta G_j\) 的这一平方期望为 \(1\)，\(j\ge0\) 时 \(\Delta L_j\) 的至多为 \(p\)，\(\Delta Y_j\) 的至多为 \(1\)。给共同未来取平均后用 (8)，以 Minkowski 组合当前根方差和未来核，再用反向卷积的 \(\ell^2\) 界。对漂移，由此得

\[
 \left\|\sum_i w_i(e_i-\mathbb Ee_i)\right\|_2
 \le 2\lambda\left(
   \frac{\sqrt p\,\alpha\mathcal H_M+\tau\|t_+\|_1}{1-\tau}
   +\|B\|_1\|t\|_1
 \right)\|w\|_2.
\]

对读出，当前根方差给 \(\|w\|_2\)，未来两核使用 (8) 第二式。对载体，当前根方差给 \(\sqrt p\|w\|_2\)，未来读出两核额外乘 \(p\)。这给出 (3) 的系数。为处理双边热谱，可先从 \(-J_0\) 开始取热谱创新，固定 (6) 中原回归系数及原方差作为测试函数。对任意固定有限观察前缀，谱几乎处处收敛，实际阈值读出在概率零的平手之外逐窗收敛。相移在固定 \(M\) 有界，所以三个带权量都在 \(L^2\) 中收敛。整体反号使 \(e,Y,L\) 的均值为零。将 (4)、(7) 的常数代入即得 (2)–(3)。[以重抽创新度量因果依赖的研究背景](https://pmc.ncbi.nlm.nih.gov/articles/PMC1242319/)

## 5. 对旧相位和全截断归约的直接后果

令 \(w_j=(t-j)^{-1}\mathbf1_{\{r<t-j\le M\}}\)（\(j\ge0,r\ge1\)）。定义可见旧相位 \(A_{t,r}=-\alpha p\sum w_jY_j\) 和实际旧相位 \(\Theta_{t,r}=-\alpha\sum w_jL_j\)。由 (3) 及 \(\|w\|_2\le r^{-1/2}\)，

\[
 \max\{\|A_{t,r}\|_2,\|\Theta_{t,r}\|_2\}
 \le \frac{27\alpha\sqrt p}{25(1-\tau)\sqrt r}.
\tag{9}
\]

因此 PR #274 的旧相位支付可在更大的截断预算中使用。原 \(S_M=(1+\alpha pc A_M)^{-1}\) 的有符号归约保留。若 \(\alpha pc\le1/24\)，其转置在 \(\ell^2\) 的范数至多 \(8/7\)。故式 (2) 直接给 \(\|\sum (S_M^\top w)_j e_j\|_2\le(8/7)C_e(p,\tau)\|w\|_2\)，对所有 \(\tau\le\tau_0<1\) 的截断、块起点和长度同时成立。[有符号核和原残余项](https://github.com/paynebrian713-stack/BRK/blob/40f939a9d7f385830676fdce7253946e524235cd/research/bl01/u1-directional-block-variance-20261206.md#L116)

这一支付依赖 (8) 中的非负传播估计。要在同一固定 \(p\) 下覆盖全部有限 \(M\)，仍需利用实际反馈的符号或控制给定后缀后加权漂移的平均影响。全史风险比较还需要最近载体和热谱的后缀条件差。原 \(\S5.4\)、PR #265 的双基线风险及原协议的资源口径各按原陈述接续。

## 6. 证据和归档

有理复核使用四窗诊断，创新独立取 \(\pm1/4\)，热谱用 \(t_0=1599/1601,\ t_1=80/1601\) 的两项表示，响应取 \(x/[4(1+|x|)]\)，\(p=1/16\)，\((\alpha,M)=(1,2),(16,4)\)。检查了 14 个有限回归矩阵、16384 条联合路径与 72 个带权二阶矩。另用有舍入的温度核作离散 Fourier 谱因子诊断，重构前十个协方差滞后，最大绝对残差约为 \(3.47\times10^{-18}\)。原 \(U(1)\) 热谱、实际 \(N=24\) 响应与任意有限前缀的一致界由解析证明给出。

本轮 BRK 接口返回研究未开放，独立形式验收与装置实测待完成。设备端的评分可用信息为原实际结果，擦写、时钟、辅助位及有限 \(M\) 的局域覆盖按原仪器计数。
