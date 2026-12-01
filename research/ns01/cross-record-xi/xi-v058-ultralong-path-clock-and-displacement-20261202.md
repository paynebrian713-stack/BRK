# Ξ v0.58 同阶径向壳的超长滞后与路径扩散时钟

2026-12-02（Asia/Shanghai），NS-01，推导基准 BRK main 2629ddab491b22d87390e6da3385985f2a8a45b1，整合基准 91a2f7fd10cfdea782b5666971b2e4d919c453dd。承接 [v0.57 的同阶壳和原长滞后](xi-v057-comparable-radial-shell-survival-20261202.md)。使用 [v0.51 的真实截轴伴随](xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md) 的转移矩与角核、[v0.45 的高源界](xi-v045-born-response-peak-time-and-arrival-cancellation-20261130.md) 及 [v0.52 的原配对权和临界耗散](xi-v052-source-scale-lag-near-axis-budget-20261201.md)。

## 1. 原功与可支付的路径部分

沿用同一三维全空间、黏性一、无外力、有限能量、严格轴对称强解，以及每个正规前缀 $a\le s<t\le T<T_*$。取原阈值 $\ell\ge k>0$、$F=u^\theta/r$、$H_q=(F^2-q^2)_+$、$G_\ell(s)=\partial_z H_\ell(s)$。原实际峰值为 $m$，峰值档为 $M_j=2^jm(a)$ 和 $\mathcal I_j(T)$。记 $s\in\mathcal I_j(T),\ t\in\mathcal I_n(T),\ g=n-j,\ d=t-s$。原幅值门 $m(t)\ge 2^Jm(s)$ 给出 $g\ge J$。以下只读
$$
 d>K2^{4g}M_j^{-2},\qquad K>0,
$$
即 v0.57 取 $\gamma=4$ 后的超长滞后部分。

仍用物理测度 $d\bar x=r\,dr\,dz$。原接收壳为 $R_0/m(t)\le r_y\le R_1/m(t)$，$0<R_0<R_1<\infty$。令 $\phi_t=w(t)H_k(t)\mathbf1_{\rm shell}$、$0\le w\le1$，$N_\phi(t)=\int r_y\phi_t\,d\bar y$。按原 $D_c^w$ 和 $P_c^w$ 的规范，$N_\phi(t)\le 2R_1^2m(t)^{-2}D_c^w(t)$。同阶径向对满足 $\Lambda^{-1}r_y\le r_x\le\Lambda r_y$，$\Lambda\ge1$。保留实际的可测配对权 $0\le c(s,t,x,y)\le1$，分别对两个空间变量轴对称。对每个出生点固定终端 $\psi(y)=c(s,t,x,y)\phi_t(y)$，把同阶条件并入该权。原时间对的其它筛选仍可同时保留。

在 v0.51 的实际扩散上，从 $x=(r_x,z_x)$ 出生。与原记法一致，$\kappa_\varepsilon$ 为 $r=\varepsilon$ 的杀死时刻，$X_v=(R_v,Z_v)$。置 $v_m=(s+t)/2$、$\xi=1+dM_j^2$。在杀死以前定义
$$
 A_v=\int_s^v \frac{b^r(h,R_h,Z_h)}{R_h}\,dh,\qquad
 C_v=\int_s^v e^{-2A_h}\,dh .
 \tag{58.1}
$$
这里 $C_v$ 以原时间单位衡量消去径向伸缩后的扩散，称为扩散时钟。积分可停在杀死时刻。给定 $A_0,B_0\ge0$ 与 $\alpha,\beta\ge0$，记 $\nu=\alpha+\beta<1/2$。在从截轴到原杀死过程的极限中，保留下列事件上的原路径读数
$$
 \mathcal G=\left\{\kappa>t,\quad
 C_{v_m}\ge \tfrac12 e^{-2A_0}d\,\xi^{-\alpha},\quad
 |Z_t-z_x|\le B_0\sqrt d\,\xi^\beta\right\}.
 \tag{58.2}
$$
记 $W_{\mathcal G}$ 为原有符号功中用 $\mathbb E[q[\psi](X_t)\mathbf1_{\mathcal G}]$ 读取的贡献。其余存活路径用同一个 $q[\psi]$，两项相加精确恢复原同阶壳的超长滞后功。一般配对权留在终端中，未对它求导。

统一于全部原正规前缀，
$$
 \boxed{
 |W_{\mathcal G}(a,T)|
 \le C_{G_*,\nu}\,(1+B_0)e^{2A_0}\Lambda^4R_1^6
       \frac{(1+K)^\nu}{\sqrt K}\,
       2^{-(8-4\nu)J}\,P_c^w(a,T) .
 }
 \tag{58.3}
$$
$G_*$ 是原环量上界，亦可用 $P_c$ 支配右侧。固定 $\alpha=\beta=0$ 时是 $2^{-8J}$。取正的 $\alpha$ 或 $\beta$，径向时钟的允许下限或轴向位移的允许上限可按真实滞后放宽，仍可按档求和。

## 2. 用有符号径向应变得到存活率

截轴上的真实径向方程是
$$
 dR_v=(b^r(v,R_v,Z_v)-1/R_v)\,dv+\sqrt2\,dB_v^r .
$$
置 $Y_v=e^{-A_v}R_v$。因 $A$ 为有限变差，式 (58.1) 给出
$$
 dY_v=-Y_v^{-1}\,dC_v+\sqrt2 e^{-A_v}\,dB_v^r ,
 \qquad d\langle Y\rangle_v=2\,dC_v .
 \tag{58.4}
$$
对 $h,y>0$，设 $\mathscr S(h,y)=1-\exp[-y^2/(4h)]$。直接求导有
$$
 \partial_h \mathscr S
   =(\partial_{yy}-y^{-1}\partial_y)\mathscr S
   =-\frac{y^2}{4h^2}e^{-y^2/(4h)},\qquad
 \lim_{h\downarrow0}\mathscr S(h,y)=1 .
$$
任取确定的 $q_0>0$。对 $\mathscr S(q_0-C_v,Y_v)$ 用 Itô，漂移相消。固定 $0<\eta<q_0$，在 $C_v=q_0-\eta$、$v_m$ 或 $\kappa_\varepsilon$ 中最早者停止。停时前该过程有界于 $[0,1]$，局部化后可取期望。若 $\kappa_\varepsilon>v_m$ 且 $C_{v_m}\ge q_0$，则令 $\eta\downarrow0$ 时，停止值趋于一，因为时钟在 $v_m$ 之前或恰在 $v_m$ 到达 $q_0$，该时 $Y>0$。其余停止值非负。Fatou 给出
$$
 \mathbb P_{s,x}(\kappa_\varepsilon>v_m,\ C_{v_m}\ge q_0)
 \le \mathscr S(q_0,r_x)
 \le \min\{1,r_x^2/(4q_0)\}.
 \tag{58.5}
$$
这一步沿用实际漂移和噪声，径向与轴向路径无需解耦。代入 (58.2) 的 $q_0$，右侧由 $C e^{2A_0}r_x^2\,d^{-1}\xi^\alpha$ 支配，常数与截轴无关。

例如若前半程 $\frac{2}{d}\int_s^{v_m} A_v\,dv\le A_0+\frac\alpha2\log\xi$，Jensen 给 $C_{v_m}\ge q_0$。因此余项中的时钟不足必要求
$$
 \frac{2}{d}\int_s^{v_m} (v_m-v)
          \frac{b^r(v,R_v,Z_v)}{R_v}\,dv
  > A_0+\tfrac\alpha2\log\xi .
 \tag{58.6}
$$
这是前半程的加权有符号应变条件。累计正部很小只是使时钟充足的一个充分条件。

## 3. 把存活率与同一终端核相乘

固定 $s,t$，令 $L=(1+B_0)\sqrt d\,\xi^\beta$，将原接收端按轴向长 $L$ 的半开区间切分，段心记 $z_i$。记 $\psi_i$ 为固定出生点的终端在第 $i$ 段的限制，$N_i(t)=\int_{\text{第 }i\text{ 段}} r_y\phi_t(y)\,d\bar y$，则 $\sum_i N_i=N_\phi$。段终端的实际质量至多 $N_i$。由 v0.51 (51.4)、(51.7)，任意中间起点 $x'$ 满足
$$
 \mathbb E_{v_m,x'}\!\left[|q[\psi_i](X_t)|\mathbf1_{\kappa_\varepsilon>t}\right]
 \le C N_i(t)/(t-v_m).
 \tag{58.7}
$$
具体由物理测度上的截轴 Nash 核读角核的弱 $L^{3/2}$ 尾，积分即给一阶矩。这两个旧界均适用于任意已固定的非负段终端。

令 $a_i=|z_x-z_i|$。当 $a_i<4L$，先按 $v_m$ 时的状态取条件期望。事件 $\{\kappa_\varepsilon>v_m,C_{v_m}\ge q_0\}$ 只依赖该时刻以前，在上界中放掉终点位移条件，再将 (58.7) 乘以 (58.5)。当 $a_i\ge4L$，在 (58.2) 的截轴事件上，对每个段内 $y$ 有 $|Z_t-z_y|\ge a_i-B_0\sqrt d\,\xi^\beta-L/2\ge a_i/2$。角核 (51.7) 此时逐路径给 $|q[\psi_i](X_t)|\le C N_i/a_i^2$。以 (58.5) 付该事件。由 $L^2\ge d$，两种位置合起来有
$$
 \left|\mathbb E_{s,x}\!\left[q[\psi_i](X_t)\mathbf1_{\mathcal G_\varepsilon}\right]\right|
 \le C e^{2A_0}\frac{r_x^2\,N_i(t)}{d^2}\,
        \xi^\alpha(1+|z_x-z_i|/L)^{-2}.
 \tag{58.8}
$$
同一上界也成立于把绝对值移入期望后。截轴路径到达边界前一致，存活至 $t$ 的事件随 $\varepsilon\downarrow0$ 递增，式 (58.1) 在这些路径上相容。对正负部分分别取极限，(58.7) 或 v0.51 的全段一阶矩确保有限，故原路径的分拆和 (58.8) 同时传到极限。有限段分割再取和，角核界及 $\sum_i N_i=N_\phi$ 保证绝对可积。

## 4. 在实际出生时间上积分

同阶条件只需其上侧，故 $r_x\le\Lambda R_1/m(t)$。v0.45 的实际高源点界给 $|G_\ell(s,x)|\le C_{G_*}M_j^5$。在 $d\bar x$ 下，(58.8) 的径向积分为 $\int_0^{\Lambda R_1/m(t)} r_x^3\,dr_x$，轴向积分为 $2L$。于是固定 $(s,t)$ 的原实际空间功绝对值至多
$$
 C_{G_*}(1+B_0)e^{2A_0}\Lambda^4R_1^4
 M_j^5m(t)^{-4} N_\phi(t)\,d^{-3/2}(1+dM_j^2)^\nu .
 \tag{58.9}
$$
固定 $t$ 和出生档 $j$，在仍活跃的原 $s$ 上积分。以 $d_0=K2^{4g}M_j^{-2}$，有 $1+dM_j^2\le(1+K^{-1})dM_j^2$ 当 $d\ge d_0$。因此
$$
 \int_{d_0}^{\infty}d^{-3/2}(1+dM_j^2)^\nu\,dd
 \le \frac{(1+K)^\nu}{(1/2-\nu)\sqrt K}\,
      M_j\,2^{(-2+4\nu)g}.
 \tag{58.10}
$$
结合 $N_\phi\le 2R_1^2m(t)^{-2}D_c^w$ 和 $M_j^6/m(t)^6\le2^{-6g}$，得到该出生档的相对系数 $2^{-(8-4\nu)g}$。各真实档互不相交，$g\ge J$ 的几何和再积 $t$ 得 (58.3)。这个积分使用每对原滞后，费用中没有 v0.57 (57.4) 的累计出生档源量。

## 5. 对原目标的影响与下一项

已支付的是同阶壳超长滞后中 (58.2) 的实际路径贡献。在 v0.57 已付时段与本步的时间补集中分别使用两个估计。新余项的任一存活路径至少满足 (58.6) 的大加权径向应变或 $|Z_t-z_x|>B_0\sqrt d\,\xi^\beta$ 的大轴向位移。下一项是在原物理预算和原接收权下估计这个补集的总有符号功，或直接得到该总功的抵消。原全空间 $P_c/24+C_J$ 与首次奇异共同载体仍开放。v0.51 (51.6) 一般给出的轴向漂移长度为 $d^{1/4}D(s,t)^{1/2}$，仅凭物理耗散有限，无法把它统一放进 (58.2) 的扩散长度。

[固定早期源支付](weighted-heat-endpoint-and-old-source-payment-20261202.md) 已在原时间门下把固定截点以前出生的工作放入有界误差。本估计可在此截点之后的同阶壳使用，避免再次计入已经扣除的源。

路径分割留在 (51.3) 的伴随表示。若与 [接收终点输运薄层](long-lag-terminal-transport-reduction-20261201.md) 对接，应在各自的原查询上相减已付贡献。将 (58.2) 直接放进终点公式的时间门，需要另外建立恒等式。本步属于内部解析推导，核对了时钟的停止计算、固定终端下的条件期望、截轴极限及源和接收的峰值幂次。独立数学复核待做。在线 BRK 根契约的验收范围仍为规范化周期瞬时场。
