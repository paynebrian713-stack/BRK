# BL-01｜延迟中心化的低频漂移与阈下统一删旧率

2026-12-06（Asia/Shanghai），接手及提交基准为 61b239280ba03e99d2011e59f09cee01e5412331。承接 #294 的平稳切口预算。用原实际律的延迟条件期望分离短时涨落、远热谱误差、罕见大相位与剩余漂移。再将 #290 的小激活率风险界与 #292 的定截断衰减接合，得到整个固定阈下参数族的统一删旧率。[#294 切口预算](https://github.com/paynebrian713-stack/BRK/blob/752b2bd21e7dc536c7f5c5b653733fc82d5d79ab/research/bl01/u1-directional-cut-energy-signed-spectrum-20261206.md) · [#290 阈下风险](https://github.com/paynebrian713-stack/BRK/blob/d698dc38ee83d8b4ac7814ec0f6f8e8083353002/research/bl01/u1-directional-visible-posterior-and-signed-risk-20261206.md) · [#292 定截断风险](https://github.com/paynebrian713-stack/BRK/blob/ea65295347dbe25d047363780e2fff2909072043/research/bl01/u1-directional-fixed-strength-visible-memory-decay-20261206.md)

## 1. 同一实际浴律上的命题

使用原零荷 \(U(1)\) 浴、\(\beta=2\pi,\nu=1/2,N=24\) 和去交错后的实际读出 \(Y_i\in\{\pm1\}\)。给定共同高斯热谱 \(W\) 和过去，\(Y_i\) 的均值为 \(\psi(W_i+h_i)\)。读出后独立产生未读旗标 \(Z_i\sim\operatorname{Bernoulli}(p)\)。令 \(L_i=Z_iY_i\)、\(a_\ell=\mathbf1_{\{1\le\ell\le M\}}/\ell\)、\(h=-\alpha a*L\)。写 \(g(u)=\mathbb E\psi(G+u)\)（\(G\) 是标准高斯），\(c=g'(0)>1/4\) 和 \(\gamma=\alpha pc\)。原全域界为 \(|\psi|,|\psi'|\le\nu\)。记

\[
 B_*^{-1}=\sup_{u\ne0}(-g(u)/u)_+,\quad
 K_0=\lceil1/p\rceil,\quad
 \Lambda_0=\alpha p\sum_{K_0<\ell\le M}1/\ell.
\]

原分析得到 \(15<B_*<16\)。固定 \(\alpha>0\) 与 \(0<B<B_*\)。以下常数只依赖 \(\alpha,B\) 与已固定的仪器。存在 \(p_0>0\)，使对所有 \(0<p\le p_0\)、所有有限正整数 \(M\) 满足 \(\Lambda_0\le B\)，下述结果同时成立。设

\[
 \ell_p=1+\log(1/p),\quad K=\lceil(p^2\ell_p)^{-1}\rceil,\quad
 s_p=\left\lceil(2+B/\alpha)/p\right\rceil,\quad x_i=-\alpha\!\sum_{K<\ell\le M}L_{i-\ell}/\ell .
\]

从普通热态启动时，负窗载体取零。双边平稳律用 #292 同一驱动的静默块构造。两种律下均有

\[
 \|x_i\|_{s_p}\le C_{\alpha,B}p\ell_p,\qquad
 \mathbb P(|x_i|>d_p)\le e^{-s_p},\qquad d_p=C'_{\alpha,B}p\ell_p .
\tag{1}
\]

取 \(C'_{\alpha,B}\) 至少为第一项常数的 \(e\) 倍。普通启动的 (1) 对全部有限评分窗成立，且此概率是逐窗边缘概率。平稳律在 \(M\) 窗内的联合例外率至多 \(M e^{-s_p}\le(2/p)e^{-2/p}\)。

在平稳律中，记 \(\mathcal N_M(X;I)^2=\alpha^2p^2\int_I F_M|S_M|^2\,d\sigma_X\)，其中 \(\sigma_X\) 是中心化 \(X\) 的谱测度，\(F_M,S_M\) 是 #294 的原完整切口权和有符号解算子。对原实际可预测漂移 \(e\)，有

\[
 \mathcal N_M(e;\{|\theta|\ge p^4\ell_p^2\})^2\le C_{\alpha,B}.
\tag{2}
\]

剩余低频只需估计 §3 明确定义的短滞后条件均值 \(C_i\) 和小相位响应 \(\widetilde R_p(x_i)\)。原漂移的短期中心化涨落的全谱平方费用至多 \(C_{\alpha,B}/\ell_p\)。远热谱误差和大相位例外的费用指数趋零。

令 \(\Delta_m^\star\) 为平稳全可见史与最近 \(m\) 个可见读出的最优平方风险差。令 \(\Delta^0_{t,m}\) 为普通启动在同一评分窗 \(t\) 的对应删旧损失。令 \(\mathscr L_m=\log(m+e^e)\)，\(b(s)=(1+\log s)^2/s^2\)（\(s\ge1\)）。则对每个整数 \(m\ge1\)，

\[
 \boxed{
 \sup_{p,M:\,\Lambda_0\le B}\Delta_m^\star\le C_{\alpha,B} b(\mathscr L_m),
 \qquad
 \sup_{p,M:\,\Lambda_0\le B}\ \sup_{t\ge m}\Delta^0_{t,m}
       \le C_{\alpha,B} b(\log\mathscr L_m).}
\tag{3}
\]

两处上确界都取 \(0<p\le p_0\)。这是对包括 \(\alpha p\mathsf H_M\) 超出原绝对反馈预算的固定阈下族的衰减结论。截断一致的平稳 \(1/m\) 常数仍需 (2) 余下的低频费用。原物理装置保留两位，\(m\) 是风险比较中可给分析者的可见后缀长度。[原阈值的负割线](https://github.com/paynebrian713-stack/BRK/blob/b415ad171ebb68d35cc58e7350ad756355e452fa/research/bl01/u1-directional-signed-mass-threshold-20261206.md#L93)

## 2. 旧相位的高阶矩

写 \(a^{\rm old}_\ell=\mathbf1_{\{K<\ell\le M\}}/\ell\) 和 \(a^{\rm rec}=a-a^{\rm old}\)，\(r_i=h_i-x_i\)。用 \(k=a^{\rm old}*(1+\gamma a^{\rm old})^{-1}\) 表示旧核解算子，\(Q=\gamma k\)，\(\Lambda=\alpha p\|a^{\rm old}\|_1\)。由 \(p\ell_p\le1\) 得 \(K\ge K_0\)，所以 \(\Lambda\le \Lambda_0\le B\)。#290 的全核去短段恒等式给出

\[
 \|Q\|_1\le\frac{c\Lambda}{1+c\Lambda}+O_\alpha(p\mathsf H_K),
 \qquad \alpha p\|k\|_1\le C,\qquad \|k\|_2\le3/\sqrt K .
\]

因为 \(k=a^{\rm old}-\gamma a^{\rm old}*k\)，Cauchy–Schwarz 另给 \(\|k\|_\infty\le(1+3\gamma)/K\le2/K\)。核绝对可和，故平稳情形可直接作双边卷积。普通启动情形的恒等式从 0 开始卷积。取 \(T(u)=u-g(u)/c\)。负割线和 \(\nu<2c\) 给 \(|T(u)|\le L_*|u|\)，\(L_*=1+1/(cB_*)\)。静态余量

\[
 1-L_*\frac{c\Lambda}{1+c\Lambda}
 =\frac{1-\Lambda/B_*}{1+c\Lambda}\ \ge\ \frac{1-B/B_*}{1+cB}
\]

使得缩小 \(p_0\) 后 \(L_*\|Q\|_1\le1-\eta_{\alpha,B}\)，其中 \(\eta_{\alpha,B}>0\)。这里用到 \(p\mathsf H_K=O(p\ell_p)\to0\)。[原有符号去短段与吸收](https://github.com/paynebrian713-stack/BRK/blob/d698dc38ee83d8b4ac7814ec0f6f8e8083353002/research/bl01/u1-directional-visible-posterior-and-signed-risk-20261206.md#L108)

取原因果热谱表示 \(W_i=\sum_{j\ge0}t_jG_{i-j}\)，\(\sum 2^j|t_j|\le\sqrt2\)，\(G_j\) 独立标准高斯。令 \(\mathcal G_j\) 含到第 \(j\) 窗的热创新与独立辅助量。\(x_i\) 对 \(\mathcal G_{i-K-1}\) 可测。精确写出

\[
 \begin{aligned}
 \xi_i &=L_i-p\psi(W_i+h_i),\\
 A_i &=\psi(W_i+x_i)-\mathbb E[\psi(W_i+x_i)\mid\mathcal G_{i-K-1}],\\
 D_i' &=\mathbb E[\psi(W_i+x_i)\mid\mathcal G_{i-K-1}]-g(x_i),\\
 E_i' &=\psi(W_i+x_i+r_i)-\psi(W_i+x_i),\\
 \zeta_i&=\xi_i+p(A_i+D_i'+E_i'),\qquad
 x=-\alpha k*\zeta+Q*T(x).
 \end{aligned}
\tag{4}
\]

对确定权重 \(w\) 和条件方差至多 \(v\)、绝对值至多 \(b\) 的鞅差 \(J_j\)，有
\(\|\sum_jw_jJ_j\|_s\le C(\sqrt{sv}\|w\|_2+sb\|w\|_\infty)\)（\(s\ge2\)）。指数级数消去一次项，给 \(|\lambda|b\|w\|_\infty<3\) 时的条件 Bernstein 指数上界 \(\lambda^2v\|w\|_2^2/[2(1-|\lambda|b\|w\|_\infty/3)]\)。求双侧尾界再积分得到所用矩界。以下四项分别用确定核计算。[鞅尾界背景](https://projecteuclid.org/journals/annals-of-probability/volume-3/issue-1/On-Tail-Probabilities-for-Martingales/10.1214/aop/1176996452.full) · [原实际热创新及噪声分解](https://github.com/paynebrian713-stack/BRK/blob/17622e8e9c99f927a343b4f80e990d0437d4f19f/research/bl01/u1-directional-entry-exit-risk-20261206.md#L69)

1. 给定完整热谱，\(\xi_i\) 是条件方差至多 \(p\)、绝对值至多 2 的鞅差。故 \(\|\alpha(k*\xi)_i\|_s\le C_\alpha(\sqrt{sp/K}+s/K)\)。
2. 将 \(A_i\) 展开为 \(i-K,\ldots,i\) 的热创新 Doob 差。\(x_i\) 在这些差之前已知。对第 \(j\) 个创新重排任意确定权重的和，条件 Lipschitz 常数至多 \(\nu\sum_{\ell=0}^K |w_{j+\ell}t_\ell|\)，其平方和至多 \(\nu^2\|t\|_1^2\|w\|_2^2\)。单个中心化 Lipschitz 高斯标量的指数矩以独立副本对称化，由 \(\cosh\) 的单调性得 \(e^{\lambda^2 L^2}\)，其中 \(L\) 是该标量函数的 Lipschitz 常数。逐创新迭代，取 \(w_j=k_{i-j}\)，有 \(\|\alpha p(k*A)_i\|_s\le C_\alpha p\sqrt{s/K}\)。
3. 延迟条件下 \(W_i\) 的高斯均值方差至多 \(2^{-2K}\)，与 1 的条件方差差值至多 \(2^{-2K}\)。用相同标准高斯量比较条件响应与 \(g(x_i)\)，得 \(\|D_i'\|_s\le C\sqrt{s}\,2^{-K}\)。因此 \(\|\alpha p(k*D')_i\|_s\le C\sqrt{s}\,2^{-K}\)。
4. \(|\alpha p(k*E')_i|\) 由 \(\nu\alpha^2p (|k|*a^{\rm rec}*Z)_i\) 支配。这是原独立旗标的非负加权和。其期望至多 \(C_\alpha p\mathsf H_K\)，权重 \(\ell^2\) 范数至多 \(C_\alpha p\mathsf H_K/\sqrt K\)，最大权重至多 \(C_\alpha p\mathsf H_K/K\)。对旗标中心化后使用第一项的矩界，得到 \(C_\alpha p\mathsf H_K(1+\sqrt{sp/K}+s/K)\)。普通启动的负窗在此和中直接省去。

应用到 \(s=s_p\) 时，\(s/K=O_{\alpha,B}(p\ell_p)\)、\(\sqrt{sp/K}=O_{\alpha,B}(p\sqrt{\ell_p})\)、\(\mathsf H_K=O(\ell_p)\)。由四项之和得 \(\sup_i\|\alpha(k*\zeta)_i\|_{s_p}\le C_{\alpha,B}p\ell_p\)。双边卷积中的无限权重可由绝对可和截断，四项在每个固定参数下具有有限 \(s_p\) 阶矩，故可取 \(L^{s_p}\) 极限。再用 (4) 的 \(L_*\|Q\|_1<1\) 吸收。普通启动取任意有限前缀上的最大范数，平稳律取单窗范数。得 (1) 第一项，随后用 Markov 不等式得到第二项。当 \(M\le K\)，直接取 \(x=0\)。

由积分下界 \(\mathsf H_M-\mathsf H_{K_0}\ge\log((M+1)/(K_0+1))\)（\(M>K_0\)），对 \(p\le1/2\) 有

\[
 M\le (2/p)e^{B/(\alpha p)},\qquad \alpha p\mathsf H_M\le B+\alpha p\mathsf H_{K_0}.
\tag{5}
\]

因此单窗例外在求和覆盖 \(M\) 窗时仍有指数小的总费用。

## 3. 原可预测漂移的低频支付

令 \(\mathcal H_j=\sigma(W_{k},U_{k},Z_{k}:k\le j)\)，其中 \(U\) 是原逐窗生成读出的独立均匀量。因为实际过去的读出由这些变量生成，给定过去热谱后辅助量与当前热谱独立，#294 的实际漂移精确等于

\[
 e_i=\mathbb E[\psi(W_i+h_i)-\psi(W_i)-ch_i\mid\mathcal H_{i-1}].
\]

记 \(\mathbb E_{\rm old}\) 为给定 \(\mathcal H_{i-K-1}\) 的条件期望。用塔式性质逐项相减，得

\[
 \begin{aligned}
 e_i &= J_i+R(x_i)+D_i+C_i,\qquad R(u)=g(u)-cu,\\
 J_i &= e_i-\mathbb E_{\rm old} e_i,\\
 D_i &=\mathbb E_{\rm old}[\psi(W_i+x_i)-\psi(W_i)]-g(x_i),\\
 C_i &=\mathbb E_{\rm old}[\psi(W_i+x_i+r_i)-\psi(W_i+x_i)-cr_i].
 \end{aligned}
\tag{6}
\]

各项在整体反号下为奇，故中心化。\(J_i\) 对 \(\mathcal H_{i-1}\) 可测并对 \(\mathcal H_{i-K-1}\) 中心化。因此 \(J_i,J_j\) 在 \(|i-j|\ge K\) 时正交。由 \(|r_i|\le \alpha(a^{\rm rec}*Z)_i\)、旗标独立以及 (1)，得 \(\|h_i\|_2^2\le C_{\alpha,B}p\)，从而 \(\|J_i\|_2^2\le\|e_i\|_2^2\le C_{\alpha,B}p\)。将至多 \(2K-1\) 个非零协方差取绝对和，给 \(d\sigma_J\le C_{\alpha,B}Kp\,d\theta/(2\pi)\)。按 #294 的 \(\int F_M|S_M|^2\,d\theta/(2\pi)\le C(1+\log M)\) 与 (5)，

\[
 \mathcal N_M(J;[-\pi,\pi])^2\le C_{\alpha,B}p^2 Kp(1+\log M)
 \le C_{\alpha,B}/\ell_p .
\tag{7}
\]

对 \(D\)，给定 \(\mathcal H_{i-K-1}\) 得到的 \(W_i\) 回归均值 \(L^2\) 范数至多 \(2^{-K}\)。这是对 §2 中更大热创新过去的回归均值再作条件投影，因 \(\mathcal H_{i-K-1}\subseteq\mathcal G_{i-K-1}\)。条件方差与 1 的差是回归均值的方差。分别耦合两个有界 Lipschitz 响应与标准高斯平移，得 \(\|D_i\|_2\le C2^{-K}\)。其全谱平方费用至多 \(C_\alpha p^2 M\,2^{-2K}\)，由 (5) 对充分小的 \(p\) 至多 \(C_{\alpha,B}e^{-2/p}\)。

定义 \(\widetilde R_p(u)=R(\max(-d_p,\min(u,d_p)))\)。因 \(g\) 为高斯平均的有界奇响应，\(g''(0)=0\)，\(\|g'''\|_\infty<\infty\)。故 \(\|\widetilde R_p\|_\infty\le C d_p^3\)，全域 Lipschitz 常数至多 \(C d_p^2\)。两种响应只在 \(|x_i|>d_p\) 的窗有差。由 (5) 的确定幅度 \(|x_i|\le C_{\alpha,B}/p\) 及 (1)，\(\|R(x_i)-\widetilde R_p(x_i)\|_2^2\le C_{\alpha,B}p^{-2}e^{-s_p}\)。因 \(F_M|S_M|^2\le C M\)，其全谱平方费用至多 \(C_{\alpha,B}M e^{-s_p}\)。相同估计也适用于原 \(e_i\mathbf1_{\{|x_i|>d_p\}}\)，其中 \(|e_i|\le(\nu+c)\alpha\mathsf H_M\)。

对实际短段项 \(C_i\)，每个 \(Z_{i-\ell}\)（\(1\le\ell\le\min(K,M)\)）独立于 \(\mathcal H_{i-K-1}\)，故 \(|C_i|\le(\nu+c)\alpha p\mathsf H_K\)。取 \(Q_i^{\rm rem}=C_i+\widetilde R_p(x_i)\)，有 \(\|Q_i^{\rm rem}\|_2^2\le C_{\alpha,B}p^2\ell_p^2\)。对只含 \(|\theta|\ge\varepsilon\) 的谱积分，#294 的点态权重给 \(F_M|S_M|^2\le C/\varepsilon\)（\(0<\varepsilon\le1\)）。取 \(\varepsilon=p^4\ell_p^2\)，其平方费用一致有界。谱积分的平方根满足三角不等式，因为它是平稳平移的正谱权范数。结合 (6)–(7) 即得 (2)，并把全量切口一致性等价归到 \(Q^{\rm rem}\) 在 \(|\theta|<p^4\ell_p^2\) 的加权谱质量一致有界。[原切口谱权与漂移支付](https://github.com/paynebrian713-stack/BRK/blob/752b2bd21e7dc536c7f5c5b653733fc82d5d79ab/research/bl01/u1-directional-cut-energy-signed-spectrum-20261206.md#L67)

## 4. 全阈下族的统一风险衰减

#290 对同一原评分者给
\(\sqrt{\Delta^0_{t,m}}\le 3^{-m}/30+C_{\alpha,B}p\ell_p\)，统一于 \(t\ge m\)。此式也适用于 \(\Delta_m^\star\)。先在普通启动的晚窗对比 \(m\) 位与任意固定 \(r\ge m\) 位。它的风险差至多原普通启动的全史差。用固定 \(p,M,r\) 的同驱动静默耦合转到平稳律，再令 \(r\to\infty\)，条件期望的 \(L^2\) 收敛给全可见史风险。此处只使用固定 \(p,M\) 的耦合极限，所得界保留原来统一的常数。[原阈下加性风险界](https://github.com/paynebrian713-stack/BRK/blob/d698dc38ee83d8b4ac7814ec0f6f8e8083353002/research/bl01/u1-directional-visible-posterior-and-signed-risk-20261206.md#L24)

#292 的原切口信息界另给 \(\Delta_m^\star\le C_\alpha (1+M)/(m+1)\)。它只需 \(\sum_i\mathbb E B_i^2\le\alpha^2[p(1-p)\mathsf H_M+p^2(2M-\mathsf H_M)]\)。普通启动取 \(n=\lfloor m/2\rfloor\)，得到

\[
 \sup_{t\ge m}\Delta^0_{t,m}
 \le \frac{C_\alpha(1+M)}{m+1}
      +8\exp[-(1-p)^M\lfloor(m-n)/M\rfloor].
\tag{8}
\]

取 \(d=4(1+B/\alpha)\)。平稳风险当 \(p\le d/\mathscr L_m\) 时用加性风险界和 \(p\ell_p\) 的单调性，得到 \(C_{\alpha,B} b(\mathscr L_m)\)。当 \(p>d/\mathscr L_m\)，(5) 给 \(M\le(2\mathscr L_m/d)(m+e^e)^{1/4}\)。故当 \(m\) 充分大时 \(M\le m^{1/3}\)，原切口信息界足以支付 (3) 第一项。

普通启动按 \(p\le d/\log\mathscr L_m\) 或 \(p>d/\log\mathscr L_m\) 分开。在小 \(p\) 部分用同一加性风险界得到 \(C_{\alpha,B}b(\log\mathscr L_m)\)。在大 \(p\) 部分，(5) 给 \(M\le(2\log\mathscr L_m/d)\mathscr L_m^{1/4}\)。对充分大的 \(m\) 有 \(M\le\mathscr L_m^{1/3}\)，\(p\le1/2\) 给 \((1-p)^M\ge2^{-M}\ge m^{-1/4}\)，且 \(\lfloor(m-n)/M\rfloor\ge m^{3/4}/4\)。因此 (8) 的指数项至多 \(8e^{-\sqrt m/4}\)，第一项也由 \(C_{\alpha,B}b(\log\mathscr L_m)\) 控制。有限个较小的 \(m\) 以风险差至多 1 纳入统一常数。这个接合给出了实际逐窗的统一衰减率，指数条件只用于接合中的大 \(p\) 范围。[原普通启动界及静默项](https://github.com/paynebrian713-stack/BRK/blob/ea65295347dbe25d047363780e2fff2909072043/research/bl01/u1-directional-fixed-strength-visible-memory-decay-20261206.md#L18)

## 5. 证据、资源和接续

有限有理诊断采用三组五窗的因果热谱算例。热创新独立取 \(\pm1\)，谱为 \(W_i=(4G_i+2G_{i-1}+G_{i-2})/12\)，响应为 \(u/5-u^3/160\)（只在本算例访问的区间使用）。精确枚举核对了 1245 个条件组的 (6) 恒等式和短段旗标上界、19 对延迟正交、15 个前缀层的总质量，以及 37320 项裁剪核对。原 \(U(1)\) 的尾界与风险率由解析证明给出。

BRK 接口未开放 BL-01 契约和前沿，独立形式验收和装置实测待完成。结论针对原浴中的真 \(Y_i,L_i,Z_i\) 和同一实际评分，普通启动中延迟过去处理的是实际非负窗与原共同热谱。去交错、延迟投影、相位截取与裁剪均在证明内进行。两位持久记录、先报告再擦写、未读激活位以及每窗读出和激活作用量 \(\pi/12,\arcsin\sqrt p\) 沿用原协议。有限物理作用范围由 \(M\) 给定。

下一项可在 (6) 的同一条件律内控制 \(C_i+\widetilde R_p(x_i)\) 的慢尺度块方差。需要解释的是小相位与近期作用的均值如何在长块上传播。原截断一致的 \(1/m\) 速率、普通启动的更快统一衰减与原稿 §5.4 保留各自的证明义务。
