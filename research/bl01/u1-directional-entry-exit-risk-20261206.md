# BL-01｜定向 U(1) 浴的进入、驻留与无条件风险

2026-12-06（Asia/Shanghai）。接手主线为 0a1472f3243d21681fca61da6b78576a9a5396b3，提交基准为 cbe8803930a0a8eaccad70b06302dec4c080be5c。PR #278 从一段指定的真实前史出发，证明非零上支能维持到初始载体全部退出。本轮从原装置的普通初态直接估计进入与离开，并把更强的启动期集中界接回固定表的平方风险。[真实前史驻留](https://github.com/paynebrian713-stack/BRK/blob/45f83a6fd231becfb62019074192d08af097f8bb/research/bl01/u1-directional-sustained-nonzero-phase-20261206.md) · [原启动期风险](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md)

## 1. 装置与命题

沿用原零荷热浴 \(\beta=2\pi\)、\(\nu=1/2\)、有限读出 \(\psi=\psi_{24}\)，以及固定 \(\alpha>0\)、固定正激活率 \(p\) 和物理截断 \(M\)。原有限响应满足 \(|\psi|,|\psi'|\le\nu\)。去交错后，\(W_j\) 为原中心单位方差平稳高斯谱，\(U_j\) 为独立均匀量，\(Z_j\) 为独立 Bernoulli\((p)\) 旗标。这两列辅助量相互独立且独立于全谱。读出 \(Y_j\) 取 \(+1\) 当且仅当 \(U_j\le(1+\psi(W_j+h_j))/2\)。载体为 \(L_j=Z_jY_j\)，普通启动时 \(L_j=Z_j=0\) 对 \(j<0\)。写

\[
 h_j=-\alpha\sum_{\ell=1}^M L_{j-\ell}/\ell,\quad
 a_\ell=\mathbf1_{\{K<\ell\le M\}}/\ell,\quad
 x_j=-\alpha(a*L)_j,\quad
 g(v)=\mathbb E\psi(G+v),\qquad G\sim N(0,1).
\]

记 \(\mathcal H_K=\sum_{\ell=1}^K1/\ell\)、\(\Lambda=\alpha p\sum_\ell a_\ell\)。\(B_*=(\max_{\pi<s<2\pi}[-g(s)/s])^{-1}\in(15,16)\)。下文用

\[
 K=\lfloor e^{\kappa/(\alpha p)}\rfloor,\quad
 F_p=K\log(1/p),\quad
 T_p=\lfloor e^{cF_p}\rfloor,\quad \varepsilon_p=e^{-cF_p}.
\]

所有风险在各自指定的同一实际概率律上、用同一个 \(Y_i\) 评分。固定表为按无脉冲参考律标定的 \(\widehat F\)，标定均方误差至多 \(H/32\)，\(H\) 为原名义两位相对最新一位的增益。[定向顺序概率律](https://github.com/paynebrian713-stack/BRK/blob/1a1ea1369309df636b04ce0d5eb40e512421143c/research/bl01/u1-directional-signed-resolvent-20261206.md#L5) · [原阈值证明](https://github.com/paynebrian713-stack/BRK/blob/b415ad171ebb68d35cc58e7350ad756355e452fa/research/bl01/u1-directional-signed-mass-threshold-20261206.md#L118) · [标定与风险判据](https://github.com/paynebrian713-stack/BRK/blob/babb74fffb72fab51156f5d392830ba3f57de36d/research/bl01/u1-directional-common-phase-risk-20261206.md#L148)

**普通启动。** 对每个 \(\alpha>0\)，取第 3 节的 \(d_0,\kappa_0>0\)。对每个固定 \(0<\kappa\le\kappa_0\)，存在 \(c,p_0>0\)，使对任意同一个 \(0<p\le p_0\) 及任意有限 \(M\)，

\[
 \mathbb P\!\left(\max_{0\le i\le T_p}|x_i|>d_0\right)\le\varepsilon_p .
\tag{1}
\]

对所有 \(3\le i\le T_p\)，原固定表相对实际留旧两位和实际只读最新一位的最优报告，各保有至少 \(H/2\) 的无条件平方风险改善。取 \(\kappa=\kappa_0\) 时，长滞后切分与 PR #260 相同，时窗指数中增加 \(\log(1/p)\)。

**超阈值进入与驻留。** 对每个固定 \(B>B_*\)，取 \(\kappa\le\kappa_0\) 和充分小的 \(p_0,c\)，令 \(M\) 为使 \(\Lambda\ge B\) 的最小整数，\(s=s_+(\Lambda)\in(\pi,2\pi)\) 为 \(s+\Lambda g(s)=0\) 的较大根。存在统一于 \(p\) 的 \(d>0\)，使两个区间 \(I_\pm=[\pm s-d,\pm s+d]\) 与 \([-d_0,d_0]\) 互斥。令 \(\tau_\pm=\inf\{i\ge0:x_i\in I_\pm\}\)。在同一个从热态普通启动的装置上，对任意整数 \(n\ge1\)，

\[
 \mathbb P(\tau_\pm\le T_p)\le\varepsilon_p,\qquad
 \mathbb P(\tau_\pm>nM)\le(1-e^{-5pM})^n.
\tag{2}
\]

可在每个长度 \(M\) 的试块末端识别一个只用于证明的进入事件，其概率 \(e^{-5pM}\le q_p\le e^{-3pM/4}\)。在指定任一符号的首个此类锚点 \(S_\pm\)，从锚点起的首次离开时间 \(D_{S_\pm}\) 满足

\[
 \mathbb P(D_{S_\pm}\le T_p\mid S_\pm=mM)\le\varepsilon_p .
\tag{3}
\]

该式适用于每个有正概率的 \(m\)。可取 \(T_p\ge2M+4\)。对 \(S_\pm\) 或首个实际命中 \(\tau_\pm\)，乃至任一进入 \(I_\pm\) 的有限停止窗 \(S\)，还有

\[
 \mathbb P(D_S>nM\mid\mathcal F_S)\le [1-(1-p)^M]^n .
\tag{4}
\]

这里 \(D_S=\inf\{r\ge0:x_{S+r}\notin I_\pm\}\)，\(\mathcal F_i\) 含全谱和 \(i\) 之前的辅助量。式 (3) 的下界依赖锚点的构造，式 (4) 的上界在该实际历史上逐条件成立。

## 2. 稀疏激活给出的尾界

设有限列鞅差 \(X_j\) 满足 \(|X_j|\le b\)，条件方差总量至多 \(V\)。对 \(\lambda\ge0\) 按指数级数界二次及更高次项，并用条件期望消去一次项。把每步指数扣去 \((e^{\lambda b}-1-\lambda b)b^{-2}\) 乘该步的条件方差，所得指数过程是上鞅。用总方差界得到

\[
 \mathbb E e^{\lambda\sum_j X_j}
 \le \exp\!\left[\frac{V}{b^2}\big(e^{\lambda b}-1-\lambda b\big)\right].
\]

若可取 \(b=C_1/K,\ V=C_2p/K\)，选 \(\lambda=\log(1/p)/(2b)\)。对固定 \(v>0\)，单侧指数至多 \(-v K\log(1/p)/(2C_1)+(C_2/C_1^2)K\sqrt p\)。对正负两侧应用，得 \(2e^{-c_v K\log(1/p)}\) 的尾界。这一步保留了小激活率给出的条件方差。[Freedman 的原鞅指数界](https://projecteuclid.org/journals/annals-of-probability/volume-3/issue-1/On-Tail-Probabilities-for-Martingales/10.1214/aop/1176996452.full)

## 3. 同一实际递推上的局部维持

本节从物理窗或试块末端编号为 0。可取平衡 \(s_0=0\)，也可取 \(s_0=s_+(\Lambda)\)。负根由整体反号给出。锚点前 \(K\) 窗的旗标为零。此前载体已固定，锚点起的 \(W\) 为原平稳高斯边缘，未来辅助量和它独立。以

\[
 b_i=-\alpha\sum_{\ell>i}a_\ell(L_{i-\ell}-p g(s_0)),\quad
 S(z)=(1+\alpha p g'(s_0)a(z))^{-1},\quad k=a*S
\]

记准备项和因果解算核。原有符号估计给 \(\|S\|_1\le C\)、\(\|k\|_2\le C/\sqrt K\)、\(\|k\|_\infty\le C/K\) 和 \(\alpha p\|k\|_1\le L\)。在零根 \(g'(0)>1/4\)，可取 \(C=3,L=8\)，统一于全部有限 \(M\)。在上支，\(\Lambda\in[B,B+1]\)，\(C,L\) 可只依赖 \(B\)。当 \(g'(s_0)\le0\)，此处用 \(1+\Lambda g'(s_0)>0\) 的 Neumann 界。当 \(g'(s_0)>0\)，用 \(\gamma=\alpha p g'(s_0)\) 满足 \(\gamma\le1/120,\ \gamma\mathcal H_K\le1/60\) 时的原有符号界。[原核的全截断范数](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md#L20) · [上支解算子](https://github.com/paynebrian713-stack/BRK/blob/45f83a6fd231becfb62019074192d08af097f8bb/research/bl01/u1-directional-sustained-nonzero-phase-20261206.md#L39)

写 \(r_j=h_j-x_j\)。原因果热谱有 \(W_j=\sum_{\ell\ge0}t_\ell G_{j-\ell}\)，\(G_j\) 独立标准高斯，\(\sum 2^\ell|t_\ell|\le\sqrt2\)。令 \(\mathcal G_j\) 包含截至 \(j\) 的热创新及锚点后截至 \(j\) 的辅助量。\(x_j\) 对 \(\mathcal G_{j-K-1}\) 可测。沿用精确分解

\[
 \begin{aligned}
 \xi_j&=L_j-p\psi(W_j+h_j),\\
 A_j&=\psi(W_j+x_j)-\mathbb E[\psi(W_j+x_j)\mid\mathcal G_{j-K-1}],\\
 D_j&=\mathbb E[\psi(W_j+x_j)\mid\mathcal G_{j-K-1}]-g(x_j),\\
 E_j&=\psi(W_j+x_j+r_j)-\psi(W_j+x_j),\\
 u&=x-s_0=S*b-\alpha k*(\xi+pA+pD+pE)-\alpha p\,k*R(u),\\
 R(v)&=g(s_0+v)-g(s_0)-g'(s_0)v .
 \end{aligned}
\tag{5}
\]

对每个确定窗 \(i\)，下面四项分别支付半径 \(d'/8\)。\(d'\) 在零根取 \(d_0\)，在上支取 \(d\)。

1. 给定完整热谱，\(\xi_j\) 的条件均值为零，条件方差至多 \(p\)，因为 \(L_j^2=Z_j\)。\(|\xi_j|\le2\)。权重 \(\alpha k_{i-j}\) 的最大值和平方和分别至多 \(\alpha C/K\) 和 \(\alpha^2 C^2/K\)。第 2 节的估计给 \(\alpha(k*\xi)_i\) 的尾界。
2. 把 \(A_j\) 展开成 \(j-K,\ldots,j\) 各热创新的 Doob 差。\(x_j\) 对这些创新的上一时刻均已知。给定确定权重 \(w_j\)，按共同创新索引重新分组，每个差关于该创新的 Lipschitz 系数至多 \(\nu\sum_{j} |w_j||t_{j-\ell}|\mathbf1_{\{0\le j-\ell\le K\}}\)，其平方和至多 \(\nu^2\|t\|_1^2\|w\|_2^2\)。标量高斯中心化 Lipschitz 函数的矩母函数由独立副本估计为 \(e^{\lambda^2 L^2}\)，其中 \(L\) 为该差的 Lipschitz 界。取 \(w_j=\alpha p k_{i-j}\)，得到 \(\alpha p(k*A)_i\) 在固定正阈值的尾界 \(2e^{-c'K/p^2}\)。
3. 给定 \(\mathcal G_{j-K-1}\)，\(W_j\) 为高斯，均值 \(\bar\mu_j=\sum_{\ell>K}t_\ell G_{j-\ell}\)，方差 \(1-\operatorname{Var}\bar\mu_j\)，且 \(\operatorname{Var}\bar\mu_j\le2^{-2K}\)。用同一标准高斯量比较 \(D_j\) 中的两个响应，并用 \(\psi\) 的 Lipschitz 界，得到 \(|D_j|\le C'(|\bar\mu_j|+2^{-2K})\)。对每个 \(j\) 以概率至多 \(2e^{-c'2^K}\) 排除 \(|\bar\mu_j|>2^{-K/2}\)。在到达 \(i\) 的所有这些界成立时，\(\alpha p\|k\|_1\le L\) 足以支付该项。
4. 设 \(a_{\rm rec,\ell}=\mathbf1_{\{1\le\ell\le\min(K,M)\}}/\ell\)。由于锚点前最近 \(K\) 窗静默，\(|\alpha p(k*E)_i|\le\nu\alpha^2p(|k|*a_{\rm rec}*Z)_i\)，右端是未来独立旗标的非负加权和，均值至多 \(\nu L\alpha p\mathcal H_K\)。其权重最大值和平方和分别为 \(O(1/K)\)、\(O(1/K)\)，因为 \(\alpha p\mathcal H_K\le\kappa+\alpha p\)。中心化后的方差总量为 \(O(p/K)\)，故第 2 节付均值以上 \(d'/16\) 的费用。

在零根，置 \(u_{\rm safe}=|\Delta(0)|/(24b_{\rm risk})\)，其中 \(\Delta,b_{\rm risk}\) 与原风险判据相同。取 \(d_0=\min(1/4,\sqrt{u_{\rm safe}}/4)\)、\(\kappa_0=d_0/128\)，正是 PR #260 的尺度。对充分小 \(p\) 有 \(\alpha p\mathcal H_K\le d_0/64\)，第 4 项均值至多 \(d_0/16\)。此时 \(b=0\)，且 \(g''(0)=0,\ \|g'''\|_\infty\le\nu\sqrt6\)，所以非线性滤波在 \(|u|\le d_0\) 内至多 \(8\nu\sqrt6\,d_0^3/6<d_0/8\)。

在上支，先取 \(d\) 小，使 \(I_\pm\) 与零根区间互斥，并有 \(L\|g''\|_\infty d^2/2\le d/8\)。再取固定 \(\kappa\le\kappa_0\) 使第 4 项均值可至多 \(d/16\)。假设锚点前的准备满足 \(\|b\|_\infty\le d/(8C)\)，则 \(\|S*b\|_\infty\le d/8\)。\(k\) 严格因果，故在首次离开 \(d'\) 的时刻以前，(5) 中非线性滤波只见到局部余项。各项合计至多 \(3d'/4\)，排除该次离开。到 \(J\) 的联合例外率至多 \(C'(J+1)(e^{-c'F_p}+e^{-c'K/p^2}+e^{-c'2^K})\)。取共同的 \(c>0\) 足够小，置 \(J=T_p\)，使它至多 \(\varepsilon_p\)。这证明 (1) 以及任何满足准备条件的固定前史的维持结论。[热创新和精确分解原证明](https://github.com/paynebrian713-stack/BRK/blob/45f83a6fd231becfb62019074192d08af097f8bb/research/bl01/u1-directional-sustained-nonzero-phase-20261206.md#L101)

为接回原平方风险，令 \(K_0=\max(1,\lceil\frac12\log(1/p)\rceil)\)，评分 \(i\) 的旧相位 \(\Theta_{i-3}\) 从 \(K_0+1\) 起截取。其与 \(x_{i-3}\) 的 \(L^2\) 差至多 \(\alpha p\mathcal H_K+\alpha\sqrt{2p}\le9d_0/64\)，用的是原独立旗标的加权方差。由 (1) 及 \(\varepsilon_p\le d_0^2\)，有

\[
 \mathbb E\sin^2\Theta_{i-3}
 \le (\sqrt2\,d_0+9d_0/64)^2<4d_0^2\le u_{\rm safe}.
\]

短滞后四窗误差仍可在充分小的同一个 \(p>0\) 下取至多 \(H/128\)，因此原判据给两个 \(H/2\) 改善。[原相位到平方风险的绑定](https://github.com/paynebrian713-stack/BRK/blob/a581731c80404c22933cd5f7a221e23233121ea1/research/bl01/u1-directional-old-phase-concentration-20261206.md#L100)

## 4. 从普通运行中进入上支

把原辅助量按长度 \(M\) 切成不交叠试块。以块末为相对窗 0。为构造 \(I_+\) 的进入事件，要求最后 \(K\) 个 \(Z_j=0\)，其余有激活的窗满足 \(U_j>3/4\)。因为 \(|\psi|\le1/2\)，后一个条件保证该窗的实际 \(Y_j=-1\)。于是实际整块载体为 \(L_j=-Z_j\)。再要求块内的激活数 \(N_{\rm act}\le2pM\)，且第 3 节以 \(L_j=-Z_j,\ s_0=s\) 计算的 \(\|b\|_\infty\le d/(8C)\)。记此事件为 \(E_+\)。其定义只使用该块辅助量。\(E_-\) 用 \(U_j<1/4\) 和反号载体定义。它们的块末相位各落入 \(I_\pm\)，所以等概率且互斥。

为估计原律下的 \(q_p=\mathbb P(E_+)\)，只在被检验的块上引入乘积测度 \(Q\)。在早段取旗标均值 \(p|g(s)|\)，有激活时在 \((3/4,1)\) 均匀取 \(U_j\)，旗标为零时 \(U_j\) 仍均匀。末 \(K\) 窗取旗标为零。因而早段预备载体在 \(Q\) 下独立，平均为 \(p g(s)\)。\(N_{\rm act}\) 的 \(Q\) 均值至多 \(pM/2\)，故 \(Q(N_{\rm act}>2pM)\le1/4\)。

每个 \(b_i\) 的 \(Q\) 均值只来自静默段，绝对值至多 \(\alpha p\nu\)。其余是确定权重的独立中心化和，权重平方和至多 \(\alpha^2\sum_{\ell>K}\ell^{-2}\le\alpha^2/K\)。因此以 Hoeffding 估计并合并 \(0\le i<M\)，在充分小的 \(p\) 下，

\[
 Q(\|b\|_\infty>d/(8C))\le2M e^{-c'K}\le1/4 .
\]

\(b_i=0\) 对 \(i\ge M\)。按 \(M\) 的最小性有 \(B\le\Lambda\le B+\alpha p/M\le B+1\)。由调和和积分界，\(B/(\alpha p)\le\log(M/K)\)，且 \(\log(M+1)\le\log(K+1)+(B+1)/(\alpha p)\)。这也保证 \(pM\ge1\) 及 \(T_p\ge2M+4\) 对小 \(p\) 成立。

在 \(E_+\) 内，任一激活窗的似然比为 \(4|g(s)|\le2\)，每个静默窗的似然比至多 \((1-p)^{-1}\)。于是

\[
 \frac{dQ}{dP}\le2^{2pM}(1-p)^{-M}\le e^{4pM},
 \qquad
 q_p\ge e^{-4pM}Q(E_+)\ge\tfrac12 e^{-4pM}\ge e^{-5pM}.
\tag{6}
\]

这里 \(P\) 是原辅助量律。\(Q\) 用于估计 \(P\) 下已经存在的事件，物理激活始终使用原 \(p\)。(6) 汇总了一族满足同一带权偏差的载体字，支付 \(O(pM)\) 的对数概率成本。早段各窗要求旗标为零或激活时均匀量落在外侧四分之一，末段旗标为零，所以另有 \(q_p\le(1-3p/4)^{M-K}(1-p)^K\le e^{-3pM/4}\)。

固定符号后，试块事件独立，首个成功块的末端 \(S_\pm\) 有 \(\mathbb P(S_\pm>nM)=(1-q_p)^n\)。成功锚点已有 \(x_{S_\pm}\in I_\pm\)，所以 \(\tau_\pm\le S_\pm\)。这给出 (2) 的右界及 \(\mathbb E\tau_\pm\le M e^{5pM}\)，而 (1) 给左界及 \(\mathbb E\tau_\pm\ge T_p(1-\varepsilon_p)\)。

对任意指定的成功索引 \(m\)，事件 \(S_\pm=mM\) 只依赖锚点之前的辅助量。给定锚点及它前面试块的载体，未来热谱仍是原平稳边缘，未来辅助量仍独立。逐个载体字应用第 3 节的统一估计，再积分，得到 (3)。每一次比较都在原浴的同一条时间轴上。

任一有限停止窗 \(S\) 之后，一段连续 \(M\) 个零旗标使块末 \(h_{S+M}=x_{S+M}=0\)。其概率为 \((1-p)^M\)，未来旗标独立于 \(\mathcal F_S\)。在不交叠的 \(M\) 窗块上迭代得到 (4)，以及 \(\mathbb E[D_S\mid\mathcal F_S]\le M/(1-p)^M\)。这个离开证据只用载体作用范围有限，热谱本身仍有跨块相关。

## 5. 确定评分窗上的占用和条件风险

对任意确定评分窗 \(t\ge T_p+M\)，令 \(\mathcal J_t=\{m\ge1:t-T_p\le mM\le t-M-2\}\)。其项数 \(N_t\ge\lfloor T_p/M\rfloor-2\)。在集合中按时间先后选首个指定符号的成功块。当选中锚点 \(S\) 时，事件只约束 \(S\) 之前的辅助量，所以 (3) 适用于 \(t-S\)。特别有

\[
 \mathbb P(x_t\in I_\pm)
 \ \ge\ (1-\varepsilon_p)\{1-(1-q_p)^{N_t}\}
 \ \ge\ (1-\varepsilon_p)\{1-e^{-N_t e^{-5pM}}\}.
\tag{7}
\]

证明所计入的驻留区间已超过整块初始载体的退出时刻。(7) 给实际占用的下界，其他进入方式仍可能增加占用。

取 \(B=18\)，可将 \(\kappa,d,p_0\) 再取小，以满足 PR #278 的两窗比较误差。令 \(\mathcal E_t\) 表示 \(\mathcal J_t\) 内至少一个任意符号的试块成功。选首个成功锚点的规则不读符号，\(\mathcal E_t\) 在全局反号下不变。给定锚点、符号和预备载体，在 \(t,t-1,t-2\) 用同窗 \(U_j\) 与 \(\psi(W_j\pm s)\) 比较，分歧概率至多 \(\nu(d+2\kappa)/2+\nu\varepsilon_p\)。因此两窗乘积的误差可统一取小于 \(1/400\)。由原 Hermite 相关估计，在 \(\mathcal E_t\) 的条件混合律上，实际相邻乘积均值超过 \(1/20\)，隔一窗乘积均值为正。按原固定表的奇部系数计算，实际平方风险仍满足

\[
 R_{\mathcal E_t}(\widehat F)-R_{\mathcal E_t}^*({\rm 最新一位})
 \ \ge\ 3/2000 .
\tag{8}
\]

三个参与评分的窗都在预备载体退出以后。两种报告只用规定的可见记录。另由 \(q_p\) 的上界，\(\mathbb P(\mathcal E_t)\le2N_t e^{-3pM/4}\)。因为 \(N_t\le1+T_p/M\) 且 \(pM/[K\log(1/p)]\to\infty\)，这类事件的质量在 \(p\to0\) 时对 \(t\) 一致趋零。平方损失在 \([0,4]\)，因此从评价律中筛掉 \(\mathcal E_t\) 最多改变任一平方风险 \(4\mathbb P(\mathcal E_t)\)，最多改变两项风险之差 \(8\mathbb P(\mathcal E_t)\)。整体风险符号还取决于本构造之外的实际历史。[风险不等式及其余量](https://github.com/paynebrian713-stack/BRK/blob/45f83a6fd231becfb62019074192d08af097f8bb/research/bl01/u1-directional-sustained-nonzero-phase-20261206.md#L134)

## 6. 固定截断的平稳风险归约

对任意固定 \(0<p<1\) 和有限 \(M\)，可在双边的同一平稳热谱、辅助量上构造平稳载体律。对任意给定窗，向过去找最近一个已结束的 \(M\) 窗静默段。从该段结束处开始，载体缓冲恰为零，由原递推唯一继续。独立旗标保证此段几乎必然存在。选择更早的静默段会在下一个静默段末端给出同一缓冲，因此构造相容并且平移协变。任何使用同一驱动的平稳解也在这些锚点给出同一状态。

用同一驱动耦合普通启动和平稳解。第一个完整静默块结束后，未来载体和读出逐窗一致。对评分窗 \(t\ge3\) 的四窗边缘，其到平稳四窗边缘的 TV 距离至多

\[
 [1-(1-p)^M]^{\lfloor(t-3)/M\rfloor}.
\tag{9}
\]

固定表和任意允许记录集的最优报告都可在 \([-1,1]\) 内取值，损失在 \([0,4]\)。每项风险到对应平稳风险的差至多 (9) 的四倍，每项风险改善的差至多八倍。固定 \(p,M\) 的风险改善收敛到一个实际平稳值，其极限若严格为正或负，就确定充分晚的评分符号。该归约只比较使用同一热谱的解，式 (9) 中的几何速率依赖于 \(M\)。

## 7. 证据、资源与后续

本轮把三种结论接到了同一装置上。启动阶段有全截断统一的固定表风险保证，指定相位有可估计的进入和驻留，固定截断的长期评分则归约到实际平稳律。两位持久记录、先报告再擦写、每窗读出作用量 \(\pi/12\)、可弃辅助位和脉冲作用量上界 \(\arcsin\sqrt p\) 均沿用原协议。有限的脉冲作用范围在证明中按 \(M\) 单计。

内部精确有理复算逐项核对了 1008 个预备载体字的似然比和 180 个准备项的均值与方差。以 \(x/[2(1+|x|)]\) 为有理响应、\(\alpha=1/3\)、\(M=2\)，在两组确定谱向量、三种初始载体和两种激活率下枚举 49152 条完成路径，核对 96 个锚点后条件律单元。对 \(M=1,2\)，用同一均匀量耦合两种初始载体，共检查 12 种静默配置及 6756 项加权转移。前述高斯热谱结论来自解析推导。BRK 接口未开放 BL-01 契约及证明前沿，独立形式验收与装置实测待完成。

下一项可围绕平稳四窗律控制原 \(u_{\rm safe}\) 对应的二次谐波，或直接估计实际固定表的平稳风险差。比较进入和回返的概率成本仍是推导全截断结论的关键。原可见全史与后缀的后验差，以及原稿 §5.4 的独立证明仍待推进。
