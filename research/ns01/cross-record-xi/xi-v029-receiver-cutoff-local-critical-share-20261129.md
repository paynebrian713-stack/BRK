# Ξ v0.29 原接收球的截断通量与同终端选择

2026-11-29（Asia/Shanghai）。NS-01，基准 main 938d2fbb1e08d4cd592e00112107c7cbd6899f36。直接输入为 [Ξ v0.15 §2 局部余额](radial-local-matched-balance-offdiagonal-separator-20261129.md)、[Ξ v0.28 §2 的实际查询](long-age-capped-receiver-and-double-empty-20261129.md)、[NS-144 §§2–3](../radial-stretch/NS-144-conservative-vorticity-hardy-20261128.md)、[NS-145 §2](../radial-stretch/NS-145-exterior-arrival-energy-20261128.md)、[NS-150](../radial-stretch/NS-150-stage-audit-fresh-birth-20261129.md)、[NS-152.2–3](../radial-stretch/NS-152-high-amplitude-source-20261129.md)、[NS-154 §§4、6](../radial-stretch/NS-154-matched-threshold-memory-20261129.md) 及 [NS-155.2](../radial-stretch/NS-155-two-clock-memory-20261129.md)。

本轮在原球附近测试 v0.28 的实际接收功。接收端截断通量的输运部分有 \(O((P_c^q)^{4/9})\) 的绝对上界，时间和黏性部分有物理能量上界。近期标签可以用同一个局部 \(P_c^q/6\) 加有限余量控制。因此局部接收功的领先量级由同一 cutoff 内的终端临界量及累计临界耗散决定。若某个满足旧源与低源小量条件的固定球内这两项承担全窗临界耗散的正比例，可在同一时刻、同一球取得 v0.28 的原有符号到达和球内正功。

## 1. 对象与截断通量

取同一全空间正黏性、无外力、光滑有限能量轴对称 NS 父解。使用与 NS-150／154 相同的轴正则、衰减及正规时间段假设。固定正规截点 \(a\)，并在有限上端 \(T_*>a\) 前取正规终点 \(T\)。以首次不可续为假设时，NS-150.1 给 \(P_c(a,T)\to\infty\)。写 \(f=u^\theta\)，\(F=f/r\)，\(b\) 为子午速度，\(U=b^r/r\)，\(\Omega=\omega^\theta/r\)，\(\Gamma=r^2F\)。沿用 \(dA=dr\,dz\) 及 \(d\bar x=dx/(2\pi)\)，后者对轴对称标量化为 \(r\,dA\)。令
\[
E_0=\tfrac12\|u(0)\|_2^2,\qquad D=\nu\int_a^{T_*}\|\nabla u\|_2^2\,dt\le E_0,\qquad
M=\|\Gamma(0)\|_\infty,\qquad L=T_*-a .
\]
物理范数都取 \(d\bar x\)。环量最大值原理给 \(|\Gamma|\le M\)。角向物理梯度给 \(\nu\int_a^{T_*}(\|F\|_2^2+\|U\|_2^2)\,dt\le D\)。

对轴正则 \(C^{1,2}\) 截断 \(0\le\chi\le1\)，设 \(q=\chi^2\)。下面所有出现的截断导数设为有界，轴端 \(\chi_r=O(r)\)。固定中心的光滑轴心球截断符合这些条件。记
\[
\begin{split}
N(t)&=\int r^2F^2\,dA,\qquad N_q(t)=\int q r^2F^2\,dA,\\
D_c^q(t)&=\int q\big(r^2|\nabla F|^2+F^2/2\big)\,dA,\qquad
P_c^q(s,t)=\nu\int_s^t D_c^q(v)\,dv .
\end{split}
\]
取 \(q=1\) 得 \(D_c,P_c\)。物理预算直接给
\[
\int_a^{T_*}N(t)\,dt\le \sqrt{2E_0 LD/\nu}=:B_N
\tag{1.1}
\]
因为 \(N=\int|fF|\,d\bar x\)。

设 \(0\le\beta(F)\le F^2/2\)，包括匹配熵 \(\beta_K\) 和 \(F^2/3\)。Ξ v0.15 的实际边界项为
\[
\mathcal C_{\beta,q}(s,t)=\int_s^t\int r^2\beta(F)
   (\partial_v q+b\cdot\nabla q+\nu\Delta_{\rm ax}q)\,dA\,dv,\qquad
\Delta_{\rm ax}=\partial_{rr}+r^{-1}\partial_r+\partial_{zz}.
\]
时间和扩散部分的绝对积分由 \((\|\partial_t q\|_\infty+\nu\|\Delta_{\rm ax}q\|_\infty)B_N/2\) 控制。输运项使用如下带截断的 Hölder 分解
\[
\begin{split}
\|rF^2 q^{4/9}\|_{L^{6/5}(d\bar x)}^{6/5}
&=\int (r^3F^2)^{7/15}(qF^2)^{8/15}|\Gamma|^{2/5}\,dA,\\
\|rF^2 q^{4/9}\|_{6/5}
&\le M^{1/3}\|f\|_2^{7/9}(2D_c^q)^{4/9}.
\end{split}
\tag{1.2}
\]
平方截断给 \(|\nabla q|\le 2\|\nabla\chi\|_\infty q^{4/9}\)，含 \(q=0\) 处。三维 Sobolev 给 \(\int\|b\|_6^2\le C D/\nu\)。空间 Hölder 后按 \(1/2+4/9+1/18=1\) 在时间积分，得到对任意 \(a\le s<t<T_*\)
\[
\boxed{
\begin{split}
|\mathcal C_{\beta,q}(s,t)|\ \le\ &
\tfrac12(\|\partial_tq\|_\infty+\nu\|\Delta_{\rm ax}q\|_\infty) B_N\\
&+ C\|\nabla\chi\|_\infty M^{1/3}(2E_0)^{7/18}(D/\nu)^{1/2}
L^{1/18}(P_c^q(s,t)/\nu)^{4/9}.
\end{split}}
\tag{1.3}
\]
右侧也控制三个项各自绝对积分之和，常数独立轴向平移。半径 \(R\) 的固定形状球截断有一阶 \(O(R^{-1})\)、二阶 \(O(R^{-2})\) 的相应常数。

## 2. 原高源查询的局部接收功

固定 \(0<k\le\ell\)，\(K\ge k\)，\(\tau>0\)。阈值一律在取终点前固定。沿用 \(H_K=(F^2-K^2)_+\)、\(w_j=(|F|-j)_+\)、NS-154 的 \(P_{k/2}\) 及 \(\delta=\nu^2/(96\sqrt 2)\)。在每个接收时刻 \(v\)，令 \(Q(v)=\{a\le s<v:\ P_{k/2}(s,v)>\delta,\ v-s<\tau\}\)。记 \(\Omega_Q(v)\) 为同一真实 \(b\) 传播下由这些出生时刻的 \(\partial_z H_\ell(F)\) 累积的响应，\(U_Q=-\partial_z(-\mathcal L_5)^{-1}\Omega_Q\)，其中 \(\mathcal L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}\)。设
\[
W_Q(qH_K)=-\int_a^T\int U_Q\,qH_K\,r^2\,dA\,dv .
\]

先使用总实际 \(U\)。Ξ v0.15 的积分式对 \(\beta=F^2/3\) 给
\[
-\int_a^T\int UqF^2\,r^2dA\,dv
=\frac{N_q(T)-N_q(a)}3+\frac23P_c^q(a,T)-\mathcal C_{F^2/3,q}(a,T).
\tag{2.1}
\]
从 \(qF^2\) 改为 \(qH_K\) 的绝对代价至多 \(KB_N\)，因为 \(rq\min(F^2,K^2)\le K|f|\)。NS-154.4R 支付总实际 \(U\) 中的旧标签及低出生振幅标签。NS-155.2 支付长龄中 \(v-s\ge\tau\) 的部分，界只涉及 \(s\le T_*-\tau\) 的正规源及 (1.1)。上述三项均由 \(qH_K\le F^2\) 和物理预算给有限一致余量。

对近期标签使用局部 Hardy。NS-144.4–5 与 v0.28 (1.1) 给
\[
\int |U_{\rm rec}|qH_K r^2\,dA
\le 8\|\Omega_{\rm rec}\|_1\|\nabla(\sqrt r\,\chi w_{k/2})\|_2^2,\qquad
\|\Omega_{\rm rec}\|_1\le 2\sqrt2\,\delta/\nu .
\]
第一式用 \(H_K\le H_k\le (4/3)w_{k/2}^2\)。定义 \(D_{k/2}^q\) 为 \(D_c^q\) 中以 \(w_{k/2}\) 替代 \(F\)，并定义 \(\mathcal L_m=\partial_{rr}+2r^{-1}\partial_r+\partial_{zz}\)。对 \(w=w_{k/2}\)，平方展开及加权分部积分给
\[
\begin{split}
\|\nabla(\sqrt r\,\chi w)\|_2^2
&\le \int\big(r^2|\nabla(\chi w)|^2+\tfrac12(\chi w)^2\big)\,dA\\
&=D_{k/2}^q-\int r^2 w^2\chi\mathcal L_m\chi\,dA
\le D_c^q+\|\chi\mathcal L_m\chi\|_\infty N.
\end{split}
\tag{2.2}
\]
首式差额为 \(\frac34\int(\chi w)^2dA\)。轴端边界因 \(r(\chi w)^2\to0\) 消失；截断阈值按弱链式法则。于是近期绝对功至多
\[
\tfrac16 P_c^q(a,T)+\tfrac{\nu}{6}\|\chi\mathcal L_m\chi\|_\infty B_N .
\tag{2.3}
\]
这里的 \(1/6\) 来自 \(16\sqrt2\,\delta/\nu^2=1/6\)。近期和长滞后标签继续按原查询剔除，出生位置仍遍历全空间。

综合 (1.3) 与 (2.1)–(2.3)，存在非负余量 \(\mathfrak R_q(T)\le C_0+C_1(P_c^q(a,T)/\nu)^{4/9}\)，使
\[
\boxed{
\frac{N_q(T)}3+\frac12P_c^q(a,T)-\mathfrak R_q(T)
\ \le W_Q(qH_K)\le\
\frac{N_q(T)}3+\frac56P_c^q(a,T)+\mathfrak R_q(T).}
\tag{2.4}
\]
常数可依赖固定 \(a,k,\ell,K,\tau,\nu,T_*,E_0,D,M\)、固定 \(a\) 的数据、老源正规段及截断导数界。它们独立 \(T\) 和轴向平移。标准球截断的半径先固定时，首次不可续假设下 \(\mathfrak R_q/P_c\to0\)，对该半径的所有轴向中心同时成立。因而 v0.28 先选半径、后选足够晚的终点的顺序可以直接吸收接收端截断误差。对终点反选、速度或尺度无界的随动 cutoff，(1.3) 仍显式保留其导数成本。

## 3. 有局部份额时的同终端选择

下面给出一个可用的充分条件。固定轴心球 \(B_R(z_0)\) 和时间不变的 \(\chi\) 支撑于 \(B_{R/4}(z_0)\)。设 \(T_*\) 首次不可续、\(a>T_*-\tau\)。球半径取到旧与低出生振幅标签在球内的 \(L^1(d\bar x)\) 之和在整个晚段至多 \(\nu/36\)；NS-150 的旧项最大值及 NS-152.3 给充分条件
\[
\tfrac23 R^3\|\Omega(a)\|_\infty+\sqrt{2/3}\,R^{3/2}\ell\sqrt D/\nu\le \nu/36.
\tag{3.1}
\]
记 \(Y_q(t)=N_q(t)+P_c^q(a,t)/4\)。若
\[
\limsup_{t\uparrow T_*}Y_q(t)/P_c(a,t)>\theta>0,
\tag{3.2}
\]
则可取 \(T_n\uparrow T_*\)，在同一球、同一终点、同一查询有
\[
\begin{split}
\langle 1_{B_R(z_0)}\operatorname{sgn}\Omega_{\rm new}^{(a)}(T_n),
                    \Omega_Q(T_n)\rangle_{d\bar x}&>7\nu/144,\\
\liminf_{n\to\infty} W_Q(qH_K)[a,T_n]/P_c(a,T_n)&\ge \theta/3 .
\end{split}
\tag{3.3}
\]

证明。令 \(m=7\nu/72\)。若某一时段 \([s,t]\) 上总 \(\Omega\) 在 \(B_R(z_0)\) 的 \(L^1\) 质量不超过 \(m\)，用 NS-145.2 把总 \(U\) 作近／远 Hodge 分割。近端截断在 \(B_{R/2}\) 为一、支撑于 \(B_{3R/4}\)。对近端用 NS-144.5 及 (2.2) 的 \(w=F\) 版本，积分绝对功至多 \(6m(P_c^q(s,t)/\nu+\|\chi\mathcal L_m\chi\|_\infty B_N)\)。远端用总实际 \(b\) 的能量，得到 \(C R^{-5/2}\sqrt{2E_0}\,B_N\)。由 (2.1) 应用于 \([s,t]\)，再用 (1.3) 和 \(2-18m/\nu=1/4\)，
\[
Y_q(t)-Y_q(s)\le C_q\bigl(1+(P_c(a,t)/\nu)^{4/9}\bigr).
\tag{3.4}
\]
该常数对小质量时段的起点 \(s\) 一致。这里只对实际总涡量做远场能量估计。

若足够晚的所有 \(t\) 上，只要 \(Y_q(t)>\theta P_c(a,t)\) 就有球内总质量 \(\le m\)，则从晚段起点或该比值最近一次到达 \(\theta\) 的时刻应用 (3.4)。由正规时间连续性，直到 \(t\) 的这一段满足小质量条件，起点的 \(Y_q\) 至多为一个固定量或 \(\theta P_c(a,t)\)。于是 \(\limsup Y_q/P_c\le\theta\)，与 (3.2) 矛盾。因此存在任意晚的时刻同时 \(Y_q>\theta P_c\) 且球内总质量 \(>m\)。在这些时刻用 (3.1) 扣旧项和低源，再用 v0.28 (1.1) 扣近期量 \(\nu/48\)，得对原新生涡量符号测试的严格下界 \(7\nu/72-\nu/36-\nu/48=7\nu/144\)。固定 \(a>T_*-\tau\) 使长物理滞后部分为空。(2.4) 给第二式，因为 \(Y_q/3\le N_q/3+P_c^q/2\)。

## 4. 交接与证据

实际支付范围是接收端的匹配熵 cutoff 通量和近期标签的局部份额，及固定球满足 (3.1)–(3.2) 时的同终端选择。剩余关键量是首奇异抽取的缩小终端球上的 \(Y_q/P_c\)；需在同一父解上取得独立于事件的正下界，并把到达与近球功归到同一个实际物理出生分区。逐事件的正下界若依赖半径而趋零，仍不足以满足现有全窗份额要求。局部出生分区的其余源功、远列、抛物尺度关系仍需控制。AH 全速度 Gaussian first-hit、压力、移动锚点与 Gate P 接口保持开放。

证据为手工解析推导。已复算 Hölder 权指数、近期 \(1/6\) 系数和小质量时段 \(1/4\) 系数，并对照上列依赖的方程与测度。独立数学复核、形式验证及新颖性待查。在线 BRK 本轮读取 NS_INTERACTION_DEV_V01，契约 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，域为规范化周期瞬时场，当前消费者和已验收结果为空。对应债务文本检索为空。本次全空间历史推导未进入该契约的证书域。
