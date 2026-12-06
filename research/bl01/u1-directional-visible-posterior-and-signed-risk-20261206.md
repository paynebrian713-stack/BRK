# BL-01｜定向 U(1) 浴的可见后验与阈值下全史风险

2026-12-06（Asia/Shanghai）。接手主线为 19dc0d96b8f770c668da14b7b8dcebc2a15dbfe6，提交基准为 0d919285c4f5d911ad52342584cd66a29347c68c。PR #286 区分了未读分支后的混合与实际预测遗忘。本轮回到原定向 \(U(1)\) 浴，从原未读激活的似然比二阶矩出发，将有符号旧相位界接到可见全史与后缀的平方风险。沿用原两只持久槽和固定评分。[未读分支与条件预测](https://github.com/paynebrian713-stack/BRK/blob/6dc282b49e5d94d8c32c03f62822111e51c599b7/research/bl01/unread-branches-rolling-qubit-risk-20261206.md) · [原定向全史比较](https://github.com/paynebrian713-stack/BRK/blob/950c65ced62e60a8af405abef60eeb6a499b16ec/research/bl01/u1-directional-full-history-risk-20261206.md)

## 1. 同一实际协议与所证风险

沿用零荷热态、\(\beta=2\pi,\nu=1/2,N=24\) 和原交错调和 Weyl 脉冲。去交错后，\(W_i\) 为原中心单位方差高斯谱，\(Y_i=\pm1\) 为实际可见读出，\(Z_i\) 为当窗读出后独立产生的 Bernoulli\((p)\) 旗标，\(L_i=Z_iY_i\)。对负窗置 \(L_i=0\)。固定 \(\alpha>0\)、\(0<p<1\) 和有限 \(M\)，原真实读出均值为 \(\psi(W_i+h_i)\)，其中 \(\psi=\psi_{24}\)、\(|\psi|,|\psi'|\le\nu\)，

\[
 h_i=-\alpha\sum_{\ell=1}^M L_{i-\ell}/\ell .
\]

用 \(\mathcal H_t=\sigma(Y_0,\ldots,Y_{t-1})\)、\(\mathcal W_{t,m}=\sigma(Y_{t-m},\ldots,Y_{t-1})\) 定义

\[
 \Delta_{t,m}=R^*(\mathcal W_{t,m})-R^*(\mathcal H_t)
 =\big\|\mathbb E[Y_t\mid\mathcal H_t]-\mathbb E[Y_t\mid\mathcal W_{t,m}]\big\|_2^2 .
\]

两项风险用同一实际 \(Y_t\) 评分。[原实际顺序律](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L5) · [零荷热态的 Weyl 公式](https://arxiv.org/html/1109.2064v3#S4.SS2)

**阈值下的统一界。** 令 \(G\sim N(0,1)\)、\(g(x)=\mathbb E\psi(x+G)\)、\(c=g'(0)>1/4\)，以及

\[
 \begin{gathered}
 K=\lceil1/p\rceil,\qquad
 \mathsf H_K=\sum_{\ell=1}^K1/\ell,\qquad
 \Lambda=\alpha p\sum_{K<\ell\le M}1/\ell,\qquad
 B_*^{-1}=\sup_{x\ne0}(-g(x)/x)_+,\qquad \delta=1-\Lambda/B_*,\\
 \gamma=\alpha pc,\qquad
 \omega=120\gamma+\gamma\mathsf H_K+
 \frac{\gamma\mathsf H_K(2+60\gamma)^2}{1-\gamma\mathsf H_K(2+60\gamma)},\\
 C_\alpha=10\alpha+2\alpha^2+8,\qquad
 \Xi=\left(\alpha e^{\alpha^2/3}+\frac{18C_\alpha}{\delta}\right)p\mathsf H_K .
 \end{gathered}
\]

原解析界给 \(15<B_*<16\)。假定 \(p\le1/2,\ \gamma\le1/120\)，\(\omega\) 的分母为正，且 \(\delta>0,\ \omega\le\delta/24\)。则对任意有限评分窗 \(t\ge m\ge1\)，

\[
 \boxed{\displaystyle
 \sqrt{\Delta_{t,m}}\ \le\ \frac{3^{-m}}{30}+\frac25\Xi .}
\tag{1}
\]

对每个固定 \(0<B<B_*\)，同一个充分小的正 \(p\) 覆盖所有 \(\Lambda\le B\) 的有限截断与任意有限轮，且 \(\Xi=O_{\alpha,B}(p\log(1/p))\)。例如所有 \(M\le\lfloor K e^{B/(\alpha p)}\rfloor\) 均在此范围。第一项随保留位数衰减，第二项是本证明在固定正 \(p\) 下的统一剩余预算。第 5 节给出沿用原四项固定表的严格风险及显式参数。[原有符号相位阈值](https://github.com/paynebrian713-stack/BRK/blob/b415ad171ebb68d35cc58e7350ad756355e452fa/research/bl01/u1-directional-signed-mass-threshold-20261206.md)

## 2. 一枚未读旗标的后验二阶矩

这一节对任意有限 \(M\)、任意 \(0<p<1\) 成立。固定要检验的窗 \(j<t\)，先给定共同谱 \(W_{0:t}\) 和其余旗标 \(Z_{[0,t-1]\setminus\{j\}}\)。给定这些外生变量，\(Z_j\) 的先验仍为 \(p\)。比较 \(Z_j=0,1\) 下的两个可见字串律 \(P_0,P_1\)。在同一给定字串前缀上，后续的那些载体由符号和已固定的旗标确定，所以第 \(i\) 窗的输入差恰为 \(-\alpha Y_j/(i-j)\) 当 \(1\le i-j\le M\)，其余窗为零。这里的两个假设只用于计算实际后验。

令 \(\mu_0,\mu_1\) 为两假设在一窗的二值条件均值。单窗似然比增量的条件二阶矩为

\[
 \sum_{y=\pm1}\frac{P_1(y\mid Y_{<i})^2}{P_0(y\mid Y_{<i})}
 =1+\frac{(\mu_1-\mu_0)^2}{1-\mu_0^2}
 \le 1+\frac{\alpha^2}{3(i-j)^2}
\]

在受影响的窗成立，其余窗该矩为 1。逐窗对 \(P_0\) 条件化，整个似然比 \(D=dP_1/dP_0\) 满足 \(\mathbb E_0D^2\le\exp(2\alpha^2/3)\)，用到了 \(\sum_{\ell\ge1}\ell^{-2}\le2\)。写 \(Q=pD/(1-p+pD)\) 为在这一揭示下的后验活跃概率。对实际混合律 \(P\)，

\[
 \mathbb E_P(Q-p)^2
  =p^2(1-p)^2\mathbb E_0\frac{(D-1)^2}{1-p+pD}
  \le p^2(1-p)(e^{2\alpha^2/3}-1).
\tag{2}
\]

积分掉外生变量，再取条件期望，任一仅含上述可见结果与部分揭示量且未给出 \(Z_j\) 的信息 \(\mathcal A\) 均满足

\[
 \|\mathbb E[Z_j\mid\mathcal A]\|_2\le p\,e^{\alpha^2/3}.
\tag{3}
\]

特别地可以取实际全史或后缀。若 \(1\le R<t-1-j\)，在同一外生揭示下从读到 \(j+R\) 窗再读到 \(t-1\) 窗，设两次后验为 \(Q_R,Q_{\rm end}\)。同一证明从当前先验 \(Q_R\) 继续，只支付 \(\sum_{\ell>R}\ell^{-2}\le1/R\)，给
\(\mathbb E[(Q_{\rm end}-Q_R)^2]\le p^2e^{2\alpha^2/3}(e^{\alpha^2/(3R)}-1)\) 当 \(R\ge1\)。该后续更新界使用上述外生揭示。(3) 是在实际可见律上使用的结论。逐配置的似然比可随 \(M\) 发散，(2) 控制的是实际平均。[原逐配置反例](https://github.com/paynebrian713-stack/BRK/blob/950c65ced62e60a8af405abef60eeb6a499b16ec/research/bl01/u1-directional-full-history-risk-20261206.md#L158)

## 3. 从相移的条件均方到可见报告

对 \(R\ge1\) 写 \(x_i^{(R)}=-\alpha\sum_{R<\ell\le M}L_{i-\ell}/\ell\)、\(\mathsf H_R=\sum_{\ell=1}^R1/\ell\)。先保留一般尾部预算 \(U_{R,t}=\max_{0\le i\le t}\|x_i^{(R)}\|_2\)。短段由 \(|L_i|=Z_i\) 和 (3) 支付，旧段由条件期望收缩支付。因此

\[
 \max_{i\le t}\big\|\mathbb E[|h_i|\mid\mathcal H_t]\big\|_2
 \le \alpha p e^{\alpha^2/3}\mathsf H_R+U_{R,t}.
\tag{4}
\]

令 \(g_t^P(Y_{<t})=\mathbb E_P[Y_t\mid\mathcal H_t]\)，\(g_t^0(y)\) 是原无脉冲律在同一个字串 \(y\) 上的全史报告。给定可见字串和全部旗标，每个 \(h_i\) 已确定。共同谱的后验在原高斯谱上乘以各 \(\ell_{y_i}(W_i+h_i)=1+y_i\psi(W_i+h_i)\)，\(i<t\)。为比较报告，暂将这些因子的相移置零，目标响应也由 \(\psi(W_t+h_t)\) 改为 \(\psi(W_t)\)。两种后验的高斯基准和观测字串相同。

记 \(A_{ij}=|\operatorname{Cov}(W_i,W_j)|\) 对 \(i\ne j\)，对角为零，\(B_\Sigma=A(I-A)^{-1}\)，\(P_\Sigma=A(I-\tfrac52 A)^{-1}\)。原热谱界给 \(\|A\|_\infty\le7/48\) 和 \(\|P_\Sigma\|_\infty\le14/61\)。原单坐标估计给条件高斯均值变化的 \(W_1\) 系数 \(3/2\) 以及同一读出因子相移变化的系数 \(3/4\)。后者由 1-Lipschitz 测试量与 \((\log\ell_y)'\) 的协方差给出，绝对值至多 \((3/5)\sqrt{3/2}<3/4\)。对两个有限高斯后验取使总 \(W_1\) 代价最小的耦合，固定其余坐标并重耦合一处，得到逐坐标距离向量
\(d\le\tfrac32 B_\Sigma d+\tfrac34 |h|_{<t}\)。目标站无读出因子，条件高斯平均后的响应 Lipschitz 常数小于 \(1/3\)。迭代并用 \(B_\Sigma(I-\tfrac32 B_\Sigma)^{-1}=P_\Sigma\)，在给定字串及旗标时有报告差上界

\[
 \frac13|h_t|+\frac14(P_\Sigma |h|_{<t})_t .
\]

用实际旗标后验求平均，再取 \(L^2(P)\)，由 (4) 及 \(1/3+(14/61)/4<2/5\) 得

\[
 \|g_t^P(Y_{<t})-g_t^0(Y_{<t})\|_2
 \le \tfrac25(\alpha p e^{\alpha^2/3}\mathsf H_R+U_{R,t}) .
\tag{5}
\]

这是同一实际字串上的函数比较。无脉冲全史报告与无脉冲后缀报告在每个字串上相差至多 \(3^{-m}/30\)。真实后缀最优报告是 \(g_t^P\) 的最佳后缀平方近似，可用无脉冲后缀报告作为候选。结合 (5) 给 (1) 右侧的形式，其中暂用 (4) 的预算代替 \(\Xi\)。[原高斯单坐标与热谱尾界](https://github.com/paynebrian713-stack/BRK/blob/48c88c51f533e3c9511b5215f611ac5a46f89f1c/research/bl01/u1-full-observed-history-risk-20261206.md#L35) · [有相移因子的原单站比较](https://github.com/paynebrian713-stack/BRK/blob/950c65ced62e60a8af405abef60eeb6a499b16ec/research/bl01/u1-directional-full-history-risk-20261206.md#L87) · [Dobrushin 比较背景](https://arxiv.org/abs/1308.4117)

## 4. 用较长的滞后切分支付旧相位

现在取 \(R=K=\lceil1/p\rceil\)，\(x_i=x_i^{(K)}\)。记 \(a_\ell=\mathbf1_{\{K<\ell\le M\}}/\ell\)，\(a_{\rm rec,\ell}=\mathbf1_{\{1\le\ell\le\min(K,M)\}}/\ell\)，\(r_i=h_i-x_i\)。当 \(M\le K\) 时 \(x=0\)。对一般 \(M\)，用原有符号核

\[
 q=\frac{\gamma a}{1+\gamma a},\qquad k=q/\gamma,\qquad
 \|q\|_1\le\frac{c\Lambda}{1+c\Lambda}+\omega .
\]

最后一个界所用的代数关系不依赖 \(K\) 的选取。令 \(q_M=\gamma A_M/(1+\gamma A_M)\)，其中 \(A_M=a+a_{\rm rec}\)。它的前 \(M\) 个系数非负，高阶绝对尾至多 \(60\gamma\)。故 \(\|q_M\|_1-q_M(1)\le120\gamma\)。取 \(S_M=1-q_M\)，\(\|S_M\|_1\le2+60\gamma\)。由
\(q-q_M=-\gamma a_{\rm rec} S_M^2(1-\gamma a_{\rm rec}S_M)^{-1}\)
及 \(|q_M(1)-q(1)|\le\gamma\mathsf H_K\) 就得所列 \(\omega\)。在本轮条件下 \(\omega\le1\)，于是 \(\alpha p\|k\|_1\le8\)，且 \(k=(1-q)*a\) 给 \(\|k\|_2\le3/\sqrt K\)。[原全核的负尾支付](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L17) · [原符号总量不等式](https://github.com/paynebrian713-stack/BRK/blob/b415ad171ebb68d35cc58e7350ad756355e452fa/research/bl01/u1-directional-signed-mass-threshold-20261206.md#L43)

在同一实际律上用 \(W_i=\sum_{\ell\ge0}t_\ell G_{i-\ell}\) 的原因果表示，\(G_j\) 双边独立标准高斯，\(\sum_{\ell\ge0}2^\ell|t_\ell|\le\sqrt2\)。令 \(\mathcal G_j\) 含截至 \(j\) 的创新和非负窗辅助量，\(x_i\) 对 \(\mathcal G_{i-K-1}\) 可测。精确分解

\[
 \begin{aligned}
 \xi_i&=L_i-p\psi(W_i+h_i),\\
 A_i'&=\psi(W_i+x_i)-\mathbb E[\psi(W_i+x_i)\mid\mathcal G_{i-K-1}],\\
 D_i'&=\mathbb E[\psi(W_i+x_i)\mid\mathcal G_{i-K-1}]-g(x_i),\\
 E_i'&=\psi(W_i+x_i+r_i)-\psi(W_i+x_i),\\
 L_i&=p g(x_i)+\zeta_i,\qquad \zeta_i=\xi_i+p(A_i'+D_i'+E_i').
 \end{aligned}
\]

逐项控制 \(\alpha(k*\zeta)_i\) 的 \(L^2\) 范数。

- 给定完整热谱，\(\xi_i\) 是条件方差至多 \(p\) 的鞅差，故第一项至多 \(\alpha\sqrt p\|k\|_2\le3\alpha p\)。
- \(A'_i\) 的 \(L^2\) 范数至多 \(\nu\)，不同窗间距大于 \(K\) 时正交。故带权二阶范数至多 \(\nu\sqrt{2K+1}\|w\|_2\)。取本窗滤波权重 \(\alpha p k\)，贡献不超过 \(3\alpha p\)。
- 延迟条件高斯均值的方差至多 \(2^{-2K}\)，新高斯方差与 1 的差也至多此值。同一标准高斯量耦合给 \(\|D'_i\|_2\le\nu(2^{-K}+2^{-2K})\le2^{-K}\)，经滤波至多 \(8p\)，这里 \(2^{-K}\le p\)。
- \(|E_i'|\le\nu\alpha(a_{\rm rec}*Z)_i\)，故滤波后绝对值至多 \(\nu\alpha^2p(|k|*a_{\rm rec}*Z)_i\)。用原独立旗标的均值和加权方差，得到其 \(L^2\) 范数至多
  \(\nu\alpha^2p(p\|k\|_1\mathsf H_K+\sqrt p\|k\|_2\mathsf H_K)
  \le (4\alpha+\tfrac32\alpha^2p)p\mathsf H_K\)。

因此 \(\max_{i\le t}\|\alpha(k*\zeta)_i\|_2\le C_\alpha p\mathsf H_K\)。此时短段成本 \(p\mathsf H_K\) 进入误差。它容许 \(K\) 取到 \(1/p\) 的尺度，而早窗鞅项由 \(\sqrt{p/K}\) 降到 \(O(p)\)。[原因果热谱因子与延迟分解](https://github.com/paynebrian713-stack/BRK/blob/45f83a6fd231becfb62019074192d08af097f8bb/research/bl01/u1-directional-sustained-nonzero-phase-20261206.md#L101)

从 \(x=-\alpha a*L\) 得到实际恒等式

\[
 x=-\alpha k*\zeta+q*T(x),\qquad T(x)=x-g(x)/c .
 \tag{6}
\]

由原负割线 \(-B_*^{-1}\le g(x)/x\le\nu<2c\)，有 \(|T(x)|\le L_*|x|\)，\(L_*=1+1/(B_*c)<4/3\)。有符号质量给出

\[
 1-L_*\frac{c\Lambda}{1+c\Lambda}=\frac{\delta}{1+c\Lambda}\ge\frac{\delta}{9}.
\]

因为 \(L_*\omega\le\delta/18\)，取有限前缀上最大的 \(\|x_i\|_2\) 并吸收 (6) 的后一项，得到

\[
 U_{K,t}\le\frac{18 C_\alpha}{\delta}\,p\mathsf H_K .
\tag{7}
\]

将 (7) 代入 (4)–(5) 即得 (1)。对固定 \(B<B_*\)，正余量 \(\delta\ge1-B/B_*\) 及 \(p\mathsf H_K\to0\) 保证条件对同一个 \(p\) 下的全部指定截断统一成立。用调和和积分界 \(\sum_{K<\ell\le M}1/\ell\le\log(M/K)\) 覆盖 \(M>K\) 的显式范围。[原负割线吸收](https://github.com/paynebrian713-stack/BRK/blob/b415ad171ebb68d35cc58e7350ad756355e452fa/research/bl01/u1-directional-signed-mass-threshold-20261206.md#L93)

## 5. 原四项固定表及严格删旧损失

现在用原物理标签，即在评分与输入上乘回确定的窗号符号。用 PR #281 的固定四项表 \(\widehat f\)，名义最近四窗上，它相对三位最优报告的超额风险 \(C_4<3/250000\)。用同一共同谱及同一逐窗均匀量，比较原定向与无脉冲读出。每窗的分歧概率至多 \(\nu\,\mathbb E|h_i|/2\)，所以最近四输出的 TV 至多 \(\Xi\)，由 (4) 和 (7) 给出。平方损失在 \([0,4]\)，固定表风险及同一报告类的最优风险各支付 \(4\,{\rm TV}\)。再用 (1) 对实际三位相对全史的比较，得到

\[
 \begin{aligned}
 R_P(\widehat f)-R_P^*(\mathcal H_t)
 &\le C_4+8\Xi+(1/810+(2/5)\Xi)^2 .
 \end{aligned}
\tag{8}
\]

令 \(A=Y^{\rm phys}_{t-3}\)，\(\widehat g_{2,P}\) 是实际最近两位最优报告。Cauchy–Schwarz 给
\(\Delta_{t,2}\ge|\mathbb E_P[A(Y_t^{\rm phys}-\widehat g_{2,P})]|^2\)。
原三位见证在无脉冲律下的绝对值大于 \(|r_3^0|\)，\(r_3^0\) 为原滞后三的输出相关。同一四窗 TV 迁移此见证至多支付 \(8\Xi\)，其中固定的有符号残差支付 \(4\,{\rm TV}\)，真实两位条件均值变化在实际两位边缘上的 \(L^1\) 差也至多 \(4\,{\rm TV}\)。后一个不等式来自分别比较有符号的评分质量及两位输入质量。故

\[
 \Delta_{t,2}\ge (|r_3^0|-8\Xi)_+^2 .
 \tag{9}
\]

原解析相关下界 \(|\rho_3|>1/(512\cdot3^7)\)、有限响应误差 \(2^{-49}/3\) 和理想正弦相关公式给 \(|r_3^0|>1/14000000\)。若 \(\Xi\le5\cdot10^{-9}\)，则 (8) 严格小于 \(1/72900\)，(9) 严格为正。两条不等式在 \(t\ge3\) 的每窗适用，任意 \(n\) 个评分窗的累计期望超额风险至多 \(n/72900\)。[原固定表和区间端点](https://github.com/paynebrian713-stack/BRK/blob/71306ce184eb218d935b53657d2ee59699bd6220/research/brk/u1-four-window-interval-20261206/README.md#4-同律删旧与四项实际报告) · [原严格三位见证](https://github.com/paynebrian713-stack/BRK/blob/48c88c51f533e3c9511b5215f611ac5a46f89f1c/research/bl01/u1-full-observed-history-risk-20261206.md#L84)

一个可代入的统一参数是 \(\alpha=1,\ p=10^{-15},\ \Lambda\le15\)。原阈值夹逼中 \(B_*^{-1}<(38/125)(109/500)+2^{-49}/9\)，故 \(\delta>1/200\)。\(K=10^{15}\)、\(\mathsf H_K<41\)，由 \(\gamma\le p/2\) 可核对 \(\omega\le(120+19\mathsf H_K)\gamma<\delta/24\)。又 \(e^{1/3}<3/2\)，所以 \(\Xi<(3/2+72000)\cdot41p<5\cdot10^{-9}\)。同一个 \(p\) 可取任何有限 \(M\le\lfloor K e^{15/p}\rfloor\)。物理脉冲覆盖范围仍按每个所取的 \(M\) 供给。

## 6. 证据、资源与下一项

本轮的主要界在实际可见律上估计均方风险。第 2 节区分了某个固定暗分支的逐配置赔率、它在可见律上的二阶矩，以及在辅助揭示下后续新读出的更新幅度。第 4 节支付的是实际旧相位的均方。第 5 节的无脉冲律仅供固定报告和局部参考比较，最终两端都在原定向协议上评分。

装置仍在同一浴上先报告再擦写，完成 \(L\ge2\) 窗有两只持久槽和 \(L-2\) 次复位及旧态丢弃。每窗原读出积分范数至多 \(\pi/12\)。激活辅助位在每窗另供，定向脉冲的积分生成元范数至多 \(\arcsin\sqrt p\)，其物理支撑仍覆盖后续 \(M\) 窗。时钟、固定查表和不可回流的丢弃端沿用原协议。\(K\)、热谱和旗标后验都是证明量。

内部有理复算以 \(x/[2(1+|x|)]\) 为响应，在两组确定谱、两个 \(\alpha\) 与 \(M=1,3,6\) 的五窗诊断中，枚举 960 对单旗标条件律、30720 个 Bayes 单元、1152 项较晚更新和 60 个只读可见结果的后验二阶矩。另核对 32 个后缀投影风险、8 个短长相移组合、36 个有符号核算例，以及 \(\alpha=1,B=15,p=10^{-15}\) 的有理余量。有限复算用于检查代数和实际条件化。原 \(U(1)\) 保证来自以上解析证明。

BRK 接口未开放 BL-01 契约与前沿，独立形式验收及物理实测待完成。固定正强度下，(1) 对 \(m\) 增大仍留一项 \(\Xi\)。下一项可将同一实际律上的报告扰动在两个条件投影之间进一步消去，或检验超过 \(B_*\) 后的平稳后缀风险。原全截断平稳风险及原稿 §5.4 各保留其证明义务。
