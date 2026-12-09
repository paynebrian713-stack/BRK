# BL-01｜有限带内相干、高数旗标与保真预算

日期 2026-12-09（Asia/Shanghai）。接手基准 `dab1ec6bca1b06fc36ce244a464db4ac4aaaa252`。继承 [#377 有限能带](https://github.com/paynebrian713-stack/BRK/pull/377) 和 [#379 高数尾预算](https://github.com/paynebrian713-stack/BRK/blob/722df841bb35adfe6cb4d7872c52132e4b7e2c83/research/bl01/bl01-historical-fact-logarithmic-noise-budget-20261209.md)。本稿为解析证明与有理算术复核。

**在一个退位的有限带宽审计中，保留带内量子相干所得到的忠实度亏损，与一个可选的高数旗标严格同阶。** 对原浴的全前缀联合审计，得到同一形式的必要与充分预算，差别只保留在几何热尾的指数参数上。联合证据仍按真实跨窗关联计算。

## 1. 固定浴、带宽与可量化命题

沿用 #377 的零荷 \(U(1)\) 热态 \(\omega=\varphi_{2\pi}\) 及间距 \(8\) 的 \(f_j,g_j=f_j'\) 局域 Weyl 振子。原标签 \(Y\) 来自 \(Q_0\) 的首读，仍按 #371 可逆交接，在当前窗平方风险为零。指针在停驻时承受预设去相干强度 \(\lambda_j\in[0,1]\)，撤写后的第 \(j\) 个退位模式通道为
\[
{\cal T}_{\lambda_j}(\rho)=(1-\lambda_j/2)\rho+(\lambda_j/2)u_j\rho u_j,\qquad
u_j=2Q_j-1 .
\]
第 \(j\) 位保留数级 \(0,\ldots,L_j\) 的全部相干和一个溢出旗标。记 \(K_j=L_j+1\ge1\)，以 \({\cal C}_{K-1}\) 表示此通道。与原参照比较时的 \(d_N\) 是 \(N\) 位联合输出的完整迹距离，允许任意联合测量。未截位可取 \(K_j=\infty\)。没有重置热浴。

一位未操作的原振子密度为 \(\Theta(n_\nu)=(1-r_\nu)r_\nu^{\mathsf N}\)，其中 \(n_\nu=\nu-\tfrac12\)，\(r_\nu=n_\nu/(1+n_\nu)\)，\(\nu\) 是正规化后的共轭方差。记
\[
h(\lambda)=\frac{\lambda}{\sqrt{\log(e/\lambda)}}\quad(\lambda>0),\qquad h(0)=0,\qquad
w_r(\lambda,K)=\min\!\left\{h(\lambda),\frac{\lambda^2r^{-K}}{K}\right\}.
\]
约定 \(w_r(\lambda,\infty)=h(\lambda)\)。本稿证明三件事。

1. 在单个真实热态边缘，完整有限带输出的根忠实度亏损 \(1-\mathsf F\) 上下同阶于 \(w_{r_\nu}(\lambda,K)\)，并且一个允许的高数二值旗标达到此量级。常数与 \(K,\lambda\) 无关。
2. 在联合输出中，\(V_N=\sum_{j\le N}w_{r_\nu}(\lambda_j,K_j)\) 控制判别下界。若 \(V_N\to\infty\)，则 \(d_N\to2\)。
3. 取 \(\delta=\nu/3200\)，\(n_-=n_\nu-5\delta/2>0\)，\(r_-=n_-/(1+n_-)\)。联合输出的充分预算可以取 \(U_N=\sum_{j\le N}w_{r_-}(\lambda_j,K_j)\)。若 \(\sup_N U_N<\infty\)，则 \(\sup_N d_N<2\)。

两侧条件在统一固定带宽和对数覆盖带宽恢复既有精确阈值。一般中间带宽的指数参数差仍是联合问题的开放部分。

## 2. 一位的精确比较

### 高数尾与单个可读旗标

对 \(t\ge1\)，令 \(A_t=\mathbf1_{\{\mathsf N\ge t\}}\)，
\(a_t=\operatorname{Tr}\rho_\nu A_t=r_\nu^t\)，\(b_t=\operatorname{Tr}(u\rho_\nu u A_t)\)。由 #379 的 Hermite 计算，
\[
b_t-a_t\asymp t^{-1/2}\qquad(t\ge1). \tag{1}
\]
这里 \(b_t>a_t\) 在每个有限 \(t\) 都严格成立，因为热本征值严格递减，而 \(u|0\rangle\) 不属于任何有限低数子空间。故大 \(t\) 的数尾估计可扩展到全部 \(t\ge1\)，只改常数。还用到对任一严格正温几何热密度 \(\rho_s=(1-s)s^{\mathsf N}\) 的点态界
\[
\langle k|u\rho_s u|k\rangle\ \le\ C_s(k+1)^{-3/2}\quad(k\ge0). \tag{2}
\]
这是 #379 中求尾和前的逐振子数估计。对热输入级 \(n\le k/2\)，奇偶边界 Wronskian 给矩阵元模平方 \(\le C(k+1)^{-3/2}\)。其余热输入级的总权重几何小。见 [#379 §2](https://github.com/paynebrian713-stack/BRK/blob/722df841bb35adfe6cb4d7872c52132e4b7e2c83/research/bl01/bl01-historical-fact-logarithmic-noise-budget-20261209.md#2-锐符号翻转的真实数尾)。

第 \(K\) 级起是溢出区，所以 \(t\le K\) 的 \(A_t\) 都可从有限输出读出。旗标的参照概率为 \(a_t\)，噪声概率为 \(m_t=a_t+\Delta_t\)，\(\Delta_t=(\lambda/2)(b_t-a_t)\ge0\)。根忠实度用 \(\mathsf F(\rho,\sigma)=\|\sqrt\rho\sqrt\sigma\|_1\)。两种 Bernoulli 旗标的根忠实度亏损为
\[
\frac12\left[(\sqrt{m_t}-\sqrt{a_t})^2+
                  (\sqrt{1-m_t}-\sqrt{1-a_t})^2\right]
\asymp \frac{\Delta_t^2}{m_t}
\asymp \min\!\left\{\frac{\lambda^2 r_\nu^{-t}}{t},
                           \frac{\lambda}{\sqrt t}\right\}. \tag{3}
\]
第一项介于 \(\Delta_t^2/(4m_t)\) 与 \(\Delta_t^2/m_t\)。第二项至多 \(\Delta_t^2/(1-a_t)\le \Delta_t^2/(1-r_\nu)\)，因此同一等阶成立。零噪声时两边均取零。

取 \(t=\min\{K,\lceil A\log(e/\lambda)\rceil\}\)，其中 \(A\) 充分大且只依赖固定浴。若 \(K\) 较小，\(\lambda/\sqrt K\) 至少为 \(h(\lambda)\) 的固定倍数。若达到对数深度，\(r_\nu^t\lesssim \lambda^2\)，该旗标的量级为 \(h(\lambda)\)。两种情况都给 \(c\,w_{r_\nu}(\lambda,K)\) 的下界。每位只需一次有界局域投影读取。

### 带内任意相干读出的上界

写 \(\sigma_K={\cal C}_{K-1}(\rho_\nu)\)，\(\tau_K={\cal C}_{K-1}(u\rho_\nu u)\)，\(p=\lambda/2\)，输出为 \(\eta_K=(1-p)\sigma_K+p\tau_K\)。用
\(D(\eta_K\Vert\sigma_K)\le\operatorname{Tr}(\eta_K^2\sigma_K^{-1})-1
=p^2(\operatorname{Tr}(\tau_K^2\sigma_K^{-1})-1)\)，以及 \(\tau_K^2\le\tau_K\)。低带的第 \(k\) 个本征贡献由 (2) 及 \((1-r_\nu)r_\nu^k\) 加权，旗标本身的平方贡献为 \(b_K^2/r_\nu^K\)。从而
\[
\operatorname{Tr}(\tau_K^2\sigma_K^{-1})
\le C\sum_{k<K}r_\nu^{-k}(k+1)^{-3/2}+C\,\frac{r_\nu^{-K}}{K}
\le C'\,\frac{r_\nu^{-K}}{K}.
\tag{4}
\]
和的第一项实际有 \(K^{-3/2}\) 的幂次，把 \(k<K/2\) 与 \(k\ge K/2\) 分开求和即可。这一步区分了低带行权重与旗标权重。由于 \(1-\mathsf F\le D/2\)，再与 #379 的未截位 \(C h(\lambda)\) 忠实度上界取小，得
\[
c\,w_{r_\nu}(\lambda,K)\le 1-\mathsf F(\eta_K,\sigma_K)
\le C\,w_{r_\nu}(\lambda,K).
\tag{5}
\]
未截位上界用于一位无位置噪声的热密度，是 #379 相干截尾证明的 \(\alpha=0\) 情形。式 (5) 下界来自 (3) 的单旗标及忠实度数据处理。因此在这个指标上，任意低带相干测量与适当一个高数旗标的效应只有常数差。该陈述指一位的**根忠实度亏损**。见 [忠实度及其与迹距离的比较](https://johnwatrous.com/wp-content/uploads/TQI.pdf#page=169)。

## 3. 原网格的联合上界：利用热种子夹住条件态

我们仍使用 #377 的相关 Gaussian 位移分解，进一步缩小位移方差，为条件密度取得同一数基下的上、下界。设 \(M=\int f\)。所用非负偶 \(f\) 在 \([0,1/2]\) 单调递减，故 \(\int x^2 f/M\le1/12\)（对均匀测度，\(x^2\) 与递减 \(f\) 的协方差非正）。于是 \(\widehat f(p)\ge M(1-p^2/24)/\sqrt{2\pi}\) 在 \(0\le p\le\sqrt{24}\)，由方差积分得
\[
v_f\ge (M^2/(2\pi))\,4,\qquad v_g\ge (M^2/(2\pi))\,24 .
\]
把这两个下界代入 #377 的归一化交叉块求和，
\[
\frac1\nu\sup_i\sum_{j\ne i}\|V_{ij}\|
 \le 2\sum_{\ell\ge1}(\ell/4+\ell^3/24)\,
       \frac{\cosh^2(\ell/2)}{e^{8\ell}-1}
 < \frac{91}{120\cdot2799}+\frac{63}{6\cdot10^6}<\frac1{3200}.
\tag{6}
\]
第一项用 \(\cosh^2(1/2)<13/10\) 和 \(e^8>2800\)。后续用 \(\cosh^2(\ell/2)\le e^\ell\) 及 \(\sum_{\ell\ge2}\ell^3 10^{-3\ell}<9\cdot10^{-6}\)。#377 的局域裕量 \(1-1/(2\nu)>1/870\) 保持。故取 \(\delta=\nu/3200\) 时 \(V_N-(\nu-\delta)I\) 正，且该选择覆盖原间距 \(8\) 的全部窗。

在这个分解中，给定相关 Gaussian 位移时，条件输入是独立的 \(\sigma_\alpha=D(\alpha)\Theta(n_*)D(\alpha)^*\)，\(n_*=n_\nu-\delta\)，每位有 \(\mathbb E|\alpha|^2=\delta\)。引入 \(n_-=n_*-\tfrac32\delta>0\) 和 \(n_+=n_*+16\delta\)。用热态的相干态表示比较三个复 Gaussian 密度。在任意位移 \(\alpha\)，配方得到算子序
\[
c_-(\alpha)\Theta(n_-)\ \le\ \sigma_\alpha\
\le\ c_+(\alpha)\Theta(n_+),\quad
c_-=\frac{n_-}{n_*}\exp\!\left(-\frac{2|\alpha|^2}{3\delta}\right),\quad
c_+=\frac{n_+}{n_*}\exp\!\left(\frac{|\alpha|^2}{16\delta}\right).
\tag{7}
\]
例如左侧是中心冷密度 \(e^{-|z|^2/n_-}/(\pi n_-)\) 与位移中温密度的逐点比值最小值，右侧取暖密度作分母的最大值。把密度乘相干态投影后积分保持序。联合位移仍保留原协方差。见 [热态的 Gaussian 相干态表示](https://etheses.whiterose.ac.uk/id/eprint/23774/1/thesis3.pdf#page=151)。

压带后，\(\sigma_{\alpha,K}^{-1}\le c_-^{-1}({\cal C}_{K-1}\Theta(n_-))^{-1}\)。同时
\({\cal C}_{K-1}(u\sigma_\alpha u)\le c_+\,{\cal C}_{K-1}(u\Theta(n_+)u)\)。沿用 (4) 的低带行与旗标分别估计：低带用 (2) 及条件输出平方小于自身，旗标则直接把其概率平方。得到
\[
\operatorname{Tr}(\tau_{\alpha,K}^2\sigma_{\alpha,K}^{-1})
 \le C\, c_-^{-1}c_+^2\,r_-^{-K}/K,\qquad r_-=\frac{n_-}{1+n_-}.
\tag{8}
\]
此处 \(c_+\ge1\)，可统一收进平方。位移平均的指数为
\(c_-^{-1}c_+^2=\text{常数}\cdot \exp[(19/24)|\alpha|^2/\delta]\)，其期望有限（指数因子的期望为 \(24/5\)）。于是每位的平均根忠实度亏损至多 \(C\lambda^2r_-^{-K}/K\)。再与 #379 的未截位界 \(C h(\lambda)\) 取小。该未截位估计对当前分解也适用：种子正温、位移二四阶矩有限，平均翻转态仍为 \(u\rho_\nu u\)。

每个条件根忠实度至少 \(1-\lambda_j/2\ge1/2\)。条件态的乘积、忠实度联合凹性及 Jensen 给联合输出的根忠实度下界 \(e^{-C U_N/2}\)（吸收固定常数），从而
\[
d_N \le 2\sqrt{1-\exp(-C U_N)}. \tag{9}
\]
对一般带宽，(8) 用单侧指数乘 `1/K` 取代 #377 的 \(r_*^{-2K}\) 谱最小值费用。\(U_N\) 是同一联合消费者的全前缀上界，计算时并未假设退位相互独立。

## 4. 联合必要性及其范围

在第 \(j\) 位使用 §2 的同一阈值 \(t_j\le K_j\)。令 \(s_j=\Delta_{t_j}^2/m_{t_j}\)。式 (3) 给 \(\sum_{j\le N}s_j\ge c V_N\)。在实际相关位移条件下，报告可局部读取且条件独立。按 #379 的 Gaussian 最大相关不等式，任一加权和的方差可用统一行和乘带权单点概率控制，保留稀有概率本身。取权重 \(\Delta_{t_j}/m_{t_j}\)，两套联合律的均值之差为 \(\sum s_j\)，两边方差都至多其固定倍数。因此 [#379 的中点判别](https://github.com/paynebrian713-stack/BRK/blob/722df841bb35adfe6cb4d7872c52132e4b7e2c83/research/bl01/bl01-historical-fact-logarithmic-noise-budget-20261209.md#4-必要性罕见高数事件的方差跟着实际概率走) 给
\[
d_N\ge2(1-C'/V_N)_+\qquad(V_N>0). \tag{10}
\]
这给出同一模型、同一带宽列的必要预算。所有旗标都在有限带输出上有本地投影实现。平方评分的原核对者仍只读当前标签位。

式 (9)–(10) 的剩余间隔可直接读成 \(r_-<r_\nu\) 的指数差。若带宽始终有界，两边预算都是平方和。如果带宽达到相应对数深度，两边都是 #379 的 \(h\) 和。居于两者之间时，单窗相干问题由 (5) 解决。多窗环境的严格问题是联合审计的指数能否上移到 \(r_\nu\)，或原浴的相关性会使联合最优区分超过边缘同阶预算。此稿不把单窗等阶性当成联合的结论。

这个指数间隔可冻结为一条明确的审计序列。设 \(a_\nu=-\log r_\nu,\ a_-=-\log r_-\)，取 \(1/(2a_-)<\xi<1/(2a_\nu)\)，令 \(\lambda_j=j^{-3/4}\)，\(K_j=\max(1,\lfloor\xi\log(ej)\rfloor)\)。则 \(V_\infty<\infty\) 而 \(U_N\to\infty\)：第一项的幂指数为 \(-3/2+a_\nu\xi<-1\)，第二种预算中参与取小的两项的幂指数都大于 \(-1\)，对数因子不足以使其可和。这条序列的实际联合极限可以进一步检验相关位移是否放大带内区分能力。

## 5. 证据、限制与后继

- 精确复算覆盖了缩小种子协方差余量的有理常数、Gaussian 密度比配方及其可积指数。带内非对易矩阵复算核对了二次迹消项和旗标平方项。另算术核对了 Bernoulli 忠实度夹界和对数阈值的选取。证明采用 #371/#377 的实际同一浴历史与理想局域控制。
- 这次证明的范围为指定振子因子及有限能带输出。完整 Type III 浴的精确条件仍待研究。理想可逆交接的有限 Weyl 实现、#162 的原未来探针和原 §5.4 命题 4 均保留。
- 后继检验可固定一个使 \(\sum w_{r_\nu}<\infty\) 而 \(\sum w_{r_-}=\infty\) 的带宽—噪声标尺，在原相关浴中检验联合条件系数的可操作性。该标尺能直接检验指数差来自估计还是联合读出。
- BRK 的 BL-01 状态、契约和前沿接口本轮未取得可用回执，暂无形式验收或独立同行复核。研究独立于 NS。
