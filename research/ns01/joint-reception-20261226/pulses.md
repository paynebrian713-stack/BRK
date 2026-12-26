# 为什么平方积分增长仍不足以证明长期高负载

2026-12-26 · NS-01 · [判断](README.md) · [前缀检验](budget.md)

这是对[式 (13)](kernel.md) 和[式 (15)–(21)](budget.md) 所使用标量信息的检验。未构造速度、涡量或同一父解的接收分布。特别是没有要求下面任意指定的标量真的能通过[式 (8)](history.md) 实现。

取 \(h(a)=1,\ h=e^{-\sigma}\)。对每个整数 \(n\ge1\)，令
\[
 \delta_n=4^{-n},\quad J_n=[n,n+\delta_n],\qquad
 Z(\sigma)=e^{-\sigma}+\sum_{n\ge1}\delta_n^{-1}\mathbf1_{J_n}(\sigma),
 \quad g(\sigma)=2\sum_{n\ge1}\delta_n^{-1/2}\mathbf1_{J_n}(\sigma).
\]
在每个前缀 \([0,S]\) 上，\(y_T\) 由同一个 \(Z\) 通过[式 (16)](budget.md) 的精确核生成。取标量
\[
 \mathcal D=Z/h,\qquad \mathcal A=Z/(4h),\qquad
 e=\frac{g}{C\sqrt h},\qquad
 \mathcal F_T=\frac{g}{\sqrt h}\,Y_T .
\]
这里的 \(C\) 是[式 (13)](kernel.md) 的常数。所有前缀共用同一 \(g,Z\)，只截断未来积分，故没有对每个终点事后重排脉冲。以上定义满足标量上界 (13)，并且
\[
 \int_a^{T_*}e(u)du\le\frac2C\sum_n e^{-n/2}\sqrt{\delta_n}<\infty,\quad
 |\{\sigma:g>0\}|=\tfrac13,\quad
 \int_{J_n}g^2d\sigma=4 .
\]
因此高负载集合在整个无限对数时间上总长都有限。

还需检查它真的能通过带负项的时间检验。对每个已完整纳入的 \(J_n\)，在其前半段固定 \(\sigma\)。当 \(0<s<\delta_n/2\)，有 \(Z(\sigma+s)\ge1/\delta_n\)，\(1-e^{-s}\le s,\ e^{-s}\ge1/2\)。于是
\[
 K_{Z(\sigma+s)}(s)\ge
      \min\{s^{-3/2}/2,\ \delta_n^{-1}s^{-1/2}\}
       =\delta_n^{-1}s^{-1/2}.
\]
故 \(y_T(\sigma)\ge\sqrt{2/\delta_n}\)，单个完整脉冲贡献
\(\int_{J_n}g y_Td\sigma\ge\sqrt2\)。而
\(\int_0^S Z\,d\sigma\le S+1\)，脉冲数与 \(S\) 至多差一个固定常数。因此
\[
 \int_0^S\{g y_T-Z\}d\sigma
       \ge(\sqrt2-1)S-O(1).
\]
左侧已扣 \(3\mathcal D/4\) 和 \(\mathcal A\) 的全部费用。它通过了 \(1/8\) 标量必要增长要求，同时物理时间总费用有限，正读数的对数时间占比趋零。由同一推导也通过 (19)、(21)。

**结论。** 仅用整体能量有限、热核时间尺度和接收梯度费用，无法排除这一类脉冲。下一项应回到原解，检验 \(\mathcal D\) 快速增大时，旋流四次权能否在如此短的滞后内产生足够的**同号**接收。[核稿 (11)](kernel.md) 的近轴向负带及 (14) 的应变抵消提供了两个实际检验。只统计峰值次数、提高时间积分估计的常数精度，都没有检查这个缺口。
