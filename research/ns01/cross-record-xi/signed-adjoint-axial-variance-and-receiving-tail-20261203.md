# 原全空间时间门的轴向方差与物理接收尾量

2026-12-03（Asia/Shanghai），NS-01。解析基准 BRK main 2fe55534303e8e03af890974adc5251f5012df42，整合基准 212c3d01ced45723a2ab8377051ef951594df868。承接[原门长源龄配平方](long-source-age-vector-adjoint-square-20261203.md) §6 的整门 $P_c/192+C$ 选择。

本稿对同一父解、同一时间门的累计伴随证明两项估计。其一，从出生端的原有符号配对中精确去掉逐半径的轴向常量，并用保留近轴衰减的短窗导数界控制剩下的加权方差。其二，从原物理能量推出累计伴随的无对数 $L^{3,2}$ 界，在由实际接收尾量决定的收缩半径之外，给原有符号功统一小份额。整门剩余项被约束在该半径内的实际源轴向方差。

## 1. 原对象与一次预算

沿用原三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解及所有正规前缀 $a\le T<T_*<\infty$。固定原 $a>0$、$J\ge1$、$\ell\ge k>0$、原峰值 $m$、峰值档 $\mathcal I_j$ 与 $M_j=2^jm(a)$、全部原固定参数。写 $F=u^\theta/r$、$Q_s=F(s)^2$、$d\mu=r\,dr\,dz$、$d\xi=dr\,dz$，
$$
D_c(s)=\int (r^2|\nabla F(s)|^2+Q_s/2)\,d\xi,\quad
P_c=P_c(a,T)=\int_a^T D_c(s)\,ds,\quad
P_z(T)=\int_a^T\int r^2|\partial_z F(s)|^2\,d\xi ds.
$$
终端 $\phi_t=w(t)(F(t)^2-k^2)_+$、$0\le w\le1$，包括原全空间 $w=1$。接收质量 $N(t)=\int r\phi_t\,d\mu$。保留[原混合截点](hybrid-cut-reader-and-fullspace-receiver-mass-payment-20261202.md) $\tau(t)$、自由末段、原实际子午漂移 $b$、同一势 $p_t$ 以及接收档支付后的整个门 $\eta_t(s)$。$T_{s,v}=S_b(v,s)^*$ 使用 $d\mu$，其生成元为 $L_{-1}+b\cdot\nabla$，$L_{-1}=\partial_{rr}-r^{-1}\partial_r+\partial_{zz}$。有效 $(s,t)$ 有 $\tau(t)\ge(s+t)/2$ 且 $t-s\ge c_0/m(s)^2$，由原幅值差与真实倍增时间得到。下文在这个原门上对出生位置作精确积分分解。

在固定的**整门**上定义原符号累计与原读数
$$
\Pi_T(s)=\int_s^T\eta_t(s)p_t(s)\,dt,\qquad
\mathcal C_{\rm rem}(a,T)=\int_a^T\langle \partial_zQ_s,\Pi_T(s)\rangle_\mu\,ds .
\tag{1}
$$
(1) 是前稿的 $\Pi_T^0$ 及完整 $\mathcal C_{\rm rem}$。预算目标为 $\mathcal C_{\rm rem}\le P_c/192+C$。它共同承担旧 $P_{\eta,\mathrm{good}}$、短源龄交换项和细分后的长余项，只用这一份预算。上游短出生、终点层及接收档的原已付范围与系数仍适用。

## 2. 精确去掉逐半径的轴向常量

固定正规出生 $s$。几乎处处半径 $r>0$ 上，$F(s,r,\cdot)\in H^1(\mathbb R)$，由 $D_c(s)<\infty$ 得 $Q_s(r,\cdot)\in W^{1,1}(\mathbb R)$，因而 $\int_{\mathbb R}\partial_zQ_s(r,z)dz=0$。定义
$$
m_Q(s,r)=\int Q_s(r,z)\,dz,\qquad
\overline\Pi_T(s,r)=\frac{\int Q_s(r,z)\Pi_T(s,r,z)\,dz}{m_Q(s,r)},\qquad
\Pi_T^\circ(s,r,z)=\Pi_T(s,r,z)-\overline\Pi_T(s,r),
$$
零质量行的均值取零。$\overline\Pi_T$ 是 $Q_s$ 加权平方意义下的最佳轴向常量。它的配对严格为零，故
$$
\mathcal C_{\rm rem}=2\int_a^T\!\int F(s)(r\partial_z F(s))\Pi_T^\circ(s)\,d\xi ds,\qquad
|\mathcal C_{\rm rem}|\le2\sqrt{P_z(T)\mathcal H^\circ(T)},\qquad
\mathcal H^\circ(T)=\int_a^T\!\int Q_s|\Pi_T^\circ|^2\,d\xi ds.
\tag{2}
$$
恒等式也对按 $(s,r)$ 限制的部分读数成立。因为原导数是轴向，径向选择无需分部积分边界修补。方差的逐半径精确形式是
$$
\int Q_s|\Pi_T^\circ|^2\,dz
=\frac1{2m_Q(s,r)}\iint Q_s(r,z)Q_s(r,z')
             |\Pi_T(s,r,z)-\Pi_T(s,r,z')|^2\,dz\,dz'.
\tag{3}
$$
如果把前稿的双分量公式用于细分余项，也可逐半径中心化它的轴向分量。径向分量及 $-\mathcal P_{\eta,\mathrm{good}}$ 仍按原式保留。本稿对整门 (1) 作定量验收。

## 3. 先聚合接收，再在出生短窗控制轴向差

对 $s\in\mathcal I_j$ 固定 $\delta_j=c_b M_j^{-2}$，通用 $c_b>0$ 足够小，令 $v_0=s+\delta_j$。所有原有效 $t$ 都满足 $\delta_j\le(t-s)/4$ 和 $v_0<\tau(t)$。在这一共同窗内的 $b$ 是实际父速度，并有 $\|b(v)\|_\infty\le C M_j$、$\|U(v)\|_\infty\le C M_j^2$，$U=b^r/r$。这里用[实际倍增间隙及出生窗系数](xi-v057-comparable-radial-shell-survival-20261202.md) §2。

把原门冻结在该出生时刻，定义真实有符号和
$$
P_{T,s}^{+}=\int_s^T \eta_t(s)p_t(v_0)\,dt,\qquad
A_T(s)=\min\bigl\{\|P_{T,s}^+\|_\infty,\ M_j\|P_{T,s}^+\|_{L^3(d\mu)}\bigr\}.
\tag{4}
$$
原门为空时取零。对 $v\in[s,v_0]$，实际累计正是 $P(v)=T_{v,v_0}P_{T,s}^{+}$，尤其 $\Pi_T(s)=P(s)$。$P^+$ 的范数在同一真实时间门内**先作带符号相加**之后计算。出生窗对所有原接收者相同，未作接收者挑选。

设 $\chi_j(r)=\min(1,M_j^2r^2)$。对 $v\in[s,s+\delta_j/4]$，在共同中点 $s+\delta_j/2$ 使用 $L^3\to L^\infty$ 的 Nash/插值界或 $L^\infty$ 收缩，得到中点范数 $\le C A_T(s)$。再用长度至少 $\delta_j/4$ 的出生端实际存活界，得
$$
|P(v;r,z)|\le C \chi_j(r) A_T(s),\qquad s\le v\le s+\delta_j/4.
\tag{5}
$$
为了对同一实际 $P$ 取轴向导数，令 $\zeta_j(r)=M_j^2r^2/(1+M_j^2r^2)$，置 $f(v)=P(v)/\zeta_j$。在 $r>0$ 作算子共轭，$f$ 在向左时间上的生成元为
$$
L_5+
\left(b^r-\frac{4M_j^2r}{1+M_j^2r^2}\right)\partial_r+b^z\partial_z+
V_j,\qquad
V_j=-\frac{8M_j^2}{(1+M_j^2r^2)^2}+\frac{2U}{1+M_j^2r^2}.
\tag{6}
$$
这里 $L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}$。直接用 $y=M_j^2r^2$ 时 $L_{-1}f(y)=4M_j^2 y f''(y)$ 复算零阶项。$\chi_j/2\le\zeta_j\le\chi_j$。在五维轴正则提升中，(6) 是普通热方程加有界漂移和有界零阶项，分别由 $C M_j$、$C M_j^2$ 控制。对离轴光滑截断的终端先证明共轭和零轴迹，用 (5) 保持除以 $\zeta_j$ 后的统一有界性，再取截轴极限。实际父场的光滑轴正则保证 $U$ 与提升漂移沿轴延拓。用有界终端近似即包含原硬权。

在从 $s+\delta_j/4$ 反推到 $s$ 的长度 $L=\delta_j/4$ 上，设反向时间参数为 $u\in[0,L]$，令 $Y=\sup_{0<u\le L}\sqrt u\|\nabla_5 f(u)\|_\infty$。用五维热核梯度的 $L^1$ 界作 Duhamel。漂移项对 $Y$ 的系数至多 $C M_j\sqrt L$，因为 $\int_0^u(u-v)^{-1/2}v^{-1/2}\,dv=\pi$。零阶项至多 $C M_j^2 L\sup\|f\|_\infty$，由 (5) 控制。取一次足够小的 $c_b$ 吸收 $Y$ 项，得到 $\|\partial_z f(s)\|_\infty\le C M_j A_T(s)$。这只对同一个短窗使用局部系数。于是
$$
\boxed{\quad
|\Pi_T(s;r,z)-\Pi_T(s;r,z')|
\le C A_T(s)\chi_j(r)\min\{1,M_j|z-z'|\}.
\quad}
\tag{7}
$$
有限正规前缀上的积分合法性也可直接由 (R.10)、倍增间隙与 $\int N$ 有限得到。短窗算子继承实际 $b$ 至 $v_0$，其后长历史完整留在 $P_{T,s}^+$ 内。

定义同一源在每个半径的轴向双点量
$$
\mathcal D_j(s,r)=\frac{1}{2m_Q(s,r)}
\iint Q_s(r,z)Q_s(r,z')\min\{1,M_j^2|z-z'|^2\}\,dz\,dz' .
\tag{8}
$$
零质量时取零。它不要求轴向二阶矩有限，且 $0\le\mathcal D_j\le m_Q/2$。由 (3) 与 (7)，任意可测的径向范围 $E(s)$ 上有
$$
\int_a^T\int_{r\in E(s)}Q_s|\Pi_T^\circ|^2d\xi ds
\le C\int_a^T A_T(s)^2\int_{E(s)}\chi_j(r)^2\mathcal D_j(s,r)\,dr\,ds .
\tag{9}
$$
此界将幅度与真实源的轴向分布一起保留。公共轴向常量不消耗方差，方差中的差值使用相同的出生与接收数据。

## 4. 无对数的全空间 $L^{3,2}$ 物理尾界

对每个 $(s,t)$，混合传播给 $\|p_t(s)\|_\infty\le C N(t)/(t-s)$，终端势的弱 $L^{3/2}(d\mu)$ 界也经过实际传播保留。具体地，对有限测度集 $E$，令 $V=\mu(E)$。由正对偶，
$\int_E|p_t(s)|d\mu\le\int |q[\phi_t]|g\,d\mu$，其中 $g$ 是混合核的对偶对 $\mathbf1_E$ 的传播，$0\le g\le1$ 且 $\int g\,d\mu\le V$。由终端角核 (R.9)、分层与凹性，
$$
\int |q[\phi_t]|g\,d\mu\le C N(t)\int_0^1\mu\{g>y\}^{1/3}dy\le C N(t)V^{1/3}.
$$
此处使用相同的物理测度，不需要五维的 $L^1$ 守恒。

令 $G_{T,s}(d)=\eta_{s+d}(s)N(s+d)\mathbf1_{0<d\le T-s}$、$\nu_T(s)=\|G_{T,s}\|_{L^2(dd)}$。上述两界给原有符号和的平均重排
$$
|\Pi_T(s)|^{**}(V)
\le C\int_0^\infty G_{T,s}(d)\min\{V^{-2/3},d^{-1}\}\,dd .
\tag{10}
$$
这里 $f^{**}(V)=V^{-1}\sup_{\mu(E)=V}\int_E|f|d\mu$。取 $x=V^{2/3}$，乘 $V^{1/3}$，右端是常数乘
$$
\sqrt{x}\left[\frac1x\int_0^xG_{T,s}(d)\,dd+
                \int_x^\infty \frac{G_{T,s}(d)}{d}\,dd\right].
$$
于是对 $dV/V$ 的平方积分正好由两个互为对偶的 $L^2(dx)$ Hardy 算子控制。第一算子 $Hf(x)=x^{-1}\int_0^x f$，先对光滑紧支撑函数由分部积分 $\|Hf\|_2^2=2\langle Hf,f\rangle$ 得范数不超过二，再密度延拓。第二算子是 $H^*$。由 $f^*\le f^{**}$ 得
$$
\boxed{\quad
\|\Pi_T(s)\|_{L^{3,2}(d\mu)}\le C\nu_T(s),\qquad
\|\Pi_T(s)\|_{L^3(d\mu)}\le C\nu_T(s).
\quad}
\tag{11}
$$
后者也可由 $V^{1/3}f^*(V)$ 在 $[V/2,V]$ 的平方积分控制其上确界，继而控制三次积分。对 $P_{T,s}^{+}$ 也有 (11)，因为从 $v_0$ 起的剩余时长 $\ge3(t-s)/4$。(11) 还适用于[前稿双分量伴随](long-source-age-vector-adjoint-square-20261203.md)的模长，按其 (6) 用同一个正核上界后作 (10)。本节使用非负上界以取得外部控制。(2)、(4)、(7) 内的累计仍以实际符号定义。

定义同一父历史至末端的物理尾量
$$
\nu_*(s)=\left(\int_s^{T_*}N(t)^2dt\right)^{1/2}.
\tag{12}
$$
逐时刻 $N(t)\le\|u^\theta(t)\|_{L^2(d\mu)}\|F(t)\|_{L^2(d\mu)}$。第一因子受物理能量控制，第二因子的平方时间积分受真实角向耗散控制。因此 $N\in L^2(a,T_*)$、$\nu_T(s)\le\nu_*(s)$ 且 $\nu_*(s)\to0$。它依赖原接收者和至 $T_*$ 的同一父历史，固定后对所有验收前缀适用。零尾量时原未来读数为零。

## 5. 整门的定量缩减

令 $g_s=\sqrt r F(s)$，有 $\|g_s\|_{L^6(d\mu)}^2\le C D_c(s)$。将 $g_s$ 径向延拓到三维，$\int |\nabla g_s|^2d\mu\le C D_c(s)$ 由积微分直接得出，再用 Sobolev。轴端近似的新增梯度能量由 $\int_{r<2\epsilon}Q_s\,d\xi$ 控制。方差不超过未中心化平方，在 $r\ge R>0$ 上由 Hölder 和 (11) 得
$$
\int_{r\ge R} Q_s|\Pi_T^\circ|^2 d\xi
\le \int_{r\ge R} g_s^2\frac{|\Pi_T|^2}{r^2}\,d\mu
\le C\left(\frac{\nu_T(s)}R\right)^2 D_c(s).
\tag{13}
$$
这同时给同一源位置之外的原符号功界。取一次固定 $K>0$ 与 $R_K(s)=K\nu_*(s)$，则
$$
\mathcal H^\circ_{\{r\ge R_K(s)\}}(T)\le \frac{C}{K^2} P_c,\qquad
|\mathcal C_{\rm rem}^{\{r\ge R_K(s)\}}(a,T)|
\le \frac{C}{K}P_c .
\tag{14}
$$
(14) 在原固定时间门内逐前缀成立。固定 $K$ 大到 $C/K\le1/384$ 时，可在整门 $P_c/192$ 中给外部预留 $P_c/384$，留下内侧的 $P_c/384+C$ 阈值。外部范围由实际物理尾量决定，$R_K(s)\to0$。也可以选固定 $R(s)=\sqrt{\nu_*(s)/m(a)}$，此时 $(\nu_*/R)^2=m(a)\nu_*\to0$，在假设首次奇异因而 $P_c\to\infty$ 时，(13)–(14) 的外部份额为 $o(P_c)$。分割半径只用于原工作估计，对每个 $(s,r)$ 仍读原 $\eta_t(s)$ 的所有终端。

对任意一次选定的 $R(s)>0$，结合 (9) 和 (13) 给**整个** $\mathcal H^\circ$ 的上界
$$
\mathcal H^\circ(T)
\le C\int_a^T\left[
 A_T(s)^2\int_{0<r<R(s)}\chi_j(r)^2\mathcal D_j(s,r)\,dr+
 \frac{\nu_T(s)^2}{R(s)^2}D_c(s)\right]ds .
\tag{15}
$$
零尾量的出生两项按零读数。依原 (1)，若首次奇异候选满足
$$
\limsup_{T\uparrow T_*}\mathcal H^\circ(T)/P_c(a,T)<1/384^2 ,
\tag{16}
$$
则 (2) 与 $P_z\le P_c$ 给原整门的 $P_c/192+C$，早期正规前缀并入 $C$。若不存在对全部正规前缀统一的 $C$，则存在趋近 $T_*$ 的前缀序列，在此序列上有 $\mathcal C_{\rm rem}/P_c\ge 1/192$，从而 $\mathcal H^\circ/P_c\ge1/384^2$。在 (14) 中取 $K$ 大到 $C/K^2<1/(2\cdot384^2)$，得到同一序列上至少 $1/(2\cdot384^2)$ 的归一化方差必须来自 $r<R_K(s)$。由 (9)，这要求该收缩范围内的实际轴向双点量乘有符号累计幅度平方，具有固定正份额。它给下一次同父估计一个可否证的集中条件。

**实质进展。** 原整门已有精确轴向中心化与两个统一伴随估计。原读数在随物理接收尾量收缩的半径之外获得任意小份额，覆盖该区域所有原时间对。固定 $K$ 后，待控制的是同一查询的内侧累计方差。$\nu_*(s)\to0$ 提供收缩半径，尚无原方程给出 (15) 内项的临界小性。下一有限项应直接估计这一轴向双点量及其与同一个有符号接收和的耗散关联，或用真实历史证明这样的集中条件无法发生。原正功与共同载体桥接继续开放。

**证据与记账。** 144 组中心化配对、144 组方差重写、1183 组径向共轭系数和 169 组径向权比较以整数复算。去掉轴向零积分条件的有限负对照在 127 组改变原配对。连续部分是本稿解析推导及所引实际传播结果，待独立复核。无新 NS 数值模拟或 Lean 验收。式 (14) 可用统一小份额支付外部，预留在原 $P_c/192$ 内，整门与细分预算不可合领。BRK 线上冻结的归一化周期瞬时契约和五根义务以当前回执为准。
