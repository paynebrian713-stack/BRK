# BL-01｜有限能带的联合量子审计与平方预算

日期 2026-12-09（Asia/Shanghai）。接手基准 `77d062953434e60ffe5249c773c20cb49f703293`。直接前件 [#374 固定脉冲与整浴反例](https://github.com/paynebrian713-stack/BRK/blob/55adb70cecb0bad92ce4a20eb9c73f4682caaf7b/research/bl01/bl01-historical-fact-square-noise-threshold-20261209.md)，操作沿用 [#371 可逆撤写](https://github.com/paynebrian713-stack/BRK/pull/371)。本稿给出解析证明和内部精确复算。

**每个退位保留有限振子数子空间及一个溢出标记。** 对输出的整组量子系统允许任意联合测量。带宽统一有界时，联合态的全前缀距离统一严格小于 \(2\)，当且仅当 \(\sum_j\lambda_j^2<\infty\)。这个结论覆盖原间距 \(8\) 的所有窗口。对于任何预设但无统一上限的有限带宽列，存在平方和任意小的去相干列，使这类联合态距离趋于 \(2\)。带宽增长还有一个显式加权的充分预算。

## 1. 固定原协议和新的有限能带消费者

保持原零荷 \(U(1)\) 热态 \(\omega=\varphi_{2\pi}\)、同一 \(f_j(x)=f(x-8j)\)、\(g_j=f'_j\) 及支撑区 \(I_j=(8j-1,8j+1)\)。原事实的二值投影 \(Q_j=\mathbf1_{\{J(f_j)>0\}}\)，原始 \(Y\) 是 \(Q_0\) 的实际首读。按 #371，所有前缀的当前标签核对仍为零平方风险。第 \(N+1\) 位停驻时，前 \(N\) 位已经退位。它们的联合态恰为原 \(\omega\) 的相应限制，逐位施加
\[
\mathcal T_{\lambda_j}(\rho)=(1-\lambda_j/2)\rho+(\lambda_j/2)u_j\rho u_j,\qquad
u_j=2Q_j-1,\quad 0\le\lambda_j\le1.
\]
未去相干时，退位的联合态恢复为相应的热态限制。首读所在区与这些退位分离。原浴保持同一历史。

在第 \(j\) 位，把 \((J(f_j),J(g_j))\) 正规化为共轭对 \(R_j,P_j\)，再相反缩放使两方差相等，记
\[
\nu=\frac{\sqrt{v_fv_g}}{|\kappa|},\qquad \kappa=\int f g' .
\]
\(R_j\) 是 \(J(f_j)\) 的正倍数，故其零点切割仍是同一 \(Q_j\)。每个正规 Weyl 对给出振子因子，有限个区的直和辛空间给出这些因子的空间张量积（允许表示重数）。用该正规形的数算子 \(\mathsf N_j\) 定义 \(P_L^{\rm lo}=\sum_{k=0}^L|k\rangle\langle k|\)。对放出的振子态执行审计通道
\[
\mathcal C_L(\rho)=P_L^{\rm lo}\rho P_L^{\rm lo}
 +\operatorname{Tr}[(1-P_L^{\rm lo})\rho]\ |\star\rangle\langle\star|,
\quad L\in\mathbb N_0 .
\]
输出保留低带内全部相干，超出带宽的微状态合并为一个旗标。这个通道可用一枚 \(L+2\) 维、初态为 \(|\star\rangle\) 的审计辅助装置，交换正交对 \(|k\rangle|\star\rangle\leftrightarrow |0\rangle|k\rangle\)（\(0\le k\le L\)），其余子空间保持。低带的残留振子态 \(|0\rangle\) 与高带残留正交，弃置振子输出便给 \(\mathcal C_L\)。交换是自伴局域酉元，可用积分范数 \(\pi/2\) 的生成元执行。上述辅助系统属于联合审计，滚动事实跨窗仍用原一位指针。

设 \(\Sigma^{\lambda}_{N,\mathbf L}\) 和 \(\Sigma^0_{N,\mathbf L}\) 是在前 \(N\) 个退位施加 \(\bigotimes_{j\le N}\mathcal C_{L_j}\) 后的两个联合量子态，写
\(d_{N,\mathbf L}=\|\Sigma^\lambda_{N,\mathbf L}-\Sigma^0_{N,\mathbf L}\|_1\)。任何联合效应都在这个迹范数的操作范围内，比较始终沿同一个初态和运行前缀。原 \(Y\) 也可作为额外经典审计数据，见第 3 节。

## 2. 原间距 \(8\) 给所有观察窗留有同一份热裕量

令 \(M=\int f>0\)，\(v_f^{\rm vac}=\int_0^\infty p|\widehat f(p)|^2dp\)。沿用 [#162 的温度协方差和分离核](u1-two-window-finite-memory-20261202.md) 及 [热态 Weyl 特征函数](https://arxiv.org/html/1109.2064v3#S4.SS1)。局域共轭对的对称协方差为 \(\nu I_2\)，因为 \(f\) 为偶函数、\(g=f'\)，两者的对称交叉项为零。我们核对了两个严格裕量
\[
1-\frac1{2\nu}>\frac1{870},\qquad
\sup_i \sum_{j\ne i}\|V_{ij}\|_{\mathrm{op}}<\frac{\nu}{900},
\tag{1}
\]
其中 \(V_{ij}\) 为各正规化共轭对的交叉协方差块。第二式按整条 \(8\) 间距的网格求和，因此没有削减观察窗。

**局域裕量。** 由 \(f\) 的支撑、正性与偶性，对 \(p\le\sqrt8\)，
\(\widehat f(p)\ge M(1-p^2/8)/\sqrt{2\pi}\)。积分得到
\(v_f\ge (M^2/(2\pi))(4/3)\) 与 \(v_g\ge (M^2/(2\pi))(8/3)\)。另用 \(|\widehat f(p)|^2\ge M^2(1-p^2/4)/(2\pi)\)（\(p>2\) 时右侧非正），得
\[
v_f-v_f^{\rm vac}\ \ge\
\frac{M^2}{2\pi}\int_0^\infty \frac{2p(1-p^2/4)}{e^{2\pi p}-1}\,dp
=\frac{13M^2}{320\pi}.
\]
两个 Bose 积分 \(\int_0^\infty 2p/(e^{2\pi p}-1)\,dp=1/12\) 与 \(\int_0^\infty 2p^3/(e^{2\pi p}-1)\,dp=1/120\) 由指数级数积分给出。

为了给出粗上界，\(f(k/10)\) 对 \(k=1,2,3,4\) 分别大于 \(7/20,3/10,1/5,3/50\)，单调下和给 \(M>9/50\)。四个指数界可用 12 阶 Taylor 部分和加几何余项核查。又 \(\|f\|_2^2\le M/e,\ \|g\|_1=2/e,\ \|g\|_\infty\le16/e^2\)。用 \(\coth(\beta p/2)\le1+2/(\beta p)\) 与 Parseval，
\[
v_f\le\tfrac12\|f\|_2\|g\|_2+\beta^{-1}\|f\|_2^2
< (28/5) M^2.
\]
最后 Cauchy–Schwarz 给 \(v_f^{\rm vac}v_g\ge|\kappa|^2/4\)（\(|\kappa|=2\int_0^\infty p^2|\widehat f|^2\)）。故
\(1-1/(2\nu)\ge(v_f-v_f^{\rm vac})/(2v_f)>1/870\)。

**交叉块。** 对间距 \(d>1\) 的区，令 \(A_\ell=\int f(x)e^{\ell x}dx\)。热核的级数 \(\operatorname{csch}^2(x/2)=4\sum_{\ell\ge1}\ell e^{-\ell x}\) 和对 \(g=f'\) 分部积分，给出原变量交叉块为
\[
-\frac1{2\pi}\sum_{\ell\ge1}\ell e^{-\ell d}A_\ell^2\,
     (1,-\ell)^{\mathsf T}(1,\ell)
\]
或其转置（依位序）。用 \(A_\ell\le M\cosh(\ell/2)\) 和前述方差下界，正规化的行和除以 \(\nu\) 至多
\(2\sum_{\ell\ge1}(\tfrac34\ell+\tfrac38\ell^3)\cosh^2(\ell/2)/(e^{8\ell}-1)\)。
用 \(e>27/10,\ \cosh^2(1/2)<13/10\)，首项小于 \(117/(40\cdot2799)\)。其余由 \(\cosh^2(\ell/2)\le e^\ell\)、\(e^{-7}<1/1000\)、\((1-e^{-8\ell})^{-1}<2\) 和 \(\sum_{\ell\ge2}\ell^3 10^{-3\ell}<9/10^6\) 给出小于 \(81/(2\cdot10^6)\)。两项之和小于 \(1/900\)，证 (1)。

取 \(\delta=\nu/900\)，种子方差 \(\nu_*=\nu-\delta>1/2\)，令 \(r_*=(\nu_*-1/2)/(\nu_*+1/2)\) 及 \(a_*=\log(1/r_*)\)。我们还需 \(2\delta a_*<1\)。若 \(\nu\le1\)，由 (1) 得 \(r_*>(1/870-1/900)/2=1/52200\)，故 \(a_*<11\)。若 \(\nu\ge1\)，\(\nu_*-1/2\ge(449/900)\nu\)，于是 \(a_*\le 1/(\nu_*-1/2)\)，也给所需不等式。

对任意 \(N\)，总协方差 \(V_N-\nu_* I\) 为正，因其对角块为 \(\delta I_2\) 且严格大于非对角块行和。为此取实 Gaussian 向量 \(z=(z_1,\dots,z_N)\) 的协方差为 \(V_N-\nu_* I\)。各边缘 \(z_j\sim N(0,\delta I_2)\)。以方差 \(\nu_*\) 的振子热密度 \(\rho_*=(1-r_*)r_*^{\mathsf N}\) 为种子，位移 \(\alpha_j=(z_{j,1}+i z_{j,2})/\sqrt 2\)。给定 \(z\) 的正规乘积态为 \(\bigotimes_{j=1}^N D(\alpha_j)\rho_*D(\alpha_j)^*\)。联合 Weyl 特征函数取期望后恰为 \(V_N\) 的原热态限制，故这个分解是**实际联合参考态的等式**，保留相互关联的位移分布。算式是 Gaussian 协方差的位移混合构造，参见 [Werner–Wolf 的协方差方法](https://arxiv.org/abs/quant-ph/0009118)。

## 3. 联合量子态的平方预算

对于每个截止 \(L\) 和位移 \(\alpha\)，令 \(\rho_\alpha=D(\alpha)\rho_*D(\alpha)^*\)，\(\sigma_{\alpha,L}=\mathcal C_L(\rho_\alpha)\)。对低带任意单位向量，位移后的数算子期望至多 \((\sqrt L+|\alpha|)^2\)（对湮灭算子和位移用三角不等式）。由标量 Jensen 应用于数谱，
其 \(\rho_\alpha\) 二次型至少为 \((1-r_*)r_*^{(\sqrt L+|\alpha|)^2}\)。溢出标记的概率至少为原振子对 \(|L+1\rangle\) 的这条下界。因此
\[
\lambda_{\min}(\sigma_{\alpha,L})\ge
(1-r_*)\,r_*^{(\sqrt{L+1}+|\alpha|)^2}.
\tag{2}
\]
噪声后的条件输出是 \(\sigma_{\alpha,L}+(\lambda/2)(\tau_{\alpha,L}-\sigma_{\alpha,L})\)，其中 \(\tau_{\alpha,L}=\mathcal C_L(u\rho_\alpha u)\)。对于同维密度矩阵 \(\rho,\sigma\) 且 \(\sigma>0\)，
\(D(\rho\Vert\sigma)\le\operatorname{Tr}(\rho^2\sigma^{-1})-1\)。
用两组谱分解的重叠概率及 \(\log t\le t-1\) 可直接得到。代入后，一阶项的迹为零，\(\operatorname{Tr}(\tau-\sigma)^2\le2\)，故每个条件相对熵至多 \(\lambda^2/(2\lambda_{\min}(\sigma_{\alpha,L}))\)。

将 \((\sqrt{L+1}+|\alpha|)^2\le2(L+1)+2|\alpha|^2\) 代入 (2) 并积分。因 \(\alpha=(z_1+iz_2)/\sqrt2\) 且 \(z\sim N(0,\delta I_2)\)，
\(\mathbb E e^{2a_*|\alpha|^2}=(1-2a_*\delta)^{-1}\)。给定位移时是乘积态，条件相对熵可相加。混合标签边缘化不增相对熵，故
\[
D(\Sigma^\lambda_{N,\mathbf L}\Vert\Sigma^0_{N,\mathbf L})
\ \le\
K_*\sum_{j\le N}\lambda_j^2 r_*^{-2(L_j+1)},\qquad
K_*=\frac1{2(1-r_*)(1-2a_*\delta)}.
\tag{3}
\]
该界包含记录原 \(Y\) 的情形：在第 \(0\) 模式加入同一位移分解，给定位移时 \(Y\) 的局域测量在两套条件输出中相同，条件相对熵加法和边缘化照旧。由忠实度 \(F\ge e^{-D/2}\) 及有限维迹距离上界，得到
\[
\boxed{\quad d_{N,\mathbf L}\le
2\sqrt{1-\exp[-K_*\sum_{j\le N} r_*^{-2(L_j+1)}\lambda_j^2]}\ .\quad}
\tag{4}
\]
其中 \(F=\|\sqrt\rho\sqrt\sigma\|_1\)，用两组谱分解得到的经典亲和度给 \(F\ge e^{-D/2}\)。见 [Watrous 的忠实度与迹距离](https://cs.uwaterloo.ca/~watrous/TQI/TQI.pdf)。

所以统一有限带宽使平方和有限成为全前缀有裕量的充分条件。对增长的预设带宽，(4) 中的加权平方和仍是一个充分预算。证明中的乘积性只在给定共同 Gaussian 位移之后使用。联合量子输出本身仍包含原浴的跨窗关联。

## 4. 必要性与带宽选择的边界

**必要性已经可在每位的真空投影看见。** 任何 \(L_j\ge0\) 时，输出中都能测试 \(|0\rangle\langle0|\)。原局域热态的几何参数记 \(r_\nu=(\nu-1/2)/(\nu+1/2)\)。真空概率为 \(1-r_\nu\)。符号翻转后的真空概率不超过 \((1-r_\nu)r_\nu\)，因为 \(u_j|0\rangle\) 为奇函数。于是通道 \(\mathcal T_{\lambda_j}\) 使该真空概率减少 \(b\lambda_j\)，其中 \(b\ge (1-r_\nu)^2/2>0\)。

给定联合 Gaussian 位移，真空报告为独立 Bernoulli。两位报告的协方差由二位移块偏离边缘乘积的 \(L^1\) 距离控制。白化后的交叉块为 \(V_{ij}/\delta\)，随距离指数衰减，故协方差绝对行和被某个与 \(N,\lambda,\mathbf L\) 无关的 \(C<\infty\) 控制（同 [#374 的 Gaussian 比较](https://github.com/paynebrian713-stack/BRK/pull/374)）。令 \(S_N=\sum_{j\le N}\lambda_j^2>0\)。用按 \(\lambda_j\) 加权的真空报告，两模型均值差为 \(b S_N\)，方差至多 \(C S_N\)。中点测试遂给
\[
d_{N,\mathbf L}\ge 2\bigl(1-8C/(b^2 S_N)\bigr)_+ .
\tag{5}
\]
特别地，**固定或统一有界带宽下，\(\sup_N d_{N,\mathbf L}<2\) 当且仅当 \(\lambda\in\ell^2\)**。上界对所有联合量子效应成立，下界由这一确定的局域投影组实现。

**预设的无界有限带宽列。** 设每个 \(L_j\) 有限，但 \(\sup_j L_j=\infty\)。对任意整数阈值 \(K\ge1\)，有无限多个 \(j\) 满足 \(L_j\ge K-1\)。在这类位置，数投影 \(\mathbf1_{\{\mathsf N_j\ge K\}}\) 可从输出精确读出，效果为 \(\sum_{k=K}^{L_j}|k\rangle\langle k|+|\star\rangle\langle\star|\)，空和时只读旗标。

复制 [#374 的高数尾反例](https://github.com/paynebrian713-stack/BRK/blob/55adb70cecb0bad92ce4a20eb9c73f4682caaf7b/research/bl01/bl01-historical-fact-square-noise-threshold-20261209.md#4-整浴对小平方和的反例) 的预设稀疏组：第 \(m\) 组选数阈值 \(K_m\)，只在足够分离且满足 \(L_j\ge K_m-1\) 的位置安排该组所需的有限多次噪声和测试。这个选择总有足够多的候选窗。原几何数尾和翻转后的多项式尾、组内计数均值间隔及协方差控制全部适用。因此有 \(\lambda\in\bigcap_{p>1}\ell^p\)，且平方和可预设任意小，而 \(d_{N,\mathbf L}\to2\)。每一组的判别证据在其退出后的所有前缀中可读。核对者的原标签和平方评分都沿用原协议。

综上，对预设的带宽列，以下全称命题有精确边界：
\[
\boxed{\quad \bigl[\forall\,\lambda\in\ell^2,\ \sup_N d_{N,\mathbf L}<2\bigr]
\quad\Longleftrightarrow\quad
\sup_j L_j<\infty.\quad}
\]
左侧的噪声列按物理模型限于 \(0\le\lambda_j\le1\)。当给定某一个无界带宽列与某一个噪声列时，加权预算 (3) 提供充分条件，反例只排除了对所有平方可和噪声列的统一保证。

## 5. 证据、操作条件与后继问题

- 内部有理算术复核检查了质量下和、局域热裕量、交叉块行和、位移高斯矩及非交换相对熵上界的一阶消项。在四维模拟振子上，低带 \(L=0,1,2\) 的交换与旗标通道相同，核对了带内相干、可精确判读的高数投影、先去相干后截断的输出。全前缀及无界带宽结论使用上述解析论证。
- 证明给定理想可逆局域交换和每个带宽的有限输出审计控制。能带和溢出均按选定局域模的数算子定义。平方预算适用于保留这些输出全部可测量量的联合消费者。原接收位的核对链仍然零风险。整浴不受限查询、其它截止规则、原未来探针、原 §5.4 命题 4 和有限 Weyl 对精确交换的实现均有各自的待证范围。
- 后继可判定问题是对逐窗变化带宽在给定实际噪声列下寻找必要且充分的预算，允许用真实高数尾替换式 (3) 较粗的谱最小值。本文没有将加权充分条件升级为个别序列的精确边界。
- BRK 的 BL-01 状态、契约和前沿接口本轮未取得可用回执。此稿为解析证明和内部复核，尚无形式验收或独立同行复核。研究独立于 NS。
