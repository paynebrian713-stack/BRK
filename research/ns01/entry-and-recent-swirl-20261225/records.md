# 入口涡量的来源、生产纪录与回看条件

接[主稿](proof.md)。每个保留的高差配对都有同一入口 \(s\)、接收块 \(I_n\) 和半径档 \(R\)。下文 \(s_N,q_N\) 专指 [#414 §1–3](../paired-production-review-20261214/renewal.md) 的生产纪录时刻，和本次的入口及原段左端分开。

## 1. 纪录标签可在入口处比较

记 \(h_j=(T_*-a)4^{-j}\)，本节下标 \(j\) 为生产纪录编号。沿用
\[
 F_{\rm sw}=f/r',\quad Y_G=\|G\|_{2,\mu}^2,\quad
 Z_G=\|\nabla G\|_{2,\mu}^2+\|G(0,\cdot)\|_{2,z}^2,\quad
 W_G(t)=\max_{a\le v\le t}\left(Y_G(v)+2\int_a^v Z_G\right).
\]
令
\(B_j^G=\varepsilon_j h_j^{-3/2},\ L_j=\varepsilon_j^{-1/2}h_j^{-3/2}\)，其中 \(\varepsilon_j\to0,\ \varepsilon_{j+1}\ge\varepsilon_j/2\) 由原稿选定。
\(s_j,q_j\) 分别为 \(W_G\) 首次达到 \(B_j^G,4B_j^G\) 的时间。\(g_j\) 从 \(q_j\) 零入口生成，源为 \(\partial_z Q_j,\ Q_j=(F_{\rm sw}^2-L_j)_+\)，之前补零，始终使用同一真实子午漂移。由原稿 (1)、(3) 的证明
\[
    \sup_{a\le t<T_*}\|G(t)-g_j(t)\|_{2,\mu}^2
          \le (4+o(1))B_j^G .
          \tag{R1}
\]
确实，\(t\le q_j\) 用 \(Y_G\le W_G\)，之后的差场源为 \(\partial_z\min(F_{\rm sw}^2,L_j)\)，其能量上界为 \(Y_G(q_j)+L_j\int_{q_j}^{T_*}\|F_{\rm sw}\|_2^2dt\)。第二项由 #414 (1) 为 \(o(B_j^G)\)。这里没有将只在一个接收块成立的速度时间积分界外推到别的时间。

按[局部稿 §3](local.md) 的物理平方收缩及[上稿 (K2)](../intermediate-ring-bound-20261225/ring.md)，对同一 \(s\) 定义的旧场
\[
 \begin{split}
 |\mathcal T(G^o-g_n^o)|
  &\le C\sqrt{\mathcal L}\,R^{-1/2}\sqrt{B_n^G}\\
  &\le C_\rho \kappa^{1/4}\sqrt{\mathcal L}\,M_R/R
        =o(M_R/R).
 \end{split}\tag{R2}
\]
用 \(h_n\ge\rho\kappa R^2\)，常数允许依 \(\rho\)。同式也可用于入口前后未拆分的差场。这里控制的是中间环带，内截止保留了平方可积的核。

## 2. 入口圆盘上必须已经具备的涡量

定义
\[
 \mathcal Y_R=\frac{1}{\kappa^2 R^3\mathcal L},\qquad
 D_d=\{(r',z'):(r'-r)^2+(z'-z_c)^2<(dR)^2\},\qquad z_c=(z_-+z_+)/2 .
\]
对 \(H=G,g_n\)，[主稿 (9)](proof.md) 与差核平方积分上界 \(C\mathcal L\) 给
\[
     \int_{D_{1/16}}|H^o(t)|^2\,d\mu\ge c\mathcal Y_R
\]
于相应读数时刻。换至 \(R^3 H^o\) 的无量纲平面平方积分，下界为 \(c R^3\mathcal Y_R=c/(\kappa^2\mathcal L)\to\infty\)。用[局部稿 (L4)](local.md) 的无源情形收回入口，\(O_\rho(\kappa^2)\) 的内部误差可忽略。故
\[
             \boxed{\quad
             \int_{D_{1/4}}|G(s)|^2\,d\mu\ge c'\mathcal Y_R,\qquad
             \int_{D_{1/4}}|g_n(s)|^2\,d\mu\ge c'\mathcal Y_R .
             \quad}\tag{R3}
\]
这是同一入口的两个读数，不能相加。这里的平方积分是 \(\omega^\theta/r'\) 的物理 \(L^2\) 平方。它与 \(\int|\nabla u|^2\) 的尺度不同。

## 3. 将供给定位到一个更短的出生区间

在同一报告上按半径档选择唯一 \(N=N(R)\)，使
\[
             h_N^{-3/2}\le\mathcal Y_R<8h_N^{-3/2}.
\]
充分晚时 \(N\to\infty\)，且
\[
      8^{N-n}>\frac{\mathcal Y_R h_n^{3/2}}8
      \ge \frac{\rho^{3/2}}{8\sqrt\kappa\,\mathcal L}\ \longrightarrow\infty .
      \tag{R4}
\]
所以 \(N>n\)，\(q_N\) 是比第 \(n\) 块所配纪录更高的生产门槛。它的实际时刻由方程决定，不能把 \(q_N\) 等同于第 \(N\) 个接收块的起点。由 (R3)
\[
 W_G(s)\ge c'\mathcal Y_R,\qquad
 W_G(q_N)=4\varepsilon_N h_N^{-3/2}=o(\mathcal Y_R),
 \qquad q_n\le q_N<s .
\]
用 (R1) 及物理收缩，
\[
 \sup_{t\ge s}
 \|\mathcal S(t,s)(G(s)-g_N(s))\|_{2,\mu}^2=o(\mathcal Y_R)
 \qquad(t<T_*) .
\]
再配差核，误差为 \(o(M_R/R)\)。于是主稿 (9) 的同一批读数还满足
\[
 \boxed{\quad
 \mathcal T\left(\int_{q_N}^{s}\mathcal S(t,v)\partial_z Q_N(v)dv\right)
     \ge c'' M_R/R .
 \quad}\tag{R5}
\]
这里用线性演化的接续性。比较高、低标签只用原来的真实历史和误差估计。没有凭更换门槛制造新的压缩收入。由 (R1)、(R3) 入口 \(g_N(s)\) 在 \(D_{1/4}\) 的平方积分也至少为 \(c'''\mathcal Y_R\)。以零入口 \(g_N\) 测试其自身方程，用 Young 得
\[
              \int_{q_N}^{s}\|Q_N(v)\|_{2,\mu}^2 dv
                      \ge c'''\mathcal Y_R .
              \tag{R6}
\]
这一估计不是有限动能耗散的扣款。若相同档或不同档的出生时段重叠，不能把 (R6) 当作不交支付。原稿的不交性针对 \([s_j,q_j]\)，而本次 (R5) 从 \(q_N\) 之后才开始取。

特别地，\(t-q_N\ge2\rho\kappa R^2\) 于这些读数上。又 \(h_N\asymp\kappa^{4/3}R^2\mathcal L^{2/3}\)，所以
\[
        (T_*-q_N)/h_N\ge c_\rho\kappa^{-1/3}\mathcal L^{-2/3}.
\]
这是纪录所配的参考时长与实际提前量之间的比较，未给出 \(s-q_N\) 也占同一比例的下界。

## 4. 从入口往前追踪时，必须发生位移或相对运动

从 \((r,z_c)\) 在 \(s\) 时刻出发，沿真实子午速度 \(u_m=(u^r,u^z)\) 反向追踪中心 \(X(v)\)，到
\(s'=\max(q_N,s-R^2)\) 为止。至少有一条成立
\[
 \begin{split}
 &\sup_{s'\le v\le s}|X_r(v)-r|\ge R/4,\\
 &\int_{s'}^s\ \sup_{|y-X(v)|<R/2}
              |u_m(v,y)-u_m(v,X(v))|\,dv> R/64 .
 \end{split}\tag{R7}
\]
第二行只需在第一行不成立时使用，整个圆盘那时都在正半径内。若两条均失败，缩放后满足[局部稿 §1](local.md) 的移动中心条件。若 \(s'=s-R^2\)，由 (L3) 入口圆盘的无量纲涡量平方积分有界，与 (R3) 矛盾。若 \(s'=q_N>s-R^2\)，用 (L2)，初值项至多
\(C R^3 Y_G(q_N)=o(R^3\mathcal Y_R)\)，常数项也同样是小量，仍与 (R3) 矛盾。

因此在半径未明显改变时，共同的轴向平移无法独自通过检验。第二行度量周边速度相对于中心的累计差异，未证明任一指定质点走过相同净距离。两行都使用较早时段，不能解释成每一短配对都发生一次独立重建。

## 5. 下一项的直接目标

(R5) 把旧入口的必要贡献定位在更高纪录之后。[出生稿 (B3)](births.md) 还把这笔贡献限制到一个依年龄变化的近轴范围。下一步在 \([q_N,s]\) 内分清出生与输运。若 (R7) 第一行成立，检验到达入口盘的高源是否真的需要对应的径向迁移。若只发生第二行，估计近处剪切能否形成 (R3) 且不使同一四次接收权耗散过大。多次读到同一源时先合并接收权，再尝试用不交时间或有限物理费用约束它。
