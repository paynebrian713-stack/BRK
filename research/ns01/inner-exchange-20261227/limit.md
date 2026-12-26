# 极限动量方程与末时刻

2026-12-27 · NS-01 · [判断](README.md) · [压力 (18)–(21)](pressure.md) · [古老解检验](liouville.md)

## 1. 有界时段内的紧性

取[式 (13)](scaling.md) 的任意序列，以下下标 \(n\) 表示不同前缀。轴向中心可随 \(n\) 选取，选定后在各自时段上不再移动。对每个固定 \(T>0\)，(16) 给出 \(g_n\) 在 \(L^2((-T,0);L^6(\mathbb R^3))\)、全梯度在时空二范数中的界，以及 \(U_n/s\) 在全空间时空二范数中的界。特别地 \(g_n,U_n\) 在每个紧空间区域上均有时空二范数界。取对角子列弱收敛至 \(g,U\)。弱限满足
\[
 \int_{-T}^0\big(\|\nabla g\|_2^2+\|g\|_6^2+\|U/s\|_2^2\big)d\tau
                  \le C M T .                                    \tag{22}
\]
可以先取正有理 \(T\) 再放宽。对 \(U_n/s\) 取弱极限后在紧区域乘 \(s\) 即得到 \(U\)。横向轴线是三维零测集。

还需要 \(g_n\) 强收敛。固定空间测试 \(\psi\in C_c^\infty(\mathbb R^3)\)。由 (15) 的散度形式
\[
  \partial_\tau g_n
   =\Delta_x g_n+\eta_n^2\partial_{yy}g_n
       -\operatorname{div}_x(U_n g_n)-\partial_y(g_n^2)
       -\partial_y\Pi_n .
\]
使用 (16)、(21) 和 Cauchy–Schwarz，得到
\[
 \int_{-T}^0 |\partial_\tau\langle g_n,\psi\rangle|d\tau
       \le C_{\psi,M} T ,\qquad 0<T\le L_n .                        \tag{23}
\]
例如 \(\int\|U_n\|_{2,\operatorname{supp}\psi}\|g_n\|_{2,\operatorname{supp}\psi}\)
受常数倍的 \(M T\) 控制，线性项至多 \(C_\psi\sqrt M\,T\)。该界只对截至零点的过去区间使用。

现将 \(g_n\) 乘空间截断，在包住支撑的固定立方体内作周期 Fourier 展开。由局部 \(L^2_\tau H^1\) 界，模长超过 \(N\) 的频率对总时空平方范数的贡献至多 \(C_T/N^2\)。每个固定系数根据 (23) 有统一总变差和时间二范数界，从而上确界也一致有界。将时间分成长度至多 \(d_t\) 的等网格作分段平均，时间一范数误差至多为 \(d_t\) 乘总变差，利用上确界即得时间二范数误差趋零。固定有限个频率和时间格上可取收敛子列。逐次放宽后
\[
                 g_n\longrightarrow g\quad\text{在每个紧空间区域与 }[-T,0]\text{ 的乘积上按 }L^2\text{ 强收敛} .  \tag{24}
\]
由此 \(g_n^2\) 局部一范数收敛，\(U_n g_n\) 在分布意义下收敛到 \(U g\)。没有假设 \(U_n\) 强收敛。

## 2. 极限方程没有遗留的压力分布

由 (21)、(24)，极限在整个 \(\mathbb R^2_x\times\mathbb R_y\times(-\infty,0)\) 上满足
\[
 \boxed{\quad
 \partial_\tau g+\operatorname{div}_x(Ug)+\partial_y(g^2)=\Delta_x g,
 \qquad \operatorname{div}_x U+\partial_y g=0 .
 \quad}                                                           \tag{25}
\]
轴向黏性项趋零是因为其系数为 \(\eta_n^2\)，局部测试可把导数移到测试上。横向扩散继续保留。压力估计和紧性在穿过轴线的测试上都成立，故 (25) 没有漏掉支撑在轴上的源。这里只需要轴向方程及不可压关系，不要求 \(U\) 单独有闭合的演化律。

## 3. 不让末时刻的读数单独跳掉

由 (16) 的端点估计，可在上述子列中再取
\[
 g_n(0)\rightharpoonup g_{\rm end}\text{ 于 }L^6,\qquad
 \nabla g_n(0)\rightharpoonup\nabla g_{\rm end}\text{ 于 }L^2.
\]
不能直接从时空收敛断言 \(g_{\rm end}\) 是极限轨道的经典终值。用 (23)，对 \(0<\varepsilon<1\)，
\[
 \left|\langle g_n(0),\psi\rangle-
       \frac1\varepsilon\int_{-\varepsilon}^0\langle g_n(\tau),\psi\rangle d\tau
       \right|\le C_{\psi,M}\varepsilon .
\]
先令 \(n\to\infty\)。若 (25) 的极限满足 \(g=0\) 几乎处处，再令 \(\varepsilon\downarrow0\)，即有
\[
                  g_{\rm end}=0,\qquad \nabla g_{\rm end}=0 .       \tag{26}
\]
这个端点步骤用到 (13) 对所有短过去区间的控制。只知道整段平均量有界，不能直接调用 (26)。
