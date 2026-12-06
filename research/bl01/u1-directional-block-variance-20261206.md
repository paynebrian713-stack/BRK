# BL-01｜固定正强度的定向读出块方差与旧相位

2026-12-06（Asia/Shanghai）。接手主线为 7abe1a247258001d1c4f84421f0a22016f66123c。沿用零荷 \(U(1)\) 浴、原 \(N=24\) 有限读出、\(\beta=2\pi\)、\(\nu=1/2\) 及交错调和定向脉冲。PR #272 对实际读出的全史与后缀比较使用单站后验活跃概率。这里在实际可见读出的无条件律上检验连续块方差，并将结果用于旧相位的条件均方不确定性。评分者的可见记录和浴的历史按同一协议生成。[原全史与后缀问题](https://github.com/paynebrian713-stack/BRK/blob/950c65ced62e60a8af405abef60eeb6a499b16ec/research/bl01/u1-directional-full-history-risk-20261206.md) · [原实际顺序律](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L5) · [零荷热态](https://arxiv.org/html/1109.2064v3#S4.SS2)

## 1. 连续块的线性方差上界

去除确定的交错标签，记实际读出为 \(Y_i\)、当窗读出后产生的独立 Bernoulli\((p)\) 旗标为 \(Z_i\)，载体为 \(L_i=Z_iY_i\)。共同高斯谱为 \(W_i\)。记 \(a_\ell=\ell^{-1}\mathbf1_{\{1\le\ell\le M\}}\)、\(\mathcal H_M=\sum_{\ell=1}^M1/\ell\)，忽略负指标的载体。原顺序律为

\[
 h_i=-\alpha(a*L)_i,\qquad
 \mathbb E[Y_i\mid W,Y_{<i},Z_{<i}]=\psi(W_i+h_i),\qquad
 \tau=\nu\alpha p\,\mathcal H_M .
\]

这里 \(\psi=\psi_{24}\) 为奇函数，有 \(|\psi|,|\psi'|\le\nu\)。核查导数时写 \(\psi(x)=\sin P_{24}(\nu\sin x)\)，\(P_N\) 为 \(\arcsin\) 的原奇多项式截断。当 \(0<u\le\nu\)，设 \(F=\arcsin u\)、\(d=F-P_N(u)\ge0\)。正系数级数给 \(F'-P_N'\ge(2N+3)d/u\)，而 \(\cos P_N-\cos F\le u d\)。因此

\[
 1-P_N'\cos P_N
 \ge d\,\frac{(2N+3)(1-u^2)-u^2}{u\sqrt{1-u^2}}\ge0 .
\]

用对称性及 \(u=0\) 的连续性即得全域导数界。去交错后的高斯协方差 \(\Sigma\) 在任意有限前缀满足 \(\|\Sigma\|\le 7/6\)，因为绝对跨窗相关至多 \((1/16)e^{-2(k-1)}\)（\(k\ge1\)）。[原多项式控制](https://github.com/paynebrian713-stack/BRK/blob/2716e35578275e54f11cb1f017955781fa450bf5/research/bl01/u1-two-window-finite-memory-20261202.md#L355) · [原热谱绝对行和](https://github.com/paynebrian713-stack/BRK/blob/b86919db000ffdad577ce440c961411a4e0aaf3d/research/bl01/u1-directional-phase-moment-horizon-20261206.md#L34)

**定理。** 若 \(\tau<1\)，对任意有限前缀和任意实确定权重 \(w\)，

\[
 \begin{aligned}
 \left\|\sum_i w_iY_i\right\|_2^2
 &\le C_Y(p,\tau)\,\|w\|_{\ell^2}^2,\qquad
 C_Y(p,\tau)=\left(1+\frac{\tau}{\sqrt p(1-\tau)}\right)^2+\frac{7}{24(1-\tau)^2},\\
 \left\|\sum_i w_iL_i\right\|_2^2
 &\le C_L(p,\tau)\,\|w\|_{\ell^2}^2,\qquad
 C_L(p,\tau)=\frac{p+7p^2/24}{(1-\tau)^2}.
 \end{aligned}
\tag{1}
\]

特别地，同一个 \(p>0\) 和同一个上限 \(\tau_0<1\) 下，对所有符合 \(\tau\le\tau_0\) 的有限 \(M\)，任意长度 \(n\)、任意起点的连续读出块二阶矩均至多 \(C_Y(p,\tau_0)n\)。例如 \(\alpha p\mathcal H_M\le1\) 时可取 \(\tau_0=1/2\)。这一条件包含 \(1\le M\le \exp(1/(\alpha p)-1)\) 内的所有整数截断。

## 2. 一次改变怎样影响带权读出

在固定共同谱 \(W\) 后，用当窗独立均匀量 \(U_i\) 生成 \(Y_i\)，再独立生成 \(Z_i\)。两条实现共用将来的 \(U_i,Z_i\)，在窗 \(j\) 可有两个不同的当前载体 \(\ell_j,\tilde\ell_j\)。记 \(b_\ell=\nu\alpha a_\ell\)，定义两个非负因果核

\[
 K=\sum_{n\ge0}(p b)^{*n},\qquad G=b*K,\qquad
 \|K\|_1=(1-\tau)^{-1},\quad
 p\|G\|_1=\tau/(1-\tau).
\]

同一个均匀量下，两个二值结果差的条件期望绝对值为两个条件均值之差的绝对值。对 \(i>j\)，置 \(d_i=\mathbb E|Y_i-\tilde Y_i|\)（期望只取这条共用的未来辅助量）。同窗的 \(Z_i\) 独立于两个 \(Y_i\)，故 \(\mathbb E|L_i-\tilde L_i|=p\,d_i\)。于是

\[
 d_i\le b_{i-j}|\ell_j-\tilde\ell_j|
       +\sum_{j<k<i}p\,b_{i-k}d_k
 \quad\Longrightarrow\quad
 d_i\le G_{i-j}|\ell_j-\tilde\ell_j| .
\tag{2}
\]

**辅助量的方差。** 设 \(S_Y=\sum_iw_iY_i\)，先固定 \(W\)，再逐窗揭示 \(V_j=(U_j,Z_j)\)。给定 \(W,V_{<j}\)，记 \(F_j(v)=\mathbb E[S_Y\mid W,V_{<j},V_j=v]\)。条件独立地取 \(v,\tilde v\)，由 (2)，

\[
 |F_j(v)-F_j(\tilde v)|
 \le |w_j|\,|Y_j-\tilde Y_j|
   +|L_j-\tilde L_j|\sum_{k\ge1}G_k|w_{j+k}|.
\]

独立副本的差平方的一半是条件方差。此时 \(\operatorname{Var}(Y_j)\le1\)、\(\operatorname{Var}(L_j)\le p\)，均为给定谱与过去的方差。Doob 差正交，对每个平方根方差用 Minkowski，再对 \(j\) 求平方和，给

\[
 \|S_Y-\mathbb E[S_Y\mid W]\|_2
 \le (1+\sqrt p\,\|G\|_1)\|w\|_2 .
\]

这里用到 \(\|\sum_k G_k|w_{\cdot+k}|\|_2\le\|G\|_1\|w\|_2\)，权重在前缀外置零。对 \(S_L=\sum_i w_i L_i\)，当前项的根方差为 \(\sqrt p\,|w_j|\)，未来各项由 (2) 多乘 \(p\)。所以 \(\|S_L-\mathbb E[S_L\mid W]\|_2\le\sqrt p(1+p\|G\|_1)\|w\|_2\)。

**共同热谱的方差。** 只改变 \(W_j\) 的值 \(\epsilon\)，共用全部辅助量。窗 \(j\) 之前结果一致，窗 \(j\) 的期望绝对读出差至多 \(\nu|\epsilon|\)。之后的递推等于在窗 \(j\) 注入读出差，再经 \(p b\) 传播。故

\[
 \left|\partial_{W_j}\mathbb E[S_Y\mid W]\right|
 \le \nu\sum_{k\ge0}K_k|w_{j+k}|.
\]

给定 \(W\) 的平均报告是有限词概率的和，可以逐项微分。因当窗旗标在读出后独立产生，\(\mathbb E[S_L\mid W]=p\mathbb E[S_Y\mid W]\)。高斯 Poincaré 给 \(\operatorname{Var}(\mathbb E[S_Y\mid W])\le(7/6)\nu^2\|w\|_2^2/(1-\tau)^2\)，载体对应项多乘 \(p^2\)。整体反号 \((W,U,Z)\mapsto(-W,1-U,Z)\) 在零概率的二值阈值事件之外把所有 \(Y,L\) 反号，故两类加权和都中心化。全方差公式给 (1)。[高斯 Poincaré 及 Hermite 证明](https://perso.math.univ-toulouse.fr/ledoux/files/2025/07/GB-poincare-v1.pdf)

## 3. 同一评分窗的旧相位支付

在任意有限评分窗 \(t\)，令 \(w^{t,r}_j=(t-j)^{-1}\mathbf1_{\{r<t-j\le M\}}\)（\(j\ge0\)、\(r\ge1\)）。定义可见旧相位 \(A_{t,r}=-\alpha p\sum_j w^{t,r}_jY_j\) 和实际旧相位 \(\Theta_{t,r}=-\alpha\sum_j w^{t,r}_j L_j\)。由 \(\|w^{t,r}\|_2^2\le1/r\)，在 (1) 的同一个实际律上有

\[
 \max\big\{\mathbb E A_{t,r}^2,\ \mathbb E\Theta_{t,r}^2\big\}
 \le \frac{31\alpha^2p}{24(1-\tau)^2\,r}.
\tag{3}
\]

对可见项，用 \(\sqrt p +\tau/(1-\tau)\le1/(1-\tau)\)。载体项直接由 \(C_L\) 给出。对 \(1\le m\le t\)，令 \(\mathcal W_{t,m}\) 为最近 \(m\) 个实际读出的信息。因为条件期望是最佳 \(L^2\) 报告，

\[
 \mathbb E\big|e^{iA_{t,r}}-\mathbb E[e^{iA_{t,r}}\mid\mathcal W_{t,m}]\big|^2
 \le \mathbb E|e^{iA_{t,r}}-1|^2
 \le \mathbb E A_{t,r}^2 .
\tag{4}
\]

这验证了前一轮提出的旧可见相位目标，在 \(\tau\le\tau_0<1\) 的截断范围内无需逐配置的旗标后验赔率条件。对下一窗平方风险，设 \(P_H,P_W\) 分别投影到全史与后缀信息，\(D_{t,m}=P_H-P_W\)，令 \(h_{t,\le r}=h_t-\Theta_{t,r}\)。由 (3) 及 \(\nu\)-Lipschitz，有

\[
 \left|\sqrt{\Delta_{t,m}}-
  \big\|D_{t,m}\psi(W_t+h_{t,\le r})\big\|_2\right|
 \le \nu\alpha\sqrt{\frac{31p}{24(1-\tau)^2r}} .
\tag{5}
\]

省略旧相位的响应只是同一实际律上的测试量。\(D_{t,m}\) 仍使用原协议产生的全部输出与后缀。式 (5) 将全史风险中最近载体与热谱的条件差保留为下一项证明。[原全史风险及旗标后验条件](https://github.com/paynebrian713-stack/BRK/blob/950c65ced62e60a8af405abef60eeb6a499b16ec/research/bl01/u1-directional-full-history-risk-20261206.md#L15)

## 4. 全部有限截断上的有符号归约

取 \(c=\mathbb E[\psi'(G_0)]>1/4\)，\(G_0\) 为标准高斯，\(\gamma=\alpha p c\le1/24\)。令 \(S_M(z)=(1+\gamma A_M(z))^{-1}\)，\(A_M(z)=\sum_{\ell=1}^M z^\ell/\ell\)。原单位圆界 \(\operatorname{Re}A_M\ge-3\) 给 \(\|S_M\|_{H^\infty}\le8/7\)。所以其因果卷积及对有限前缀的转置在 \(\ell^2\) 上的范数均至多 \(8/7\)。这一步对该 \(p\) 下所有有限 \(M\) 同时成立。[原有符号解算核的单位圆证明](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L17)

设 \(\mathcal F_{i-1}=\sigma(W_{<i},Y_{<i},Z_{<i})\)，分别记

\[
 \begin{aligned}
 b_i^0&=\psi(W_i),&
 \xi_i&=L_i-p\psi(W_i+h_i),&
 \eta_i&=(Z_i-p)Y_i,\\
 R_i&=\psi(W_i+h_i)-\psi(W_i)-c h_i,&
 e_i&=\mathbb E[R_i\mid\mathcal F_{i-1}],&
 m_i&=R_i-e_i .
 \end{aligned}
\]

这里 \(e_i\) 是原可预测的非线性漂移。由于 \(h_i=-\alpha(a*L)_i\)，载体和可见读出的恒等式分别为

\[
 L=S_M*\big(\xi+p(b^0+m+e)\big),\qquad pY=L-\eta .
\tag{6}
\]

给定完整共同谱时，\(\xi_i\) 是条件方差至多 \(p\) 的读出及激活鞅差。按每窗先读出再显露旗标，\(\eta_i\) 是条件方差 \(p(1-p)\) 的鞅差。\(m_i\) 是因果鞅差，条件方差至多 \(4\nu^2=1\)，因为线性项 \(-c h_i\) 在相减时消去。\(b_i^0\) 的确定权重和由高斯 Poincaré 控制。四个部分各自作二阶估计，再用三角不等式组合。

对任意有限确定权重 \(w\)，令 \((S_M^\top w)_j=\sum_{i\ge j}(S_M)_{i-j} w_i\)，取 \(j\ge0\)。式 (6) 于是给

\[
 \left\|\sum_i w_iY_i-\sum_j(S_M^\top w)_j e_j\right\|_2
 \le \left[\frac87\!\left(p^{-1/2}+\nu\sqrt{7/6}+2\nu\right)
           +\sqrt{(1-p)/p}\right]\|w\|_2
 \le 4p^{-1/2}\|w\|_2 .
\tag{7}
\]

因此在固定正 \(p\) 下，全截断的线性块方差估计等价于对所有块 \(I\) 的

\[
 \left\|\sum_j(S_M^\top\mathbf1_I)_j e_j\right\|_2
 \le C_{\alpha,p}\sqrt{|I|},
\tag{8}
\]

其中常数与截断及起点无关。即使 \(\sup_j\|e_j\|_2\) 很小，(8) 仍需要其时间结构。例如把 \(e_j\) 换成从零时刻起的同一个公平符号乘常数 \(d>0\)，则对固定有限 \(M\)，滤波后逐窗趋于该符号乘 \(d S_M(1)\)。块和的均方根于是渐近于 \(d\,n/(1+\gamma\mathcal H_M)\)。这只检验逐窗误差假设能够支付的范围，实际 \(e_j\) 由 (6) 上方的因果定义决定。[原漂移及其条件化](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L80)

对旧相位直接取 \(w=w^{t,r}\)。令 \(B_{t,r}=-\alpha p\sum_j(S_M^\top w^{t,r})_j e_j\)，则

\[
 \|A_{t,r}-B_{t,r}\|_2\le4\alpha\sqrt{p/r}.
\tag{9}
\]

所有有限截断都服从 (9)。映射 \(x\mapsto e^{ix}\) 在实轴上为 1-Lipschitz，\(I-P_W\) 在复数 \(L^2\) 中为收缩，所以旧相位在后缀下的圆周均方不确定性的平方根，与 \(B_{t,r}\) 对应的平方根相差至多 \(4\alpha\sqrt{p/r}\)。这给出一个直接研究 \(S_M^\top w^{t,r}\) 加权漂移的途径。本证明中的 \(W_i,Z_i,e_i\) 均为证明变量，预测资料仍为原实际可见读出。

## 5. 证据和接续

本轮沿用原双槽擦写、局域读取、未读旗标和资源计数。式 (1)–(5) 使用显式的绝对质量预算，式 (6)–(9) 对每个有限截断保持原反馈符号和实际非线性。BRK 接口返回研究未开放，独立形式验收及装置实测待完成。

有理复核用四窗二态热谱诊断，谱值为 \(\pm1/4\)、相邻同号概率为 \(3/4\)，取 \(M\in\{1,3,5\}\)、\(p=1/16\)、\(\alpha=1\) 和有理响应 \(x/[2(1+|x|)]\)，共检查 1536 个条件方差与热谱差商、1728 条有符号带权恒等式及 54 个鞅交叉矩。另以原模型的名义正弦与舍入的热谱核核对 102 个五窗带权二阶矩，取 \((M,p)=(1,0.01),(4,0.001),(8,0.005)\)。实际 \(N=24\) 读出的各有限前缀结论由解析证明给出。

下一项可先直接估计 (9) 的加权漂移在真实后缀下的圆周不确定性，检验现有相位占用控制能支付哪些低频时间相关。这样可把对所有确定权重的块界当作一条充分路线，同时检查原预测目标实际需要的特定权重。PR #265 的双基线范围、PR #272 的有限截断全史比较及原稿 §5.4 的义务由各自原陈述承接。[原相位占用与阈值](https://github.com/paynebrian713-stack/BRK/pull/265) · [原全史比较](https://github.com/paynebrian713-stack/BRK/pull/272)
