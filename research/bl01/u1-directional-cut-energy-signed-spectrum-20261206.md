# BL-01｜定向 U(1) 平稳切口的有符号预算与低频判据

2026-12-06（Asia/Shanghai）。接手主线为 08a1501ea12272253d90038961cc690557d06262，提交基准为 ee4ab448283ba6fa81be7c933b5f69f82ffe18fc。PR #292 将平稳可见删旧风险的 \(1/m\) 界归到跨切口的旧载体相移平方和。本轮在原双边平稳律上保留谐和反馈的符号。对读出与热谱等创新给出截断一致的费用，并把实际可预测非线性漂移的剩余费用写成一个双向的低频条件。后文还给出完全由实际可见序列构成的等价检验。[原互信息和切口预算](https://github.com/paynebrian713-stack/BRK/blob/ea65295347dbe25d047363780e2fff2909072043/research/bl01/u1-directional-fixed-strength-visible-memory-decay-20261206.md) · [原有符号漂移归约](https://github.com/paynebrian713-stack/BRK/blob/40f939a9d7f385830676fdce7253946e524235cd/research/bl01/u1-directional-block-variance-20261206.md#L116)

## 1. 原实际律与可验结论

沿用零荷 \(U(1)\) 热态、\(\beta=2\pi,\nu=1/2,N=24\)，固定 \(\alpha>0,\ 0<p<1\) 及有限物理截断 \(M\)。去交错后 \(Y_i\in\{\pm1\}\) 是实际可见读出，\(Z_i\) 是当窗读出后新供的未读 Bernoulli\((p)\) 旗标，\(L_i=Z_iY_i\)，共同热谱为 \(W_i\)。原顺序律的条件均值是 \(\psi(W_i+h_i)\)，

\[
 a_\ell=\mathbf 1_{\{1\le\ell\le M\}}/\ell,\qquad
 h_i=-\alpha(a*L)_i,\qquad c=\mathbb E\psi'(G),\quad G\sim N(0,1),\quad
 \gamma=\alpha pc\le 1/24 ,
\]

其中 \(1/4<c\le1/2\)，\(\psi=\psi_{24}\)。使用 PR #292 的同驱动平稳构造，\(Z_i\) 保持原独立供给。切口取在 0 前，切口前的载体在第 \(i\) 窗留下

\[
 B_i=-\alpha\sum_{\ell=i+1}^M L_{i-\ell}/\ell,\qquad
 \mathcal E_M=\sum_{i=0}^{M-1}\mathbb E_\star B_i^2 .
\]

令 \(\mathcal F_{i-1}=\sigma(W_j,Y_j,Z_j:j<i)\)。实际可预测漂移为

\[
 e_i=\mathbb E_\star[\psi(W_i+h_i)-\psi(W_i)-c h_i\mid\mathcal F_{i-1}] .
\]

对任一平稳中心化序列 \(X\)，写
\(\mathcal V_X(r)=r^{-1}\mathbb E_\star|\sum_{j=0}^{r-1}X_j|^2\)，\(J=\lfloor\log_2 M\rfloor\)。用 \(\mathcal D_M\) 表示只由 \(pS_M*e\) 产生的切口能量，其中 \(S_M=(1+\gamma a)^{-1}\)。对每个满足上述条件的 \(\alpha,p\) 和每个有限正整数 \(M\)，下式成立，可取 \(C_0=41\)。

\[
 \begin{aligned}
 \big|\sqrt{\mathcal E_M}-\sqrt{\mathcal D_M}\big|
 &\le C_0\,\alpha\sqrt p\,
            \sqrt{1+\frac{\log M}{1+\gamma\log M}},\\
 \mathcal D_M
 &\asymp
 \alpha^2p^2 \sum_{j=0}^J
       \frac{\mathcal V_e(2^j)}{(1+\gamma j\log2)^2}.
 \end{aligned}
\tag{1}
\]

符号 \(\asymp\) 的两侧系数均为绝对正常数。创新部分的能量上界因而至多 \(C_0^2(\alpha^2p+\alpha/c)\)，对所有有限 \(M\) 统一。若实际漂移的有限尺度量满足 \(\mathcal V_e(2^j)\le A/p\) 对所有 \(j\le J\)，(1) 即给 \(\mathcal E_M=O_{\alpha,A}(1)\)。固定 \(\alpha\) 时，整个切口能量在参数族上统一有界，当且仅当 (1) 中含有 \(\alpha^2p^2\) 的带权和在该族上统一有界。由原跨切口信息不等式，能量的统一上界给平稳可见删旧风险的 \(O(1/m)\) 界。[原实际顺序律](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L5) · [原切口信息支付](https://github.com/paynebrian713-stack/BRK/blob/ea65295347dbe25d047363780e2fff2909072043/research/bl01/u1-directional-fixed-strength-visible-memory-decay-20261206.md#L81)

## 2. 切口的傅里叶权重

以 \(\sigma_X\) 表示平稳中心化序列 \(X\) 的谱测度，\(\int e^{\mathrm i j\theta}\,d\sigma_X=\mathbb E_\star[X_jX_0]\)。用归一化 Lebesgue 测度 \(d\theta/(2\pi)\) 作比较。置

\[
 F_M(\theta)=\sum_{i=0}^{M-1}\left|\sum_{\ell=i+1}^M
                        \frac{e^{\mathrm i\ell\theta}}{\ell}\right|^2,\qquad
 R_M(\theta)=\min\{M,\max\{1,|\theta|^{-1}\}\},\quad -\pi\le\theta\le\pi .
\]

取 \(R_M(0)=M\)。展开有限平方和即可得

\[
 \mathcal E_M=\alpha^2\int F_M\,d\sigma_L .
\tag{2}
\]

**切口权重估计。** 对所有 \(M,\theta\)，有 \(R_M/128\le F_M\le128R_M\)。为证下界，记第 \(i\) 行尾和为 \(A_i\)。当 \(M\ge2\)，取 \(l=\max(1,\lfloor R_M/2\rfloor)\)，使 \(2l\le M\)、\(l\ge R_M/4\)。将 \(i=0,\ldots,l-1\) 的 \(A_i,A_{i+l}\) 两两配对。两者相减恰取中间 \(l\) 个系数，旋转到中间相位后，同向分量至少为 \(1/4\)。这是因为 \(l=1\) 时只有一项，而 \(l>1\) 时相位跨度至多 1 且各分母至多 \(2l\)。每对平方和至少 \(1/32\)。\(M=1\) 时等式 \(F_M=R_M=1\) 直接成立。

为证上界，令 \(l=\min(M,\max(1,\lceil|\theta|^{-1}\rceil))\)，约定 \(\theta=0\) 取 \(l=M\)。对 \(i<l\)，前段绝对值至多 \(1+\log(l/(i+1))\)。余段若存在，Abel 求和界为 \(\pi/((l+1)|\theta|)\le\pi\)。这些行的平方和由 \(\int_0^1(1+\pi+\log(1/x))^2\,dx\) 的 \(l\) 倍控制。对 \(i\ge l\)，用同一 Abel 界逐行估计，平方和至多 \(\pi^2/(\theta^2 l)\le\pi^2 l\)。由 \(l\le2R_M\) 得所列上界。

## 3. 有符号反馈的支付与漂移分离

记 \(A_M(e^{\mathrm i\theta})=\sum_{\ell=1}^M e^{\mathrm i\ell\theta}/\ell\)。沿用原谐和核的有符号估计，并把它写到各频率尺度上，

\[
 |A_M|\le6+\log R_M,\qquad
 \Re A_M\ge\log R_M-4,\qquad
 |S_M|^2\asymp(1+\gamma\log R_M)^{-2}.
\tag{3}
\]

上界是上一节 \(i=0\) 的拆段。若 \(|\theta|\le1/M\)，用 \(1-\cos(\ell\theta)\le(\ell\theta)^2/2\)，实部相对 \(\mathsf H_M=\sum_{\ell=1}^M1/\ell\) 的扣减至多 \(1/2\)。其余角度用无穷核实部 \(-\log(2|\sin(\theta/2)|)\) 加 Abel 尾界。这样得到实部下界，进而用 \(\gamma\le1/24\) 得 \((4/5)/(1+\gamma\log R_M)\le |S_M|\le(6/5)/(1+\gamma\log R_M)\)。有限 \(M\) 的原解算核绝对可和，故可以在双边平稳律上作卷积。[原谐和解算核及有限尾](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L17)

用原实际时序分解

\[
 \begin{aligned}
 b_i^0&=\psi(W_i),&
 \xi_i&=L_i-p\psi(W_i+h_i),\\
 R_i'&=\psi(W_i+h_i)-\psi(W_i)-c h_i,&
 m_i&=R_i'-e_i,\\
 V_i&=\xi_i+p(b_i^0+m_i),&
 L&=S_M*(V+p e).
 \end{aligned}
\tag{4}
\]

整体反号使各序列中心化。给定完整共同热谱，\(\xi\) 是条件方差至多 \(p\) 的鞅差。按真实过去的过滤，\(m\) 是条件方差至多 1 的鞅差。后一个常数只用到减去条件均值后，线性相移项消去，两个有界响应之差在 \([-1,1]\) 内。共同高斯谱的协方差算子范数至多 \(7/6\)，高斯 Poincaré 给 \(b^0\) 的带权 \(L^2\) 常数至多 \(\nu\sqrt{7/6}\)。因此对任意确定有限权重，\(V\) 的带权 \(L^2\) 常数至多 \(\sqrt p+p(1+\nu\sqrt{7/6})\le3\sqrt p\)。换言之，\(d\sigma_V\le9p\,d\theta/(2\pi)\)。[原漂移分解与正交支付](https://github.com/paynebrian713-stack/BRK/blob/40f939a9d7f385830676fdce7253946e524235cd/research/bl01/u1-directional-block-variance-20261206.md#L116)

把 (4) 的两项分别送入 (2)。令 \(w_M=R_M/(1+\gamma\log R_M)^2\)。由 (3)，两项使用的谱权重均与 \(w_M\) 等价。低频变量代换 \(u=\log(1/|\theta|)\) 给

\[
 \int w_M\,\frac{d\theta}{2\pi}
 \le 1+\frac{\log M}{1+\gamma\log M}.
\]

这一步在 \(|\theta|<1/M\) 的常值段支付 \((1+\gamma\log M)^{-2}\)，在 \(1/M\le|\theta|\le1\) 积分 \((1+\gamma u)^{-2}\)。对 \(V\) 的切口能量求平方根，再用切口向量的三角不等式及反三角不等式，得 (1) 第一行，其中 \(3\sqrt{128}\cdot(6/5)<41\)。漂移的切口能量则精确为

\[
 \mathcal D_M=\alpha^2p^2\int F_M|S_M|^2\,d\sigma_e
 \asymp \alpha^2p^2\int w_M\,d\sigma_e .
\tag{5}
\]

这一归约保留了真实平稳 \(e\) 的时间相关，也允许两个成分彼此相关。

## 4. 有限块形式和只用可见记录的检验

令 \(P_r(\theta)=r^{-1}|\sum_{k=0}^{r-1}e^{\mathrm i k\theta}|^2\)，则
\(\mathcal V_X(r)=\int P_r\,d\sigma_X\)。有

\[
 w_M(\theta)\asymp
 \sum_{j=0}^{J}\frac{P_{2^j}(\theta)}{(1+\gamma j\log2)^2}.
\]

下界取 \(2^j\) 为不超过 \(R_M\) 的最大二进尺度，此时相位在一个长度至多 1 的区间内，故 \(P_{2^j}\ge2^j/4\)。若 \(R_M=1\)，取 \(P_1=1\)。上界在 \(2^j\le R_M\) 用 \(P_{2^j}\le2^j\)，分母比至多 \((1+\gamma\log(R_M/2^j))^2\)，被二进几何级数吸收。对 \(2^j>R_M\)，用 \(P_{2^j}\le \pi^2/(2^j|\theta|^2)\) 和单调分母。当 \(|\theta|\ge1\)，这一段由 \(\pi^2/2^j\) 的级数控制。当 \(R_M=M\)，这一段为空。代入 (5) 即得 (1) 第二行。相同论证在 \(\gamma=0\) 给 \(\int F_M\,d\sigma_X\asymp\sum_{j=0}^J\mathcal V_X(2^j)\)。

再令 \(\eta_i=(Z_i-p)Y_i\)。按读出后生成旗标的时序，\(\eta_i\) 两两正交、方差为 \(p(1-p)\)，且 \(L=pY+\eta\)。其切口能量用 \(\sum_{i=0}^{M-1}\sum_{\ell=i+1}^M \ell^{-2}=\mathsf H_M\) 精确计算。于是可用实际读出的块方差进行如下比较。

\[
 \left|\sqrt{\mathcal E_M}
       -\alpha p\left(\int F_M\,d\sigma_Y\right)^{1/2}\right|
 \le \alpha\sqrt{p(1-p)\mathsf H_M},
 \qquad
 \int F_M\,d\sigma_Y\asymp \sum_{j=0}^{J}\mathcal V_Y(2^j).
\tag{6}
\]

在 #290 的固定阈下负载族中，取 \(K=\lceil1/p\rceil\)、\(\Lambda=\alpha p\sum_{K<\ell\le M}1/\ell\le B<B_*\)。此时 \(\alpha p\mathsf H_M\le B+\alpha p\mathsf H_K\)，(6) 的右侧统一有限。所以判别切口能量也可以只看可见读出的这些块方差。该检验使用较长的历史用于分析，评分器仍使用原来的可见后缀。

在同一阈下族，取满足 #290 的小 \(p\) 条件。其长滞后相位界为 \(O_{\alpha,B}(p\mathsf H_K)\)，短滞后的独立旗标给相位均方至多 \(\alpha^2(p^2\mathsf H_K^2+2p)\)。二者合得 \(\|h_i\|_2=O_{\alpha,B}(\sqrt p)\)。该界从普通启动转到平稳律，由固定 \(M\) 的同驱动静默耦合在有限载体块上通过极限。由于 \(\|e_i\|_2\le(\nu+c)\|h_i\|_2\)，有 \(\sigma_e([-\pi,\pi])=O_{\alpha,B}(p)\)。因此 (5) 中 \(|\theta|\ge p^3\) 的部分已经一致有界，因其权重至多 \(p^{-3}\)。尚待估计的是真实漂移在 \(|\theta|<p^3\) 内的带权质量。[原阈值下旧相位界](https://github.com/paynebrian713-stack/BRK/blob/d698dc38ee83d8b4ac7814ec0f6f8e8083353002/research/bl01/u1-directional-visible-posterior-and-signed-risk-20261206.md#L108) · [同驱动固定截断极限](https://github.com/paynebrian713-stack/BRK/blob/ea65295347dbe25d047363780e2fff2909072043/research/bl01/u1-directional-fixed-strength-visible-memory-decay-20261206.md#L50)

## 5. 删旧率的承接及低频反例

在原平稳律上，跨切口互信息由 \(C_W+\mathcal E_M/3\) 控制，\(C_W=2401/819200\)。令 \(\Delta^\star_m\) 为保留最近 \(m\) 位相对全可见史的最优平方风险差。#292 的条件信息链给

\[
 \Delta^\star_m\le\frac{2(C_W+\mathcal E_M/3)}{m+1}.
\tag{7}
\]

因此若在一个阈下负载族上支付了 (1) 的漂移块和，平稳 \(1/m\) 常数便随之统一。若 \(\mathcal V_e(r)\le A/p\)，用
\(\sum_{j\ge0}(1+\gamma j\log2)^{-2}\le1+1/(\gamma\log2)\)，即可得到只依赖 \(\alpha,A\) 的常数。绝对反馈范围内，原 PR #276 的确定权重二阶界给出这种费用。为将该界用于这里的平稳 \(e\)，令普通启动的回归过去在固定有限评分块前逐步增长。热谱的有限过去回归均值在 \(L^2\) 中趋于整段过去回归均值，条件方差也收敛。给定整段过去热谱后，过去的读出与旗标只携带独立辅助量，故不改变当前热谱的条件律。由条件高斯响应的 Lipschitz 界及同驱动相移收敛，(4) 中的 \(e\) 是普通启动漂移的有限块 \(L^2\) 极限。在更宽的有符号族中，(1)、(5) 和 (6) 指出仍需核查的块方差。[原绝对范围的漂移方差](https://github.com/paynebrian713-stack/BRK/blob/18ca2a3065a1cd3a8d319ecb9fff02a845caedda/research/bl01/u1-directional-drift-thermal-innovations-20261206.md#L16) · [原平稳条件信息链](https://github.com/paynebrian713-stack/BRK/blob/ea65295347dbe25d047363780e2fff2909072043/research/bl01/u1-directional-fixed-strength-visible-memory-decay-20261206.md#L103)

单窗均方小与每个固定 \(M\) 各自有指数混合，仍容许上述块和变大。取平稳公平符号 \(X_j\)，每窗以 \(1/M^2\) 的概率独立反号，设置对照漂移 \(e_j^{\rm toy}=d_pX_j\)。对 \(M\ge4\)，当 \(r\le M\)，两窗相关在这段内至少为 \(1/2\)。从而 \(\mathcal V_{e^{\rm toy}}(r)\ge d_p^2 r/2\)。最大二进尺度至少为 \(M/2\)，所以 (1) 中该尺度的费用至少为一常数乘

\[
 \frac{\alpha^2p^2d_p^2 M}{(1+\gamma\log M)^2}.
\]

即使 \(d_p\) 随 \(p\) 按任一固定正幂趋零，取 \(M\) 在阈下允许的 \(e^{B/(\alpha p)}\) 尺度，该费用仍可发散。这个对照针对单窗或逐截断估计的推理。原实际漂移仍由 (4) 的条件化定义给出。

## 6. 资源、复算和接续

本轮的谱测度、漂移、切口投影及块估计均为证明变量。原装置先报告再擦写，两只持久位及独立的激活辅助位供给沿用原协议。每窗读出作用量及脉冲范数上界分别为 \(\pi/12\) 和 \(\arcsin\sqrt p\)。有限物理覆盖仍按 \(M\) 给定。

精确有理复算采用单位圆上的有理点，含零角、负实轴与 \(|\theta|\) 约为 \(1/M\) 的频段。通过 67 组切口权重比较、201 组带符号解算核的二进尺度比较、45 组展开后的协方差恒等式、7 组旗标能量计数和 24 组慢翻转对照的块方差下界。二进尺度的分母用 \(2/3<\log 2<7/10\) 夹逼。这些复算核对核估计及计数，实际 \(U(1)\) 的结论由解析推导给出。

BRK 接口未开放 BL-01 契约与前沿，独立形式验收和装置实测待完成。已经支付的是实际创新占用的切口平方和，以及阈下漂移的高频部分。下一步可控制同一实际平稳律在慢尺度上的块方差，或用只观察 \(Y\) 的 (6) 直接支付切口。阈值下的全量统一常数、普通启动的统一进入尺度和原稿 §5.4 保留其证明义务。
