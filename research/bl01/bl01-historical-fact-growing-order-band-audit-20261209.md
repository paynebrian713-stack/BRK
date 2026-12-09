# BL-01｜增长阶数的带内读出严格推进判别指数

日期 2026-12-09（Asia/Shanghai）。接手基准 `256ce0f82a2d0cb3b07f98e6cf0fb859503b40d1`。直接接续 [#394 完整翻转热态及端点](https://github.com/paynebrian713-stack/BRK/blob/c680252a5745b3b06ae43e82b98091e1df6f5aee/research/bl01/bl01-historical-fact-thermal-flip-endpoint-20261209.md)。证据为解析证明与内部复算。

**在原有限数带内，按固定正比例提高差分阶数，可以取得严格为正的平方证据指数增量。** 构造用二项正交多项式控制投影范数，并令整个带内组合的基态翻转振幅同号。保留真实邻窗噪声后，在严格窄于 #394 端点的一个显式区间内，联合迹距离仍趋于 \(2\)。对每个该区间内的固定带宽系数，可预先固定邻窗数，每个目标只读一次。

## 1. 原对象与新指数

沿用原零荷 \(U(1)\) 热浴、网格、标签 \(Y\) 的首读与可逆交接。原局域翻转酉为 \(u=\operatorname{sgn}(R)\)，第 \(j\) 位的实际通道为 \((1-p_j){\rm id}+p_j\operatorname{Ad}_{u_j}\)。固定
\[
 \lambda_j=j^{-3/4},\qquad p_j=\lambda_j/2,\qquad
 K_j=\max(1,\lfloor\xi\log(ej)\rfloor).
\]
有限带输出保留 \(0,\ldots,K_j-1\) 的全部相干及一个溢出标记。\(d_N\) 是这批输出在原态与实际带噪态之间的全前缀迹距离，原事实标签核对的平方风险为零。[实际交接](https://github.com/paynebrian713-stack/BRK/pull/371) · [有限数带输出](https://github.com/paynebrian713-stack/BRK/pull/377)

参考态中左右各 \(L\) 个邻窗通过真空事件的概率为 \(q_L>0\)。目标条件态 \(\rho_L\) 的两个正交分量给出原 #392 的热尾比率 \(r_{R,L}<r_{P,L}\)，记
\[
 b_L=(r_{P,L}+r_{R,L})/2,\qquad
 \eta_L=(r_{P,L}-r_{R,L})/2,\qquad t_L=1-\eta_L,\qquad
 T_L=\log\frac{1+\eta_L}{t_L},\qquad
 a_{{\rm H},L}=\log\frac{t_L^2}{b_L(1+\eta_L)} .
\]
\(b_L<49/149\)、\(0<\inf_L\eta_L\le\sup_L\eta_L<1/6400\)，\(T_L<1/3000\)。还可用 \(b_L>1/2500\)。这是因为 \(g_{R,L}\ge\nu-\delta>1/2\) 且
\[
 r_{R,L}\ge\frac{\nu-1/2-\delta}{\nu+1/2}
    >\tfrac12(1/870-1/3200)>1/2500,\qquad \delta=\nu/3200 .
\]
这些参数有由原协方差 Schur 补确定的极限。[#392 条件协方差及温度界](https://github.com/paynebrian713-stack/BRK/blob/ad61ee3ba0f2a8fdcd9fb1b5d5dc546fe826bfb6/research/bl01/bl01-historical-fact-cold-quadrature-band-effect-20261209.md#1-同一协议和真空条件协方差)

定义两个组合因子及正增量参数
\[
 U_L=1+\frac{1+\eta_L}{b_L},\qquad V_L=1+\frac{1+\eta_L}{t_L}=\frac2{t_L},
 \qquad \tau_L=\eta_L\frac{V_L^4}{U_L^2},\qquad
 a_{{\rm K},L}=a_{{\rm H},L}+\tfrac12\log(1+\tau_L).
 \tag{1}
\]
这里 \(U_L\) 与 \(V_L\) 分别来自参考概率上界和翻转振幅下界。由 \(V_L^2<198/49<U_L<4096\) 得 \(0<\tau_L<\eta_L\)。令 \(a_{{\rm K},\infty}=\lim_{L\to\infty}a_{{\rm K},L}\)。式 (1) 的极限由原参考态计算，且
\[
 a_{{\rm H},\infty}<a_{{\rm K},\infty}<a_{\rm stab}.
 \tag{2}
\]
后一不等式可用 \(e^{-a_{{\rm H},L}}>b_L\) 和 \(b_L/r_{R,L}=1+\eta_L/r_{R,L}>1+3\eta_L>\sqrt{1+\tau_L}\)，所以 \(e^{-a_{{\rm K},L}}>r_{R,L}\)，该严格不等式在极限亦成立。#390 的 \(a_{\rm stab}\) 严格大于 \(-\log r_{R,\infty}\)。这里的 \(a_{{\rm K},L}\) 是本构造证明出的指数下界。[#390 稳定上界](https://github.com/paynebrian713-stack/BRK/blob/96e1b5d506f8bee34f587f3106f4dee0f81c3fbd/research/bl01/bl01-historical-fact-colored-band-stability-20261209.md)

## 2. 二项正交多项式给线性阶差分

以下先固定 \(L\)，省略其下标。取奇数 \(k=2n+1<K_j\)。#392 的 \(v_k\) 在数级 \(k-2\ell\) 的系数为
\[
 a_{k,\ell}=\sqrt{\frac{k!}{(k-2\ell)!}}\frac{(\eta/2)^\ell}{\ell!},
 \qquad 0\le\ell\le n .
\]
令 \(\vartheta=\eta/(1+\eta)\)。对 \(0\le d\le n\)，用归一为 \(P_{n,d}(0)=1\) 的 Krawtchouk 多项式
\[
 P_{n,d}(\ell)
    =\sum_{i=0}^d(-1)^i\binom di \frac{(\ell)_i}{(n)_i\vartheta^i}.
 \tag{3}
\]
这里 \((x)_i=x(x-1)\cdots(x-i+1)\)，\((x)_0=1\)。若 \(X\sim{\rm Bin}(n,\vartheta)\)，有
\[
 \mathbb E P_{n,d}(X)^2=\frac{\eta^{-d}}{\binom nd}.
 \tag{4}
\]
可把 \(X\) 写成 \(n\) 个独立 Bernoulli 之和。式 (3) 是对所有大小为 \(d\) 的指标集，平均各集上因子 \(1-X_m/\vartheta\) 的乘积。不同集合的乘积交叉项含有一个独立中心化因子，期望为零。对角项的期望为 \(((1-\vartheta)/\vartheta)^d=\eta^{-d}\)。[Krawtchouk 二项正交权](https://dlmf.nist.gov/18.19#T1)

令 \(w_{k,d}\) 的第 \(k-2\ell\) 个数态系数为 \(a_{k,\ell}P_{n,d}(\ell)\)，并取归一秩一效果 \(E_{k,d}=|w_{k,d}\rangle\langle w_{k,d}|/\|w_{k,d}\|^2\)。它完全位于原有限带。由下移两级的系数比，
\[
 w_{k,d}=\sum_{i=0}^d c_i v_{k-2i},\qquad
 c_i=(-1)^i\binom di(1+\eta)^i G_{n,i},\qquad
 G_{n,i}=\prod_{m=0}^{i-1}\left(1+\frac1{2(n-m)}\right)^{1/2}.
 \tag{5}
\]
对 \(d\le n/2\)，\(1\le G_{n,i}\le C\)。式 (5) 保留了交替符号，也控制了增长阶数下每个系数的误差。

设 \(c_m^{(0)}=\binom{2m}{m}/4^m\)。奇数带内权重恰满足
\[
 a_{k,\ell}^2=\binom n\ell^2 \eta^{2\ell}
 \frac{(2n+1)c_n^{(0)}}{(2(n-\ell)+1)c_{n-\ell}^{(0)}} .
\]
末比率至多 \(C\sqrt{n+1}\)。写 \(\mu_\ell=\Pr(X=\ell)\)，则 \(\binom n\ell\eta^\ell=(1+\eta)^n\mu_\ell\)。用二项分布的 \(\sup_\ell\mu_\ell\le C_\vartheta/\sqrt{n+1}\)，消去末比率的 \(\sqrt{n+1}\)。再用式 (4) 得
\[
 0<\|w_{k,d}\|^2\le C_\vartheta(1+\eta)^k\,\frac{\eta^{-d}}{\binom nd}.
 \tag{6}
\]
这些常数可以对原 \(L\) 参数族选取。式 (6) 的上界中，\(\binom nd\) 在 \(d\) 随 \(n\) 线性增长时控制指数。

## 3. 分账计算参考概率和翻转信号

由 #394 的精确参考正交性 \(\langle v_k,\rho_L v_l\rangle=c_L b_L^k\mathbf1_{k=l}\)，式 (5) 给
\[
 A=\operatorname{Tr}(\rho_L E_{k,d})
   \le A^+:=C\frac{b^k U^{2d}}{\|w_{k,d}\|^2}.
 \tag{7}
\]
这里 \(\sum_i\binom di^2 z^{2i}\le(1+z)^{2d}\)，取 \(z=(1+\eta)/b\)。对翻转态，\(\rho_L\succeq c|0\rangle\langle0|\) 由原正相干位移密度给出。由 #392 的带符号积分，对充分大的奇数 \(k-2i\)，基态翻转振幅 \(\langle v_{k-2i},u|0\rangle\) 的符号为 \((-1)^{n-i}\)，模至少 \(c k^{-3/4}t^{k/2-i}\)（\(i\le d\le n/2\)）。式 (5) 的符号使这些振幅相加，可对完整的翻转态取下界
\[
 B=\operatorname{Tr}(u\rho_Lu E_{k,d})
   \ge B^-:=c\frac{k^{-3/2}t^k V^{2d}}{\|w_{k,d}\|^2}.
 \tag{8}
\]
这样 \(U^{2d}\) 的参考成本与 \(V^{2d}\) 的信号增益分别保留。目标效果只使用一个有限带内秩一投影，仍可用初始读出位和积分控制范数为 \(\pi/2\) 的投影耦合实现。[#392 的带符号基态积分](https://github.com/paynebrian713-stack/BRK/blob/ad61ee3ba0f2a8fdcd9fb1b5d5dc546fe826bfb6/research/bl01/bl01-historical-fact-cold-quadrature-band-effect-20261209.md#原符号翻转的可用信号) · [#394 的参考矩阵元恒等式](https://github.com/paynebrian713-stack/BRK/blob/c680252a5745b3b06ae43e82b98091e1df6f5aee/research/bl01/bl01-historical-fact-thermal-flip-endpoint-20261209.md#2-整个翻转热态的精确化简)

**选阶。** 令 \(\theta=\tau/(1+\tau)\)，\(d=\lfloor n\theta\rfloor\)。\(\theta\) 为预先确定的正比例，且 \(d<n/2\)。二项概率在该整数处的 Stirling 下界给
\[
 \binom nd\,\tau^d=(1+\tau)^n
      \Pr({\rm Bin}(n,\theta)=d)\ \ge\ c(1+\tau)^n/\sqrt{n+1}.
 \tag{9}
\]
结合式 (6)–(9)，
\[
 \frac{(B^-)^2}{A^+}
   \ \ge\
 c k^{-3} e^{a_{\rm H} k}\binom nd
                  \left(\eta\frac{V^4}{U^2}\right)^d
   \ \ge\ c' k^{-7/2}e^{a_{\rm K} k}.
 \tag{10}
\]
这是参考、信号与归一化三项合并后的指数改进。在式 (10) 的预算中，若 \(d=o(n)\)，则 \(\log\binom nd+d\log\tau=o(n)\)。本次证得的指数增量来自 \(d/n\to\theta>0\)。由 \(\eta V^2\ge\tau\)，式 (6)、(8)、(9) 给 \(B^-\ge c k^{-2}e^{-T k}\)。同时
\[
 A^+/B^-\le C k^{3/2}(b/t)^k (U/V)^{2d}\le C k^{3/2}2^{-k}.
 \tag{11}
\]
最后一步用 \(2d/k\le\theta<1/6400\)，\(U<4096\)，\(b<1/3\)，并用 \(4096^{1/6400}<4/3\) 与 \(1/t<9/8\)。

## 4. 两侧带噪的真实报告仍给更窄带宽

固定 \(L\) 后取互不相交的连续 \(2L+1\) 窗块。目标中心 \(j\) 取 \(k_j<K_j\) 的最大奇数，按式 (9) 选阶。其它位置各读取一次真空旗标。块报告取这些结果的逻辑与，使用一位工作记录。有限个过早的小带宽块可跳过。参数及选块在读取前冻结。

参考报告成功率为 \(a_j=q_L A_j\)，仅翻转目标位时是 \(b_j=q_L B_j\)。令 \(\pi_j=\prod_{i\in j+B_L}(1-p_i)\)，\(\epsilon_j=1-\pi_j\le C_L p_j\)。在真实带噪模型中
\[
 m_j=(1-p_j)\pi_j a_j+p_j\pi_j b_j+R_{0,j}+R_{1,j},\qquad
 0\le R_{0,j}\le(1-p_j)\epsilon_j,\quad 0\le R_{1,j}\le p_j\epsilon_j.
\]
两类余项含有至少一处邻窗翻转。四项来自原通道的凸混合展开。由式 (11)，对充分大的 \(j\) 有
\[
 \Delta_j=m_j-a_j\ge c p_j q_L B_j^->0,\qquad
 m_j\le q_L A_j^+ + C_L p_j .
\]
这保留了全真空通过率和邻窗翻转，比较的是原参考热浴前缀及原通道作用后的输出。由两项分母和式 (10)–(11)，实际逐块平方证据满足
\[
 \frac{\Delta_j^2}{m_j}\ \ge\
 c_L\min\left\{
 q_L p_j^2 k_j^{-7/2}e^{a_{{\rm K},L} k_j},
 q_L^2 p_j k_j^{-4}e^{-2T_L k_j}\right\}.
 \tag{12}
\]

在 \(1/(2a_{{\rm K},L})<\xi\le1/(2a_{{\rm H},\infty})\) 时，\(k_j=\xi\log(ej)+O(1)\)。第一项的 \(j\) 幂次 \(-3/2+\xi a_{{\rm K},L}>-1\)。第二项的幂次 \(-3/4-2\xi T_L>-1\)，因为 \(\xi<1/2\) 且 \(T_L<1/3000\)。两项的逐点最小在该固定间隔上不可和。

给定原相关的 Gaussian 位移，不相交的报告块条件独立。各位移块的谱底一致为正，跨块协方差行和由原分离核的指数衰减控制。使用 Gaussian 最大相关系数的行和，以 \(\Delta_j/m_j\) 加权充分大中心的完整块报告。若 \(S_N\) 是这些块的 \(\sum_j\Delta_j^2/m_j\)，两模型加权均值差为 \(S_N\)，方差各至多 \(C_L S_N\)。中点判别给 \(d_N\ge2(1-C_L'/S_N)_+\)。该环节与 #394 的固定局域效果比较相同，并保留原浴的跨窗相关。[Gaussian 块最大相关](https://fa.ewi.tudelft.nl/~veraar/research/papers/Gebelein.pdf) · [#394 的同浴判别](https://github.com/paynebrian713-stack/BRK/blob/c680252a5745b3b06ae43e82b98091e1df6f5aee/research/bl01/bl01-historical-fact-thermal-flip-endpoint-20261209.md#4-实际带噪前缀的端点判别)

对每个 \(1/(2a_{{\rm K},\infty})<\xi\le1/(2a_{{\rm H},\infty})\)，由 \(a_{{\rm K},L}\to a_{{\rm K},\infty}\) 可预先取一个固定 \(L\)，使上面条件成立。因此新证得
\[
 \boxed{\quad \frac1{2a_{{\rm K},\infty}}<\xi\le\frac1{2a_{{\rm H},\infty}}
 \quad\Longrightarrow\quad
 d_N\longrightarrow2,\qquad \sum_j(1-\mathsf F_{{\rm one},j})<\infty.\quad}
 \tag{13}
\]
逐窗结论来自 \(\xi<1/(2a_\nu)\) 和 [#381 的原逐窗预算](https://github.com/paynebrian713-stack/BRK/blob/257d1f387d5174f93eaac5f0c245c300f49e2259/research/bl01/bl01-historical-fact-band-coherence-and-tail-20261209.md)。若联合输出另带 \(Y\)，边缘化保留判别下界。实际读数和原平方核对使用同一运行协议。

## 5. 证据范围和后继

- 本稿给增长阶数的显式可实现效果，证得较窄带宽的充分判别区间。其下端点 \(1/(2a_{{\rm K},\infty})\) 及整个有限带输出的最优阈值继续开放。#390 的稳定界与本构造之间仍有严格间隔。
- 有理复算核查了二项正交范数、奇数带内权重比、下移系数、参考和信号的指数合成。原模板的两个求积分辨率给出约 \(2.5\times10^{-11}\) 的指数增量和约 \(2.9\times10^{-12}\) 的带宽系数降幅。严格增量来自解析式 (1) 和 (10)，有限轮所需样本量尚待量化。BRK 未取得可用于 BL-01 的当前形式回执，尚无独立形式验收或同行复核。
- 后继可计算增长阶数时式 (6) 的精确指数，并用 #394 的完整翻转热态恒等式替代式 (8) 的基态贡献，检验当前差分族的实际最优阶数和下端点。完整 Type III 浴、原 §5.4 命题 4、#162 的原未来探针及有限 Weyl 实现仍是各自的证明义务。
