# BL-01｜同一浴的有限能带联合稳定性上界

日期 2026-12-09（Asia/Shanghai）。接手基准 `ea0d9f49a2f6f207d15d58a99588730cc62cf07d`。直接前件是 [#387 真空邻窗的端点判别](https://github.com/paynebrian713-stack/BRK/blob/3bea76219f072e42c046a47dee4417b4ab0f6cd3/research/bl01/bl01-historical-fact-vacuum-neighborhood-endpoint-20261209.md) 和 [#381 有限带保真预算](https://github.com/paynebrian713-stack/BRK/blob/257d1f387d5174f93eaac5f0c245c300f49e2259/research/bl01/bl01-historical-fact-band-coherence-and-tail-20261209.md)。证据为解析推导和内部复算。

在原 \(U(1)\) 浴、原交接和同一有限能带审计输出上，得到一个更宽的稳定区间，适用于任意联合测量。控制指数所需的占据数减量由跨窗协方差的二次项给出。区分端与稳定端的剩余区间仍有严格正宽度。

## 1. 命题与冻结的消费者

沿用原间距 \(8\)、逆温度 \(2\pi\)、模板 \(f,f'\) 所定义的各退位振子。在每个宽度 \(K_j\ge1\) 的输出中保留数级 \(0,\ldots,K_j-1\) 的全部相干，合并其余数级为一个溢出结果，通道记作 \(\mathcal C_{K_j-1}\)。也可取 \(K_j=\infty\)，此时保留对应的完整振子。与参考态比较的是真实退位前缀，去相干通道为
\[
 {\cal T}_{\lambda_j}=(1-p_j)\operatorname{id}+p_j\operatorname{Ad}_{u_j},
 \qquad p_j=\lambda_j/2,\quad 0\le\lambda_j\le1,\quad u_j=2Q_j-1 .
\]
写 \(d_N\) 为全部相应输出的迹距离，最大值为 \(2\)。原事实 \(Y\) 的核对按原协议仍为零平方风险。在联合输出另带 \(Y\) 的情况下，以下上界也成立。[#371 原实际交接](https://github.com/paynebrian713-stack/BRK/pull/371) · [#377 原有限输出](https://github.com/paynebrian713-stack/BRK/pull/377)

设 \(V\) 是原热态在整条窗格上的对称协方差算子，\(V_{jj}=\nu I_2\)。沿用
\[
 n_\nu=\nu-\tfrac12,\qquad \delta=\nu/3200,\qquad
 n_\nu>\nu/870,\qquad
 \sup_i\sum_{k\ne i}\|V_{ik}\|<\delta .
\]
令 \(P=V-\tfrac12 I\)，\({\cal I}=\mathbb Z\setminus\{0\}\)，\(C=V_{0{\cal I}}\)，并定义
\[
 \begin{aligned}
 D_{\rm coh}&=C P_{{\cal I}{\cal I}}^{-1} C^{\mathsf T},
 & \gamma&=\lambda_{\max}(D_{\rm coh}),
 & n_c&=n_\nu-\gamma,\\
 r(x)&=\frac{x}{1+x},
 & g_\star&=n_c-r(n_c)\gamma,
 & a_{\rm stab}&=\log(1+1/g_\star).
 \end{aligned} \tag{1}
\]
由 \(P\succeq(n_\nu-\delta)I>0\) 得 \(\gamma\le\|C\|^2/(n_\nu-\delta)<\delta^2/(n_\nu-\delta)\)，从而 \((1+r(n_c))\gamma<3\delta/4\) 及 \(g_\star>0\)。

**稳定性命题。** 对每个固定 \(0<g<g_\star\)，存在整数 \(m\ge1\) 与常数 \(A_g<\infty\)，只随原浴和 \(g\) 变化。令
\[
 h(\lambda)=\frac{\lambda}{\sqrt{\log(e/\lambda)}}\quad(\lambda>0),\qquad h(0)=0,\qquad
 w_g(\lambda,K)=\min\{h(\lambda),\lambda^2r(g)^{-K}/K\},\qquad
 w_g(\lambda,\infty)=h(\lambda).
\]
对任意预设带宽与噪声序列、任意 \(J,N\ge1\)，有
\[
 \begin{aligned}
 b_{J,N}&=\prod_{1\le j\le N,\ j<J}(1-\lambda_j/2),\\
 d_N&\le 2(1-b_{J,N})+
       2b_{J,N}\min\left\{1,\sqrt{A_g\,m\sum_{J\le j\le N}w_g(\lambda_j,K_j)}\right\}.
 \end{aligned} \tag{2}
\]
特别地，\(\sum_j w_g(\lambda_j,K_j)<\infty\) 蕴含 \(\sup_N d_N<2\)。证明中的分组使用相同的参考协方差，装置按原顺序运行，原噪声在每个位上都保留。

## 2. 间隔分组允许热种子接近其极限

\(P\) 的 Fourier 符号是
\[
 P(\theta)=n_\nu I_2+\sum_{\ell\ge1}
        (M_\ell e^{i\ell\theta}+M_\ell^{\mathsf T}e^{-i\ell\theta}),\qquad
 M_\ell=V_{0,\ell}.
\]
如 #387 的式 (3)，\(M_\ell\) 是指数核的块和，其各项随 \(\ell\) 至少按 \(e^{-8\ell}\) 衰减。用 #381 的原权重 \(b_h=h\cosh^2(h/2)(1/4+h^2/24)\)，
\[
 S_1=2\sum_{\ell\ge1} e^\ell\|M_\ell\|
 \le \frac e{1-e^{-7}}\,2\nu\sum_{h\ge1}b_h e^{-8h}
 <3\delta<n_\nu .
\]
对每个中心 \(i\)，用范数 \(\sum_k e^{2|k-i|}|x_k|^2\) 的平方根。非对角部分的加权行和与列和均至多 \(S_1\)，故其中的逆由 Neumann 级数控制。把逆作用于支持在 \(i\) 的向量，得到
\[
 \|(P^{-1})_{ki}\|\le(n_\nu-S_1)^{-1}e^{-|k-i|}.
\]
同时 \(H=(P^{-1})_{00}\) 是固定的对角块。Schur 补及 Fourier 对角化给
\[
 H^{-1}=n_\nu I_2-D_{\rm coh},\qquad
 H=\frac1{2\pi}\int_{-\pi}^{\pi}P(\theta)^{-1}\,d\theta .
 \tag{3}
\]
所以 \(n_c=1/\|H\|\) 是可由原浴计算的常数。

对间隔至少 \(m\) 的任意位置集合 \(A\)，以 \(Q_A\) 表示其坐标投影，定义
\[
 \varepsilon_m=\frac{2e^{-m}}{(n_\nu-S_1)(1-e^{-m})},\qquad
 n_m=(\|H\|+\varepsilon_m)^{-1}.
\]
\(\|Q_A P^{-1} Q_A\|\le\|H\|+\varepsilon_m\)，因为两侧第 \(h\) 个位置至少相距 \(hm\)。非零奇异值的平方给 \(\|P^{-1/2}Q_A P^{-1/2}\|=\|Q_A P^{-1}Q_A\|\)，于是
\[
 P-n_mQ_A\succeq0,\qquad n_m\uparrow n_c .
 \tag{4}
\]
若 \(A\) 至少有一个位置，并要求 \(P-tQ_A\succeq0\) 且 \(t\ge0\)，对那个位置的对角逆块测试便得 \(t\le n_c\)。因此这里的极限热占据数也是这种正位移分解可给单个活动位的上限。

式 (4) 限制到任意有限前缀后，给出原态的精确 Gaussian 位移表示。活动位的独立种子是占据数 \(n_m\) 的热密度，旁观位的种子是真空。位移的实协方差为 \(P-n_mQ_A\) 的对应主块，活动位的复振幅由 \(\alpha_j=(z_{j,1}+iz_{j,2})/\sqrt2\) 给出，其边缘为均方 \(\beta_m=n_\nu-n_m\) 的圆对称复 Gaussian。乘积种子与位移卷积的 Weyl 特征函数恰好还原 \(V\)。如果输出带 \(Y\)，先将位置 \(0\) 作为旁观位加入，再施加同一个原首读通道。位移和种子是证明中的混合表示，原浴、实际交接及审计者看到的输出均由原协议给定。[Gaussian 态与相干位移](https://arxiv.org/abs/1110.3234)

## 3. 在实际数带内求逆

这一步使用有限带 \(0,\ldots,K-1\) 的逆矩阵。对 \(n>0\)，令
\(\Theta(n)=(1-r(n))r(n)^{\mathsf N}\)，\(\sigma_\alpha=D(\alpha)\Theta(n)D(\alpha)^*\)，\(\tau_\alpha=u\sigma_\alpha u\)。令 \(S_K\) 为 \(\sigma_\alpha\) 在低数带的块，\(r=r(n)\)。由相干态积分，在幅度 \(z\) 上配方
\[
 -|z-\alpha|^2/n-|z|^2
 =-|z-\mu|^2/r-|\alpha|^2/(n+1),\qquad
 \mu=\alpha/(n+1).
\]
中心 complex Gaussian 的单项式矩正交，故
\[
 S_K=\frac{e^{-|\alpha|^2/(n+1)}}{n+1}
 T_K(\mu)\operatorname{diag}(r^\ell)_{0\le\ell<K}T_K(\mu)^*,
 \qquad
 (T_K(\mu))_{\ell k}=\binom{\ell}{k}\sqrt{k!/\ell!}\,\mu^{\ell-k}\quad(k\le\ell).
 \tag{5}
\]
严格上三角元素取零。它是有限多项式的平移矩阵，\(T_K(\mu)^{-1}=T_K(-\mu)\)。

现在平均 \(S_K^{-1}\)。若 \(\alpha\) 为均方 \(b<n+1\) 的圆对称复 Gaussian，平均逆为对角矩阵，且
\[
 \begin{aligned}
 (\mathbb E_b S_K^{-1})_{kk}
 &=\frac{n+1}{1-b/(n+1)}
     \sum_{\ell=k}^{K-1}r^{-\ell}\binom{\ell}{k}\,z_b^{\,\ell-k},
 & z_b&=\frac{b}{(n+1)(n+1-b)},\\
 \frac{1+z_b}{r}&=\frac{1}{r(n-rb)} .
 \end{aligned} \tag{6}
\]
逆矩阵的每一项用 \(\mathbb E_b[e^{|\alpha|^2/(n+1)}|\alpha|^{2t}/t!]=(1-b/(n+1))^{-1}(b/(1-b/(n+1)))^{t}\) 积分。非对角项因旋转对称消去。对角和的几何指数由式 (6) 精确给出。带内求逆先于位移平均，所得占据数为 \(n-r(n)b\)。

取本轮命题的固定 \(g<g_\star\)。由式 (4)，可先选有限 \(m\)，令 \(n=n_m,\ \beta=\beta_m\)，满足 \(n-r(n)\beta>g\)。再选足够大的有限 \(t>2\beta\)，使
\[
 b=\frac{\beta}{1-\beta/t}<n+1,\qquad n-r(n)b>g .
\]
比较 Gaussian 相干态密度可得
\[
 \sigma_\alpha\preceq c_t(\alpha)\Theta(n+t),\qquad
 c_t(\alpha)=\frac{n+t}{n}\exp(|\alpha|^2/t).
\]
\(\mathbb E_\beta c_t^2<\infty\)。\(\mathbb E_\beta c_t S_K^{-1}\) 由常数倍的 \(\mathbb E_b S_K^{-1}\) 给出，因为 \(c_t\) 对 Gaussian 密度的重新加权只改变其径向方差。

令 \(\widehat\sigma=\mathcal C_{K-1}(\sigma_\alpha)\)，\(\widehat\tau=\mathcal C_{K-1}(\tau_\alpha)\)。把 \(\operatorname{Tr}(\widehat\tau^2\widehat\sigma^{-1})\) 分为低带和溢出。低带的平方小于该低带块本身。对 \(u\Theta(n+t)u\) 使用 [#381 式 (2) 的数态对角界](https://github.com/paynebrian713-stack/BRK/blob/257d1f387d5174f93eaac5f0c245c300f49e2259/research/bl01/bl01-historical-fact-band-coherence-and-tail-20261209.md#2-一位的精确比较)，即第 \(k\) 个对角元至多 \(C_{n+t}(k+1)^{-3/2}\)。由式 (6)，低带平均贡献至多
\[
 C_t\sum_{\ell<K}r^{-\ell}\sum_{k=0}^{\ell}
     \binom{\ell}{k}z_b^{\,\ell-k}(k+1)^{-3/2}
 \le C_t'\sum_{\ell<K}r(n-rb)^{-\ell}(\ell+1)^{-3/2}
 \le C_g\, r(g)^{-K}K^{-3/2}.
 \tag{7}
\]
中间一步将内和除以 \((1+z_b)^\ell\)。所得二项分布的参数为 \(1/(1+z_b)\)。在其均值一半以下用指数小的 Chernoff 界，其余用 \((\ell+1)^{-3/2}\)。最后一步对几何加权和分半求和。

溢出项的分母至少 \(r(n)^K\)，因为 \(\sigma_\alpha\) 是 \(\Theta(n)\) 的酉共轭，任意秩 \(K\) 投影的权重均不超过前 \(K\) 个热本征值的总和。分子至多 \(C c_t(\alpha)^2/K\)，由 [#379 符号翻转的数尾](https://github.com/paynebrian713-stack/BRK/blob/722df841bb35adfe6cb4d7872c52132e4b7e2c83/research/bl01/bl01-historical-fact-logarithmic-noise-budget-20261209.md#2-锐符号翻转的真实数尾)。故其平均至多 \(C_g r(n)^{-K}/K\)。

对 \(\widehat\eta=(1-p)\widehat\sigma+p\widehat\tau\)，有限维相对熵满足
\[
 D(\widehat\eta\Vert\widehat\sigma)\le\operatorname{Tr}(\widehat\eta^2\widehat\sigma^{-1})-1
    =p^2\big[\operatorname{Tr}(\widehat\tau^2\widehat\sigma^{-1})-1\big].
\]
不等式可在两态的两个谱基间对 \(\log\) 作 Jensen，再用 \(\log(1+x)\le x\)。根忠实度 \(\mathsf F\) 满足 \(1-\mathsf F\le D/2\)。式 (7) 和溢出项给平均亏损 \(C_g\lambda^2r(g)^{-K}/K\)。另一方面，#379 的未截位 \(C h(\lambda)\) 估计在这个表示中也成立。其条件是热种子正温、位移二四阶矩有限、平均翻转态为原热边缘的翻转态，三项由式 (4) 给定。压带由数据处理继承该估计。于是每个活动位的平均根忠实度亏损至多 \(C_g w_g(\lambda,K)\)。[有限维忠实度与迹距离](https://johnwatrous.com/wp-content/uploads/TQI.pdf#page=169) · [#379 未截位的条件估计](https://github.com/paynebrian713-stack/BRK/blob/722df841bb35adfe6cb4d7872c52132e4b7e2c83/research/bl01/bl01-historical-fact-logarithmic-noise-budget-20261209.md#3-充分性相干截尾只用于估计忠实度)

## 4. 全前缀合成和区间推进

令 \(\Omega_N^0\) 表示原退位前缀。先只施加一个间隔组 \(A\) 的通道，并只压缩 \(A\) 的输出，可将其它位留作完整旁观系统。给定位移，双方在旁观位的状态相同，各活动位的根忠实度相乘。用迹范数凸性、忠实度和迹距离不等式，以及 \(1-\prod_j F_j^2\le 2\sum_j(1-F_j)\) 后，对平方根用 Jensen。得到这个比较的迹距离至多 \(2\sqrt{C_g\sum_{j\in A}w_g(\lambda_j,K_j)}\)。此处理允许旁观系统保有全部相关信息。

在 \(J\le j\le N\) 之间按模 \(m\) 分组。对尾段所有原通道逐组作望远镜差分。在加入一组的那一步，已加入的通道只作用于旁观位，故这些通道及其审计截断可放到上述一组比较之后。迹范数的通道收缩性给每步同一上界。三角不等式与 Cauchy–Schwarz 给尾段总距离至多 \(2\sqrt{C_g m\sum_{J\le j\le N}w_g(\lambda_j,K_j)}\)。所有步骤均放回原输出联合比较，分组只用于求上界。

真实前缀中，\(j<J\) 的翻转混合有权重 \(b_{J,N}\) 落在全部未翻转项。这一项正是尾段比较的实际态，其它项的迹距离至多 \(2\)。故得式 (2)。若总预算有限，可取固定 \(J\) 使整个尾段预算至多 \(1/(4A_g m)\)，从而对每个 \(N\) 有 \(d_N\le2-\prod_{j<J}(1-\lambda_j/2)<2\)。这个正间隔计入了有限首段的原噪声。

在 #387 的固定序列 \(\lambda_j=j^{-3/4}\)、\(K_j=\max(1,\lfloor\xi\log(ej)\rfloor)\) 上，凡 \(\xi<1/(2a_{\rm stab})\)，都可取某个 \(g<g_\star\) 使 \(\xi\log(1+1/g)<1/2\)。此时平方预算由 \(C j^{-3/2+\xi\log(1+1/g)}/\log(ej)\) 控制而可和。因此
\[
 \boxed{\quad 0<\xi<\frac1{2a_{\rm stab}}\ \Longrightarrow\ \sup_N d_N<2.\quad}
 \tag{8}
\]
对比 #387 的真空指数，设 \(D_{\rm vac}=C(P_{{\cal I}{\cal I}}+I)^{-1}C^{\mathsf T}\)，则 \(a_\infty=\log(1+1/(n_\nu-\lambda_{\min}(D_{\rm vac})))\)。正算子的逆差和 #384 的满秩交叉块给 \(0\prec D_{\rm vac}\prec D_{\rm coh}\)。又 \(g_\star>n_\nu-3\delta/4>n_\nu-5\delta/2\)。因此
\[
 \frac1{2a_-}<\frac1{2a_{\rm stab}}<\frac1{2a_\infty},\qquad
 0<a_{\rm stab}-a_\infty
 \le\frac{(1+r(n_c))\gamma}{g_\star(1+g_\star)} .
 \tag{9}
\]
其中 \(a_-\) 是 #381 的旧充分指数。稳定端严格向 #387 的区分端移动，剩余指数宽度由 \(\|C\|^2/(n_\nu-\delta)\) 控制。

## 5. 证据范围和后继

- 结论覆盖原有限带输出上的任意联合测量，也覆盖额外带原 \(Y\) 的经典输出。原核对分数仍为零。式 (8) 在稳定端使用严格不等式，式 (9) 之间的带宽区间及稳定端点继续开放。
- 内部复算核查有限相干态 Gram 矩阵的三角逆、圆 Gaussian 平均逆的系数及有效占据数、分组的 Schur 判据和尾段合成。另在原 bump 的两个求积分辨率核对 \(\gamma\) 的有限块与 Fourier 计算。求积时用 \(S(\theta)=P(\theta)-n_\nu I\)、\(B=\frac1{2\pi}\int S(\theta)P(\theta)^{-1}S(\theta)\,d\theta\) 及 \(D_{\rm coh}=B(I+B/n_\nu)^{-1}\) 直接计算减量。这一恒等式由 \(\int S(\theta)\,d\theta=0\) 和式 (3) 得到。实际前缀的结论由解析推导给出。BRK 服务当前未提供 BL-01 的可验收契约，尚无形式验收或独立同行复核。
- 下一个可检验的目标是缩短式 (9) 的剩余间隔。可用原有限带效应检验针对目标较冷正交分量的联合报告是否给出更强的区分端。完整 Type III 浴、原 §5.4 命题 4、#162 的原未来探针及可逆交接的有限 Weyl 实现仍有各自的证明义务。
