# 低振幅出生、径向扩散时间与有符号接收

2026-12-17，NS-01。基准 ef7c646e7a9bf56b77f11b47b9c1090518ba3a49。承接 [#418 的高旋流接收及式 (8)–(9)](../quartic-high-swirl-receiver-20261217/README.md)、[#416 的真实时间带与出生分组](../quartic-chronological-reuse-20261216/README.md)。固定同一条全空间、无外力、黏性一、有限能量的光滑轴对称强解，初值属 \(H^k,\ k\ge3\)，从正规截点 \(a\) 到候选有限首次奇异时刻 \(T_*\)。保留非零旋流分支的完整正则前缀。以下估计无需全局环量界。

#418 留下低振幅出生上的合计伴随是否过大的问题。本稿在全部滞后和全部半径上取得一项排除结果。始终停留在出生半径固定倍数范围的传播，可以用实际径向梯度估计，即使外向应变很大也成立。对第 3 节覆盖的出生，剩余路径要么终点半径比变大，要么在整段中跨过更宽的半径范围，并在越来越长的径向扩散时间内使平均 \(ru^r\) 逼近 \(2\)。估计使用有限物理能量和一份接收角向耗散。

## 1. 实际路径的量与结论

令 \(h_s=T_*-s,\ S(T)=\log((T_*-a)/h_T)\)，\(t_m=T_*-(T_*-a)4^{-m}\)，\(h_m=T_*-t_m,\ I_m=[t_m,t_{m+1})\)。下文 \(m\) 按出生时刻落入的 \(I_m\) 编号。#416 已移除的整时段保留其原有求和次序。记 \(f=u^\theta,\ w=f^2,\ V=\int w^2d\mu,\ E=\int |u(a)|^2d\mu,\ d\mu=r\,dr\,dz,\ b=u^r e_r+u^z e_z,\ U=u^r/r\)。取 #418 的真实高振幅密度 \(\rho_A\)，记
\[
 j_A(v)=\int \rho_A(v)/r^2\,d\mu,\qquad
 {\cal J}_A(T)=\int_a^T j_A(v)\,dv .
\]
它满足 \(\int\rho_A d\mu\le1\)，且 \(j_A\le d_A\le d+J_A\)。这里 \(d=D_4/V\)，\(J_A=(1-\theta)d_A\) 是 #418 的归一化费用。角向分量本身已有足够份额。记 \(d_\angle=V^{-1}\int w^2/r^2\,d\mu\) 及 \(k=k(t)\) 为 #418 的接收阈值，则
\[
 d_\angle+(1-\theta)j_A
 =j_A+\frac1V\int\frac{w\min(w,k)}{r^2}\,d\mu\ \ge j_A .
\]

由出生点 \(x\) 在时刻 \(s\) 出发，以同父的 \(b\) 解三维扩散 \(dX_t=b(t,X_t)dt+\sqrt2\,dW_t\)。令 \(R_t=|(X_t)_\perp|,\ r=R_s>0\)。对 \(s<v\) 定义
\[
 I=\int_s^v U(t,X_t)\,dt,\qquad Q=\int_s^v R_t^{-2}dt,\qquad
 \ell=\log(R_v/r),\qquad D=I-\ell-2Q .
\]
\(R_v\) 是扩散终点的半径，终点还要施加 Hodge 核才能与实际 \(\rho_A(v)\) 配对。这里的路径属于真实漂移的伴随表示。定义
\[
 H_0=I-Q+\log(1+Q),\qquad
 H_1=\ell+\tfrac32\log(1+Q)-\frac{D^2}{4(1+Q)},\qquad H=\min(H_0,H_1).
 \tag{1}
\]

定义 \(\mathscr O=\sup_{s\le t\le v}|\log(R_t/r)|\)。对每个出生块给定 \(\kappa_m\ge0\)。选取满足以下任一个条件的路径，
\[
 H\le\kappa_m,\qquad\text{或}\qquad
 \ell\le\kappa_m/2\ \ \text{且}\ \ \mathscr O\le e^{\kappa_m/2}.
 \tag{1a}
\]
给定可测出生集合 \(\mathcal D\)，令 \(C_{\rm sel}\) 为 #416 留存压缩功中出生在 \(\mathcal D\)、路径满足 (1a) 的部分，沿用原 \(q_n,\bar q_n,L_n\) 和 #418 的终端。定义
\[
 B(T)=\sum_{m:t_m<T}e^{2\kappa_m}\sqrt{h_m}
 \int_{I_m\cap[a,T]}\!\int_{\mathcal D(s)} w\,|\partial_z f|^2d\mu\,ds .
\]
存在与漂移、半径、报告及参数函数 \(A\) 无关的常数 \(C\)，使
\[
 \boxed{\quad |C_{\rm sel}(T)|\le C\sqrt{B(T)\,{\cal J}_A(T)} .\quad} \tag{2}
\]
同一上界适用于这些路径的更小可测子集。可在这一估计内对所选项取绝对值。其余功继续使用全部原符号。

## 2. 物理三维伴随和整段求和

**角向扩散直接约束出生侧的范数。** 记 \(p_v(s)=S_b(v,s)^{*,5}\partial_z(-L_5)^{-1}(\rho_A(v)/r^2)\)，\(L_5=\partial_{rr}+3r^{-1}\partial_r+\partial_{zz}\)。其五维伴随方程含 \(+2U\)。乘一次 \(r\)，令 \(k_v=r p_v\)，逐项求导得
\[
 -\partial_s k_v=(\Delta_3+b\cdot\nabla+U-r^{-2})k_v .
 \tag{3}
\]
因此 \(p_v(s,x)=r^{-1}\mathbb E_{s,x}[e^{I-Q}k_v(v,X_v)]\)。出生在轴上的情形为物理零测集。在正规紧前缀上 \(b,U\) 有界。原三维扩散自 \(r>0\) 出发几乎处处避开轴，横向二维布朗运动的点极性经有界漂移的局部换测度保持。也可先在有内外边界的圆筒停住，耗散势取单调极限。实际 \(k_v=O(r)\) 的轴正则性选取这一解。文献中的原真实配对和常用扩散表示分别见 [Shahmurov v1 命题 6.5–6.7](https://arxiv.org/html/2610.24142v1#S6) 与 [扩散过程和 Feynman–Kac 公式](https://maxim.ece.illinois.edu/teaching/spring23/SDE_book.pdf#page=59)。

写 \(g_v=|k_v(v)|\)。半径 \(\rho\)、轴位置 \(z_0\) 的单位接收环在 \(r p_v(v)\) 中产生的核，在径向尺度 \(\rho\) 的缩放因子为 \(\rho^{-3}\)。单位环近处，五维的一阶 Newton 核在三维角球面上平均后至多为二维距离的倒数。这来自 \(\int_0^1 u^2(d^2+u^2)^{-2}du\le C/d\)。远场乘 \(r\) 后至多为三维距离的负三次幂，离环的有界区域内有界。因此单环的物理 \(L^{3/2}(d\mu)\) 范数至多 \(C/\rho\)。对真实接收作 Minkowski 和质量至多一的 Cauchy–Schwarz，得
\[
 \|g_v\|_{3/2,\mu}\le C\int r^{-1}\rho_A(v)d\mu\le C\sqrt{j_A(v)} .
 \tag{4}
\]
这使用同一份角向接收矩。[此前对物理终端环的估计](../quartic-diffusion-annulus-receiver-20261214/README.md)

**同时估计全体路径系数。** Itô 公式给 \(\ell=I+\sqrt2\int_s^v R_t^{-1}e_r(X_t)\cdot dW_t\)。对任意实数 \(q\)，正的局部指数鞅为
\[
 M_q=\exp(q(I-\ell)-q^2 Q).
\]
给定 \(\delta>0\)，正算子 \(T_{q,\delta}(s,v)g=\mathbb E_{s,x}[M_qe^{-\delta Q}g(X_v)]\) 在离轴有界圆筒停住后对应漂移 \(b-2q e_r/r\)、势 \(-\delta/r^2\) 及零边界；对非负终端沿圆筒穷竭取极限。换测度只需停住的鞅。该漂移在离轴区域三维无散。Dirichlet 能量和 \(L^1\) 收缩因此有独立于圆筒和 \(q\) 的常数。具体地，反向时间 \(\tau=v-s\) 的平方半能量导数至多为 \(-\|\nabla T_{q,\delta}g\|_2^2-\delta\|T_{q,\delta}g/r\|_2^2\)。边界上的输运项为零。三维 Nash 作用于零延拓给 \(L^1\to L^2\) 的 \(\tau^{-3/4}\) 界，与 \(L^2\) 收缩插值得 \(L^{3/2}\to L^2\) 的 \(\tau^{-1/4}\) 界。在年龄 \(d/4\) 处应用平滑，随后积分能量，得到
\[
 \left\|r^{-1}T_{q,\delta}(s,v)g\right\|_{L^2_{s,\mu}(d/2\le v-s\le d)}
 \le C\,\delta^{-1/2}d^{-1/4}\|g\|_{3/2,\mu}.
 \tag{5}
\]
若壳非空，年龄 \(d/4\) 仍在原正规区间内。非负终端取极限用单调收敛或 Fatou。这里的 Nash 步骤只使用无散和已有能量。[无散漂移的 Nash 估计](https://mathweb.ucsd.edu/~zlatos/Papers/div-free-drifts_7.pdf#page=2)

取 \(q=1+y\)，用 \(\pi^{-1/2}e^{-y^2}dy\) 平均 \(M_q\)。高斯配平方给精确值
\[
 G=\frac{e^{I-\ell-Q}}{\sqrt{1+Q}}\exp\!\left(\frac{D^2}{4(1+Q)}\right).
\]
于是当 \(H\le\kappa_m\) 时，
\[
 e^{I-Q}\le e^{\kappa_m}\frac{1+G}{1+Q} .
 \tag{6}
\]
两种选择分别用 \(M_0=1\) 及 \(G\)。再用 \((1+Q)^{-1}=\int_0^\infty e^{-\delta}e^{-\delta Q}d\delta\)。式 (5) 对所有 \(q\) 统一，且 \(\int_0^\infty e^{-\delta}\delta^{-1/2}d\delta<\infty\)。故 (6) 的比较算子，除以出生半径 \(r\) 后，在整壳的 \(L^2_{s,\mu}\) 范数至多为 \(C e^{\kappa_m}d^{-1/4}\sqrt{j_A(v)}\)。同样控制原路径积分在任何更小标记上的绝对值。真实源的漂移与终端始终取 (3)；辅助算子用来给这一部分定量上界。

**在同一环带内传播。** 对 (1a) 的第二种情形，使用精确等式 \(e^{I-Q}=e^\ell M_1\)。对每个 \(m\) 置 \(W=1+e^{\kappa_m/2}\)，任选固定参考长度 \(r_0>0\)，按 \(\log(r/r_0)\in[jW,(j+1)W)\) 给出生点编号。在该项中整条路径都留在扩大的开环带 \(\Omega_j=\{(j-1)W<\log(r/r_0)<(j+2)W\}\)。以 \(T^{\Omega_j}_{1,0}\) 记在其两侧杀死的 \(q=1\) 比较传播。出生位于第 \(j\) 带时，该项的 \(|p_v|\) 至多为
\[
 e^{\kappa_m/2}r^{-1}T^{\Omega_j}_{1,0}(s,v)(g_v\mathbf1_{\Omega_j}).
\]
对两侧零迹函数 \(u\)，在 \(y=\log(r/r_0)\) 上用一维 Dirichlet Poincaré，随后沿 \(z\) 积分，得
\[
 \|u/r\|_{2,\mu}\le (3W/\pi)\|\partial_r u\|_{2,\mu}.
\]
在 (5) 的能量论证中改用这一条和原有的梯度耗散，即使 \(\delta=0\) 也得壳上界 \(C W d^{-1/4}\|g_v\mathbf1_{\Omega_j}\|_{3/2}\)。出生带两两不交，扩大的终端环带重叠至多三次，故 \(\sum_j\|g_v\mathbf1_{\Omega_j}\|_{3/2}^2\le 3^{4/3}\|g_v\|_{3/2}^2\)。合计所有出生半径后仍得到 \(C e^{\kappa_m}d^{-1/4}\sqrt{j_A(v)}\)，因为 \(e^{\kappa_m/2}W\le2e^{\kappa_m}\)。这一项对路径上的 \(I\) 和 \(Q\) 均没有上界要求。两类有交集时只归入一类；两项的常数合并后再分配角向费用。

**合到所有报告。** 原受测功为出生梯度 \(-2 f f_z\) 与 \(p_v(s)\) 的配对，含 #416 的原出生时间与幅度指标。对每个 \(s\in I_m,\ v\in I_n,\ s<v\)，有 \(n\ge m\)。记 \(B_m\) 为 \(B(T)\) 的第 \(m\) 项，\(j_n=\int_{I_n\cap[a,T]}j_A\)。若 \(n\ge m+2\)，则 \(3h_m/16\le v-s\le h_m\)。用固定有限个 (5) 的壳、出生侧 Cauchy–Schwarz 及 \(\int_{I_n}\sqrt{j_A}\le C\sqrt{h_nj_n}\)，费用至多 \(C2^{-(n-m)}\sqrt{B_mj_n}\)。这里及以下时间积分均与报告相交。

若 \(n=m,m+1\)，将 \(v-s\) 分为 \([d/2,d]\)，\(d=2^{-i}h_m,\ i\ge0\)。在固定 \(v\) 的壳上先用 (5)，再对 \(v\) 用 Cauchy–Schwarz。每一出生时刻可在该壳被长度至多 \(d\) 的接收时段读取。Fubini 给的 \(d^{1/2}\) 乘以 (5) 的 \(d^{-1/4}\)，所得 \(d^{1/4}\) 可和。这两块的上界为 \(C\sqrt{B_mj_n}\)。在块序号上用 \(\sum_{k\ge0}2^{-k}=2\) 的 \(\ell^2\) 卷积上界即得 (2)。本估计在 #416 留存部分上进行，未重新切分该稿已经以段内相消结算的早出生。

同一论证也给出 #418 所问范数的一项直接上界。令 \(P^A_{\rm sel}\) 为同一选定部分在原出生空间中的合计伴随，包含原来的 \(\sqrt{V(s)/3}\)。在上面的双线性估计中以任意 \(L^2_{s,\mu}\) 测试函数乘 \(\sqrt{V/3}\) 代替 \(f f_z\)，得到
\[
 \|P^A_{\rm sel}(T)\|_2^2
 \le C {\cal J}_A(T)\sup_{m:t_m<T}
  \left(e^{2\kappa_m}\sqrt{h_m}\sup_{I_m\cap[a,T]} V\right).
 \tag{7}
\]
例如固定 \(\kappa_m=\kappa\)，若 \(\sqrt{h_m}\sup_{I_m\cap[a,T]}V=O(1+m)\) 且 \({\cal J}_A(T)=O(S(T))\)，(7) 给所选路径的合计范数 \(O(S(T))\)。这些增长假设并非动能等式的结论。式 (2) 直接控制功时可以用出生处的实际振幅和梯度。

## 3. 可由物理耗散支付的出生，及剩余路径

取 \(b_m=E^{-1}\int_{I_m}\|\partial_z f\|_{2,\mu}^2dt\)，则 \(\sum b_m\le1/2\)。取
\[
 d_m=(2^{-m}+\sum_{k\ge m}b_k)/2,\qquad
 a_m=d_m^{-1/4},\qquad \kappa_m=\tfrac18\log(1/d_m).
\]
这些事后阈值依同父完整物理耗散尾选择。\(a_m,\kappa_m\) 均趋于无穷。将 (2) 用于满足
\[
 E\sqrt{h_m}\, w(s,x)\le(1+m)a_m
 \tag{8}
\]
的出生，或与 #418 的 \(D_L=\{w\le LV/E\}\) 的交。此时
\[
 B(T)\le\sum_{m\le n(T)}(1+m)b_m/\sqrt{d_m}=o(1+S(T)).
 \tag{9}
\]
这里 \(n(T)\) 是报告所在的原时间块。因为 \(b_m\le2(d_m-d_{m+1})\)，有 \(\sum b_m/\sqrt{d_m}\le4\sqrt{d_0}\)，再分固定前段与任意小尾和即可。若对实际块有 \(\sqrt{h_m}\sup_{I_m}V=O(1+m)\)，则每个固定 \(L\) 的整个 \(D_L\) 在晚期都符合 (8)。无该假设时，(8) 以外的出生仍进入原功。对整个 \(D_L\) 也可直接用实测的 \(B(T)\) 检验 (9)。

令 \(C_{\rm rest}\) 为扣去选中贡献后的其余留存压缩，含固定早段或相差同一个有界早段。定义 \(C_{\rm rest}\) 时继续以实际终端符号合计，平方展开中的各次接收交叉由这同一线性配对决定。由 (2)、(9)，存在只依出生支出的 \(\varepsilon(T)\to0\)，使
\[
 |C_{\rm sel}(T)|\le \varepsilon(T)[1+S(T)+{\cal J}_A(T)].
\]
例如取 \(C\sqrt{B(T)/(1+S(T))}\)，再用平方均值不等式。若 \({\cal J}_A=O(S)\)，该部分功本身是 \(o(S)\)。一般情况下由 \(j_A\le d_A\le d+J_A\) 只划出原角向费用的趋零比例。因此首次奇异仍要求
\[
 \limsup_{T\uparrow T_*}
 \frac{C_{\rm rest}(T)-\int_a^T [d+J_A-\varepsilon(T)j_A]\,dt}{S(T)}
 \ \ge\ \frac18 .
 \tag{10}
\]
轴向、径向负项保留。费用由同一份接收角向项承担；当 \({\cal J}_A/S\) 无界时，式 (10) 中的返还项须保留。上述常数和 \(\varepsilon\) 对 #418 的非降参数族统一，可在该稿 (6a) 的同一列报告上比较。一路采用 #414 移动出生起点，本次只传递斜率检验。[原四次判据](https://arxiv.org/html/2610.24142v1#S1.Thmtheorem1)

在 (8) 内，未被 (2) 处理的路径有 \(H_0,H_1>\kappa_m\)。因 \(Q\ge\log(1+Q)\)，必有 \(I>\kappa_m\)。如果 \(\ell>\kappa_m/2\)，扩散终点半径与出生半径的比已超过 \(e^{\kappa_m/2}\)。其余路径满足 \(\ell\le\kappa_m/2\)，由 (1a) 的环带估计，必有 \(\mathscr O>e^{\kappa_m/2}\)。还可将 \(H_1>\kappa_m\) 展开，得到
\[
 \begin{split}
 &Q>e^{\kappa_m/3}-1,\qquad |\ell|\le\tfrac32\log(1+Q),\\
 &|I-2Q|\le \tfrac32\log(1+Q)+\sqrt{6(1+Q)\log(1+Q)} .
 \end{split} \tag{11}
\]
所以在第二种情形，\(Q\to\infty,\ I/Q\to2\)，其中 \(I/Q\) 是以 \(dt/R_t^2\) 加权的 \(R_tu^r(t,X_t)\) 平均。两种情形都要求径向尺度跨度随出生变晚而无界。若两端满足 \(|\ell|\le\kappa_m/2\)，则大跨度必在中途发生；若终点半径大幅缩小，最大跨度也可能出现在终点。系数 \(2\) 来自 (6) 中的指数鞅及角向黏性，式 (11) 只约束第二种情形中的平均量。

还有一个对照。对 (11) 的充分晚出生，\(I^2/Q\ge Q\)，Cauchy–Schwarz 给 \(\int_s^v|u^r(t,X_t)|^2dt\ge Q\)。原三维无散漂移的**无权**扩散保持物理体积，故对固定 \(s,v\) 有
\[
 \int \mathbb P_{s,x}(\text{满足 (11) 的剩余路径})\,d\mu(x)
 \le \frac{E(v-s)}{e^{\kappa_m/3}-1}.
 \tag{12}
\]
共同周向常数已约去。计算实际读数时也可用 \(e^{I-Q}=e^\ell M_1\)，直接在轴端杀死的 \(q=1\) 比较传播中保留半径比和有符号终端。式 (12) 用的是原无权体积概率。下一步可在 (1a) 的扩张环带**首次离开**时作强 Markov 分解，估计离开后到同一 Hodge 终端的有符号读数。大终点半径比、超出 (8) 的出生仍要分别保留。

正比较方法自身也有边界。在标量组 \(\ell=0,\ I=2Q\) 上，对任意正混合 \(\lambda(dq,d\delta)\)，若 \(\delta>0\) 且 \(\int\delta^{-1/2}d\lambda<\infty\)，则
\[
 \frac{\int M_q e^{-\delta Q}d\lambda}{e^{I-Q}}
 =\int e^{-((q-1)^2+\delta)Q}d\lambda=o(Q^{-1/2}).
\]
这里用 \(\sup_{x\ge0}\sqrt{x}e^{-x}<\infty\) 和支配收敛。因此只重新选取具有 (5) 有限总成本的固定正混合，无法以一致常数控制这一标量组。这个结论解释了为什么研究环带离开后的符号或额外物理控制有意义。该标量组没有构造 NS 首次奇异历史。

## 4. 实质进展与证据

相对 #418，本次取得了 (7) 的范数上界和 (2) 的全时间带配对估计。对 (8) 范围内的出生，单个固定倍数环带内持续传播已可结算。余下而终点半径未大幅增加的路径，必须同时有很大的径向跨度、长扩散时间和 (11) 的平均应变。真实解能从它们取得多少有符号功仍待估计。单一物理源是否必然切换、严格小于 \(1/8\)、原 \(\Xi\) 的 \(P_c/256+C\)、续解桥与同族 Hall 均待证明。

连续估计由会话内解析推导，待外部独立复核。[核验记录与标量任务](verification.md)
