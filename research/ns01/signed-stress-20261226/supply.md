# 同一根柱内，储存和黏性扩散能反复付费吗

2026-12-26 · NS-01 · [判断](README.md) · [分量记号 (1)–(6)](slice.md) · [不交时窗](windows.md)

这部分直接使用真实局部子午动能方程。只依赖 (1)–(6)、(12)–(13) 和上游选段，**无需假设 \(\beta\) 有界**，也无需用到冻结对流项或判定其正负。

## 1. 原环带和真实柱面

设受测分量上 \(C_0\ge\gamma\lambda,\ \alpha,\chi\le L,\ q\le Q\)。记
\[
 \mathfrak D=\lambda\ell\eta^{-4},\quad
 k_B=|B|^2/2,\qquad
 g_B=|v_\rho|^2+|v_\zeta|^2+v^2/\rho^2+|b_\rho|^2+|b_\zeta|^2 .
\]
由 (1)、(6)、(12) 有
\[
 m_*\le\ell/d^2\le1/c_A,\qquad
 \int_I\!\int g_B\,d\mu dt\le L\mathfrak D,\quad
 \int_I B_\sigma dt\le L\mathfrak D .                              \tag{30}
\]
\(m_*>0\) 只依固定参数。对任意时间子集 \(S\subset I\)，置
\[
 D_R(S)=\int_S\int_{\rho<R}g_B\,d\mu dt,\qquad
 q(S)=\frac1{\lambda\ell}\int_S Vdt .
\]
此页以 \(R\) 表示源侧试验柱半径，原接收环带不变。由 \(\omega^2\le2 g_B\) 及 (4) 的直接估计，对 \(R\ge\sigma\) 有
\[
 \boxed{\quad
 \frac{1}{\lambda}\int_S|W_0|dt
   \le C_A\sqrt{q(S)\,D_R(S)/\mathfrak D}.
 \quad}                                                           \tag{31}
\]
故 \(D_\sigma(I)\) 至少为 \(\mathfrak D\) 的固定倍数。总耗散只在此使用一次，不把多个柱的费用相加。

记 \(p\) 为真实全压力，\(K_R(t)=\int_{\rho<R} k_B\,d\mu\)。对 \(S=[t_1,t_2]\) 定义从柱面进入的对流与压力功、黏性通量、旋流输入
\[
 \begin{split}
 J_R(S)&=-R\int_S\!\int_{\mathbb R}v(t,R,\zeta)(k_B+p)(t,R,\zeta)d\zeta dt,\\
 L_R(S)&=R\int_S\!\int_{\mathbb R}\partial_\rho k_B(t,R,\zeta)d\zeta dt,\\
 F_R(S)&=\int_S\int_{\rho<R}(v/\rho) f^2\,d\mu dt .
 \end{split}
\]
将子午方程点乘 \(B\)，得
\[
 \partial_t k_B+\operatorname{div}_3[(k_B+p)B]-\Delta_3 k_B
                   =-g_B+(v/\rho) f^2 .
\]
轴端由光滑延拓消去。取全空间衰减规范的压力，可先沿轴截断再取极限，正则前缀上 \(B,\nabla B,p\) 平方可积且 \(B\) 有界，\(p\) 的平方界也可从全空间压力的有界 Fourier 乘子和 \(\mathbf u\otimes\mathbf u\in L^2\) 得到。离轴柱面由迹或按几乎处处半径读取。于是
\[
 \boxed{\quad
 K_R(t_2)-K_R(t_1)+D_R(S)=J_R(S)+L_R(S)+F_R(S).
 \quad}                                                           \tag{32}
\]
取 \(L_R^{\rm abs},F_R^{\rm abs}\) 表示对原被积量取绝对值的版本。由 (2)、(30)，
\[
  F_R^{\rm abs}(I)\le\sqrt{L\mathfrak D\cdot Q\lambda\ell}
                    =\sqrt{LQ}\,\eta^2\mathfrak D .                 \tag{33}
\]
\(J_R\) 包含压力做功，正值不代表必有同样大小的物质流入。式 (32) 也是子午动能账，与旋流四次量方程的 \(\lambda/8\) 不可直接相加。

## 2. 实际储量及黏性费用

取 \(x=\log(R/\sigma)\ge0\)。由 (13) 及 \(A_z\le Y\) 逐径向积分，
\[
 \int_I K_R(t)dt\le C_L R^2(1+x)\mathfrak D .                       \tag{34}
\]
对内端 \(\rho<\sigma\)，只需 \(\int_0^1 y|\log y|dy<\infty\)。因此启动许多时窗时能够取到小的起始存量。单靠 (34) 还不能控制黏性注入。

对 \(x\ge0\)，将 \((v,b)(t,\sigma e^x,\zeta)\) 视为 \(L^2(I\times\mathbb R_\zeta)\) 中的一对函数 \(U(x)\)。有
\[
 \|U(0)\|^2\le C_L\mathfrak D,\qquad
 \int_0^\infty\|U'(x)\|^2dx\le L\mathfrak D .
\]
后式因 \(dx=dR/R,\ U'=R\partial_R(v,b)\)。由
\(\int_0^\infty\|U(x)-U(0)\|^2 x^{-2}dx\le4\int_0^\infty\|U'\|^2dx\)，可得
\[
 \boxed{\quad
 \int_1^\infty L_{\sigma e^x}^{\rm abs}(I)\frac{dx}{x}
   \le\int_1^\infty\frac{\|U(x)\|\|U'(x)\|}{x}dx
   \le C_L\mathfrak D .
 \quad}                                                           \tag{35}
\]
所用一维 Hardy 界可在 \(0<x<M\) 将平方差乘 \(x^{-2}\) 分部积分，\(M\) 端为非正，零端由 \(U'\) 平方可积消失，再用 Cauchy–Schwarz 并令 \(M\to\infty\)。

因此对固定 \(\epsilon>0\)，在
\[
 1\le x\le x_{\max}=\tfrac12\log(1/\eta),
 \qquad e\sigma\le R=\sigma e^x\le\sqrt\eta\,d,
\]
除去 \(dx/x\) 测度至多 \(C_L/\epsilon\) 的半径，均有 \(L_R^{\rm abs}(I)\le\epsilon\mathfrak D\)。总测度 \(\log x_{\max}\) 趋于无穷。这里的测度为 \(dR/(R\log(R/\sigma))\)，没有声称对普通半径长度或每个固定倍数的半径都成立。这是同一组耗散给出的许多可选柱面，不能按它们的数量累加。

## 3. 删除由旋流直接生成的压力

写 \(p=p_B+p_\theta\)，分别解全空间压力方程，数据为 \(B\otimes B\) 及 \(f^2 e_\theta\otimes e_\theta\)。交叉张量的一次散度是轴对称纯角向场，二次散度为零。压力 Fourier 乘子与张量的收缩按点有范数一，故
\[
 \int p_B^2d\mu\le\int |B|^4d\mu,\qquad
 \int p_\theta^2d\mu\le V .
\]
记 \(J_R^B\) 为 (32) 中只用 \(p_B\) 的通量，\(J_R^{\theta,{\rm abs}}=R\int_I\int|vp_\theta|d\zeta dt\)。有
\[
 \int_{-\infty}^{\infty} J_{\sigma e^x}^{\theta,{\rm abs}}dx
  =\int_I\int |v/\rho|\,|p_\theta|d\mu dt
  \le \sqrt{LQ}\,\eta^2\mathfrak D .                               \tag{36}
\]
在上节半径范围内再去掉 \(J_R^{\theta,{\rm abs}}>\epsilon\mathfrak D\) 的半径，损失的 \(dx\) 测度至多 \(C\eta^2/\epsilon\)。以下合格半径指同时通过 (35)、(36) 的半径。在这些半径，旋流直接压力贡献和离心力可以分别按各自的实际绝对量处理。旋流影响过的真实 \(B\) 仍完整保留。
