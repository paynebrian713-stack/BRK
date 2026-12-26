# 单个切片已经要求多少轴向变化

2026-12-26 · NS-01 · [研究判断](README.md) · [同段配对](transfer.md)

## 1. 对象和量词

沿用[上轮条件 (1)–(2)](../axial-moment-20261226/moment.md)。三维全空间，无外力、黏性一、无散、有限能量、光滑轴对称不可压 NS 强解，初值属 \(H^m,\ m\ge3\)，旋流非零。固定正截点 \(a\)。记
\[
 \mathbf u=v e_r+ f e_\theta+b e_z,\quad B=v e_r+b e_z,\quad
 \omega=v_z-b_r,\quad G=\omega/r,\quad P=f^4,\quad
 d\mu=r\,dr\,dz,\quad V=\int P\,d\mu,\quad X=\int_a^T V^2dt.
\]
假想有限首次奇异 \(T\uparrow T_*\) 下 \(X\to\infty\)。只取上轮合格的 \(V>\lambda\) 分量 \(J\)，\(\lambda\ge\sqrt X\)，入口 \(s\)，先前选定的终点 \(u\) 和环带 \(D=\{d<r<R\}\) 不动。在 \(I=[s,u]\) 上，完整向内功减原环带耗散至少为 \(\lambda/8\)。\(C_0\) 是其中来自极内圈角涡量的有符号向内功，未另扣原耗散。

\(\ell=\ell_J\) 为该段在 \(2\lambda<V\le4\lambda\) 内的用时，\(Z_J\) 为这些时刻的 \(V^2\) 积分，\(q=q_J=\int_J Vdt/(\lambda\ell)\)。固定轴商费用 \(a_J\le A\)，即从入口到本档最后时刻的 \(r<R\) 内 \(P/r^2\) 时空积分不超过 \(A\lambda\)。取共同半径比 \(\sigma=\eta d,\ 0<\eta=\eta(T)\to0\)，不要求各段的 \(d\) 相同。用上轮
\[
 m_J=\ell/d^2\le 1/c_A,\qquad
 \sum Z_Jq_J\le32X,\qquad\sum Z_J\le X.
\]
以下 \(m_J\) 与初值正则性阶数无关。常数可依固定父解和 \(a\)。不预设此子族一定占有固定正比例的 \(X\)。

按源变量 \((\rho,\zeta)\) 写
\[
 Y=\int\omega^2d\mu=\|\nabla B\|_{2,\mu}^2,\quad
 A_z=\int b_\zeta^2d\mu,\qquad
 E=\frac{\int_I Ydt}{\lambda\ell},\quad
 Z=\frac{\int_I A_zdt}{\lambda\ell},\qquad
 \alpha=\eta^4 E,\quad \beta=\eta^2 Z .                           \tag{1}
\]
这里 \(Z\) 是轴向速度沿轴变化的费用，区别于分量权重 \(Z_J\)。\(E\) 在全空间、原段全时长上计算，覆盖上轮的局部 \(e_J\)。\(A_z\) 已包含在 \(Y\) 中。由 \(v_\rho+v/\rho=-b_\zeta\) 展开平方，交叉项在两个径向端点消失，有
\[
 \|v_\rho\|_2^2+\|v/\rho\|_2^2=A_z,\qquad
 Y=2A_z+\|b_\rho\|_2^2+\|v_\zeta\|_2^2 .                          \tag{2}
\]
后式用无散场的旋度平方恒等式，物理范数除去角面积。\(E\) 有直接的动能含义。由[原能量式](../annular-hodge-20261226/history.md)，若 \(K_B=\int|B|^2d\mu\)，则
\[
 \left|\frac{K_B(s)-K_B(u)}{2\lambda\ell}-E\right|\le\sqrt{E q}.
                                                                    \tag{3}
\]
这是对 \(\int_I\int(v/r)f^2\) 用 Cauchy–Schwarz。特别在 \(q\) 有界时，\(\alpha\) 有界等价于真实动能下降的上界为 \(O(\lambda\ell\eta^{-4})\)。

## 2. 极内圈硬截口的迹不能省略

对 \(0\le\rho\le\sigma\)，取[上轮完整核 (8)](../axial-moment-20261226/heat.md) 的截口内部分
\[
 D_0(t,\rho,\zeta)=\int_D K_0(r,\rho,\zeta-z)P(t,r,z)d\mu,\quad
 K_0=\tfrac34(\zeta-z)\big\langle
 (r^2+\rho^2+(\zeta-z)^2-2r\rho\xi)^{-5/2}\big\rangle_{S^3}.
\]
\(\xi\) 是球面第一坐标。此页在 \(\rho=\sigma\) 取内迹。置 \(D_0=\partial_\zeta L_0\)，原函数核为 \(-\langle(\cdots)^{-3/2}\rangle/4\)。有
\[
 \|D_0\|_{2,\zeta}+d\|\partial_\zeta D_0\|_{2,\zeta}
  +d^{-1}\big(\|L_0\|_{2,\zeta}+\rho\|\partial_\rho L_0\|_{2,\zeta}\big)
  \le C d^{-4}\sqrt{V(t)} .                                        \tag{4}
\]
这是上轮一维卷积界。原函数核和其 \(\rho\partial_\rho\) 导数的一范数均至多 \(C r^{-2}\)，因分母中二次式至少为 \(r^2/4+(\zeta-z)^2\)。再用 \(P\le C f^2/r^2\) 与径向 Cauchy–Schwarz。

在同一时刻记
\[
 W_0(t)=\int_0^\sigma\!\int_{\mathbb R}
           \rho^2(v_\zeta-b_\rho)D_0\,d\zeta d\rho,\qquad C_0=\int_I W_0dt .
\]
由 (4) 直接有 \(|W_0|\le C\eta^2 d^{-2}\sqrt{VY}\)。另将 \(v_\zeta\) 项沿轴分部积分，(2) 给出 \(C\sigma^3 d^{-5}\sqrt{V A_z}\) 的上界。将 \(-b_\rho\) 项沿半径分部积分得
\[
 -\sigma^2\langle b(\sigma),D_0(\sigma)\rangle
      +\int_0^\sigma\langle b,\partial_\rho(\rho^2 D_0)\rangle d\rho .
\]
第二项沿轴再分部积分，由 (4) 受 \(C\sigma d^{-3}\sqrt{V A_z}\) 控制。第一项令 \(g(y)=\langle b(y,\cdot),D_0(\sigma,\cdot)\rangle\)，测试函数不随 \(y\) 变。对 \(y\ge\sigma\)，用 \(D_0=\partial_\zeta L_0\) 和 (4)，
\[
 \|g\|_{L^2(dy)}\le C\sigma^{-1/2}d^{-3}\sqrt{V A_z},\qquad
 \|g'\|_{L^2(dy)}\le C\sigma^{-1/2}d^{-4}\sqrt{VY}.
\]
由 \(|g(\sigma)|^2\le2\|g\|_2\|g'\|_2\)，迹项至多 \(C\eta^{3/2}d^{-2}\sqrt V(A_zY)^{1/4}\)。当 \(A_z\le\eta^2 Y\)，两个内部项也不超过此量级。当 \(A_z>\eta^2Y\)，用原直接界。于是
\[
 \boxed{\quad |W_0(t)|\le \frac{C\sqrt{V(t)}}{d^2}
        \min\{\eta^2\sqrt{Y(t)},\,\eta^{3/2}(A_z(t)Y(t))^{1/4}\} .\quad} \tag{5}
\]
不需对 \(Y=0\) 的时间作除法。

## 3. 用同一段核算

Cauchy–Schwarz 及 \(\int_I V\le q\lambda\ell\) 给出
\[
 \boxed{\quad
 \frac{|C_0|}{\lambda}\le C m_J\sqrt q\,
        \min\{\sqrt\alpha,(\alpha\beta)^{1/4}\}.
 \quad}                                                           \tag{6}
\]
乘积中甚至可以将 \(EZ\) 换成
\((\int_I\sqrt{Y A_z}\,dt/(\lambda\ell))^2\)。
若 \(C_0\ge\gamma\lambda,\ q\le Q,\ \alpha\le L\)，则 \(m_J\ge c>0,\ \alpha\ge c,\ \beta\ge c\)。因而 \(Z\ge c\eta^{-2}\) 已由单时刻估计和积分得到。这个必要量级不能单独用来证明更新或换源。下页改查不同时间之间实际传递的符号。
