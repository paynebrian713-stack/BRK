# BL-01｜指数延迟下的实际漂移与截断尺度方差

2026-12-06（Asia/Shanghai）。接手及提交基准为 d474cd3750c35d33caaccca4261da6c86e196839。承接 #299 对移动截断边缘的可见方差判据。把延迟中心化的涨落按逐窗创新重排，只在短反馈核上使用绝对传播。在另一个条件均值比较中保留真实进入块的边缘相位，再与长反馈的有符号扇区估计接合。得到同一实际浴上指数尺度的旧相位与条件漂移上界，并将其用于原平方风险。[#299 原载体方差与可见判据](https://github.com/paynebrian713-stack/BRK/blob/18e3881b6df83002b982db235ea4ed631d7b17ef/research/bl01/u1-directional-edge-variance-mean-square-cover-20261206.md)

## 1. 对象与定理

沿用原零荷 \(U(1)\) 热浴、\(\beta=2\pi,\nu=1/2\)、参数 24 的有限读出及谐和定向脉冲。去交错后 \(Y_i\in\{\pm1\}\)、\(L_i=Z_iY_i\)，每窗读出后独立给 \(Z_i\sim\operatorname{Bernoulli}(p)\)。实际读出均值为 \(\psi(W_i+h_i)\)，其中 \(h_i=-\alpha\sum_{\ell=1}^M L_{i-\ell}/\ell\)。\(\psi\) 为奇，\(|\psi|,|\psi'|\le\nu\)，且 \(\|\psi''\|_\infty<\infty\)。令 \(g(u)=\mathbb E\psi(u+G)\)（\(G\) 标准高斯），\(c=g'(0)>1/4\)，\(B_*^{-1}=\sup_{u\ne0}(-g(u)/u)_+\)。设 \(\mathsf H_K=\sum_{\ell=1}^K1/\ell\)、\(K_0=\lceil1/p\rceil\) 和 \(\Lambda_0=\alpha p\sum_{K_0<\ell\le M}1/\ell\)。

固定 \(\alpha>0\)、\(0<B<B_*\)。存在 \(p_0,b_0,C>0\)，只依赖 \(\alpha,B\) 与已定仪器，使对任意 \(0<p\le p_0\)、所有有限 \(M\) 满足 \(\Lambda_0\le B\)，以及每个整数 \(K\ge K_0\) 满足 \(b=\alpha p\mathsf H_K\le b_0\)，以下结论成立。用 \(\mathcal G_j\) 表示截至 \(j\) 的原驱动信息，定义

\[
 x_i=-\alpha\sum_{K<\ell\le M}L_{i-\ell}/\ell,\qquad
 D_i^K=\mathbb E[\psi(W_i+h_i)\mid\mathcal G_{i-K-1}]-g(x_i).
\]

在普通启动的全部非负窗及原双边平稳律中，统一有

\[
 \boxed{\displaystyle
 \sup_i(\|x_i\|_2+\|D_i^K\|_2)\le C\sqrt{p/K},\qquad
 \mathbb E\left|\sum_i w_iL_i\right|^2
       \le C p\|w\|_2^2+C\,\frac{p^3}{K}\|w\|_1^2 .}
\tag{1}
\]

第二项适用于任意确定有限实权重 \(w\)。普通启动约定负窗载体为零。因此 \(r\) 窗的实际载体在 \(r\le K/p^2\) 内有 \(O_{\alpha,B}(pr)\) 的块方差，允许 \(M\) 远超过 \(K\)。取 \(\kappa>0\) 足够小并缩小 \(p_0\)，可统一取 \(K=\lceil e^{\kappa/p}\rceil\)。

在平稳律中对任意 \(2\le N\le M\)，用 #299 的 \(\rho(0)=0\)、\(\rho(t)=\min(t^2,t^{-2})\)（\(t>0\)）和原实际可见读出谱 \(\sigma_Y\)，得到

\[
 \boxed{\displaystyle
  p^2\int_{-\pi}^{\pi}\rho(N|\theta|)\,d\sigma_Y(\theta)
  \le C\left(\frac{p}{N}+\frac{p^3}{K}\right).}
\tag{2}
\]

这在 \(N|\theta|\) 保持于任意固定紧正区间时给实际可见频带质量上界。截断边缘的全量统一预算仍需控制在 \(N\) 与 \(M\) 同阶、且 \(N/K\) 足够大时的剩余项。

令 \(n=m+1,\ N=\min(n,M)\)。对原平稳逐窗删旧平方风险，以及普通启动在任意连续 \(n\) 窗的平均删旧平方风险，二者分别由下式控制

\[
 \boxed{\displaystyle
 \frac{C}{n}\left[(1+\log N)^3
                   +p K^{-1/3}\frac{N}{M^{2/3}}\right].}
\tag{3}
\]

特别地，存在 \(0<\eta<1\) 只依赖固定的 \(\alpha,B\)，用指数 \(K\) 后对整个上述阈下参数族取上确界，可用 \(C n^{-(2+\eta)/3}/(1+\log n)\)。这是平稳逐窗和普通启动块平均的界。普通启动逐窗还需原同驱动静默项。\(m\) 是平方风险比较中的可见后缀长度，实际读出由原两位装置生成。[原阈下负割线](https://github.com/paynebrian713-stack/BRK/blob/b415ad171ebb68d35cc58e7350ad756355e452fa/research/bl01/u1-directional-signed-mass-threshold-20261206.md#L93) · [原评分与块平均含义](https://github.com/paynebrian713-stack/BRK/blob/18e3881b6df83002b982db235ea4ed631d7b17ef/research/bl01/u1-directional-edge-variance-mean-square-cover-20261206.md#L5)

## 2. 延迟涨落只沿近期反馈传播

按原因果热谱因子写 \(W_i=\sum_{s\ge0}t_s G_{i-s}\)，\(G_s\) 为双边独立标准高斯，\(\sum_s 2^s|t_s|\le\sqrt2\)。取 \(\mathcal G_j=\sigma(G_s,U_s,Z_s:s\le j)\)，\(U_s\) 为原逐窗生成读出的独立均匀量。热谱因子是因果绝对可和级数的指数，其逆由指数取负号得到，也因果绝对可和。因此 \(G_{s\le j}\) 由 \(W_{s\le j}\) 恢复，\(\mathcal G_j\) 与原切口驱动的信息一致至零测集。普通启动可给负窗添独立辅助量，实际负窗载体仍置零。[原因果热谱构造](https://github.com/paynebrian713-stack/BRK/blob/18ca2a3065a1cd3a8d319ecb9fff02a845caedda/research/bl01/u1-directional-drift-thermal-innovations-20261206.md#L40) · [原加权热谱尾](https://github.com/paynebrian713-stack/BRK/blob/d698dc38ee83d8b4ac7814ec0f6f8e8083353002/research/bl01/u1-directional-visible-posterior-and-signed-risk-20261206.md#L121)

记 \(H_i=\psi(W_i+h_i)\)，\(a^s_\ell=\ell^{-1}\mathbf1_{1\le\ell\le\min(K,M)}\)，\(a^o_\ell=\ell^{-1}\mathbf1_{K<\ell\le M}\)。令

\[
 F=\sum_{r\ge0}(\nu\alpha p\,a^s)^{*r},\qquad
 \tau=\nu\alpha p\|a^s\|_1\le\nu b\le\tfrac12 .
\]

这是非负因果传播核，\(\|F\|_1\le2\)。用

\[
 A_i^K=H_i-\mathbb E[H_i\mid\mathcal G_{i-K-1}],\quad
 \xi_i=L_i-pH_i,\quad V_i^K=\xi_i+pA_i^K .
\]

本节证明对确定有限权重 \(w\) 有

\[
 \Big\|\sum_iw_i V_i^K\Big\|_2\le C\sqrt p\,\|w\|_2 .
\tag{4}
\]

令 \(P_u H_i=\mathbb E[H_i\mid\mathcal G_u]-\mathbb E[H_i\mid\mathcal G_{u-1}]\)。在 \(A_i^K=\sum_{u=i-K}^i P_uH_i\) 的每一项中，将第 \(u\) 窗驱动独立重抽一次，用星号记比较轨迹。对所有 \(u\le j\le i\)，\(x_j\) 至多依赖 \(i-K-1<u\) 的过去，故整个有效比较区间内的长滞后相位相同。这让重抽影响只经过长度 \(K\) 的近期递推，尽管原物理截断可以远大于 \(K\)。

给定两条完整热谱及截至 \(u\) 的辅助量（含 \(u\) 窗副本），未来共用独立 \(U,Z\)。写 \(t_j^+=|t_j|\mathbf1_{j\ge1}\) 及 \(\Delta G=G_u-G_u^*\)。对 \(u<j\le i\)，共同均匀量下的期望读出差等于两个二值均值之差的绝对值。再用共同新旗标，得条件期望载体差 \(d_{j-u}\) 满足 \(d_{j-u}\le\nu p(|t_{j-u}\Delta G|+\alpha(a^s*d)_{j-u})\)，初值 \(d_0=|L_u-L_u^*|\)。这给

\[
 d_\ell\le F_\ell |L_u-L_u^*|+p\nu(F*t^+)_\ell|\Delta G| .
\]

普通启动在负窗的 \(d\) 取零，同一非负包络仍适用。把该式用于 \(H_i-H_i^*\)，再用 \(P_uH_i=\mathbb E[H_i-H_i^*\mid\mathcal G_u]\)，有一个只依赖滞后的非负包络 \(\|P_uH_i\|_2\le b_{i-u}'\)，可取

\[
 b_\ell'= \sqrt2 \nu|t_\ell|
        +\alpha\nu\big(a^s*F*(2\sqrt p\,\delta_0+\sqrt2 p\nu t^+)\big)_\ell .
\]

这里 \(\|\Delta G\|_2=\sqrt2\)，\(\|L_u-L_u^*\|_2\le2\sqrt p\)。后者只用到两边的原单窗平方为旗标。于是 \(\|b'\|_1\le C(1+p^{-1/2}\tau)\le C p^{-1/2}\)。在 \(\sum_i w_iA_i^K\) 中按 \(u\) 重排，\(P_u\) 给正交鞅差，三角不等式和离散 Young 界给 \(\|\sum_iw_i A_i^K\|_2\le C p^{-1/2}\|w\|_2\)。给定完整共同热谱，\(\xi_i\) 是条件方差至多 \(p\) 的鞅差。两项合得 (4)。[重抽创新与鞅投影背景](https://pmc.ncbi.nlm.nih.gov/articles/PMC1242319/)

## 3. 实际进入块的边缘相位可以吸收

恒等式 \(L_i=V_i^K+p(g(x_i)+D_i^K)\) 由定义给出。先记 \(X=\sup_i\|x_i\|_2\)、\(D=\sup_i\|D_i^K\|_2\)。普通启动可在任意有限前缀取这两个上确界。平稳律用单窗范数。

固定目标 \(i\)，在 \(a=i-K\) 切开。块内 \(j=a,\ldots,i\) 的 \(x_j\) 都由 \(\mathcal G_{a-1}\) 知道。短段历史的真实进入相位是

\[
 b_{a+d}=-\alpha\sum_{d<\ell\le\min(K,M)}\frac{L_{a+d-\ell}}{\ell}
 \quad(0\le d\le K).
\]

把 \(L=V^K+p(g(x)+D^K)\) 代入并用 (4)，首项的权重平方和至多 \(C_\alpha/(d+1)\)，其余权重绝对和至多 \(\alpha\mathsf H_K\)。故

\[
 \|b_{a+d}\|_2\le C_\alpha\sqrt{\frac p{d+1}}+b(\nu X+D).
\tag{5}
\]

为比较给定 \(\mathcal G_{a-1}\) 的响应均值，构造一个保持同一冻结 \(x_{a:i}\) 的近期递推。它在比较律中取零短段历史，并将 \(a\) 前的高斯创新用独立副本替换。参考热谱由该副本和两律共用的新创新拼成，仍是原热谱，且参考热谱的本块边缘独立于 \(\mathcal G_{a-1}\)。记这一参考中目标响应均值为 \(\Phi_i(x)\)。真实进入相位及被替换的旧热谱仍作为输入差逐项计量。

对实际过程与比较过程共用新 \(U,Z\)，同 §2 的绝对近期递推给目标响应差的包络

\[
 \left\|\mathbb E[H_i\mid\mathcal G_{a-1}]-\Phi_i(x)\right\|_2
 \le \nu\sum_{d=0}^K F_{K-d}\left(\|b_{a+d}\|_2+C2^{-d}\right).
\tag{6}
\]

热谱项来自替换旧高斯创新后的 \(L^2\) 差。有限近期递推的核还满足 \(F_\ell\le C_\alpha p/\ell\) 对 \(\ell\ge1\)。确实，\(r\) 个正滞后之和为 \(\ell\) 时至少一个滞后不小于 \(\ell/r\)。指定那一项后分别求和其余权重，得 \(((a^s)^{*r})_\ell\le r^2 \mathsf H_K^{r-1}/\ell\)。乘上 \((\nu\alpha p)^r\) 求和，使用 \(\tau\le1/2\)。据此在 \(d<K/2\) 使用 \(F_{K-d}\le C_\alpha p/K\)，在 \(d\ge K/2\) 使用 \(\|F\|_1\le2\)，有

\[
 \sum_{d=0}^K F_{K-d}\sqrt{p/(d+1)}\le C_\alpha\sqrt{p/K},
 \qquad
 \sum_{d=0}^K F_{K-d}2^{-d}\le C_\alpha\sqrt{p/K}.
\]

第二式用到 \(K\ge1/p\)，因 \(2^{-K/2}\le C/K\) 且 \(p/K\le\sqrt{p/K}\)。普通启动若 \(a<0\)，比较递推也只在实际非负窗开始，所有负窗载体为零，非负包络 (6) 仍覆盖其和。

还需比较 \(\Phi_i(x)\) 与 \(g(x_i)\)。在零短历史的参考律上，再以同一个参考热谱、旗标和均匀量比较冻结向量 \(x\) 与全零向量。若 \(\hat r_i^0\) 是零向量参考的近期位移，\(\mathbb E|\hat r_i^0|\le\alpha p\mathsf H_K=b\)，且 \(\mathbb E[\psi(W_i^{\mathrm{ref}}+\hat r_i^0)-\psi(W_i^{\mathrm{ref}})]=0\) 由整体反号对称性。用混合差把零向量的目标输入平移 \(x_i\)，费用至多 \(\|\psi''\|_\infty b |x_i|\)。这时把 \(\hat r_i^0\) 换成向量 \(x\) 所生成的近期位移，费用至多 \(\nu^2\alpha p(a^s*F*|x|)_i\)，由同一绝对递推得到。故 \(\|\Phi_i(x)-g(x_i)\|_2\le C b X\)。结合 (5)–(6)，

\[
 D\le C_\alpha\sqrt{p/K}+C_\alpha b(X+D).
\tag{7}
\]

这里边缘小量来自同一实际旧载体的确定权估计，不依赖静默段在该比较块前实际发生。

## 4. 接回原有符号长反馈

令 \(\gamma=\alpha pc,\ k=a^o/(1+\gamma a^o),\ Q=\gamma k\)，卷积式中的 1 表示单位核。记 \(\Lambda=\alpha p\|a^o\|_1\le B\)。原全核去短段恒等式给

\[
 \|k\|_2\le3/\sqrt K,\qquad
 \|Q\|_1\le \frac{c\Lambda}{1+c\Lambda}+Cb,\qquad
 \alpha p\|k\|_1\le C
\]

且 \(k\) 因果绝对可和。这里 \(\gamma\le cb\)，因此原去短段误差中的 \(120\gamma\)、\(\gamma\mathsf H_K\) 及其乘上有界解算子范数的部分都由 \(Cb\) 控制。取 \(T(u)=u-g(u)/c\)，原负割线给 \(|T(u)|\le L_*|u|\)，\(L_*=1+1/(cB_*)\)。它的余量为
\(1-L_*c\Lambda/(1+c\Lambda)=(1-\Lambda/B_*)/(1+c\Lambda)\ge(1-B/B_*)/(1+cB)>0\)。精确递推为

\[
 x=-\alpha k*(V^K+pD^K)+Q*T(x).
\tag{8}
\]

用 (4) 及 \(k\) 的 \(\ell^2\) 范数给第一项的噪声贡献 \(C_\alpha\sqrt{p/K}\)。由 \(\alpha p\|k\|_1\le C\)，条件均值误差贡献至多 \(C D\)。先用 (7) 吸收右侧的 \(bD\)，再取固定的 \(b_0(\alpha,B)>0\) 足够小，保证 (8) 中 \(L_*\|Q\|_1+Cb\) 严格小于 1。得 \(X+D\le C_{\alpha,B}\sqrt{p/K}\)。普通启动在有限前缀执行这些吸收。平稳律的无限解算器由绝对可和卷积在 \(L^2\) 中取极限。\(M\le K\) 时 \(a^o=0\)，(7) 直接给同样的结果。最后 \(L=V^K+p(g(x)+D^K)\) 与 (4) 给 (1)。[原绝对可和的有符号核](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L17) · [原去短段恒等式](https://github.com/paynebrian713-stack/BRK/blob/d698dc38ee83d8b4ac7814ec0f6f8e8083353002/research/bl01/u1-directional-visible-posterior-and-signed-risk-20261206.md#L108)

取 \(\kappa>0\) 使 \(\alpha\kappa\le b_0/2\)，缩小 \(p_0\) 后 \(K=\lceil e^{\kappa/p}\rceil\) 满足 \(K\ge K_0\) 和 \(\alpha p\mathsf H_K\le b_0\)。原阈下 \(M\le (2/p)e^{B/(\alpha p)}\) 给 \(p\log M\le B/\alpha+2\)，故可固定 \(\eta=\min\{1/2,\kappa/(B/\alpha+2)\}>0\)，使 \(K\ge M^\eta\)。指数延迟 \(K\) 用于条件化证明，实际物理覆盖按 \(M\) 给定。[原阈下截断上界](https://github.com/paynebrian713-stack/BRK/blob/00ac1b225d3659777410f2c162687ca2ff4bfdcf/research/bl01/u1-directional-delayed-drift-uniform-decay-20261206.md#L93)

## 5. 可见频带和实际风险

原未读旗标给 \(L=pY+\varepsilon\)，\(\varepsilon_i=(Z_i-p)Y_i\) 两两正交且方差 \(p(1-p)\)。在平稳律上用第 3 节的实际载体分解得到

\[
 pY=(V^K-\varepsilon)+p(g(x)+D^K).
\]

两项由整体反号对称性中心化。由确定权二阶界，首项谱密度至多 \(Cp\)（相对于 \(d\theta/(2\pi)\)）。第二项总谱质量至多 \(Cp^3/K\)。正谱权平方根的三角不等式、\(\sup\rho\le1\) 及 \(\int_{-\pi}^{\pi}\rho(N|\theta|)\,d\theta/(2\pi)\le C/N\) 给 (2)。等价地，#299 的可见去均值边缘平方费用满足

\[
 p^2\mathcal B_{N,M}(Y)\le C_{\alpha,B}\frac{N^2}{M^2}\left(p+\frac{p^3N}{K}\right).
\]

这个界直接检验同一实际输出在 \(1/N\) 附近的波动，\(N>K/p^2\) 时仍需进一步控制漂移。[原可见频带等价式](https://github.com/paynebrian713-stack/BRK/blob/18e3881b6df83002b982db235ea4ed631d7b17ef/research/bl01/u1-directional-edge-variance-mean-square-cover-20261206.md#L115)

对原切口互信息，#298 覆盖解析谐和部分的预算为 \(C_\alpha(1+\log N)^3\)。在移动边缘，实际 \(V^K\) 的总平方费用由 (4) 支付为 \(C_\alpha pN^2/M^2\)。剩余序列 \(p(g(x)+D^K)\) 各窗的均方幅度至多 \(A=C_{\alpha,B}p^{3/2}/\sqrt K\)。两项都由切口前实际驱动决定。把这个 \(A\) 代入 #299 的均方变化摘要，边缘熵与失真之和至多 \(C_\alpha(1+A^{2/3}N/M^{2/3})\)。由原单窗 KL 和切口前热谱常数得到互信息上界 \(C[(1+\log N)^3+p K^{-1/3}N/M^{2/3}]\)。平稳条件信息单调和普通启动的块内求和给 (3)。[原摘要的 KL 支付](https://github.com/paynebrian713-stack/BRK/blob/4c1122fb849a696f3fad97dcb2009b1be3540d6b/research/bl01/u1-directional-phase-cover-memory-rate-20261206.md#L40) · [均方摘要的实际熵预算](https://github.com/paynebrian713-stack/BRK/blob/18e3881b6df83002b982db235ea4ed631d7b17ef/research/bl01/u1-directional-edge-variance-mean-square-cover-20261206.md#L92)

写 \(s=(2+\eta)/3<1\)。因为 \(N/M^s\le n^{1-s}\)，且 \(p(1+\log M)\le C_{\alpha,B}\)，在 \(M\ge\sqrt n\) 的范围，分子中的边缘费用至多 \(C n^{1-s}/(1+\log n)\)。若 \(M<\sqrt n\)，该费用至多 \(C n^{(1-s)/2}\)。后者与解析部分的 \(C(1+\log n)^3\) 都由 \(C_{\alpha,B} n^{1-s}/(1+\log n)\) 控制。代入 \(n=m+1\) 即得统一的改进幂律。

## 6. 证据、资源和接续

有理复核检查了 1512 个近期解算核系数、各 63 组边缘幂次和热谱指数和。比较算例用确定有理谱、正反对称谱对和 \(\psi(u)=u/5-u^3/160\) 在有限访问区间内作响应。共核查 10787 个冻结相位恒等式、108 组实际与短递推比较、24 组短反馈反号消去和 216 组短递推包络。算例检验条件化及传播计算，真实 \(U(1)\) 结论由解析证明给出。

BRK 接口本轮无法刷新 BL-01 契约与前沿。独立形式验收与装置实测待完成。原两位装置先报告再擦写，读出与未读激活的作用量上界分别为 \(\pi/12\) 和 \(\arcsin\sqrt p\)，物理覆盖按 \(M\) 给定。延迟条件化、旧热谱副本和零短历史只用于比较条件均值，实际平方风险在原实际输出律上计算。

下一项是检验如何在超过当前短反馈绝对预算后继续延长 \(K\)。使 \(p^3N/K\) 一致有界即可支付 (2) 中的去均值边缘，解析谐和部分仍保留对数立方费用。全截断统一的平稳 \(1/m\)、普通启动无静默项的逐窗幂律、超阈值改进及原稿 §5.4 各有待完成的证明义务。
