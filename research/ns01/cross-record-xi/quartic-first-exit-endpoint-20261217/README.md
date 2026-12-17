# 径向首次离开后的有符号接收与分段外伸

2026-12-17，NS-01。基准 4cab0b45c100817f45fe990d354c43c89d5df31e。固定同一条黏性为一、全空间无外力、有限能量的光滑轴对称强解，初值属 \(H^k,\ k\ge3\)。取正规截点 \(a\)、有限候选终点 \(T_*>a\) 及非零旋流分支的完整正规前缀。采用 [#419 式 (1)–(10) 的传播和出生振幅](../quartic-low-birth-radial-clock-20261217/README.md)、[#418 的实际高旋流接收](../quartic-high-swirl-receiver-20261217/README.md) 和 [#416 留存的出生时间带](../quartic-chronological-reuse-20261216/README.md)。同父解的原有符号源–接收公式见 [Shahmurov v1，§6](https://arxiv.org/html/2610.24142v1#S6)。

本轮解决 #419 留下的一个完整分支。在该稿的出生振幅范围内，即使中途越过任意多层环带，只要扩散终点与出生点的半径比未超过下文随出生变晚而增大的阈值，这些路径对全前缀的贡献也可以用已有耗散控制。对终点半径比更大的路径，还可检验向外位移和径向应变是否出现在相应的时段。

## 1. 同一终端上的首次离开

令 \(d\mu=r\,dr\,dz,\ f=u^\theta,\ w=f^2,\ U=u^r/r,\ b=u^r e_r+u^z e_z\)，\(S(T)=\log((T_*-a)/(T_*-T))\)。在接收时刻 \(v\)，用 #418 的次概率 \(d\pi_A=\rho_A(v)\,d\mu\)，记 \(j_A(v)=\int \rho^{-2}\,d\pi_A(\rho,z_0)\)，\(\mathcal J_A(T)=\int_a^T j_A(v)\,dv\)。\(\rho\) 是物理接收环半径。出生于 \((s,x)\) 的原三维扩散漂移为 \(b\)，扩散系数为 \(\sqrt2\)。其径向坐标记为 \(R_t\)，出生半径 \(r=R_s>0\)，定义
\[
 I=\int_s^v U(t,X_t)\,dt,\qquad Q=\int_s^v R_t^{-2}\,dt,\qquad \ell=\log(R_v/r).
\]
\(R_v\) 是计算终端 Hodge 势的位置，其与 \(\rho\) 的关系仍由原空间核决定。

设 \(p_v(s)=S_b(v,s)^{*,5}\partial_z(-L_5)^{-1}(\rho_A(v)/r^2)\)，\(k_v(s)=r p_v(s)\)，其中 \(L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}\)。#419 已在正则前缀上给出
\[
 p_v(s,x)=r^{-1}\mathbb E_{s,x}[e^{I-Q}k_v(v,X_v)],\qquad
 M_q=\exp\{q(I-\ell)-q^2Q\}.
 \tag{1}
\]
以 \(T_q\) 记由正局部鞅 \(M_q\) 给出的最小次马尔可夫传播，等价于在离轴有界区域上以漂移 \(b-2qe_r/r\) 作 Dirichlet 穷竭。用 \(\mathbb E^1\) 表示 \(q=1\) 的过程，墓地上的函数取零。依 \(e^{I-Q}=e^\ell M_1\)，对任何 \(W>0\)、\(M\ge1\)，在 \(\sigma=\inf\{t\ge s:|\log(R_t/r)|\ge W\}\) 有
\[
 p_v^{\rm exit,\le M}(s,x)=\frac{1}{r^2}\mathbb E^1_{s,x}
 \left[\mathbf1_{\{\sigma\le v,\ X_\sigma\ {\rm alive}\}}
 T_1(\sigma,v)\big[\mathbf1_{\{R'\le Mr\}}\,R' k_v(v,\cdot)\big](X_\sigma)\right].
 \tag{2}
\]
\(R'\) 是终端函数的半径变量。先于有界穷竭域证明强 Markov 分解，再对正负部分分别放宽域；正则紧前缀上的原指数权由 \(\exp(\int_s^v\|U\|_\infty)\) 控制，终端可先截断。门内的 \(r\) 始终是原出生半径。式 (2) 保留符号；若再标记整段的 \(I,Q\) 等，直接用 (1) 插入标记后作正包络估计。这样也包含离开后回返多次的历史。

## 2. 终端半径截断与出生侧的径向估计

**单个接收环。** 以 \(g_{\rho,z_0}(R',z)\) 表示该环在 \(k_v(v)\) 中的核，以 \(G_v=\int |g_{\rho,z_0}|\,d\pi_A\) 作包络。单位环附近的角平均至多为二维子午面距离的倒数，远处为三维距离的负三次幂；缩放因子为 \(\rho^{-3}\)。因此 \(1<p<2\) 时 \(\|g_{\rho,z_0}\|_p\le C_p\rho^{3/p-3}\)，所有范数采用物理测度。在终端径向截断前后可分别得到
\[
 \|G_v\|_{3/2}\le C\sqrt{j_A(v)},\qquad
 \|\mathbf1_{\{R'\le d_0\}}G_v\|_{6/5}\le C d_0^{1/2}\sqrt{j_A(v)}.
 \tag{3}
\]
为核对第二个界，若 \(\rho\le2d_0\)，单环 \(L^{6/5}\) 全范数至多 \(C\rho^{-1/2}\le C d_0^{1/2}/\rho\)。若 \(\rho>2d_0\)，五维一阶 Newton 核给 \(|g_{\rho,z_0}|\le C R'[\rho^2+(z-z_0)^2]^{-2}\)。在 \(R'\le d_0\) 上 \(L^p\) 范数至多 \(C d_0^{1+2/p}\rho^{1/p-4}\)，代入 \(p=6/5\) 即得同一个界。最后用 Minkowski 及 \(\int\rho^{-1}d\pi_A\le\sqrt{j_A(v)}\)。参见 [已有单环势的公式](../quartic-physical-entrance-dissipation-20261214/README.md)。

**出生环带。** 令 \(D/2\le v-s\le D\)。若 \(B\le\sqrt D\)，对三维轴对称 \(H^1\) 函数有
\[
 \|\mathbf1_{\{B<r<2B\}}u/r\|_2^2
 \le C\left[(1+\log(\sqrt D/B))\|\partial_r u\|_2^2 +D^{-1}\|u\|_2^2\right].
 \tag{4}
\]
对固定 \(z\)，在 \(y=\log r\) 变量中，将 \(B<r<2B\) 的值和 \(2\sqrt D<r'<4\sqrt D\) 的值比较。基本定理与 Cauchy–Schwarz 给增量平方上界 \(\log(r'/r)\int_r^{r'}|\partial_\xi u|^2\xi\,d\xi\)。以 \(r'dr'\) 的归一化测度平均参照值，再以 \(dr/r\) 积分出生环带，其对数长度为 \(\log2\)。随后沿 \(z\) 积分得 (4)，一般函数用稠密性。参照环带质量与 \(D\) 同阶。这里只用实际径向梯度和 \(L^2\) 量，无须在任一环带边缘另给零迹。

**整壳估计。** 取 \(q\in\{-1,1\}\)，或在固定中间时刻 \(\tau=v-D/4\) 前后分别取 \(q_1,q_2\in\{-1,1\}\)。以 \(M_*\) 表示相应指数鞅，分段时取两段正局部鞅因子的积。对应的无势比较传播记为 \(T_{q_1,q_2}=T_{q_1}(s,\tau)T_{q_2}(\tau,v)\)。取任意可测路径子集，在其上有 \(R_v\le Mr,\ e^{I-Q}\le L M_*\)，其中 \(M\ge1,\ L\ge0\) 是该壳一致的数。实际受选 \(p_v^{\rm sub}\) 满足
\[
 \boxed{\ 
 \|p_v^{\rm sub}\|_{L^2_{s,\mu}(D/2\le v-s\le D)}
 \le C L(1+\log M)D^{-1/4}\sqrt{j_A(v)} .\ }
 \tag{5}
\]
同样成立于路径积分与单环核先取绝对值的上包络。允许再缩小出生集或在时间壳中截取。

证明时取出生环带 \(B<r<2B\)。由 (1)，\(|p_v^{\rm sub}|\le Lr^{-1}u_B(s)\)，其中 \(u_B=T_{q_1,q_2}(G_v\mathbf1_{\{R'\le2MB\}})\)，单个 \(q\) 取两段相同。离轴有界域上漂移在物理三维测度下无散。终端到 \(\tau\) 的三维 Nash 平滑为 \(L^p\to L^2\)，因子 \(C D^{-\frac32(1/p-1/2)}\)；在 \(\tau\) 之前积分 Dirichlet 梯度能量，同时有 \(L^2\) 收缩。零延拓及穷竭给统一常数，可以先在有限域上实施全部下列估计再用 Fatou。此处 \(\tau\) 由 \(v,D\) 决定，在同一年龄壳内对不同出生 \(s\) 固定。[无散漂移的 Nash 原理](https://mathweb.ucsd.edu/~zlatos/Papers/div-free-drifts_7.pdf#page=2)

写 \(y=B/\sqrt D\)。在 \(y\le1\) 处，将 (3) 的两个指数分别用于 (4)，对出生时刻积分。由 \(L^{3/2}\) 得 \(D^{-1/4}\sqrt{j_A}\)，由 \(L^{6/5}\) 得 \(D^{-1/2}(2MB)^{1/2}\sqrt{j_A}\)，两者均再乘 \(CL\sqrt{1+\log(1/y)}\)。在 \(y\ge1\) 处直接用 \(1/r\le1/B\)、\(L^{3/2}\) 平滑与壳长至多 \(D\)，得到 \(CLD^{-1/4}y^{-1}\sqrt{j_A}\)。在 \(B=2^k\sqrt D,\ k\in\mathbb Z\) 的不交环带上加平方。大半径侧为可和几何级数，小半径侧使用
\[
 \sum_{j\ge0}(1+j)\min(1,M2^{-j})\le C(1+\log M)^2 .
 \tag{6}
\]
在 \(\lceil\log_2 M\rceil\) 分段，前段是等差和，尾部是一次加权几何和。这证明 (5)。若壳只取 \(s\ge a\) 且非空，则 \(\tau\ge a\)。

## 3. 已付路径与真正剩余的外伸

沿用 \(h_m=(T_*-a)4^{-m},\ t_m=T_*-h_m,\ I_m=[t_m,t_{m+1})\)。给 \(s\in I_m,\ s<v\) 唯一指定 \(D=2^{-i}h_m,\ D/2<v-s\le D,\ i\ge0\)，取上节的 \(\tau=v-D/4\)。在 \([s,\tau],[\tau,v]\) 上分别计算实际 \(\ell_j=\log(R_{\rm end}/R_{\rm start})\) 及 \(I_j=\int U(t,X_t)dt\)。写
\[
 A_2=(\ell_1-I_1)_++(\ell_2-I_2)_+,\qquad
 M_m=\frac{e^{\kappa_m}}{1+\kappa_m}\quad(\kappa_m\ge0).
\]
\(A_2\) 记录在各自时段中，对数外伸超出该段径向漂移积分的正差。以下任一类都能取得 \(C e^{\kappa_m}D^{-1/4}\sqrt{j_A(v)}\) 的壳上界，

1. \(\ell\le\log M_m\)，或 \(\ell\le1\)。
2. \(\ell>1\) 且 \(\ell-2A_2+2\log(2+\ell)\le\kappa_m\)。
3. #419 式 (1) 中的 \(H\le\kappa_m\)，沿用其原估计。

第一类用 \(q=1\) 与 \(e^{I-Q}=e^\ell M_1\)。对 \(R_v/r\le M_m\)，(5) 的代价是 \(M_m(1+\log M_m)\le e^{\kappa_m}\)。\(\ell\le1\) 可用固定 \(M=e\)。这适用于 (2) 的所有首次离开和后续回返，也包含一直留在环带内的路径。

第二类利用每段的两条精确等式 \(e^{I_j-Q_j}=e^{\ell_j}M_{1,j}=e^{2I_j-\ell_j}M_{-1,j}\)。四种固定符号对的最小对数系数等于 \(\ell-2A_2\)。在点态取最小后，以四种固定传播的正和作上界，各自均适用 (5)。对 \(2^k\le\ell<2^{k+1},\ k\ge0\)，取 \(M=\exp(2^{k+1}),\ L=e^{\kappa_m}(2+2^k)^{-2}\)，费用至多 \(C e^{\kappa_m}2^{-k}D^{-1/4}\sqrt{j_A(v)}\)。各层可和。计费单位始终是同一壳原来的接收矩。四个比较传播各自的切换时刻预先固定；随机的首次离开只用于原有符号式 (2)。

并集采用不交归类。#419 式 (1a) 的终点条件 \(\ell\le\kappa_m/2\) 在充分晚的 \(m\) 全部进入第一类，已经无需整段的径向跨度条件。特别是其式 (11) 的整个“终点未大幅增加而 \(I/Q\to2\)”分支已可结算。

## 4. 全前缀、剩余预算与下一项

写 \(E=\int |u(a)|^2d\mu\)，令 \(b_m=E^{-1}\int_{I_m}\|\partial_z f\|_2^2ds\)，\(d_m=(2^{-m}+\sum_{k\ge m}b_k)/2\)。取与 #419 相同的 \(\kappa_m=\frac18\log(1/d_m)\)、\(a_m=d_m^{-1/4}\)，故 \(\kappa_m\to\infty\)。考虑出生在
\[
 \mathcal D_m=\{E\sqrt{h_m}\,w(s,x)\le(1+m)a_m\}
\]
的留存新高幅源，或此域的任意可测子集。这里“新高幅”指 #416 的 \(F^2=(f/r)^2>L_n\) 和出生起点，\(\mathcal D_m\) 约束的是物理旋流 \(w\)。保留 #416 的原指标和 #418 的同一真实终端。以 \(C_{\rm sel}\) 表示第 3 节并集的实际带符号功，令
\[
 B(T)=\sum_{m:t_m<T} e^{2\kappa_m}\sqrt{h_m}
 \int_{I_m\cap[a,T]}\!\int_{\mathcal D_m} w|\partial_z f|^2\,d\mu ds .
\]
用实际出生梯度 \(-2f\partial_z f\) 配对 (5)。接收在 \(I_n,\ n\ge m+2\) 时，\(3h_m/16\le v-s\le h_m\)，积分 \(\sqrt{j_A}\) 后每对块给 \(C2^{-(n-m)}\sqrt{B_m j_n}\)，其中 \(j_n=\int_{I_n\cap[a,T]}j_A\)。在 \(n=m,m+1\) 的每个壳，Fubini 给同一出生可被读取的接收时段长度至多 \(D\)，取平方根再乘 (5) 的 \(D^{-1/4}\) 得可和的 \(D^{1/4}\)。离散卷积和物理能量尾给
\[
 |C_{\rm sel}(T)|\le C\sqrt{B(T)\mathcal J_A(T)},\qquad B(T)=o(1+S(T)).
 \tag{7}
\]
后一式来自 \(\sum b_m/\sqrt{d_m}<\infty\)，详见 #419 式 (9)。出生门随整条同父的耗散尾选取，是事后估计。若实际块满足 \(\sqrt{h_m}\sup_{I_m}\int w^2d\mu=O(1+m)\)，则每个固定 \(L\) 的 \(w\le L\int w^2d\mu/E\) 在晚期全部进入该门。一般情形只取显示的 \(\mathcal D_m\)。

当 \(\mathcal J_A=O(S)\)，(7) 给出所选路径总功 \(o(S)\)。一般情形可取 \(\varepsilon(T)=C\sqrt{B(T)/(1+S(T))}\to0\)，从 (7) 得 \(|C_{\rm sel}|\le\varepsilon(T)(1+S+\mathcal J_A)\)。角向分量满足 \(d_\angle+(1-\theta)j_A\ge j_A\)，仅在同一原负项划回 \(\varepsilon(T)j_A\)。其余路径沿用带符号的终端叠加，轴向耗散只扣一次。由 #416–419，若 \(T_*\) 为首次奇异时刻，剩余留存功 \(C_{\rm rest}\) 必须满足
\[
 \limsup_{T\uparrow T_*}
 \frac{C_{\rm rest}(T)-\int_a^T[d+J_A-\varepsilon(T)j_A]\,dt}{S(T)}
 \ \ge\ \tfrac18 .
 \tag{8}
\]
同一常数适用于 #418 的参数族，沿用其整前缀校准与同一批报告。这一步传递斜率判据。对一般 \(\mathcal J_A/S\)，不从 (7) 报告无条件的 \(o(S)\) 绝对功。

在 \(\mathcal D_m\) 内，余下路径必须同时满足 #419 的 \(H>\kappa_m\) 和
\[
 \ell>\max(1,\kappa_m-\log(1+\kappa_m)),\qquad
 2A_2<\ell-\kappa_m+2\log(2+\ell).
 \tag{9}
\]
因 \(A_2\ge(\ell-I)_+\)，有 \(2I>\ell+\kappa_m-2\log(2+\ell)\)，从而晚出生余项上 \(\liminf I/\ell\ge1/2\)。分段条件还检出整段总量漏掉的情形。例如取形式数据 \(\ell=x,\ Q=x,\ I=2x,\ \ell_1=x,\ell_2=0\)。将应变全放在第二段给 \(A_2=x\)，充分大的 \(x\) 进入已付类；将同一应变全放在第一段给 \(A_2=0\)，该检验允许其保留（例如固定 \(\kappa_m\) 取 \(x\) 足够大）。这是两个读数的区分例，只涉及标量。

就 \(1/8\) 目标，本轮消去一个先前完整开放的带权路径分支，并得到 (9) 的时间顺序限制。大幅外伸且应变时序合适的路径、超出出生门的部分依然可能承载所需的正功。下一项在 (9) 上分开 \(R_v\) 和物理接收半径 \(\rho\)，先检验 \(R_v\ge2\rho\) 的离环 Hodge 核在同一实际接收分布上的有符号配对与原黏性支出，保留其余终端环。证明尚未推出严格低于 \(1/8\)、单一物理源必须更换、原 \(\Xi\) 的 \(P_c/256+C\)、续解桥或同族 Hall。

连续估计为会话内解析推导，仍待外部独立复核。[一维引理的形式证明](endpoint_trace.lean) · [验收范围与复算](verification.md)
