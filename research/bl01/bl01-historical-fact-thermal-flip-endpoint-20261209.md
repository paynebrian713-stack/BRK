# BL-01｜翻转热态的精确概率与带宽端点

日期 2026-12-09（Asia/Shanghai）。接手基准 `d31ef79ff16d7d114ef022f59bba86644448e6e4`。直接前件为 [#392 带内相干判别](https://github.com/paynebrian713-stack/BRK/blob/ad61ee3ba0f2a8fdcd9fb1b5d5dc546fe826bfb6/research/bl01/bl01-historical-fact-cold-quadrature-band-effect-20261209.md) 和 [#387 真空邻窗的极限估计](https://github.com/paynebrian713-stack/BRK/blob/3bea76219f072e42c046a47dee4417b4ab0f6cd3/research/bl01/bl01-historical-fact-vacuum-neighborhood-endpoint-20261209.md)。本稿为解析证明及内部复算。

**#392 投影的整个翻转热态概率可以精确化为一个各向同性的热态矩阵元。其指数与基态贡献相同，原投影在新端点的逐块证据仍可和。用同一有限数带内三个连续奇数级向量的二阶差分改造投影后，端点的逐块证据发散，联合迹距离趋于 \(2\)。** 改造后的目标位仍只读一次，邻窗均按原列带噪。

## 1. 原对象和所判定端点

沿用原 \(U(1)\) 热浴、原标签 \(Y\) 的实际交接与零平方核对风险。每个退位的数带保留 \(0,\ldots,K_j-1\) 的全部相干和一个溢出旗标。原去相干通道为 \((1-p_j)\operatorname{id}+p_j\operatorname{Ad}_{u_j}\)，其中 \(u_j=\operatorname{sgn}(R_j)\)，
\[
 \lambda_j=j^{-3/4},\qquad p_j=\lambda_j/2,\qquad
 K_j=\max(1,\lfloor\xi\log(ej)\rfloor).
\]
写 \(d_N\) 为前 \(N\) 个退位有限带联合输出的迹距离。本文只选择这些既有输出上的审计效果。[原可逆交接](https://github.com/paynebrian713-stack/BRK/pull/371) · [原有限能带](https://github.com/paynebrian713-stack/BRK/pull/377)

目标两侧各取 \(L\) 个窗口，记对称相对偏移集为 \(B_L\)。参考模型中全真空的概率为 \(q_L\ge s^{-2L}\)，\(s=\nu+1/2<149/100\)。其目标条件态 \(\rho_L\) 的协方差为 \(\operatorname{diag}(g_{R,L},g_{P,L})\)。沿用 #392 的
\[
 \begin{gathered}
 r_{R,L}=\frac{g_{R,L}-1/2}{g_{R,L}+1/2},\qquad
 r_{P,L}=\frac{g_{P,L}-1/2}{g_{P,L}+1/2},\qquad
 b_L=(r_{P,L}+r_{R,L})/2,\quad \eta_L=(r_{P,L}-r_{R,L})/2,\\
 A_L^\circ=\log\frac{1+\eta_L}{b_L},\qquad
 T_L=\log\frac{1+\eta_L}{1-\eta_L},\qquad
 a_{{\rm H},L}=A_L^\circ-2T_L,\qquad
 \xi_*=\frac1{2a_{{\rm H},\infty}} .
 \tag{1}
\end{gathered}
\]
这里 \(0<\inf_{L\ge1}\eta_L\le\sup_{L\ge1}\eta_L<1/6400\)，\(r_{P,L}<1/3\)，\(a_{{\rm H},L}<a_{{\rm H},\infty}\)。#387 的 Schur 补收敛和式 (1) 的光滑性给 \(a_{{\rm H},\infty}-a_{{\rm H},L}\le C e^{-8L}\)。有 \(T_L<1/3000\) 和 \(a_{{\rm H},\infty}>a_\infty>\log3>1\)。因此 \(\xi_*<1/2\)。所有这些常数在审计前由原浴确定。[条件协方差及严格大小](https://github.com/paynebrian713-stack/BRK/blob/ad61ee3ba0f2a8fdcd9fb1b5d5dc546fe826bfb6/research/bl01/bl01-historical-fact-cold-quadrature-band-effect-20261209.md#1-同一协议和真空条件协方差)

## 2. 整个翻转热态的精确化简

本节暂省略 \(L\)。令 \(t=1-\eta\)，\(\mathfrak r=b/t\)，\(\Theta_{\mathfrak r}=(1-\mathfrak r)\mathfrak r^{\mathsf N}\)。\(\mathfrak r\) 随 \(L\) 落在 \((0,1)\) 内的一个固定紧区间。原投影的未归一向量为
\[
 v_k=\sum_{\ell=0}^{\lfloor k/2\rfloor}
       \frac{(\eta/2)^\ell}{\ell!}
            \sqrt{\frac{k!}{(k-2\ell)!}}\,|k-2\ell\rangle,\qquad
 S_k=\|v_k\|^2=\frac1{2\pi}\int_{-\pi}^\pi(1+\eta\cos\theta)^k\,d\theta .
\]
用归一化 Hermite 波函数 \(\psi_k\) 的生成式，得到精确位置表示
\[
 v_k(x)=t^{k/2}\exp\!\left(\frac{\eta x^2}{2t}\right)
           \psi_k\!\left(\frac{x}{\sqrt t}\right).
 \tag{2}
\]
令 \(D_t f(y)=t^{1/4}f(\sqrt t\,y)\)，\(M_\eta f(y)=e^{\eta y^2/2}f(y)\)，则 \(D_t v_k=t^{k/2+1/4}M_\eta\psi_k\)。两种操作与 \(u=\operatorname{sgn}(y)\) 对易。这两种操作只用于化简二次型。实际效果在原有限带上是 \(v_k\) 的归一投影。[归一 Hermite 振子](https://dlmf.nist.gov/18.39#i)

由 Gaussian Wigner 函数作位置差的 Fourier 反演，
\[
 \rho(x,x')=\frac1{\sqrt{2\pi g_R}}
 \exp\!\left[-\frac{(x+x')^2}{8g_R}-\frac{g_P}2(x-x')^2\right].
\]
因此 \(M_\eta D_t\rho D_t^*M_\eta\) 的核仍为 Gaussian。其归一后的协方差是
\[
 g'_R=\frac{g_R}{t-2\eta g_R},\qquad g'_P=tg_P-\eta/2,\qquad
 \frac{g'_R-1/2}{g'_R+1/2}
  =\frac{r_R+\eta}{t}=\frac bt
  =\frac{r_P-\eta}{t}=\frac{g'_P-1/2}{g'_P+1/2}.
\]
分母 \(t-2\eta g_R=(1-r_P)/(1-r_R)>0\)。故这个核为 \(Z\Theta_{\mathfrak r}\)，\(Z=\sqrt{t/(t-2\eta g_R)}\)。式 (2) 所用的各 Hermite 向量均在相应乘法二次型的定义域内，右侧确为正迹类算子。令 \(c_L=\sqrt{(1-r_{R,L})(1-r_{P,L})}\)，有 \(\sqrt t\,Z(1-\mathfrak r)=c_L\)。从而对任意 \(k,l\)
\[
 \begin{aligned}
 \langle v_k,\rho_L v_l\rangle&=c_L b_L^k\,\mathbf1_{\{k=l\}},\\
 \langle v_k,u\rho_Lu v_l\rangle
   &=\frac{c_L}{1-\mathfrak r_L}\,
      t_L^{(k+l)/2}\langle k|u\Theta_{\mathfrak r_L}u|l\rangle .
 \end{aligned}
 \tag{3}
\]
这是原条件态及整份翻转态的矩阵元恒等式。[Gaussian 态与 Wigner 表示](https://arxiv.org/abs/1110.3234) · [坐标核的 Fourier 反演](https://arxiv.org/pdf/1002.0749#page=4)

当 \(k\) 为奇数时，#379 的 Wronskian 公式给
\[
 \langle k|u\Theta_{\mathfrak r}u|k\rangle
 =(1-\mathfrak r)|\psi'_k(0)|^2
        \sum_{n\ {\rm even}}\frac{\mathfrak r^n|\psi_n(0)|^2}{(k-n)^2}.
\]
乘 \(k^2\) 后的和趋于 \(1/(\sqrt\pi\sqrt{1-\mathfrak r^2})\)，因为 \(n\le k/2\) 时权重可由 \(\sum_{n\ {\rm even}}\mathfrak r^n|\psi_n(0)|^2\) 支配，其余项乘 \(k^2\) 后仍指数小。又 \(|\psi'_k(0)|^2/\sqrt k\to2\sqrt2/\pi\)。两个极限在上述参数范围上一致。加上 \(S_k\sim(1+\eta)^k\sqrt{(1+\eta)/(2\pi \eta k)}\)，得到原效果 \(E_{k,0}=|v_k\rangle\langle v_k|/S_k\) 在参考态及完整翻转态上的首项
\[
 \begin{aligned}
 \operatorname{Tr}(E_{k,0}\rho_L)
   &\sim c_L\sqrt{\frac{2\pi\eta_L}{1+\eta_L}}\,
                     \sqrt k\,e^{-A_L^\circ k},\\
 \operatorname{Tr}(E_{k,0}u\rho_Lu)
   &\sim c_L\sqrt{\frac{2\pi\eta_L}{1+\eta_L}}\,
       \frac{2\sqrt2}{\pi^{3/2}\sqrt{1-\mathfrak r_L^2}}\,
                     k^{-1}e^{-T_L k}.
 \end{aligned}
 \tag{4}
\]
\(S_k\) 的首项由积分在 \(\theta=0\) 的二次展开给出，正参数下界保证一致性。因而整个翻转热态与 #392 的基态下界给出相同的指数及幂次，首项常数由整个几何热权重确定。[#379 符号翻转矩阵元](https://github.com/paynebrian713-stack/BRK/blob/722df841bb35adfe6cb4d7872c52132e4b7e2c83/research/bl01/bl01-historical-fact-logarithmic-noise-budget-20261209.md#2-锐符号翻转的真实数尾)

## 3. 带内二阶差分改变平方证据的前因子

取 \(d\in\{0,1,2\}\)，令 \(\vartheta=\eta/(1+\eta)\)、\(\mu_k=k\vartheta/2\)。在 \(v_k\) 的第 \(\ell\) 项乘上 \((1-\ell/\mu_k)^d\)，所得向量记 \(w_{k,d}\)，效果 \(E_{k,d}\) 为其归一秩一投影。\(k\) 取充分大的奇数，故全部使用原数带内的数级。\(d=0\) 给原效果。由相应数态系数的比值，两个差分为
\[
 \begin{aligned}
 w_{k,1}&=v_k-\frac{\eta\sqrt{k(k-1)}}{2\mu_k}\,v_{k-2},\\
 w_{k,2}&=v_k+
 \left(-\frac2{\mu_k}+\frac1{\mu_k^2}\right)\frac{\eta\sqrt{k(k-1)}}2\,v_{k-2}
 +\frac{\eta^2\sqrt{k(k-1)(k-2)(k-3)}}{4\mu_k^2}\,v_{k-4}.
 \end{aligned}
 \tag{5}
\]
这些系数对 \(L,k\) 一致有界。充分大 \(k\) 时，三个系数的符号依次为正、负、正，因此 #392 式 (7) 的三个基态翻转振幅在这个组合中同号。

若 \(X\sim{\rm Bin}(k,\vartheta)\)，\(c_m=\binom{2m}{m}/4^m\)，式 (5) 的范数可写为
\[
 \|w_{k,d}\|^2=(1+\eta)^k
        \mathbb E\left[\mathbf1_{\{X\ {\rm even}\}}c_{X/2}
             \left(\frac{X-k\vartheta}{k\vartheta}\right)^{2d}\right]
       \asymp (1+\eta)^k k^{-d-1/2}.
 \tag{6}
\]
上界在 \(X\ge k\vartheta/2\) 用 \(c_{X/2}\le Ck^{-1/2}\) 和二、四阶中心矩 \(O(k)\)、\(O(k^2)\)，在其余区间用指数尾。下界取 \([k\vartheta+\sqrt k,k\vartheta+2\sqrt k]\) 内偶整数。Stirling 公式给每个这样的点概率至少 \(c/\sqrt k\)，第二项中心矩因子至少 \(c k^{-d}\)，且 \(c_{X/2}\ge c/\sqrt k\)。区间内有同阶于 \(\sqrt k\) 个偶整数。\(\vartheta\) 在 \((0,1)\) 内的固定紧区间使常数一致。

式 (3) 的参考正交性给 \(\langle w_{k,d},\rho_L w_{k,d}\rangle\asymp b_L^k\)。对整个翻转态，由正二次型的 Cauchy–Schwarz、式 (3) 的三个对角项及式 (5) 的有界系数，得上界 \(C k^{-3/2}t_L^k\)。下界用 \(u\rho_Lu\succeq c\,u|0\rangle\langle0|u\) 和上述同号叠加，得到 \(c' k^{-3/2}t_L^k\)。于是
\[
 \begin{aligned}
 A_{k,L}^{(d)}:=\operatorname{Tr}(E_{k,d}\rho_L)&\asymp k^{d+1/2}e^{-A_L^\circ k},\\
 B_{k,L}^{(d)}:=\operatorname{Tr}(E_{k,d}u\rho_Lu)&\asymp k^{d-1}e^{-T_L k},\\
 (B_{k,L}^{(d)})^2/A_{k,L}^{(d)}&\asymp k^{d-5/2}e^{a_{{\rm H},L}k}.
 \end{aligned}
 \tag{7}
\]
常数可对 \(L\ge1\) 一致选取。式 (5) 的组合在一次局域秩一投影中实现，最高数级仍为 \(k\)。以 \(|0\rangle\) 读出位和 \(\exp[-i(\pi/2)E_{k,d}\otimes\sigma_y]\) 可读取该投影，积分控制范数为 \(\pi/2\)。

## 4. 实际带噪前缀的端点判别

块中心为 \(j\)，取两侧各 \(L_j=O(\log\log(ej))\) 个邻窗，\(L_j\ge1\)。选择不相交的完整块。目标取 \(k_j<K_j\) 的最大奇数，邻窗各读一次原真空旗标。块报告为逻辑与，顺序累积一位报告即可。有限个不满足式 (5) 大小条件的初始块可以略过。两模型的全部输出依据相同的固定安排。

在参考模型记块通过概率为 \(a_j=q_{L_j} A_{k_j,L_j}^{(d)}\)，仅目标翻转时为 \(b_j=q_{L_j} B_{k_j,L_j}^{(d)}\)。所有邻位均施加原通道，令 \(\pi_j=\prod_{i\in j+B_{L_j}}(1-p_i)\) 和 \(\epsilon_j=1-\pi_j\le C L_j p_j\)。带噪概率 \(m_j\) 精确分拆为
\[
 m_j=(1-p_j)\pi_j a_j+p_j\pi_j b_j+R_{0,j}+R_{1,j},
 \qquad
 0\le R_{0,j}\le(1-p_j)\epsilon_j A^{(d),0}_{k_j,L_j},
 \quad 0\le R_{1,j}\le p_j\epsilon_j .
 \tag{8}
\]
其中 \(R_0\) 对应目标未翻转且邻窗至少一个翻转，\(R_1\) 对应目标翻转且邻窗至少一个翻转。\(A^{(d),0}_{k,L}\) 是目标投影在原无条件单窗热边缘上的概率。式 (8) 用邻窗效果为与目标对易的正收缩给出，所有翻转组合均由原通道的混合权重计入。

写 \(r_\nu=(\nu-1/2)/(\nu+1/2)\)。对原热边缘 \(\Theta_{r_\nu}\)，直接求和有 \(\langle v_k,\Theta_{r_\nu}v_k\rangle\le C(r_\nu+\eta_L)^k\)，因为偶块二项权重 \(c_\ell\le1\)。正二次型 Cauchy–Schwarz 将此上界扩到 \(w_{k,d}\) 的未归一概率。由式 (7)，
\[
 \frac{A^{(d),0}_{k,L}}{B_{k,L}^{(d)}}
 \le C k^{3/2}
      \left(\frac{r_\nu+\eta_L}{t_L}\right)^k
 \le C k^{3/2}2^{-k},\qquad
 \frac{A_{k,L}^{(d)}}{B_{k,L}^{(d)}}\le C k^{3/2}2^{-k}.
 \tag{9}
\]
这里 \(r_\nu<49/149\)，\(\eta_L<1/6400\)。固定 \(0<\xi\le \xi_*\) 时，\(k_j=\xi\log(ej)+O(1)\)，\(q_{L_j}\ge s^{-2L_j}\) 至少为 \(\log(ej)\) 的某个负幂。由 \(T_L<1/3000\) 可得 \(\epsilon_j/b_j\to0\)。于是式 (8)–(9) 给出
\[
 \Delta_j=m_j-a_j=(1+o(1))\,p_j b_j .
\]
又 \(\xi(A_L^\circ-T_L)\le \xi_*(a_{{\rm H},\infty}+\sup T_L)<3/4\)，故 \(p_j b_j/a_j\to0\) 且 \(m_j/a_j\to1\)。因此在真实噪声和真实通过率下
\[
 \frac{\Delta_j^2}{m_j}
    \asymp q_{L_j}\,p_j^2 k_j^{d-5/2} e^{a_{{\rm H},L_j}k_j}.
 \tag{10}
\]
在 \(\xi=\xi_*\) 处，对 \(d=0,1\)，式 (10) 由 \(C/[j(\log(ej))^{5/2-d}]\) 控制而可和，适用于上述任意固定或缓慢增长的邻窗安排。对每个 \(d\in\{0,1,2\}\)，固定有限 \(L\) 时，端点预算也可和，因为 \(a_{{\rm H},L}<a_{{\rm H},\infty}\)。这些结论描述这一报告统计量的平方证据。

取 \(d=2,\ \xi=\xi_*\) 以及
\[
 L_j=\max\left\{1,\left\lceil\tfrac18\log\log(ej)\right\rceil\right\}.
\]
式 (1) 的指数误差使 \((a_{{\rm H},\infty}-a_{{\rm H},L_j}) k_j\) 有统一上界。式 (10) 给
\[
 \frac{\Delta_j^2}{m_j}\ge
 \frac{c\,q_{L_j}}{j\sqrt{\log(ej)}}\ge
 \frac{c'}{j(\log(ej))^{\beta}},
 \qquad \beta=\tfrac12+\tfrac14\log s<1.
 \tag{11}
\]
在每个二进壳 \([2^n,2^{n+1}-1]\) 内以壳内最大半径安排不相交块，至少取得 \(c\,2^n/(1+\log(n+1))\) 个中心。式 (11) 的每壳证据和下界为 \(c'n^{-\beta}/(1+\log(n+1))\)，总和发散。

给定原 Gaussian 位移，不相交块条件独立。位移块的谱底均至少为 \(\delta-\sup_i\sum_{k\ne i}\|V_{ik}\|>0\)。不同块的协方差算子范数随块间距指数衰减，由原分离块的行和、列和得到，常数可对块大小统一。因而 Gaussian 最大相关系数按块序的行和一致有界。只用充分大中心的完整块，按权重 \(\Delta_j/m_j\) 加总报告，两模型的均值差为 \(S_N=\sum_j\Delta_j^2/m_j\)，两方差均至多 \(C S_N\)。中点判别给 \(d_N\ge2(1-C'/S_N)_+\)。结合式 (11) 和 [#381 的逐窗预算](https://github.com/paynebrian713-stack/BRK/blob/257d1f387d5174f93eaac5f0c245c300f49e2259/research/bl01/bl01-historical-fact-band-coherence-and-tail-20261209.md)，得到
\[
 \boxed{\quad \xi=\frac1{2a_{{\rm H},\infty}}
 \quad\Longrightarrow\quad
 d_N\longrightarrow2,\qquad \sum_{j\ge1}(1-\mathsf F_{\rm one,j})<\infty.\quad}
 \tag{12}
\]
加入原标签 \(Y\) 的联合输出由边缘化继承下界。每块测量次数 \(2L_j+1\) 与真空通过率均已进入证明。跨块最大相关及选块方法沿用 [#387 的实际端点安排](https://github.com/paynebrian713-stack/BRK/blob/3bea76219f072e42c046a47dee4417b4ab0f6cd3/research/bl01/bl01-historical-fact-vacuum-neighborhood-endpoint-20261209.md#4-带噪邻窗和实际端点)。

## 5. 证据与开放范围

- 式 (3) 给整个翻转热态的精确矩阵元化简。式 (4) 给 #392 原效果的首项。式 (7)–(12) 说明同一带宽内调整投影会改变可累积的前因子，并给出实际带噪端点判别。当前结论覆盖原有限带输出上的具体局域效果和其联合统计。
- 内部复算核查 Gaussian 核变换和热参数、式 (5) 的有限系数与范数矩、以及两侧带噪混合的权重恒等式。另以原位置核的双积分对照式 (3) 的奇数矩阵元，并核查式 (4) 的热权重首项。原浴的端点结论来自上述解析推导。BRK 当前未提供 BL-01 的可验收契约，尚无形式验收或独立同行复核。
- #390 稳定端与此区分端之间的开区间、任意测量的最优阈值、完整 Type III 浴、原 §5.4 命题 4、#162 的原未来探针及有限 Weyl 实现仍有各自的证明义务。后继可检验差分阶数随数带增长时，平方证据的指数是否也会改进。
