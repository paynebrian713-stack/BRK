# 把接收合并到出生侧，检验向外输运和径向扩散

接[主稿](proof.md)。只检验[历史截断](history.md)以后尚保留的场。与 [#419 §2](../cross-record-xi/quartic-low-birth-radial-clock-20261217/README.md) 共用三维扩散及指数鞅。此处终端、能量输入、全时间求和和归一化不同。出生不需要满足该稿的低振幅门。

## 1. 同一出生上读到的全部接收

把配对积分临时写成 \(\int dt\int d\lambda_t(\xi)\)，其中 \(\xi\) 保留半径档、接收点 \((r,z)\)、\(P,Q,i,j\) 等所有标签，\(d\lambda_t\) 包含 \(\Pi_t\)。具体为[主稿](proof.md) 的 \(\mathcal I_{\mathcal D}(\Pi_t\,\cdot)\) 交换积分次序所得。忘掉配对标签后，此测度按有界覆盖受 \(C\Pi_t\,d\mu\) 控制。

对每个接收记实际差核为 \(P_\xi(Y)\)，用物理测度定义
\[
         \mathcal T_\xi H=\int P_\xi(Y)H(Y)\,d\mu(Y).
\]
因此[二维角积分核](../intermediate-ring-bound-20261225/ring.md) 乘内、外截断之差后要除以终点半径 \(r_Y\)。令
\[
          k_\xi(Y)=P_\xi(Y)/r_Y,\qquad
          g_{R,t}(Y)=\sqrt{V(t)}\int_{\xi\ {\rm in}\ R}|k_\xi(Y)|\,d\lambda_t(\xi),
          \qquad g_t=\sum_R g_{R,t}.
\]
若 \(P_\xi\ne0\)，有 \(R/2<r_Y<3R\)。对 \(\ell=|Y-(r,z)|\) 用二维距离，则
\[
 |P_\xi(Y)|\le \frac{C}{R\ell}\mathbf1_{\ell\le4\delta R}.
\]
定义合计终端量 \(J\)，有
\[
   \boxed{\quad
       J=\int_a^T\|r g_t\|_{2,\mu}^2dt
                \le C\delta^2\kappa B .
        \quad}                                                   \tag{T1}
\]
事实上 \(1_{\ell\le4\delta R}/\ell\) 的二维一范数至多 \(C\delta R\)。在对应环带上 \(r\,drdz\) 与 \(R\,drdz\) 可比，故卷积估计给
\[
 \|r g_{R,t}\|_2^2
 \le C\delta^2 R^2 V(t)\int_{R\le r<2R}\Pi_t^2d\mu
 \le C\delta^2 R^{-2}\int_{R\le r<2R}\Pi_t d\mu.
\]
末步用 \(V\Pi_t=f^4\le C/R^4\)，由真实环量上界。在非空档有 \(R^{-2}\le C\kappa^2 M_l^2\)，其中 \(J_l\ni t\)。输出支撑重叠有界，且 \(\int M_l^2 dt\le CZ\)（在原段分别取值）。用 \(\kappa^2 Z\le\kappa B\) 即得。此处 \(g\) 为非负包络，也有 \(\sum_R\int\|r g_{R,t}\|_2^2dt\le J\)。

## 2. 与真实轴向耗散的精确配对

在出生点 \(X=(r',z')\)，记 \(m_\xi(v,X)\) 为[主稿 (2)](proof.md) 中所有出生标记和时间权，另含 \(\mathbf1_{(f/r')^2>L_N}\)。它在 \([0,1]\) 内。由于径向和时间切口与 \(z'\) 无关，保留源等于
\[
       m_\xi(v,X)\frac{\sqrt{V(v)}}{r'^2}\,\partial_z W(v,X).
\]
这里已对正部作一次链式求导，后面不再对标记求导。

沿原解子午速度 \(b\) 走三维扩散 \(dX_w=b(w,X_w)dw+\sqrt2\,dB_w\)，从 \((v,X)\) 出发，径向坐标为 \(R_w\)，轴对称函数省略角坐标。定义
\[
 \begin{gathered}
 I=\int_v^t U(w,X_w)dw,\quad Q_d=\int_v^t R_w^{-2}dw,\quad
 \ell=\log(R_t/r'),\qquad L_V=\tfrac12\log(V(v)/V(t)).
 \end{gathered}
\]
\(Q_d\) 与原配对组 \(Q\) 分开书写，\(\ell\) 以下只指对数半径比。对任意可测标记 \(0\le h\le1\)，允许依全路径及 \(\xi\) 变化，定义
\[
 A_h(v,X)=\frac1{r'}\int_v^T\!\!\int m_\xi(v,X)\sqrt{V(v)}
          \mathbb E_{v,X}\!\left[h e^{I-Q_d} k_\xi(X_t)\right]d\lambda_t(\xi)\,dt.
 \tag{T2}
\]
在 \(h=1\) 时有
\[
      \mathcal I_{\mathcal D}(\Pi_t\,Y)
             =\int_a^T\!\!\int \partial_z W(v,X) A_1(v,X)d\mu(X)dv ,
 \tag{T3}
\]
其中 \(Y\) 是切后合成读数。对一般 \(h\)，把保留路径的读数记为 \(Y_h\)。右侧改成 \(A_h\)，左侧改成 \(Y_h\)。该等式也可对每个接收先单独使用，再按权积分。取正部时可以保留 \(Y_h>0\) 的接收，不能把 (T3) 中每一出生的正部相加。

为核对半径幂次，设 \(p\) 是终端 \(P_\xi\) 在物理测度下的伴随。由[历史稿 §2](history.md)，在反向时间有 \(p_\tau=(\partial_{rr}-r^{-1}\partial_r+\partial_{zz}+b\cdot\nabla)p\)。令 \(k=p/r\)，直接得到
\[
      k_\tau=(\Delta_3+b\cdot\nabla + U-r^{-2})k .
\]
故 \(p(v,X)/r'^2=r'^{-1}\mathbb E_{v,X}[e^{I-Q_d}k_\xi(X_t)]\)，给出 (T2)。可先在离轴有界圆筒内停止，用 Itô 乘积公式将势移到指数，再取穷竭极限。正规前缀上 \(U\) 有界，\(p/r=O(r)\) 于轴，终端紧支撑离轴，光滑近似后远端有界。轴自正半径几乎处处不可达，亦可对 \(\log R_w\) 停于内外半径，用其漂移 \(U\) 有界令内半径降到零，再放宽外半径。一般标记由实际路径中的可测筛选定义。固定正规前缀上时空截断和正负两部先分别使用，绝对包络可由下节 \(q=0,d=1\) 及该前缀的 \(I,L_V\) 上界控制。相关随机表示背景见 [Lawler §4.3](https://www.math.uchicago.edu/~lawler/finbook.pdf#page=141) 及 [#419 §2](../cross-record-xi/quartic-low-birth-radial-clock-20261217/README.md)。

## 3. 含扩散衰减的全时间估计

对实数 \(q\) 和 \(d>0\) 定义
\[
 M_q=\exp\{q(I-\ell)-q^2Q_d\},\quad
 T_{q,d}(v,t)g=\mathbb E_{v,X}[M_q e^{-dQ_d}g(X_t)],
 \qquad P_{q,d}(v)=\int_v^T T_{q,d}(v,t)g_t\,dt .
\]
则
\[
              \|P_{q,d}/r\|_{L^2(dv\,d\mu)}
                          \le d^{-1}\sqrt J .                      \tag{T4}
\]
确实，\(d\log R_w=U\,dw+\sqrt2 R_w^{-1}e_r\cdot dB_w\)，故 \(M_q\) 为指数局部鞅。止于离轴圆筒，产品公式给漂移 \(b-2q e_r/r\)，三维无散。令 \(P=P_{q,d}\) 对应该域内的零边值演化，反向时间方程含势 \(-d/r^2\) 及非负输入 \(g\)，终值为零。乘 \(P\) 并积分给
\[
    \tfrac12\|P(a)\|_2^2+\int_a^T \|\nabla P\|_2^2dv
        +d\int_a^T\|P/r\|_2^2dv\le \sqrt J\|P/r\|_{L^2(dv\,d\mu)} .
\]
非负数据放宽停止域取单调极限即得 (T4)。这是**先把所有以后接收合并**再估计，跨时段、跨档的交叉项都在平方内。

设 \(H_*=\tfrac12\log(1/\kappa)-\log\mathcal L\)。在以下任一类路径上作删除
\[
 \begin{array}{ll}
 \text{甲}& I-(1-\mathcal L^{-1})Q_d+L_V\le H_*-\log\mathcal L ,\\
 \text{乙}& I-Q_d+2\log(1+Q_d)+L_V\le H_* ,\\
 \text{丙}& \displaystyle \ell+\tfrac52\log(1+Q_d)
                 -\frac{(I-\ell-2Q_d)^2}{4(1+Q_d)}+L_V\le H_* .
 \end{array}                                                       \tag{T5}
\]
若 \(h\) 支撑在该并集，(T2) 即便在期望内把 \(k_\xi\) 换成绝对值，所得包络也满足
\[
  \|A_h^{\rm abs}\|_{L^2(dv\,d\mu)}\le C e^{H_*}\sqrt J,\qquad
  \mathcal I_{\mathcal D}(\Pi_t |Y_h|)
             \le C\delta \sqrt{B G_z^W}/\mathcal L .               \tag{T6}
\]
证明将 \(\sqrt{V(v)}=\sqrt{V(t)}e^{L_V}\) 代入。甲类有
\(e^{I-Q_d+L_V}\le e^{H_*}\mathcal L^{-1} e^{-Q_d/\mathcal L}\)，应用 \(q=0,d=1/\mathcal L\)。
乙类的上界为 \(e^{H_*}\) 乘上 \((1+Q_d)^{-2}\)。丙类用
\[
 \overline M=\int_{\mathbb R} M_{1+y}\,e^{-y^2}\frac{dy}{\sqrt\pi}
      =\frac{e^{I-\ell-Q_d}}{\sqrt{1+Q_d}}
          \exp\left(\frac{(I-\ell-2Q_d)^2}{4(1+Q_d)}\right).
\]
由配方，丙类的指数权至多 \(e^{H_*}\overline M/(1+Q_d)^2\)。将
\((1+Q_d)^{-2}=\int_0^\infty d\,e^{-d}e^{-dQ_d}\,dd\)
代入，(T4) 的 \(d^{-1}\) 可积，且不依赖 \(q\)。这解释了为何全时间估计采用二次衰减。用 Minkowski，再与原轴向梯度作一次 Cauchy–Schwarz，(T1) 即给 (T6)。并集可按首次命中分区，未在估计结果中多次扣除梯度。

最后有一般的不等式
\[
     |(Y)_+-(Y-Y_h)_+|\le |Y_h| .
\]
故即使用删除后剩余的有符号读数重选正部，(T6) 仍约束损失。对未通过删除条件的路径没有先取绝对值。另一个不依赖径向时钟的删除见[半径稿](radius.md)。
