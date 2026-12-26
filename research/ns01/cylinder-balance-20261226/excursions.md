# 在每个主要越线时段选一根全段固定的细柱

2026-12-26 · NS-01 · [判断](README.md) · [补量等式](identity.md) · [原档位 (26)–(38)](../plateau-cost-20261226/levels.md)

## 1. 同一个假想首次奇异和原来的时段

沿用 [物理设定](identity.md)。取正截点 \(a\)、有限假想首次奇异时刻 \(T_*\) 及正规报告 \(a<T<T_*\)。只考虑非零旋流分支。记
\[
 Y=\|\nabla B\|_2^2,\qquad X=X(T)=\int_a^T V^2dt,\qquad
 I=I(T)=\int_a^T V\sqrt Y\,dt,\qquad
 \epsilon=\frac{1+I}{\sqrt X}.
\]
沿用[上游配对涡量延拓输入](../paired-production-review-20261214/proof.md) 和[线性环量界 (4)](../ns01-maintenance-review-20261225/proof.md)。在该假设下
\[
 X\to\infty,\quad F\le C_\Gamma(1+r^{-2}),\quad
 \|U\|_2^2\le Y,\quad\int_a^{T_*}Ydt<\infty,\quad \epsilon\to0 .       \tag{7}
\]
最后一项把 \(I\) 切在任意固定的 \(T_0<T_*\)，前段除以 \(\sqrt X\) 趋零，后段比值至多 \((\int_{T_0}^{T_*}Y)^{1/2}\)。不使用快升、平台或幂律假设。各量用固定单位。

与上轮一致，固定充分高的 \(\lambda_0>V(a)\)，取 \(\lambda=2^j\lambda_0,\ j\ge0\)。对 \(\{V>\lambda\}\cap(a,T)\) 的每个连通分量 \(J=(s,b)\)，保留 \(V(s)=\lambda\) 并允许 \(b=T\)。写
\[
 B_J=J\cap\{2\lambda<V\le4\lambda\},\quad
 \ell_J=|B_J|,\quad Z_J=\int_{B_J}V^2dt,\quad
 r_J^2=\sqrt\lambda\,\ell_J/\sqrt X .                               \tag{8}
\]
只取 \(\ell_J>0\) 的分量。各 \(B_J\) 互不重叠，\(\sum Z_J=X-O(1)\)，
\(4\lambda^2\ell_J\le Z_J\le16\lambda^2\ell_J\)。故
\(r_J^2\le \ell_J^{3/4}/(\sqrt2 X^{1/4})\to0\) 一致成立。归档只使用 \(B_J\)，所有物理检查都用整个 \(J\)，包括其中超过四倍线以及跌回两倍线以下的时间。

## 2. 先把外圈真实速度的绝对功压小

取充分晚的报告，令
\[
 \rho_J=\epsilon^{1/4}r_J,\qquad d_J=\epsilon^{1/8}r_J,\qquad
 e_J=\int_J\!\int_{r>\rho_J}|U|P\,d\mu dt .
\]
由 \(P=F^2\)、(7) 及 \(\rho_J<1\)，
\[
 e_J\le2C_\Gamma\rho_J^{-2}\int_J\sqrt{VY}\,dt .
\]
同一层 \(J\) 不交，不同层在时刻 \(t\) 的 \(\sqrt\lambda\) 之和至多
\((1-2^{-1/2})^{-1}\sqrt{V(t)}\)。因此
\[
 \begin{split}
 \sum_{j,J} Z_J e_J/\lambda
 &\le C\epsilon^{-1/2}\sqrt X\sum_{j,J}\sqrt\lambda\int_J\sqrt{VY}\,dt\\
 &\le C'\epsilon^{-1/2}\sqrt X I\le C'\epsilon^{1/2}X .
 \end{split}                                                       \tag{9}
\]
称 \(e_J\le\epsilon^{1/4}\lambda\) 的分量为合格分量。其余分量的 \(Z_J\) 合计至多 \(C'\epsilon^{1/4}X=o(X)\)。没有用跨层不成立的 \(\sum_J\int_JY\le\int_a^T Y\)。

## 3. 原细柱内的质量下界及其适用范围

以下固定一个合格分量，暂略 \(J\) 下标。由 [式 (4)](identity.md) 的补量 \(N_\rho\ge V_{>\rho}\)，在每个 \(u\in[s,b]\) 有
\[
 N_\rho(u)+4\int_s^u L_\rho dt
           \le N_\rho(s)+4e_J\le \lambda+4e_J .                    \tag{10}
\]
于是**每个** \(R\ge\rho\) 均有
\[
 \frac{V_{<R}(u)}{V(u)}\ge
       1-\frac{\lambda+4e_J}{V(u)}
       \ge \tfrac12-2\epsilon^{1/4}
                   \qquad (u\in J,\ V(u)>2\lambda).                \tag{11}
\]
这把上次同一档位的四分之一加强到接近一半，且半径与 \(r_J\) 的比值可以趋零。在原来任一固定倍数 \(\delta r_J,\ \delta>0\) 上也成立。它不保证所有固定半径的边界通量都小。

## 4. 一次选定柱面，分别控制两项绝对通量

由 (5)、(10)，记 \(D_>=\int_J(A_{>\rho}+\tfrac34G_{>\rho})dt\)，则
\[
             D_>\le10(\lambda/4+e_J).
\]
按 \(dR/R\) 平均柱面费用。由 (2) 及 \(|P_r|=2F|F_r|\)，
\[
 \begin{split}
 \int_{\rho}^{d}\frac{dR}{R}\int_J\mathcal B_Rdt
 &=\int_J\!\int_{\rho<r<d}\big(|U|P+2F|F_r|/r\big)d\mu dt\\
 &\le e_J+2\left(\int_J A_{>\rho}dt\int_J G_{>\rho}dt\right)^{1/2}
 \le C\lambda .
 \end{split}                                                       \tag{12}
\]
因此可在 \([\rho_J,d_J]\) 取**一根**半径 \(R=R(J,T)\) 的固定柱，使
\[
 \boxed{\quad
 \int_J R\!\int_{\mathbb R}
       \big(|v|P+|\partial_rP|\big)(t,R,z)\,dzdt
                  \le\frac{C\lambda}{\log(1/\epsilon)}=o(\lambda).
 \quad}                                                            \tag{13}
\]
因 \(\log(d/\rho)=\log(1/\epsilon)/8\)，误差对合格分量统一。也可把 \(\int_J T_Rdt\) 同时压到相同量级，因为对它的半径积分至多 \(\int_J A_{>\rho}dt\)。这是事后选半径，未主张入口时就能决定它。不同报告可以重选。

(13) 分别限制两种物理通量，即使每次进出恰好抵消也要满足。它允许流体穿透柱面，限制的是携带的四次量和四次量扩散。整条轴方向均包含在柱内，没有截掉轴向流动。

## 5. 多次回落再上升仍只付一笔误差

在 \(J\) 内任取有限个内部不交的时段 \([p_i,q_i]\)，可取端点 \(s,b\)。由 (2) 外圈式及 (13)，
\[
   \sum_i [V_{>R}(q_i)-V_{>R}(p_i)]_+
            \le4e_J+\int_J\mathcal B_Rdt=o(\lambda).               \tag{14}
\]
特别地 \(V_{>R}\) 在整个 \(J\) 上的正变差至多为这个量。内圈式还给出
\[
 \sum_i\left|
   \int_{p_i}^{q_i}(C_R-A_R-\tfrac34 G_R)dt
          -\frac{V_{<R}(q_i)-V_{<R}(p_i)}4\right|
             \le\tfrac14\int_J\mathcal B_Rdt .
\]
这两式都不含重访次数。对任意子段的更直接的比较见[净功和持续费用](work.md)。
