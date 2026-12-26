# 回到原时段，哪些极内圈作用可以整体扣除

2026-12-27 · NS-01 · [判断](README.md) · [单时刻命题](scaling.md) · [末端矛盾](reception.md)

## 1. 报告与所要扣除的量

沿用[上轮 (7)–(9) 的原分量与费用](../axial-flux-20261226/selection.md)。假想首次奇异时固定正截点 \(a\)，\(X=\int_a^T V^2dt\to\infty\)。在[原先选择的](../annular-hodge-20261226/budget.md) \(V>\lambda\) 分量 \(J\) 中，入口 \(V(s)=\lambda\)，终点 \(u\)，\(I=[s,u]\)。原档 \(2\lambda<V\le4\lambda\) 的用时为 \(\ell>0\)，其 \(V^2\) 积分为 \(Z_J\)。在同一档同一时刻至多一个分量，档位是二倍序列。原环带 \(D\) 的内半径 \(d\) 沿段固定，外半径小于一。轴商费用 \(a_J\le A_0\) 时 \(m_J=\ell/d^2\le C_{A_0}\)。本页仅需这个关于 \(m_J\) 的上界。

取 \(\sigma=\eta d,\ \eta=\eta(T)\to0\)，沿用
\[
 q_J=\frac{\int_J Vdt}{\lambda\ell},\quad
 \alpha=\frac{\eta^4\int_I Ydt}{\lambda\ell},\qquad
 \beta=\frac{\eta^2\int_I A_zdt}{\lambda\ell},\qquad
 B_J^0=\int_I\int_D|U_{<\sigma}|f^4d\mu dt .
\]
\(B_J^0\) 在对内圈涡量作过有符号反演后，对速度商取绝对值，比只要求 \(|C_0|\) 更强。由[上游直接界 (4)](../annular-hodge-20261226/kernel.md)，任一时间子集 \(S\subset I\) 有
\[
 \frac{B_J^0(S)}\lambda\le C m_J\sqrt{\alpha q_J(S)},\qquad
 q_J(S)=\frac{\int_S Vdt}{\lambda\ell}.                             \tag{34}
\]
对 \(N>1\)，[上轮选段所用的二倍权重](../signed-stress-20261226/windows.md) 给
\[
 \sum Z_J\le X,\quad \sum Z_J q_J\le32X,\quad
 \sum Z_J q_J(I\cap\{V>N\lambda\})\le32X/N .                          \tag{35}
\]
这是逐时刻用 \(\sum_{J\ni w}\lambda\le2V(w)\)，在最后一式只叠加 \(\lambda<V(w)/N\)，再用 \(Z_J\le16\lambda^2\ell\)。

## 2. 把单时刻过去平均变成同段权重

先取任意受测子族 \(\mathcal F\)，满足 \(m_J\le C_{A_0},\ \alpha\le L\)，记
\[
 B(T)=\frac1X\sum_{\mathcal F} Z_J m_J^2\lambda d
                        (\alpha+\beta+\eta^4 q_J).
\]
若 \(B(T)\) 有统一上界，则
\[
          \frac1X\sum_{\mathcal F} Z_J B_J^0/\lambda\longrightarrow0 . \tag{36}
\]
证明固定容差 \(\epsilon\)、高值截口 \(N\) 和平均界 \(M\)。按[单时刻命题的有限形式](scaling.md) 选 \(L_0,\eta_0\)，只需考虑 \(\eta\le\eta_0\)。对每个分量将 \(H_{\eta,d}{\bf1}_{I}\) 延零到时间直线，删去下列时间的并 \(S_J\)。

1. \(V>N\lambda\) 的时刻。
2. \(t-s<L_0\sigma^2\) 的入口段。
3. 上述非负函数向过去取平均的极大值大于 \(M\) 的时刻。

第三类的测度至多
\[
  C M^{-1}\int_I H_{\eta,d}\,dt
       \le C M^{-1}\ell\lambda d(\alpha+\beta+\eta^4 q_J).
\]
这是单侧弱一型界。向后区间可用长度两倍的中心区间覆盖，对任一紧子集的有限覆盖从长到短挑不交区间，三倍扩张覆盖其余区间即可。该测度估计按每段单独做，无需比较不同段的移动时钟。

剩下的时刻均有完整的段内回看且满足 (13) 的有限形式，故
\[
 B_J^0(I\setminus S_J)/\lambda\le \epsilon\,m_J q_J .
\]
被删部分除第一类外用 \(V\le N\lambda\)。由 (35)
\[
 \frac1X\sum_{\mathcal F}Z_J m_J^2 q_J(S_J)
     \le C_{A_0}\left[\frac1N+NL_0\eta^2+\frac N M B(T)\right].
\]
入口项中用 \(m_J^2\sigma^2/\ell=m_J\eta^2\)。即使整段短于 \(L_0\sigma^2\)，也没有假设该段已经越过入口。由 (34) 和加权 Cauchy–Schwarz，总读数除以 \(X\) 至多
\[
 C_{A_0,L}\left[\epsilon+
       \left(\frac1N+NL_0\eta^2+\frac N M B(T)\right)^{1/2}\right].
\]
先取 \(\epsilon\) 小、\(N\) 大、\(M\) 大，再用相应的固定 \(L_0\) 让报告趋向终点，得到 (36)。不需要 \(L_0\) 对 \(M\) 的定量控制。

## 3. 只留下一个必须变大的读数

定义
\[
           \mathcal A_J=\lambda d\,\beta
               =\frac{\eta^2 d}{\ell}\int_I\int b_z^2d\mu dt .
\]
则对任意固定 \(A_0,L,L_2<\infty\)，
\[
 \boxed{\quad
 \sum_{\{a_J\le A_0,\ \alpha\le L,\ \mathcal A_J\le L_2\}}
          Z_J\frac{B_J^0}{\lambda}=o(X).
 \quad}                                                           \tag{37}
\]
对 \(\lambda d\le P_0\) 的部分，(35) 使 \(B(T)\) 有界，直接用 (36)。对 \(\lambda d>P_0\) 的部分，\(\beta\le L_2/P_0\)。用[上轮的单切片迹估计 (5)–(6)](../signed-stress-20261226/slice.md) 的绝对版本，
\[
 B_J^0/\lambda\le C m_J\sqrt{q_J}\,(\alpha\beta)^{1/4}.
\]
此版本成立，因为可在接收上乘 \(\operatorname{sgn}U_{<\sigma}\)，沿轴分部积分时导数只作用于源或核，不作用于接收符号。迹估计中的固定核在同一时间内不随用于迹不等式的半径变量改变。由 (35)，该部分加权总和除以 \(X\) 至多为 \(C_{A_0,L,L_2}P_0^{-1/4}\)。最后令 \(P_0\to\infty\)，即得 (37)。

因此在轴商和 \(\alpha\) 有界的分量中，若极内圈持续给出至少 \(\gamma\lambda\) 的向内功并承载固定正比例的 \(X\)，则对**每个固定上限** \(L_2\)，其中 \(\mathcal A_J\le L_2\) 的权重只能是 \(o(X)\)。这是按实际档权重的发散要求，允许零星例外。若还限制 \(\beta\)，则 \(\lambda d\) 必须逃离所有固定上界。若限制 \(\lambda d\)，则 \(\beta\) 必须逃离所有固定上界。先前由单切片给出的 \(\beta\ge c\) 达不到这个结论。未给出发散的统一速率。

## 4. 原接收还欠什么

对 (37) 覆盖的分量，除合计 \(o(X)\) 的例外，\(B_J^0=o(\lambda)\) 一致成立（对加权平均取平方根阈值）。由[原环带净功 (17)](../cylinder-balance-20261226/work.md)，
\[
 -\int_I\int_D (v/r-U_{<\sigma})f^4d\mu dt
     -\int_I\int_D\left(f^4/r^2+\tfrac34|\nabla(f^2)|^2\right)d\mu dt
           \ge(1/8-o(1))\lambda .
\]
扣除的是内圈的速度贡献，未扣减原环带耗散。上轮 \(\alpha,\beta,\lambda d\) 同时有界的固定份额分支已被覆盖，故其两个补给方案都不能维持该份额。这个 \(\lambda/8\) 是原单段读数，原全前缀的对数增长斜率上界仍未得到。

这里没有证明 \(a_J,\alpha,\mathcal A_J\) 在全部实际分量上有界。即使 \(\mathcal A_J\) 发散，单段的 \(\ell/(\eta^2 d)\) 可以很小，时间也会重叠。基本能量不直接排除这些未覆盖分支。
