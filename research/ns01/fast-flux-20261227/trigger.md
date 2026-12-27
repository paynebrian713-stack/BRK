# 何时必须在较早的半径达到很高的有效幅度

2026-12-27 · NS-01 · [原量词 (1)–(3)](setup.md) · [幅度存留](passage.md)

前页检验 (3) 的上界。现在另从路径下界出发。始终区分实场的 \(h_+\) 和沿既有回看能够传到接收的 \(Z\)。

## 1. 先留出一段尚未使用的半径

记 \(q_*\) 为首达 \(d_*\) 的钟点，\(D_c=a d_*+\lfloor(3/4-a)d_*\rfloor\)，\(q_c\) 为首达 \(D_c\) 的钟点。取 \(q_0\) 为 \(q_c\) 之前末次经过 \(a d_*\) 的钟点。由 (3) 所用回看，起点 \(D_0\le3\log L+\log2<a d_*\)。\(\mathcal I_-\) 记 \([a d_*,D_c]\) 中的全层，\(\mathcal I_+\) 记 \([D_c,d_*]\) 中的全层，末尾不完整者舍去。定义
\[
 A_i^-=\int_{q_0}^{q_c}{\bf1}_{D_q\in I_i}(W_q-\theta')_+dq,
 \qquad i\in\mathcal I_- .
\]
在原路径检验中预留一个固定的共同噪声鞅混合份额，多去掉 \(O(L^{-3})\) 的带幅度质量，得到
\[
                \sum_{i\in\mathcal I_-}l_L(A_i^-)\ge c_1 L.        \tag{11}
\]
给出相对[原分段证明 (18)–(28)](../core-overlap-20261227/radii.md) 的全部变动。令 \(\kappa_0=2-\theta'\)。因 \(a=(1-1/\kappa_0)/2\)，有
\[
       D_c-a d_*-D_c/\kappa_0=(a/2)d_*+O(1)>0 .
\]
故可预选 \(b_3<b_2<\kappa_0\)，使 \(D_c-a d_*-D_c/b_3\ge c d_*\)。在[上轮 (18)–(21)](../core-overlap-20261227/intervals.md) 使用这个 \(b_2\)，且在 \(q_c\) 读取，(19) 的终点深度是 \(D_c\)。上一稿按最大层切段及 (23)–(26) 的费用不变。若 \(\mathcal H_-=\sum l_L(A_i^-)\)，(27) 给出 \(b_3 S_x\le D_c+C\log L+C\mathcal H_-\)，净深度给 \(D_c-a d_*\le S_x+C\mathcal H_-\)。这就得到 (11)。可在一开始把新检验放入共同混合，选 (29) 的符号及固定 \(R\) 时仍有原有符号功至少 \(\gamma/4\)，因上轮保留功的余量为固定正数。也可沿用已经选定的符号再扣 \(O(L^{-3})\)，下文容许这个小误差。

## 2. 先检验有效幅度

对 \(W>\theta'\) 置 \(r_Z=s^2 Z/W\)。对任何保留子集 \(\mathcal F\subset\mathcal G\)、任意时空集合 \(B\subset\{W>\theta'\}\)，有
\[
 \int_{\mathcal F}\int_0^{q_*}{\bf1}_{B}(\mathbf X_q)
               (W_q-\theta')_+dq\,d\nu_\varepsilon
  \le\int_{B\cap\{p_\infty\le R\}}p\,r_Z\,d\beta_{\rm rad}.          \tag{12}
\]
在路径积分先加入 \(p_\infty\le R,\ q<T_0\)，放宽到未筛选的 \(\nu_\varepsilon\)，再用[完整条件化 (34)](../crossing-clock-20261227/budget.md)。同理可把被积量改成 \(W\) 而保留同一上界，或用任意非负量并在右侧乘 \(pZ\,d\Gamma\)。不在末次到访处作条件化。

在全部深层 \(p_\infty\le R\) 的位置，\(p r_Z\ge 2\delta L\) 蕴含 \(p r_\varepsilon\ge\delta L\)，因为 \(p r_Z-p r_\varepsilon\le R L^{-3}/\theta'\)。故有效幅度不足 \(p r_Z<2\delta L\) 的正输运按 (12) 合计至多 \(2\delta B_0 L\)。其余点若同时 \(W>K_i\)，则有
\[
       Z\ge\frac{2\delta L}{R}\,K_i e^{2d_i-2}
           \ge 2M,\qquad
       M=\frac{\delta z^2}{e^2 R}\,L^4\eta^{-2} e^{-D_c}
                     \quad (i\in\mathcal I_-).                      \tag{13}
\]
这里 \(K_i\) 是 (3) 的原第二行阈值。设 \(\rho_M\) 为 \(Z(\mathbf X_q)\) 首次达到或超过 \(M\) 的钟点，未达取无穷大。这个时刻只用已到达的状态，\(Z\) 在固定正则前缀上连续。定义
\[
 \mathcal F_0=\mathcal G\cap\{\rho_M>q_c\},\qquad
 m_0=\nu_\varepsilon(\mathcal F_0),\qquad
 {\cal S}_-=\sum_{i\in\mathcal I_-}l_L((S_i)_+),
\]
其中 \(S_i\) 精确采用[上轮第二行 (37)–(39)](../core-overlap-20261227/shear.md) 的有符号径向剪切积分。

## 3. 若未达到门槛，剪切必须留下贡献

在 \(\mathcal F_0\) 上，(11) 除去 \(p r_Z<2\delta L\) 的低值部分后，前段剩余正输运只能在 \(E_i\cap Q_i\cap\{W\le K_i\}\)。这里用上轮 (36) 保证 \(\tau\ge P/(4L)\)。剩余逐层量记为 \(A_i^{\rm mid}\)。由 (12)、\(Z\le h_++L^{-3}\) 及[上轮平滑选择](../core-overlap-20261227/shear.md)，
\[
  \int_{\mathcal F_0} A_i^{\rm mid}d\nu_\varepsilon
       \le (S_i)_++|J_i|+e_i,\qquad
  \sum_i e_i\le R L^{-3} B_0/\theta'.
\]
这是因为 \(T_i h\ge p W h\) 在上述集合成立，集合外 \(T_i h\ge0\)，\(J_i\) 是同一测试下的轴向导数项。未使用 \(H_i^{\rm fast}\) 的上界。由 \(l_L\) 斜率至多一及 Jensen，\(m_0>0\) 时
\[
 \int_{\mathcal F_0}l_L(A_i^{\rm mid})d\nu_\varepsilon
   \le\max(1,m_0)\,l_L((S_i)_+)+|J_i|+e_i .
\]
\(m_0=0\) 时结论平凡。代回 (11) 再用[上轮 (47)](../core-overlap-20261227/cutoff.md)，得
\[
 \boxed{\qquad
 c_1 L m_0\le 2\delta B_0 L+C{\cal S}_-+ C_\delta z L+o(1).
 \qquad}                                                           \tag{14}
\]

先固定 \(R\) 和 (11) 的参数，随后依次取充分小的固定 \(\delta,z,c_s>0\)，使当 \({\cal S}_-<c_s L\) 时，(14) 给 \(m_0\le\gamma/32\)。这只具体化上轮允许的参数大小，不改变已选输入、衰减及原接收。结论为二者至少发生其一。

* 前四分之三深度内所查的早段，真实 \(-\partial_\rho u^z\) 的同一平滑有符号测试满足 \({\cal S}_-\ge c_s L\)。
* 在原同号读数中扣去至多 \(\gamma/32+o(1)\) 的质量，余下在 \(q_c\) 以前或恰到 \(q_c\) 时已读到 \(Z\ge M\)。

第二项并不要求首次到 \(M\) 时恰好 \(W>K_i\)。需要检验的是已经达到这种高幅度的路径怎样完成后续穿越。
