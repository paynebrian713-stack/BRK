# 哪些半径必须有净动力输入，哪里必须由向内速度携带

2026-12-26 · NS-01 · [判断](README.md) · [选窗 (7)–(11)](selection.md) · [压力份额 (16)–(21)](bootstrap.md)

## 1. 不设平均轴向速度上界的结论

取第 (7)–(9) 式的分量。设 \(\mathcal J\) 为所取合格层，每个 \(j\in\mathcal J\) 记 \(R_j=2^j\sigma\)，\(\mathcal S_j\) 为该层通过时窗的并。定义实际时空集合
\[
 \mathcal E=\bigcup_{j\in\mathcal J}
        \big(\mathcal S_j\times\mathcal A_{R_j}\big),\qquad n=|\mathcal J|.
\]
不同层的时间网格可以不同，半径环层内部不交。每层通过窗的总长度至少为 \(c\ell\)。按 (9)
\[
 cn\mathfrak D\le -\int_{\mathcal E}(v/r)H_W\,d\mu dt
  \le\sqrt{A(I)}\left(\int_{\mathcal E}H_W^2d\mu dt\right)^{1/2}.
\]
由 (2)、(3) 的二范数界，\(\int H_W^2d\mu\le C\int|W|^4d\mu\)。令 \(\mathcal J\) 取到 \(c_1d\)，则 \(n\asymp\log(1/\eta)\)，从而
\[
 \boxed{\quad
 \frac{A(I)}{\lambda\ell}\cdot
     \frac{1}{\lambda\ell}\int_I\!\int |W|^4d\mu dt
       \ \ge\ c\,\eta^{-8}\log^2(1/\eta).
 \quad}                                                            \tag{22}
\]
这将[上轮 (40)](../signed-stress-20261226/windows.md) 的测试量改为 \(v\) 和轴向速度差 \(h=b-{\cal M}b\)，并去掉对 \(\chi\) 的先验要求。也能推出原全空间 \(|B|^4\) 版本，因为 Jensen 和 (2) 给
\(\int |{\cal M}b|^4\le\int |{\cal M}(b^2)|^2\le4\int b^4\)。
没有将 \(\alpha\le L\) 或原极内圈占固定份额的条件去掉。

## 2. 压力不能主供的一组相对尺度

在 (7) 的前提中再假设
\[
           \beta\le L_1,\qquad \lambda d\le L_1\eta^{-a_1},
            \qquad 0\le a_1<1/4                                    \tag{23}
\]
对同一批合计至少 \(\delta X\) 的分量成立。固定 \(0<\nu<1/4-a_1\)，只保留
\[
             1\le R_j/\sigma=2^j\le\eta^{-\nu}.
\]
此时 \(R_j\ll d\)，两种选窗长度均有 \(\Delta/\ell=o(1)\)，而且
\[
  b_*^{1/4}g_{R_j}\le C(1+j)\eta^{1/4-a_1-\nu}=o(1)
\]
一致成立。由 (18)–(19)，每个通过窗的压力绝对功都为 \(o(d_S)\)。这里指在对应环层按 \(dr/r\) 积过柱面通量，未声称每个单独半径都有此逐点界。所用 \(g_R\) 也可直接按真实值检查，不必固定成 (23) 的幂次假设。

于是同一批通过窗仍有
\[
  -\int_S\!\int_{\mathcal A_R}(v/r)
      [\,|W|^2/2-{\cal M}(h^2)\,]d\mu dt\ge c d_S .                 \tag{24}
\]
符号不能进一步简化为处处向内。括号中保留的圆盘方差可能使其变号。对这些层重新取 \(\mathcal E\)，仍有 \(n\ge c_\nu\log(1/\eta)\)。由 (2)，对 \(R_{\rm end}=2\eta^{-\nu}\sigma\)，
\[
 \int_0^{R_{\rm end}} |{\cal M}(h^2)|^2rdr
       \le4\int_0^{R_{\rm end}} h^4rdr .
\]
在第 1 节的空间积分中改用 (24)，得到
\[
 \boxed{\quad
 \frac1{\lambda\ell}\int_I\!\int_{r<R_{\rm end}} |W|^4d\mu dt
       \ge c\,\eta^{-6}\log^2(1/\eta).
 \quad}                                                           \tag{25}
\]
推导先用 (24) 在 \(\mathcal E\) 上的联合符号，再用有限圆盘平均，最后用 \(A(I)=\beta\lambda\ell\eta^{-2}\)。这一结论已将所需四次量放到 \(R_{\rm end}/d\to0\) 的小柱内。

## 3. 回到原子午速度和原向内通量

若在 (23) 的同一族上还保留上轮的 \(\chi\le L\)，则可用 (10)–(11) 的共同网格和通过窗。此时 (24) 仍成立，并有
\[
 \boxed{\quad
  -\int_S\!\int_{\mathcal A_R}\frac v r\frac{|B|^2}{2}d\mu dt
      \ge c d_S .
 \quad}                                                           \tag{26}
\]
因为 (19) 对原 \(p_B\) 本身也给出绝对功的小量。(6) 同样处理直接旋流压力。在这些时窗穿过该环层的净供给中，子午动能对流本身必须有固定正份额。压力通过真实演化对速度的影响依然保留。

用第 1 节的集合 \(\mathcal E\)，此时按第 3 节的选择生成。不同层可能使用不同时窗，应按层先取完整的轴向积分。[选窗稿第 3 节](selection.md) 的例外调和和有界，剩下 \(n\ge c_\nu\log(1/\eta)\)。由 (26) 求和得到
\[
 \begin{split}
 c n\mathfrak D
 &\le -\frac12\int_{\mathcal E}\frac v r |B|^2d\mu dt
  = -\frac12\int_{\mathcal E}\frac v r \big(|B|^2-m^2\big)d\mu dt\\
 &\le \frac12\int_{\mathcal E\cap\{v<0\}}\frac{|v|}{r}|B|^2d\mu dt .
 \end{split}
\]
等式用 (1) 的 \(\int v m^2 dz=0\)。末行对原平方量丢掉向外负贡献。差量没有固定符号，须在全体所选区域上计算。分别用 Cauchy–Schwarz 和 \(A(I)\) 上界，得到
\[
 \boxed{\quad
 \frac1{\lambda\ell}\min\!\left\{
   \int_{\mathcal E\cap\{v<0\}} |B|^4d\mu dt,\
   \int_{\mathcal E}(|B|^2-m^2)^2d\mu dt
 \right\}\ge c\,\eta^{-6}\log^2(1/\eta).
 \quad}                                                           \tag{27}
\]
两项下界来自同一个净通量，不可当成两笔支出。每个通过窗内也可由 (26)、(9) 得到相应的单窗下界 \(c\lambda\Delta\eta^{-6}\)，未经跨层求和时没有对数平方因子。

## 4. 对照和剩余问题

式 (27) 把上轮全空间、全时段的必要放大定位到实际补给环层、通过时窗和向内速度区域。它没有把未入选时段的压力功也判为小量，未将环层平均改写成固定柱面上的逐点结论。式 (22)–(27) 均按单个越线分量计算，跨层是空间积分，不累计相交圆柱的总储量。越线分量间也可能重叠。

若 \(\lambda d\) 很大或轴向变化 \(\beta\) 过大，式 (19) 未排除压力主供。即使 (26) 成立，连续的同一股流也可能提供反复输入。还没有证明这些速度四次量与既有预算矛盾，或不同物质来源必须轮换。
