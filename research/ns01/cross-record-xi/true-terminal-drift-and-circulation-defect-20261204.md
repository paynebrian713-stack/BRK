# 恢复真实末段的预算与环量形式的有符号历史投影

2026-12-04（Asia/Shanghai），NS-01。解析基准 main 88554085ccc863a4d044961e2d60d65d404c0c92。承接[#199 的终端负自配对](terminal-self-pairing-and-history-defect-20261203.md)和[#198 的内侧方差](signed-adjoint-axial-variance-and-receiving-tail-20261203.md)。

原剩余出生集合可以恢复全段真实子午漂移，原总目标仍只要求它满足 $P_c/192+C$。真实历史差额在终端方向上的投影可把压缩与应变合并成环量梯度的反对称配对，加上一个明确的零阶项。这样可用有限的物理耗散测度检验同一个有符号累计伴随。

## 1. 恢复真实漂移的精确记账

保留原三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解，所有正规前缀 $a\le T<T_*<\infty$，固定原 $J\ge1$、$\ell\ge k>0$、原峰值 $m$ 与档 $M_j,\mathcal I_j$。物理测度 $d\mu=r\,dr\,dz$，$P_c(a,T)=\int_a^T\int(r^2|\nabla F|^2+F^2/2)\,dr\,dz\,dv$，$F=u^\theta/r$。沿用 #199 的原全空间接收 $H_t=(F(t)^2-k^2)_+$。固定早期源和固定低源修正由原 $O_\sigma(1)$ 计。

记原完整出生门为 $\lambda_t(s)=\chi_t(s)\mathbf1_{s>\sigma}$，截点为 $\tau(t)$。写 $\lambda=\eta+\kappa$，$\eta$ 是[接收档质量支付](hybrid-cut-reader-and-fullspace-receiver-mass-payment-20261202.md)后的原剩余门，$\kappa$ 是已付门。对每个接收 $t$、每个出生档 $\mathcal I_j$，原 $\lambda_t$ 至多给一个区间。固定 $t,j$ 后，$\eta$ 在其上附加 $s>t-A_{\rm rec}2^{n-j}V_n(t)$，$\kappa$ 取另一半线。两个子门各自仍至多给一个区间。

对任一这样得到的出生门 $\gamma_t$，沿用[真实生成速度标签](cut-time-reader-and-generated-label-energy-audit-20261202.md)的线性方程 (C.5)，记标签为 $B_{\gamma,t}$。令
$$
\mathcal C^{\rm act}[\gamma]=-\int_a^T\langle B_{\gamma,t}(t),H_t e_r\rangle_\mu\,dt,\qquad
\mathcal C_\tau[\gamma]=-\int_a^T\langle e^{(t-\tau(t))\Delta_3} B_{\gamma,t}(\tau(t)),H_t e_r\rangle_\mu\,dt .
$$
三维内积角因子沿用原归一化。原出生间隙保证两子门的全部有效出生都早于 $\tau(t)$。最后一段的 Duhamel 式给
$$
\mathcal C^{\rm act}[\gamma]=\mathcal C_\tau[\gamma]+\mathcal R_{\rm end}[\gamma].
\tag{1}
$$
符号及末段投影用 [C.4、C.8–C.12](cut-time-reader-and-generated-label-energy-audit-20261202.md) 的同一读数。对 $\kappa$，原[对数终点层证明 (S.3)–(S.8)](terminal-gap-log-strip-payment-20261202.md)使用的端点数和几何求和都适用，每个实际出生档仍至多一个区间。因此原固定参数给 $|\mathcal R_{\rm end}[\kappa]|\le P_c/96$。线性分解和 (1) 给
$$
\boxed{\quad
W_{\rm long}^{\ell,1}(a,T)=
\mathcal C^{\rm act}[\eta](a,T)+\mathcal C_\tau[\kappa](a,T)
+\mathcal R_{\rm end}[\kappa](a,T)+O_\sigma(1).
\quad}
\tag{2}
$$
$\mathcal C_\tau[\kappa]$ 已付 $P_c/192$。因此 $\mathcal C^{\rm act}[\eta]\le P_c/192+C$ 仍足以得到原长滞后 $P_c/48+C$，加上原短出生份额即回到 $P_c/24+C$。在 (2) 中，$\eta$ 的末段漂移已经包含在 $\mathcal C^{\rm act}[\eta]$ 中。真实读数与旧截点读数的差由 (1) 精确确定。

## 2. 真实伴随的终端负自配对

写 $Q=F^2$、$G=\partial_z Q$、$A=-L_5$，$L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}$。以全段真实漂移的标量传播 $S_b(t,v)$ 及其 $d\mu$ 对偶定义
$$
p_t(v)=S_b(t,v)^*q[H_t],\qquad
q[H_t]=r[-\partial_z(-\Delta_3)^{-1}(H_t e_\theta)]^\theta,\qquad
\psi_t(v)=p_t(v)/r^2 .
$$
作用于 $p_t$ 的反向算子是 $L_{-1}+b\cdot\nabla$，$L_{-1}=\partial_{rr}-r^{-1}\partial_r+\partial_{zz}$。由 #199 的旋向共轭，$\psi_t(t)=-\partial_z A^{-1}(H_t/r)$。对 $v<t$，$\psi_t$ 的反向生成元为 $L_5+b\cdot\nabla+2U$，$U=b^r/r$，$L_5$ 可提升到 $\mathbb R^4\times\mathbb R$。

定义 $\Lambda_t(v)=\int_a^v\eta_t(s)ds$、$l(t)=\Lambda_t(t)$，保留 $u_{H,t}=A^{-1}\partial_z H_t$、$u_{L,t}=A^{-1}\partial_z(Q(t)-H_t)$。以真实漂移定义
$$
l(t)A e_t^{\rm act}=\int_a^t\eta_t(s) S_b(t,s)G(s)ds-l(t)G(t).
$$
零门读数取零。#199 的终端自配对适用于这个真实核。对 $\mathcal E(f)=\int(r^2|\nabla f|^2+f^2/2)\,dr\,dz$ 和 $\mathfrak a(f,h)=\int(r^2\nabla f\cdot\nabla h-r f\partial_r h)\,dr\,dz$，有
$$
c^\mathrm{act}_\eta(t)=-l(t)\,[\mathcal E(u_{H,t})+
\mathfrak a(e_t^{\rm act},u_{H,t})+\mathfrak a(u_{L,t},u_{H,t})] .
\tag{3}
$$
$\mathfrak a$ 的范数界仍是 $2/\sqrt3$。$\mathcal E(u_{L,t})\le k^2 N_Q(t)$，$N_Q(t)=\int r^2Q(t)\,dr\,dz$ 的时间积分有限。选择真实接收集合
$$
B=\{t:l(t)>0,\ \mathcal E(u_{H,t})>0,\ 
             -\mathfrak a(e_t^{\rm act},u_{H,t})>\tfrac12\mathcal E(u_{H,t})\}.
$$
$B$ 由 (3) 对真实核重新计算。用同一个阈值证明，$B$ 外的正功只付有限常数。$B$ 内把终端低项的绝对值付至 $l\mathcal E(u_H)/4+(4/3)k^2 l N_Q$。于是
$$
\mathcal C^{\rm act}[\eta](a,T)+
\tfrac34\int_a^T\mathbf1_B(t)l(t)\mathcal E(u_{H,t})\,dt
\le -\int_a^T\mathbf1_B(t)l(t)\mathfrak a(e_t^{\rm act},u_{H,t})dt+C_k .
\tag{4}
$$

[#198 的轴向方差及物理尾量](signed-adjoint-axial-variance-and-receiving-tail-20261203.md)也可用在真实核上。其两侧收缩、物理 Nash、原短出生窗与轴存活对全段实际 $S_b$ 都成立。故取 $\nu_*(s)=(\int_s^{T_*}N(t)^2dt)^{1/2}$、$N(t)=\int rH_t\,d\mu$，固定充分大的 $K$，$B$ 上的出生外部 $r\ge K\nu_*(s)$ 仍可统一付到 $P_c/384$。带符号的内侧充分目标为 $\mathcal C^{\rm act}[\eta]^{B,\,r<K\nu_*}\le P_c/384+C$。

## 3. 真实历史投影的环量形式

实际 $Q$ 的演化给
$$
(\partial_v+b\cdot\nabla-L_5)G=
-\partial_z(4UQ+2|\nabla F|^2)-(\partial_z b)\cdot\nabla Q .
$$
按真实 $S_b$ 的 Duhamel 并先合并出生权，
$$
-l(t)\mathfrak a(e_t^{\rm act},u_{H,t})
=\int_a^t\Lambda_t(v)\left\langle
\partial_z(4UQ+2|\nabla F|^2)+(\partial_z b)\cdot\nabla Q,\ p_t(v)\right\rangle_\mu dv .
\tag{5}
$$
(5) 保留整个实际历史。作为旧自由末段的对照，原人工漂移差额与 $4UQ$ 同时出现时有 $4UQ+b\cdot\nabla Q=r^{-4}b\cdot\nabla(\Gamma^2)$，$\Gamma=ru^\theta$。这个约消来自真实径向因子的输运。

写 $f=u^\theta$、$\Gamma=r f=r^2 F$，定义实际子午梯度 $\mathbf X=r\nabla F$、$\mathbf Y=r^{-1}\nabla\Gamma$。固定 $(v,t)$ 后写 $\psi=\psi_t(v)$、$p=r^2\psi$。$b^r=rU$、$\partial_zb^z=-2U-rU_r$。按 $d\mu$ 把 $Q$ 上的应变移到 $p$，合并压缩系数有
$$
4U p_z+(\partial_z b)\cdot\nabla p
=r^3(U_z\psi_r-U_r\psi_z)+2r^2\partial_z(U\psi).
$$
这两项在 (5) 中的积分合计为
$$
-\int \Gamma^2(U_z\psi_r-U_r\psi_z)\,dr\,dz
       -2\int r^3 Q\partial_z(U\psi)\,dr\,dz .
$$
在第一项中分部积分把 $U$ 移出导数，混合二阶导数 $\psi_{rz}$ 抵消。第二项沿轴向分部积分。得到 (5) 中的精确物理形式
$$
\boxed{
\begin{split}
D_\psi(v)={}&-2\int |\mathbf X|^2\partial_z\psi\,d\mu\\
 &+2\int U\Gamma\big(Y_z\partial_r\psi-Y_r\partial_z\psi\big)\,d\mu
       +4\int U f Y_z\,\psi\,d\mu .
\end{split}}
\tag{6}
$$
$Y_r,Y_z$ 是 $\mathbf Y$ 的两个分量。压缩与应变共用这个反对称梯度组合。第三项保留环量的径向因子和实际符号。

轴端由实际光滑轴正则 $\Gamma=O(r^2)$、$b^r=O(r)$ 及 $\psi$ 的五维提升处理。径向和远端分部积分可先截断。典型远端误差由 $R^{-1}\|\nabla\psi\|_\infty\Gamma_*\|U\|_{2,\mu}\|f\|_{2,\mu}$ 控制，因为 $\Gamma^2/r=\Gamma f$。在轴端过渡层用 $\Gamma=rf$ 消去一次截断导数的 $1/r$，剩下 $f,U$ 的局部物理 $L^2$ 可积性。

直接展开 $\mathbf X=\nabla f-F e_r$ 和 $\mathbf Y=\nabla f+F e_r$，交叉项的积分为 $\int f\partial_r f\,dr\,dz=0$，所以
$$
\|\mathbf X\|_{2,\mu}^2=\|\mathbf Y\|_{2,\mu}^2
=\|\nabla(f e_\theta)\|_{2,\mu}^2,\qquad
\|U\|_{2,\mu}^2+\|\mathbf Y\|_{2,\mu}^2\le \mathcal D(v):=\|\nabla u(v)\|_{2,\mu}^2 .
\tag{7}
$$
$\int_a^{T_*}\mathcal D(v)dv<\infty$ 是实际物理耗散。利用 $\Gamma_*\ge\|\Gamma\|_\infty$，在取范数之前用接收集合和原前缀权聚合
$$
\Psi_{B,T}(v)=\int_v^T\mathbf1_B(t)\Lambda_t(v)\psi_t(v)\,dt .
$$
由 (5)–(7) 与 Cauchy–Schwarz，
$$
\begin{split}
-\int_a^T\mathbf1_B(t)l(t)\mathfrak a(e_t^{\rm act},u_{H,t})dt
 &=\int_a^T D_{\Psi_{B,T}}(v)\,dv\\
 &\le\int_a^T \mathcal D(v)\,\mathcal K_{B,T}(v)\,dv,\\
\mathcal K_{B,T}(v)&=
2\|(-\partial_z\Psi_{B,T})_+\|_\infty+
\Gamma_*\|\nabla\Psi_{B,T}\|_\infty+2\|f(v)\Psi_{B,T}\|_\infty .
\end{split}
\tag{8}
$$
式 (6) 可以直接使用相位；(8) 是只保留一个正向曲率及两个物理耦合的充分上界。原接收符号在 $\Psi_{B,T}$ 内共同累加。它把实际历史投影交给普通物理耗散测度和同一个累计伴随，长段 $\nabla b$ 的无穷范数指数由此消失。


## 4. 真实接收曲率的短端点与长间隔估计

令 $M=m(v)$、$d=t-v>0$。对足够小的固定通用 $c_*>0$，同一个真实核满足
$$
\|\nabla\psi_t(v)\|_\infty+M\|\psi_t(v)\|_\infty
\le C_{\Gamma_*}
\begin{cases}
M^5[1+\log_+(1/(M\sqrt d))], & d<c_*M^{-2},\\
M^3N(t)/d, & d\ge c_*M^{-2}.
\end{cases}
\tag{9}
$$

**长间隔。** 在 $[v,v+\delta]$ 取 $\delta=c_1 M^{-2}\le d/4$，$c_1$ 固定足够小。原倍增时间给该段实际 $\|b\|_\infty\le CM$、$\|U\|_\infty\le CM^2$。在后端用物理 Nash 读数 $C N(t)/d$，以出生端 $L_{-1}$ 轴存活界 $C\min(1,M^2r^2)$ 传到前半段。除以 $r^2$ 后，$\psi_t$ 在前半段的范数至多 $C M^2 N(t)/d$。再在前半段用五维热核梯度的 Duhamel 估计，由 $CM\sqrt\delta$ 小而吸收漂移，得到梯度的 $CM$ 倍。这里用[原短窗的梯度方法](signed-adjoint-axial-variance-and-receiving-tail-20261203.md)与 [v0.57 的实际轴存活率](xi-v057-comparable-radial-shell-survival-20261202.md)。

**短端点。** 设 $M_t=m(t)$。实际切片平滑及 $\Gamma$ 上界给
$$
|H_t(r,z)|\le C_{\Gamma_*}M_t^4(1+M_t r)^{-4},\qquad
|\partial_z H_t(r,z)|\le C_{\Gamma_*}M_t^5(1+M_t r)^{-3}.
$$
第二式用 $\partial_z F=(\partial_z f)/r$ 和轴端 $\partial_z f=O(r)$ 的两路切片界。$H_t$ 的正部按 Lipschitz 链式法则取弱导数。在 $M_t=1$ 的归一化尺度，终端算子 $\psi_t(t)=-\partial_zA^{-1}(H_t/r)$ 的核为五维 $\partial_z(-\Delta)^{-1}$，局部大小 $C|X-Y|^{-4}$ 且对轴向间隔为奇。在 $|X-Y|<1$ 上减去同一入射半径的 $H_t(r_Y,z_X)$ 后多一个轴向间隔因子。由 $\int_{|X-Y|<L}r_Y^{-1}\,dY\le C L^4$，得到 $\|\psi_t(t)\|_\infty\le C$。远端核先积轴向变量，至多为 $C(1+|x'-y'|)^{-3}$。入射横向数据在 $r_Y\ge1$ 属于四维 $L^2$，在 $r_Y<1$ 属于四维 $L^1$，给出均匀远端界。

对轴向导数，把一阶 $z$ 导数移到 $(\partial_z H_t)/r$。对径向导数，用混合二阶核的同一轴向奇性减去常量。两者的局部绝对界都归为 $\int_{|X-Y|<1}|X-Y|^{-4}r_Y^{-1}\,dY$。在距离 $r_X/2$ 内直接用 $r_Y\ge r_X/2$，其余按壳相加，得 $C[1+\log_+(1/r_X)]$。因而终端 $\psi$ 有全空间模量 $C h[1+\log_+(1/h)]$。比较两点时，先将小于 $h$ 的半径抬到 $h$ 再作轴向比较，径向抬升费用由对数梯度积分控制。$h\ge1$ 时使用有界性。恢复尺度得到 $CM_t^4$ 的幅度与 $CM_t^5h[1+\log_+(1/(M_t h))]$ 的模量。

五维热梯度卷积该模量给出 $CM_t^5[1+\log_+(1/(M_t\sqrt d))]$。对真实反向式 $L_5+b\cdot\nabla+2U$ 作 Duhamel。近端 $\|b\|_\infty\le M_t$、$\|U\|_\infty\le CM_t^2$，势项受 $CM_t^4$ 的幅度控制。带对数权的梯度范数用
$$
\int_0^d(d-s)^{-1/2}[1+\log_+(1/(M_t\sqrt s))]\,ds
\le C\sqrt d[1+\log_+(1/(M_t\sqrt d))]
$$
吸收系数 $CM_t\sqrt d$。当 $d<c_*M^{-2}$，原真实倍增间隙给 $M_t\le2M$，一次固定小 $c_*$ 即得 (9)。先以终端平滑保持相同幅度及轴向 Lipschitz 界，或在有界初始模量类解五维反向方程。经 $r^2$ 共轭以后，零轴迹及至多二次增长决定与原物理伴随相同的解，因而上述估计适用于原正部终端。这里的距离划分只用于统一估计核。

对固定 $v$，(9) 的右端关于 $t$ 可积。短端点的累计由 $CM^3\sup_t\Lambda_t(v)$ 支配，长间隔由 Cauchy–Schwarz 给 $CM^4\nu_*(v)\sup_t\Lambda_t(v)$，也可保留原接收权作更细累计。故对固定 $v_0<T_*$，在 $v\in[a,v_0]$ 上，(8) 的物理耗散积分对所有 $T<T_*$ 一致有限。可用 $\sup_{v\le v_0}m(v)<\infty$、$\Lambda_t(v)\le T_*-a$、$\nu_*(v)\le\nu_*(a)<\infty$ 及 $\int_a^{v_0}\mathcal D(v)dv<\infty$ 复算。此估计也保证正规前缀上的 Fubini 与接收聚合。

## 5. 实质进展与下一验收

同一个真实接收集合 $B$ 上，(4) 和 (8) 给
$$
\boxed{\quad
\mathcal C^{\rm act}[\eta](a,T)
+\tfrac34\int_a^T\mathbf1_B(t)l(t)\mathcal E(u_{H,t})\,dt
\le C_k+\int_a^T \mathcal D(v)\,\mathcal K_{B,T}(v)\,dv .
\quad}
\tag{10}
$$
这是一个单侧的足够验收式。若将其加权物理耗散控制到 $P_c/192$ 加左端同一份终端负项及统一常数，即可由 (2) 完成原对应预算。也可直接在 (6) 中利用同一个实际累计伴随的符号。

若该真实余项预算失败，则在假设首次奇异的同一个趋末端序列 $T_i$ 上，对任意固定 $v_0<T_*$ 有
$$
\int_{v_0}^{T_i}\mathcal D(v)\,\mathcal K_{B,T_i}(v)\,dv
\ge P_c(a,T_i)/192+
\tfrac34\int_a^{T_i}\mathbf1_B l\mathcal E(u_{H,t})dt-C(v_0).
$$
因此真实近轴出生、逆符号接收和趋末端内部时刻上的累计伴随需要共同检验。此时 (8) 按同一个有限物理耗散测度计量。真实核的内侧方差依照 #198/#199 同样给同序列的必要条件。首次奇异正功的共同载体及 Hall 义务仍待建立。

**实际获得。** (2) 在原预算内恢复整个剩余出生门的全段真实传播，(6) 给实际环量的反对称梯度项、零阶修正和耗散曲率，(8) 在取范数前保留全部接收的联合符号。固定早期内部时刻的费用统一有限。新增可结清的原 $P_c$ 系数为零；当前卡在 (10) 的晚端、同一个实际累计伴随对物理耗散的加权小性。下一步优先检验 (6) 中曲率与反对称梯度的联合符号，或从方程推导 $\mathcal K_{B,T}$ 在实际物理耗散测度下的所需小性。

**证据。** 64 个精确多项式积分复算环量公式、64 个同权梯度能量及 64 个旧末段径向因子约消。漏掉 (6) 的零阶项在 64 个测试均改变结果。1,024 个有限线性出生与末段分配核查 (2)，6,144 个档内半门检查区间结构，重复领取整份末段费用在 754 个测试失败。连续结果依赖上述实际传播与内部解析，待独立复核。BRK 现行形式契约限归一化周期光滑瞬时场，实际全空间动态义务仍以明确的原陈述验收。
