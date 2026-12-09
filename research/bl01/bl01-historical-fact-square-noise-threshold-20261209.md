# BL-01｜指针去相干的平方阈值与整浴反例

日期 2026-12-09（Asia/Shanghai）。接手基准 `77d062953434e60ffe5249c773c20cb49f703293`，直接前件 [#371 可逆撤写](https://github.com/paynebrian713-stack/BRK/blob/780c80721ef3432749b1495a706355839a66a4bd/research/bl01/bl01-historical-fact-reversible-handoff-20261209.md)。解析证明及内部算术复核。

**一个固定的有限 Weyl 生成元审计有精确平方阈值。** 其全前缀结果律与原浴的 \(L^1\) 距离统一严格小于 \(2\) 当且仅当 \(\sum_j\lambda_j^2<\infty\)。**整浴的结论更严格。** 对任意 \(\varepsilon>0\)，存在预先指定的噪声列，平方和小于 \(\varepsilon\) 且属于每个 \(\ell^p\ (p>1)\)，整浴距离仍趋于 \(2\)。这个反例由同一热浴中的局域数算子阈值检验实现。全程保留原事实的零风险核对。

## 1. 消费者、前缀与噪声

沿用 [#162 的热态与协方差](u1-two-window-finite-memory-20261202.md) 和 #371 的涂抹函数、支撑、首读及可逆交换。在逆温度 \(\beta=2\pi\) 的零荷几何热态 \(\omega\) 下，记
\[
f_j(x)=f(x-8j),\qquad g=f',\qquad g_j(x)=g(x-8j),\qquad I_j=(8j-1,8j+1).
\]
\(Q_j=\mathbf1_{(0,\infty)}(J(f_j))\)，首读 \(Q_0\) 的实际二值标签为 \(Y\)。第 \(j\) 窗停驻时，保存原接收量子位的指针遭遇预设去相干强度 \(0\le\lambda_j\le1\)。#371 的共轭恒等式将它准确变为旧位撤写后的 Heisenberg 通道
\[
T_{\lambda_j,j}=(1-\lambda_j)\mathrm{id}+\lambda_j D_{Q_j},\qquad
D_{Q_j}(A)=\tfrac12(A+u_j A u_j),\quad u_j=2Q_j-1.
\]
第 \(n+1\) 窗停驻时的实际非选择浴态记为 \(\omega^\lambda_{n+1}\)。在前 \(n\) 个已退局域区内，对各局域 \(A_j\)，它给出的期望恰为 \(\omega(\prod_{j=1}^n T_{\lambda_j,j}(A_j))\)。首读分支则在该乘积前乘 \(Q_{0,y}\)。这些区间与首读及当前写入区间对易，故理想撤写前缀在这组区间的审计基线恰为 \(\omega\)。从未重置热浴。原核对者仍只读当前 \(Q_{n+1}\)，用原平方评分得零风险。审计者在前缀末端另取已退区间的联合读数。

## 2. 固定局域脉冲及其完整联合律

记 \(v_f=\omega(J(f)^2)>0,\ v_g=\omega(J(g)^2)>0,\ \kappa=\int fg'=-\int (f')^2\ne0,\ a=|\kappa|/2\)，并令
\[
b_0=e^{-v_g/2}\Pr(|F|\le a),\qquad F\sim N(0,v_f).
\]
同一区的 \(f,g\) 热对称协方差为零，由 \(\widehat{g}(p)=-ip\widehat f(p)\) 获得。选择常数 \(0<\eta\le1/4\) 且 \(\eta^2\le b_0/2\)，之后固定这一个审计。每个退位用一枚独立的探针 \(|0\rangle\)，积分生成元和输出读法为
\[
G_j=\frac{\eta}{2}\,\sigma_y\otimes\cos J(g_j)
    =\frac{\eta}{4}\,\sigma_y\otimes(W(g_j)+W(-g_j)),\qquad
\text{读 }\sigma_x .
\]
生成元由两个 Weyl 项构成，积分范数至多 \(\eta/2\)。由一次受控旋转，输出 \(B_j=\pm1\) 的效果为
\[
E_{j,b}=\frac{1+b H_j}{2},\qquad H_j=\sin(\eta\cos J(g_j)).
\]
这一步固定的是审计耦合。首读和可逆交接仍取 #371 的局域控制权限。

令 \((F_j,G_j^{\rm cl})\) 是按热对称协方差构造的中心 Gaussian 对，分别对应 \(J(f_j),J(g_j)\)，各有限列使用同一热协方差。在同一区两个坐标独立。审计的完全联合律有如下表示。将
\(s_\eta(z)=\sin(\eta\cos z)=\sum_{m\ge1}a_m\cos(mz)\)，则
\[
P_n^\lambda(b_1,\ldots,b_n)
=\mathbb E\prod_{j=1}^n\frac{1+b_j L_{\lambda_j}(F_j,G_j^{\rm cl})}{2},\quad
L_\lambda(x,w)=\sum_{m\ge1}a_m(1-\lambda\mathbf1_{\{|x|\le ma\}})\cos(mw).
\tag{1}
\]
取 \(\lambda=0\) 给出 \(P_n^0\)。这里 Gaussian 对是对观测联合律的计算表示。测量仅用上述探针。在同一区，\(J(f_j),J(g_j)\) 是一对非对易场量。

**证明。** 由 Weyl 关系 \(W(mg_j)J(f_j)W(mg_j)^*=J(f_j)+m\kappa\)。投影 \(Q_j\) 的两块保留同号移动，故
\[
D_{Q_j}(W(mg_j))=
 W(mg_j/2)\,[1-\mathbf1_{\{|J(f_j)|\le ma\}}]\,W(mg_j/2).
\]
把 \(g_j\) 换成 \(-g_j\) 得同一绝对阈值。阈值端点的谱投影为零，由热态忠实及非退化 Gaussian 边缘得出。分离局域区的 Weyl 项对易。对多区乘积以对称的 \(W(h/2)\) 夹住 \(\prod_j e^{it_j J(f_j)}\)，其中 \(h=\sum_j\epsilon_j m_jg_j,\ \epsilon_j=\pm1\)。两侧 Weyl 相位消去，热特征函数恰为 \(\mathbb E e^{i\sum_j(t_j F_j+\epsilon_j m_j G_j^{\rm cl})}\)。对交换谱代数上的有限复测度用 Fourier 唯一性，等式扩展到每因子的任意有界 Borel 函数。Taylor 展开和正的余弦幂系数给
\(\sum_m |a_m|\le r_\eta:=\sinh\eta<1/2\)，且
\(\sum_m|a_m-\eta\mathbf1_{\{m=1\}}|\le\sinh\eta-\eta\)。故绝对收敛允许把各局域效果逐项送入这个恒等式，得到 (1)。可把原首读 \(Y=y\) 一起加入，Gaussian 表示只多一个 \(F_0\) 的符号指示。中心反演将 \(F_0\) 反号并保持所有 \(L_\lambda\)，故两条首读分支的审计结果律相同。运算用 [热态 Weyl 公式](https://arxiv.org/html/1109.2064v3#S4.SS1) 及 [#162 的归一化](u1-two-window-finite-memory-20261202.md)。

## 3. 审计平方阈值

记 \(S_n=\sum_{j=1}^n\lambda_j^2\)，\(d_n=\|P_n^\lambda-P_n^0\|_1\)（全 \(L^1\)，最大值为 \(2\)）。存在由固定脉冲及热浴决定的常数 \(b_*>0\) 和 \(C<\infty\)，使得对 \(S_n>0\)
\[
2\left(1-\frac{8C}{b_*^2 S_n}\right)_+
\ \le\ d_n\ \le\
2\sqrt{1-\exp\left(-\frac{r_\eta^2 S_n}{1-r_\eta^2}\right)} .
\tag{2}
\]
若 \(S_n=0\)，两个结果律相同。式 (2) 给出精确的全前缀阈值
\[
\boxed{\qquad \sup_n d_n<2\quad\Longleftrightarrow\quad
 \sum_{j\ge1}\lambda_j^2<\infty .\qquad} \tag{3}
\]

**上界。** 在 (1) 的同一潜变量下，两种 Bernoulli 参数均落在 \([(1-r_\eta)/2,(1+r_\eta)/2]\)，参数差至多 \(\lambda_j r_\eta/2\)。由 \(\log t\le t-1\)，单次相对熵 \(D(p\|q)\le(p-q)^2/[q(1-q)]\)。在同一个 Gaussian 底座条件下先对独立报告求和，再将底座积分并边缘化，得到 \(D(P_n^\lambda\|P_n^0)\le r_\eta^2 S_n/(1-r_\eta^2)\)。经典亲和度 \(F(P,Q)=\sum\sqrt{PQ}\ge e^{-D(P\|Q)/2}\) 由 Jensen 得出，而 \(\|P-Q\|_1\le2\sqrt{1-F^2}\) 由 Cauchy–Schwarz 得出。见 [相对熵的数据处理与总变差](https://www.stat.yale.edu/~yw562/teaching/598/lec04.pdf)。

**下界。** 令 \(\mu_0=\mathbb E_\omega B_j\)。由于同一区两个 Gaussian 坐标独立，
\[
\mathbb E_\lambda B_j=\mu_0-b_*\lambda_j,\qquad
 b_*=\sum_{m\ge1}a_m e^{-m^2v_g/2}\Pr(|F|\le ma)
 \ge \eta b_0-(\sinh\eta-\eta)\ge \eta b_0/2.
\]
最后一步用 \(0<\eta\le1/4\) 时 \(\sinh\eta-\eta\le\eta^3\) 和所选强度。

两区 Gaussian 块各自白化，交叉块为 \(M_{ij}\)。由 [#162 分离核](u1-two-window-finite-memory-20261202.md) 的 \(\operatorname{csch}^2(\pi(x-y)/\beta)\)，\(f,g\) 紧支且 \(\|M_{ij}\|_{\mathrm F}\le K e^{-8|i-j|}\) 对某固定 \(K<\infty\) 成立。两块的联合 Gaussian 律与各块乘积律的 \(L^1\) 距离至多 \(\min(2,4\|M_{ij}\|_{\mathrm F})\)。确实，当 \(\|M_{ij}\|_{\mathrm F}\le1/2\) 时，相对熵为 \(-\frac12\log\det(1-M_{ij}^{\mathsf T}M_{ij})\le(2/3)\|M_{ij}\|_{\mathrm F}^2\)，可用 Pinsker 得到该界。更大的交叉块直接用距离上限 \(2\)。见 [Gaussian 相对熵公式](https://gaussianprocess.org/gpml/chapters/RWA.pdf#page=5)。

由 (1) 的条件独立，这也上界 \(B_i,B_j\) 的绝对协方差，且与噪声列无关。令 \(C=1+2\sum_{k\ge1}\min(2,4K e^{-8k})\)。协方差矩阵的绝对行和至多 \(C\)，因此对声明的有限前缀噪声权重，统计量 \(\sum_j\lambda_j(B_j-\mu_0)\) 在两律下方差至多 \(C S_n\)，均值分别为 \(0,-b_* S_n\)。在两均值中点阈值用 Chebyshev，两个判别错误之和至多 \(8C/(b_*^2 S_n)\)。两倍的事件概率差给出 (2) 下界。这一论证只需要同一环境表示、局域响应的统一概率余量、非零均值斜率和可和的交叉相关，可移植到具备这些前件的其它读出模型。

由测量收缩，\(d_n\le\|\omega^\lambda_{n+1}-\omega\|_{\mathcal M_*}\)。所以 \(\sum\lambda_j^2=\infty\) 时，完整浴态距离也趋于 \(2\)，包括逐窗衰到零的 \(\lambda_j=j^{-1/2}\)。若原浴保护预算为任意固定 \(B<2\)，且每个前缀满足该预算，则 \(S_n\le16C/(b_*^2(2-B))\) 对所有 \(n\) 成立。这个必要条件不依赖对噪声率下界的假设。

## 4. 整浴对小平方和的反例

以下构造保持同一个可逆交接与原标签评分，增大的是整浴保护所允许的测试类。对任何 \(\varepsilon>0\)，将构造一列预设噪声满足
\[
\sum_j\lambda_j^2\le\varepsilon,\qquad
\lambda\in\bigcap_{p>1}\ell^p,\qquad
\lim_{n\to\infty}\|\omega^\lambda_{n+1}-\omega\|_{\mathcal M_*}=2.
\tag{4}
\]
关键在于 \(Q_j\) 的尖锐符号切割使稀有的高振子数事件对微小去相干很敏感。

### 局域高数尾的两种尺度

在任一 \(I_j\) 内，由 \(W(tf_j+sg_j)\) 生成的正规 Weyl 对按 Stone–von Neumann 定理给局域的 \(B(L^2(\mathbb R))\) 因子（可带重数）。正规化 \(J(g_j)/\kappa\) 作共轭动量，再对位置和动量相反地缩放以使两方差相等。等方差为 \(\nu=\sqrt{v_f v_g}/|\kappa|\)。这个局域振子的热态限制在振子数基的密度为
\[
\rho=(1-r) r^{\mathsf N},\qquad r=(\nu-1/2)/(\nu+1/2)\in(0,1).
\]
例如对真空相干位移做方差 \(\nu-\tfrac12\) 的复 Gaussian 混合，Weyl 特征函数恰为给定的等方差 Gaussian，极坐标积分给上述几何对角。共轭不确定性给 \(\nu\ge1/2\)。等号产生纯真空，与局域限制忠实相矛盾。见 [Weyl 规范表示](https://people.math.harvard.edu/~shlomo/docs/Semi_Classical_Analysis_Start.pdf#page=464) 和 [热振子的相干态表示](https://etheses.whiterose.ac.uk/id/eprint/8305/1/thesis.pdf#page=14)。

以 \(A_L=\mathbf1_{\{\mathsf N\ge L\}}\) 为有界局域投影，设
\(p_L=\omega(A_L)=r^L\)，\(q_L=\omega(u_j A_L u_j)\)。\(u_j\) 在位置表示下乘以 \(\mathrm{sgn}(x)\)。以标准 Hermite 振子态 \(\psi_k\) 计，奇数项直接积分得
\[
|\langle\psi_{2k+1},u_j\psi_0\rangle|^2
=\frac{2}{\pi}\frac{\binom{2k}{k}}{4^k(2k+1)}
\ \ge\ \frac{2}{\pi(2k+1)^2}.
\]
积分用 \(\int_0^\infty H_{2k+1}(x)e^{-x^2}dx=H_{2k}(0)=(-1)^k(2k)!/k!\)，来自 Hermite 导数恒等式。下界用中心二项系数至少为全部项的平均。取最小的奇数 \(2k+1\ge L\) 并计入 \(\rho\) 中底态权重 \(1-r\)，得
\[
q_L\ge \frac{2(1-r)}{\pi(L+1)^2}.
\]
这把几何小的 \(p_L\) 和至少多项式量级的 \(q_L\) 分开。振子数在此作为谱查询。见 [Hermite 振子态的归一化](https://matfiz.github.io/kvantine-mehanika/en/lectures/23/)。

### 稀疏有限组观测

对每个整数 \(m\ge1\)，选择一个足够大的整数 \(L_m\)，写 \(p_m=r^{L_m},\ q_m=q_{L_m}\)，取
\[
\theta_m=p_m/q_m\le1/2,\qquad M_m=\lceil m^2/p_m\rceil,\qquad
M_m\theta_m^{\,1+1/m}\le\varepsilon\,2^{-m}.
\]
这总可行，因为左侧最多 \((m^2+1)p_m^{1/m}/q_m^{1+1/m}\)，用几何尾和多项式下界即得其随 \(L_m\) 趋零。第 \(m\) 组选择 \(M_m\) 个按时间顺序分布的退位，彼此及与前组均可任意拉开。只给本组这些位置的指针指定噪声强度 \(\theta_m\)，其它位取零。由所设预算，\(\sum\lambda_j^2\le\varepsilon\)，且对每个 \(p>1\)，足够后面的组有 \(p\ge1+1/m\)，故 \(\sum\lambda_j^p<\infty\)。这个列的 \(\ell^1\) 总和发散，因为 \(M_m\theta_m\ge m^2\)。

同组每位读相同阈值 \(A_{L_m}\) 的平移。在 \(\omega\) 下概率为 \(p_m\)，在实际去相干撤写后为
\[
p'_m=p_m+\tfrac12\theta_m(q_m-p_m)\in[5p_m/4,\,3p_m/2].
\]
对于固定 \(m\)，原 \(A_{L_m}\) 和 \(T_{\theta_m}A_{L_m}\) 都是固定有界局域算子。由 [#371 的热态聚簇推导](https://github.com/paynebrian713-stack/BRK/blob/780c80721ef3432749b1495a706355839a66a4bd/research/bl01/bl01-historical-fact-reversible-handoff-20261209.md)，可将组内最小间距预先选到使两态下每对计数协方差绝对值都不超过 \(p_m/M_m\)。实际浴的这条协方差仍是 \(\omega\) 在局域 Heisenberg 通道后的值。两态组内计数方差均至多 \(3M_m p_m\)，均值相差至少 \(M_m p_m/4\)。取均值中点判别，两误差和至多 \(384/(M_m p_m)\le384/m^2\)。任一组完全退出后，其联合读数沿后继前缀保持，因为所有后继局域操作与这组区间分离。让完成的组数趋无穷，得到 (4) 的全前缀极限。

每次测量用的是 \(\mathcal A_\beta(I_j)\) 内的二值谱投影；用局域有界受控投影耦合可以实现。阈值随组变大，属于整浴允许的观测类，固定有限 Weyl 脉冲的审计仍满足 (3)。因此任意小平方预算可以同时给出固定审计的任意小误差和整浴的满距离。式 (4) 也表明，单靠高于一次方的范数求和，不能替代 #371 的整浴小 \(\ell^1\) 充分预算；其它充分条件需用到额外的控制或受保护查询的结构。

## 5. 复核、范围与后继问题

- 内部复核用有理数检查了 Weyl 两侧半移相位、正负两个方向的符号区间、余弦幂展开和前十六个奇数 Hermite 分量的积分。另复核了二值 KL 系数及稀疏组预算和判别间隔。证明使用明确的一位滚动、各窗有界局域控制及实际浴态。有限算术检查和极限证明各自保留其证据级别。
- 固定审计的平方阈值适用于预设任意强度列，并可在原首读的每个分支复核。完整浴态已得到必要平方预算、近乎一次方的反例及原小一次方充分预算。完整浴态的精确临界条件仍待证明，尤其是由尖锐载体、场谱尾和一般允许查询共同决定的边界。
- 后继检验可固定有限谱带或一族受控能带的浴态查询，确定从有限 Weyl 审计到整浴最坏查询之间何种约束足以支付平方预算。原 §5.4 命题 4、原未来探针及有限 Weyl 的首读和交换实现分别保留。
- BRK 的 BL-01 状态、契约和工作区接口本轮未返回可用回执。目前没有本命题的形式验收或独立同行复核，研究独立于 NS。
