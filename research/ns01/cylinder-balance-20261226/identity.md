# 同一柱面的物理通量与补量等式

2026-12-26 · NS-01 · [判断](README.md) · [跨层应用](excursions.md) · [上轮跨层证明](../plateau-cost-20261226/levels.md)

## 1. 物理量和剖面

三维全空间无外力、黏性一、光滑有限能量轴对称不可压 NS 强解，初值无散且属 \(H^m,\ m\ge3\)。固定正截点 \(a\)，先取任意有限正则前缀 \([a,T]\)。写
\[
 {\bf u}=v e_r+f e_\theta+b e_z,\quad B=v e_r+b e_z,\quad
 U=v/r,\quad F=f^2,\quad P=F^2,\quad d\mu=r\,dr\,dz,\quad V=\int P\,d\mu .
\]
三维平方范数除以角因子 \(2\pi\)。沿用[旋流四次方程](../joint-quartic-reception-20261225/proof.md)
\[
 (\partial_t+B\cdot\nabla-\Delta_3)P
            =-4(U+1/r^2)P-3|\nabla F|^2 .                           \tag{1}
\]
摆在右侧的 \(3\) 由对 \(f^4\) 求导产生，\(\Delta_3\) 是三维轴对称标量拉普拉斯。记
\[
 \begin{split}
 V_{<R}&=\int_{r<R}P\,d\mu,\qquad V_{>R}=V-V_{<R},\\
 C_R&=\int_{r<R}(-U)P\,d\mu,\qquad
 A_R=\int_{r<R}P/r^2\,d\mu,\qquad G_R=\int_{r<R}|\nabla F|^2d\mu,\\
 \Phi_R&=R\int_{\mathbb R}(\partial_rP-vP)(R,z)\,dz,\qquad
 \mathcal B_R=R\int_{\mathbb R}(|\partial_rP|+|v|P)(R,z)\,dz .
 \end{split}
\]
带下标 \(>R\) 的 \(C,A,G\) 指外圈同一积分。\(A_R\) 未除以 \(V\)。在内柱中积分 (1)，轴端零输入，得到
\[
       V_{<R}'/4=C_R-A_R-\tfrac34G_R+\Phi_R/4,\qquad
       V_{>R}'/4=C_{>R}-A_{>R}-\tfrac34G_{>R}-\Phi_R/4 .             \tag{2}
\]
\(\Phi_R>0\) 表示净流入。下文会控制 \(\int\mathcal B_R\)，从而分别限制对流与扩散，无需假设两者抵消。

## 2. 哪个补量能消掉内圈伸展

固定 \(R>0\)，置
\[
  s_R=(r/R)^4,\qquad n_R=\min(s_R,1),\quad w_R=1-n_R,\qquad
  N_R=\int n_RP\,d\mu,\quad M_R=V-N_R .
\]
\(N_R\ge V_{>R}\)。内部的 \(n_RP=(rf)^4/R^4\) 是环量的四次方乘固定系数。因此内部输运对权重的作用精确抵消内部的 \(-4UP\)。记
\(T_R=\int P(R,z)\,dz,\ J_R=\int_{r<R}r^2 P\,d\mu\)。
由 (1) 或[径向权公式 (4)](../full-peak-drop-20261226/proof.md)，
\[
 \frac14N_R'= C_{>R}-A_{>R}-\frac34\int n_R|\nabla F|^2d\mu
                         +3R^{-4}J_R-T_R .                         \tag{3}
\]
确实 \(D=r\partial_r\) 给 \(Dn_R=4s_R\) 于内圈，外圈为零。\(D^2n_R\) 于内圈为 \(16s_R\)，在 \(\log r=\log R\) 另有质量 \(-4\) 的原子，按 \(dr\,dz/r\) 积分后产生 \(-T_R\)。不能遗漏此项。

把 (3) 的径向项分别配方。内圈有
\[
  \int_{r<R}s_R|F_r+2F/r|^2d\mu
      =\int_{r<R}s_R|F_r|^2d\mu-4R^{-4}J_R+2T_R .
\]
外圈有
\[
  \int_{r>R}|F_r+F/r|^2d\mu
       =\int_{r>R}|F_r|^2d\mu+A_{>R}-T_R .
\]
故精确得到
\[
 \boxed{\quad \tfrac14N_R'+L_R=C_{>R},\quad}                        \tag{4}
\]
\[
 \begin{split}
 L_R={}&\tfrac34\int_{r<R}s_R|F_r+2F/r|^2d\mu
     +\tfrac34\int_{r>R}|F_r+F/r|^2d\mu\\
     &+\tfrac34\int n_R |F_z|^2d\mu+\tfrac14 A_{>R}+\tfrac14 T_R .
 \end{split}
\]
所有损失都非负。特别地，\(|F_r|^2\le2|F_r+F/r|^2+2P/r^2\) 给
\[
             A_{>R}+\tfrac34 G_{>R}\le10L_R .                      \tag{5}
\]
这笔费用由原方程导出，和原方程的耗散有重叠，不能再加一次。

固定前缀上可先取空间截断后放宽。轴上 \(F=O(r^2)\)，在无穷远用平方可积、空间有界和梯度可积处理截断项。柱面恒等式可先按半径几乎处处、时间积分意义使用。正时间光滑前缀上，离轴紧半径区间内的 \(F\) 和一阶导数作为 \(L^2_z\) 函数有连续迹，可由径向的一维 Sobolev 估计得到。因此 (3)–(4) 也可对任一固定正半径使用。下一页选取物理通量时只需几乎处处的版本。

## 3. 与原符号功的联系

同样，内权满足
\[
     \tfrac14 M_R'=C_R-A_R-\tfrac34\int w_R|\nabla F|^2d\mu
                        -3R^{-4}J_R+T_R .                          \tag{6}
\]
其中 \(C_R-A_R\) 使用真实内圈和原有符号。式 (6) 的 \(T_R\) 与 (2) 的 \(\Phi_R\) 不同，前者出自权重斜率跳跃，后者才是物理通量。固定半径的实际结算用 (2) 和 (4)，[移动半径的另一种检验](moving.md) 用 (6)。
