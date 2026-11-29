# Ξ v0.30 正则边界内的同源到达与局部正功

2026-11-29（Asia/Shanghai）。NS-01，基准 main 5f14cab112e0bc2ac5808707321d30422c8e5331。直接输入为 [Ξ v0.29](xi-v029-receiver-cutoff-local-critical-share-20261129.md)、[Ξ v0.28](long-age-capped-receiver-and-double-empty-20261129.md)、[Ξ v0.15 §3 的出生分区定义](radial-local-matched-balance-offdiagonal-separator-20261129.md)、[NS-144 的 Hodge 形式界](../radial-stretch/NS-144-conservative-vorticity-hardy-20261128.md)、[NS-145 §2](../radial-stretch/NS-145-exterior-arrival-energy-20261128.md)、[NS-150.1](../radial-stretch/NS-150-stage-audit-fresh-birth-20261129.md)、[NS-152 §§2–3](../radial-stretch/NS-152-high-amplitude-source-20261129.md) 及 [NS-154 §§3–4、6](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)。

在假设首次有限时奇异的同一个全空间轴对称带旋流父解上，存在固定轴点 \(z_*\)，其每个固定邻域的累计临界耗散都发散。可取趋于 \(z_*\) 的实际空间出生分区和接收球，以及彼此时间不交的正规窗口。同一高源长龄标签在每窗同时具有原终端有符号到达 \(>7\nu/144\) 和接收球内正功至少为该球加权临界耗散的 \(1/2-o(1)\)。局部耗散下界可在选终点前逐窗任意指定。全窗耗散的统一局部比例另由归一化耗散的原子问题判定。

## 1. 无穷远预算与固定轴点

保留 NS-150／154 的无外力、\(\nu>0\)、轴正则、有限物理能量、初始环量有限 \(\|r u^\theta(0)\|_\infty<\infty\)，以及正规紧子区间的衰减与高阶正则假设。取首次不可续时刻 \(T_*<\infty\) 为前件。记 \(f=u^\theta\)、\(F=f/r\)、\(\Omega=\omega^\theta/r\)、\(b\) 为子午速度、\(U=b^r/r\)，并沿用 \(dA=dr\,dz\)、\(d\bar x=dx/(2\pi)\)。写
\[
e_c=r^2|\nabla F|^2+F^2/2,\quad
P_c^q(a,T)=\nu\int_a^T\int q e_c\,dA\,dt,\quad
N_q(t)=\int q r^2 F^2\,dA .
\]
\(q=1\) 给 \(P_c,N\)。NS-150.1 给每个固定正规 \(a\) 的 \(P_c(a,T)\to\infty\)。下文只用 \(T<T_*\) 的真实父解来生成标签、算工和取窗口。

**外部预算。** 用规范化压力 \(\pi=\mathcal R_i\mathcal R_j(u_i u_j)\)。物理能量、Sobolev 插值及 Calderón–Zygmund 界给
\[
\int_0^{T_*}\int_{\mathbb R^3} (|u|^3+|\pi|^{3/2})\,dx\,dt<\infty .
\]
在任一固定晚段 \([a_0,T_*)\)，取固定空间半径的后向圆柱，最早时刻保持正数。大空间球之外，上述积分的尾量任意小。对这些圆柱一致应用局部 \(\varepsilon\)-正则性，得到外部统一的速度空间导数界。黏性可先用 \(v(s)=\nu^{-1}u(s/\nu)\) 化为一。这里使用速度与压力的单尺度小量及空间导数结论，见 [Escauriaza–Seregin–Šverák, Lemma 2.2](https://pdmi.ras.ru/~seregin/Recent%20Publications/engESS3.pdf) 或 [Lei–Ren, Theorem 5](https://arxiv.org/abs/2210.01783)。

因此在某个 \(|z|>Z\) 的全径向外带上，沿同一 \(z\) 的径向线积分 \(f_r\)，用 \(f(0,z)=0\) 得 \(F\) 一致有界。选固定 \(k_{\rm ext}\) 大于此界。该外带上的 \(e_c\) 全属 NS-154.3 的 \(P_c-P_{k_{\rm ext}}\)，其累计成本有限。在 \(r\ge h>0\) 区域，\(e_c\le 2|\nabla f|^2+(5/2)F^2\)，则
\[
\nu\int_{a_0}^{T_*}\int_{r\ge h}e_c\,dA\,dt
\le \frac{C}{h}\,\nu\int_{a_0}^{T_*}\|\nabla u\|_2^2\,dt .
\tag{1.1}
\]
因为 \(d\bar x=r\,dA\)，两个右侧物理项均受轴对称速度梯度控制。

若轴段 \(\{r=0, |z|\le Z\}\) 的每个点都有一个有限累计临界耗散的邻域，则紧性给有限覆盖。覆盖并集包含一个正径向宽度的该段邻域。其余区域由外带及 (1.1) 支付，与 \(P_c\) 发散矛盾。因此存在固定 \(z_*\in[-Z,Z]\)，使
\[
P_c^{1_{B_R(z_*)}}(a,T)\longrightarrow\infty\quad (T\uparrow T_*)
\quad\text{对每个固定 }R>0\text{ 和正规 }a<T_* .
\tag{1.2}
\]
改变固定 \(a\) 仅减去有限正规前缀。

**正则边界的位置。** 从一个正规初值时刻取 CKN suitable Leray–Hopf 延拓；弱强唯一性在每个正规前缀识别为原父解。CKN 的抛物一维零测结论用于 \(T_*\) 的时间切片。原父解在该切片之前的后向不正则点集是该延拓奇异集的子集，且由原父解的轴对称性旋转不变。离轴点会给一整条正长度圆轨道，故后向不正则点全在轴上。它们构成外部有界的闭集，其 \(z\) 坐标集 \(S\) 的一维测度为零。[CKN 原文](https://doi.org/10.1002/cpa.3160350604) · [Seregin 的轴对称正则截断构造](https://doi.org/10.1007/s00021-022-00667-6)

在后向速度有界的邻域可取更小圆柱，使空间导数至三阶也一致有界。具体地，在较大球内用空间截断分解规范化压力。近端由有界 \(u\) 和 Calderón–Zygmund 得到局部一致 \(L^3\) 压力界，远端分离核由全空间能量一致有界。故半径 \(R\) 的后向圆柱中 \(R^{-2}\int(|u|^3+|\pi|^{3/2})\to0\)，再用上述 \(\varepsilon\)-正则性。在正规紧空间边界上可有限覆盖，得到同一个晚段上所需的导数界。若 \(z_*\) 本身后向正则，则小球中 \(F,\nabla F\) 一致有界，与 (1.2) 矛盾。

给定任意外半径 \(h>0\)，在 \(z_*\) 两侧距离小于 \(h/2\) 选轴上正则点。取光滑空间权 \(0\le p\le1\)，为径向截断与轴向截断的乘积，支撑于 \(B_h(z_*)\)，在某个 \(B_\sigma(z_*)\) 上恒一。轴向过渡取在两处正则轴点的小开邻域，径向过渡离轴。所有截断导数的支撑处于一个固定晚段的正则区。靠轴的过渡带上，用横向分量在轴上为零及径向积分公式，得到 \(F,\Omega,\nabla\Omega\) 的一致界。径向过渡处 \(r\) 有正下界，直接除以 \(r\)。

## 2. 实际局部出生行与接收功

固定这样的 \(p\) 后，再在其正则晚段内选 \(a\)，并要求 \(a>T_*-\tau\)，其中 \(\tau>0\) 是事前物理滞后上界。选 \(k>\|F(a)\|_\infty\)、\(\ell\ge k\) 并严格超过过渡带上的 \(\sup_{a\le t<T_*}|F|\)。令 \(K\ge\ell\) 为任意固定接收阈值。沿用 \(H_\ell=(F^2-\ell^2)_+\) 和 \(S_b(v,s)\) 的实际同漂移齐次传播。由于 \(H_\ell=0\) 于 \(\partial_zp\) 的支撑，真实出生密度满足 \(\partial_z(pH_\ell)=p\,\partial_z H_\ell\)；互补 \(1-p\) 仍给原实际高源分区。

设 \(\mathcal L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}\)，\(\mathcal P=\partial_t+b\cdot\nabla-\nu\mathcal L_5\)。精确乘积式是
\[
\mathcal P(p\Omega)=\partial_z(p F^2)+C_p,\qquad
C_p=(b\cdot\nabla p-\nu\mathcal L_5p)\Omega
     -2\nu\nabla p\cdot\nabla\Omega-p_z F^2 .
\tag{2.1}
\]
\(C_p\) 只在固定正则过渡带上，\(\sup_t\|C_p(t)\|_2<\infty\)。\(\mathcal L_5p\) 在轴端有界。令 \(\Omega_{p,>\ell}\) 是对 \(\partial_z(pH_\ell)\) 从 \(a\) 起保留全部出生时刻的实际标签。由 (2.1) 及 Duhamel，
\[
\Omega_{p,>\ell}(v)=p\Omega(v)+E_p(v),\quad
E_p(v)=-S_b(v,a)(p\Omega(a))
       -\int_a^v S_b(v,s)C_p(s)\,ds-\Omega_{p,\le\ell}(v).
\tag{2.2}
\]
这里 \(\Omega_{p,\le\ell}\) 是 \(\partial_z(p\min(F^2,\ell^2))\) 的零初值标签。NS-152.1 的物理 \(L^2\) 能量直接适用于该密度，因为 \(|p\min(F^2,\ell^2)|^2\le\ell^2F^2\)。结合齐次 \(L^2\) 收缩，\(\sup_{a\le v<T_*}\|E_p(v)\|_2<\infty\)。所有标签在每个正规紧区间也由同一方程在自然五维 \(L^2\) 能量类中生成，故 \(r\Omega_{\rm label}\in L^2(d\bar x)\) 可用于原 Hodge 恢复。

设 \(q=\chi^2\) 是支撑于 \(p=1\) 内部的轴正则固定接收截断，和 \(1-p\) 的支撑有正间隙。令 \(U[G]=-\partial_z(-\mathcal L_5)^{-1}G\)。按 NS-145.2 的实际总涡量远场论证，
\[
\|U[(1-p)\Omega]\|_{L^\infty(\operatorname{supp}q)}
\le C_{p,q}\|b\|_2 .
\tag{2.3}
\]
此处允许乘积形状的 \(p\)。半平面核含 \((1-p)\rho^2\int_0^\pi\sin^2\theta\,(z-z')d^{-5}\,d\theta\)，其中 \(d\) 为五维表示中的点对距离。正间隙去掉近端奇性，轴端核为零；核的 \((\rho,z')\) 导数在有界区为 \(O(\rho)\)，无穷远为 \(O(\rho |(\rho,z')|^{-4})\)。因此导数在 \(d\rho dz'/\rho\) 下平方可积。用真实 \(\eta=r\Omega=(\operatorname{curl} b)^\theta\) 分部积分，得 (2.3)。这一步对真实总涡量使用物理能量。

NS-144 的三维核上界和 HLS 给 \(\|U[E_p]\|_6\le C\|E_p\|_2\)。由 NS-154.4R 的接收者估计，\(\int_a^{T_*}\|rF^2\|_{6/5}\,dv\le\int_a^{T_*}\|f\|_3\|F\|_2\,dv<\infty\)。又 \(\int_a^{T_*}N(v)\,dv<\infty\)。所以 (2.2)–(2.3) 把 \(U[\Omega_{p,>\ell}]\) 与实际总 \(U\) 在 \(qH_K\) 上的累积绝对差支付为固定有限量。同理，互补出生分区的高源全时间标签对内球的累积绝对功有限：将 (2.2) 用于 \(1-p\)，其过渡项为 \(-C_p\)，再用 (2.3) 和同一物理接收预算。

现在保留原查询
\[
Q(v)=\{a\le s<v:\ P_{k/2}(s,v)>\delta,\ v-s<\tau\},
\qquad\delta=\nu^2/(96\sqrt2) .
\]
记 \(\Omega_{p,Q}(v)=\int_{Q(v)}S_b(v,s)\partial_z(pH_\ell)(s)\,ds\)。因 \(a>T_*-\tau\)，所删仅为短耗散龄标签。由 \(|\partial_z(pH_\ell)|\le|\partial_z H_\ell|\)、NS-154 §6 及物理 \(L^1\) 收缩，该短龄标签的 \(L^1\) 至多 \(\nu/48\)，其接收绝对功按 v0.29 (2.2)–(2.3) 至多 \(P_c^q/6+O(1)\)。结合 v0.29 的真实总 \(U\) 局部余额、截断通量与振幅截帽成本，得到原查询的同源功
\[
\begin{split}
W_{p,Q}(qH_K)&=-\int_a^T\int U[\Omega_{p,Q}]\,qH_K r^2\,dA\,dv,\\
\frac{N_q(T)}3+\frac12P_c^q(a,T)-\mathfrak R_{p,q}(T)
&\le W_{p,Q}(qH_K)
\le\frac{N_q(T)}3+\frac56P_c^q(a,T)+\mathfrak R_{p,q}(T),\\
\mathfrak R_{p,q}(T)&\le C_0+C_1(P_c^q(a,T)/\nu)^{4/9}.
\end{split}
\tag{2.4}
\]
\(C_0,C_1\) 可依赖固定 \(p,q,a,k,\ell,K,T_*,\nu\) 和父解给出的物理预算及正则边界数据，独立正规终点。这里保留原全域 \(P_{k/2}\) 年龄，只将实际出生密度和接收者分别用物理权定位。

## 3. 同父不交窗口上的固定中心、同源到达和功

固定上述 \(p,a,k,\ell,K,\tau\)。在 \(p=1\) 的球内选任意足够小的终端球 \(B_R(z_*)\)（先于终点），使
\[
\sqrt{2/3}\,R^{3/2}\big(2\|\Omega(a)\|_2+
                       \sup_{a\le v<T_*}\|E_p(v)\|_2\big)\le\nu/36 .
\tag{3.1}
\]
取 \(q=\chi^2\) 支撑于 \(B_{R/4}(z_*)\)，在更小的同心球恒一。从 (1.2) 得 \(P_c^q(a,T)\to\infty\)。

在任一晚段 \([s,T]\) 若 \(\int_{B_R(z_*)}|\Omega(v)|\,d\bar x\le m=7\nu/72\)，用 v0.29 §3 的局部 Hardy、总涡量远场和真实局部余额。保留 v0.29 (1.3) 中的局部耗散，就有
\[
N_q(T)-N_q(s)+\tfrac14 P_c^q(s,T)
\le C_0+C_1(P_c^q(s,T)/\nu)^{4/9}.
\tag{3.2}
\]
其中 \(1/4=2-18m/\nu\)，端点 \(N_q(s)\) 对固定正规 \(s\) 有限。若从某个晚 \(s\) 起一直小质量，(3.2) 与局部耗散发散矛盾。因此任意晚都有球内总 \(\Omega\) 质量 \(>m\) 的终点。在该终点用原测试 \(\phi_T=1_{B_R}\operatorname{sgn}\Omega_{\rm new}^{(a)}(T)\)，其中 \(\Omega_{\rm new}^{(a)}=\Omega-S_b(\cdot,a)\Omega(a)\)。在 \(p=1\) 的球内，(2.2)、(3.1) 及
\[
\operatorname{sgn}(x-y)\,x\ge |x|-2|y|
\]
给有符号到达
\[
\langle\phi_T,\Omega_{p,Q}(T)\rangle_{d\bar x}>
   7\nu/72-\nu/36-\nu/48=7\nu/144 .
\tag{3.3}
\]
最后一项是同一 \(p\) 行的短龄绝对质量。

于是可以在同一父解归纳取 \(h_j,\tau_j\downarrow0\)，令 \(a_j>T_{j-1}\) 且 \(a_j>T_*-\tau_j\)，并使用该 \(p_j\) 的正则晚段。再取 \(k_j,\ell_j,K_j,R_j,q_j\)，保持任意预先指定的有限阈值比下界 \(\ell_j/k_j\ge m_j>1\)。对任意事先指定的 \(d_j>0\) 和 \(0<\epsilon_j<1/4\)，由 (1.2)、(2.4) 和 (3.3) 可取足够晚的 \(T_j<T_*\)，同时满足
\[
\boxed{\begin{split}
\langle\phi_{T_j},\Omega_{p_j,Q_j}(T_j)\rangle_{d\bar x}&>7\nu/144,\\
W_{p_j,Q_j}(q_jH_{K_j})&\ge (1/2-\epsilon_j)P_c^{q_j}(a_j,T_j),\\
P_c^{q_j}(a_j,T_j)&\ge d_j .
\end{split}}
\tag{3.4}
\]
\([a_j,T_j]\) 两两时间不交，出生支撑和接收球都收向同一个轴点。每个窗口保留实际旧漂移。这里的需求直接取原固定 cutoff 内的真实临界耗散，而非全窗 \(P_c\) 的预设统一比例。外出生半径 \(h_j\)、内球半径 \(R_j\) 和窗口长度的比较常数尚无统一界。

## 4. 原全窗比例的判据

固定正规 \(a\)，把 \(P_c(a,T)\) 的空间分布除以其总量，并投影到 \(z\) 轴，记为概率测度 \(\mu_T\)。由 §1 的外带绝对界和 (1.1)，该族在 \(T\uparrow T_*\) 时紧，所有弱极限支撑在 \(S\)。对 \(z\notin S\)，先取正则小轴段，在近轴用空间导数界，离轴用 (1.1)，给该段的有限绝对成本。改变固定 \(a\) 仅删有限前缀，两个正规化测度的总变差距离趋零。

对耗散项本身，有以下等价关系。至少一个弱极限有正原子，当且仅当存在 \(c>0\) 和一列趋零的预设半径，使每个半径固定后都能任意晚地取得耗散份额至少为 \(c\) 的球。若原子的中心为 \(z_*\)、质量为 \(c\)，正向对任何固定同心 cutoff \(q=1\) 于轴点附近成立，取份额下界 \(c/2\)：远离轴线的份额趋零，故 \(P_c^q/P_c\to\int q(0,z)d\mu(z)\ge c\) 沿该弱收敛子列。反向为每个收缩半径取一列晚终点，球中心由紧性可抽到 \(z_*\)；弱极限对每个含 \(z_*\) 的固定闭轴段至少保留该份额，再让闭轴段缩到一点。这一等价针对累计耗散份额，原 v0.29 的 \(N_q/P_c\) 还提供终端库存的另一种可能来源。

若存在这种原子，则可以在它的中心执行 §§1–3 的局部行构造。此时 v0.29 §3 的最后穿越论证同时给晚终点的大涡量质量与全窗正份额，(2.4) 将该全窗份额绑定到同一 \(p\) 行。CKN 的一维零测本身允许无原子的极限测度，例如零长度 Cantor 集可支持无原子概率测度。此处只是空间紧性所能推出结论的边界。

## 5. 交接与证据

(3.4) 给出同父、固定轴点、同一实际出生分区、同终端球和可逐窗指定的局部正功需求。它对径向的空间源归属和全时间互补行余量给出实际估计。当前接口需继续检验 \(h_j,R_j,T_j-a_j\) 的共同抛物尺度，以及局部 \(P_c^{q_j}\) 到实际全速度 AH 首达记录的定量下界。压力、输运、锚点通量以及 \(\sum\Xi^{-1}\) 保留为后续义务。若消费者明确需要全窗统一比例，则继续检验 §4 的原子或终端库存机制。

上文为手工解析，复算了 (2.1) 的符号、(3.2) 的吸收系数和 (3.3) 的常数，核对了 suitable 延拓、经典局部正则性及正则边界的实际用途。独立同行复核、形式验证及新颖性待查。在线 BRK 本轮复读 NS_INTERACTION_DEV_V01，契约 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；契约域为周期瞬时场，当前无已验收结果与消费者。全文空间实际历史结论在该形式域之外。
