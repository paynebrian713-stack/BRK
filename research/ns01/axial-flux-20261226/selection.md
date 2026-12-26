# 固定原接收，在哪些环层的哪些时窗检验补给

2026-12-26 · NS-01 · [判断](README.md) · [圆盘收支](disk.md) · [时窗内上界](bootstrap.md)

## 1. 沿用上轮量词，去掉一项假设

[原筛选](../signed-stress-20261226/slice.md) 中，假想有限首次奇异下取正截点 \(a\)，\(X(T)=\int_a^T V^2dt\to\infty\)。在已选的 \(V>\lambda\) 分量 \(J\) 上，保留 \(I=[s,u]\)，\(V(s)=\lambda\) 和原接收环带内半径 \(d\)。在该分量 \(2\lambda<V\le4\lambda\) 档内的用时为 \(\ell\)，对 \(X\) 贡献为 \(Z_J\)。\(W_0(t)\) 是半径 \(\rho<\sigma=\eta d\) 的角涡量经完整 Hodge 核给原环带的向内功，\(C_0=\int_I W_0dt\)。使用全报告共同的 \(\eta\to0\)。

仍要求上游轴商费用 \(a_J\le A_0\)，即从入口到本档最后时刻的原柱内 \(f^4/r^2\) 积分不大于 \(A_0\lambda\)。令
\[
 \mathfrak D=\lambda\ell\eta^{-4},\qquad
 \alpha=E(I)/\mathfrak D,\qquad
 \beta=\eta^2 A(I)/(\lambda\ell),\qquad
 b_*=\sqrt{A(I)/\mathfrak D}=\eta\sqrt\beta .                  \tag{7}
\]
\(b_*\) 是全段轴向变化的无量纲读数。设
\[
     C_0\ge\gamma\lambda,\qquad \alpha\le L
\]
的受测分量合计 \(Z_J\ge\delta X\)。\(A_0,\gamma,\delta,L>0\) 均固定。只在需要处理原动能通量时加回[上轮 (12)](../signed-stress-20261226/transfer.md) 的 \(\chi\le L\)。下文常数可依这些参数和固定父解，不随报告改变。

对其中合计至少 \(\delta X/2\) 的分量，可沿用[上轮 (37)](../signed-stress-20261226/windows.md) 前后的选择。写 \(q(S)=P(S)/(\lambda\ell)\) 对 \(S\subset I\)。有
\[
 \frac{\int_J Vdt}{\lambda\ell}\le Q,\quad
 c\le\ell/d^2\le C,\quad c\eta\le b_*\le C,\qquad
 \frac1\lambda\int_S |W_0|dt\le C\sqrt{q(S)D_\sigma^W(S)/\mathfrak D}. \tag{8}
\]
前两项用 \(Q=128/\delta\)、[上轮 (6)](../signed-stress-20261226/slice.md) 和 \(a_J\le A_0\)。同一个 (6) 给 \(\beta\ge c\)，而 \(A(I)\le E(I)\)。最后一式用该稿 (4) 后的直接估计，保留内圈 \(\omega^2\)，再用本稿 (5)。

具体地，去掉 \(q(J)>Q\)（此处 \(q(J)=\int_J V/(\lambda\ell)\)）及 \(q(I\cap\{V>N\lambda\})>b_0\) 的分量，分别损失至多 \(32X/Q,32X/(Nb_0)\) 的权重。\(b_0\) 可先取充分小、\(N\) 再取充分大。故任意 \(|S|\le c_0\ell\) 时，由 \(q(S)\le b_0+N|S|/\ell\) 及 (8)，可使 \(\int_S|W_0|\le\gamma\lambda/8\)。尤其 \(|I|>c_0\ell\)。这一步未使用 \(\chi\)。有附加条件时，在满足所有附加条件且权重至少 \(\delta X\) 的原族上进行相同选择。

**静态对照。** 实际上 \(\lambda d\ge c\) 已不需要压力分析。对 \(V\le N\lambda\)，[原核 (8)](../axial-moment-20261226/heat.md) 的轴向二范数至多 \(C d^{-7/2}\)，故
\[
 |W_0(t)|\le C\sigma^2d^{-7/2}V(t)\sqrt{Y(t)} .
\]
在这些时刻积分，用 \(\int V^2{\bf1}_{V\le N\lambda}\le NQ\lambda^2\ell\) 及 \(\alpha\le L\)，结果除以 \(\lambda\) 至多 \(C(\ell/d^2)\sqrt{\lambda d}\)。其余时刻按 (8) 可小于 \(\gamma\lambda/8\)。所以 \(\lambda d\ge c\)，等价量级为 \(\lambda^2\ell\ge c'\)。本次新检验针对补给来源和发生时间。

## 2. 同一环层内作空间积分

用 \(\mathcal A_R=\{R<r<2R\}\)，\(R=2^j\sigma,\ j=0,1,\ldots\)。在 (4) 中以 \(d\rho/\rho\) 对 \(\rho\in[R,2R]\) 积分。所需输入为
\[
 \mathcal F_R(S)=-\int_S\!\int_{\mathcal A_R}(v/r)H_W\,d\mu dt .
\]
这等于多个柱面通量的积分。它只使用宽度 \(\log 2\) 的环层，不把不同柱内存量当作独立资产。由 (6)，除至多 \(C_L/\epsilon\) 个 \(j\)，整段该环层的黏性绝对误差积分都不超过 \(\epsilon\mathfrak D\)。直接旋流压力与离心项的误差在每层至多 \(C\sqrt{A(I)P(I)}\le C\eta^2\mathfrak D\)。称保留的环层为合格环层。

固定小 \(\epsilon>0\)，取充分大的固定 \(K\)，并取固定 \(c_1>0\) 足够小。每个合格 \(R\le c_1d\) 上，可选择一组内部不交时窗 \(S\subset I\)，长度和典型费用为
\[
   \Delta=K R^2,\qquad d_S=\mathfrak D\Delta/\ell .
\]
至少有 \(c\ell/\Delta\) 个时窗同时满足
\[
 \boxed{\begin{split}
 &\int_S W_0dt\ge c\lambda\Delta/\ell,\qquad
   c d_S\le\mathcal F_R(S)\le C d_S,\\
 &D_\sigma^W(S)\ge c d_S,\qquad E(S)\le C d_S,\qquad
   A(S)\le C b_*^2 d_S,\qquad P(S)\le C\eta^4d_S .
 \end{split}}                                                      \tag{9}
\]
它们合计保留 \(\gamma\lambda/2\) 以上的极内圈功。

**证明。** 平移时间网格一个周期，网格点的 \(K_{2R}^W\) 之和平均至多 \(C R^2 E(I)/\Delta\)，由 (5) 可选取不超过 \(C_L\mathfrak D/K\) 的平移。取 \(I\) 内的完整网格窗。首尾漏掉的总时长至多 \(2\Delta\)。

每窗 \(S\) 的柱内耗散平均 \(D_S^*=\int_R^{2R} D_\rho^W(S)d\rho/\rho\) 介于 \((\log 2)D_\sigma^W(S)\) 与 \((\log 2)E(S)\) 之间。把 (4) 两端存量及上述非目标项的绝对量按窗记作 \(e_S\)，有
\[
 |D_S^*-\mathcal F_R(S)|\le e_S,\qquad
 \sum e_S\le C(L/K+\epsilon+\eta^2)\mathfrak D .
\]
删掉 \(e_S>D_S^*/2\) 和 \(D_\sigma^W(S)<c_2 d_S\) 的窗。合计 \(D_\sigma^W\) 至多 \(2\sum e_S/\log2+c_2 Q\mathfrak D\)，取 \(\epsilon,c_2\) 小、\(K\) 大，由 (8) 可令绝对功损失至多 \(\gamma\lambda/8\)。再删去 (9) 末三项中任一超过阈值的窗。因全段上界分别为 \(L\mathfrak D,b_*^2\mathfrak D,Q\eta^4\mathfrak D\)，取阈值常数大、\(c_1\) 小，使这批窗和首尾的总长至多 \(c_0\ell\)，再失至多 \(\gamma\lambda/8\)。最后去掉有符号功小于 \(c_3\lambda\Delta/\ell\) 的窗，损失至多 \(Qc_3\lambda\)。选 \(Qc_3\le\gamma/8\) 即得合计与数量结论。所有选择均可事后作出。

## 3. 要求上轮的原通量同时通过

若还要求 \(\chi\le L\)，可在同一网格、同一时间窗上加回原动能检验。用 \(j+1\) 计环层位置，取
\[
        \Delta=K(1+j)R^2,\qquad d_S=\lambda\Delta\eta^{-4},
        \qquad 2\Delta\le c_0\ell/2 .                              \tag{10}
\]
由[上轮 (34)–(36)](../signed-stress-20261226/supply.md)，原 \(K_{2R}\) 的全段积分至多 \(C_L R^2(1+j)\mathfrak D\)。当 \(j\ge2\) 时，若各层的原黏性绝对误差记为 \(l_j\)，有 \(\sum_{j\ge2}l_j/(1+j)\le C_L\mathfrak D\)。去掉 \(l_j>\epsilon\mathfrak D\) 的层及前两层，连同第 2 节的例外，所去层的 \(\sum (1+j)^{-1}\) 有统一上界。在前 \(n\) 层中仍有至少 \(c n\) 层可用（充分大的 \(n\)），因为给定数量的保留层在最小下标上有最大的调和和。

用两种存量之和选平移，用两种绝对误差之和删窗。原柱内耗散平均仍控制 \(D_\sigma^W\)。由 (2) 和径向平方展开，
\[
  D_\rho^B(S)-D_\rho^W(S)
       =2\int_S\int(v^2+h^2)(t,\rho,z)\,dzdt\ge0,
\]
其中 \(D_\rho^B\) 是原 \(|\nabla B|^2\) 积分。故同一证明给出 (9)，且同时有
\[
 c d_S\le \mathcal F_R^B(S)
    :=-\int_S\int_{\mathcal A_R}(v/r)(|B|^2/2+p_B)d\mu dt
                      \le C d_S .                                  \tag{11}
\]
这里 (9) 采用 (10) 的窗长。两个通量是对同一过程作不同的动能核算，不能相加。
