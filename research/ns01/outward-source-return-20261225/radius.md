# 不限制径向扩散时长的出生半径检验

接[合并稿](transfer.md) 和[历史稿](history.md)。沿用 \(R/2\le R_t\le3R\) 的终端支撑，\(r'<\kappa^{1/3}\mathcal L R\) 的出生范围，以及 \(0<t-v\le3D R^2,\ D=\mathcal L^3\)。对这样的贡献，\(\ell=\log(R_t/r')\) 一致趋于无穷。再删除满足
\[
     \boxed{\quad
           \ell + L_V-2\log(1+\ell)\le \tfrac12\log(1/\kappa)
          \quad}                                                   \tag{R1}
\]
的路径，允许中间任意多次离开接收环、返回或靠近轴。对支撑于该范围的任意 \(0\le h\le1\)，有
\[
       \mathcal I_{\mathcal D}(\Pi_t |Y_h|)
         \le C\delta \sqrt{\frac{\log(e+\mathcal L)}{\mathcal L}}
                         \sqrt{B G_z^W}=o(B).                      \tag{R2}
\]
该检验使用 [#420](../cross-record-xi/quartic-first-exit-endpoint-20261217/README.md) 的 \(q=1\) 共轭。本轮直接使用已缩短的历史和按接收档合计的输入。

## 1. 固定档、有限时长的能量

令 \(T_{1,0}\) 为[合并稿 §3](transfer.md) 中 \(q=1\) 且不带指数衰减的最小正传播。所需恒等式为 \(e^{I-Q_d}=e^\ell M_1\)。最小正传播由远离轴的有界圆筒停止后取极限，无需在极限中把 \(M_1\) 当作均值一的真鞅。

对每个 \(R\) 把接收时间按 \(H_R=3D R^2\) 分成格 \(J\)，向前回看一格，记 \(J^*\) 为这两格与 \([a,T]\) 的交。任一向 \(t\in J\) 供给的保留出生均在 \(J^*\)。对该档及格定义
\[
   P(v)=\int_{J\cap[v,T]}T_{1,0}(v,t)g_{R,t}\,dt,\qquad v\in J^*,
   \qquad j=\int_J\|r g_{R,t}\|_2^2dt .
\]
\(P\) 只在本稿表示合并后的非负场。令
\[
  E=\sup_{v\in J^*}\|P(v)\|_2^2+
              \int_{J^*}\|\nabla P(v)\|_2^2dv .
\]
在停止域内乘 \(P\) 作能量估计，零边界、无散漂移给
\[
        E\le C\sqrt j
        \left(\int_{J^*}\int_{R/2<r<3R}
                  P^2/r^2\,d\mu dv\right)^{1/2}.                \tag{R3}
\]
先把零边界解用零延拓到整个半平面。

对 \(0<h\le R\)，用径向微积分从 \(h/2<r<3h\) 连接到 \([A,2A]\)，其中 \(A=4\sqrt D R\)。如[历史稿 (H4)](history.md)，这次直接用于函数 \(P\)，有
\[
 \int_{h/2<r<3h}\frac{P^2}{r^2}d\mu
 \le C A^{-2}\|P\|_2^2+C\log(2eA/h)\|\partial_r P\|_2^2.
\]
对 \(v\) 积分，因 \(|J^*|\le6DR^2\)，第一项可由 \(CE\) 控制。取 \(h=R\) 回代 (R3)，再取 \(h=2^{-k}R\)，写 \(L_D=\log(e+D)\)，得到
\[
 E\le C L_D j,\qquad
 \| \mathbf1_{2^{-k-1}R<r\le2^{-k}R}P/r\|_{L^2(J^*\times d\mu)}
                 \le C\sqrt{(1+k+L_D)L_D j} .                   \tag{R4}
\]
这里的范数表示在时空测度 \(dv\,d\mu\) 下积分。停止域穷竭后最后的平方界由单调收敛保留。

## 2. 先合并所有档和时间格，再对半径比求和

按 \(2^{-k-1}R<r'\le2^{-k}R\) 给出生编号。由小出生半径，充分晚时 \(k\ge c\mathcal L\)，且 \(|\ell-k\log2|\le C\)。在 (R1) 范围内有
\[
       e^{I-Q_d+L_V}
         =e^{\ell+L_V} M_1
         \le C\kappa^{-1/2}(1+k)^{-2}M_1 .
\]
于是[合并稿 (T2)](transfer.md) 在这一范围内取绝对包络后，可逐档、逐格用 (R4) 右侧乘 \(C\kappa^{-1/2}(1+k)^{-2}\) 估计其二范数。对固定 \(k\)，不同二进档 \(R\) 所对应的出生半径区间互不重叠，固定 \(R\) 的 \(J^*\) 重叠次数至多二。故对这个 \(k\) 可以先平方求和，所有 \(j\) 加起来至多为 (T1) 的 \(J\)。下式用 \(J_{\rm all}\) 指该总量，以区别于本稿的时间格。
\[
 \begin{split}
  \|A_h^{\rm abs}\|_{L^2(dv\,d\mu)}
    &\le C\kappa^{-1/2}\sqrt{L_D J_{\rm all}}\,
          \sum_{k\ge c\mathcal L}
          \frac{\sqrt{1+k+L_D}}{(1+k)^2}\\
    &\le C\delta\sqrt{L_D/\mathcal L}\sqrt B .
 \end{split}
\]
最后才与出生侧唯一一份 \(\partial_zW\) 配对，得 (R2)。任意两个不同 \(k\) 所读到的出生可以相同，已经用三角不等式一并估入。这个顺序也允许每个读数按不同的路径标记删除。

对未删路径，(R1) 反面给出
\[
        \frac{r'}{R_t}<
         \frac{\sqrt{\kappa V(v)/V(t)}}{(1+\ell)^2}.
\]
这里的半径比相对扩散终点。由于差核支撑，\(R_t\) 与实际接收半径可比。即使路径在很小半径上有很长的扩散时钟，仍须通过本次检验。
