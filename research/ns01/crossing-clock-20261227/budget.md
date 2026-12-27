# 轨道费用返回真实耗散时缺哪一项

2026-12-27 · NS-01 · [时钟体积](clock.md) · [事后选择](action.md) · [本轮判断](README.md)

## 1. 只在更深的半径上检查

记 \(d_*=\log(1/\delta_{\min})\)。选择任意固定 \(0<\theta'<1\)，例如 \(1/2\)，并令
\[
        a=\frac{1-\theta'}{2(2-\theta')},\qquad
        \mathcal B=\{a d_*\le D\le d_*,\ W>\theta'\}.
\]
在到达 \(d_*\) 之前取最后一次到达 \(a d_*\) 的时刻 \(q_b\)。它只用于已经对所有区间成立的 (18)，不在这里条件化。初始 \(D_0\le 3\log L+\log2<a d_*\)。在 \([q_b,q_*]\) 中 \(D\) 不离开指定深度区间。令 \(t=q_*-q_b\)。由 (18)
\[
 \begin{split}
 \int_{q_b}^{q_*}(W_q-\theta')_+dq
 &\ge (1-a)d_*+(2-\theta')t
          -2\sqrt{(t+L^{-12})(d_*+C\log L)}-4L^{-3}\\
 &\ge \left(1-a-\frac1{2-\theta'}\right)d_*-O(\log L)
       \ge c_{\theta,\theta'} L .                                  \tag{32}
 \end{split}
\]
第二步对 \(t+L^{-12}\) 完成平方，括号恰好为 \(a>0\)。它在每条保留路径上成立。这里要求真正向外的速度超过 \(\theta'/\rho\)，不能靠在很大半径预先取得的净量支付。

## 2. 从起点重叠得到一个实际密度

固定 \(T_0=C_0' L^3\) 覆盖 (17)。对每一符号定义 \(p^\varepsilon\) 为下式的密度，对非负测试 \(\phi\) 有
\[
 \int p^\varepsilon\phi\,d\Gamma=
  \int m\,d\Gamma_0\,\mathbb E\int_0^{T_0}
       {\bf1}_{q<q_*,\ \tau_q>0}\,e^{-A_q^\varepsilon}
                       \phi(\mathbf X_q)dq .                        \tag{33}
\]
未达到 \(d_*\) 时以入口为界。它计算由原接收反演源点出发，在第一次到达末层以前经过同一位置、同一原时刻的总读权。此处尚不乘以后能传回的幅度。用固定钟点体积保持，有 \(0\le p^\varepsilon\le p^0\le \|m\|_\infty T_0\)，其中 \(p^0\) 省略衰减。因 \(q<q_*\) 时还没有 \(ch\) 输入，条件化 (4) 后得到
\[
 \int d\nu_\varepsilon\int_0^{T_0\wedge q_*}\phi(\mathbf X_q)dq
                         =\int p^\varepsilon Z^\varepsilon\phi\,d\Gamma .
                                                                    \tag{34}
\]
左边为未经门槛筛选的完整正测度。筛选后只有对非负量的上界。两式都没有对事后选定的最后一次穿越作条件化。

## 3. 不把经过次数当作新增的耗散

在 \(\mathcal B\) 定义
\[
      R_\varepsilon=p^\varepsilon
                  \frac{s^2(\varepsilon\Omega)_+}{W},\qquad
      d\beta_{\rm rad}=\frac{W^2}{s^4}d\Lambda,\qquad
                         \int d\beta_{\rm rad}\le\beta .
\]
则对任何可测 \(E\subset\mathcal B\)，
\[
 \int d\nu_\varepsilon\int_0^{T_0\wedge q_*}
         {\bf1}_E(\mathbf X_q)(W_q-\theta')_+dq
 \le \int_E R_\varepsilon\,d\beta_{\rm rad}
                         + C\beta\, e^{-2a d_*}.                   \tag{35}
\]
这是将 (34) 中的 \(WZ^\varepsilon d\Gamma\) 化为 \((s^2 Z^\varepsilon/W)d\beta_{\rm rad}\)。上轮超额 \(L^{-3}\) 乘 \(p^\varepsilon\le C L^3\) 后，在此带上还可乘 \(s^2/W\le e^{-2ad_*}/\theta'\)。没有把已纳入 \(\alpha\) 的耗散再算一次。

由 (5)、(32)–(35) 得
\[
  \boxed{\quad
    c_{\theta,\theta'} L\big(C_0/\lambda-o(1)\big)
        \le \sum_{\varepsilon=\pm1}\int_{\mathcal B}
                  R_\varepsilon\,d\beta_{\rm rad}+o(1)
        \le \int_{\mathcal B} p^0\,\frac{s^2|\Omega|}{W}
                           d\beta_{\rm rad}+o(1).
  \quad}                                                           \tag{36}
\]
最后一项不依赖两种符号的惩罚参数。也可用 \(s^2|\Omega|/W=(\sigma^2/d)|\omega|/v\) 在原变量读取。式 (36) 要求耗散加权的乘积增长。没有要求两个因子分别增长。

还有一条路径上的后果。令 \(K_L>0,\ K_L=o(L)\)。若某符号的一条保留路径在 \(\mathcal B\cap\{R_\varepsilon>K_L\}\) 内累计的 \((W-\theta')_+\) 钟积分不到 (32) 下界的一半，则在其余部分至少要有另一半。将 (35) 用于 \(E=\mathcal B\cap\{R_\varepsilon\le K_L\}\)，这些路径两符号合计的 \(\nu\) 质量至多 \(C\beta K_L/L+o(1)\)。仍可沿用 (5)。例如取 \(K_L=\sqrt L\)。密度只需在几乎处处定义，(34) 保证选择不同零测代表不会改变该积分结论。

## 4. 可否证的后续目标

若能证明 (36) 最右积分在所测分量上一致为 \(o(L)\)，就排除了该固定份额分支。可先查 \(p^0\) 和 \(s^2|\Omega|/W\) 高值是否能在同一深层、同一父解的耗散测度下反复重合。若省略衰减的 \(p^0\) 过大，则回到中间带衰减的精确读数。当前的 \(O(L^3)\) 密度上界及 (2) 不给出所需结论。一条轨道上不重叠的层间段，也不能消除不同起点的读权重叠。
