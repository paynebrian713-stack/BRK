# 真实涡量两项的有符号分配

2026-12-27 · NS-01 · [原费用 (29)–(35)](payment.md) · [轴向导数的误差](cutoff.md)

## 1. 把同一原时刻保留下来

[上轮 (14)–(17)](../crossing-clock-20261227/duration.md) 在保留路径上给 \(D_q\ge-C\log L,\ q_*\le C_*L^3\)。起始点由 (4) 有 \(\tau_0\ge P/(2L)\)。由 (3) 至首达末层为止
\[
             \tau_0-\tau_q=\int_0^q s_v^2dv\le C L^{2C+3}
                       =o(P/L),\qquad
             \tau_q\ge P/(4L),                                    \tag{36}
\]
因 \(P\asymp\eta^{-2}\)。令 \(Q_i=\{D\in I_i,\ P/(4L)\le\tau\le H\}\)，不限轴向位置。若无此时间范围则无法留下所述路径。在 (30) 投影时可加上 (36)，故 (33) 第一式仍可对
\[
       \widetilde B_i=\int_{E_i\cap Q_i}
                    p^\varepsilon r_\varepsilon\,d\beta_{\rm rad}
\]
使用。这里 \(E_i\) 就是 (31)，后续均用同一 \(\varepsilon\)。没有把时间截断前的解作为零初值。

## 2. 可微测试及两种范围

置 \(d_i=\sup I_i\)，取固定 \(0<z\le1\)，稍后选得充分小。分别用表中一行，整次计算只用该行。记 \(p_c\) 为表中乘数，\(K_i\) 为向外速度阈值。

| 读法 | \(p_c\) 与 \(K_i\) |
| --- | --- |
| 保留经过密度 | \(\min(p^\varepsilon_\infty,R),\qquad z L\eta^{-1} e^{-2d_i}\) |
| 放宽到同一时空区域 | \(R,\qquad z^2 L^3\eta^{-2}e^{-3d_i}\) |

两行的 \(K_i\) 均一致趋于无穷。记 \(\psi\) 为光滑非减函数，取值于 \([0,1]\)，在 \(x\le1/2\) 为零、\(x\ge1\) 为一。令 \(v_0\) 光滑非增，取值于 \([0,1]\)，在 \(x\le1\) 为一、\(x\ge2\) 为零。对 \(w>0,\ 0\le p\le R\)，定义
\[
 T_i(D,h,w,p)=p w\,\psi(w/\theta')\,v_0(w/K_i)\,
                \psi\left(\frac{p s^2h}{\delta L w}\right),\qquad
 T_i=0\quad(w\le0).                                                  \tag{37}
\]
以下无自变量时总在 \((D,\varepsilon\Omega,W,p_c)\) 读取。这里只放宽原路径下界的上界对象，未改变任何一次原接收读数。在 \(E_i\cap Q_i\cap\{W\le K_i\}\) 上，\(p^\varepsilon\le p_c\)，所有截断取一。因此
\[
 \begin{gathered}
 H_i^{\rm fast}=\int_{E_i\cap Q_i\cap\{W>K_i\}}
                          p^\varepsilon r_\varepsilon\,d\beta_{\rm rad},
 \qquad
 \widetilde B_i\le H_i^{\rm fast}+\int_{Q_i} T_i h\,d\Gamma .         \tag{38}
 \end{gathered}
\]
\(T_i h\) 在全部区域非负。两行的 \(H_i^{\rm fast}\) 都保留 (31) 的原密度和高乘积条件。

[原方程 (4)](../axial-drift-20261227/setup.md) 给 \(s^2\Omega=g_D+\eta^2 W_y\)，其中 \(g_D=-(\sigma^2/d)\rho\,\partial_\rho u^z\)，\(\eta^2 W_y=(\sigma^2/d)\rho\,\partial_\zeta u^r\)。故
\[
 \begin{split}
  \int_{Q_i}T_i h\,d\Gamma &= S_i+J_i,\qquad
   S_i=\int_{Q_i}T_i\frac{\varepsilon g_D}{s^2}d\Gamma,\quad
   J_i=\eta^2\int_{Q_i}T_i\frac{\varepsilon W_y}{s^2}d\Gamma .
 \end{split}                                                       \tag{39}
\]
两项都按原符号计入，允许同层内抵消。[下页](cutoff.md) 将证明对每一行
\[
           \sum_i |J_i|\le C zL+o(1)\quad (z\text{ 固定}),           \tag{40}
\]
其中 \(C\) 不随 \(z\) 变。没有断言 \(\int |T_i W_y|/s^2\) 小。

## 3. 推论及边界

由 \(l_L(x+y)\le l_L(x)+l_L(y)\)（\(x,y\ge0\)）和 \(l_L(x)\le x\)，从 (33)、(36)、(38)–(40) 得，取充分小的固定 \(z>0\)，对表中每一行，
\[
 \boxed{\qquad
   \sum_i l_L(H_i^{\rm fast})+\sum_i l_L((S_i)_+)\ge c L .
 \qquad}                                                          \tag{41}
\]
可用同一 \(z\) 同时保证两行。两次结论不能相加。若把 \(z\) 改为 \(L^{-1/2}\)，下页的界还给 \(\sum_i|J_i|\le C\sqrt L+o(1)\)，代价是两行 \(K_i\) 分别缩小到 \(\sqrt L\eta^{-1}e^{-2d_i}\) 和 \(L^2\eta^{-2}e^{-3d_i}\)。

(41) 用真实 NS 方程排除了一种解释。若超过该行速度阈值的部分对截断对数和只有 \(o(L)\) 的贡献，仅靠 \(\partial_\zeta u^r\) 在剩余区域反复提供同号净量不可行。此时需要 \(-\partial_\rho u^z\) 在 (37) 的同号角涡量、高相对读数区内留下有符号贡献，至少 \(cL/\log L\) 个实际半径层的 \(S_i\) 达到固定正值。这里 \(W=\rho u^r\)，速度阈值指 \(W\)，并非固定的有量纲速度。

第一行保留有衰减的经过密度，但截顶为 \(R\)、放宽到首达前全时限，且 (37) 用平滑选择。因此不能把 \(S_i\) 逐点指认为原路径到访的那一份功。第二行还把密度放宽为常数，适用的速度上限更高。两行都还允许很大 \(W\) 和有符号径向剪切共同供给。
