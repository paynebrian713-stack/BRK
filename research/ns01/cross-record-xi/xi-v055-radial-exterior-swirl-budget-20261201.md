# Ξ v0.55 径向外区的旋流预算与峰值尺度检验

2026-12-01，NS-01。推导基准 BRK main 7d0171438ced0d250098f2e9bd95d68e210ea005，整合 c85fd965a9f24e62756dcb969a62d6f4dafb6454。直接依赖 [v0.47 的旋流向量能量](xi-v047-axial-exterior-physical-budget-and-separated-records-20261130.md)、[v0.49 的原 Hardy 读数](xi-v049-adjoint-velocity-and-physical-time-budget-20261130.md)、[v0.50 的真实峰值档](xi-v050-age-cut-removal-and-peak-band-budget-20261130.md)、[v0.51 的真实分离核](xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md)。并发 [接收余额审查](receiver-balance-threshold-flux-audit-20261201.md) 保留阈值扩散及界面项，本步直接估计原源—接收配对的径向外区。

## 1. 原查询与单时刻外区量

沿用黏性一、三维全空间、无外力、严格轴对称有限能量强解。所有前缀 $a\le T<T_*$ 正规，$a>0$ 固定。保持真实 $b$、$f=u^\theta$、$F=f/r$、$G_\ell=\partial_z H_\ell$、$H_q=(F^2-q^2)_+$、阈值 $\ell\ge k>0$、原临界耗散 $P_c$ 及 $P_{k/2}\le P_c$。物理测度 $d\bar x=dx/(2\pi)=r\,dr\,dz$。令
$$
A_\theta(t)=\int|\nabla(f e_\theta)(t)|^2\,d\bar x,\qquad
D_\theta(t,T_*)=\int_t^{T_*} A_\theta(v)\,dv .
$$
物理角向梯度给 $A_\theta\le\|\nabla u\|_2^2$。对任意可测正半径 $h(t)$，定义实际外壳量
$$
B_h(t)=\int_{r\ge h(t)/2}\frac{|\nabla(f e_\theta)(t)|^2}{r}\,d\bar x .
\tag{55.1}
$$
源和接收两端的半径都取各自物理时刻的 $h$。

因为 $G_\ell$ 是真实阈值密度的弱导数，
$$
 |G_\ell|\le 2|F|\,|\partial_z f|/r
     \le |\nabla(f e_\theta)|^2/r .
$$
所以出生点 $r_x\ge h(s)$ 的源变差至多为 $B_h(s)$。依据 [NS-154 §6](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)，无空间裁剪时仍用原 $\|G_\ell(s)\|_{L^1(d\bar x)}\le 2\sqrt 2 D_{k/2}(s)$。

对固定接收时刻 $t$，取原任意非负终端 $\psi\le H_k(t)$，支撑在 $r_y\ge h(t)$。选光滑径向 $\chi$，在 $r\le h(t)/2$ 为零，在 $r\ge h(t)$ 为一，$|r\partial_r\chi|\le C$。则 $r\psi\le(\chi\sqrt r F(t))^2$。v0.49 (49.7) 和 v0.51 (51.7) 的物理角核，接三维平移 Hardy 估计，给
$$
\|q[\psi]\|_\infty
 \le C\|\nabla(\chi\sqrt r F(t))\|_2^2
 \le C\int_{r\ge h(t)/2}\!\!(r^2|\nabla F|^2+F^2/2)\,dr\,dz
 \le C B_h(t).
\tag{55.2}
$$
第二步用径向乘积法则，$\partial_r\chi$ 的费用在过渡环内由原 $F^2$ 支付。最后一步用
$|\nabla(f e_\theta)|^2=f_r^2+f_z^2+F^2$ 和 $rF_r=f_r-F$。原实际伴随的标量最大值原理把 (55.2) 传到 $p_{t,\psi}(s)$。这里只在固定时刻估计终端势，未对实际配对掩码微分。

## 2. 原有符号功的径向裁剪

沿用 v0.51 和 [规则换代审查](rule-replacement-and-singularity-audit-20261201.md) 的实际配对。原时间对集任意沿用，可包含幅值、耗散龄和滞后限制。允许原 $0\le c(s,t,x,y)\le1$ 分别轴对称的可测配对权。对每一 $s,t,x$ 先按它确定终端。令 $W_{\mathrm{in}(h)}$ 为在同一查询内保留 $r_x<h(s)$ 且 $r_y<h(t)$ 的原有符号功。被裁剪的部分可分解成接收外区与接收在内的出生外区两个不交部分。

接收外区用 (55.2) 和原全源变差，出生外区用 $B_h(s)$ 和原全终端界 $\|p\|_\infty\le C D_c(t)$。保留同一个归一化得到
$$
|W(a,T)-W_{\mathrm{in}(h)}(a,T)|
 \le C\!\int_{a\le s<t\le T}
 \bigl[D_{k/2}(s)B_h(t)+B_h(s)D_c(t)\bigr]\,ds\,dt
 \le C P_c(a,T)\int_a^T B_h(v)\,dv .
\tag{55.3}
$$
不交划分使实际功按原线性配对精确拆分。只裁接收时可保留第一项，只裁出生时可保留第二项。因受限终端只是 $(s,t,x)$ 固定时的非负子终端，原可测掩码与同一 $P_c$ 直接适用。

若 $D_\theta(a,T_*)>0$，取
$$
h_\epsilon(t)=L_\epsilon\sqrt{D_\theta(a,T_*)D_\theta(t,T_*)}.
$$
在正尾段，$B_{h_\epsilon}\le 2A_\theta/h_\epsilon$。以绝对连续尾量换元，
$$
\int_a^{T_*}\!B_{h_\epsilon}(t)\,dt\le \frac{4}{L_\epsilon}.
$$
若尾量为零，旋流梯度几乎处处为零，相应的原源及终端皆为零。$D_\theta(a,T_*)=0$ 时全查询为零。零尾处的外壳贡献直接取零。固定 $L_\epsilon$ 足够大，(55.3) 就给每个原前缀上不超过 $\epsilon P_c$ 的径向误差，而 $h_\epsilon(t)\to0$。这个半径来自同一父历史的分析尾量。

可与 v0.51 的轴向尾估计用互补配对一次支付。假设首次不可续并采用 v0.45 的参数时，筛去两部分后，原 $\mathcal E_*$ 的净功下极限仍至少为 $1/3$ 减去两项预留份额。利用 [此前的内部时间窗抽取](../../stability-capacity-construction-20261201.md)，这也可放进同一父史不交的实际窗内。源、接收同时在收缩径向区，且彼此轴向接近。轴向中心可以随事件变化，该收缩发生在物理单位内，换成峰值单位后见下节。

## 3. 峰值单位与全截面估计的边界

取原 $m(t)$ 和真实二倍档 $M_j=2^j m(a)$、$\mathcal I_j(T)$。在档首前留长 $\gamma/(4M_j^2)$ 的原速度缓冲，记起点 $\alpha_j$、前缀内档终点 $b_j(T)$，固定 $0<\gamma\le1$。档和缓冲的速度不超过 $2M_j$。v0.47 全空间估计可以只用旋流物理梯度，
$$
P_c(\mathcal I_j(T))
 \le C_\gamma M_j\int_{\alpha_j}^{b_j(T)} A_\theta(v)\,dv .
\tag{55.4}
$$
核对如下。以 $W=\chi_r(2M_j r) f e_\theta$ 使用原旋流向量方程
$(\partial_t+b\cdot\nabla-\Delta_3)(f e_\theta)=-U_b f e_\theta$。
截断项及压缩满足平方范数 $\|G\|_2^2\le C M_j^2 A_\theta$，理由是截断支撑上 $M_j|f|\le C|F|$，且 $|U_b f|\le 2M_j|F|$。$\|\nabla W\|_2^2\le C A_\theta$。在缓冲中选取平均起点，测试 $-\Delta_3 W$ 得
$\int_{\mathcal I_j}\|\nabla^2W\|_2^2\le C_\gamma M_j^2\int_{\alpha_j}^{b_j}A_\theta$。
近轴用 v0.47 (2.5) 和时间 Cauchy–Schwarz 得 (55.4) 的右侧量级，远轴直接用 $e_c\le C|\nabla(f e_\theta)|^2$ 和 $r^{-1}\le 2M_j$。这一链条不需要子午梯度参与右侧的 $A_\theta$。

按 v0.50 (50.1)，档首缓冲上的 $m(v)\ge c_\gamma M_j$。若 $m(v)\le M_j/2$，用 $t_j-v\ge c_0/m(v)^2$ 和缓冲长度即得；其余时刻直接使用一半的下界。每个时刻因而只在有固定次数的这些真实缓冲档中计入。$a$ 前的正规物理段单独吸收，得到
$$
P_c(a,T)\le C_{a,u}+C_\gamma\int_a^T m(v) A_\theta(v)\,dv .
\tag{55.5}
$$
假设首次不可续时，$P_c$ 发散，故全截面加权量 $\int_a^{T_*}m A_\theta$ 必然发散。把 $h(t)=R/m(t)$ 后的真正外壳量 $B_h$ 放大为 $2m(t)A_\theta(t)/R$，不能用有限物理耗散证明累计小性。

甚至在同一假设下，$\limsup_{t\uparrow T_*}m(t)D_\theta(t,T_*)>0$。否则，由 (55.4) 以及 $m(\alpha_j)\ge c_\gamma M_j$，每个充分晚的实际峰值档只有 $o(1)$ 的 $P_c$。前 $n$ 档之和便为 $o(n)$，与 (50.3) 在 $t_n$ 给出的 $P_c(a,t_n)\ge c n-C$ 矛盾。因此上述 $h_\epsilon(t)$ 的峰值单位宽度沿某子列无界。这个边界针对已构造半径以及全截面的上界，实际移动外壳量的行为仍需证明。

## 4. 下一次原查询验收

明确的充分测试是在某个固定 $R$ 上证明
$$
\int_a^{T_*}\int_{r\ge R/(2m(t))}
 \frac{|\nabla(f e_\theta)(t)|^2}{r}\,d\bar x\,dt<\infty .
\tag{55.6}
$$
若成立，晚段按 (55.3) 支付即可。所有固定早段出生的绝对功由 v0.51 的 Hardy 与固定时间差核一致有界，故峰值单位外区的净功误差达到 $\epsilon P_c+C_\epsilon$。也可直接对原长滞后查询的外侧接收功证明这一误差界，以使用符号抵消并少用一个充分前件。

该检验首先用于接收权 $w_R=\mathbf1_{\{r_y<R/m(t)\}}$。v0.54 的同一终端端点差和 $Y_t$ 仍在这个权下成立。出生位置也被裁剪时，按 (55.3) 单独比较原配对；v0.54 的时间端点公式须在其原空间权前件内使用。后续保留 (54.4) 的扣除来估计原真实输运，外壳小性与输运小性均待证明。验收仍是原全空间幅值查询的 $P_c/24+C_J$ 及其同父物理范围。

本步为手工解析，核对旋流分量、物理测度、阈值导数、Hardy 截断、实际倍增缓冲和预算使用。独立数学复核及形式验收待做。在线 BRK 契约仍为归一化周期瞬时场，原同父 NS 历史以仓库工件为依据。
