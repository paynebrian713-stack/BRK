# 原时间门上长源龄余项的配平方

2026-12-03（Asia/Shanghai），NS-01。解析基准 main 5b3c21e80ff64ef722c89d49179485922b736024。承接[短源龄交换项支付](source-adjoint-duality-and-short-source-clock-payment-20261202.md)的 (D.21) 和[公开研究对照](../online-frontier-comparison-retrospective-20261203.md)所选检验。

对原全空间的整个余项，本稿证明一个保留符号的精确配平方恒等式。长内部源龄的应变与终端导数先合并到同一实际截点，因此向出生端搬运梯度只经过已冻结的短源龄段。短段的输出有径向与轴向两个分量，原终端导数的已估部分给出一个有符号的零阶项。所获伴随平方具有全空间近轴衰减。整个余项的 $P_c/768+C$ 上界尚待证明。

## 1. 固定对象与原积分

保持原三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解，固定 $a>0$、$J\ge1$、$\ell\ge k>0$、$\sigma,\rho,\varepsilon,A_{\rm rec},A_{\rm ax},A_{\rm src}$、原实际子午速度 $b$、所有正规前缀 $a\le T<T_*<\infty$。原低源修正已经在上游付过一次。下文仅处理同一全平方源截点查询。记
$$
d\mu=r\,dr\,dz,\quad d\xi=dr\,dz,\quad F=u^\theta/r,\quad Q_s=F(s)^2,
\quad D_c(s)=\int\bigl(r^2|\nabla F(s)|^2+F(s)^2/2\bigr)d\xi,\quad
P_c=P_c(a,T)=\int_a^T D_c(s)ds .
$$
保留原 $m(s)=\max\{a^{-1/2},\sup_{0\le v\le s}\|u(v)\|_\infty\}$、$M_j=2^jm(a)$、实际峰值档 $\mathcal I_j$。终端 $\phi_t=wH_k(t)$、$H_k=(F^2-k^2)_+$，接收权 $0\le w\le1$，包括全空间 $w=1$。$N(t)=\int r\phi_t\,d\mu$。

用 $S_b(v,s)$ 表示 $L_5-b\cdot\nabla$ 的实际标量传播，$L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}$，$T_{s,v}=S_b(v,s)^*$ 取 $d\mu$ 对偶。原唯一截点 $\tau(t)$ 以及正自由热长度 $h(t)=t-\tau(t)$ 满足有效时间对上 $\tau(t)\ge(s+t)/2$。保留原势与实际伴随
$$
q[\phi_t]=r[-\partial_z(-\Delta_3)^{-1}(\phi_t e_\theta)]^\theta,\qquad
p_t(v)=T_{v,\tau(t)}e^{h(t)L_{-1}}q[\phi_t],\qquad L_{-1}=\partial_{rr}-r^{-1}\partial_r+\partial_{zz}.
$$
令 $p_\tau=p_t(\tau(t))$。记 $\eta_t(s)$ 为原时间门在[接收档质量支付](hybrid-cut-reader-and-fullspace-receiver-mass-payment-20261202.md)后的补集。它包含原幅值差 $m(t)\ge2^Jm(s)$，且 $s\in\mathcal I_j,t\in\mathcal I_n$ 时有 $g=n-j\ge J$。原 $\mathcal E_{\rm ax}$ 的指标记为 $\mathbf1_{\rm good}$。沿用 (D.18) 的 $\alpha(s,t)=v_{\rm src}(s,t)$ 与
$$
\Theta(s,\alpha)=\int_s^\alpha m(v)^2dv\le
\vartheta(s,t)=\min\left\{1,\frac{t-s}{A_{\rm src}2^g V_n(t)}\right\},\qquad
\alpha\le(s+t)/2.
$$
$V_n(t)=\sqrt{B_n Q_n(t)}$ 是原接收档完整质量与其前缀的几何平均。保留 $\int_{\mathcal I_n,Q_n>0}N/V_n\le2$。下文只在有效非零读数上用这些定义。零源、零接收、空门取零。$\eta_t$、$\alpha$、$\mathbf1_{\rm good}$ 全是已冻结的实际查询数据。

## 2. 把全段应变并回短源龄截点

在原时间三角内插入
$$
T_{s,\alpha}\partial_z p_t(\alpha)=
T_{s,\tau}\partial_z p_\tau+
\int_\alpha^\tau T_{s,v}\big[(\partial_z b(v))\cdot\nabla p_t(v)\big]\,dv .
\tag{1}
$$
这是[轴向交换公式 (A.5)](axial-derivative-commutator-and-log-payment-20261202.md)从 $\alpha$ 到 $\tau$ 的精确等式再作传播。它保持 $q_s(v)=S_b(v,s)Q_s$ 这个实际出生标签。由原 $\mathcal P_\eta$ 与 $\mathcal S_{\rm rest}$ 的负号，逐对配对为
$$
\begin{split}
\mathcal R_T
&:=\mathcal P_{\eta,\rm bad}+\mathcal S_{\rm rest}\\
&=\iint\eta_t(s)
\left\{
\langle\partial_z q_s(\alpha),p_t(\alpha)\rangle_\mu+
\mathbf1_{\rm good}\langle Q_s,T_{s,\tau}\partial_z p_\tau\rangle_\mu
\right\}dsdt .
\end{split}
\tag{2}
$$
这里 $-\langle Q_s,T_{s,\alpha}\partial_z p_t(\alpha)\rangle_\mu$ 经过轴向分部积分成为第一项。第二项是 $-\mathcal P_{\eta,\rm good}$ 的原符号。式 (2) 在原 $\eta$ 的**所有**有效时间对上使用第一项，包括 good 对。$\alpha(s,t)$ 可以依赖两端时刻，因为 (1) 先在固定 $(s,t)$ 取时间端点，再积分。各门对空间无微分项，时间中也未对 $\alpha$ 求导。

这个合并把 $v\ge\alpha$ 的真实变形留在原 $p_t(\alpha)$ 中。估计其出生梯度时，只需控制 $\int_s^\alpha m^2$。用当前实际 $Q(\alpha)$ 替代 $q_s(\alpha)$ 仍会产生 (D.7) 的历史修补量。

## 3. 精确的径向与轴向伴随系数

令 $B_5(v,x',z)=(b^r x'/r,b^z)$，$x'\in\mathbb R^4$。把梯度传播定义在 $g_r e_r+g_z e_z$ 的五维等变向量上，最终记为截面二分量。记 $\mathcal G(v,s)$ 为
$$
(\partial_v+B_5\cdot\nabla_5-\Delta_5)\mathbf g=-(DB_5)^\mathsf{T}\mathbf g
\tag{3}
$$
的传播。$DB_5$ 的第 $ij$ 项是 $\partial_j (B_5)_i$。它给出 $\nabla q_s(v)=\mathcal G(v,s)\nabla Q_s$。径向分量的标量方程还有有利的 $-3r^{-2}g_r$，该项来自五维向量 Laplacian。轴向分量的源恰为 $-(\partial_z b)\cdot\mathbf g$。

对离轴光滑紧支撑二分量先作模长比较，再延拓到 $L^1(d\mu)^2$。由原 (D.15) 的真实系数界及标量正传播，有
$$
|\mathcal G(v,s)\mathbf g|\le e^{C\Theta(s,v)} S_b(v,s)|\mathbf g|.
$$
在右端使用三维物理 $L^1$ 收缩。由 $d\mu$ 下的对偶、对任意测试向量取其模长，得出点态控制
$$
|\mathcal G(v,s)^*\mathbf f|
\le e^{C\Theta(s,v)}T_{s,v}|\mathbf f|.
\tag{4}
$$
其理由是对任意 $\mathbf g$，$|\langle\mathcal G(v,s)\mathbf g,\mathbf f\rangle_\mu|\le e^{C\Theta}\langle|\mathbf g|,T_{s,v}|\mathbf f|\rangle_\mu$。此处的 $L^1$ 收缩与对偶始终是 $d\mu$。式 (3) 的五维提升只用于梯度和模长比较。

定义
$$
\boldsymbol A_{s,t}=\mathcal G(\alpha,s)^*[p_t(\alpha)e_z],\qquad
\boldsymbol\Pi_T(s)=\int_s^T\eta_t(s)\boldsymbol A_{s,t}\,dt .
$$
沿实际短段微分 $\langle\mathcal G(v,s)\mathbf g,e_zp_t(v)\rangle_\mu$，标量传播两项相消，得到
$$
\boldsymbol A_{s,t}
=e_zp_t(s)-\int_s^\alpha\mathcal G(v,s)^*\big[p_t(v)\partial_z b(v)\big]dv .
\tag{5}
$$
因此 $e_zp_t(s)$ 与 $\boldsymbol A_{s,t}$ 之间保留一个带径向分量的带符号修正。该修正的时钟最多 $\vartheta$。用原短段的 $|\partial_zb(v)|\le C m(v)^2$，式 (4) 与正半群性质给
$$
|\boldsymbol A_{s,t}|\le C K(s,t),\qquad
|\boldsymbol A_{s,t}-e_zp_t(s)|\le C\vartheta(s,t) K(s,t),
\quad K(s,t)=\widetilde T^t_{s,t}|q[\phi_t]| .
\tag{6}
$$
$\widetilde T^t$ 是先实际漂移到 $\tau(t)$、后无漂移自由热的同一标量传播。这里 $T_{s,v}|p_t(v)|\le K(s,t)$，故在 (6) 中无需再乘上长段应变的指数。

给出一个在真实有限正规 NS 上检验 (5) 的径向分量的办法。取离轴光滑紧支撑 $F_0$，其 $|F_0|>k$ 集非空。此时 $q[(F_0^2-k^2)_+]$ 在某离轴点非零，因为 $\partial_z[(F_0^2-k^2)_+e_\theta]$ 非零。取离轴紧支撑流函数 $\psi$，使同一点的 $b_0^r=-r^{-1}\partial_z\psi$ 满足 $\partial_z b_0^r\ne0$，并取 $b_0^z=r^{-1}\partial_r\psi$。从光滑有限能量初值 $b_0+rF_0e_\theta$ 得真实局部强解。取 $s=t/4,\tau=t/2$ 且 $t>0$ 足够小。阈值终端随时间在 $L^1\cap L^\infty$ 连续，一阶势和短传播使 $p_t(s)$ 在该点趋于初始势。由 (5)，用离轴测试与短传播的强连续性可见，当截点从 $s$ 向右移动时，径向系数在局部弱意义下的一阶变化是 $-(\partial_z b^r(s))p_t(s)$。同一点的乘积非零，故存在局部测试见证径向变化。这个见证只检验轴向终端向量产生径向分量，使用小正规时间，不含原固定 $J$ 时间门的验收。

## 4. 全空间伴随平方的近轴权

保留 $s\in\mathcal I_j$，令 $\chi_j(r)=\min\{1,M_j^2r^2\}$。原倍增间隙给 $d=t-s\ge c_0/m(s)^2\ge c_0/(4M_j^2)$。取出生后固定长度 $\delta_j=c_0/(16M_j^2)$，使 $s+\delta_j\le s+d/4<\tau(t)$。该段漂移是实际父场，按 [Ξ v0.57 的出生端比较 (57.2)](xi-v057-comparable-radial-shell-survival-20261202.md)有最大存活率 $C\chi_j(r)$。从 $s+\delta_j$ 到 $t$ 使用[自由末段 Nash 读数 (R.8)–(R.10)](hybrid-cut-reader-and-fullspace-receiver-mass-payment-20261202.md)，对 $|q[\phi_t]|$ 取条件期望。该段长度 $\ge3d/4$，因此
$$
K(s,t;r,z)\le C\chi_j(r)\frac{N(t)}d .
\tag{7}
$$
(57.2) 的比较只用出生段和初始半径。在 (7) 中接收者是原全空间终端，未额外限定可比壳或轴向标带。将 (7) 插入 (6)，设
$$
L_T(s)=\int_s^T\eta_t(s)\frac{N(t)}{t-s}\,dt,\qquad
\Pi_T^0(s)=\int_s^T\eta_t(s)p_t(s)\,dt.
$$
于是 $|\boldsymbol\Pi_T(s;r,z)|\le C\chi_j(r)L_T(s)$，且
$$
|\boldsymbol\Pi_T-e_z\Pi_T^0|\le
\frac{4C}{A_{\rm src}}2^{-J}\chi_j(r).
\tag{8}
$$
(8) 固定出生 $s$ 后用 $\vartheta N/d\le A_{\rm src}^{-1}2^{-g}N/V_n$，对每个未来档积分 $N/V_n$ 至多为二，再求同一个几何和。它是短源龄交换费用在伴随系数层面的界，已有 $P_c/768$ 支付仍只用一次。

定义 $P_\nabla(T)=\int_a^T\int r^2|\nabla F(s)|^2d\xi ds$ 及
$$
\mathcal H(T)=\int_a^T\int Q_s|\boldsymbol\Pi_T(s)|^2d\xi ds,\qquad
A_F(s)=\int rQ_s\,d\xi .
$$
在 $r\le M_j^{-1}$ 有 $\chi_j^2/(M_jr)=(M_jr)^3\le1$，在外部也有 $\chi_j^2/(M_jr)\le1$。故对整个原余项的伴随平方获得非负量界
$$
\boxed{\quad
\mathcal H(T)\le C\int_a^T
    L_T(s)^2 \min\{2D_c(s),\,M_j A_F(s)\}\,ds .
\quad}
\tag{9}
$$
$\int A_F$ 受原物理角向耗散控制。$M_j$ 与 $L_T(s)$ 仍随出生档和实际接收变化。固定 $T<T_*$ 时 $d\gtrsim m(T)^{-2}$ 且 $\int N$ 有限，因此上述平方在每个正规前缀上自然可积。该有限性也足以先作所有配对和 Fubini，再问 $T\uparrow T_*$ 的相对小性。

## 5. 整个余项只配一次平方

令
$$
V_T(s;r,z)=r\int_s^T\eta_t(s)\mathbf1_{\rm good}\,
                 T_{s,\tau(t)}\partial_z p_\tau\,dt,\qquad
\mathcal V(T)=\int_a^T\int Q_s V_T\,d\xi ds=-\mathcal P_{\eta,\rm good}(a,T).
$$
将 (2) 用 (3) 拉回出生端，令 $X_s=r\nabla F(s)$，精确得到
$$
\mathcal R_T=\int_a^T\int \bigl(2F(s) X_s\cdot\boldsymbol\Pi_T(s)+Q_s V_T(s)\bigr)d\xi ds .
\tag{10}
$$
取原剩余系数 $\delta=1/768$，对 (10) 从同一 $P_c$ 扣减一次，得到
$$
\boxed{
\begin{split}
\mathcal R_T-\delta P_c
={}&\frac{1}{\delta}\mathcal H(T)+\mathcal V(T)
-\frac{\delta}{2}\int_a^T\int Q_s\,d\xi ds\\
&-\delta\int_a^T\int
       \left|X_s-\frac{F(s)}{\delta}\boldsymbol\Pi_T(s)\right|^2d\xi ds .
\end{split}}
\tag{11}
$$
平方中保留 $F(s)$、实际双分量梯度与同一查询的接收相位。$\mathcal V$ 保留符号并依然在整个原剩余式内出现。对照 [Shahmurov Proposition 6.7](https://arxiv.org/html/2610.24142v1)，该文用固定截点、未阈值源和归一化四次旋流接收，配平方所扣的是其单份轴向四次耗散。此处在原二次接收及旧门上扣的是一次 $P_c$，其径向梯度部分与零阶储量在 (11) 都有明确去处。

$\mathcal V$ 也可沿同一个出生窗估计。对 $s+\delta_j$ 使用 [终端导数的热/Nash 推导 (A.9)–(A.10)](axial-derivative-commutator-and-log-payment-20261202.md)，此时 $\tau-(s+\delta_j)\ge d/4$。仍取 $p=1+(2+\log(d/h))^{-1}$，再乘出生存活率，得到
$$
|T_{s,\tau}\partial_zp_\tau|(r,z)
\le C_z'\chi_j(r)N(t)d^{-3/2}[1+\log(d/h)] .
$$
令 $\beta_j(s)=A_F(s)^{-1}\int rQ_s\chi_j\,d\xi\in[0,1]$，零源取零。原 $\mathcal E_{\rm ax}$ 及接收求和遂给
$$
|\mathcal V(T)|\le \min\left\{\frac{P_c}{384},
\frac{4C_z'}{A_{\rm ax}}2^{-J}\int_a^T\beta_j(s)D_c(s)\,ds\right\}.
\tag{12}
$$
第二个上界只在出生端物理平方量确有额外近轴集中时改善首个旧预算。

## 6. 对原目标的量化判定

由 (10) 直接得到 $\mathcal R_T\le 2\sqrt{P_\nabla(T)\mathcal H(T)}+\mathcal V(T)$。在首次奇异假设的 $P_c\to\infty$ 下，下列严格上界足以关闭原 (D.21)，早期正规前缀并入同一个常数。
$
\limsup_{T\uparrow T_*}
 \frac{2\sqrt{P_\nabla(T)\mathcal H(T)}+\mathcal V(T)}{P_c(a,T)}
<\frac1{768}.
\tag{13}
$$
也可直接在 (11) 中估计实际平方差和符号相位。已知 $|\mathcal V|\le2\delta P_c$，因此单独给出 $\mathcal H=o(P_c)$ 还不足以从现有绝对界推出 (13)。若同时证明 (9) 右端 $o(P_c)$ 以及 $\int\beta_jD_c=o(P_c)$，则由 (12)–(13) 得出 (D.21)。这些均是同父、同门的具体充分条件，当前还缺由原方程推出它们或其带符号替代的论证。

同一个更大的原门也允许一次整体核对。若直接累计 $\mathcal C_{\rm rem}$，其原式就是 $2\int_a^T\int F(s)(r\partial_zF(s))\Pi_T^0(s)\,d\xi ds$。此时可用原 $\mathcal C_{\rm rem}\le P_c/192+C$ 门槛，并将 $\mathcal P_{\eta,\rm good}$ 与 $\mathcal S_{\rm src}$ 保留在这个整体估计中一次。式 (7)–(9) 的近轴平方上界也适用于 $\Pi_T^0$。在 $P_c\to\infty$ 的原假设下，只要 $\int_a^T\int Q_s(\Pi_T^0)^2\,d\xi ds$ 对 $P_c$ 的比值上极限严格小于 $1/384^2$，Cauchy–Schwarz 就给出原整门 $P_c/192+C$。此处使用固定原门以及完整有符号累计，单独达到这一整门上界仍需按原查询接回首次奇异条件。若按细分后的 (D.21) 验收，则必须使用 (10) 中的 $\mathcal V$ 和双分量。两种估计选择使用同一门，已有系数分别按原拆分或整体门槛计一次。

**实质进展。** 长应变在原余项中被精确吸收到同一读数，移除对整段 $\exp(C\int_s^v m^2)$ 的依赖。近轴因子作用于原全空间的累计平方，并给出 (9)、(12) 这两个可由实际场检验的权重。原剩余积分全部覆盖，本稿增加零份已验收的 $P_c$ 支付。下一项优先在固定原门内，估计实际累计伴随的平方或保留 (11) 中的负平方抵消，检验 (13) 或整门的单次预算。物理 $\int N,\int A_F<\infty$ 提供总量，仍缺它们相对于实际峰值档和重复读取的定量绑定。原首次奇异正功与共同载体的桥接继续是单独的动力学义务。

**复核口径。** 576 个离散线性配对用整数复算 (2) 的带符号重组。翻转或删掉 good 项各在 282 个案例改变结果，在 good 对上删长交换项有 204 个失败。96 组双分量精确平方通过，删径向项有 87 个失败。10,000 组有理半径核对 $\chi_j^2\le\min(1,M_jr)$。这些核算只检查代数与门的记账。解析依据是本稿的同父传播推导及所引原式。未运行 NS 数值模拟或新增 Lean 验收，连续证明待独立数学复核。BRK 线上瞬时契约的五项根义务均待单独验收，其范围是归一化周期瞬时场，本稿的全空间动态证明以自身假设为准。
