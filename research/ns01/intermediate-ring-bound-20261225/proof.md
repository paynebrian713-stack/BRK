# 中间环带的有符号功与原动能耗散

2026-12-25，NS-01。基准 [206ee1f](https://github.com/paynebrian713-stack/BRK/commit/206ee1fe58b252a854a7e91b682b64c43ed07bb0)。[概要](README.md) · [局部涡量](local.md) · [伴随密度](density.md) · [Hodge 核](ring.md) · [有限检查](check.py)。本稿为探索性解析候选，连续论证与所依赖的前稿均待独立复核。

## 1. 保持原配对、原取小规则与原梯度

取全空间、黏性一、无外力、有限能量的三维光滑轴对称不可压 NS 强解，无散初值属 \(H^k,\ k\ge3\)，有旋流。假设有有限首次奇异时刻 \(T_*\)。对 \(0<a<T<T_*\)，沿[上稿 §1–2](../outer-return-rigidity-20261225/proof.md)同一列报告，记
\[
 \begin{gathered}
 d\mu=r\,dr\,dz,\quad f=u^\theta,\quad V=\int f^4d\mu,\quad W=f^2/\sqrt V,\quad
 d\pi_t=\Pi_t d\mu=W^2d\mu,\quad S=\log\frac{T_*-a}{T_*-T},\\
 \mathcal N=\tfrac14\log(V/V(a))\ge(1/8-o(1))S,\qquad
 B=S+\int_a^T\|\nabla W\|_{2,\mu}^2 dt,\qquad
 M(t)=\max(\|u(t)\|_\infty,(T_*-t)^{-1/2}),\\
 Z=1+\int_a^T M^2dt,\qquad
 \kappa=B/(B+Z)\to0,\qquad \mathcal L=\log(e/\kappa).
 \end{gathered}
\]
附加条件仍是 \(a_1\le\kappa rM_i\le a_2\) 的固定外带单独承担至少 \(d_0B\) 的[低层同格余额](../signed-low-rate-cells-20261225/proof.md)，常数固定为正。\(M_i=M(s_i)\)，原段 \(J_i=[s_i,s_{i+1}]\) 长 \(c_0/M_i^2\)，其上 \(M\le2M_i\)。取固定 \(R_0>0\) 为[高振幅门](../joint-quartic-reception-20261225/proof.md)的半径上界，所有配对半径 \(r\le R_0\)。

沿用上稿满足 (5)、(8) 及[上稿标签转移 §2](../outer-return-rigidity-20261225/hodge.md) 的 \(\Pi_t\le C m_P/|P|\) 条件的好配对族 \(\mathcal P\)，删掉的加权计数为 \(o(Z)\)。每对用原 \(Q,r,P=[z_-,z_+],i<j\) 以及整个 \(V_{ij}=[s_i,s_{j+1}]\)。简写
\[
 d\omega=\frac{dz_-dz_+}{|P|^2},\quad
 m_P=\int_P\min_{t\in Q}\Pi_t(r,z)\,dz,\qquad
 \mathcal M(\mathcal D)=\sum_Q\int r\,dr\,d\omega\ m_P
                 \sum_{(i,j)}\mathbf1_\mathcal D .
\]
所有求和只取本族或其指明的子族。\(cZ\le\mathcal M(\mathcal P)\le CZ\)。对逐配对定义的读数 \(H\) 写
\[
 \mathcal I_{\mathcal D}(H)=
     \sum_Q\int r\,dr\,d\omega\sum_{(i,j)}
       \mathbf1_\mathcal D\int_{V_{ij}}\int_P H\,dzdt .
 \tag{1}
\]
这里不额外乘 \(m_P\)。省略下标表示取 \(\mathcal P\)。由[前稿 (11)–(12) 及固定带说明](../fixed-interval-returns-20261225/proof.md)，同一 \(r,P\) 上配对时间不重叠，各组不交，且 \(c\kappa r\le |P|\le C\kappa r\)。固定 \(t,r,z\) 时覆盖权 \(\int_{z\in P}\sum\mathbf1_{V_{ij}}(t)\,d\omega\le C\)。同时有
\[
 c_1\le \kappa r M_k\le C_1\quad(t\in J_k\subset V_{ij})
 \tag{2}
\]
因为相隔原段数有界且两端满足外带条件。端点零测重叠略去。

令 \(U_0=u^r/r\)，\(U_g=-\partial_z(-\Delta_5)^{-1}g\)，其中 \(g\) 是[原高源标签](../paired-production-review-20261214/renewal.md)，沿用[上稿 (H1)](../outer-return-rigidity-20261225/hodge.md)
\(\int_a^T\|U_g-U_0\|_\infty dt=o(S)\)。用[空间稿](ring.md)的子午面截断 \(N_h\)，定义
\[
 \begin{split}
 F&=(-U_0-r^{-2})\Pi_t-\tfrac14|\partial_zW|^2,\\
 F_h&=\big(\min(-U_0,-U_g+N_h[g])-r^{-2}\big)\Pi_t
                          -\tfrac14|\partial_zW|^2,\\
 F-F_h&=(U_g-N_h[g]-U_0)_+\Pi_t .
 \end{split}\tag{3}
\]
每个好配对都有 \(\int_{V_{ij}}\int_P F\ge c_F\kappa m_P,\ c_F=\sigma c_0/8\)。目标是移走一部分当下标签后仍保留这笔正功的固定比例。以下 \(o(B)\) 均在同一列报告上。所有截断只作分析，不改变真实漂移或接收场。

## 2. 从任意固定倍数提高到显式增长的倍数

对 \(0<\eta\le1/128\)，有
\[
 \boxed{\quad
 \mathcal I\left(\Pi_t N^{\rm abs}_{\eta r}[G]\right)
       \le C B\frac{\eta\sqrt{\log(e/\eta)}}{\sqrt\kappa}.
 \quad}\tag{4}
\]
这里 \(G=\omega^\theta/r\)，绝对值在核积分内。这个估计允许 \(\eta\) 随报告变化。

确实，[局部稿 (V1)](local.md) 的后向最大平均满足
\(\int_a^T L(t)^2dt\le C Z\)。可由一维最大函数界直接得到。具体地，对 \(f_0=\mathbf1_{[a/2,T]}\|u\|_\infty\)，每个后向平均至多为同半径中心平均的两倍。用区间覆盖的三倍扩张得弱 \(L^1\) 界，对超过 \(\lambda\) 的后向平均只保留 \(f_0>\lambda/2\) 部分，故超水平集长度至多 \(C\lambda^{-1}\int_{f_0>\lambda/2}f_0\)。乘 \(2\lambda\) 后对 \(\lambda>0\) 积分即得平方界。固定早段与常数项有界。

记 \(M_\circ(t)=M_k\) 于 \(J_k\)，则 \(\int M_\circ^2dt\le CZ\)，用了[原段计数](../joint-compression-action-20261225/variation.md)。依 (2)，读取处的 \(L_1=\max(L,1/r)\le L+C\kappa M_\circ\)，\(1/\sqrt r\le C\sqrt{\kappa M_\circ}\)。由[空间稿 (K3)](ring.md) 和 (1) 的覆盖上界，(4) 的左边至多
\[
 C\eta\sqrt{\log(e/\eta)}\sqrt\kappa
      \int_a^T(L+C\kappa M_\circ)^{3/2}M_\circ^{1/2}dt
 \le C\eta\sqrt{\log(e/\eta)}\sqrt\kappa Z .
\]
使用了每一刻 \(\pi_t\) 的质量一、时间 Hölder 以及 \(\kappa Z=(1-\kappa)B\)。不需要把每个原段内的速度最大值重新算一次。

以下取
\[
          \eta_0=\frac{\sqrt\kappa}{\mathcal L},\qquad h_0=\eta_0 r .
          \tag{5}
\]
则 (4) 右侧至多 \(CB/\sqrt{\mathcal L}\)。由[空间稿 (K4)](ring.md) 及 (3) 得
\[
              \mathcal I(F-F_{h_0})
                   \le CB/\sqrt{\mathcal L}+o(S)=o(B).
              \tag{6}
\]
更一般地，只要 \(\eta\sqrt{\log(e/\eta)}=o(\sqrt\kappa)\) 即可。取 \(\eta=\lambda\sqrt{\kappa/\mathcal L}\) 且 \(\lambda>0\) 固定时，报告极限中的相对损失上界为 \(C\lambda\)，能通过预选小 \(\lambda\) 保住固定份额。此时不能仅靠 (4) 声称相对损失趋零。

在 (5) 下 \(h_0 M_i\asymp1/(\sqrt\kappa\mathcal L)\to\infty\)。对于任意固定 \(A>0\)，从上轮 \(A/M_i\) 到 \(h_0\) 的整个差核已包含在 (4) 中，标签差只付两端的 (K4)，不乘环带数。

## 3. 用一次物理耗散把半径再扩大

设 \(s_*\) 是好配对最早的起点，定义无量纲动能耗散
\[
   \mathscr D(t)=\int |\nabla u(t)|^2d\mu,\qquad
   e_T=\frac1{R_0}\int_{s_*}^{T}\mathscr D(t)\,dt .
\]
这里 \(|\nabla u|\) 取三维速度梯度的范数。由 \(M_i\ge a_1/(\kappa R_0)\to\infty\)，正规早段上速度尺度有界，故 \(s_*\to T_*\)。真实能量不等式给 \(e_T\to0\)。以下没有要求其速度。

对任意逐配对半径 \(h_0\le h\le\delta r,\ 0<\delta\le1/128\) 固定，设
\[
                 \log(h/h_0)\le \Lambda Z\,r/R_0 .
                 \tag{7}
\]
\(\Lambda\) 可以依报告。则
\[
 \boxed{\quad
 \mathcal I\big(\Pi_t|N_h[g]-N_{h_0}[g]|\big)
           \le C B\sqrt{\Lambda e_T}+o(S).
 \quad}\tag{8}
\]
对真实 \(G\) 还可把绝对值放到差核积分内并去掉 \(o(S)\)。

证明用[空间稿 (K2)](ring.md)中 \(|K|\le C/D\)。令 \(l=\log(h/h_0)\)。两个截断的差至多 \(C\min(l,1)\)，支撑于 \(h_0\le D\le2h\)。因此差核的子午面平方积分至多 \(C\min(l^2,1)(l+\log2)\le C'l\)。这里对很窄的环带要用截断的光滑性。因 \(r'\asymp r,\ |G|=|\omega^\theta|/r'\)，由 Cauchy 得
\[
 \int |\chi(D/h)-\chi(D/h_0)|\,|K G|\,dr'ds
     \le C\sqrt{\frac{l}{r^3}}\,
        \left(\int_{h_0\le D\le 2h}|\nabla u|^2 r'dr'ds\right)^{1/2}
     \le C\sqrt{\frac{\Lambda Z}{R_0}}\,\frac{\sqrt{\mathscr D(t)}}{r}.
\]
现在按原配对积分。由 (1) 的覆盖上界和 (2)
\[
 \begin{split}
 \mathcal I(\Pi_t\,\mathscr D(t))&\le C R_0 e_T,\\
 \mathcal I(\Pi_t/r^2)&\le C\kappa^2 Z .
 \end{split}
\]
在 (1) 的同一测度下用 Cauchy 即得 \(C\kappa Z\sqrt{\Lambda e_T}\)。这是先按接收点计覆盖，再把每刻整份 \(\mathscr D(t)\) 读至多固定倍。即使各接收点看到的源区重叠，也没有分别分配整份物理耗散。对标签再用 (K4) 的两端差，费用 \(o(S)\)。证毕。

令
\[
             \gamma_T=\sqrt{e_T+1/Z},\qquad
             h_*(r)=r\min\{\delta,\eta_0\exp(Zr/(R_0\gamma_T))\}.
             \tag{9}
\]
充分晚时 \(\eta_0<\delta\)，取 \(\Lambda=1/\gamma_T\)，由 (6)、(8) 和正部的 Lipschitz 性，
\[
 \mathcal I(F-F_{h_*})
   \le CB\big(\mathcal L^{-1/2}+\sqrt{e_T/\gamma_T}\big)+o(S)
   =o(B).
 \tag{10}
\]
这是对整个配对族的结论。指数中的 \(r\) 是实际接收半径，不能用别处的半径代替。只要
\[
 \boxed{\qquad
         r\ge r_*(T)=\frac{R_0\gamma_T}{Z}\log(\delta/\eta_0)
              =o(R_0\mathcal L/Z),
         \qquad}\tag{11}
\]
就有 \(h_*=\delta r\)。在这一子族，原问题从 \(A/M_i\) 到 \(\delta r\) 的差核按 (1) 与 \(\Pi_t\) 配对后，绝对读数合计为 \(o(B)\)，使用 (4)、(8) 及 (K4)。这是相对全前缀 \(B\) 的结论，不一定相对任意小子族也小。

由每对原下界及 (10) 的非负损失，未达到
\[
           \int_{V_{ij}}\int_P F_{h_*}\,dzdt\ge (c_F/2)\kappa m_P
           \tag{12}
\]
的加权计数至多 \(2\mathcal I(F-F_{h_*})/(c_F\kappa)=o(Z)\)。若 (11) 的配对有至少 \(cZ\) 大小，(12) 就把 \(B\) 量级的必要贡献推到了接收环半径固定比例之外。尚未证明 (11) 的配对有此份额。

也可不用 (9) 的统一选法。对任意 \(0<r_b\le R_0\)，在 \(r\ge r_b\) 上取 \(h=\delta r\)，用 \(\Lambda=R_0\log(\delta/\eta_0)/(Zr_b)\) 得
\[
 \frac{\mathcal I_{\{r\ge r_b\}}(F-F_{\delta r})}{B}
 \le C\left(\mathcal L^{-1/2}+
         \sqrt{\frac{R_0 e_T\log(\delta/\eta_0)}{Zr_b}}\right)+o(1).
 \tag{13}
\]
例如 \(r_b=R_0\mathcal L/Z\) 就足够使右侧趋零。若只要求损失低于预定小常数，\(r_b\) 可取 \(R_0e_T\mathcal L/Z\) 的一个充分大固定倍数（\(e_T>0\)）。

## 4. 小半径若挡住进一步截断，须发生什么

为检验有符号读数，令 \(u_{\rm in}=-u^r\)，用[空间稿 §3](ring.md)的子午面环平均。
由 (3)、(K4)–(K5)，对任意子族 \(\mathcal D\)
\[
 \left|\mathcal I_{\mathcal D}(F-F_{\delta r})-
 \mathcal I_{\mathcal D}\left(
       \frac{(u_{\rm in}-\mathcal A_{\delta r}u_{\rm in})_+}{r}\Pi_t\right)\right|
 \le C\delta B+o(S).
 \tag{14}
\]
确实曲率误差至多 \(C\delta \mathcal I(\Pi_t\|u\|_\infty/r)\)，由 (2) 和 \(\int M_\circ^2\le CZ\) 得到右侧。还可将 \(u_{\rm in}\) 换成 \(\mathcal A_{h_0}u_{\rm in}\)，误差只多 \(o(B)\)，由 (4)–(5)、(K5) 即得。正部的位置由原来的取小规则确定。外圈向内比内圈更快时，不收取这份损失。

更具体地，预给 \(\beta>0\)，固定 \(\delta\) 小到 \(C\delta<\beta/8\)。假设沿子列移到 \(\delta r\) 的合计损失至少为 \(\beta B\)。取 \(r_b=C_\beta R_0 e_T\mathcal L/Z\)，选 \(C_\beta\) 足够大，由 (13) 得 \(r\ge r_b\) 的损失至多 \(\beta B/4\)。非零旋流支上有正的尾耗散。于是
\[
 \mathcal I_{\{r<r_b\}}
  \left(\frac{(\mathcal A_{h_0}u_{\rm in}
              -\mathcal A_{\delta r}u_{\rm in})_+}{r}\Pi_t\right)
       \ge c_\beta B .
 \tag{15}
\]
这要求内圈平均向内更快，且同一时刻的原旋流接收权足以读出这个差值。

由第 1 节对好配对族的选取，从一开始就有 \(\Pi_t\le C m_P/|P|\) 于整个 \(V_{ij}\times P\)。两圈差值至多 \(CM_i\)，\(|V_{ij}|\le C/M_i^2,\ r^{-1}\asymp\kappa M_i\)，单对贡献至多 \(C\kappa m_P\)。由 (15) 可留下大小至少 \(c'_\beta Z\) 的配对，每对贡献至少 \(c''_\beta\kappa m_P\)。每一对都有至少 \(c'''_\beta/M_i^2\) 长度的时刻，在 \(P\) 内某处两圈平均差至少为 \(c'''_\beta M_i\)。这是先截去低于小阈值的读数，再用上界估计剩余时长。

在这些配对内，[空间稿 (K7)](ring.md) 给真实动能耗散下界
\[
  \int_{V_{ij}}\int_{\{\,{\rm dist}_{rz}((r',s),\{r\}\times P)\le2\delta r\,\}}
       |\nabla u|^2\,r'dr'ds\,dt
       \ge c_\beta\,r/\log(\delta/\eta_0).
       \tag{16}
\]
这里 \({\rm dist}_{rz}\) 是在半径和轴向坐标中的普通欧氏距离。由于 \(h_0,\delta r\) 都随该对的半径确定，(16) 只对具体同一对读取。若需汇总 (16)，按 \(d\nu_Q=r\,dr\,m_P d\omega\) 给每对加权。固定时刻只在一组，每个 \(r,P\) 至多一对，且 \(\int d\nu_Q\le C\)，故这些耗散的加权和至多 \(C R_0 e_T\)。从中没有产生第二份可使用的耗散。

(15) 还要求 \(M_i\ge c_\beta Z/(\kappa R_0e_T\mathcal L)\)。这些配对覆盖的不同原段总物理时长至多
\(C_\beta \kappa^2R_0^2 e_T^2\mathcal L^2/Z\)，因为每对中各段速度尺度可比，全前缀原段数至多 \(CZ\)。时长虽短，按 \(\kappa M_i^2\) 计仍能有 \(B\) 量级。没有得到矛盾。

## 5. 对原始目标的影响

(10)–(13) 移走的是同一批配对、同一时空接收权下的一段当下标签，完整角向及原四分之一轴向梯度照付。不能据此认定源在相同距离出生，不能把 (16) 追加给四次恒等式，也没有推出固定外带必然承担 \(d_0B\)。若只知道每对都需支付 (16)，在 \(r\) 很小时这些费用仍可和。

下一项应直接检验 (15) 的内外圈速度差和 \(r< C_\beta R_0e_T\mathcal L/Z\) 的同时发生。可用实际极短时间段内 \(G\) 的历史输运，比较维持这笔差值所需的入口和近期源。若仅靠进一步分割当下距离而无法改善 (13) 的半径依赖，应转向形成时间及四次接收权的演化。
