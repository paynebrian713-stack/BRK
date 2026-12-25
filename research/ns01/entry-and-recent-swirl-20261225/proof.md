# 极小接收环上，哪一段历史提供内外圈速度差

2026-12-25，NS-01。[基准 f2b027c](https://github.com/paynebrian713-stack/BRK/commit/f2b027ca9e293f09e9b1a700fa9482904a961306)。[概要](README.md) · [选入口与重复次数](windows.md) · [局部演化](local.md) · [生产纪录与形成条件](records.md) · [出生半径与年龄](births.md) · [短时真解](example.md) · [有限复算](check.py)。本次及所依赖的前稿均为待独立复核的解析候选。

## 1. 条件、接收者和原来的差额

沿用[上稿 (1)–(3)](../intermediate-ring-bound-20261225/proof.md)。取三维全空间、无外力、黏性一、有限能量的光滑轴对称不可压 NS 强解，无散初值属 \(H^k,\ k\ge3\)，有非零旋流。假设 \(T_*\) 为有限首次奇异时刻。固定 \(0<a<T<T_*\)，写
\[
 \begin{gathered}
 d\mu=r\,dr\,dz,\quad f=u^\theta,\quad
 V=\int f^4d\mu,\quad W=f^2/\sqrt V,\quad
 \Pi_t=W^2,\quad G=\omega^\theta/r,\quad U_0=u^r/r,\\
 S=\log\frac{T_*-a}{T_*-T},\quad
 B=S+\int_a^T\|\nabla W\|_{2,\mu}^2dt,\quad
 M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2}),\quad
 Z=1+\int_a^T M^2dt,\qquad
 \kappa=B/(B+Z),\quad \mathcal L=\log(e/\kappa).
 \end{gathered}
\]
同一列报告要求 \(\tfrac14\log(V(T)/V(a))\ge(1/8-o(1))S\)。附加条件仍为 \(\kappa\to0\)，且固定外带 \(a_1\le\kappa rM_i\le a_2\) 单独承担至少 \(d_0 B\) 的[低层同格余额](../signed-low-rate-cells-20261225/proof.md)。\(M_i=M(s_i)\)，完整原段 \(J_i=[s_i,s_{i+1}]\) 长 \(c_0/M_i^2\)，其上 \(M\le2M_i\)。

用上稿好配对族 \(\mathcal P\)，组 \(Q\)、半径 \(r\le R_0\)、轴段 \(P=[z_-,z_+]\)、不交配对时间 \(V_{ij}=[s_i,s_{j+1}]\) 和共同密度 \(m_P=\int_P\min_{t\in Q}\Pi_t dz\) 均保持原样。令
\[
 \begin{split}
 d\omega&=dz_-dz_+/|P|^2,\quad d\nu_Q=r\,dr\,m_P d\omega,\\
 \mathcal M(\mathcal D)&=\sum_Q\int d\nu_Q\sum_{(i,j)}\mathbf1_{\mathcal D},\\
 \mathcal I_{\mathcal D}(H)&=\sum_Q\int r\,dr\,d\omega\sum_{(i,j)}\mathbf1_{\mathcal D}
                             \int_{V_{ij}}\int_P H\,dzdt .
 \end{split}
\]
省略下标指整族。已知 \(\nu_Q\) 总量有界，\(\mathcal M(\mathcal P)\asymp Z\)，读取任一物理点的覆盖权至多为固定常数，\(\Pi_t\le C m_P/|P|\)，\(|P|\asymp\kappa r\)，\(|V_{ij}|\le C/M_i^2\)。

设 \(g_n=g_n^+\) 为[原生产纪录标签](../paired-production-review-20261214/renewal.md)，\(U_g=-\partial_z(-\Delta_5)^{-1}g_n\)。\(N_h\) 为[上稿空间截断](../intermediate-ring-bound-20261225/ring.md)，子午面距离 \(h\) 内取一、\(2h\) 外取零，含所有方位。检验
\[
 F=(-U_0-r^{-2})\Pi_t-\tfrac14|\partial_z W|^2,\qquad
 F_h=(\min(-U_0,-U_g+N_h[g_n])-r^{-2})\Pi_t-\tfrac14|\partial_z W|^2 .
\]
本轮只在以下剩余分支检验必要性。预定 \(\beta>0\)，选固定 \(0<\delta\le1/128\) 充分小，沿子列
\[
             \mathcal I(F-F_{\delta r})\ge\beta B.
             \tag{1}
\]
此前未证明必有该损失。若其为小量，则上稿允许直接将必要贡献移到接收半径固定比例之外。本次也没有假定损失是新增耗散。

## 2. 分开的量及有效历史长度

令 \(h_0=r\sqrt\kappa/\mathcal L,\ h_2=\delta r\)。用向内为正的中间环带读数
\[
       \mathcal T H=N_{h_0}[H]-N_{h_2}[H],\qquad
       D_{\rm in}=\mathcal A_{h_0}(-u^r)-\mathcal A_{h_2}(-u^r).
\]
\(\mathcal A_h\) 为同一截断对应的子午面概率环平均。由[上稿 (K4)–(K6)](../intermediate-ring-bound-20261225/ring.md)
\[
 \left|\mathcal T G-\frac{D_{\rm in}}r\right|
       \le C\delta\,\|u(t)\|_\infty/r,\qquad
 |\mathcal T g_n-\mathcal T G|\le C\|U_g-U_0\|_\infty .
 \tag{2}
\]
曲率误差来自用普通二维环平均表示五维核。保留整场的这笔误差，不把某一来源在全空间诱导的远场速度单独等同于 \(\mathcal T\)。

按[时间选择 (W1)–(W2)](windows.md)及[额外筛选 (B1)](births.md)，对半径档 \(R\le r<2R\)，设
\[
 M_R=(\kappa R)^{-1},\qquad l_R=\rho\kappa R^2=\rho R/M_R .
\]
取小常数 \(\rho>0\) 并固定。删去至多 \(C(\rho+\rho^2) Z\) 大小的配对，余下为 \(\mathcal P_\rho\)。在每个保留时间格内选共同入口 \(s\)，满足
\[
 2l_R\le t-s\le5l_R\quad(t\in V_{ij}),\qquad
       h_n=(T_*-a)4^{-n}\ge l_R .
 \tag{3}
\]
回看长度相当于 \(1/\kappa\) 个 \(M_R^{-2}\) 的时间单位，实际经过的原段数可能不同。此处不在每次访问重置入口。

把任意 \(H=G,g_n\) 严格分开
\[
 H^o(t)=\mathcal S(t,s)H(s),\qquad
 H^+(t)=\int_s^t\mathcal S(t,v)\partial_z Q_H(v)\,dv,\qquad H=H^o+H^+ .
 \tag{4}
\]
\(\mathcal S\) 用同一真实子午漂移和 \(\Delta_5\) 的无源演化。
\(Q_G=(f/r')^2\)，\(Q_{g_n}=\mathbf1_{v\ge q_n}((f/r')^2-L_n)_+\)，\(r'\) 为源半径。下标 \(o,+\) 仅区分这次入口前后。没有关掉真实方程的某部分再求另一个解，没有交换漂移和轴向微分。

## 3. 近期源能承担多少

在 \(c=(r/R,(z_-+z_+)/(2R))\) 的无量纲坐标，\(2h_2+|P|/2<R/16\) 对充分晚报告成立。[局部演化 (L5)](local.md) 给整段内部均方上界。[上稿 (K2)](../intermediate-ring-bound-20261225/ring.md) 的二维差核在 \(h_0\le D\le2h_2\) 上绝对值至多 \(C/D\)，平方积分至多 \(C\mathcal L\)。故对两种 \(H\) 均有
\[
 \boxed{\quad
 \sup_{V_{ij}\times P}|\mathcal T H^+|
     \le C_\rho R^{-2}\sqrt{\kappa\mathcal L}
     =C_\rho\kappa^{3/2}\sqrt{\mathcal L}\frac{M_R}{R}.
 \quad}\tag{5}
\]
对标签可读本质上确界。这里可在差核与当前合成场 \(H^+\) 的配对内取绝对值。同一结论不自动适用于将各次出生先取绝对值再沿时间积分。

因为 \(M_i\asymp M_R,\ |V_{ij}|\le C/M_R^2\)，单对时间、轴段积分的上界为 \(C_\rho\kappa^{5/2}\sqrt{\mathcal L}\,m_P\)，故
\[
 \mathcal I_{\mathcal P_\rho}(\Pi_t|\mathcal T H^+|)
       \le C_\rho\kappa^{3/2}\sqrt{\mathcal L}\,B=o(B).
 \tag{6}
\]
本式不包括被删去的格。被删去的原始损失至多 \(C(\rho+\rho^2)B+o(B)\)，因为[上稿 (K4)–(K5)](../intermediate-ring-bound-20261225/ring.md) 直接给出 \(|N_{h_2}[g_n]|\le C M_i/r+C\|U_g-U_0\|_\infty\)，第一项每对至多读出 \(C\kappa m_P\)，第二项用有界覆盖和 \(\int\|U_g-U_0\|_\infty=o(S)\)。没有对那些格中正负互相抵消前的近期场给出小量结论。

对任意保留子族 \(\mathcal D\)，原取小规则给
\[
 \begin{split}
 F-F_{h_2}&=(U_g-U_0-N_{h_0}[g_n]+\mathcal T g_n)_+\Pi_t,\\
 \left|\mathcal I_{\mathcal D}(F-F_{h_2})
       -\mathcal I_{\mathcal D}\big(\Pi_t(\mathcal T g_n^o)_+\big)\right|
 &\le C B/\sqrt{\mathcal L}
       +C_\rho\kappa^{3/2}\sqrt{\mathcal L}\,B+o(S)=o(B).
 \end{split}\tag{7}
\]
使用了[上稿 (4)–(6)](../intermediate-ring-bound-20261225/proof.md) 的小截断界及正部的 Lipschitz 性。亦可按 (2)、(5) 把 \(g_n^o\) 换成 \(G^o\)。这里先合并再取正部。两份旧场结果是对同一差额的两种读取，不能相加。对两圈真实速度差本身，还需保留 (2) 的 \(O(\delta B)\) 曲率误差。完整角向和指定轴向梯度在 (7) 两边同额相消。

## 4. 旧入口承担多少，重复多少次

令 \(s_*\) 是上稿原好配对族中最早的起点，\(e_T=R_0^{-1}\int_{s_*}^T\int|\nabla u|^2d\mu dt\to0\)。取
\(r_b=C_\beta R_0e_T\mathcal L/Z\)。依[上稿 (13)–(15)](../intermediate-ring-bound-20261225/proof.md)，取 \(C_\beta\) 大及 \(\rho\) 充分小，由 (1)、(7) 得
\[
 \mathcal I_{\mathcal P_\rho\cap\{r<r_b\}}
       \big(\Pi_t(\mathcal T g_n^o)_+\big)\ge c_\beta B .
 \tag{8}
\]
为在同一时空点读取各场，可直接从 (15) 的 \(D_{\rm in}\) 下界取配对。在 \(r<r_b\) 的保留配对中，每对的
\(\int_{V_{ij}}\int_P(D_{\rm in})_+\Pi_t/r\) 至多 \(C\kappa m_P\)。因总大小 \(O(Z)\)、\(\kappa Z\asymp B\)，截去小于 \(c_\beta'\kappa m_P\) 的配对，仍有至少 \(c_\beta''Z\) 大小。再按 \(D_{\rm in}\le C M_R\) 和 \(\Pi_t\le C m_P/|P|\) 截去低值点，剩下的每对中有时间长度至少 \(c/M_R^2\)，在每个这样的时刻有轴长至少 \(c|P|\) 的点同时满足 \(D_{\rm in}\ge c M_R,\ \Pi_t\ge c m_P/|P|\)。这是对两个有界非负因子的积分先取低值截断，再用 Fubini。

选 \(\delta\) 小到 (2) 的误差不足上述门槛的一半。所有这些截断常数可先按 \(\beta\) 及固定外带数据选定，不依赖更小的 \(\delta,\rho\)。由 (5) 以及[纪录界 (R2)](records.md)，在刚选出的同一批点有
\[
         \mathcal T G^o,\quad\mathcal T g_n^o
                     \ \ge\ c_\beta''' M_R/R .
         \tag{9}
\]
由[时间选择 (W3)–(W4)](windows.md) 还可保留至少 \(cZ\) 大小，使每个保留的 \(Q,r,P\) 在同一个相应格内共享 \(s\) 的配对数至少
\[
                   \frac{c}{\sqrt\kappa\,\mathcal L}.
                   \tag{10}
\]
这里每个格按自己的入口分组。固定的是入口场、半径、轴段及标签编号，读数的位置可在 \(P\) 内变化。没有证明同一质点、同一非负涡量子集或同一符号组分每次独立贡献。

## 5. 旧入口本身如何形成

由[纪录与形成条件](records.md)，(9) 强制入口圆盘内至少有
\(c/(\kappa^2 R^3\mathcal L)\) 的物理涡量平方积分，且同一笔贡献可追到更高生产纪录之后、此次入口之前的源。若从入口沿子午流回追，必须有相当于 \(R\) 的径向位移或局部相对速度的时间积分。此外，[出生限制 (B2)–(B3)](births.md) 证明可以只保留 \(q_N\le v\le s\) 中满足 \(r'<R[\kappa(1+(s-v)/R^2)]^{1/8}\) 的旋流源。同一批读数仍有 \(c M_R/R\) 的正下界。

[短时例子](example.md)展示了旧入口可在许多速度时间内真实维持差值。其累计压缩很少。当前没有证明 (8) 能在同一条首次奇异历史上实现或必然矛盾，也未压低原全前缀严格 \(1/8\) 目标。
