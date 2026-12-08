# 实际区间宽度与原接收门的整窗上界

2026-12-08（Asia/Shanghai），NS-01。推导基准 main 7b891093a7ac7979d8cebb504f85ae588b879bbe。承接 [#295 的原余项](../xi-paired-level-interval-sign-20261206/README.md)、[#287 的接收前缀](../xi-receiver-prefix-and-curvature-20261206/README.md) 和 [#308 的同父新生窗](../xi-fresh-signed-work-windows-20261208/README.md)。

## 1. 对原剩余整对先按宽度取小

沿用同一三维全空间、黏性一、无外力、有限能量、环量有界的严格轴对称强父解及其正规前缀。记 \(F=u^\theta/r\)、\(H_q=(F^2-q^2)_+\)、\(G_q=\partial_z H_q\)、\(d\mu=r\,dr\,dz\)。出生阈值为 \(\ell\)，接收阈值为 \(k\)。设 \(s\in\mathcal I_j\)，\(d=t-s\)。保留 #295 原来的 \(B,\eta_t(s),h_\delta(t)\)、实际传播 \(T_{s,t}\) 和完整四端净功 \(\mathcal Q_E(I,J)\)。这里 \(I,J\) 分别是对应正水平的出生、接收轴向区间。对每对冻结 #295 的共同实际终端 \(D_J\mathbf1_E\)。任何额外掩码也以完整的 \((I,J)\) 为单位。

定义出生和接收的截断宽度积分
\[
\begin{split}
 S_j(s)&=2\int_0^\infty\chi_j(r)r\,dr\int_0^\infty
       \sum_I\min(1,M_j|I|)\,dh, \qquad
       \chi_j(r)=\min(1,M_j^2r^2),\\
 V(t,L)&=2\mathbf1_B(t)\int_0^{h_\delta(t)}\rho^2\,d\rho
       \int_0^\infty\sum_J\min(1,|J|/L)\,dh',\qquad L>0 .
\end{split}
\tag{1}
\]
每个区间都取其自身宽度。用 \(A_{\rm in}=\mathbf1_B\int_{r<h_\delta}r|G_k|\,d\mu\) 和 \(N_{\rm in}=\mathbf1_B\int_{r<h_\delta}rH_k\,d\mu\) 表示同一接收内区的未截断变差和质量。由一维 coarea 和 layer cake，
\[
\begin{split}
 S_j(s)&\le C D_j^*(s),
 \quad D_j^*=\min\!\left(D_c,M_j\int r|G_0|\,d\mu\right),
 &S_j(s)&\le 2M_j\int\chi_jH_\ell\,d\mu,\\
 V(t,L)&\le \min\!\left(A_{\rm in}(t),2N_{\rm in}(t)/L\right).
\end{split}
\tag{2}
\]
第一行使用 \(\chi_j\le 1\wedge M_j r\) 和 \(\int |G_\ell|d\mu\le\int |G_0|d\mu\le C D_c\)，最后一个界由 \(2r|F||\partial_z F|\) 的 Cauchy–Schwarz 得到。第二行分别按两端之和及区间长度求积，包含无限可数区间的单调极限。

#295 (8) 在每个整对上给
\[
 |\mathcal Q_E(I,J)|\le C
 \frac{g_Ig_J}{m_a\sqrt d}\chi_j(r)\sqrt{\rho/r}
 \min(1,M_j|I|)\min(1,|J|/\sqrt d).
\]
其中先在冻结的共同 \(E\) 上作同一个接收差，再在对应的共同终端上作出生差。两份区间测度相乘后，\(g_I,g_J,m_a\) 消去，\(\sqrt{r\rho}\sqrt{\rho/r}=\rho\)。将非负整对掩码放宽至原接收内区，对其余区间积分。于是在任意固定 \(s,t\) 上，#295 余项整对的绝对积分密度 \(a_{\mathfrak R}\) 满足
\[
 \boxed{\quad a_{\mathfrak R}(s,t)
 \le C\,\eta_t(s) S_j(s)\frac{V(t,\sqrt d)}{\sqrt d}.\quad}
\tag{3}
\]
同一式适用于在原余项内继续限制任意可测整对集合。若只按单个端点筛选，就需重新证明端点差。(3) 同时恢复原掩码上的质量支 \(N_{\rm in}/d\) 与 #308 的变差支 \(A_{\rm in}/\sqrt d\)。收益来自在每个 \(J\) 上先做截断。

## 2. 用原档前缀检验整窗预算

设 \(W=[b,T]\)，记 \(\mathcal R(W)\) 为两个时间端均在 \(W\) 的原带符号余项，\(P_c(W)=P_c(b,T)\)。沿用 #287 的全读数
\[
 N(t)=\int r H_k(t)\,d\mu,\qquad
 Q_n(t)=\int_{\mathcal I_n\cap[a,t]}N(v)\,dv,\qquad B_n=Q_n(T_*) .
\]
\(B_n,Q_n\) 取自完整同父历史，\(W\) 内没有重置；\(N_{\rm in}\) 只出现在估计的被积量。令
\[
\begin{split}
 d_{jn}(t)&=\max(c_b M_j^{-2},\, t-t_{j+1}),\qquad g=n-j,\\
 U_{jn}&=\{t\in B\cap \mathcal I_n:
            d_{jn}(t)^2<A_{\rm rec}^2 4^g B_n Q_n(t)\},\\
 L_j(W;\tau)&=\sum_{n\ge j+J_0}
       \int_{W\cap U_{jn}\cap\{d_{jn}(t)<\tau\}}
         \frac{V(t,\sqrt{d_{jn}(t)})}{\sqrt{d_{jn}(t)}}\,dt,\\
 S_j(W)&=\int_{W\cap\mathcal I_j}S_j(s)\,ds .
\end{split}
\tag{4}
\]
\(\tau=\infty\) 表示没有额外滞后上限。原门内 \(d_{jn}(t)\le d\) 且 \(t\in U_{jn}\)，而 \(V(t,\sqrt d)/\sqrt d\) 随 \(d\) 非增。因此 \(\mathcal R(W;\,d<\tau)\) 对应整对的绝对积分至多 \(C\sum_j S_j(W)L_j(W;\tau)\)。保留逐出生的 \(\eta_t(s)\) 和实际 \(d\) 可得到更精细的上界；(4) 给出同一出生档共用的充分检验。

固定 (3) 的常数，取新的常数 \(C_{\mathrm w}\) 使 \(\sum_j S_j(W)\le (C_{\mathrm w}/C)P_c(W)\)。若某固定晚截点以后，所有有出生的档均有 \(L_j([b,T_*);\infty)\le (256 C_{\mathrm w})^{-1}\)，则由 (3)–(4) 及 #308 的固定旧源常数得到原 \(\mathcal R(a,T)\le P_c(a,T)/256+C_b\)，统一于正规前缀。同样可用严格低于此阈值的晚档上极限。

直接对应新生窗的检验为
\[
 \Psi_W(\tau)=\int_W \frac{V(t,\sqrt\tau)}{\sqrt\tau}\,dt .
\tag{5}
\]
若 \(C_{\mathrm w}\Psi_W(\tau)\le\varepsilon\)，则 \(d\ge\tau\) 的部分绝对功至多 \(\varepsilon P_c(W)\)。按 (2)，可取
\(\tau\ge\min\{(C_{\mathrm w}\int_W A_{\rm in}/\varepsilon)^2,\,
 2C_{\mathrm w}\int_W N_{\rm in}/\varepsilon\}\)；若任一积分为零，配对上界为零。直接用 (5) 可进一步提前该时限。若原预算失败，则 #308 可取任意晚的同父不交 \(W\)，每窗净功至少 \(\beta P_c(W)+1\)，\(\beta=1/256\)。对任何付得起 (5) 的 \(\tau>0\) 以及 \(0<\varepsilon<\beta\)，
\[
 C\sum_j S_j(W)L_j(W;\tau)
       \ge(\beta-\varepsilon)P_c(W)+1 .
\tag{6}
\]
这要求同一真实短窗内的出生费用与及时出现的接收宽度积分有重叠，且每窗至少有一个参与出生档的 \(L_j(W;\tau)\) 大于 \((\beta-\varepsilon)/C_{\mathrm w}\)。门的支撑检查全程使用 \(B_n Q_n(t)\)，因此截点前同档质量能否打开接收门，仍由原规则决定。

## 3. 化为接收档的尺度检验

定义归一化的实际接收宽度读数
\[
 W_n(\sigma)=M_n\int_{\mathcal I_n}V(t,\sigma/M_n)\,dt,\quad \sigma>0.
\]
当读数、阈值及径向内区随 NS 缩放 \(u_\lambda(x,t)=\lambda u(\lambda x,\lambda^2 t)\) 一同搬运时，\(F\) 乘 \(\lambda^2\)，正水平变量 \(h'\) 乘 \(\lambda^4\)，\(\rho^2d\rho\) 乘 \(\lambda^{-3}\)，区间宽度与 \(M_n^{-1}\) 同乘 \(\lambda^{-1}\)。因此相应的 \(V\) 乘 \(\lambda\)，而 \(W_n(\sigma)\) 无量纲。

由 \(d\ge c_b M_j^{-2}\) 和 \(M_n/M_j=2^{n-j}\)，不使用 \(U_{jn}\) 的更粗上界为
\[
 L_j(W;\tau)\le c_b^{-1/2}\sum_{g\ge J_0}
              2^{-g} W_{j+g}(\sqrt{c_b}\,2^g).
\tag{7}
\]
固定原 \(J_0\)。由于 \(W_n(\sigma)\le\max(1,1/\sigma)W_n(1)\)，故 \(W_n(1)\to0\) 已足以支付 (4) 的全部晚档，配合固定旧源常数得到原余项目标。举例而言，若 \(M_n\int_{\mathcal I_n}A_{\rm in}\) 一致有界，并且每个固定 \(u>0\) 下 \(M_n\) 倍的加权区间计数在 \(\{M_n|J|>u\}\) 上趋零，则 (1) 中短区间的截断值至多 \(u\)、长区间的截断值至多一，故 \(W_n(1)\to0\)。若参与接收的 \(M_n|J|\le H_0\)，则 (7) 的各档项还可用 \(c_b^{-1}H_0 4^{-g} M_{j+g}\int_{\mathcal I_{j+g}} A_{\rm in}\) 支配。这里额外的档间衰减来自接收区间短于该出生所经历的扩散长度。

## 4. 严格收益和边界

**同一切片可严格改进。** 固定阈值 \(k\) 并取一个公共的非负光滑径向凸峰，以及一个光滑单峰轴向模板。在支撑互不相交的轴向位置复制相同模板，取一个宽 \(p\) 的峰与 \(p\) 个宽 \(p^{-2}\) 的峰，\(p\) 为正整数。以这些峰乘径向模板构造 \(F\)，使径向支撑在 \((R,2R)\)、\(R=p^{-1/4}\)，且在一块固定的缩放后径向、水平子区间越过接收阈值。所有对应轴向区间的宽度是同一模板正水平宽度乘各自尺度，模板宽度有界，并在该子区间有固定正下界。对整段径向支撑作切片读数，在 \(L=1\) 时，\(A\) 与 \(N\) 均为 \(\asymp R^3 p\)，\(V(1)\asymp R^3\)。所得 \(u^\theta=rF\) 是光滑紧支撑的纯旋流初始切片，物理能量 \(\lesssim R^4(p+p^{-1})\) 一致有界。它见证逐区间截断带来的无界倍数增益，所用切片没有指定实际出生、接收门或同父新生窗。

**有限物理尾量仍不足以单凭 (7) 完成支付。** 可在标量档位模型中取 \(M_n=2^n\)、\(t_n=T_*-L_0 4^{-n}\)，各晚档 \(N=K>0\)。令接收区间统一宽 \(M_n^{-1}\)，加权区间计数为 \(K M_n\)，故 \(A=2KM_n\)，\(V(t,L)=2KM_n\min(1,(M_n L)^{-1})\)。取固定 \(g\ge J_0\)。在 \(n=j+g\) 的中段 \(Q_n(t)\gtrsim B_n\asymp K4^{-n}\)，\(d_{jn}(t)\asymp 4^{-j}\)，故取 \(K\) 大于常数倍的 \(2^g\) 即通过 (4) 的前缀必要门。该中段对 \(L_j\) 的积分 \(\asymp K4^{-g}\)，可由固定 \(K\) 做到超过任意给定阈值，而 \(\int A\) 及 \(\int N^2\) 的晚尾均趋零。亦可选 \(L_0>8c_b\)、出生在 \(j\) 档前半段并再增加固定 \(K\)，使实际选取的时差满足原必要时差界和 #308 的变差短滞后界。这个模型核对标量限制，未构造 NS 父解或正净功。

## 5. 实质推进及剩余义务

(3)–(7) 覆盖 #295 全部原剩余整对，给出严格强于全变差和全质量取小的上界，以及由同一接收档宽度分布表述的统一支付条件。以同一 #287 前缀门和 #308 超额窗复核以后，现有物理尾量仍无法兑现该条件。既有预算 \(P_c/768\) 的分账沿用，原余项 \(P_c/256+C\) 与首次奇异同族 Hall 仍开放。

下一项检验用实际旋流方程限制 (6) 中使 \(L_j\) 超额的宽度分布，或把 [#309](../xi-midpoint-reflection-work-20261208/README.md) 的符号节省先用在同一批整对上再求积。只有得到统一小系数或把真正超额的带符号贡献控制在原预算内，才能支付原余项。当前证据为内部解析和[有理复算](check.py)，BRK 服务端未公开此解析前沿，未生成形式证书。
