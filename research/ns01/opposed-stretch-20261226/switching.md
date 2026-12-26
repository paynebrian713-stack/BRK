# 速度能否跟上两个分布的交替

2026-12-26 · NS-01 · [判断](README.md) · [联合式](joint.md) · [脉冲前段](windows.md)

## 1. 按同一份动能耗散计费

令 \(I=[s,t]\) 为[式 (2)](joint.md) 的任一区间。用三维空间积分除以 \(2\pi\) 定义向量内积和空间范数，\(\mathbb P\) 为三维无散正交投影。定义
\[
 D(u)=\mathbb P\!\left(\frac{P(u)-Q(u)}{r}e_r\right),\qquad
 E_I=\int_I\|\nabla {\bf u}\|_2^2du ,
 \qquad L_I=\left[H(t)-H(s)+\tfrac12\int_I Kdu\right]_+ .
\]
\(D\) 是读出速度差的向量测试，与接收梯度费用 \(\mathcal D\) 不同。由无散性
\(\langle {\bf u},D\rangle=\int U(P-Q)d\mu\)。对无散向量分布 \(R\)，取
\(\|R\|_{-1}=\sup_{\|\nabla g\|_2\le1,\ \operatorname{div} g=0}|\langle R,g\rangle|\)，先用光滑紧支撑测试再作齐次 Sobolev 延拓。于是
\[
 \|D\|_{-1}\le\|P-Q\|_2 .                                         \tag{5}
\]
确实可先把 \(g\) 对轴旋转作协变平均，保持配对且不增大梯度平方。轴对称场的角导数控制 \(\|g^r/r\|_2\)。这一步还允许两个不同的密度因为只有很小的无散投影而几乎不能做功。

取任意无散测试 \(X\)，两端 \(X(s)=X(t)=0\)。先取光滑空间紧支撑、时间分段光滑且连续的场。令
\[
 \begin{split}
 R_I(X)&=\|D-\partial_u X-\Delta X\|_{L^2(I;\dot H^{-1})},\\
 S_X&=\tfrac12(\nabla X+\nabla X^{\mathsf T}),\\
 M_I(X)&=C_S^2\operatorname*{ess\,sup}_{u\in I}
            \|(\lambda_{\min}(S_X(u)))_-\|_{3/2} .
 \end{split}
\]
\(C_S\) 仍为三维 Sobolev 常数，\(\lambda_{\min}\) 指最小特征值。真实 NS 方程给出
\[
 \int_I\langle{\bf u},D\rangle du
   =\int_I\langle{\bf u},D-\partial_u X-\Delta X\rangle du
      -\int_I\langle{\bf u}\otimes{\bf u}, S_X\rangle du .         \tag{6}
\]
因为 \(\int_I\langle{\bf u},\partial_u X\rangle=-\int_I\langle\partial_u{\bf u},X\rangle\)，压力无贡献，扩散可移到 \(X\)，对流分部积分带负号。空间边界也可由全空间对偶处理。等式对满足相同零端点、可作上述分部积分的衰减测试同样成立，例如 \(X\in H^1(I;H^1)\) 且 \(M_I<\infty\)。其余项由 Hölder 及 Sobolev 控制。

由 (2)、(6)，对每个这样的 \(X\)
\[
             L_I\le R_I(X)\sqrt{E_I}+M_I(X)E_I .                  \tag{7}
\]
右侧两次出现同一未知的 \(E_I\)，先解这个二次不等式。令
\[
 {\cal C}_I=\sup_X
     \left(\frac{2L_I}{R_I(X)+\sqrt{R_I(X)^2+4M_I(X)L_I}}\right)^2 .
\]
\(L_I=0\) 取零。正分子且分母为零意味着假设已矛盾。因此对任一族两两不交的区间，
\[
 \boxed{\quad
       \sum_I {\cal C}_I\le\sum_I E_I\le\tfrac12\|{\bf u}(a)\|_2^2 .
 \quad}                                                            \tag{8}
\]
没有自动按重叠的前段求和。对重叠区间，可乘非负常权 \(w_I\) 且 \(\sum_I w_I\mathbf1_I\le1\)，再合计 \(w_I{\cal C}_I\)。测试只作事后证明。

## 2. 分离和切换给出两种检验

取 \(X=0\) 得到空间条件
\[
              E_I\int_I\|D\|_{-1}^2du\ge L_I^2 .                  \tag{9}
\]
也可直接用 \(\int_I Y\) 替换 \(E_I\)，因为 \(D\) 只与子午向量场配对。若多个时段内 \(D\) 的正反读数交替，(9) 会丢掉时间抵消。

为保留它，把 \(I\) 划成有限个长度至多为 \(\tau\) 的小段 \(J\)，各自令 \(\overline D_J\) 为时间平均。在 \(J\) 上取
\[
       X(u)=\int_{\inf J}^u (D(\xi)-\overline D_J)d\xi .
\]
这里 \(X\) 在每个分界处都为零。固定正规前缀且 \(Y,V\) 有正下界时，该测试可直接使用。源项 \((P-Q)e_r/r\) 的空间导数在轴附近由 \(|\omega/r|^2,|\omega/r||\nabla\omega|\) 及对应的 \(W\) 项控制。角向向量场的光滑性、平方可积及轴商有界给出这些导数属于 \(L^{3/2}\cap L^2\)。投影在平方空间收缩，且在 \(L^{3/2}\) 上有界。若不使用后一性质，也可直接采用下文的平方范数版本。

因此
\[
 \begin{split}
 R_I(X)&\le\left(\sum_J |J|\,\|\overline D_J\|_{-1}^2\right)^{1/2}
                     +\|\nabla X\|_{L^2(I;L^2)},\\
 M_I(X)&\le 2 C_S^2\max_J\int_J\|\nabla D\|_{3/2}du,\qquad
 \|\nabla X\|_{L^2(I;L^2)}
          \le 2\tau\|\nabla D\|_{L^2(I;L^2)} .
 \end{split}                                                      \tag{10}
\]
最后一行用每段原函数的三角不等式、时间 Cauchy–Schwarz 和不交性。若两种测试在每段恰好交换且时间平均为零，第一行的平均项消失。若空间梯度仍受控制，切换越快，原函数越小，能产生的净功就越少。若梯度随切换迅速增大，(10) 不能排除它。这里区分把作用错开与真的能让速度跟随变化。

只用空间平方范数时，由
\(\|{\bf u}\|_4^2\le C_S^{3/2}\|{\bf u}\|_2^{1/2}\|\nabla{\bf u}\|_2^{3/2}\)，(7) 可另写成
\[
 L_I\le R_I(X)\sqrt{E_I}
  + C_S^{3/2}\|{\bf u}(a)\|_2^{1/2}
     \|\nabla X\|_{L^4(I;L^2)} E_I^{3/4}.                          \tag{11}
\]
两种上界可分别代入同一个实际 \(E_I\)，取更强下界，不能把各自要求的费用相加。
