# BL-01｜相邻真空条件严格放大联合区分

日期 2026-12-09（Asia/Shanghai）。接手基准 `631508c33e697a1f8bdf56bed637ebd33564be7d`，直接前件 [#381 有限带内相干与高数旗标](https://github.com/paynebrian713-stack/BRK/blob/257d1f387d5174f93eaac5f0c245c300f49e2259/research/bl01/bl01-historical-fact-band-coherence-and-tail-20261209.md)。本稿为解析证明与内部有理复算。

**在 #381 分开的指数区间中，选出一个明确的对数带宽子区间。** 在其中，原热态单窗的忠实度亏损总和有限，而实际联合态的迹距离趋于最大值 \(2\)。见证只需配对读两个局域二值结果，目标退位的高数溢出和相邻退位的真空。两位均按 #381 原指定噪声列受到去相干。

## 1. 同一浴和同一覆盖族

沿用 [#371](https://github.com/paynebrian713-stack/BRK/pull/371) 的首读和可逆交接、[#377](https://github.com/paynebrian713-stack/BRK/pull/377) 的有限振子数输出。第 \(j\) 位的涂抹函数 \(f_j=f(\cdot-8j)\)、\(g_j=f'_j\) 给出规范化共轭对 \(R_j,P_j\)，局域振子数 \(\mathsf N_j\)，符号酉 \(u_j=2Q_j-1\)。原零荷 \(U(1)\) 热态 \(\omega\) 在单个位的协方差为 \(\nu I_2\)，振子密度为 \(\Theta(n_\nu)=(1-r_\nu)r_\nu^{\mathsf N}\)，\(n_\nu=\nu-1/2>0,\ r_\nu=n_\nu/(1+n_\nu)\)。第 \(j\) 位的实际去相干在撤写后给
\[
T_j(X)=(1-p_j)X+p_j u_j X u_j,\qquad p_j=\lambda_j/2 .
\]
比较固定序列族
\[
\lambda_j=j^{-3/4},\qquad K_j=\max\{1,\lfloor\xi\log(ej)\rfloor\}.
\tag{1}
\]
每位保留数态 \(0,\ldots,K_j-1\) 内的量子相干和一个溢出旗标。输出中可直接读取两个效果
\(A_{j,K}=\mathbf1_{\{\mathsf N_j\ge K\}}\)（\(K\le K_j\)）及 \(B_j=|0\rangle\langle0|_j\)。下面从参照态解析确定 \(\xi\)，在所有报告执行前冻结。所有阈值和配对在两模型中相同。

取不重叠的相邻对 \((j,j+1)\)，\(j=1,3,5,\ldots\)。一对的报告 \(R_j\in\{0,1\}\) 取为 \(A_{j,K_j} B_{j+1}\) 的判别结果。各对都进入计数。真空事件的概率和噪声一起计入实际联合概率。此审计只看已撤写的区间，原 \(Y\) 在当前位的平方核对仍为零风险。

## 2. 相邻协方差满秩与条件热尾

令 \(M=V_{j,j+1}\) 为两共轭对之间的交叉协方差块，与 \(j\) 无关。#381 的原网格估计给 \(\sup_i\sum_{k\ne i}\|V_{ik}\|<\delta=\nu/3200\)。还需要 \(\det M\ne0\)，可由分离热核精确证明。在正规化之前，除共同非零因子，原 \(f,g=f'\) 的块为
\[
 \sum_{\ell\ge1} w_\ell
 \begin{pmatrix}1\\-\ell\end{pmatrix}(1,\ell),\qquad
 w_\ell=\ell e^{-8\ell}\left(\int f(x)e^{\ell x}\,dx\right)^2>0 .
\tag{2}
\]
它来自 \(\operatorname{csch}^2\) 的指数展开和分部积分，见 [原分离核](u1-two-window-finite-memory-20261202.md)。记 \(S_k=\sum_\ell w_\ell\ell^k\)，行列式为 \(S_1^2-S_0S_2<0\)，因至少两项不同的 \(\ell\) 带严格正权。这一严格性在各位的可逆正规化下保持。由此相邻两个局域振子的两个正交分量均有可用于条件化的相关。

用 [#381 的 Gaussian 位移分解](https://github.com/paynebrian713-stack/BRK/blob/257d1f387d5174f93eaac5f0c245c300f49e2259/research/bl01/bl01-historical-fact-band-coherence-and-tail-20261209.md) 计算原浴的条件态。给定位移 \(z_j,z_{j+1}\in\mathbb R^2\)，原浴是独立位移热种子，种子方差 \(\nu_*=\nu-\delta>1/2\)，位移边缘协方差为 \(\delta I_2\)，交叉块为 \(M\)。邻位真空的条件似然为
\[
\operatorname{Tr}(\rho_{\alpha_{j+1}}B_{j+1})
=s^{-1}\exp(-|z_{j+1}|^2/(2s)),\qquad s=\nu_*+\tfrac12 .
\]
直接完成 Gaussian 平方，相当于给邻位位移加方差 \(sI_2\) 的独立误差后在零点取密度。目标位移的后验协方差为
\[
D_{\rm v}=\delta I_2-\frac{MM^{\mathsf T}}{\nu+1/2}.
\]
因此目标在真空条件下的正规 Gaussian 态 \(\rho_{\rm v}\) 的协方差及热尾参数为
\[
G_{\rm v}=\nu I_2-\frac{MM^{\mathsf T}}{\nu+1/2},\qquad
\nu_{\rm v}=\lambda_{\max}(G_{\rm v}),\qquad
r_{\rm v}=\frac{\nu_{\rm v}-1/2}{\nu_{\rm v}+1/2},\qquad
a_{\rm v}=-\log r_{\rm v}.
\tag{3}
\]
边缘真空通过率为 \(p_{\rm v}=(\nu+1/2)^{-1}>0\)，与带宽无关。这个计算采用真空方差 \(1/2\) 的规范，也可由 Gaussian 真空投影的 Schur 补得到。见 [Gaussian 测量的条件协方差](https://arxiv.org/abs/1110.3234)。

由 (2) 的满秩及 \(\|M\|<\delta\)，有
\[
(\nu-\delta)I_2\prec G_{\rm v}\prec \nu I_2 .
\]
故 \(G_{\rm v}-I_2/2\) 严格正，可将 \(\rho_{\rm v}\) 实现为真空的椭圆 Gaussian 位移混合。在这个表示中，若 \(d_1\ge d_2>0\) 是 \(G_{\rm v}-I_2/2\) 的两个本征值，数分布的概率生成函数是
\[
\operatorname{Tr}(\rho_{\rm v} z^{\mathsf N})
=\prod_{i=1}^2(1+d_i)^{-1/2}(1-r_i z)^{-1/2},\qquad r_i=\frac{d_i}{1+d_i}.
\tag{4}
\]
因为相干位移的条件数分布是参数 \(|\alpha|^2\) 的 Poisson，两个实 Gaussian 的平方各贡献一项。\(r_1=r_{\rm v}\)。若 \(d_1=d_2\)，数尾恰为 \(r_{\rm v}^K\)。若 \(d_1>d_2\)，卷积中较暖项的系数为 \(r_1^n\binom{2n}{n}/4^n\)，较冷项带额外几何衰减。将卷积按较冷项次数是否超过 \(n/2\) 分开，得数尾同阶于 \(K^{-1/2}r_{\rm v}^K\)。两种情况都给上界 \(C r_{\rm v}^K\)，指数恰为 \(a_{\rm v}\)。

另一方面，取任一各向同性真空位移方差 \(0<d_0<d_2\)。椭圆 Gaussian 密度与这个较窄各向同性密度的比值处处有正下界。因此 \(\rho_{\rm v}\succeq c\,\Theta(d_0)\)。用 [#379 的锐符号热尾](https://github.com/paynebrian713-stack/BRK/pull/379)，条件态在目标符号翻转后的高数概率至少为 \(c'K^{-1/2}\)。这给出同一真空事件下一个指数小的参照概率和一个多项式量级的翻转概率。

## 3. 邻位也有噪声时的实际报告

记 \(K=K_j\)，在未加噪的参照态中定义
\[
a_j=\omega(A_{j,K}B_{j+1}),\qquad
b_j=\omega(u_jA_{j,K}u_j B_{j+1}).
\]
由上节 \(a_j\le C r_{\rm v}^K\)，\(b_j\ge cK^{-1/2}\)，常数含真空通过率。两个边际还给出
\[
\omega(u_j A_{j,K}u_j)\le C K^{-1/2},\qquad
\omega(A_{j,K})=r_\nu^K .
\]
实际报告概率 \(m_j\) 是四项之和：
\[
\begin{aligned}
m_j={}&(1-p_j)(1-p_{j+1})a_j + p_j(1-p_{j+1})b_j\\
 &+(1-p_j)p_{j+1}\omega(A_{j,K}u_{j+1}B_{j+1}u_{j+1})\\
 &+p_jp_{j+1}\omega(u_jA_{j,K}u_j u_{j+1}B_{j+1}u_{j+1}).
\end{aligned} \tag{5}
\]
该式来自首读、实际可逆交换和两个去相干副本后的原参照期望，[#371 的有效局域通道](https://github.com/paynebrian713-stack/BRK/pull/371) 保证没有更换热浴或分支。第三项的期望 \(\le r_\nu^K\)，第四项的期望 \(\le C K^{-1/2}\)，因为邻位因子都是正收缩且与目标投影对易。依 (1)，\(p_{j+1}\le p_j\)。所以对全部足够大的 \(K\)，写 \(\Delta_j=m_j-a_j\)，得到
\[
\Delta_j\ge p_j\big[(1-p_{j+1}) b_j-2a_j\big]\ \ge\ c' \lambda_j K^{-1/2},
\qquad
m_j\le C'\big[r_{\rm v}^K+\lambda_j K^{-1/2}\big].
\tag{6}
\]
正差由目标翻转项支付。邻位噪声在上界中已计入，其自身至多乘目标未翻转的 \(r_\nu^K\)，或与目标翻转的多项式尾相乘。实际判别采用整个联合旗标的概率，选择通过率直接计入。

## 4. 联合满距离与单窗有限预算同时成立

对 (1) 的奇数 \(j\) 配对，记 \(s_j=\Delta_j^2/m_j\)。给定原浴的全部相关位移，各个不重叠对的 \(R_j\) 条件独立。把每对的四维位移白化，其块内协方差最小本征值至少为 \(\delta-\|M\|>0\)。跨对协方差块仍按间距指数衰减。因此 Gaussian 最大相关的行和有统一有限上界。条件成功率的方差至多相应 Bernoulli 方差，进而不超过成功概率。于是两模型的加权统计量
\(\sum_{j\ \mathrm{odd},j+1\le N} (\Delta_j/m_j)R_j\)
的均值差是 \(S_N=\sum s_j\)，两方差至多 \(C S_N\)。只用 (6) 成立后的配对。用中点判别得到
\[
 d_N\ \ge\ 2(1-C'/S_N)_+,\qquad
 s_j\ \ge\ c\,\min\left\{\frac{\lambda_j^2}{K_j r_{\rm v}^{K_j}},
                              \frac{\lambda_j}{\sqrt{K_j}}\right\}.
\tag{7}
\]
这里 \(d_N\) 是原热态与实际运行态在同一批有限带输出上的迹距离。见 [Veraar 的 Gaussian 块最大相关不等式](https://fa.ewi.tudelft.nl/~veraar/research/papers/Gebelein.pdf)。

设 \(a_\nu=-\log r_\nu\)，\(a_-=-\log r_-\) 为 #381 的原热参数和冷种子参数，其中冷占据数 \(n_-=\nu-1/2-5\delta/2\)。由 (3)，
\[
a_\nu<a_{\rm v}<a_-,\qquad
\frac1{2a_-}<\frac1{2a_{\rm v}}<\frac1{2a_\nu}.
\]
因此可在 #381 的原冻结区间中固定任意
\[
 \frac1{2a_{\rm v}}\le \xi<\frac1{2a_\nu}.
\tag{8}
\]
例如取 \(\xi=\tfrac14(a_{\rm v}^{-1}+a_\nu^{-1})\)。在 (1) 中原热边缘的平方预算按 \(j^{-3/2+a_\nu\xi}/\log(ej)\) 可和，故逐窗根忠实度亏损的总和有限。式 (7) 的两个下界项分别同阶于 \(j^{-3/2+a_{\rm v}\xi}/\log(ej)\) 和 \(j^{-3/4}/\sqrt{\log(ej)}\)。在 (8) 的端点，第一项仍按 \(1/(j\log(ej))\) 发散。两项的逐点最小仍在奇数窗上不可和。由此
\[
 \boxed{\quad \sum_{j\ge1}(1-\mathsf F_{\mathrm{one},j})<\infty,
            \qquad d_N\longrightarrow 2 .\quad}
\tag{9}
\]
\(\mathsf F_{\mathrm{one},j}\) 是同一真实前缀态的第 \(j\) 位有限带边缘，与原热边缘的根忠实度。这里的联合优势已由两个普通数读出及其共同旗标实现。原浴的跨窗关联提供增益，读出由局域数测量和联合旗标的经典计算完成。

另一个明确对照是把这两组**相同的单窗边缘**各自张量成乘积态。由于每位带噪边缘保留至少 \(1-p_j\ge1/2\) 的原边缘成分，根忠实度 \(\mathsf F_{\mathrm{one},j}\ge1/2\)。忠实度乘积与 (9) 的有限亏损和给出 \(\inf_N\prod_{j\le N}\mathsf F_{\mathrm{one},j}>0\)。所以这个独立边缘对照的迹距离统一小于 \(2\)。实际 (9) 使用原热浴跨窗关联和两个都有噪声的联合律。

## 5. 边界、复核与下一项

- 任意固定有限的邻窗集合 \(B\) 都可以用真空乘积事件条件化，目标协方差相应为 \(\nu I_2-C_B(V_{BB}+I/2)^{-1}C_B^{\mathsf T}\)，其中 \(C_B\) 为目标至 \(B\) 的行块。原网格给 \(V_{BB}\succeq(\nu-\delta)I\) 且 \(\|C_B\|<\delta\)。因而这类条件化的方差减少统一至多 \(\delta^2/(\nu-\delta+1/2)\)，小于 \(\delta\)。该预算说明固定真空条件化的严格增益与 #381 更冷的充分估计之间仍有区间。式 (8) 已判定了 #381 候选带宽的这一子区间。其它区间和任意联合测量的最优指数继续开放。
- 内部复算以有理数核查了多指数交叉块的严格行列式、四维真空似然更新的 Schur 补、前二十五级数生成函数卷积及实际四项噪声概率。真实热浴中严格的正协方差减少与 (9) 来自解析证明。
- 证据范围是原 \(U(1)\) 模型上已退位位置的有界局域谱读出，仍采用原可逆交接的理想有界控制。原 §5.4 命题 4、#162 原未来探针消费者及可逆交换的有限 Weyl 实现义务各自保留。后续可检验其它可实现的邻域条件化是否进一步收紧联合指数。
- BRK 的实时契约和前沿未取得可用回执。尚无形式验收或独立同行复核。研究独立于 NS。
