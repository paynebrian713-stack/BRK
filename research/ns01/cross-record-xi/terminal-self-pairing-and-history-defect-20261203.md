# 原门终端自配对的耗散符号与实际历史差额

2026-12-03（Asia/Shanghai），NS-01。解析基准 main d581d9d0ad027ec4ae0c406a9b95a168964c7da8。承接[原门轴向方差和物理尾量](signed-adjoint-axial-variance-and-receiving-tail-20261203.md)的内侧余项。本稿保留原全空间接收者 $\phi_t=H_k(t)$，证明同一终端的自配对有确定耗散符号，给出与它比较的实际历史差额，并把上一轮的出生半径估计接到差额较大的接收时刻上。

## 1. 原查询和同一个实际父解

固定原三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解，$0<a\le T<T_*<\infty$。沿用原 $J\ge1$、$\ell\ge k>0$、原峰值及全部已选门参数。写
$$
F=u^\theta/r,\quad Q(v)=F(v)^2,\quad G(v)=\partial_zQ(v),\quad
H_t=(Q(t)-k^2)_+,\quad L_t=Q(t)-H_t,\quad
d\mu=r\,dr\,dz,\quad d\mu_5=r^3\,dr\,dz.
$$
保留原临界预算 $P_c=\int_a^T\int(r^2|\nabla F|^2+Q/2)\,dr\,dz\,ds$。当前用实际无空间截权的 $H_t$。低源修正继续按固定 $\ell$ 的原上游估计支付一次。

沿用原实际截点 $\tau(t)$、接收档支付后的整门 $\eta_t(s)$ 与混合传播 $\widetilde S^t(v,s)$。它在 $v<\tau(t)$ 由实际 $L_5-b(v)\cdot\nabla$ 生成，后段取自由 $L_5$，$L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}$。设
$$
\Lambda_t(v)=\int_a^v\eta_t(s)\,ds,\qquad \lambda(t)=\Lambda_t(t),\qquad
g_\eta(t)=\int_a^t \eta_t(s)\widetilde S^t(t,s)G(s)\,ds .
$$
$\lambda$ 和 $g_\eta$ 都使用同一门。若 $\lambda=0$，读数取零。由[原混合读数 (R.4)–(R.7)](hybrid-cut-reader-and-fullspace-receiver-mass-payment-20261202.md)，固定接收 $t$ 的原功为
$$
c_\eta(t)=\langle g_\eta(t),q[H_t]\rangle_\mu,\quad
q[f]=r[-\partial_z(-\Delta_3)^{-1}(f e_\theta)]^\theta,
\qquad \mathcal C_{\rm rem}(a,T)=\int_a^T c_\eta(t)\,dt .
\tag{1}
$$
本稿用原整门 $P_c/192+C$ 的验收选择。整门承担此前 $\mathcal P_{\eta,\mathrm{good}}$、短源龄应变和细分长余项的合计。所有原 $\eta_t$ 的时间对均保留到 (1)。

## 2. 加权椭圆配对与实耗散

令 $A=-L_5$。由旋向向量 Laplacian 与乘 $r$ 的共轭，旋向 Newton 势满足
$$
[(-\Delta_3)^{-1}(f e_\theta)]^\theta=r A^{-1}(f/r).
$$
轴正则和有限势选取同一个衰减 Newton 解。因为 $A$ 与 $\partial_z$ 交换，
$$
q[H_t]=-r^2 A^{-1}(r^{-1}\partial_zH_t).
\tag{2}
$$
对标量势引入加权实二次型
$$
\mathcal E(f)=\int (r^2|\nabla f|^2+\tfrac12 f^2)\,dr\,dz,
\qquad
\mathfrak a(f,h)=\int \bigl(r^2\nabla f\cdot\nabla h-r f\,\partial_rh\bigr)\,dr\,dz .
\tag{3}
$$
若 $Ah$ 是给定源，则 $\mathfrak a(f,h)=\langle f,r^{-1}Ah\rangle_{\mu_5}$。这是对 $L_5$ 保留测度乘子 $r^{-1}$ 的空间分部积分。对角项精确为 $\mathfrak a(f,f)=\mathcal E(f)$，也与四维径向算子 $-L_5(r^{-1})=r^{-3}$ 的有利号一致。

还可对非对角项保留较紧的常数。取 $x=\log r$、$\widetilde f(x,z)=e^{x/2} f(e^x,z)$，则
$$
\mathcal E(f)=\int\left(|\partial_x\widetilde f|^2+e^{2x}|\partial_z\widetilde f|^2
                         +\tfrac34|\widetilde f|^2\right)\,dx\,dz .
$$
$\mathfrak a$ 的对称部是此能量的内积，反对称部为 $-\int\widetilde f\,\partial_x\widetilde h\,dx\,dz$。它同时有 $\|\widetilde f\|_2\|\partial_x\widetilde h\|_2$ 及 $\|\partial_x\widetilde f\|_2\|\widetilde h\|_2$ 两个界。取较小者，用两者平均及 Cauchy–Schwarz，可得反对称算子在能量空间中的范数 $\le 1/\sqrt3$。该算子与恒等分量的交叉项由实 Hilbert 空间中的反对称性消失。因此
$$
\boxed{\quad
|\mathfrak a(f,h)|\le \frac2{\sqrt3}\sqrt{\mathcal E(f)\mathcal E(h)} .
\quad}
\tag{4}
$$

**正规前缀上的合法性。** 对任意固定正规前缀，实际 $G(v)\in L^1\cap L^2(d\mu_5)$。例如 $2F\partial_z F$ 的加权 $L^1$ 用 $u^\theta$ 和 $\partial_z u^\theta$ 的物理 $L^2$，加权 $L^2$ 再用正规 $F$ 的有界性。$G_{H,t}=\partial_z H_t$ 和 $\partial_z L_t$ 同样成立。$r^{-1}\partial_z H_t\in L^1\cap L^2(d\mu_5)$ 也在该前缀成立。$L^1$ 由 $\int r^2|F\partial_z F|$ 的 Cauchy–Schwarz 界得到，$L^2$ 用 $F$ 的有界性以及 $\|\partial_z F\|_{L^2(d\mu)}$，后者由 $\partial_z(u^\theta e_\theta)$ 的物理角向导数控制。混合传播在这个前缀上的五维 $L^1,L^2$ 有限性由有界漂移散度保证，故 $g_\eta(t)$ 具有同样归属。五维 Newton 逆 $A^{-1}$ 把 $L^1\cap L^2$ 数据送入 $H^2$，低频用有界 Fourier 变换与五维中 $|\xi|^{-4}$ 的可积性，高频用 $L^2$。对轴对称 $H^2$ 势，其 $\int r^2|\nabla f|^2$ 可用四维径向 Hardy 控制在普通 $H^2$ 内。$\int f^2\,dr\,dz$ 的轴端也有限。对 $0<r<1$，由在 $1<\rho<2$ 的迹和 $\int_r^\rho \sigma|f_\sigma|^2\,d\sigma$ 控制 $|f(r,z)|^2$，Cauchy–Schwarz 的 $\log(2/r)$ 在 $dr$ 可积，$\int \sigma|f_\sigma|^2\,d\sigma dz$ 由四维径向 Hessian 的切向项控制。故 (3) 允许先在离轴有界域证明，再以轴端和远端截断取极限。零阶测度差额和反对称项都在这些范数内。正规前缀上的合法性估计不参与下文的统一预算。

## 3. 原工作精确等于自配对和历史差额

定义实际终端势和实际历史偏差势
$$
u_{H,t}=A^{-1}\partial_z H_t,\qquad
u_{L,t}=A^{-1}\partial_z L_t,\qquad
e_t=A^{-1}\left(\frac{g_\eta(t)}{\lambda(t)}-G(t)\right)\quad(\lambda(t)>0).
$$
零门取 $e_t=0$。$e_t$ 的基准是同一个父解的**当前实际** $G(t)$。真实累加回来的势是 $A^{-1}g_\eta(t)=\lambda(t)(u_{H,t}+u_{L,t}+e_t)$。由 (1)–(3) 的同一对偶，
$$
\boxed{\quad
c_\eta(t)=-\lambda(t)\Big[\mathcal E(u_{H,t})+
                   \mathfrak a(e_t,u_{H,t})+\mathfrak a(u_{L,t},u_{H,t})\Big].
\quad}
\tag{5}
$$
式 (5) 的首项就是当前高阈值平方场的自配对，符号确定。它已经在原功里出现一次。实际正功要求后两项的带符号合计反转该项。

终端低阈值损失只产生有限费用。由于 $0\le L_t\le k^2$、$L_t\le Q(t)$，从 (3) 的对角式和轴向分部积分得到
$$
\mathcal E(u_{L,t})
=-\int r^2 L_t\,\partial_z u_{L,t}\,dr\,dz
\le\sqrt{\mathcal E(u_{L,t})}\,\|L_t\|_{L^2(r^2drdz)} .
$$
所以 $\mathcal E(u_{L,t})\le k^2N_Q(t)$，$N_Q(t)=\int r^2Q(t)\,dr\,dz$。由
$$
N_Q(t)\le\|u^\theta(t)\|_{L^2(d\mu)}\|F(t)\|_{L^2(d\mu)},\qquad
\int_a^{T_*}\|F(t)\|_{L^2(d\mu)}^2dt<\infty
$$
和真实物理能量，$\int_a^{T_*}\lambda(t)N_Q(t)\,dt<\infty$。这份损失是当前终端的阈值差，在 (5) 的读数中只计一次。若取一般接收权 $0\le w\le1$，(5) 仍能用 $\phi_t=wH_t$ 和 $L_t=Q(t)-\phi_t$ 成立。此时低项的一般界为 $\int r^2|L_t|^2$，本稿的有限费用使用原 $w=1$。

合并 (4)–(5) 并用 $b\sqrt{\mathcal E(u_H)}\le\mathcal E(u_H)/4+b^2$，得整门统一上界
$$
\boxed{\quad
\mathcal C_{\rm rem}(a,T)
+\frac12\int_a^T\lambda(t)\mathcal E(u_{H,t})\,dt
\le\frac43\int_a^T\lambda(t)\mathcal E(e_t)\,dt+C_k.
\quad}
\tag{6}
$$
$C_k$ 来自 $\frac43 k^2\int_a^{T_*}\lambda N_Q$。它可以依赖原解及固定参数，对 $T<T_*$ 统一。这里对历史源先聚合再取范数，允许不同真实出生间发生抵消。

## 4. 实际历史差额的方程

完整同父方程给 $(\partial_v+b\cdot\nabla-L_5)Q=-4UQ-2|\nabla F|^2$，$U=b^r/r$。令 $\widetilde b_t(v)=\mathbf1_{v<\tau(t)} b(v)$，定义
$$
\mathcal B_t(v)=
\partial_z\!\left(4U(v)Q(v)+2|\nabla F(v)|^2
 +\mathbf1_{v\ge\tau(t)} b(v)\cdot\nabla Q(v)\right)
     +(\partial_z\widetilde b_t(v))\cdot\nabla Q(v).
$$
则 $G$ 在同一个混合读取上的精确历史式为
$$
(\partial_v+\widetilde b_t\cdot\nabla-L_5)G=-\mathcal B_t(v),\qquad
\boxed{\quad
\lambda(t)A e_t=\int_a^t\Lambda_t(v)\widetilde S^t(t,v)\mathcal B_t(v)\,dv .
\quad}
\tag{7}
$$
先在固定出生 $s$ 用 Duhamel 写出 $\widetilde S^t(t,s)G(s)-G(t)$，再按原 $\eta_t(s)$ 聚合，得到 $\Lambda_t(v)$。自由末段保留实际方程漂移的修正，并按同一真实场积到 $t$。时间跳只在读取系数，$\partial_z$ 对它无导数。式 (7) 保留齐次来源相对实际当前场的差额，始终使用同一个父历史。

式 (7) 列出下一次应估计的真实量。$\partial_z(4UQ+2|\nabla F|^2)$ 与真实应变经同一个传播后相加，最后才在 $A^{-1}$ 产生的势上读 $\mathcal E$。原分支已有[短源龄的历史修补](source-adjoint-duality-and-short-source-clock-payment-20261202.md)；这里新用的是对当前高终端的精确负自配对，以及在该配对下的有符号差额。

## 5. 正功的接收条件与之前的内侧方差

令接收时刻集合
$$
B=\{t\in(a,T_*):\,\lambda(t)>0,\ \mathcal E(u_{H,t})>0,\
                      -\mathfrak a(e_t,u_{H,t})>\tfrac12\mathcal E(u_{H,t})\}.
\tag{8}
$$
该集合由 (7) 的同父实际历史差额在当前终端方向上的读数确定。同父数据固定后它对所有验收前缀适用。由 (4)，$t\in B$ 同时要求 $\mathcal E(e_t)>(3/16)\mathcal E(u_{H,t})$。若 $\mathcal E(u_{H,t})=0$，由 (5) 原读数为零。在 $B$ 之外，历史配对的正向费用至多 $\mathcal E(u_{H,t})/2$。低项再付到 $\mathcal E(u_{H,t})/4+(4/3)k^2N_Q(t)$，故
$$
c_\eta(t)
\le-\frac14\lambda(t)\mathcal E(u_{H,t})+\frac43 k^2\lambda(t)N_Q(t),
\qquad t\notin B .
\tag{9}
$$
原门中这一接收范围的正功总量至多 $C_k$。在 $B$ 内，式 (5) 给实际正功的精确单侧条件
$-\mathfrak a(e_t+u_{L,t},u_{H,t})>\mathcal E(u_{H,t})$。因此正功同时需要大差额和该终端方向上的负配对。将 (6) 的逐时刻界用于 $B$，将 (9) 用于其余接收时刻，得
$
\mathcal C_{\rm rem}(a,T)+\tfrac12\int_a^T\mathbf1_B\lambda\mathcal E(u_{H,t})\,dt
\le\tfrac43\int_a^T\mathbf1_B\lambda\mathcal E(e_t)\,dt+C_k .
\tag{9a}
$
在这里可保留 $B$ 之外的额外负项 $-\tfrac14\lambda\mathcal E(u_H)$。若选固定 $0<\theta<1$，也可用阈值 $(1-\theta)\mathcal E(u_H)$ 定义接收集合。对应补集的上界为 $-\tfrac\theta2\lambda\mathcal E(u_H)+\tfrac2{3\theta} k^2\lambda N_Q$。

用上一轮的同父物理接收尾量 $\nu_*(s)=\big(\int_s^{T_*}N(t)^2\,dt\big)^{1/2}$、$N(t)=\int rH_t d\mu$。将上一轮 #198 的整个证明中 $\eta_t(s)$ 换为 $\mathbf1_B(t)\eta_t(s)$ 时，读取仍在同一个真实传播，所有绝对核界、原幅值差及 $\nu_*$ 上界保留。取同一个固定大 $K$，令 $R_K(s)=K\nu_*(s)$，则
$$
|\mathcal C_{\rm rem}^{B,\,r\ge R_K}(a,T)|\le P_c/384 .
$$
($B,r\ge R_K$ 分别限定接收时刻 $t$ 和出生半径。) 将该界与 (9) 相加，得到
$$
\boxed{\quad
\mathcal C_{\rm rem}(a,T)
\le C_k+P_c(a,T)/384+\mathcal C_{\rm rem}^{B,\,r<R_K}(a,T) .
\quad}
\tag{10}
$$
$P_c/384$ 是上一轮外部份额在这个接收子集上的同一次使用。式 (9) 使其余接收者的上界只付常数，因而原内侧目标现在集中到**这一个实际历史差额集合**。

如果原整门 $P_c/192+C$ 对所有前缀的估计失败，则在首次奇异假设下可取正规前缀 $T_i\uparrow T_*$ 使 $\mathcal C_{\rm rem}(a,T_i)-P_c(a,T_i)/192\to+\infty$。令 $\Pi^B_{T_i}(s)=\int_s^{T_i}\mathbf1_B(t)\eta_t(s)p_t(s)dt$，仍用 $Q_s$ 逐半径减去轴向均值。记实际内侧方差
$$
\mathcal H_{B,\mathrm{in}}^\circ(T)=\int_a^T\int_{r<R_K(s)}
            Q_s\left|\Pi_T^B(s)-\overline{\Pi_T^B}(s,r)\right|^2\,dr\,dz\,ds .
$$
由 (10) 和原轴向配对的 Cauchy–Schwarz，在**同一个序列**上得到
$$
\liminf_{i\to\infty}\frac{\mathcal H_{B,\mathrm{in}}^\circ(T_i)}{P_c(a,T_i)}
\ge \frac{1}{768^2}.
\tag{11}
$$
此外 (9a) 给同序列、同接收集合上的另一条量化必要条件
$$
\int_a^{T_i}\mathbf1_B(t)\lambda(t)\mathcal E(e_t)\,dt
\ge\frac38\int_a^{T_i}\mathbf1_B(t)\lambda(t)\mathcal E(u_{H,t})\,dt+
          \frac{P_c(a,T_i)}{256}-C_k' .
\tag{12}
$$
(11) 同时限制原出生位置、同一接收集合和实际带符号累计。(12) 在这些相同接收时刻读取整个原门的历史差额。首次奇异共同事件族及其 Hall 预算仍待建立。

## 6. 实质进展与下一验收

- **实际已付范围。** (5) 给非任意接收场的负自配对和精确历史误差；(9) 在真实差额的终端有符号投影不足以抵消半份自配对的接收时刻，统一支付至有限常数。无需在这些时刻另占 $P_c$ 系数。尚无证明该接收范围在首次奇异历史中覆盖确定比例。
- **原预算的变化。** 旧外部份额只在 $B$ 上使用一次。下一项的整门充分交付是 (10) 中的 $\mathcal C_{\rm rem}^{B,\,r<R_K}\le P_c/384+C$，或用 (7) 证明 (9a) 中的历史能量差不超整门预算。当前连续推导给出了 (11)、(12) 的同序列必要条件，尚未证明原内侧上界。
- **文献接口。** [Shahmurov Propositions 6.5–6.7](https://arxiv.org/html/2610.24142v1)使用真实伴随源配对和固定截点四次归一化，已有扣一次耗散的配平方。本稿将原 $H_k$ 全空间接收和原混合门固定在 (1)，使用当前终端势的 $r^{-1}$ 加权椭圆自配对并显出 (7) 的同父历史差额。文献对照限于这些具体公式。
- **复核范围。** 14,641 组加权斜对称配对及整项上界、121 个自配对、1,645 个小范数条件、10,077 个有符号补集上界、209,481 个有限余量检验和 3,072 组线性历史前缀用整数复算。翻转历史差额符号有 2,976 个失败，漏计最后一个出生时段的前缀权有 2,974 个失败。连续部分是本稿解析推导及所引原实际方程，待独立数学复核。现行 BRK 形式契约范围为归一化周期瞬时场，五项根义务的状态以实际回执为准。
