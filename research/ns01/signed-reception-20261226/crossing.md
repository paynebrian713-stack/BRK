# 首次到达同一移动中线之前和之后

2026-12-26 · NS-01 · [摘要](README.md) · [原始区间](budget.md) · [漂移费用](action.md) · [合计](prefix.md)

## 1. 带符号的终端核

对[一对出生与接收区间](budget.md)，记出生中点 \(z_0\)、半宽 \(l\)，接收中点 \(y_0\)、半宽 \(k\)，出生半径 \(\rho\)、接收半径 \(r\)，时间 \(s<t\)，\(D=t-s\)。下文 \(k\) 只作半宽。对实数 \(p\)，令
\[
 H_r(R,p)=\frac{R^2}{2\pi}\int_0^\pi
 \frac{\sin^2\theta\,d\theta}
      {(r^2+R^2-2rR\cos\theta+p^2)^{3/2}},\qquad
 \kappa(R,y)=H_r(R,y-k)-H_r(R,y+k),\quad y>0 .
\]
这是五维 Newton 势 \(1/(8\pi^2|X-Y|^3)\) 按 \(4\pi\sin^2\theta\,d\theta\) 积分并转到 \(d\mu=R\,dR\,dZ\) 的核。它在绝对轴向距离上递减，故 \(\kappa\ge0\)。令
\[
       \Phi(R,Z)=\operatorname{sgn}(Z-y_0)\kappa(R,|Z-y_0|).
\]
这正是通过 \(\mathcal U=\partial_z(-\Delta_5)^{-1}\) 对真实接收区间积分后的右端减左端。单点奇性由第 3 节的积分界处理。

用[原物理漂移传播](../cross-record-xi/xi-midpoint-reflection-work-20261208/README.md) 的过程
\[
 dR=(v-1/R)du+\sqrt2\,dB^1,\qquad
 dZ=b\,du+\sqrt2\,dB^2,
\]
在轴上杀死。记 \(\zeta\) 为杀死时刻。这里用 \(d\mu\) 的伴随生成元，\(\partial_{RR}-R^{-1}\partial_R+\partial_{ZZ}+B\cdot\nabla\)，由无散性及分部积分得到。对离轴终端测试，可先在 \(R>\epsilon\) 停止。原后向测试的轴迹为 \(O(R^2)\)，也可由五维前向演化的 Lebesgue 伴随乘 \(R^2\) 得到。放宽停止半径后，轴上不额外注入质量。故
\[
       \mathfrak p=\mathbb E_L[\Phi;\zeta>t]-\mathbb E_R[\Phi;\zeta>t],
\]
下标分别指从 \(z_0-l,z_0+l\) 出发，半径同为 \(\rho\)。

## 2. 首达时刻与半径缺一不可

取任意确定的 \(C^1\) 曲线 \(m\)，满足 \(m(s)=z_0,\ m(t)=y_0\)。曲线可以依赖整对区间与已固定的真实解，不依赖某次扩散样本。令 \(\tau\) 为首次 \(Z=m(u)\) 的时刻。未到达就杀死的路径不再计算。对到达事件 \(\tau<t\wedge\zeta\)，令 \(\nu_L,\nu_R\) 为两端在
\(a_*=(\tau,R_\tau)\) 上的次概率分布。记
\[
       \nu=\nu_L+\nu_R,\qquad
       x=\frac{d(\nu_L-\nu_R)}{d\nu}.
\]
从相同的 \(a_*\) 在中线处重新读取后续真实转移，终端活着且在右侧或左侧的分布，按 \((R_t,|Z_t-y_0|)\) 折到同一半面，分别记为 \(p_+,p_-\)。写
\[
        p=p_++p_-,\qquad y=\frac{d(p_+-p_-)}{dp},\qquad
        d\omega=d\nu(a_*)\,dp_{a_*}(R,\xi).
\]
导数在零测处补零，\(|x|,|y|\le1\)，\(\int d\omega\le2\)。密度按核可测地选取，例如用细化的可数网格上质量比的极限。首先按到达时刻和半径条件化，不能把两个端点的总到达概率代替 \(\nu_L,\nu_R\)。

在未碰中线而仍活着的路径上，左出生始终在左侧，右出生始终在右侧，计入的都是负功。把两端未碰的 \(|\Phi|\) 期望之和记为 \(N_0\ge0\)。由强 Markov 性，碰线部分具有相同的后续转移核。于是
\[
 \boxed{\qquad\mathfrak p=-N_0+\int \kappa(R,\xi)\, x(a_*)\,y(a_*,R,\xi)\,d\omega .
                 \qquad}                                         \tag{5}
\]
确实，碰线部分就是 \(\int (d\nu_L-d\nu_R)\int\kappa(dp_+-dp_-)\)。在终点刚好碰线时核差为零。两处分布差只在同一个 \(a_*\) 上相乘。若 \(\nu_L=\nu_R\) 或对 \(\nu\) 几乎处处有 \(p_+=p_-\)，则净功非正。若二者皆不为零，还需要符号配合并支付 \(N_0\) 和碰线后的反向功。

[先前中点稿](../cross-record-xi/xi-midpoint-reflection-work-20261208/README.md) 已保留碰线后的真实反射差，[移动端点稿](../cross-record-xi/xi-moving-pole-reflection-defect-20261208/README.md) 已区分反射奇偶部。本次同时匹配两端中点，把两个出生端的首达测度先相减，再和同一首达点之后的方向差相乘。接收用原四次权，未沿用旧分支的预算常数。

## 3. 正项可用的终端质量和核

记
\[
 m_+=\int(xy)_+d\omega,\quad
 A=\int x^2d\nu,\quad D_1=\int y^2d\omega,\quad
 P^+=\int\kappa(xy)_+d\omega,\quad P^-=\int\kappa(xy)_-d\omega .
\]
则
\[
  m_+\le\sqrt{A D_1},\qquad A,D_1\le2,\qquad
  0\le P^+\le \frac{C_1}{\sqrt{t-s}}\,m_+^{2/3},\quad
                    C_1=4^{1/3}\sqrt3 C_S .                     \tag{6}
\]
第一式由后段质量至多为一和 Cauchy–Schwarz 得到。为证最后一式，令 \(g\,d\mu\) 为 \((xy)_+d\omega\) 忘掉 \(a_*\) 后的终端测度，延拓到整个平面时在另一侧补零。它不超过两端物理转移在两侧折叠后的总和。由[上游无源界 (24)](../meridional-pressure-20261226/axial.md)，
\[
                 \|g\|_\infty\le4(3C_S^2/(t-s))^{3/2} .
\]
该界对离轴点源由光滑近似得到。这里用的是完整滞后，未从 \(\tau\) 起算短时间奇性。因 \(R^2\sin^2\theta\le r^2+R^2-2rR\cos\theta+p^2\)，有
\[
 H_r(R,p)\le(4\pi)^{-1}\int_0^{2\pi}
                     (r^2+R^2-2rR\cos\theta+p^2)^{-1/2}d\theta .
\]
在三维球半径 \(d\) 内用上确界，在外用总质量，\(\int\kappa g\,d\mu\le d^2\|g\|_\infty/2+m_+/(2d)\)。取 \(d^3=m_+/\|g\|_\infty\) 即得 (6)。零值直接处理。同样的界对不加权的两端及碰线负项也适用，足以保证[前稿 (4)](budget.md) 中每个正规前缀的绝对可积性。
