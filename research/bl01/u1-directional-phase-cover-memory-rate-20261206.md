# BL-01｜切口相位的有限覆盖与定向 U(1) 删旧的统一幂律

2026-12-06（Asia/Shanghai）。接手及提交基准为 61b239280ba03e99d2011e59f09cee01e5412331。沿用 #292 的跨切口互信息和原平方风险。对实际旧相位在圆周上作有限覆盖，以摘要熵和剩余相位差共同支付跨切口信息。随后核查 #297 的短滞后条件均值。[#292 跨切口风险](https://github.com/paynebrian713-stack/BRK/blob/ea65295347dbe25d047363780e2fff2909072043/research/bl01/u1-directional-fixed-strength-visible-memory-decay-20261206.md) · [#297 延迟漂移](https://github.com/paynebrian713-stack/BRK/blob/00ac1b225d3659777410f2c162687ca2ff4bfdcf/research/bl01/u1-directional-delayed-drift-uniform-decay-20261206.md)

## 1. 主张与范围

取原零荷 \(U(1)\) 浴、\(\beta=2\pi,\nu=1/2,N=24\) 和定向谐和核。在去交错符号中，同一实际律满足 \(L_j=Z_jY_j\)、\(h_j=-\alpha\sum_{\ell=1}^M L_{j-\ell}/\ell\)。\(Y_j\in\{\pm1\}\) 给定完整热谱和实际过去的条件均值为 \(\psi(W_j+h_j)\)。独立旗标 \(Z_j\sim\operatorname{Bernoulli}(p)\) 在读出后产生。原响应 \(\psi=\psi_{24}\) 的周期为 \(2\pi\)，且 \(|\psi|,|\psi'|\le1/2\)。取任意固定 \(\alpha>0\)、任意 \(0<p<1\) 和任意有限正整数 \(M\)。[原实际律与有限响应](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L5) · [原响应的有限角度公式](https://github.com/paynebrian713-stack/BRK/blob/40f939a9d7f385830676fdce7253946e524235cd/research/bl01/u1-directional-block-variance-20261206.md#L5)

令 \(\Delta_m^\star\) 为同一个平稳 \(Y_0\) 的最优平方风险，用最近 \(m\) 个可见输出时相对用全可见史的超额风险。令 \(\Delta^0_{t,m}\) 为普通热态启动、负窗载体为零时的相同风险差。若 \(t<m\)，可见后缀取已发生的全部输出。定义

\[
 \Psi_\alpha(n,M)= C_W+C_\alpha\min\!\left\{
        N^{1/3},\ (1+\log N)^3+\frac{N}{M^{2/3}}\right\},
 \qquad N=\min(n,M),\quad C_W=\frac{2401}{819200}.
\tag{1}
\]

### 平稳逐窗风险

对每个整数 \(m\ge1\)，存在只依赖 \(\alpha\) 的常数 \(C_\alpha\) 使

\[
 \boxed{\Delta_m^\star\le \frac{2\Psi_\alpha(m+1,M)}{m+1}.}
\tag{2}
\]

特别地，平稳删旧风险对全部 \(p,M\) 统一按 \(O_\alpha((m+1)^{-2/3})\) 衰减。若 \(M\ge(m+1)^{3/2}\)，同一律上有 \(O_\alpha((1+\log(m+1))^3/(m+1))\)。两项均覆盖超过原相位阈值的实际负载。

### 普通启动的任意连续块

对任意整数 \(a\ge0\)、\(m\ge1\) 和 \(1\le n\le m+1\)，

\[
 \boxed{\sum_{i=0}^{n-1}\Delta^0_{a+i,m}\le 2\Psi_\alpha(n,M).}
\tag{3}
\]

取 \(n=m+1\) 得任意位置的块平均风险按 \(O_\alpha((m+1)^{-2/3})\) 统一衰减。普通启动的逐窗估计另保留原同驱动静默项，见 §4。\(m\) 是原风险比较中给报告提供的可见后缀长度，装置的实际两位读写时序和资源见 §6。

## 2. 用有限摘要支付原跨切口互信息

对切口 \(a\)，令 \(D=D_{<a}\) 为切口前完整驱动，包括过去热谱、读出均匀量和旗标。用 \(\mathcal W=W_{a:a+n-1}\) 表示未来谱块，用 \(V\) 表示这个块的全部实际二值读出及旗标。在平稳律和普通启动律中，原热谱跨切口界同样给 \(I(D;\mathcal W)\le C_W\)。切口前载体留下的实际旧相位为

\[
 b_i=-\alpha\sum_{s=1}^{M-i}\frac{L_{a-s}}{i+s}\quad(0\le i<M),
 \qquad b_i=0\quad(i\ge M).
\tag{4}
\]

这里普通启动 \(a-s<0\) 的项按原初态取零。给定 \(D,\mathcal W\) 和同一个未来输出及旗标前缀，当前输入精确是共同谱加窗内实际相移再加 \(b_i\)。因此可用任意依赖有限标签 \(Q=Q(D)\) 的比较序列 \(\bar b_i(Q)\)，在比较概率律上保留共同谱、同一窗内核及相同旗标供给。每个词前缀上的两个输入差是圆周距离 \(d_{\mathbb T}(b_i,\bar b_i)\) 所代表的差值，因为 \(\psi\) 周期为 \(2\pi\)。原二值 KL 界给每窗费用至多 \(d_{\mathbb T}(b_i,\bar b_i)^2/3\)。链式法则与披露 \(Q\) 得

\[
 \begin{aligned}
 I(D;Y_{a:a+n-1})
 &\le I(D;\mathcal W,V)\\
 &\le C_W+\log|\operatorname{ran} Q|
           +\frac13\mathbb E\sum_{i=0}^{n-1}d_{\mathbb T}(b_i,\bar b_i(Q))^2 .
 \end{aligned}
\tag{5}
\]

具体而言，\(I(D;V\mid\mathcal W)=I(Q;V\mid\mathcal W)+I(D;V\mid\mathcal W,Q)\)。第一项受标签熵控制，第二项小于等于到所选比较律的平均条件 KL。该 KL 在同一词上逐窗展开，故实际载体在未来的作用保持在比较之中。标签只进入证明。这个估计适用于任意同类顺序观测，只要过去对未来输入通过一个周期相位进入、每窗条件 KL 有相位距离平方上界、且未来外生量的跨切口信息有界。[原热谱及单窗 KL](https://github.com/paynebrian713-stack/BRK/blob/ea65295347dbe25d047363780e2fff2909072043/research/bl01/u1-directional-fixed-strength-visible-memory-decay-20261206.md#L50) · [覆盖熵与互信息的背景](https://www.stat.yale.edu/~arb4/publications_files/Information-TheoreticDeterminationOfMinimaxRatesAnnalsStatistics.pdf)

## 3. 用实际谐和核构造两个覆盖

对 \(i<M\)，由 (4) 逐项相减，

\[
 b_{i+1}-b_i=
 \alpha\sum_{s=1}^{M-i-1}\frac{L_{a-s}}{(i+s)(i+s+1)}
 +\frac{\alpha}{M}L_{a-(M-i)},\qquad
 |b_{i+1}-b_i|\le\frac{\alpha}{i+1}.
\tag{6}
\]

最后一项就是跨越物理截断的载体。第一组权重的和恰是 \(1/(i+1)-1/M\)，所以 (6) 对 \(i=M-1\) 也成立。

**按变化速度量化。** 只需覆盖前 \(N=\min(n,M)\) 窗，后续固定取零。将 \(i+1\) 按 \(r\le i+1<2r\) 分块，\(r=2^j\)。在每个块取 \(u=\lceil r^{1/3}\rceil\) 个等距圆周格点，子段长 \(d=\lceil r/u\rceil\)。截短的最后块也至多有 \(u\) 个子段。每段选择最接近首窗相位的格点，使段内逐窗误差至多 \((\pi+\alpha)/u\)。相邻段首的真实相位差至多 \(2\alpha/u\)，所选格点的圆周距离至多 \((2\pi+2\alpha)/u\)。给定上一格点，下一格点至多有 \(3+2\lceil\alpha/\pi\rceil\) 个选择，首格点有 \(u\) 个选择。故每块的对数标签数至多 \(\log u+(u-1)\log(3+2\lceil\alpha/\pi\rceil)\)，平方误差至多 \((\pi+\alpha)^2r/u^2\)。两项各受 \(C_\alpha r^{1/3}\) 控制。二进和 \(\sum_{2^j\le N}2^{j/3}\) 至多常数乘 \(N^{1/3}\)，给 (1) 的第一预算。

**利用核的解析部分。** 在 \(0\le i<N\) 写 \(b_i=P_i+E_i\)，其中

\[
 P_i=-\alpha\sum_{s=1}^{M}\frac{L_{a-s}}{i+s},
 \qquad E_i=\alpha\sum_{s=M-i+1}^{M}\frac{L_{a-s}}{i+s}.
\tag{7}
\]

在上述二进块取中心 \(c_r=3r/2-1\)，归一变量 \(z=(i-c_r)/r\)，则 \(|z|\le1/2\)。展开

\[
 P_i=P_{c_r}+\sum_{k\ge1}\beta_{r,k}z^k,\qquad
 \beta_{r,k}=-\alpha(-1)^k r^k\sum_{s=1}^{M}\frac{L_{a-s}}{(c_r+s)^{k+1}},
 \qquad |\beta_{r,k}|\le 2\alpha(2/3)^k.
\tag{8}
\]

系数界由对 \(s\) 求和的积分上界得出，因为 \(c_r+1=3r/2\)。保留到 \(k=\lceil\log r/\log3\rceil\)，余项至多 \(\alpha/r\)。以间距至多 \(r^{-1/2}\) 的圆周格点量化 \(P_{c_r}\)，以同精度的实格点量化其余系数。各系数范围由 (8) 给出，每个块的标签对数至多 \(C_\alpha(1+\log r)^2\)，平方误差至多 \(C_\alpha\)。求和得 \(C_\alpha(1+\log N)^3\)。

余下的 \(E_0=0\)，且 \(|E_{i+1}-E_i|\le 2\alpha/M\)。其中新增一项权重为 \(1/(M+1)\)，原有各项权重只减少，故该式由三角不等式得到。取 \(v=\max(1,\lceil N/M^{2/3}\rceil)\)，将前 \(N\) 窗按长 \(\lceil N/v\rceil\) 切段。取实网格间距 \(N/(Mv)\) 并量化各段首，首格点为零。相邻格点的差至多常数个网格间距，段内误差至多 \(C_\alpha N/(Mv)\)。由此标签对数至多 \(C_\alpha v\)，平方误差至多 \(C_\alpha N^3/(M^2v^2)\)。两项合计至多 \(C_\alpha(1+N/M^{2/3})\)。用两个标签的联合编码，平方误差以两项平方和的两倍控制。由 (5) 得 (1) 的第二预算。

进一步，若在这一实际律上有 \(\mathbb E|\sum_{u=1}^{r}L_{a-M+u-1}|^2\le A r\) 对每个 \(r\le N\) 成立，可以在比较律中统一取 \(\bar E_i=0\)，其总平方误差至多 \(C_\alpha A(N/M)^2\)。确实，令 \(S_u=\sum_{v=1}^u L_{a-M+v-1}\)，则 \(E_i/\alpha=w_iS_i-\sum_{u<i}(w_{u+1}-w_u)S_u\)，\(w_u=(M+i-u+1)^{-1}\)。有 \(w_i\le1/M\)、\(\sum_{u<i}(w_{u+1}-w_u)\le1/M\)，故 \(\|E_i\|_2\le 2\alpha\sqrt{Ai}/M\)。这给出可在实际截止处验证的充分条件。解析核已经给出对数预算，\(M\) 与 \(n\) 可比时的幂次项来自对移动截断的通用覆盖。

## 4. 接回实际评分

平稳律中设 \(J_j=I_\star(D_{<0};Y_j\mid Y_{0:j-1})\)。平移后，使用最近 \(j\) 个可见输出的条件熵随 \(j\) 下降，另给更早驱动后的增强条件熵随 \(j\) 上升。后者的信息集缩小，因为刚进入可见窗的输出原本是旧驱动的函数。故 \(J_j\) 单调不增。由 (5) 与 §3，\(\sum_{j=0}^m J_j\le\Psi_\alpha(m+1,M)\)。二值 Pinsker 不等式和平方风险的条件正交分解给 \(\Delta_m^\star\le 2J_m\)，即得 (2)。

普通启动从任意切口 \(a\) 出发。对于 \(i<n\le m+1\)，原可见后缀包含 \(Y_{a:a+i-1}\)，而早于 \(a\) 的实际读出是 \(D_{<a}\) 的函数。因此 \(\Delta^0_{a+i,m}\le2I_0(D_{<a};Y_{a+i}\mid Y_{a:a+i-1})\)。按 \(i\) 求和即可用 (5) 与 (1)，得到 (3)。此处直接使用普通启动的实际联合律。

对任意 \(t\ge m\) 和 \(0\le j\le m\)，把 #292 的定截断切口常数换成 \(\Psi_\alpha(j+1,M)\)，同驱动静默比较还给

\[
 \Delta^0_{t,m}\le
 \frac{2\Psi_\alpha(j+1,M)}{j+1}
 +8\big[1-(1-p)^M\big]^{\lfloor(t-j)/M\rfloor}.
\tag{9}
\]

因此 (3) 的均匀块平均与 (9) 的逐窗控制各有明确条件。#297 的阈下逐窗统一衰减也继续适用。以上结论的风险差均比较同一实际目标，标签和增强驱动只供证明使用。[原单调条件信息与普通启动耦合](https://github.com/paynebrian713-stack/BRK/blob/ea65295347dbe25d047363780e2fff2909072043/research/bl01/u1-directional-fixed-strength-visible-memory-decay-20261206.md#L90)

## 5. 原短滞后条件均值的直接核查

本节回到 #297 的固定阈下负载 \(\Lambda_0\le B<B_*\)、充分小的 \(p>0\)、\(\ell_p=1+\log(1/p)\)、\(K=\lceil(p^2\ell_p)^{-1}\rceil\)。记 \(\mathcal H=\sigma(W_j,U_j,Z_j:j\le i-K-1)\)，\(x_i=-\alpha\sum_{K<\ell\le M}L_{i-\ell}/\ell\)，\(r_i=h_i-x_i\)，\(\mathsf H_K=\sum_{\ell=1}^K1/\ell\)。令 \(C_i=\mathbb E[\psi(W_i+x_i+r_i)-\psi(W_i+x_i)-cr_i\mid\mathcal H]\)，即 #297 的原项，其中 \(c=\mathbb E\psi'(G)\)，\(G\) 为标准高斯。以 \(b_\ell'=\alpha/\ell\) 写短段单个偏移，以下 \(\ell\) 从 1 到 \(k_*=\min(K,M)\)。固定实际轨迹，平滑响应的混合差给

\[
 \psi(W_i+x_i+r_i)-\psi(W_i+x_i)-cr_i
  =\sum_\ell Z_{i-\ell}\big[A_\ell(W_i+x_i)+Y_{i-\ell}B_\ell(W_i+x_i)\big]+\mathcal R_i,
\tag{10}
\]

其中 \(A_\ell(s)=[\psi(s+b_\ell')+\psi(s-b_\ell')]/2-\psi(s)\) 为奇，\(B_\ell(s)=[\psi(s-b_\ell')-\psi(s+b_\ell')]/2+cb_\ell'\) 为偶。逐项加脉冲时，每个混合差绝对值至多 \(\|\psi''\|_\infty\) 乘两位移绝对值的积，故
\(|\mathcal R_i|\le\|\psi''\|_\infty\sum_{\ell<k}b_\ell'b_k'Z_{i-\ell}Z_{i-k}\)。独立新旗标给 \(|\mathbb E[\mathcal R_i\mid\mathcal H]|\le C_\alpha p^2\mathsf H_K^2\)。这一界允许读出符号受之前的旗标影响。

每个单独的 \(Z_{i-\ell}\) 在该窗读出之后产生，所以在 (10) 的单项条件均值中可精确提出因子 \(p\)。令 \(j=i-\ell\)，用给定全热谱和第 \(j\) 窗前实际记录的条件均值，将其中 \(Y_j\) 换成 \(\psi(W_j+x_j+r_j)\)。再省去 \(r_j\) 做比较，费用至多 \(C_\alpha p\sum_\ell b_\ell'\mathbb E[|r_j|\mid\mathcal H]\)。当 \(j-k>i-K-1\) 时，短段旗标 \(Z_{j-k}\) 条件均值仍为 \(p\)。其余项组成确定权重的已知旗标和，权重为 \(\sum_{\ell+k=u,\ 1\le\ell,k\le K}1/(\ell k)\)，其中 \(K<u\le2K\)。它的 \(\ell^1\) 范数至多 \(2\mathsf H_K\)，\(\ell^2\) 范数至多 \(2\mathsf H_K/\sqrt K\)，因为 \(1/(\ell k)=(1/\ell+1/k)/u\)。由旗标独立及 \(K\ge1/p\)，这笔比较的 \(L^2\) 费用至多 \(C_\alpha p^2\mathsf H_K^2\)。

\(x_i,x_j\) 都是 \(\mathcal H\)-可测。为估计留下的热响应，给定 \(\mathcal H\) 将 \((W_i,W_j)\) 分解为条件均值和独立的高斯残差。以同分布独立副本替换条件均值，得到独立于 \(\mathcal H\) 且保持真实二窗协方差的高斯对。两坐标的均值 \(L^2\) 分别受 \(C2^{-K}\)、\(C2^{-(K-\ell)}\) 控制。\(A_\ell\) 的 Lipschitz 常数和 \(B_\ell\) 的上界与 Lipschitz 常数均至多 \(C_\alpha b_\ell'\)。因此替换对条件均值的 \(L^2\) 费用至多 \(C_\alpha p\sum_{\ell\le K}2^{-(K-\ell)}/\ell\le C_\alpha p/K\)。最后用保留协方差的联合反号对称性。两远相位都置零时，\(\mathbb E A_\ell(W_i)\) 与 \(\mathbb E[\psi(W_j)B_\ell(W_i)]\) 均为零。恢复 \(x_i,x_j\) 的 \(L^2\) 费用至多 \(C_\alpha p\mathsf H_K\sup_j\|x_j\|_2\)。用 #297 的 \(O_{\alpha,B}(p\ell_p)\) 旧相位界得

\[
 \boxed{\|C_i\|_2\le C_{\alpha,B}p^2\ell_p^2.}
\tag{11}
\]

此处 \(C_i\) 来自原条件律。一旗标贡献的零相位均值由整体符号对称消去，两旗标及以上的余项用独立供给支付。#297 的 \(\|\widetilde R_p(x_i)\|_2\le C_{\alpha,B}p^3\ell_p^3\) 仍适用。因此在其原谱权 \(F_M|S_M|^2\) 下，剩余漂移在 \(|\theta|\ge p^6\ell_p^4\) 的平方费用一致有界。这里使用 \(F_M|S_M|^2\le C/|\theta|\) 和漂移费用前的 \(\alpha^2p^2\)。更低频处的实际长块方差仍待控制，(2) 由独立的切口信息预算成立。[原延迟投影与剩余漂移](https://github.com/paynebrian713-stack/BRK/blob/00ac1b225d3659777410f2c162687ca2ff4bfdcf/research/bl01/u1-directional-delayed-drift-uniform-decay-20261206.md#L105) · [原切口频率权](https://github.com/paynebrian713-stack/BRK/blob/752b2bd21e7dc536c7f5c5b653733fc82d5d79ab/research/bl01/u1-directional-cut-energy-signed-spectrum-20261206.md#L67)

## 6. 证据、资源和接续

有理复核枚举 \(M\le5\) 的三值载体词，并增加 \(M=9,16,31,64,95\) 的固定对照序列。量化诊断取有理周长 8，以便精确检查圆周格点。核对 6858 个切口差分恒等式及变化界、5724 个边缘差分界、2187 个圆周格点转移、11799 个圆周误差、4914 个 Taylor 系数界、11799 个 Taylor 及量化误差与 11799 个边缘量化误差。另在两个四窗有理因果热谱算例中精确枚举，核对 65536 个多旗标余项、608 个单旗标提出因子、608 个实际条件均值置换，覆盖 288 个过去条件组。这里的热创新独立取 \(\pm1\)，谱取 \(W_i=(4G_i+2G_{i-1}+G_{i-2})/12\)，有限访问区间内响应取 \(u/5-u^3/160\)。真实 \(U(1)\) 的风险率与条件漂移界来自解析证明。

BRK 接口未公开本任务的契约与前沿，独立形式验收及真实装置实测待完成。实际两位装置依原时序先报告再擦写，每窗原读出作用量至多 \(\pi/12\)，未读激活辅助位与作用量上界 \(\arcsin\sqrt p\) 沿用。原 \(M\) 决定物理覆盖。相位标签、比较词律、远近位移和阈下频带均为证明中的量。

下一项可直接检验 \(M\) 与评分后缀长度可比时，最早仍起作用的载体块的实际方差。若其按窗数线性增长，则 §3 的截断边缘费用统一有界。完整的截断一致 \(1/m\) 速率还需处理解析部分的对数预算或证明更强的实际低频估计。普通启动无静默付费的逐窗幂律和原稿 §5.4 的独立论证继续保留。
