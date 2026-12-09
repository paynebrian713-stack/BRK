# 原门的共同出生密度和接收前缀时间检验

2026-12-09（Asia/Shanghai），NS-01 / Ξ。基准 fb68125400ff769ab0952b2d8b0684d7b8c38dde。承接 [#354 跨滞后平方](../xi-paired-cross-lag-norm-and-overlap-20261209/README.md) 与 [#352 完整原窗](../xi-whole-window-source-pair-renewal-20261209/README.md)，并回读[并发文献复盘](../../ns-persistence-literature-retrospective-20261209.md) 关于共同出生密度的任务。固定原无外力、黏性一、全空间有限能量严格轴对称强父解及 \(\mathcal R_0\) 的同一接收、四端、物理传播、\(P_c\) 与所有正规前缀。以下给共同出生密度的一个真实时间估计，并将两份原门在该估计下相乘。连续推导待独立复核，BRK 在线连接会话终止，未刷新形式验收。

## 1. 用旋流方程给出生权一个物理时间平均

设 \(F=u^\theta/r\)，\(b=(b^r,b^z)\) 是真实子午速度，\(\Delta_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}\)。对固定的真实出生档 \(j\)，定义
\[
 w_j(r)=\left(\frac{M_jr}{1+M_jr}\right)^3,\qquad
 V_j(v)=\int w_j(r)F(v,r,z)^2\,dr\,dz .
\]
这里的 \(V_j\) 是出生端的加权旋流量，区别于 #310 的接收宽度 \(V(t,L)\)。设 \(D_{\angle}(v)=\int F^2\,d\mu\)，它是原物理旋流耗散的一部分。由 \(\chi_j^2\le8w_j\)、\(w_j\le\min(1,M_jr)\)，#354 的配对出生权满足
\[
 U_j(s)=\int\sum_I \frac{\ell^2+h}{S_I}\xi_I^2\,dr\,dh
 \ \le\ 8V_j(s),\qquad
 V_j(v)\le\min\{2D_c(v),\,M_jD_{\angle}(v)\}.
\tag{1}
\]
第一步用 #354 (2) 的 coarea。对 \(V_j\) 用实际旋流方程
\((\partial_v+b\cdot\nabla-\Delta_5)F=-2(b^r/r)F\)。相对于 \(dr\,dz\) 分部积分，利用 \(\partial_rb^r+\partial_z b^z=-b^r/r\)，得
\[
 \frac{dV_j}{dv}+2\int w_j|\nabla F|^2\,dr\,dz
 =\int F^2\left[w_j''-3(w_j/r)'
                 +(w_j'-5w_j/r)b^r\right]\,dr\,dz .
\tag{2}
\]
正规时段可先截断轴端和无穷远。内切除的二阶系数由 \(w_j=O(r^3)\) 给 \(O(M_j^3r)\) 支配，消失由 \(\int F^2 d\mu\) 可积。外切除用 \(w_j\) 有界、\(F^2\in L^1(dr\,dz\,dv)\) 及正规漂移界。原旋流方程见 [Hou，式 (2.1a)](https://users.cms.caltech.edu/~hou/papers/FoCM-Navier-Stokes-2022.pdf#page=7)。

写 \(x=M_jr>0\)。在 \(v\le s\in\mathcal I_j\) 的正规过去，跑动峰值保证 \(|b^r(v)|\le2M_j\)。于是 (2) 右端系数除以 \(M_j^2w_j\)，被
\[
 \frac{3(x-3)}{x(1+x)^2}
      +\frac{2}{x}\left(5-\frac{3}{1+x}\right)
 =\frac{-5+17x+10x^2}{x(1+x)^2}\le 17
\]
支配。负扩散权吸收了轴端最坏的 \(1/r\) 漂移成本，该界只用原峰值速度。取固定 \(0<h_0<c_0/4\)，\(\delta_j=h_0/M_j^2\)，其中 \(c_0\) 是 v0.50 (50.1) 的邻档取得时间下界常数。在 \(W=[b_0,T]\) 内，对 \(s\in W\cap\mathcal I_j\) 且 \(s-\delta_j\ge b_0\)，(2) 从每个真实过去时刻推进至 \(s\)，再平均得到
\[
 U_j(s)\le \frac{8e^{17h_0}}{\delta_j}\int_{s-\delta_j}^{s} V_j(v)\,dv .
\tag{3}
\]
此处 \(F\) 与 \(V_j\) 全程来自同一个父解。早于出生档的这段过去仍用同一个固定径向权 \(w_j\)。[v0.50，实际峰值时间](../xi-v050-age-cut-removal-and-peak-band-budget-20261130.md)

## 2. 把接收前缀与原 \(H\) 门合成一个共同时间交集

记 \(q=(t,\rho,h',J)\) 为实际接收区间，沿用 #354 的 \(d\Lambda(q)\) 及 \(\Psi(\sqrt{t-s},\rho,J)\)。在 \(t\in\mathcal I_n,\ n-j\ge J_0\) 定义
\[
\begin{split}
 d_{0,j}(t)&=\max(c_b M_j^{-2},\,t-t_{j+1}),\\
 \tau_j(q)&=\min\left\{A_{\rm rec}2^{n-j}\sqrt{B_n Q_n(t)},\
          M_j\rho\,\left(\frac{\Gamma_* g_J}{m_a L_{\rm cut}}\right)^2\right\},\\
 E_j(q)&=W\cap\mathcal I_j\cap[b_0+\delta_j,T]\cap
                (t-\tau_j(q),\,t-d_{0,j}(t)],\\
 b_j(q)&=\Psi(\sqrt{d_{0,j}(t)},\rho,J).
\end{split}
\tag{4}
\]
其余接收档取空。这里 \(Q_n(t)=\int_{\mathcal I_n\cap[a,t]} N(v)dv\) 与 \(B_n=Q_n(T_*)\) 是同父原前缀与全档质量，随窗不重置。第一项来自原 \(\eta\)，第二项来自原 \(H>L_{\rm cut}\)，因为 \(g_I\le\Gamma_*\) 且 \(\sup_r\chi_j^2(r)/r=M_j\)。更窄的原条件只缩小实际读数。按组 \(i\) 若对 \(t-s\) 和 \(\rho\) 另有范围，令 \(E_{j,i}(q)\) 为 (4) 与该组的交集，下限 \(d_{0,j}\) 也可换成该组更高的滞后下限。只把这些区间当非负上界，原 \(\Delta_I\) 保留它自己的 \(\eta\)、\(g_I\) 与共同终端。[#287，式 (2)–(4)](../xi-receiver-prefix-and-curvature-20261206/README.md) · [#354，式 (6)](../xi-paired-cross-lag-norm-and-overlap-20261209/README.md)

对任一选中的整对族，可再分作原滞后与半径组；假设实际选中项由一组上述必要时间范围覆盖。用一项 \(b_j(q)\) 支配同一出生 \(s\) 对该接收的所有分组总量，因为实际 \((s,I,q)\) 只进入一组。令 \(L_j(s)=\int b_j(q)\mathbf1_{s\in E_j(q)}\,d\Lambda(q)\)，缩小的接收族只在对应范围取积分。由 #354 (1)–(3)，同档平方和跨档内积的绝对合计至多 \(C\sum_j\int U_j(s)L_j(s)^2ds\)。用 (3) 并交换 \(s,v\)，所得同一份出生预算为
\[
 \boxed{\quad
 \sum_{i,k} |\langle Y_i,Y_k\rangle|
 \le C\sum_j\int_W V_j(v)\,\mathfrak L_j(v)\,dv,\qquad
 \mathfrak L_j(v)=\frac1{\delta_j}\int_v^{v+\delta_j}L_j(s)^2\,ds .
 \quad}
\tag{5}
\]
在 \(E_j\) 外延零。展开平方，\(\mathfrak L_j(v)\) 恰为
\[
 \iint b_j(q)b_j(q')\,
 \frac{|[v,v+\delta_j]\cap E_j(q)\cap E_j(q')|}{\delta_j}
 \,d\Lambda(q)\,d\Lambda(q') .
\tag{6}
\]
若只查两个组，在被积式用相应 \(E_{j,i},E_{j,k}\) 和各自的核上界。相同接收组的对角项也使用这个交集，无需为后续交叉项再支付一份 \(X\)。如要结合 #354 的近门槛径向小性，可对同一积分独立用其共用半径估计，并取小。

\(V_j\) 在 (5) 中只取 \(v\) 属于出生档的向过去 \(\delta_j\) 扩张且仍在 \(W\) 的位置。连续达到 \(M_j,2M_j\) 的实际时间差至少 \(c_0/M_j^2\)，故后档向过去扩张只会碰到它的直接前档，扩张重叠至多二。由 (1)，若所有相关 \(\sqrt{\mathfrak L_j(v)}\) 都被 \(\epsilon/C_1\) 控制，(5) 可给 \(\epsilon^2 P_c(W)\)，常数 \(C_1\) 固定后不随窗变化。这一充分条件以移动平方平均验收，允许很高的瞬时读数出现在很短的共同出生时段。

## 3. 定量支付刚打开的接收门，并正确处理窗左端

由 (6) 或 Minkowski，
\[
 \sqrt{\mathfrak L_j(v)}
 \le \int b_j(q)
    \sqrt{\frac{|[v,v+\delta_j]\cap E_j(q)|}{\delta_j}}\ d\Lambda(q).
\tag{7}
\]
令 \(L_j^{\rm tot}(W)=\int b_j(q)\mathbf1_{\{\tau_j(q)>d_{0,j}(t),\ n-j\ge J_0\}}d\Lambda\)。若所选整对只来自
\[
 0<\tau_j(q)-d_{0,j}(t)
 \le \frac{\epsilon^2\,\delta_j}{C_1^2(1+L_j^{\rm tot}(W))^2},
\tag{8}
\]
则 (7) 满足前述阈值。窗内已留足出生缓冲的这一组，绝对 Gram 和至多 \(\epsilon^2 P_c(W)\)，有符号净功至多 \(2\epsilon P_c(W)\)。在 #354 已剩核心上可照此取补集，所有费用从原系数中只扣一次。(8) 控制的是原门联合打开后可用的出生时间长度，适用于接收变差或档前缀读数较大、只有很短出生时段可用的情形。也可直接用 (7) 检查更宽的一族，而不采用逐接收的充分阈值 (8)。

对 \(s-b_0<\delta_j\) 的边界出生，(3) 不借用窗外 \(P_c\)。固定正规 \(b_0\)，这些出生档的 \(M_j\) 有固定上界：选任一 \(b^\sharp\in(b_0,T_*)\)，充分大的 \(j\) 有 \(\delta_j<b^\sharp-b_0\)，则满足边界条件的 \(s\) 本就在 \(b^\sharp\) 之前。余下档数有限。#308 (1) 用 \(D_j^*(s)\le M_j\int r|G_0(s)|d\mu\le CM_jD_\theta(s)\)、原最短滞后和有限物理耗散，给此部分完整四端绝对功一个独立于 \(T\) 的 \(C_{b_0}\)。这个常数不在不同窗之间设为相同。在 #352 反证抽取中，固定 \(b_0\) 后原超额仍无上界，因而先要求 \(K+C_{b_0}\)，删去左边界以后仍保留任意预设的 \(K\)。无需把窗外的出生平均加进该窗预算。[#308，固定出生档及绝对密度](../xi-fresh-signed-work-windows-20261208/README.md) · [#352，可预设超额](../xi-whole-window-source-pair-renewal-20261209/README.md)

## 4. 深入打开的门是否已经能付清

有限模型可检验 (7) 的推力。取 \(M_j=2^j\)，\(t_j=T_*-L4^{-j}\)，固定 \(g\ge J_0\)，在几何晚档内令 \(N=K_0\)。接收区间取 \(\rho\asymp |J|\asymp M_{j+g}^{-1}\) 和 \(g_J\) 为固定正值，选加权接收计数使 \(A=2K_0 M_{j+g}\)。这保留原前缀 \(Q_n\) 线性累积、接收变差和宽度的关系。取 \(L\) 足够大兑现最短滞后，以 \(t\) 在 \(n=j+g\) 的中段、\(s\) 在 \(j\) 中段为例，实际时差为 \(O(L M_j^{-2})\)。第一门的 \(\tau\) 为 \(K_0 2^{-g}L M_j^{-2}\) 量级。固定 \(g\) 后取足够大 \(K_0\)，它可覆盖整段出生中部。取 \(r\asymp M_j^{-1}\)、\(g_I\) 为不超过 \(\Gamma_*\) 的固定正值，第二门允许的时差为常量级 \(2^{-g}\)，晚档上远大于 \(M_j^{-2}\)。该模型在 \([v,v+\delta_j]\) 的大部分乃至全部保留共同出生，且该档对 \(L_j(s)\) 的贡献为 \(K_0 4^{-g}\) 量级，可使 (7) 的充分上界严格超过任意指定小阈值。几何晚尾的 \(\int A\) 和 \(\int N^2\) 仍趋零。该模型检查的是联合原门和时间平均的**非负上界**，未实现真实 NS 父解或正净功。


在一个精确的归一化检查中，取 \(g=3,L=16,K_0=64\)，把 \(c_b,A_{\rm rec},m_a,L_{\rm cut},g_I,g_J,\Gamma_*\) 置一。取出生档第 \(1/4\) 至第 \(1/2\) 段、接收档第 \(1/2\) 至第 \(3/4\) 段。两门在 \(M_j\ge2^5\) 时覆盖整块，测试的单档接收包络至少为 \(6K_0/(4^g\,(825/64))\) 。这里的 \(825/64\) 是 \(M_j^2(t-s)\) 的上界。此例用固定 \(K_0\) 见证随观测时刻趋晚不衰减；同一推导允许先增大 \(K_0\) 再开始晚尾。

**实质进展。** (3) 是从真实旋流方程得到的共同出生时间平均。结合两份原门，(5)–(7) 同时计量对角和交叉，(8) 付掉一类只在极短时间内允许出生的核心接收，并保持原固定 \(K\) 的反证义务。全量预算尚未封闭，尤其是 (6) 中两门都深开、共同出生覆盖一个峰值时间单位的窗口。下一项应对这批实际整对查原 \(\Delta_I\) 的同向强度与对齐缺口，或给出新的动力学约束排斥这一尺度的接收量。仅再用 \(Q_n,B_n\) 或有限物理尾量放宽正包络，无法给这部分统一小系数。原续解连接和同族 Hall 仍开放。

有限复算覆盖 28,560 组有理权与漂移系数、331,776 组原高权截止、135,200 组共用时间平方展开及 44,282 组扩档重叠检查。它们复算有限关系；连续积分与正则前缀论证仍为解析推导。
