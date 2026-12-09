# BL-01｜增长阶带内读出的精确指数与下端点

日期 2026-12-09（Asia/Shanghai）。接手基准 `5365e902542728eea276166076c550c61d12dff3`。直接前件为 [#396 增长阶数的判别指数](https://github.com/paynebrian713-stack/BRK/blob/1f88b4ec7d46f35b93e4bf16d59459a9ba9fc859/research/bl01/bl01-historical-fact-growing-order-band-audit-20261209.md) 和 [#394 完整翻转热态矩阵元](https://github.com/paynebrian713-stack/BRK/blob/c680252a5745b3b06ae43e82b98091e1df6f5aee/research/bl01/bl01-historical-fact-thermal-flip-endpoint-20261209.md)。本文为解析证明和内部复算。

**增长阶读出的平方证据指数可以精确计算。** 在本文给定的阶数区间，#396 的选阶达到该指数的最大值。再给同一带内向量的系数乘一个中心化平方，可改善归一化的幂次。把邻窗噪声、通过率和不重叠选块都计入后，在 #396 的下端点也有 \(d_N\to2\)。目标位仍只需读一次秩一投影。

## 1. 继承的概率、带宽和参数

保持原零荷 \(U(1)\) 热浴、原标签 \(Y\) 的实际交接和零平方核对风险。各退位有限数带保留 \(0,\ldots,K_j-1\) 的相干和一个溢出标志。实际扰动通道 \((1-p_j){\rm id}+p_j\operatorname{Ad}_{u_j}\) 的参数为
\[
 \lambda_j=j^{-3/4},\qquad p_j=\lambda_j/2,\qquad
 K_j=\max(1,\lfloor\xi\log(ej)\rfloor),\qquad u_j=\operatorname{sgn}(R_j).
\]
\(d_N\) 表示前 \(N\) 个退位输出的联合迹距离。本文选择的是这些原输出上的审计效果。[原实际交接](https://github.com/paynebrian713-stack/BRK/pull/371) · [原有限数带输出](https://github.com/paynebrian713-stack/BRK/pull/377)

固定参考态中目标两侧各 \(L\) 个真空邻窗，记通过率 \(q_L\ge s^{-2L}\)，\(s=\nu+1/2<149/100\)。目标条件态 \(\rho_L\) 的参数沿用 #396，省略 \(L\) 时写作
\[
 \begin{gathered}
 b=(r_P+r_R)/2,\quad \eta=(r_P-r_R)/2,\quad t=1-\eta,\quad
 \vartheta=\eta/(1+\eta),\\
 U=1+(1+\eta)/b,\quad V=2/t,\quad
 \tau=\eta V^4/U^2,\quad
 a_{\rm H}=\log\frac{t^2}{b(1+\eta)},\quad
 a_{\rm K}=a_{\rm H}+\tfrac12\log(1+\tau).
 \tag{1}
\end{gathered}
\]
有 \(1/2500<b<49/149\)、\(0<\inf_L\eta_L\le \sup_L\eta_L<1/6400\)、\(0<\tau<\eta\) 及 \(U<4096\)。记 \(T_L=\log((1+\eta_L)/t_L)<1/3000\)、\(A_L^\circ=\log((1+\eta_L)/b_L)=a_{{\rm H},L}+2T_L\)。#387 的 Schur 补收敛及参数式给 \(|a_{{\rm K},L}-a_{{\rm K},\infty}|\le C e^{-8L}\)。设
\[
 \theta_L=\frac{\tau_L}{1+\tau_L}<\vartheta_L,\qquad
 \xi_*=\frac1{2a_{{\rm K},\infty}} .
\]
\(\theta_L\)、\(\vartheta_L\) 分别有统一的正下界，且 \(\sup_L\theta_L/\vartheta_L<1\)，这些都由原协方差的紧参数范围和式 (1) 的严格不等式给出。\(a_{{\rm K},\infty}>a_{{\rm H},\infty}>1\)，故 \(\xi_*<1/2\)。[原参数与选阶](https://github.com/paynebrian713-stack/BRK/blob/1f88b4ec7d46f35b93e4bf16d59459a9ba9fc859/research/bl01/bl01-historical-fact-growing-order-band-audit-20261209.md#1-原对象与新指数) · [对称真空邻窗收敛](https://github.com/paynebrian713-stack/BRK/blob/3bea76219f072e42c046a47dee4417b4ab0f6cd3/research/bl01/bl01-historical-fact-vacuum-neighborhood-endpoint-20261209.md)

## 2. 中心化平方及完整翻转热态

先固定 \(L\)，取奇数 \(k=2n+1<K_j\)。#392 的 \(v_k\) 在数态 \(|k-2\ell\rangle\) 的系数是
\[
 a_{k,\ell}=\sqrt{k!/(k-2\ell)!}\,(\eta/2)^\ell/\ell!,\qquad 0\le\ell\le n.
\]
#396 的 \(w_{k,d}\) 把这些系数乘以 \(P_{n,d}(\ell)\)，其中
\[
 P_{n,d}(\ell)=\sum_{i=0}^d(-1)^i\binom di
              \frac{(\ell)_i}{(n)_i\vartheta^i},\qquad
 h_{n,d}=\mathbb E_{\mathrm{Bin}(n,\vartheta)}P_{n,d}^2
             =\frac{\eta^{-d}}{\binom nd}.
\]
这里使用下降阶乘。令 \(\widetilde w_{k,d}\) 再乘以
\[
 f_n(\ell)=\left(1-\frac{\ell}{n\vartheta}\right)^2 .
 \tag{3}
\]
选择 \(d/n\to\theta\in(0,\vartheta)\)。这一节的统一估计适用于参数和阶数比例与边界保持正间隔的情形，特别包括 \(d=\lfloor n\theta_L\rfloor\)。最高数级仍是 \(k\)。最终效果是 \(\widetilde w_{k,d}\) 的归一秩一投影，使用原输出上的一次局域读出。

写 \(w_{k,d}=\sum_i c_i v_{k-2i}\)。由 #396，
\[
 c_i=(-1)^i\binom di(1+\eta)^iG_{n,i},\qquad
 1\le G_{n,i}=\prod_{m=0}^{i-1}\left(1+\frac1{2(n-m)}\right)^{1/2}\le C .
\]
把 \(\widetilde w_{k,d}=\sum_i\widetilde c_i v_{k-2i}\)。令 \(\mu=n\vartheta\)，直接计算
\[
 f_n(\ell)(\ell)_i=
  (1-i/\mu)^2(\ell)_i
  -\left[\frac{2}{\mu}(1-i/\mu)-\frac1{\mu^2}\right](\ell)_{i+1}
  +\mu^{-2}(\ell)_{i+2}.
 \tag{4}
\]
对充分大 \(n\) 和 \(i\le d\)，式 (4) 三项分别为正、负、正，故 \(\widetilde c_i\) 仍按 \((-1)^i\) 交替。把 \((\ell)_i\) 的项换成 \(v_{k-2i}\) 时的系数比为 \((\eta/2)^i\sqrt{(k)_{2i}}\)。其相邻两项的比值至多 \(C\mu\)。因此对适当固定常数有
\[
 c\,|c_i|\le|\widetilde c_i|
      \le C(|c_i|+|c_{i-1}|+|c_{i-2}|),
 \tag{5}
\]
越界的原系数取零。下界用 \((1-i/\mu)^2\) 的统一正下界和各贡献同号。

令 \(A_{\rm raw}\)、\(B_{\rm raw}\) 分别是未归一向量在参考态及完整翻转态的二次型。对原向量和乘平方后的向量同时有
\[
 A_{\rm raw}\asymp k^{-1/2} b^k U^{2d},\qquad
 B_{\rm raw}\asymp k^{-3/2} t^k V^{2d}.
 \tag{6}
\]
第一式用 #394 的 \(\langle v_r,\rho_Lv_s\rangle=c_L b_L^r\mathbf1_{\{r=s\}}\) 和式 (5)。具体地，令 \(x=(1+\eta)/b\)，则
\[
 \sum_{i=0}^d\binom di^2 x^{2i}
      =(1+x)^{2d}\sum_i \Pr({\rm Bin}(d,x/(1+x))=i)^2
      \asymp U^{2d}/\sqrt{d+1}.
\]
上界用二项最大点概率，下界用标准差常数倍的区间内有固定正质量及 Cauchy–Schwarz。式 (5) 中仅有至多两位的移位，乘上 \(b^{-i}\) 后保持二次和的量级。

第二式用 #394 的完整热态恒等式
\[
 \langle v_r,u\rho_Lu v_s\rangle
    =C_L t_L^{(r+s)/2}\langle r|u\Theta_{\mathfrak r_L}u|s\rangle,\qquad
 \mathfrak r_L=b_L/t_L.
\]
当 \(r,s\) 为奇数且二者均同阶于 \(k\) 时，
\[
 \langle r|u\Theta_{\mathfrak r}u|s\rangle
 =(1-\mathfrak r)\psi'_r(0)\psi'_s(0)
    \sum_{m\ {\rm even}}
     \frac{\mathfrak r^m|\psi_m(0)|^2}{(r-m)(s-m)}.
\]
在 \(m\le\min(r,s)/2\) 的部分，求和在两个固定正倍数的 \(k^{-2}\) 之间，底态项给下界。其余部分指数小，因为分母的因子是非零整数。再用 \(|\psi'_r(0)|,|\psi'_s(0)|\asymp k^{1/4}\)，矩阵元的模同阶于 \(k^{-3/2}\)，符号为 \((-1)^{(r-s)/2}\)。与两侧的交替系数结合，完整翻转态的矩阵元同号相加。式 (5) 与 \(\sum_i |c_i|t^{-i}\asymp V^d\) 得式 (6) 第二式。各常数对上述紧参数范围一致。[#394 的完整热态恒等式](https://github.com/paynebrian713-stack/BRK/blob/c680252a5745b3b06ae43e82b98091e1df6f5aee/research/bl01/bl01-historical-fact-thermal-flip-endpoint-20261209.md#2-整个翻转热态的精确化简) · [#379 的 Wronskian 公式](https://github.com/paynebrian713-stack/BRK/blob/722df841bb35adfe6cb4d7872c52132e4b7e2c83/research/bl01/bl01-historical-fact-logarithmic-noise-budget-20261209.md#2-锐符号翻转的真实数尾)

## 3. 归一化的精确指数

设 \(\mu_\ell=\Pr(X=\ell)\)，\(X\sim{\rm Bin}(n,\vartheta)\)，以及
\[
 R_{n,\ell}=\frac{(2n+1)c_n^{(0)}}{(2(n-\ell)+1)c_{n-\ell}^{(0)}}\asymp
          \sqrt{\frac{n+1}{n-\ell+1}},\qquad
 c_h^{(0)}=\binom{2h}h/4^h .
\]
由 #396 的奇数带内权重式，
\[
 \|\widetilde w_{k,d}\|^2
  =(1+\eta)^{2n}h_{n,d}
       \mathbb E_{\nu_{n,d}}\!\left[\mu_X R_{n,X}f_n(X)^2\right],\qquad
 \nu_{n,d}(\ell)=\mu_\ell P_{n,d}(\ell)^2/h_{n,d}.
 \tag{7}
\]
原向量用 \(f_n\equiv1\)。在 \(\ell/n\) 远离 \(0,1\) 的中心区间，Stirling 公式给 \(\mu_\ell\le Cn^{-1/2}\exp[-c(\ell-n\vartheta)^2/n]\)，且 \(R_{n,\ell}\le C\)。在该区间外可用指数小的二项尾，\(R_{n,\ell}\le C\sqrt{n+1}\)。于是
\[
 \sup_\ell\mu_\ell R_{n,\ell}\le Cn^{-1/2},\qquad
 \sup_\ell\mu_\ell R_{n,\ell} f_n(\ell)^2\le Cn^{-5/2}.
 \tag{8}
\]
后一估计利用 \(f_n(\ell)^2=(\ell-n\vartheta)^4/(n\vartheta)^4\)。这是端点所需的归一化上界。

为确定精确指数，需证式 (7) 的期望在 \(n\) 尺度有零指数。写独立 Bernoulli \(X_m\) 的标准化值为 \(Z_m=(X_m-\vartheta)/\sqrt{\vartheta(1-\vartheta)}\)。令 \(\Phi_d\) 为所有 \(\prod_{m\in I}Z_m\)（\(|I|=d\)）之和除以 \(\sqrt{\binom nd}\)。这些函数正交归一，且 \(\Phi_d^2=P_{n,d}^2/h_{n,d}\)。由于 \(Z_m^2=1+(1-2\vartheta)Z_m/\sqrt{\vartheta(1-\vartheta)}\)，乘法算子 \(X/n\) 在该基上的对角元和两侧非对角元分别为
\[
 \vartheta+(1-2\vartheta)d/n,\quad
 \frac{\sqrt{\vartheta(1-\vartheta)(d+1)(n-d)}}n,\quad
 \frac{\sqrt{\vartheta(1-\vartheta)d(n-d+1)}}n .
\]
对每个固定的矩阶，\(\nu_{n,d}\) 下 \(X/n\) 的矩只用第 \(d\) 位附近有限多项。\(d/n\to\theta\) 时，矩收敛到两侧无限常系数三对角矩阵的中心矩，由 Fourier 变换表示为 \(a+2\sigma\cos U_0\) 的分布，其中 \(U_0\) 在 \([-\pi,\pi]\) 均匀，
\[
 a=\vartheta+(1-2\vartheta)\theta,\qquad
 \sigma=\sqrt{\vartheta(1-\vartheta)\theta(1-\theta)} .
\]
有界支撑上的矩收敛给弱收敛。因为 \(0<\theta<\vartheta<1/2\)，有 \(\theta<4\vartheta(1-\vartheta)\)，即 \(|a-\vartheta|<2\sigma\)。所以极限测度在 \([\vartheta+\epsilon,\vartheta+2\epsilon]\) 有正质量，只要 \(\epsilon>0\) 足够小。

在上述区间，\(\mu_\ell\) 由 \(c_\epsilon n^{-1/2}\exp[-n D(\ell/n\Vert\vartheta)]\) 从下控制，\(D\) 是 Bernoulli 相对熵。\(R_{n,\ell}\) 有统一正下界，且 \(f_n(\ell)^2\) 也有依赖 \(\epsilon\) 的正下界。先令 \(n\to\infty\)，再令 \(\epsilon\downarrow0\)，得式 (7) 的期望为 \(\exp(o(n))\)。原向量同理。因此两个向量均有
\[
 \lim_{k\to\infty}\frac1k\log\|\widetilde w_{k,d}\|^2
 =\log(1+\eta)-\tfrac12[H(\theta)+\theta\log\eta],
\]
其中 \(H(\theta)=-\theta\log\theta-(1-\theta)\log(1-\theta)\)。对归一效果的参考概率 \(A\) 和完整翻转概率 \(B\)，由式 (6) 得精确指数
\[
 \lim_{k\to\infty}\frac1k\log\frac{B^2}{A}
     = a_{{\rm H},L}+\tfrac12[H(\theta)+\theta\log\tau_L].
 \tag{9}
\]
在 \(0<\theta<\vartheta_L\) 内，式 (9) 由 \(\theta=\theta_L\) 唯一最大化，最大值正是 #396 的 \(a_{{\rm K},L}\)。这个最优化针对本文的 Krawtchouk 阶数区间。

## 4. 新下端点仍能判别原带噪输出

取 \(d=\lfloor n\theta_L\rfloor\) 和乘过式 (3) 的向量。由式 (6)–(8)，
\[
 \frac{B^2}{A}\ \ge\ c e^{a_{{\rm H},L}k}\binom nd\,\tau_L^d
     \ \ge\ c' k^{-1/2}e^{a_{{\rm K},L}k}.
 \tag{10}
\]
具体地，未归一的 \(B_{\rm raw}^2/A_{\rm raw}\) 带 \(k^{-5/2}\)，由式 (8) 的归一化上界支付。最后一步用 \(\binom nd\tau^d=(1+\tau)^n\Pr({\rm Bin}(n,\theta_L)=d)\)。同样有 \(B\ge c k^{1/2}e^{-T_Lk}\)，因为 \(\eta V^2\ge\tau\)。另由式 (6) 有
\[
 A/B\le Ck (b/t)^k(U/V)^{2d}\le Ck\,2^{-k}.
 \tag{11}
\]
最后一界用 \(2d/k\le\theta_L<1/6400\)，\(U<4096\)、\(b<1/3\)、\(1/t<9/8\) 以及 \(4096^{1/6400}<4/3\)。

在 \(\xi=\xi_*\) 处，取 \(k_j<K_j\) 的最大奇数，并固定安排不相交块，每侧邻窗数为
\[
 L_j=\max\{1,\lceil\tfrac18\log\log(ej)\rceil\}.
\]
有限个过早的小带宽块可跳过。每块只在目标读取一次归一投影，邻窗各读取一次真空旗标。块报告是这些旗标的逻辑与，使用一位累积工作记录。

记 \(a_j=q_{L_j} A_j,\ b_j=q_{L_j} B_j\)，并令 \(\pi_j=\prod_{i\in j+B_{L_j}}(1-p_i)\)、\(\epsilon_j=1-\pi_j\le C L_jp_j\)。在同一个实际退位前缀，块通过率 \(m_j\) 分解为
\[
 m_j=(1-p_j)\pi_j a_j+p_j\pi_j b_j+R_{0,j}+R_{1,j},
 \quad 0\le R_{0,j}\le(1-p_j)\epsilon_j,\quad
 0\le R_{1,j}\le p_j\epsilon_j .
\]
余项含至少一处邻位翻转，界来自正收缩效果。利用式 (11) 得 \(\Delta_j=m_j-a_j\ge c\,p_j q_{L_j}B_j\)，且 \(m_j\le q_{L_j}A_j+C(1+L_j)p_j\)。因此
\[
 \frac{\Delta_j^2}{m_j}\ \ge\
 c\min\!\left\{
    q_{L_j}p_j^2 k_j^{-1/2}e^{a_{{\rm K},L_j}k_j},\
    \frac{q_{L_j}^2p_j}{1+L_j}\,k_j e^{-2T_{L_j}k_j}
    \right\}.
 \tag{12}
\]
整个分拆保留了原邻窗噪声和通过率。

在端点，\(k_j=\xi_*\log(ej)+O(1)\)，而 \(|a_{{\rm K},\infty}-a_{{\rm K},L_j}|k_j=O(1)\)。\(q_{L_j}\ge s^{-2L_j}\ge c(\log(ej))^{-\log(s)/4}\)。式 (12) 第一项至少是 \(c/[j(\log(ej))^\beta]\)，\(\beta=1/2+\log(s)/4<1\)。第二项的 \(j\) 幂次下界可取 \(-3/4-2\xi_*\sup_LT_L>-1\)，乘上所列的对数因子后仍超过同一个下界。每个二进壳中按壳内最大半径安排不重叠块，可取得至少 \(c\,2^m/(1+\log(m+1))\) 个完整中心。逐壳平方证据下界 \(\sum_m c\,m^{-\beta}/(1+\log(m+1))\) 发散。

给定原 Gaussian 位移，块报告条件独立。各位移块的协方差谱底一致为正，不相交块间的协方差块范数按间距指数衰减。由行和及列和界，按块序的 Gaussian 最大相关系数有一致有限行和。取权重 \(\Delta_j/m_j\) 后，两模型在完整块上的加权报告均值差为 \(S_N=\sum_j\Delta_j^2/m_j\)，双方方差至多 \(C S_N\)。由中点判别 \(d_N\ge2(1-C'/S_N)_+\)。该比较沿用 #394 的同浴全前缀论证。[#394 的分块和方差](https://github.com/paynebrian713-stack/BRK/blob/c680252a5745b3b06ae43e82b98091e1df6f5aee/research/bl01/bl01-historical-fact-thermal-flip-endpoint-20261209.md#4-实际带噪前缀的端点判别) · [Gaussian 块最大相关](https://fa.ewi.tudelft.nl/~veraar/research/papers/Gebelein.pdf)

因此新达到原严格区间的下端点
\[
 \boxed{\quad \xi=\frac1{2a_{{\rm K},\infty}}
     \quad\Longrightarrow\quad
     d_N\longrightarrow2,\qquad
     \sum_j(1-\mathsf F_{{\rm one},j})<\infty.\quad}
 \tag{13}
\]
逐窗结论由 \(\xi_*<1/(2a_\nu)\) 和原逐窗权重给出。若输出带原标签 \(Y\)，边缘化保留判别下界。原标签核对的平方风险仍为零。[原逐窗权重](https://github.com/paynebrian713-stack/BRK/blob/257d1f387d5174f93eaac5f0c245c300f49e2259/research/bl01/bl01-historical-fact-band-coherence-and-tail-20261209.md)

### 固定块报告的实际指数

固定 \(L\) 并取 \(d/n\to\theta\in(0,\vartheta_L)\)、\(0<\xi\le1/(2a_{{\rm H},\infty})\)。任一种向量在原无条件单窗热态上的未归一概率至多 \(C(r_\nu+\eta)^k U_0^{2d}\)，其中 \(U_0=1+(1+\eta)/(r_\nu+\eta)\le U\)。这是直接求和得到 \(\langle v_\ell,\Theta_{r_\nu}v_\ell\rangle\le C(r_\nu+\eta)^\ell\) 后，对原热二次型用 Cauchy–Schwarz 及式 (5)。因此无条件参考概率与 \(B\) 的比值至多 \(C k^{3/2}2^{-k}\)，用 \(r_\nu+\eta<1/3\) 和式 (11) 的同一常数界。目标未翻转而邻窗翻转的余项 \(R_{0,j}\) 可用这项无条件参考概率乘 \(\epsilon_j\) 控制。

对该 \(\theta\)，\(H(\theta)+\theta\log\eta>0\)，由式 (7)–(8) 归一化范数平方至多 \(C(1+\eta)^k\)。式 (6) 因而给 \(A\ge c k^{-1/2}e^{-A_L^\circ k}\)、\(B\ge c k^{-3/2}e^{-T_L k}\)。由于 \(\xi A_L^\circ\le(1/2)+2\xi\sup_LT_L<3/4\)，沿固定间隔的目标中心有 \(p_j/a_j\to0\)、\(\epsilon_j/b_j\to0\)。再用条件及无条件参考概率相对 \(B\) 的指数小比值处理所有余项，得到 \(m_j/a_j\to1\) 与 \(\Delta_j/(p_j b_j)\to1\)。所以式 (9) 也给这个实际报告的指数
\[
 \lim_{j\to\infty}\frac{\log(\Delta_j^2/m_j)}{\log j}
   =-\frac32+\xi\left(a_{{\rm H},L}
             +\tfrac12[H(\theta)+\theta\log\tau_L]\right).
\]

## 5. 证据范围和后继

- 式 (9) 是本文 \(0<\theta<\vartheta_L\) 的差分族在参考真空条件下用完整翻转态得到的精确指数。式 (13) 是同一真实噪声及增长邻域下的端点判别。任意联合测量的最优阈值及 #390 稳定端与此端点之间的区间仍开放。
- 有理复算核查式 (4)–(5) 的带符号系数和有限二项三对角矩。代表性固定参数的数值复算核查局部谱矩、参考与翻转二次型及滤波范数。端点证明使用式 (6)–(12) 的解析界。BRK 未取得可用于 BL-01 的当前形式回执，尚无独立形式验收或同行复核。
- 后继可检验 \(\theta\ge\vartheta_L\) 时的归一化指数，尤其是二项均值移出局部谱支撑之后，能否进一步推进联合判别。原 §5.4 命题 4、#162 的未来探针、完整 Type III 浴及有限 Weyl 实现继续保留。
