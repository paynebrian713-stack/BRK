# Ξ v0.62 实际到达两侧配对与反号正功

2026-12-02（Asia/Shanghai），NS-01。推导基准 BRK main a045098843ddf4d0faf22b6c45a1f694cd46db68。承接 [v0.61 的实际到达和轴向带](xi-v061-ultralong-actual-arrival-and-axial-slabs-20261202.md) 及 [v0.60 的双端预算](xi-v060-ultralong-two-endpoint-shell-dissipation-20261202.md)。核沿用 [v0.49 的角积分](xi-v049-adjoint-velocity-and-physical-time-budget-20261130.md) 和 [v0.51 的物理 Nash 界](xi-v051-aggregate-adjoint-and-physical-axial-localization-20261130.md)。

在实际伴随终点两侧配对接收者，得到原近场功的符号恒等式。匹配部分用正核耦合真实出生导数和接收导数，同号项非正。原权在两侧不一致时有一个显式项。在每个实际到达带上，按反号导数的两端物理量和到达概率支付一部分正功。

## 1. 原查询及切分次序

沿用黏性一、三维全空间、无外力、有限能量、严格轴对称强父解，原 $\ell\ge k>0$，$F=u^\theta/r$、$H_q=(F^2-q^2)_+$、$G_q=\partial_z H_q$，$d\bar x=r\,dr\,dz$，以及全部正规前缀。保留原出生和接收峰值档 $(j,n)$、$g=n-j\ge J$、$d=t-s$、$\zeta=M_j^2d>\zeta_0=K2^{4g}$、$\xi=1+\zeta$。仍读原接收壳 $R_0/m(t)\le r_y\le R_1/m(t)$ 和同阶径向配对，两端均在 v0.60 的 $\mathcal S_n$。用 $A(s,t,x;r_y,z_y)=c(s,t,x,y)w(t,y)$ 表示原可测轴对称权，取值在 $[0,1]$。接收壳和同阶径向门可并入 $A$。原时序条件全部保留。

这里 $\mathcal E$ 是 v0.61 的两种实际路径事件之一，已经限制到 v0.60 的未付时间对。低时钟取 $p=1$，充足时钟的大轴向漂移取 $p=2-\alpha$。用 v0.61 已定的 $a_{jn},h_{jn},\ell_{jn}=a_{jn}+h_{jn}$。令 $W_0$ 为该文扣除远端势读取与过长轴向位移后、使用 (61.11) 前的原近场功。原事件保留 $|\Delta Z|\le h_{jn}$，并仅在 $a(X_t,y)<a_{jn}$ 读环核。v0.61 最后按 $z_y$ 标带所留的余项满足
$$
 W_{\mathrm{old}}=W_0-W_{\mathrm{paid},61},\qquad
 |W_{\mathrm{paid},61}|\le C\lambda^{-1}2^{-3J}P_c .
 \tag{62.1}
$$
因此可在 $W_0$ 上重作保符号的切分，然后按 (62.1) 移回原余项。

本步用实际伴随终点 $X_t=(R,Z)$ 的 $Z$ 而非 $z_y$ 标记轴向带。固定每档对的网格 $I_i=[i\ell_{jn},(i+1)\ell_{jn})$，以 $Z\in I_i$ 标记一条实际路径。记 $I_i^\#=[(i-1)\ell_{jn},(i+2)\ell_{jn})$。源 $z_x$、两侧被配对的接收坐标和二者之间的线段都在 $I_i^\#$。每个轴向位置至多计入三个扩大带。这一切分随路径标记，两侧接收权可一起保留，且一条路径只归一个 $I_i$。

## 2. 两侧配对的精确恒等式

固定 $s,t,x,X_t=(R,Z)$ 及接收半径 $\rho=r_y$。令
$$
 a_*=a_{jn},\qquad H_R=\sqrt{(a_*^2-(R-\rho)^2)_+}.
$$
当 $H_R=0$ 时该半径的近场读数为零。在 $h>0$ 上记 $K_+(R,\rho,h)=\mathcal K(X_t;(\rho,Z-h))$。v0.49 的角积分给
$$
 K_+(R,\rho,h)=c_0 R h\left\langle
 \frac{\cos\theta}{[R^2+\rho^2-2R\rho\cos\theta+h^2]^{3/2}}\right\rangle_\theta\ge0 ,
 \tag{62.2}
$$
$c_0>0$ 为原归一化常数。相反角成对时，正余弦一侧的分母较小，故角积分非负。另一侧 $z_y=Z+h$ 的核值为 $-K_+$。配对区间 $0<h<H_R$ 来自原子午近场门，两侧的径向和时间条件一致。

缩写 $A_\mp(h)=A(s,t,x;\rho,Z\mp h)$、$H_\mp(h)=H_k(t,\rho,Z\mp h)$，设 $A_\wedge=\min(A_-,A_+)$。精确等式为
$$
 \begin{aligned}
 A_-H_- - A_+H_+
 &= A_\wedge(H_- - H_+)+ D_A(h),\\
 D_A(h)&=(A_--A_+)_+H_--(A_+-A_-)_+H_+ .
 \end{aligned}
 \tag{62.3}
$$
实际阈值函数沿轴向局部绝对连续。核在重合子午点处可取任意零测集代表。其差 $H_--H_+=-\int_{-h}^h G_k(t,\rho,Z+v)\,dv$。定义非负偶核
$$
 P_A^a(R,\rho,Z;v)
 =\mathbf1_{\{|v|<H_R\}}\int_{|v|}^{H_R} K_+(R,\rho,h) A_\wedge(h)\,dh .
 \tag{62.4}
$$
故原近场终端读数等于
$$
 -\int P_A^a(R,\rho,Z;z_y-Z)\,G_k(t,y)\,d\bar y
 +\int \rho\,d\rho\int_0^{H_R}K_+(R,\rho,h)D_A(h)\,dh .
 \tag{62.5}
$$
两项都在同一个实际 $X_t$ 读取。这里没有对权 $A$ 求导。到达标记 $Z\in I_i$、原路径事件及 $|\Delta Z|\le h_{jn}$ 都在 (62.5) 之外，故保留整对。符号交换发生在取路径期望前。

记 $G_q^+=(G_q)_+$、$G_q^-=(-G_q)_+$。在 (62.5) 中乘原 $G_\ell(s,x)$ 并取真实路径期望和原时空积分。令 $L_{\sigma\tau}$ 为把匹配项改用非负 $G_\ell^\sigma,G_k^\tau$ 与正核 $P_A^a$ 读出的非负量，$\sigma,\tau\in\{+,-\}$。令 $\mathscr D_A$ 为 (62.5) 第二项与原源的有符号功。于是
$$
 \boxed{W_0=L_{+-}+L_{-+}-L_{++}-L_{--}+\mathscr D_A .}
 \tag{62.6}
$$
因此对原单侧上界，两个同号量可以直接舍去。若原权在接收轴向上恒定，例如原壳和时间门内的 $w=1$、$c$ 的接收限制纯径向，则 $\mathscr D_A=0$。一般权仍按 (62.3) 保留其实际不对称项。举例，固定一读点 $Z=0$，令 $H_k$ 在两侧局部恒正、取 $A=\mathbf1_{\{z_y<0\}}$，匹配项为零而实际正读数来自 $D_A$。这是核上的点态说明，未涉及某个 NS 历史或原时间门的实现。

## 3. 正偶核的实际矩

令 $P^a$ 为 (62.4) 在 $A_\wedge=1$ 的核。去掉截断上限后，$\int_{|v|}^{\infty}K_+(R,\rho,h)\,dh$ 正是原角向 Newton 势 $c_0 R\langle\cos\theta/|X-y_\theta|\rangle_\theta$。当 $R\le2\rho$ 直接取绝对值；当 $R>2\rho$，先按相反角抵消，用平方距离 $Q=R^2+\rho^2+v^2$ 得 $C R^2\rho/Q^{3/2}\le C\rho/Q^{1/2}$。因此
$$
 0\le P_A^a\le P^a\le C\rho\,\langle|X-y_\theta|^{-1}\rangle_\theta .
 \tag{62.7}
$$
另有对固定接收点的物理 $L^1$ 界
$$
 \int P^a(R,\rho,Z;z_y-Z)\,d\bar X\le C\rho\,a_*^2.
 \tag{62.8}
$$
确切地，固定 $R$ 先积 $Z$，由偶性得到 $2\int_0^{H_R}h K_+(R,\rho,h)\,dh$。用 (61.2) 的角平均形式和 $h\le a_*$，只需证子午距离小于 $a_*$ 的区域上，$\langle |X-y_\theta|^{-2}\rangle_\theta$ 的物理积分至多 $Ca_*$。当 $a_*\ge\rho/2$，该区域任意角度均落在以 $y_\theta$ 为中心的 $Ca_*$ 三维球内。当 $a_*<\rho/2$，角平均至多 $C/(\rho\,a(X,y))$，因为平方距离下界为 $a(X,y)^2+c\rho^2\theta^2$。在子午圆盘上乘 $R\,dR\,dZ$ 积分仍得 $Ca_*$。这也核对了靠近同一圆环时的可积性。

对固定非负接收密度 $\psi$，置 $N_\psi=\int \rho\psi\,d\bar y$，用 $P^a$ 读其正势 $Q_\psi^{a}$。由 (62.7) 的二阶 Riesz 势，有 $|\{Q_\psi^{a}>\eta\}|\le C(N_\psi/\eta)^3$。例如分近远核，远核以 $CN_\psi/\text{半径}$ 控制，近核的 $L^1$ 范数正比于半径平方。v0.51 的物理 Nash 上界从 $v_0$ 或 $v_m$ 条件读该分布函数，给
$$
 \mathbb E[\mathbf1_{\mathcal E}(Q_\psi^{a}(X_t))^2]
      \le C S_{\mathcal E}(N_\psi/\sqrt d)^2,
 \qquad
 \mathbb E[\mathbf1_{\mathcal E}Q_\psi^{a}(X_t)]
      \le C S_{\mathcal E}N_\psi a_*^2/d^{3/2}.
 \tag{62.9}
$$
第二式用 (62.8) 与 $1\to\infty$ 界。两个条件起点后的传播时间均可比于 $d$。局部化前的存活上界 $S_{\mathcal E}$ 沿用 v0.61 (61.3)。这两个矩对截轴一致。实际 $r|G_q|\le F^2+|\partial_z u^\theta|^2$，在有限正规前缀上为物理可积密度，结合原 $d$ 下界可先取绝对值核对 (62.5) 的 Fubini 和截轴极限。

## 4. 反号项的双端物理支付

对固定 $(j,n,i)$，写 $C_i(v)$ 为原临界密度在 $\mathcal S_n\cap\{z\in I_i^\#\}$ 的部分，令
$$
 u_i^\sigma(s)=\int_{\mathcal S_n\cap I_i^\#}\! r_xG_\ell^\sigma(s,x)\,d\bar x,\qquad
 v_i^\tau(t)=\int_{\mathcal S_n\cap I_i^\#}\! r_yG_k^\tau(t,y)\,d\bar y.
$$
其中 $I_i^\#$ 表示轴向限制。两端分别用实际阈值导数；各有 $u_i^\sigma\le C M_n^{-1}C_i(s)$、$v_i^\tau\le C M_n^{-1}C_i(t)$，且相应时积分由物理旋流耗散支配。记 $\gamma_i(s,t,x)$ 为 $\{\mathcal E,\,|\Delta Z|\le h_{jn},\,Z_t\in I_i,\,\operatorname{dist}(R_t,\operatorname{rad}\mathcal S_n)\le a_{jn}\}$ 的实际概率除以 $S_{\mathcal E}(s,t,x)$。其 $r_xG_\ell^\sigma$ 加权均值记 $\bar\gamma_i^\sigma$，零分母取零。此时概率事件按同一真实路径的最终位置定义，归一化在 $[0,1]$ 内。

用 (62.9) 第一式对该到达事件作 Cauchy–Schwarz，给 $C S_{\mathcal E} v_i^\tau(t)\sqrt{\gamma_i}/\sqrt d$。也可直接用第二式。积分 $r_x^2 G_\ell^\sigma$ 时改用 $C M_n^{-1}r_xG_\ell^\sigma$，以 Jensen 平均 $\sqrt{\gamma_i}$。结合 $S_{\mathcal E}/(r_x^2\sqrt d)\le C M_j^3/\zeta^{p-1/2}$，分别把任一端的物理导数质量转入该端临界密度，得到
$$
 \boxed{
 \mathscr L_{\sigma,-\sigma;i}(s,t)
 \le C2^{-2g}\frac{M_j\omega_i^\sigma(s,t)}{\zeta^{p-1/2}}\,
       \min\{u_i^\sigma(s) C_i(t),\,C_i(s) v_i^{-\sigma}(t)\},\qquad
 \omega_i^\sigma=\min\{(\bar\gamma_i^\sigma)^{1/2},\,a_*^2/d\}.
 }
 \tag{62.10}
$$
这里 $\mathscr L_{\sigma,-\sigma;i}$ 是 $L_{\sigma,-\sigma}$ 在固定时间对与实际到达带的密度。$M_j^3/M_n^2=M_j2^{-2g}$，原 $p$ 仍分别为 $1$ 或 $2-\alpha$。

以 $u_i^\sigma(s)\,ds$ 的实际出生档总量和自 $s$ 起的源尾定义平方根量 $U_i^\sigma(s)$；以 $v_i^{-\sigma}(t)\,dt$ 的实际接收档总量和截至 $t$ 的前缀定义 $V_i^{-\sigma}(t)$，具体沿用 (60.6)。对固定参数 $\lambda_1>0$，支付满足
$$
 \zeta^{p-1/2}\ge\lambda_1 M_j\omega_i^\sigma(s,t)
                    \min\{U_i^\sigma(s),V_i^{-\sigma}(t)\}
 \tag{62.11}
$$
的原反号项。先取满足源侧门的时间对，固定 $t,j,i$ 用 $\int u_i^\sigma/U_i^\sigma\le2$。其余付接收侧，固定 $s,n,i$ 用 $\int v_i^{-\sigma}/V_i^{-\sigma}\le2$。都是绝对连续累计量的平方根换元，零平台上的对应物理量为零。固定 $t,j$ 按扩大接收带求和，$\sum_i C_i(t)\le3D_c(t)$，再按 $g$ 求几何和。固定 $s$ 时出生档已定，按 $n,i$ 的径向和轴向有限重叠收 $\sum_{n,i}C_i(s)\le3N_*D_c(s)$。两种反号及两类路径的总支付因此为
$$
 C\lambda_1^{-1}2^{-2J}P_c(a,T).
 \tag{62.12}
$$
(62.11) 是对反号项的新支付。它读取两端实际轴向导数的方向，以及相同原路径上从源出发的带内到达量。

## 5. 轴向变化的原权及剩余单侧目标

若 $A$ 随接收轴向有统一 Lipschitz 常数 $L_A<\infty$，(62.3) 给 $|D_A(h)|\le 2L_Ah(H_-+H_+)$。角核乘 $h$ 由 $C r_y\langle|X-y_\theta|^{-1}\rangle_\theta$ 支配。用 (62.7)–(62.9) 的全域弱 $L^3$ 矩，读未加权的原壳质量 $N_0(t)=\int_{\rm shell} r_y H_k(t,y)\,d\bar y$，终端绝对值至多 $C L_A S_{\mathcal E}N_0/\sqrt d$。令 $v_n^0(t)=\mathbf1_{\mathcal I_n}(t)\int_{\rm shell}H_k(t)\,d\bar y$，$B_n^0=\int v_n^0(t)\,dt$。以 $N_0\le (R_1/M_n)v_n^0$、$u_n(s)\le C M_n^{-1} C_n(s)$ 计费，
$$
 |\mathscr D_A(s,t)|
 \le C L_A\,2^{-3g}\zeta^{-(p-1/2)} C_n(s)v_n^0(t).
 \tag{62.13}
$$
它可先在全近场估计，因按 $Z$ 标带不改变该项和。$\sum_n B_n^0\le\int\|u^\theta/r\|_2^2dt<\infty$。固定 $s$ 先积每一接收档，取 $\zeta\ge\zeta_0$，按环带重叠求和，足够晚的接收档合计至多 $\epsilon P_c$。有限早档可直接用两端物理量 $u_n(s)v_n^0(t)$ 的乘积和固定的档内核常数，对所有前缀给有限加性界。因此 $|\mathscr D_A|\le\epsilon P_c+C_\epsilon$；常数依赖原固定数据及 $L_A$。径向壳的跳跃不计入 $L_A$，它在两侧取相同值。一般可测权使用 (62.3) 的精确不对称项，其费用继续保留。

**实质进展。** 原近场符号从“实际到达两侧的核符号”化成了真实出生、接收轴向导数的两端耦合。轴向不变原权的单侧上界只剩未付的两个反号块，连同 (62.1)、(62.12) 的明确费用。统一轴向 Lipschitz 原权还可吸收不对称项。旧局部切分通过 (62.1) 精确对接，按实际到达标带时反射对同去同留。一般非对称硬权的实际不对称项、反号块合计、跨档共同载体及全空间 $P_c/24+C_J$ 继续开放。

下一项可在同一父解上检查实际反号导数是否由真实压缩、轴向剪切或阈值扩散产生。对平方源 $Q=F^2$、$a_r=b^r/r$，未阈值化导数 $G_0=\partial_z Q$ 有精确式
$$
 (\partial_t+b\cdot\nabla-L_5+4a_r)G_0
 =-(\partial_z b)\cdot\nabla Q-4(\partial_z a_r)Q-2\partial_z|\nabla F|^2 .
$$
阈值化还必须保留实际穿越阈值的项。这个方程是后续比较的输入，本步未给右侧的累计预算。并行 [全空间截点接收物理支付](hybrid-cut-reader-and-fullspace-receiver-mass-payment-20261202.md) 使用原截点及自由末段。它和这里的真实路径、同壳及近场门按各自读数保留，组合需同一原查询的有符号差式。

本步为内部解析，复核了原核方向、两侧权的差式、实际阈值的绝对连续性、正偶核的弱 $L^3$ 与局部质量、矩的原存活因子、两端费率及标带重叠。独立数学复核待做。在线 BRK 根契约仍限归一化周期瞬时场。
