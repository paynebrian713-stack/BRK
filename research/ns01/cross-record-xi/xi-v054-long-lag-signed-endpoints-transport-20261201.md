# Ξ v0.54 长滞后功的有符号端点与输运余项

2026-12-01，NS-01。推导基准 main f98942d84285e6279f969a2ae311040c17e8be9b，整合基准 758356fa3e8437c44b91118894f00a3926ff2ecf。本步沿用 [v0.49 的真实速度伴随](xi-v049-adjoint-velocity-and-physical-time-budget-20261130.md)、[v0.50 的峰值档](xi-v050-age-cut-removal-and-peak-band-budget-20261130.md) 和 [v0.52 的真实长短滞后切分](xi-v052-source-scale-lag-near-axis-budget-20261201.md)。并发 [v0.53](xi-v053-source-sum-and-receiver-tail-budget-20261201.md) 保留全空间权重的绝对值上界。本步在同一未加空间掩码的长滞后时间查询中保留符号，估计旧切片端点的扩散部分。

## 1. 同一父解与长滞后区间

沿用黏性一、三维全空间、无外力、有限能量、严格轴对称强解及所有正规前缀 $a\le T<T_*$。物理测度为 $d\bar x=dx/(2\pi)$。$b$ 是实际子午速度，$f=u^\theta$，$F=f/r$，$H_q=(F^2-q^2)_+$，固定 $\ell\ge k>0$。终端仍为 $\phi_t=w(t)H_k(t)$，$0\le w\le1$ 对接收空间轴对称，只依赖接收时刻和位置，允许 $w=1$。记 $N_\phi(t)=\int r\phi_t\,d\bar x$，$D_c^w(t)$ 及 $P_c^w(a,T)$ 沿用 v0.52。

固定接收时刻 $t$，取原峰值档 $t\in\mathcal I_n(T)$。出生在档 $j$，记 $g=n-j$，$M_j=2^jm(a)$。幅值条件 $m(s)\le2^{-J}m(t)$ 强迫 $g\ge J\ge1$。长滞后要求 $t-s>d_{jn}(t)$，其中
$$
d_{jn}(t)=K2^{\gamma g}M_j^{-2}
\quad\text{或}\quad
d_{jn}(t)=\frac{K2^{\gamma g}}{M_j^2(1+\mathfrak r_w(t))},
\qquad
\mathfrak r_w(t)=\frac{m(t)^2N_\phi(t)}{D_c^w(t)} .
$$
固定 $K>0$、$0\le\gamma<1$，零分母约定同 v0.52。可一并保留 $0<t-s<\tau_0$，以及原耗散龄与滚动峰值时间的两个单调出生端限制。固定 $t,j$ 时各上限对 $s$ 的允许域为前缀，短物理滞后给下端，所以余下 $S_j(t)$ 是区间或空集。只计正长区间，端点记 $\alpha_j(t)<\beta_j(t)$，时间端点归属不影响积分。设 $S(t)=\bigcup_j S_j(t)$。每个正规前缀只涉及有限档。以下不对依赖出生位置 $x$ 的空间权做分部积分。

## 2. 真正的符号抵消与固定低源

设 $V_t(v)$ 为 v0.49 (49.2) 的实际伴随速度，终端 $-\mathbb P(\phi_t e_r)$，其中 $\mathbb P$ 是物理 Leray 投影。记 $I_t(v)=\langle b(v),V_t(v)\rangle_3$。由 (49.14)，
$$
\sum_j\int_{S_j(t)}\langle rF(s)^2e_r,V_t(s)\rangle_3\,ds
 =\sum_j\{I_t(\beta_j)-I_t(\alpha_j)\}.
\tag{54.1}
$$
同一端点若是一个区间的右端和下一个区间的左端，其读数在固定 $t$ 上精确抵消。这个恒等式依然使用实际漂移和原终端。

从全源 $F^2$ 换回原阈值源 $H_\ell$ 只需一次统一有限修正。对固定 $t$，令 $L_\ell(s)=\min\{F(s)^2,\ell^2\}$，令 $\Omega_{L,t}$ 为从 $a$ 零开始、在整个真实 $b$ 下由源 $\mathbf1_{S(t)}(s)\partial_z L_\ell(s)$ 产生的 $\Omega$ 分量。时间掩码在空间中为常数。按 [NS-152 的物理 $L^2$ 测试](../radial-stretch/NS-152-high-amplitude-source-20261129.md)，保留非负轴迹项并用 Young，
$$
\sup_{a\le v\le t}\|\Omega_{L,t}(v)\|_2^2
 \le C\int_a^t \|L_\ell(s)\|_2^2\,ds
 \le C\ell^2D(a,T_*),
\qquad D(a,T_*)=\int_a^{T_*}\|\nabla u(s)\|_2^2\,ds.
$$
初值和掩码都是每个固定终端 $t$ 的实际查询数据。用 [NS-154 §4](../radial-stretch/NS-154-matched-threshold-memory-20261129.md) 的 Hodge $L^2_3\to L^6_3$ 和 $\int_a^{T_*}\|r\phi_t\|_{6/5}\,dt<\infty$ 得
$$
W_{\rm long}^{w}(a,T)=
    \int_a^T\sum_j\{I_t(\beta_j)-I_t(\alpha_j)\}\,dt+O_{a,\ell,u,T_*}(1).
\tag{54.2}
$$
有限项是被减去的整份低源有符号功，绝对值一致有界。该支付作用在 $S(t)$ 的并集上，次数与区间数量无关。对时间掩码可先作有界平滑逼近，再用同一物理能量不等式传到各原区间。

## 3. 扩散端点与真实输运的精确拆分

固定同一个终端 $t$，在 $v\le t$ 任选一个时间函数 $c_t(v)$ 作为共同轴向参考速度，要求对 $(t,v)$ 可测、在每个正规前缀有界。令 $Z_t(\sigma,v)=\int_\sigma^v c_t(\xi)\,d\xi$。定义参考传播 $\mathcal U_t(v,\sigma)=\tau_{Z_t(\sigma,v)}e^{(v-\sigma)\Delta_3}$，其中 $\tau_h q(x)=q(x-he_z)$，其终端伴随为 $V_t^c(v)=\mathcal U_t(t,v)^*[-\mathbb P(\phi_t e_r)]$。所有端点使用同一个 $c_t$。取 $c_t=0$ 即普通热参考。

对每个实际端点 $\sigma$，$B_\sigma(v)$ 是 v0.49 (49.1) 从 $b(\sigma)$ 起步的真实齐次子午速度，$\omega_\sigma(v)=\operatorname{curl} B_\sigma(v)=r S_b(v,\sigma)\Omega(\sigma)e_\theta$。由 (49.1) 及
$\mathbb P[(c_t e_z)\times\operatorname{curl}B_\sigma]=-c_t\partial_z B_\sigma$，
$$
(\partial_v-\Delta_3+c_t(v)\partial_z)B_\sigma
 =\mathbb P[(b(v)-c_t(v)e_z)\times \omega_\sigma(v)] .
$$
这是同一 $B_\sigma$ 的 Duhamel 公式。并未解一个新的 NS 父解。与终端配对得到
$$
I_t(\sigma)=H_t^c(\sigma)+\int_\sigma^t
 \langle (b(v)-c_t(v)e_z)\times\omega_\sigma(v),V_t^c(v)\rangle_3\,dv,
\qquad
H_t^c(\sigma)=-\langle\mathcal U_t(t,\sigma)b(\sigma),\phi_t e_r\rangle_3 .
\tag{54.3}
$$
对正规前缀，$B_\sigma$ 和真实切片有物理 $H^1_3$ 能量控制，$\phi_t e_r$ 有 $L^2_3$ 迹。参考平移保留无散度、Leray 投影和球形热核的范数，以上等式可在这些空间中传递。

在每个固定 $t,v$，先对真实有符号端点作合并。记实际标签
$$
\omega_{S,t}(v)=r\int_a^v S_b(v,s)
    \mathbf1_{S(t)}(s)\partial_z F(s)^2\,ds\,e_\theta,
\qquad \omega_b(v)=\operatorname{curl}b(v).
$$
若 $v\ge\beta_j$，$\omega_{\beta_j}(v)-\omega_{\alpha_j}(v)$ 就是该区间在 $v$ 的全源标签。若 $\alpha_j\le v<\beta_j$，其端点贡献 $-\omega_{\alpha_j}(v)$ 恰等于该区间从 $\alpha_j$ 到 $v$ 的标签减去实际 $\omega_b(v)$。$v<\alpha_j$ 时两项均为零。区间不交，因此共同回溯时间 $v$ 的合成场精确为
$$
Y_t(v)=\omega_{S,t}(v)-\mathbf1_{S(t)}(v)\omega_b(v).
\tag{54.4}
$$
实际子午涡量只在 $v\in S(t)$ 时扣掉一次。等价地，在这些回溯时刻，$Y_t(v)$ 是固定初始切片及此前未选出生标签之和的负值；在 $v\notin S(t)$ 时，它是此前已选标签。由 (54.2)–(54.4)，
$$
\begin{split}
W_{\rm long}^{w}(a,T)&=\mathcal H_c(a,T)+\mathcal R_c(a,T)+O(1),\\
\mathcal H_c(a,T)&=\int_a^T \sum_j\{H_t^c(\beta_j)-H_t^c(\alpha_j)\}\,dt,\\
\mathcal R_c(a,T)&=\int_a^T\int_a^t
  \langle (b(v)-c_t(v)e_z)\times Y_t(v),V_t^c(v)\rangle_3\,dv\,dt .
\end{split}
\tag{54.5}
$$
真实漂移仍在标签里，且剩余显式乘的是相对共同轴向输运的速度。$\mathcal R_c$ 保留符号；独立对两种涡量取绝对值会丢掉 (54.4) 的抵消。

## 4. 热端点预算与原累计目标

热传播与轴向平移后的场依然轴对称，其径向分量在轴上为零。以三维热核的 $\|\nabla G_d\|_1\le C/\sqrt d$ 和 $L^\infty$ 收缩，沿径向从轴积分可得
$$
|H_t^c(\sigma)|\le C m(\sigma)
       \min\{\|\phi_t\|_1,N_\phi(t)/\sqrt{t-\sigma}\}.
\tag{54.6}
$$
常数不依赖共同轴向平移。长滞后两端点都满足 $m(\sigma)\le2M_j$ 和 $t-\sigma\ge d_{jn}(t)$。原倍增下界 (50.1) 也传到端点，给 $t-\sigma\ge c_0/(4M_j^2)$。对长滞后的第一种门槛，逐档把 (54.6) 的第二项累加，
$$
\boxed{
|\mathcal H_c(a,T)|
\le C_\gamma K^{-1/2}2^{-(2+\gamma/2)J}
       \int_a^T m(t)^2N_\phi(t)\,dt .
}
\tag{54.7}
$$
若 $w$ 支撑于 $r\le R/m(t)$，右端至多 $C_\gamma R^2 K^{-1/2}2^{-(2+\gamma/2)J}P_c^w(a,T)$。这里已付的是原有符号功的热端点项，无需逐档的 $Q_j=\int_{\mathcal I_j}D_{k/2}$ 小性。独立于长滞后门槛，还可用 (50.1) 得 $C4^{-J}\int m(t)^2N_\phi(t)\,dt$。

对保留全空间并按 v0.52 (52.A) 调节的长滞后门槛，再用 $\|\phi_t\|_1^2\le 2D_c^w(t)N_\phi(t)$，即在 $dr\,dz$ 下对 $r\phi_t$ 做 Cauchy–Schwarz。于是接收时刻 $t$ 的端点绝对和至多为
$$
 C D_c^w(t)\sum_{g\ge J}
   \min\left\{
       2^{-g}\sqrt{\mathfrak r_w(t)},\
       4^{-g}\mathfrak r_w(t),\
       K^{-1/2}2^{-(2+\gamma/2)g}\mathfrak r_w(t)\sqrt{1+\mathfrak r_w(t)}
   \right\}.
\tag{54.8}
$$
常数可吸收 $c_0$。该正量的累计仍需对真实全空间接收尺度另估。固定非零 $\ell$ 的低源费用始终仅为 (54.2) 的一次有限项。

- 固定近轴接收尺度 $R$ 时，可先取同一个固定 $J$，将 (54.7) 压到任意预留的 $P_c$ 份额。原长滞后还欠对 $\mathcal R_c$ 的相应有符号上界。全空间时 (54.8) 的实际累计也开放。下一项在原接收者下，把 (54.4) 中的实际涡量扣除保留到 (54.5)，直接估计相对轴向输运项。共同参考速度本身不给小性。
- 含出生位置的轴向权 $c_{\rm ax}$ 仍可使用 [v0.51 (51.10)](xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) 对同一长滞后时间子集的一次误差比较；(54.1)–(54.5) 直接适用于未加该空间权的原查询。用未掩码的长短时间切分可直接回到 v0.50 的原幅值比较。若改用 v0.53 (53.14) 的空间掩码，分别给一次尾差留出原预算。
- 证据为手工解析与端点符号、轴平移恒等式、尺度和原前缀的核对。独立复核及形式验收待做。在线 BRK 仍只公开归一化周期瞬时场根契约，未导入本步物理历史。原全空间 $P_c/24+C_J$、同族首达与 Hall／Ξ 闭合仍开放。
