# 在短脉冲之前，联合净功必须达到什么量级

2026-12-26 · NS-01 · [判断](README.md) · [联合增长](joint.md) · [速度切换](switching.md) · [高幅度检验](amplitude.md)

## 1. 回到前一稿的回看区间

用 \(h=T_*-t,\ \sigma=\log(h(a)/h(t))\)，固定时间单位。以下是一个分支检验。对无穷多个正整数 \(n\)，设 \(t_n\) 满足 \(\sigma(t_n)=n+o(1)\)。令
\[
 J_n=\{u:n-1/2\le\sigma(u)\le n+1/8\},
 \qquad L_n=\min\{t_n-a,\mathcal D(t_n)^{-1}\}.
\]
要求存在与 \(n\) 无关的常数，使充分晚的受测窗满足
\[
 \begin{gathered}
  L_n\asymp e^{-n}4^{-n},\qquad
  V(u)\asymp e^{2n/3}\quad(u\in J_n),\qquad
  \int_{J_n}(\mathcal A+\mathcal D)du\le C,\\
  P_{m,L_n}(t_n)\ge\epsilon\mathcal D(t_n),\qquad\epsilon>0 .
 \end{gathered}                                                     \tag{16}
\]
最后一项是[原短段子午净功](../short-axial-return-20261226/defect.md)，例如可由总短段净功超过 \(\mathcal D/4\) 且短段内 \(\sup\mathcal D\le C/L_n\) 推出。确实由该稿 (11) 及本页 \(V\) 上界，\(B_\theta\lesssim e^{n/3}L_n^{1/4}=o(1)\)。这些条件保留修订对照的脉冲长度、增长包络及每窗总费用，**不要求间隙中的梯度或轴商保持原来的低背景**，后者已经被[幅度检验](amplitude.md) 排除。未证明存在实现 (16) 的奇异历史，亦未证明全部奇异历史都满足 (16)。

取
\[
 R_n=e^{-9n/4},\qquad u_n=t_n-R_n .
\]
此时 \(R_n/L_n\asymp e^{(\log4-5/4)n}\to\infty\)，并且
\(\sqrt{R_n}\int_{u_n}^{t_n}V\mathcal A\le C e^{-11n/24}\)。由[上次入口放大式 (28)](../short-axial-return-20261226/amplification.md)，两个对数均有正的线性下界，从而
\[
                     Y(u_n)\ge c n^{2/3}e^{9n/8}.                 \tag{17}
\]
这里 \(9/4\) 直接代入上次的一般式 (28)。上次脉冲应用式 (29) 只列过较短的指数范围。选择 \(9/4\) 的原因是它严格处于 \(2\) 与 \(1+\log4\) 之间，既早于脉冲，又迫使 (17) 超过整个窗的动能平均尺度。

## 2. 不假定高涡量一定在此处才开始形成

在 \(n-1/2\le\sigma\le n-1/4\) 的时间长度至少为 \(c e^{-n}\)，而 \(\int_{J_n}Y\to0\)。所以存在 \(s_n^0\) 满足 \(Y(s_n^0)\le e^n\)。若从 \(s_n^0\) 到 \(u_n\) 有 \(Y=V\)，取最后一次相等时刻为 \(s_n\)，否则取 \(s_n=s_n^0\)。由 (16)–(17)，
\[
 I_n=[s_n,u_n]\subset J_n,\quad Y\ge V>0\ \text{于 }I_n,\qquad
 Y(s_n)\le C e^n .
\]
于是原[联合增长量](joint.md) 满足
\[
 H(u_n)-H(s_n)
 \ge \frac{n}{16}+\frac13\log n-C_1=:\ell_n .
\]
这里用到 \(V\) 在两个端点的比值有统一下界。由 (2)，
\[
 \boxed{\quad
 \int_{I_n}\!\int U(P-Q)d\mu\,du
     \ge \ell_n+\tfrac12\int_{I_n} Kdu .
 \quad}                                                            \tag{18}
\]
这一要求在距离 \(t_n\) 还剩 \(R_n\) 时就已产生。各 \(I_n\) 两两不交。若每个晚整数都有一次，累计到 \(N\) 的联合净功下界为 \(N^2/32+O(N\log N)\)。稀疏时只按实际出现的指标求和。

由[式 (4)](joint.md)，每窗还要求 \(\int_{I_n}Y^2d^4du\gtrsim n\)，其中 \(d\) 是平方根密度的二范数差。由[式 (8)–(9)](switching.md)，记 \(D=\mathbb P((P-Q)e_r/r)\)，
\[
 \boxed{\qquad
   \sum_{n\ {\rm tested}}\frac{n^2}{\int_{I_n}\|D\|_{-1}^2du}<\infty,
 \qquad
   \sum_{n\ {\rm tested}}\frac{n^2}{\int_{I_n}\|P-Q\|_2^2du}<\infty .
 \qquad}                                                          \tag{19}
\]
仅计充分晚的受测窗。第一项的每个商至多为常数乘 \(\int_{I_n}Y\)，第二项用 (5)。例如若每个充分晚的整数都发生，且任一对应分母一致为 \(O(n^3)\)，便与调和级数发散矛盾。不能从级数收敛推出每一个分母最终都大于 \(n^3\)。

## 3. 哪个位置在做功

定义
\[
 A_n^+=\int_{I_n}\!\int U_+Q,\qquad A_n^-=\int_{I_n}\!\int U_-Q,\qquad
 O_n=\int_{I_n}\!\int U P ,
\]
这里省略 \(d\mu\,du\)。由原四次恒等式
\[
 A_n^--A_n^+=\tfrac14\log(V(u_n)/V(s_n))+
                      \int_{I_n}(\mathcal A+3\mathcal D/4)du=O(1).
\]
联合式 (18) 给 \(O_n\ge\ell_n-C_2=:a_n\)。对每个预先选定的 \(k\ge1\)，
\[
 \boxed{\quad
  \int_{I_n}\!\int_{\{P>kQ\}} U P\,d\mu du
        \ge a_n-k A_n^+ .
 \quad}                                                            \tag{20}
\]
因为在其余区域 \(UP\le k U_+Q\)。故每个足够晚的受测窗至少满足下列一项。

* 角涡量密度超过旋流四次密度 \(k\) 倍的区域，承担至少 \(a_n/2\) 的向外**净**伸展。该区域中 \(\int Qd\mu\le1/k\) 逐时成立，但未断定它与旋流支撑不相交。
* \(A_n^+\ge a_n/(2k)\)，且 \(A_n^-\ge a_n/(2k)-O(1)\)。在旋流自身的分布上，需要大额向外和向内作用互相抵消。这里尚未要求两者同时发生或处于同一地点。

在第一项的子列，\(\sum n^2/\int_{I_n}\!\int_{\{P>kQ\}}P^2<\infty\)。在固定 \(k\) 第二项的子列，\(\sum n^2/\int_{I_n}\!\int Q^2<\infty\)。均由 \(\int U^2d\mu\le Y\)、Cauchy–Schwarz 与时间不交性。如果某列上 \(\int_{I_n}\|Q\|_2^2du=O(n^2)\)，则由 \(\int_{I_n}Y\to0\) 得 \(A_n^+=o(n)\)，可以在 (20) 中选缓慢趋于无穷的 \(k_n\) 保留线性净功。

## 4. 怎样检验错时切换

对任一分段原函数或其他允许的 \(X_n\)，[式 (7)](switching.md) 给
\[
                 \ell_n\le R_{I_n}(X_n)\sqrt{E_{I_n}}+
                                   M_{I_n}(X_n)E_{I_n}.
\]
若对每个晚整数都能找到使两项系数分别为 \(O(n^{3/2})\)、\(O(n^2)\) 的测试，则必有 \(E_{I_n}\ge c/n\)。确实除以 \(n\) 后右侧至多为 \(C(\sqrt{nE_{I_n}}+nE_{I_n})\)。这与有限能量矛盾。更一般的检验保留 (8) 的实际级数。这里给出了可以排除的一类交替方式，还没证明原解一定能找到这样的测试。

**剩余范围。** 若没有 (16) 的时间窗或子午正功前提，(18)–(20) 不自动成立。保留[上次完整预算 (14)–(15)](../short-axial-return-20261226/prefix.md) 中所有未受测短段及长滞后贡献。联合净功是本次额外的必要条件，不能从原 \(1/8\) 中重复扣除。
