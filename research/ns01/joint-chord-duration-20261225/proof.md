# 共同压缩、轴向端点和四次接收的持续时间

2026-12-25，NS-01。基准 [7df7c16](https://github.com/paynebrian713-stack/BRK/commit/7df7c163ebbf2526b1d9872d384e5bffc91f7088)。[概要](README.md) · [速度变化估计](variation.md) · [有限复算](check.py)。沿用[前稿式 (1)–(14)](../joint-quartic-reception-20261225/proof.md)。本稿是条件性解析推导，尚待独立复核。

## 1. 研究对象和前稿输入

在三维全空间，取黏性一、无外力、光滑有限能量的轴对称不可压 NS 强解，无散初值属 \(H^k,\ k\ge3\)。假设 \(T_*\) 是有限首次奇异时刻。固定 \(0<a<T_*\)，非零旋流 \(f=u^\theta\)，\(E_0=\int |u(a)|^2d\mu,\ d\mu=r\,dr\,dz\)。记
\[
 S(t)=\log\frac{T_*-a}{T_*-t},\quad S=S(T),\quad
 V=\int f^4d\mu,\quad W=f^2/\sqrt V,\quad d\pi_t=W(t)^2d\mu.
\]
\(T<T_*\) 是正规报告终点，所有时间积分均用物理时间。令
\[
 \mathcal N(t)=\tfrac14\log(V(t)/V(a)),\quad
 X(t)=\|\nabla W(t)\|_{2,\mu},\qquad
 \mathcal G(T)=\int_a^T X^2dt,\qquad B_T=S+\mathcal G(T).
\]
原有符号恒等式是
\[
 \mathcal N'=\int(-U-r^{-2})d\pi_t-\tfrac34 X^2,\qquad U=u^r/r .
 \tag{1}
\]
参见 [Shahmurov §3](https://arxiv.org/html/2610.24142v1#S3)。按前稿取同一列 \(\mathcal N(T)\ge (1/8-o(1))S\)。下述损失估计也适用于任意晚报告。

按 [#414 §1–3](../paired-production-review-20261214/renewal.md)，在 \(h_n=(T_*-a)4^{-n},\ t_n=T_*-h_n,\ I_n=[t_n,t_{n+1})\) 上，读取从纪录 \(q_n\) 起、初值为零、用同一真实子午漂移和源 \(\partial_z((f/r)^2-L_n)_+\) 生成的涡量 \(g_n^+\)。读数 \(U_g=-\partial_z(-\Delta_5)^{-1}g_n^+\)，\(q_n\) 前取零。早期固定段只贡献有限量，以下可略去。记两股向内速度
\[
 v_1=-u^r,\qquad v_2=-r U_g .
\]
在前稿的共同接收集合 \(\mathcal C(t)\) 上，\(p=\min(v_1,v_2)-1/r>0,\ q=p/r\)。注意 \(q_n\) 是生产纪录时刻，\(q\) 是当地的角向损失扣除后压缩率。每个有效点有两个轴向区间 \(I_-=[z_-,z]\)、\(I_+=[z,z_+]\)，两场共用同一对端点，且
\[
 \int_I v_i(t,r,\zeta)d\zeta\ge(1+|I|/r)/4
 \quad (i=1,2,\ I=I_-,I_+).
 \tag{2}
\]
以下的空间点都按几乎处处理解。令 \(m(t)=\operatorname{ess\,sup}_{\mathcal C(t)}p\)，空集取零，
\[
 \Lambda=\max\big(1,S^{-1}\int_a^T m^2dt\big),\quad
 \ell=\log(e\Lambda),\qquad J^2=X^2+m^2/\Lambda .
\]
有 \(\int_a^T J^2dt\le B_T\)。沿用前稿式 (9)、(9a) 的实际受测集合 \(\mathcal A_T(t)\subset\mathcal C(t)\)，包括高旋流门、空间四向检验、有符号端点、半径和宽度限制。只需下列已推导性质
\[
 \frac1{1024\Lambda\ell}\le rm\le1024\Lambda,\quad
 q\le1024\Lambda/r^2,\quad
 \int_{\mathcal A_T(t)}r^{-2}d\pi_t\le64\ell^2J^2,
 \qquad
 \int W(r,z,t)^2dz\le 9\ell J^2
 \tag{3}
\]
最后一项只对上述半径范围使用。故每个时刻涉及至多 \(C\ell\) 个半径倍减环。对任意可测空间时间集 \(D\)，记
\(\mathfrak W(D)=\int_a^T\int_{D(t)}q\,d\pi_tdt\)，只在 \(D\subset\mathcal C\) 时使用。前稿 (11) 给出
\[
 \mathcal N(T)\le\mathfrak W(\mathcal A_T)
 -(3/8-49/4096)\mathcal G(T)-\mathcal L(T)+(53/4096)S+o(S)
 \tag{4}
\]
其中 \(\mathcal L\ge0\) 是前稿未丢的抵消及负平方。

## 2. 结论

用前稿固定近轴半径 \(R_*\) 划分 \(\rho_j=2^{-j-1}R_*,\ \rho_j<r\le 2\rho_j,\ j\ge0\)。写 \(\rho=\rho_j,\ N=1+n\)。给定任意固定 \(K>0,\ 0<\eta<1/16\)，取两档物理时长
\[
 \begin{split}
 \tau_{nj}&=\min\{a/4,\ K N\rho^3/(\Lambda^2 E_0)\},\\
 D(t)&=X(t)^2+|\mathcal N'(t)|+\|(\partial_t-\Delta_3)W(t)^2\|_{1,\mu},\\
 \Theta&=\max\big(1,\textstyle\int_a^T D(t)dt/B_T\big),\\
 \sigma_{nj}&=\min\{\tau_{nj},\ K\rho^2/(\Lambda\Theta(1+j)^2)\}.
 \end{split}\tag{5}
\]
\(\Delta_3=\partial_{rr}+r^{-1}\partial_r+\partial_{zz}\)。\(\Theta\) 是由实际接收密度可计算的额外量，未假定它有界。第 5 节给出独立上界。报告选择使用整个前缀，未作在线保证。

**命题。** 可从 \(\mathcal A_T\) 中取出可测子集 \(D_T^*\)，使
\[
 \boxed{\quad \mathfrak W(\mathcal A_T\setminus D_T^*)=o(B_T).\quad} \tag{6}
\]
对 \(D_T^*\) 中时刻 \(t\in I_n\) 的点 \((r,z)\)，令 \(\tau=\tau_{nj},\ \sigma=\sigma_{nj}\)。有下列共同性质。

1. \(t-\tau\ge t_n,\ t-\tau>q_n\)。对全部 \(s\in[t-\tau,t]\)，在原点位上
   \[
    v_i(s,r,z)\ge1/r+(1-\eta)p(t,r,z),\qquad
    \int_I v_i(s,r,\zeta)d\zeta\ge(1-\eta)(1+|I|/r)/4 .
    \tag{7}
   \]
   这里 \(i=1,2\)，区间 \(I\) 都是 (2) 的原区间。后一式对这两个区间同时成立。全程不更换标签，接收点和两端点也不移动。
2. 在 \([t-\sigma,t]\) 上 \(|\mathcal N(s)-\mathcal N(t)|\le\eta\)。在其中长度至少 \((1-\eta)\sigma\) 的时刻集上，原来的接收密度满足
   \[
      W(s,r,z)\ge(1-\eta)W(t,r,z).
      \tag{8}
   \]
   因而这些较早时刻也有 \(f(s,r,z)^2\ge (1-\eta)e^{-2\eta} f(t,r,z)^2\)。不要求时刻集连续，也没有假定较早时刻通过前稿全部空间筛选。

由 (4) 和 \(3/8-49/4096>1/3,\ 53/4096<1/64\)，在同一列必要报告上
\[
 \boxed{\quad
 \mathfrak W(D_T^*)\ge (7/64-o(1))S+\tfrac13\mathcal G(T)+\mathcal L(T).
 \quad} \tag{9}
\]
前稿 (13) 的上界对任意子集仍成立，所以前稿 (14) 的质量与同点速度下界也可限制在 \(D_T^*\)。这没有把同一耗散再减一次。\(K,\eta\) 始终先固定，再让 \(T\uparrow T_*\)。不同 \(K\) 的集合不作累加。

## 3. 先去掉可支付的位置和时刻

在整个证明里，固定有限个早块或固定有限个外环上的正功均一致有界。前者由正规性和 \(q\le |U|\)，后者由 \(q\le\|u\|_\infty/r\) 以及 \(\int_a^{T_*}\|u\|_\infty dt<\infty\)，见[初始控制](../ns01-maintenance-review-20261225/proof.md)第 2 节。以下所用时间长度与集合都可以随报告变化，常数与报告终点无关。

**半径和强度。** 先略去 \(q<(h_n N^2)^{-1}\)，费用至多 \(\sum_n N^{-2}\)。由 (3) 其余位置满足 \(\rho\le C N\sqrt{\Lambda h_n}\)。还可略去 \(r>R_* e^{-S(t)/8}\)。由物理三维 Hölder、Sobolev 和 \(\|W\|_{2,\mu}=1\)，这部分在每时刻的费用至多
\[
 C R_*^{-1} e^{S(t)/8}\|u\|_{6,\mu}\|W\|_{12/5,\mu}^2
 \le C R_*^{-1}e^{S(t)/8}\|u\|_{6,\mu}X^{1/2}
 \le \varepsilon X^2+C_\varepsilon e^{S(t)/6}\|u\|_{6,\mu}^{4/3}.
\]
最后一项在整个时间上可积，因 \(\int\|u\|_6^2dt<\infty,\ \int e^{S(t)/2}dt<\infty\)。\(\varepsilon\) 任意，故合计 \(o(B_T)\)。于是
\[
 \rho\le C N\sqrt{\Lambda h_n},\qquad \rho\le R_*4^{-n/8}.
 \tag{10}
\]

**块首和耗散很大的短窗。** 记 \(e(t)=\|\nabla u(t)\|_{L^2(\mathbb R^3)}^2\)，保留三维角向因子只影响常数。在每个 \((n,j)\) 先剔除 \(t-t_n<\tau\)，再剔除
\[
 \int_{t-\tau}^t e(v)dv>E_0 N^{-6}.
 \tag{11}
\]
两者合计时长至多 \(C(1+N^6)\tau\)，由 Fubini 和全动能。故在这个块环上的损失至多 \(C_K N^7\rho/\Lambda\)，这里与下文常数可依原固定数据。对 (10) 的所有环及所有 \(n\) 求和一致有界。这一步并未给每个时窗独立发放整份耗散，求和使用了可和系数 \(N^7 4^{-n/8}\)。

**空间权重。** 在余下的块环内，若某一批半径总宽度为 \(w\)，其正功密度至多为 \(9m w\ell J^2\)，来自 (3) 及 \(q\le m/r\)。下文还使用
\[
 \|\mathbf1_{\mathcal A_T\cap\{\rho<r\le2\rho\}} W^2\|_{2,\mu}
 \le C\sqrt{\rho\ell}\,J^2,\qquad
 \|W^2\|_{3,\mu}\le C X^2 .
 \tag{12}
\]
第一式用 (3) 得该环内受测质量至多 \(C\rho^2\ell^2 J^2\)，再在 \(L^1,L^3\) 间插值。以上估计只限制哪些正功仍要检验，尚未抛掉 (4) 的负项。

## 4. 速度和原有端点差在较长窗口内持续

本节使用[变化估计](variation.md)的两个引理。先处理真实速度，再比较真实场与本块标签的差。时间上确界始终在取空间平均以前。

### 4.1 真实速度

按引理一，在 \(I_n\) 的第 \(j\) 环上记
\[
 d_j(t)=\int_{t-2\tau}^t e_j(v)dv,\qquad \kappa_j=d_j/\rho,\qquad
 \sum_j\int_{a/2}^{T_*}e_j(v)dv<\infty .
\]
可同时控制所有区间的速度线积分变化和原点位的速度变化。固定 \(0<\gamma<1\)。若 \(\kappa_j>\gamma\Lambda^{-3/4}\)，把这一时刻该环的所有受测点剔除。由 (3)，每时刻、每环的损失至多
\[
 C\Lambda/\rho^2\le (C/\gamma)\Lambda^{7/4} d_j/\rho^3 .
\]
在所有涉及此环的块上 \(2\tau\le C_K(1+S)\rho^3/(\Lambda^2 E_0)\)。先把 \(d_j\) 的窗口放到这个共同上界（下端最早取 \(a/2\)），再对这些不交块的接收时间合计。故 \(j\ge j_0\) 上费用至多
\[
 \frac{C_K}{\gamma E_0}\frac{1+S}{\Lambda^{1/4}}
 \sum_{j\ge j_0}\int_{a/2}^{T_*}e_j(v)dv .
 \tag{13}
\]
其余有限个环合计 \(O_{j_0}(1)\)。先让 \(T\uparrow T_*\)，再令 \(j_0\to\infty\)，得任意固定 \(\gamma\) 的费用为 \(o(S)\)。

在 \(\kappa_j\le\gamma\Lambda^{-3/4}\) 的环上，引理一给全区间最大变化的分解 \(A_j+B_j\)。真实轴向线积分变化除以 \(1+|I|/r\) 若有一次超过 \(\eta/8\)，所有这类半径总宽度至多 \(C_\eta d_j\)。由前稿半径界也可直接用
\[
 \int_{\text{这些半径}} q\,d\pi_t
 \le 9m\ell J^2 C_\eta d_j .
\]
这个粗界含 \(m\rho\) 因子，不能保证在任意大的 \(\Lambda\) 上小。为此对端点检验单独用更直接的全前缀估计。令 \(F(t)\) 为所有环上这些坏半径的并集，\(H(t)=\int_{F(t)}dr/r^3\)。沿半径从 \(r\) 积到无穷，Cauchy 及归一化给
\(r\int W^2dz\le2X\)。故
\[
 \int_{\mathcal A_T\cap\{r\in F(t)\}}q\,d\pi_t
 \le 2m X \int_{F(t)\cap\{r\le1024\Lambda/m\}}\frac{dr}{r}
 \le C\Lambda X\sqrt{H(t)} .
\]
末步将 \(r^{-1}\) 写为 \(r^{-3/2}r^{1/2}\)，\(m=0\) 时左端为零。在 \(j\ge j_0\) 上按 (13) 的同一时间换序，\(\int Hdt\le C_{K,\eta}(1+S)(\Lambda^2 E_0)^{-1}\sum_{j\ge j_0}\int e_j\)，此处 \(H\) 只取这些内环。再对时间用 Cauchy，用 \(\sqrt{(1+S)\mathcal G}\le C B_T\) 和固定外环的有限费用，得 \(o(B_T)\)。这是对同一坏集的估计，没再领取一份梯度。

检验原点位。若真实向内速度在窗口中有一次变化超过 \(\eta p/2\)，则在这些受测点
\[
 q\le C_\eta\rho^{-1}\big(A_j+\min(m,B_j)\big).
\]
用引理一的 \(L^2\) 界、(12) 和 \(B_j\) 的小体积积分界，有
\[
 \int_{\text{这些点}}q\,d\pi_t
 \le C_\eta\left[\sqrt{\ell\kappa_j}
       +(m\rho)^{1/3}\kappa_j^{2/3}+\ell^2\kappa_j\right] J^2 .
 \tag{14}
\]
具体地，\(B_j>C d_j/\rho^2\) 的部分取充分大常数后体积至多 \(C_0\rho^3\)，其上的 \(L^1\) 积分至多 \(C\rho d_j\)。截到 \(m\) 后 \(L^{3/2}\) 范数至多 \(C m^{1/3}(\rho d_j)^{2/3}\)。低部直接用受测质量 \(\le C\rho^2\ell^2 J^2\)。若 \(d_j=0\)，变化为零。

在 (14) 用 \(m\rho\le1024\Lambda\)，\(\kappa_j\le\gamma\Lambda^{-3/4}\)，每时刻至多 \(C\ell\) 环。三项合计的系数被
\[
 C_\eta\big(\sqrt{\gamma}\ell^{3/2}\Lambda^{-3/8}
       +\gamma^{2/3}\ell\Lambda^{-1/6}+\gamma\ell^3\Lambda^{-3/4}\big)
 \le C_\eta'\sqrt\gamma
\]
控制。积分，再令 \(\gamma\downarrow0\)，得到实际失效集合的费用 \(o(B_T)\)。\(\gamma\) 只用于估计，失效条件本身与它无关。

### 4.2 固定本块标签，排除刚出生的情形

在 \(t\) 之前先只看 \(J_t=[\max(q_n,t-\tau),t]\)。因受测点有 \(p>0\)，必有 \(t>q_n\)。在此段上[引理二](variation.md)适用于 \(G-g_n^+\)。它给出真实场与标签场的速度差在同一对端点上的归一化积分变化不超过 \(C_K N^{-1/3}\)，包括任意长度的两侧区间。故充分晚时小于 \(\eta/8\)。与上一节叠加，两个场在 \(J_t\) 上都满足 (7) 的端点式。若 \(q_n\ge t-\tau\)，在 \(q_n\) 标签速度为零，立即矛盾。因此 \(t-\tau>q_n\)。这一步没有把低帽方程越过它的初值向过去延拓。

若速度差在点位上有一次变化超过 \(\eta p/2\)，则 \(q\) 不超过 \(2/\eta\) 倍相应 \(U-U_g\) 的时间最大变化。用引理二的 \(L^2+L^{3/2}\) 分解及 (12)，每环费用至多
\[
 C_{K,\eta}\Lambda^{-1/4}
 \left(N^2\sqrt{\rho\ell}+N^{-1}\right) J^2 .
\]
由 (10) 和 \(\ell^{3/2}\Lambda^{-1/4}\) 有界，合计至多 \(o_{n\to\infty}(1)J^2\)，小量对报告一致。去掉有限早块再积分，即为 \(o(B_T)\)。在其余点，真实场与标签场的向内速度相比时刻 \(t\) 分别损失至多 \(\eta p/2,\ \eta p\)。至此 (7) 的两项都成立。

## 5. 接收在较短窗中仍然存在

先说明 (5) 的 \(\Theta\) 代表什么。用 \(\pi=W^2\) 表示相对 \(\mu\) 的密度，\(\mathbf b=(u^r,u^z)\)，旋流方程给
\[
 (\partial_t-\Delta_3)\pi=-\mathbf b\cdot\nabla\pi+
 4(-U-r^{-2}-\mathcal N')\pi-3|\nabla W|^2 .
 \tag{15}
\]
由 \(|U|\le((u^r)^2+r^{-2})/2\)、(1)、\(\nabla\pi=2W\nabla W\)，得
\[
 D(t)\le C\left(X^2+\int(r^{-2}+|\mathbf b|^2)d\pi_t\right).
\]
沿必要报告，(1) 还给 \(\int_a^T[\int r^{-2}d\pi_t+3X^2/2]dt\le\int_a^T\int (u^r)^2d\pi_tdt-2\mathcal N(T)\)。故 \(D\) 累计可由原接收加权的子午速度平方累计控制。没有从动能推得 \(\Theta=O(1)\)。轴向高速平移会影响固定点的接收。

对 \(s\in[t-\sigma,t]\)，有
\[
 \sup_s\|W(s)-W(t)\|_{2,\mu}^2+
 \sup_s|\mathcal N(s)-\mathcal N(t)|\le C\int_{t-2\sigma}^t D(v)dv .
 \tag{16}
\]
证明是在 \([t-2\sigma,t-\sigma]\) 中选 \(s_0\) 使 \(\sigma X(s_0)^2\le\int_{t-2\sigma}^t X^2\)。由三维热半群 \(P_l=e^{l\Delta_3}\) 的 \(L^1\) 收缩，\(\|\pi(s)-P_{s-s_0}\pi(s_0)\|_1\le\int_{s_0}^sD\)。两个非负数的平方根之差的平方至多为原差绝对值。又由热核下的反三角不等式
\[
 \|\sqrt{P_l W(s_0)^2}-W(s_0)\|_2^2
 \le\int_{\mathbb R^3}K_l(y)\|W(s_0,\cdot-y)-W(s_0,\cdot)\|_2^2dy
 \le C l X(s_0)^2 .
\]
平移时用全三维范数，两侧同除 \(2\pi\)。结合两步对 \(s,t\) 分别使用即得 (16)。这里只取空间积分以后的时间上确界。

若 (8) 在超过 \(\eta\sigma\) 的时间上失败，则 \(\eta^3 W(t)^2\le\sigma^{-1}\int_{t-\sigma}^t|W(s)-W(t)|^2ds\) 于该点。若 \(\mathcal N\) 的变化过大，(16) 亦给整层质量的上界。于是每时每环上剔除费用至多
\[
 C_\eta\frac{\Lambda}{\rho^2}\int_{t-2\sigma}^t D(v)dv .
\]
应用 (5) 中 \(\sigma\) 的第二个上界，合计不交接收块时先放到同一环的最宽窗口，按时间换序。这里 \(t-2\sigma\) 可能早于 \(a\)，故在 \([a/2,a]\) 延用相同的密度和导数，增加固定有限量。在 \(j\ge j_0\) 上得到
\[
 C_{K,\eta}\Theta^{-1}\sum_{j\ge j_0}(1+j)^{-2}
 \int_{a/2}^T D(v)dv
 \le C'_{K,\eta}(1+B_T)\sum_{j\ge j_0}(1+j)^{-2}.
\]
去掉有限外环后得 \(o(B_T)\)。取所有实际条件同时成立的点为 \(D_T^*\)。全部条件都用明确的时间上确界、时间积分或轴向区间上确界。正规前缀上的连续代表和有理端点逼近保证可测性。由此得 (6)–(9)。

## 6. 早期读数会被多少次使用

在 \(I_n\) 和第 \(j\) 环内，令 \(H_{nj}(s,r,z)\) 表示以下非负密度。只有在 \([s,s+\sigma/2]\) 仍在本块和同一标签有效期内，且原点位上两股向内速度均始终至少为 \(1/r\) 时，才取
\[
 H_{nj}(s,r,z)=
 \frac{[\min(v_1(s),v_2(s))-1/r]_+}{r} W(s,r,z)^2 .
\]
其他情况取零。端点在 \(T\) 后的窗口也置零。可以进一步要求在该半段上存在同一对轴向区间，令 (7) 的端点式对两场都成立。为直接用有理端点作可测选取，可把此附加条件的 \(1-\eta\) 换成 \(1-2\eta\)。原 (7) 有严格余量，有限正则时间段上的区间积分可由有理端点一致逼近。

对 \(D_T^*\) 上的点只读 \(s\in[t-\sigma,t-\sigma/2]\)。其中至少 \((1/2-\eta)\sigma\) 的时刻有 \(H_{nj}(s,r,z)\ge(1-\eta)^3 q(t)W(t)^2\)。先对这半个窗口积分，再对整个 \(D_T^*\) 积分并换序。对固定的早期 \((s,r,z)\)，接收时刻 \(t\) 只能在 \([s+\sigma/2,s+\sigma]\) 内。因接收与早期点同块同环，\(\sigma\) 固定，该处被使用的总权重至多为一。故
\[
 (1-2\eta)(1-\eta)^3\mathfrak W(D_T^*)
 \le \sum_{n,j}\int_{I_n\cap[a,T]}\int_{\rho_j<r\le2\rho_j}H_{nj}\,d\mu\,ds .
 \tag{17}
\]
由此把晚接收的需求压到了较早的、已有一段后续持续性的原密度读数上。右侧不要求早期点通过前稿全部检验，更不能把两侧相加当作两笔独立消耗。

## 7. 为什么仍缺一步

若同一半径有这些接收，由 (7) 与 Cauchy，真实场在回看窗每刻都满足
\[
 \int_{\mathbb R} |u^r(s,r,z)|^2 dz\ge (1-\eta)^2/(2r).
\]
所以持续的时间和有效半径共同消耗真实 \(\|u^r/r\|_{2,\mu}^2\)。相交窗口须先取并。仅从 (7) 的保证看，长度 \(\tau\) 的窗在半径 \(\rho\) 附近覆盖宽度 \(w\) 的一批半径时，得到的下界量级是 \(\tau w/\rho^2\)。当 \(w\) 与 \(\rho\) 同阶时，一份抛物时长 \(\rho^2\) 给出的价格仍为 \(\rho\)，沿几何缩小的半径可以相加到有限值。这个量纲检验未给出实现这些窗口的 NS 解。

更直接的尺度核对是
\[
 \frac{\tau}{\rho^2}\le\frac{K N\rho}{\Lambda^2E_0},\qquad
 \tau q(t,r,z)\le \frac{1024 K N\rho}{\Lambda E_0}.
 \tag{18}
\]
在 (10) 的晚块中两者都趋零。这只说明用当前速率乘保证时长所得的数趋零，不能当成速率在窗口内的积分上界。任意固定 \(K\) 均可检验，不允许直接取随报告增长的 \(K\)。式 (17) 约束正功的持续性，既未保证整段净功正，也未证明持续的空间结构必须更换。

下一步可在同一 \((n,j)\) 内从选中点向前回查，直到两场首次失去共同端点或原四次接收转移。将终点处的 \(q\) 乘时长改为实际积分 \(\int [\min(v_1,v_2)-1/r]_+\,ds/r\)，先检验该值能否达到固定正数。若必须频繁更换端点才能累计到这个量，就需对交接前后的接收密度和反向功单独估计。单纯提高 (5) 的固定倍数不改变 (18)。
