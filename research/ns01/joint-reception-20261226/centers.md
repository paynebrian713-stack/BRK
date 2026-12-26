# 同一接收区间面对许多随流中线

2026-12-26 · NS-01 · [判断](README.md) · [重新合并历史](history.md) · [全前缀](budget.md)

## 1. 仍用原来的旧输入

这里严格沿用[上次的旧输入与接收区间](../signed-reception-20261226/budget.md) 和[物质中线 (17)–(21)](../signed-reception-20261226/shared.md)。三维全空间、无外力、黏性一、非零旋流的光滑有限能量轴对称不可压 NS 强解，初值无散且属 \(H^k,\ k\ge3\)，固定 \(0<a<T<T_*\)。\(T_*\) 为候选有限首次奇异时刻。用 \(d\mu=r\,dr\,dz\)，\(f=u^\theta,\ F=f^2,\ V=\int F^2d\mu,\ W=F/\sqrt V,\ \Pi=W^2\)。\(\mathcal U=\partial_z(-\Delta_5)^{-1}\) 读向内速度除以半径。接收 \(W(t,r,\cdot)>q\) 的轴向连通区间 \(I=(y-k,y+k)\) 用测度 \(d\gamma_t=2q r\,dr\,dq\,\#(dI)\)，有 \(\int 2k\,d\gamma_t=1\)。

令 \(h_j=2^{-j}(T_*-a),\ t_j=T_*-h_j,\ I_j=[t_j,t_{j+1})\)。取 \(t\in I_n\)，只纳入 \(j\le n-2\) 的出生对 \(\alpha=(s,\rho,\text{层高},\text{区间})\)。沿用上次式 (1) 的正部截断和全部门槛，以 \(d\beta=\sum_{j\le n-2}d\beta_j\) 表示这些实际出生权。所有求和均先在有限正规前缀上做。

记 \(m_\alpha=m_\alpha(t)\) 为真实子午流输送出生中点后的轴向坐标。该对的终端有符号密度 \(q_\alpha\) 由两端物理转移相减。在未碰线部分，把两端在相同半径和相同离线距离的分布取公共部分 \(c_\alpha\)，展开到左右两侧相减得 \(q_{c,\alpha}\)，其余为 \(q_{e,\alpha}\)。记 \(p_{c,\alpha}(I)=\int_I \mathcal U q_{c,\alpha}(r,z)dz\)。半径 \(r\) 和层高由接收标签给定。上次 (19)–(20) 给
\[
 (p_{c,\alpha}(I))_+
 \le 2w_\alpha\min\{2^{1/3}k,\operatorname{dist}(m_\alpha,I)\},
 \qquad
 w_\alpha=\frac{C_H\|c_\alpha\|_1^{1/3}}{t-s}.
\]
特别地，闭区间覆盖中线时该对的公共部分读数非正。只用这条结论不会约束未匹配部分。

## 2. 从逐条中线改为一个分布

对同一时刻所有旧源，定义中线的加权分布
\[
 \eta_t(E)=\int \mathbf1_{\{m_\alpha\in E\}}\,w_\alpha\,d\beta(\alpha).
\]
令 \(I_x=[y-k-x,y+k+x]\)，\(K=2^{1/3}k\)。则
\[
 \begin{split}
 \Gamma_t(I)&=2\int_0^K\eta_t(\mathbb R\setminus I_x)\,dx,\\
 N_t(I)&=\int(p_{c,\alpha}(I))_-d\beta(\alpha),\\
 \int p_{c,\alpha}(I)d\beta(\alpha)&\le\Gamma_t(I)-N_t(I).
 \end{split}                                                     \tag{1}
\]
这里 \(v_-=\max(-v,0)\)。证明是将最小值写为 \(\int_0^K\mathbf1_{\{\operatorname{dist}>x\}}dx\)。两个尾部 \(\eta_t((-\infty,y-k-x))\) 和 \(\eta_t((y+k+x,\infty))\) 分开给出同一接收区间左方和右方的中线权。接收区间在中线右方时读前一项，在左方时读后一项。来自两侧的正项都可能同号，不能取两尾之差。

设 \(0\le b\le K\)。直接得到
\[
 \Gamma_t(I)\le 2b\,\eta_t(\mathbb R)
                    +2(K-b)\eta_t(\mathbb R\setminus I_b).         \tag{2}
\]
例如若有 \(1-\epsilon\) 的加权中线落在 \(I_b\)，上界相对 \(2K\eta_t(\mathbb R)\) 至多为 \(b/K+(1-b/K)\epsilon\)。反过来，若实际公共部分净功至少为 \(2K\eta_t(\mathbb R)\delta\)，则对任意 \(0\le b<K\) 必有
\[
 \eta_t(\mathbb R\setminus I_b)
    \ge\frac{(K\delta-b)\eta_t(\mathbb R)+N_t(I)/2}{K-b}.
\]
至少一个尾部达到右侧的一半。主张只限共同部分。中线在一侧高度集中时，(1) 的正项上界确实可以随其总权线性增长。它本身没有排除重用。

## 3. 未配上的部分先在同一物理点相加

令
\[
 Q_e(t)=\int q_{e,\alpha}(t)d\beta(\alpha),\qquad
 Z_e(t)=\int\Pi(t)\mathcal U Q_e(t)d\mu .
\]
在每个物理点分别累加正、负密度为 \(P,N\)。则
\[
 \|Q_e\|_1=\int\|q_{e,\alpha}\|_1d\beta-2\int\min(P,N)d\mu .
\]
对 \(L^\infty\) 同样先计算 \(|P-N|\)。由[核界 (25)–(27)](../meridional-pressure-20261226/axial.md) 在半径 \((\|Q_e\|_1/\|Q_e\|_\infty)^{1/3}\) 处分开，
\[
 |Z_e(t)|\le\tfrac92\|Q_e(t)\|_1^{1/3}\|Q_e(t)\|_\infty^{2/3}.
\]
零场取零。正时间间隔及上次的物理热界保证有限前缀上这些量有限。原高旧源的总功满足
\[
 P_H(T)\le\int_a^T\left[Z_e(t)+
                   \int(\Gamma_t(I)-N_t(I))d\gamma_t\right]dt .   \tag{3}
\]
若保留 \(Z_e\) 的符号，可把它与公共部分直接相加。若用范数替代，则失去这一步的抵消。式 (3) 能直接代回[上次 (2)](../signed-reception-20261226/budget.md)，近期功与原有负项都保留。

(1) 是逐对间隙界的等价合计。(2) 给出必要的单侧尾权，(3) 允许跨出生端消去相反密度。但多个同号输入可同时落在同侧。这促使我们进一步检查真实速度项，在[历史合并](history.md) 里只对实际的同一份速度和涡量收费。
