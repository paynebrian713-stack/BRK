# 原整窗有符号余功的轴向频带

2026-12-09（Asia/Shanghai），NS-01 / Ξ。基准 1c927fc8a54f4b99e84e98f1e30d73e00ece2029。承接 [#375 的完整有符号目标](../../ns-breakthrough-direction-audit-20261209.md)、[#359 的同窗核恢复](../xi-signed-sector-and-swirl-transport-defect-20261209/README.md)及[#204 的真实旋流历史](../true-terminal-drift-and-circulation-defect-20261204.md)。回读并发的[质量边界占用](../xi-mass-boundary-occupation-20261209/README.md)。本轮直接在原整时间组付掉两侧轴向频率，再对留下的频带合并实际历史投影与负自配对；无需逐个移动门边界处理。连续推导待独立复核。BRK 在线返回 429，未刷新形式验收。

## 1. 同一实际端点与同一窗口预算

保留原三维全空间、无外力、黏性一、有限能量、有界环量严格轴对称强父解，以及原 \(B,\eta_t(s),P_c,k,\ell\) 和全段实际传播 \(S_b(t,s)\)。在原晚窗 \(W=[b_0,T]\) 取 \(w_t(s)=\mathbf1_B(t)\eta_t(s)\)，可再用 \(0\le\theta(s,t)\le1\) 乘入原时间组。令
\[
 Q=F^2,\quad H_k=(Q-k^2)_+,\quad G_0=\partial_zQ,\quad G_k=\partial_zH_k,\quad
 A=-\Delta_5,\quad d\mu=r\,dr\,dz,\quad dm_5=r^3\,dr\,dz .
\]
用同一个实际接收，先按 #359 (1) 把空间掩码恢复一次，得到
\[
 {\cal W}^{0}(W)=-\int_{b_0\le s<t\le T} w_t(s)
     \langle G_0(s),T_{s,t}\mathscr P G_k(t)\rangle_\mu\,ds\,dt,\qquad
 \mathscr P h=r^2A^{-1}(h/r).
\tag{1}
\]
对足够晚的固定正规 \(b_0\)，原 \(\mathcal R_0(W)\) 与 (1) 差至多
\(\epsilon P_c(W)+C_{\epsilon,b_0}\)，统一于 \(T\)。以下所有改变都在同一 (1) 上作互补轴向 Fourier 分解。原 \(B\) 与 \(Q_n,B_n\) 不在分解后重算。

## 2. 轴向 Newton 核的精确质量与两侧频率费用

用 #289 (2) 的角平均归一化，设 \(R\) 为读点半径，\(\rho\) 为源圆环半径。正偶核满足
\[
 \int_{\mathbb R} K(R,\rho,\xi)\,d\xi
  =\frac12\min(\rho,R^2/\rho)\le \frac{\rho}{2}.
\tag{2}
\]
证明时可先对称截在 \(|\xi|<L\)，减去分母中的轴向同项以利用 \(\langle\cos\vartheta\rangle=0\)，再令 \(L\uparrow\infty\)。此时轴向积分的非恒定角项为 \(-\log(R^2+\rho^2-2R\rho\cos\vartheta)\)。令 \(h=\min(R,\rho)/\max(R,\rho)\)。对 \(h<1\)，\(-\log|1-he^{i\vartheta}|^2=2\sum_{m\ge1}h^m\cos(m\vartheta)/m\)，仅首项进入余弦平均，给出 \(Rh/2\)。\(h=1\) 用对数奇性的可积性取极限，或以 \(-2\log|2\sin(\vartheta/2)|\) 的同一首谐波核对。正配对保证轴向积分可单调取极限。标准角核见 [#289 (2)](../xi-whole-gate-axial-sign-20261206/README.md) 和 [Gallay–Šverák，§2](https://cml.centre-mersenne.org/item/10.5802/cml.25.pdf#page=7)。

取一个固定光滑、实偶的频率函数 \(\chi\)，在 \(|\xi|\le1\) 为一，在 \(|\xi|\ge2\) 为零，按 \(|\xi|\) 非增，值域 \([0,1]\)。用 \(\Pi_\lambda\) 表示轴向符号 \(\chi(\xi/\lambda)\) 的乘子。记
\[
 N(t)=\int rH_k(t)\,d\mu,\qquad A_k(t)=\int r|G_k(t)|\,d\mu.
\]
由 (2) 和 \(\|\partial_z\check\chi_\lambda\|_\infty\le C\lambda^2\)，原实际传播的 \(L^\infty(d\mu)\) 收缩给
\[
 \|T_{s,t}\mathscr P\partial_z\Pi_\lambda H_k(t)\|_\infty
       \le C\lambda^2N(t).
\tag{3}
\]
在高频一边，卷积核积分为一、带有限一阶绝对矩。轴向 \(L^1(r\,d\mu)\) 平移界直接给
\[
 \int r|(1-\Pi_\Lambda)H_k(t)|\,d\mu
       \le C A_k(t)/\Lambda .
\]
对 \(\phi=(1-\Pi_\Lambda)H_k(t)\) 用原角向一阶 Newton 核和实际 Nash，
\(\|T_{s,t}\mathscr P\partial_z\phi\|_\infty\le C\int r|\phi|d\mu/(t-s)\)。#287 的质量估计在这里按核绝对值应用，允许这份 \(\phi\) 变号。于是
\[
 \|T_{s,t}\mathscr P\partial_z(1-\Pi_\Lambda)H_k(t)\|_\infty
       \le \frac{C A_k(t)}{\Lambda(t-s)}.
\tag{4}
\]
(3)、(4) 都在实际物理传播的终端分频，未将乘子交换穿过 \(S_b\) 或 \(T_{s,t}\)。还可在实际出生后留出 #287 的短缓冲 \(cM_j^{-2}\le(t-s)/4\)，分别在其末端用上述两界，再以初段轴存活率读回 \(s\)。这样两式的逐点右端均可再乘 \(C\chi_j(r)\)，\(\chi_j=\min(1,M_j^2r^2)\)。[原带符号终端与源物理估计](../xi-receiver-prefix-and-curvature-20261206/README.md)

定义两项原出生行读数
\[
 n_\eta(s)=\int_s^{T_*}\mathbf1_B(t)\eta_t(s)N(t)\,dt,\qquad
 a_\eta(s)=\int_s^{T_*}\mathbf1_B(t)\eta_t(s)\frac{A_k(t)}{t-s}\,dt .
\tag{5}
\]
两者可用同父完整前缀。固定正规 \(s\) 时，\(\int N,\int A_k<\infty\)，且原 \(t-s\ge c_b/M_j^2\)，故它们有限。在后续有限 \(W\) 只限制两个时间端，不更改 (5)。对固定预留 \(\epsilon>0\) 和适当通用 \(C_1,C_2\)，取
\[
 L_s=\sqrt{\frac{\epsilon}{2C_1 n_\eta(s)}},\qquad
 U_s=\max\!\left\{L_s,\frac{2C_2 a_\eta(s)}{\epsilon}\right\}.
\tag{6}
\]
零 \(n_\eta\) 的行终端原本为零，可取 \(L_s=U_s=1\)。由原 \(\int |G_0(s)|\chi_j\,d\mu\le C\min\{D_c(s),M_j\int r|G_0(s)|d\mu\}=C D_j^*(s)\)，(3)、(4) 合计支付 \(\epsilon\int_W D_j^*(s)ds\le\epsilon P_c(W)\)。这里 \(C_1,C_2\) 吸收实际核常数。这包括所有对角、邻档以及远隔实际时间组，未经任何移动边界换元。

余下实偶符号是
\[
 m_s(\xi)=\chi(\xi/U_s)-\chi(\xi/L_s)\ \in[0,1].
\tag{7}
\]
它只支持在 \(L_s<|\xi|<2U_s\)。若 \(a_\eta(s)\sqrt{n_\eta(s)}
 \le (2C_2\sqrt{2C_1})^{-1}\epsilon^{3/2}\)，则 \(U_s=L_s\)，这整条出生行没有频带余功。这不是由有限物理尾量统一推出的：例如 #357 的几何晚档标量检验中，固定档差 \(g\) 时 \(n_\eta\) 可为 \(K4^{-g}M_j^{-2}\) 量级，\(a_\eta\) 可为 \(K2^{-g}M_j\) 量级，乘积未必小。在同步搬运原阈值的 NS 缩放下，\(a_\eta(s)\) 按逆长度变化，\(n_\eta(s)\) 按长度平方变化，故这个乘积无量纲。该日程仍只检验非负边缘数据，无法给实际中频净功的符号。[#357 深开门检验](../xi-joint-prefix-birth-time-density-20261209/README.md#4-深入打开的门是否已经能付清)

## 3. 剩余频带先合并真实出生，再使用负自配对

沿用原 \(q_t=A^{-1}G_k(t)\)、\(z_t=A^{-1}(G_0(t)-G_k(t))\)，写 \(p_{s,t}=A^{-1}S_b(t,s)G_0(s)\) 。用 \(\mathfrak a\) 和实空间 \(\mathscr H\) 表示 #199、#359 的同一带权能量：
\[
 \mathfrak a(p,q)=\int(r^2\nabla p\cdot\nabla q-rp\,q_r)\,dr\,dz,\qquad
 \mathfrak a(q,q)=\|q\|_{\mathscr H}^2,\quad
 |\mathfrak a(p,q)|\le(2/\sqrt3)\|p\|\|q\|.
\]
这些形式在轴向 Fourier 下精确对角，原因是权与 \(z\) 无关、导数和乘子可交换。只在 \(t\) 的实际切片上用此事实。对每个 \(t\) 令
\[
 b_t(\xi)=\!\int_{b_0}^{t}w_t(s)m_s(\xi)\,ds,\qquad
 \begin{cases}
 \widehat P_t(r,\xi)=b_t(\xi)^{-1/2}\displaystyle\int_{b_0}^{t}
                      w_t(s)m_s(\xi)\widehat p_{s,t}(r,\xi)\,ds,\\
 \widehat Q_t(r,\xi)=\sqrt{b_t(\xi)}\,\widehat q_t(r,\xi),\\
 \widehat Z_t(r,\xi)=\sqrt{b_t(\xi)}\,\widehat z_t(r,\xi).
 \end{cases}
\tag{8}
\]
\(b_t(\xi)=0\) 时三个分量取零。符号实偶，三个切片为实场。每个 \(\xi\) 的径向势能量用 Cauchy–Schwarz，
\(\|P_t\|_{\mathscr H}^2\le\int w_t(s)\|m_s(D_z)^{1/2}p_{s,t}\|_{\mathscr H}^2 ds\)，因此 (8) 在所有正规前缀上合法。其余两量由 \(b_t(\xi)\le t-b_0\) 控制。对整个频带的净作用，按 (8) **先在同一频率合并全部真实出生**，
\[
 {\cal W}_{\rm band}(W)=-\int_W\mathfrak a(P_t,Q_t)\,dt
  =\int_W\left[\mathfrak a(D_t,Q_t)-\|Q_t\|_{\mathscr H}^2
                           -\mathfrak a(Z_t,Q_t)\right]dt ,
 \qquad D_t=Q_t+Z_t-P_t .
\tag{9}
\]
原负自能在频带上恰按 \(b_t(\xi)\) 保留一次。如果先对每个出生行作平方，便会改掉 (8) 的实际同频合计。这里也没有把频带当作一份额外物理耗散。仍有
\(\int_W\|Z_t\|^2dt\le (T_*-a)k^2\int_a^{T_*}N_Q(t)dt<\infty\)，沿用原固定接收阈值界。由 Young 只付这一项，加回 (3)、(4) 及 #359 的一次恢复费用，得到
\[
 \boxed{\quad
 \mathcal R_0(W)\le 2\epsilon P_c(W)+C_{\epsilon,b_0}
      +\int_W\left[\mathfrak a(D_t,Q_t)-\tfrac34\|Q_t\|_{\mathscr H}^2\right]dt .
 \quad}
\tag{10}
\]
同时 \(|\mathcal R_0(W)-{\cal W}_{\rm band}(W)|\le 2\epsilon P_c(W)+C_{\epsilon,b_0}\)。保留后一条时可用 \(-\mathfrak a(P_t,Q_t)\) 原样验收。

例如令 \(\mathcal B_{\rm band}\) 为在 (8) 中两势均非零、其归一化 \(\mathscr H\) 相关性低于 \(1/2\) 的实际接收时刻。#359 判号作用于同一 \(P_t,Q_t\)，在这个集合以外净功非正。若原预算失效，#352 在固定晚截点后可预设超额超过 \(C_{\epsilon,b_0}\)。取 \(2\epsilon<1/256\)，便能要求
\[
 \int_{W\cap\mathcal B_{\rm band}}\![-\mathfrak a(P_t,Q_t)]dt
 \ \ge\ (1/256-2\epsilon)P_c(W)+K
\]
对预设的 \(K>0\) 成立。这里对该集合的净功仍保留其内部负作用。这个必要条件同时要求频率落在真实 (5) 决定的区间，以及相对于同一接收有实际失配；它不宣称逐时不对齐本身足以爆破。[原任意超额抽取](../xi-whole-window-source-pair-renewal-20261209/README.md)

## 4. 下一项在同一真实联合源上验收

设 \(\Sigma\) 为 #204 (5) 的实际 \(D_bG_0\)。把 (8)–(9) 的 \(D_t\) 用 Duhamel 还原，经 \(s,v\) 交换，
\[
 \mathfrak a(D_t,Q_t)
 =\int_{b_0}^{t}\left\langle\Sigma(v),T_{v,t}\mathscr P
       \left[\int_{b_0}^{v} w_t(s)m_s(D_z)G_k(t)\,ds\right]\right\rangle_\mu dv .
\tag{11}
\]
这是保留实际符号的 #204 接收历史。终端频带只在 \(t\) 取，\(v\) 到 \(t\) 仍走全段实际漂移，因而既不漏掉轴向剪切，也不要求门边界可逆。#204 (6) 的环量压缩—应变约消可在合计后的同一个伴随上使用。它和 (9) 的负自配对须在同一个候选窗一同验收。

**实质进展。** 原完整有符号预算的两侧轴向频率获得了统一小份额，中间频带有合计后的确切负自配对及同父必要相位。它为真实联合源的检验排除了整类频率，同时保留了可从真实历史移入的轴向能量。此步尚未证明 (10) 的中频有符号累计低于原系数，原续解桥及同族 Hall 也仍开放。下一有限项优先检验 (11) 中实际轴向输运对该频带的供给，比较同一接收的负自能。若依然只有未付的正包络，按 #375 转向一个已写清终点的独立延拓验收，不把频带估计数量计作全局进度。

有限复算检查 1,440 组零轴频率的径向方程与跳量、39,760 组频带截止次序和 765,625 组同频实双线性合计与一次负自能。连续角向积分、物理 Nash 与谱势的组合仍为解析推导。
另对 49 组含圆环重合的半径，用角向中点求和核对 (2) 的归一化，最大相对差 4.23e-5。这项数值检查没有作为区间证书。
