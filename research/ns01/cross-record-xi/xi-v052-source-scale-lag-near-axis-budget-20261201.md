# Ξ v0.52 出生峰值尺度的滞后与近轴功预算

2026-12-01，NS-01，推导基准 main 451937671a000d856d792fe9e4279957beaf78db，整合基准 46ebee665948272d6b2b27de8c742d22eccb577e。承接 [Ξ v0.51 的同父伴随核](xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md)、[Ξ v0.50 的原幅值截点](xi-v050-age-cut-removal-and-peak-band-budget-20261130.md)、[Ξ v0.45 的原全空间有符号功](xi-v045-born-response-peak-time-and-arrival-cancellation-20261130.md) 和 [原读取换代](rule-replacement-and-singularity-audit-20261201.md)。并发 [同父接缝复盘](global-handoff-dependency-review-20261201.md) 的 R3 保留，本步估计其 R4 所需的实际功。

## 1. 原查询和本次扣除范围

沿用 v0.50–0.51 的同一黏性一、三维全空间、无外力、有限能量、严格轴对称强解及所有正规前缀。$F=u^\theta/r$，$H_q=(F^2-q^2)_+$，$G_\ell(s)=\partial_z H_\ell(s)$，$\phi_t=w(t)H_k(t)$，其中 $0\le w\le1$，固定 $\ell\ge k>0$。$m(t)$ 是原滚动峰值，$M_j=2^j m(a)$，$\mathcal I_j(T)$ 是原真实峰值档，$d\bar x=dx/(2\pi)$，$D_c^w$ 和 $P_c^w$ 是原临界密度和时间积分。源、漂移 $b$、Hodge 恢复、符号和终端权重均沿用 (51.3)。若采用额外可测权 $0\le c(s,t,x,y)\le1$，要求对两个空间变量分别轴对称，按 [读取换代 §2](rule-replacement-and-singularity-audit-20261201.md) 在每个实际出生点 $x$ 取终端 $c(s,t,x,\cdot)\phi_t$。

记 $s\in\mathcal I_j(T)$、$t\in\mathcal I_n(T)$、$g=n-j$，$d=t-s>0$。取固定整数 $J\ge1$。由于 $2^JM_j\le 2^Jm(s)\le m(t)<2M_n$，原幅值条件强迫 $g\ge J$。以下两种扣除均作用于同一个原有符号功。原固定滞后、耗散龄、滚动峰值时间及其它子查询条件可以同时保留。

**固定接收径向尺度。** 给 $K,R>0$ 与 $\gamma,\beta\ge0$、$\gamma+2\beta<1$，考虑配对
$$
d\le K\,2^{\gamma g} M_j^{-2},
\qquad r_y\le R\,2^{\beta g}/m(t).
\tag{52.1}
$$
记该部分功为 $W_{\rm part}^{w,c}(a,T)$。对所有正规前缀，
$$
\boxed{\quad
|W_{\rm part}^{w,c}(a,T)|
\le C_{G_*,\gamma,\beta} K R^2\,2^{-(1-2\beta-\gamma)J}P_c^w(a,T).
\quad}
\tag{52.2}
$$
$G_*$ 为实际环量上界。特别地，$\gamma=1/2,\beta=0$ 用原峰值径向尺度，并去掉在出生峰值时间单位内长度至多 $K2^{g/2}$ 的这部分功。

**保留全空间接收。** 定义原有效平方长度在峰值单位下的读数
$$
\mathfrak r_w(t)=\frac{m(t)^2N_\phi(t)}{D_c^w(t)},
\qquad N_\phi(t)=\int r\phi_t\,d\bar x.
$$
当 $D_c^w=0$ 时取零，此时 $\phi_t=0$ 几乎处处。允许全空间接收，包括 $w=1$。固定 $0\le\gamma<1$，只限制滞后
$$
d\le \frac{K2^{\gamma g}}{M_j^2(1+\mathfrak r_w(t))}.
\tag{52.A}
$$
该部分功同样有绝对上界 $C_{G_*,\gamma}K\,2^{-(1-\gamma)J}P_c^w(a,T)$。全空间有效长度较大时，能按此估计扣除的实际滞后区间会缩短，甚至可能为空。这个切点要用接收时刻的实际读数。出生时可得数据的约束见并发 [前缀能量半径](../../brk/xi-handoff-admission-20261201/prefix-energy-envelope-20261201.md)。

## 2. 以单对实际滞后估计轴向访问长度

固定 $s<t<T_*$，置 $B_z=\int_s^t\|b^z(v)\|_\infty\,dv$、$L=\sqrt d+B_z$。在 (51.4) 的截轴扩散上，存活时有
$$
|Z_t-z|\le B_z+\sqrt2\,|B_d^z|,
\qquad B_z\le m(t)d.
$$
右侧布朗增量从 $s$ 起算。由 (51.4)、(51.7) 的弱 $L^{3/2}$ 界和 $p=4/3$ 矩估计，对任意非负轴对称终端 $\psi\le H_k(t)$，$N_\psi=\int r\psi\,d\bar x$，有
$$
  \left(\mathbb E[|q[\psi](X_t)|^{4/3}\mathbf1_{\{\kappa_\varepsilon>t\}}]\right)^{3/4}
  \le C N_\psi/d .
\tag{52.3}
$$
截轴极限及读出与原 $p_{t,\psi}$ 的一致性沿用 v0.51 §2。

按长度 $L$ 的半开轴向段划分终端，中心为 $z_i$，令 $N_i=\int_{\text{段 }i}r\phi_t\,d\bar x$。给定出生点 $x=(r,z)$，段内终端 $\psi_i=c(s,t,x,\cdot)\phi_t\mathbf1_{\text{段 }i}$ 的质量至多 $N_i$。若 $A=|z-z_i|\ge4L$，在存活且 $|Z_t-z|\le A/2$ 时，该段和过程终点轴向相距至少 $A/2-L/2$，由 (51.7) 贡献至多 $C N_i/A^2$。其余存活路径满足 $\sqrt2|B_d^z|\ge A/4$。用 Hölder 及 (52.3)，其绝对贡献至多 $C N_i d^{-1}\exp(-c_0 A^2/d)$。$A<4L$ 时直接用 (52.3)。因 $L^2\ge d$，归并两种情况可写为
$$
|p_{t,\psi_i}(s,r,z)|
\le C\frac{N_i}{d}(1+|z-z_i|/L)^{-2}.
\tag{52.4}
$$
该界逐出生点成立。先有限分段，再以 (51.7) 的 $L^{6/5}_3\to L^2_3$ 连续性以及 (51.4) 的正时平滑传到全终端。取可测版本沿用 (51.3) 的核读法。

v0.45 §2 在出生切片上已给 $|G_\ell(s,r,z)|\le C_{G_*}m(s)^5(1+m(s)r)^{-3}$。因此
$$
\int_0^\infty \mathop{\rm ess\,sup}_z |G_\ell(s,r,z)|\,r\,dr
    \le C_{G_*}m(s)^3.
\tag{52.5}
$$
(52.4) 的轴向权积分为 $2L$。先对实际源取绝对值，再按段求和，得到对任意配对权的同一出生、接收时刻上界
$$
\left|\int G_\ell(s,x)\,p_{t,c(s,t,x,\cdot)\phi_t}(s,x)\,d\bar x\right|
\le C_{G_*}m(s)^3 N_\phi(t)\frac{\sqrt d+B_z}{d}
\le C_{G_*}m(s)^3 N_\phi(t)\big(d^{-1/2}+m(t)\big).
\tag{52.6}
$$
此处 $N_\phi(t)=\sum_iN_i=\int r\phi_t\,d\bar x$，每个段的终端质量只在这个和中进入一次。有限正规前缀上 $d^{-1/2}$ 在时间可积。对同一个读数也可按 (51.8) 取段宽 $\sqrt d+d^{1/4}D(s,t)^{1/2}$，因而 (52.6) 中的 $B_z$ 可以取这两种访问长度的漂移尺度中较小者。

## 3. 在原临界预算下累加

在原幅值档对上，(50.1) 给 $d^{-1/2}\le c_0^{-1/2}m(s)\le c_0^{-1/2}m(t)$，故 (52.6) 进一步由 $C_{G_*}M_j^3m(t)N_\phi(t)$ 控制。这里用 $m(s)<2M_j$。固定接收时刻 $t$ 与档差 $g$。若限制了接收半径，先将终端限在 (52.1) 的径向区，记此时质量为 $N_g(t)$，则
$$
m(t)^2 N_g(t)\le 2R^2\,2^{2\beta g}D_c^w(t).
$$
实际出生集合只可在从 $t$ 回看长度 $K2^{\gamma g}/M_j^2$ 的区间内。放开该集合到整个回看区间作绝对积分，上项给 $C_{G_*}KM_jm(t)2^{\gamma g}N_g(t)$。由 $m(t)\ge M_n=2^gM_j$，这至多是
$$
C_{G_*}K R^2D_c^w(t)\,2^{-(1-2\beta-\gamma)g}.
\tag{52.7}
$$
实际出生档不交，对 $g\ge J$ 的几何级数求和得到 (52.2)。

若采用 (52.A)，同一计算保留全空间 $N_\phi(t)$。时间长度多出 $(1+\mathfrak r_w(t))^{-1}$，因而每档的系数至多为
$$
 C_{G_*}K D_c^w(t)\frac{\mathfrak r_w(t)}{1+\mathfrak r_w(t)}
              \,2^{-(1-\gamma)g}.
$$
求和给出所述全空间结论。若取固定滞后 $d\le K2^{\gamma g}/M_j^2$ 又保留全空间接收，原计算给 $C_{G_*,\gamma}K2^{-(1-\gamma)J}\int_a^T D_c^w(t)\mathfrak r_w(t)\,dt$。这是对 [接缝复盘 §5](global-handoff-dependency-review-20261201.md) 的有效接收因子的逐时读取。

两个估计逐实际时间对取绝对值，适用于原查询的任何子集。旧峰值档的归一化总时长和访问宽度无需一致有界。$J$ 大时原幅值条件已强迫 $\mathcal T(s,t)\ge c_0J$，故所支付的部分位于 v0.45 的小 $\mathcal T$ 吸收域之外（见 (50.2)）。在指定滞后区内，幅值差取固定倍数即可（对照 v0.48 (4.5) 的次幂幅值差）。

## 4. 原预算的增量与剩余检验

- 例如选 $\gamma=1/2,\beta=0$、固定 $R,K$，可取一个与正规前缀无关的 $J$ 使本段绝对功至多 $P_c/48$。对 R4 先保留原轴向掩码，再在其实际保留域内扣出该部分；原 $P_c/24+C_J$ 测试还需其余功获得相应余量。更一般地，本界可以与 v0.51 轴向远隔界用于互补掩码，合计损失可压到任意 $\epsilon P_c$。在 v0.45 关于首次不可续的参数和原 $\mathcal E_*$ 下，去掉这两部分仍留下至少 $1/3-\epsilon$ 的归一化净功下极限。这个下界属于去掉两部分的原 $\mathcal E_*$，其中也可能有不满足幅值差的配对。
- 固定近轴终端时，接下去读实际长滞后 $d>K2^{\gamma(n-j)}M_j^{-2}$。仅用原 (51.8) 的 $N_\phi(t)/d$ 界和 NS-154 的 $\|G_\ell(s)\|_1\le 2\sqrt2 D_{k/2}(s)$，该部分的绝对功至多
$$
\frac{C R^2}{K}
\sum_n P_{c,n}^w(T)
\sum_{j\le n-J}2^{-(2+\gamma)(n-j)} \int_{\mathcal I_j(T)}D_{k/2}(s)\,ds .
\tag{52.8}
$$
这里 $\beta=0$，$P_{c,n}^w(T)=\int_{\mathcal I_n(T)}D_c^w(t)\,dt$。(52.8) 的实际加权量还没有足够小的估计。下一项是在同一物理接收者上，保留原 (51.1) 的有符号项，检验能否用真实长滞后内的局部源或旧切片抵消支付它。全空间使用 (52.A) 时，剩余滞后下限带实际因子 $(1+\mathfrak r_w)^{-1}$，用 (51.8) 取绝对值会留下接收规模与源档质量的乘积。原全空间门槛及 AH 首达共同载体仍待证明。
- 手工解析，回读实际截轴传播、远近核、出生切片、半开峰值档和尺度。独立数学复核及形式验收待做。在线 BRK 归一化周期瞬时契约未导入此 NS-01 同父历史，本步以仓库冻结版本为依据。
