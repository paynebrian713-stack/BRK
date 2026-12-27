# 首次达到高幅度以后，余下穿越有多快

2026-12-27 · NS-01 · [前段要求 (11)–(14)](trigger.md) · [逐层费用](chain.md)

以下在 \({\cal S}_-<c_s L\) 时进行，保持原符号和 (13) 的 \(M\)。时钟、时间、深度满足
\[
 D_q=D_0+\int_0^q(W_v-2)dv+\sqrt2 B_q,\qquad
                 d\tau_q=-s_q^2dq,\qquad |dt|=\sigma^2s_q^2dq .
\]
\(B_q\) 是辅助回看中的标准布朗运动。路径不是流体质点。

## 1. 首先排除读数立刻消失

令 \(S\) 为首达 \(d_*\) 和原入口时间的先到者。完整 \(\nu_\varepsilon\) 下 \(S=q_*\) 且严格早于输入。给定 \(0<\xi<1\)，首次达到 \(M\) 后若曾读到 \(Z\le\xi M\)，在其首次回落处停止。用[同一未来输入](../core-overlap-20261227/reading.md) 可得
\[
 \nu_\varepsilon\{\rho_M\le S,\ \inf_{\rho_M\le q\le S}Z_q\le\xi M\}
                   \le \xi\,\nu_\varepsilon\{\rho_M\le S\}.         \tag{15}
\]
这里 \(Z_q=Z(\mathbf X_q)\)。在完整起点路径律 \(m\,d\Gamma_0\,d\mathbb P\) 下，到 \(\rho_M\) 后全部未来输入的条件期望为 \(e^{-A_{\rho_M}}Z_{\rho_M}\)，\(A_q\) 为原衰减累计量。在回落时刻 \(\rho'\) 条件化，读数至多 \(e^{-A_{\rho_M}}\xi M\)，因为 \(A\) 非减。两者分别积分即可。两个停止时刻之前均无输入，未到达末层的路径无贡献。这里先放宽到未筛选路径，右侧没有把后续门槛当成已知。由总质量有界，可选固定 \(\xi\) 使损失至多 \(\gamma/32\)。

## 2. 同一份涡量平方预算控制整个余段

由 (12) 所用的完整投影，
\[
 \begin{split}
 \int_{\mathcal G}\int_0^{q_*}s_q^4 Z_q{\bf1}_{Z_q\ge\xi M}dq\,
                     d\nu_\varepsilon
 &\le\int_{\{p_\infty\le R,\ Z\ge\xi M\}}p s^4Z^2d\Gamma\\
 &\le 4R\alpha .                                                    \tag{16}
 \end{split}
\]
因 \(M\to\infty\)，在这个集合 \(Z\le 2h_+\)。无需对所有时空点假设 \(s^4\) 可积。取固定 \(C_0'\) 足够大，由 (16) 再去掉至多 \(\gamma/32\) 的质量，就在余下每条路径同时有
\[
 \rho_M\le q_c,\qquad Z_q\ge\xi M\quad(\rho_M\le q\le q_*),\qquad
                  \int_{\rho_M}^{q_*}s_q^4dq\le C_0'/M .            \tag{17}
\]
这批路径记为 \(\mathcal G_1\)。由前段 (14)、(15) 和本次扣除，其原有符号贡献至少
\(\gamma/4-3\gamma/32-o(1)>\gamma/8\)。全程只在这一个符号上保留该下界，未宣称其它符号不会抵消。

余段可能往较大半径回访，但 \(D_q\le d_*\)，所以
\[
 \begin{split}
 q_*- \rho_M &\le C e^{4d_*}/M
           \le C L^{-4}\eta^{\,2-19\mu_*/4},\\
 \tau_{\rho_M}-\tau_{q_*}&\le C e^{2d_*}/M
           \le C L^{-4}\eta^{\,2-11\mu_*/4}.                       \tag{18}
 \end{split}
\]
第二行用 \(s^2\le e^{2d_*}s^4\)。换回物理时间，第二行还要乘 \(\sigma^2\)。两个指数均为正。式 (18) 不给整个回看所用时间的同样上界。

## 3. 逐层有确定的正输运

保留[上游同时适用的区间检验 (18)](../crossing-clock-20261227/action.md)。在 \([\rho_M,q_*]\) 任取子段 \(J\)，包括事后才指定的段，均有
\[
 \left|\Delta_J D+2|J|-\int_J W_qdq\right|
 \le 2\sqrt{(|J|+L^{-12})(d_*+C\log L)}+4L^{-3}
 =O(L^{-3}) .                                                       \tag{19}
\]
\(|J|\) 为钟长。最后用 (18) 的第一行。未把布朗运动在输入加权后视为仍有原高斯律。

对 \(i\in\mathcal I_+\)，从首次到达 \(d_i\) 之前最后一次经过 \(d_i-1\)，直至首次到达 \(d_i\)，记此段为 \(J_i'\)，钟长为 \(t_i'\)。各段内部不交，都在 \([q_c,q_*]\) 中，且在本层内。由 (17)–(19)，
\[
 \boxed{\quad
  \int_{J_i'} W_qdq=1+O(L^{-3})\quad(i\in\mathcal I_+),\qquad
       \sum_{i\in\mathcal I_+}s_i^4 t_i'\le C_0'/M .
 \quad}                                                            \tag{20}
\]
所以余下每个全层都必须完成近乎一个单位的净输运。带符号的累计量可以有中途正负抵消。还要检查正量能否确实定位到高速度、高相对涡量和同一时刻的真实动能。
