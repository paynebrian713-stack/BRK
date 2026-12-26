# 先看真实符号，再对全部时间段合计

2026-12-26 · NS-01 · [摘要](README.md) · [原分账](budget.md) · [首达分解](crossing.md) · [路径费用](action.md)

## 1. 接收端可支付的一部分

以下使用[式 (2)–(4)](budget.md) 的真实配对和[式 (5)–(6)](crossing.md) 的完整正负分解。设
\[
 h(t)=T_*-t,\quad C_2=\sum_{k\ge2}2^{-k/2}=\frac1{2-\sqrt2},
 \qquad \theta=\frac{\sqrt{h(t)}}{16 C_1 C_2 r M_j}.
\]
\(M_j=\int d\beta_j\) 为这段实际出生区间的总权，\(r\) 为接收半径。\(M_j=0\) 的段直接忽略。对每一对用[式 (9)](action.md) 的中线，保留条件为
\[
                          m_+^{2/3}>\theta .                       \tag{11}
\]
这里 \(m_+\) 已要求到达前和到达后在同一个首达点有方向配合。若 \(\theta\ge2^{2/3}\)，该对不可能通过。不通过者只去掉正项 \(P^+\)，**所有** \(N_0\) 和 \(P^-\) 照留。

令 \(\langle\!\langle X\rangle\!\rangle_T\) 表示对 [式 (4)](budget.md) 的 \(dt\,d\gamma_t\,d\beta_j\) 求和积分，限制在 \(t_{j+2}\le t<T\)。对某个 \(t\in I_n\) 有
\[
 \begin{split}
 \sum_{j\le n-2}\int d\beta_j\,\mathbf1_{\{m_+^{2/3}\le\theta\}}P^+
  &\le\sum_{j\le n-2}\frac{2C_1 M_j}{\sqrt{h_j}}\,
                           \frac{\sqrt{h(t)}}{16 C_1 C_2 r M_j}
     \le\frac1{8r}.
 \end{split}
\]
用到 \(t-s\ge h_j/4\) 和 \(\sum_{j\le n-2}\sqrt{h(t)/h_j}\le C_2\)。由接收 coarea，
\[
 \left\langle\!\left\langle
          \mathbf1_{\{m_+^{2/3}\le\theta\}}P^+
                     \right\rangle\!\right\rangle_T
      \le\frac18\int_a^T\sqrt{\mathcal A\mathcal D_z}\,dt
      \le\frac1{16}\int_a^T(\mathcal A+\mathcal D_z)dt .            \tag{12}
\]
因此在同一列必要报告上有
\[
 \boxed{\begin{aligned}
 \mathcal R_T+
  \left\langle\!\left\langle
      \mathbf1_{\{m_+^{2/3}>\theta\}}P^+-P^--N_0
       \right\rangle\!\right\rangle_T
    -\int_a^T\left(\frac{59}{64}\mathcal A+
                    \frac{9}{16}\mathcal D_r+\frac12\mathcal D_z\right)dt
    \ \ge\ (5/64-o(1))S .
 \end{aligned}}                                                  \tag{13}
\]
(12) 恰好使用 \(1/16\) 的轴商费用及 \(1/16\) 的轴向梯度系数。没有把它计作斜率损失，也没有再次使用前次已花掉的份额。若只愿检查一部分旧源，例如中点早期减半的一组，也可以只在该组执行 (12)，其余组原样保留。两组若都执行，必须共用同一 \(M_j\) 和同一总限额。

## 2. 每个保留的正项必须满足什么

由 \(m_+^2\le A D_1,\ A,D_1\le2\) 和[式 (8)、(10)](action.md)，(11) 要求同一对上同时有
\[
 \begin{gathered}
     A D_1>\theta^3,\qquad A>\theta^3/2,\quad D_1>\theta^3/2,\\
     E_{\rm pre} E_{\rm post}>\theta^3,\qquad
     \sqrt{E_{\rm res}}+|y_0-Z(t)|/\sigma>\sqrt2\,\theta^{3/4}.
 \end{gathered}                                                   \tag{14}
\]
最后一行可以直接在真实速度和接收中点上作必要性筛选。它只给支配 (11) 的较宽集合。即使差异很大，若 \(xy\le0\) 或实际反向与未到达损失同样大，也不能把它当收入。这里每个保留项只指经过有预算的截取后还需考虑的贡献，未断言被截去的各项都非正。

## 3. 不按区间对重复使用接收梯度的上界

还可保留不同出生段的真实贡献大小。令
\[
 \begin{split}
 d\bar\gamma_t&=d\gamma_t/\sqrt{\mathcal D_z(t)},\\
 B_j(t)&=\int d\bar\gamma_t\int d\beta_j\,
                \mathbf1_{\{m_+^{2/3}>\theta\}}m_+^{2/3},\\
 \mathcal K(T)&=\sum_{j:t_{j+2}<T}
        \int_{t_{j+2}}^T\frac{B_j(t)^2}{\sqrt{h(t)h_j}}dt,\qquad
 \mathcal L(T)=\langle\!\langle N_0+P^-\rangle\!\rangle_T .
 \end{split}
\]
零分母处读零。\(\bar\gamma_t\) 质量至多为一。每个出生段的时间权
\(\int_{t_{j+2}}^{T_*}dt/\sqrt{h(t)h_j}=1\)，所以大的重复读取次数不会另乘一个段数。计数仍需按实际 \(M_j\) 加权，未证明其统一有界。由 (6)，
\[
 \begin{split}
 \langle\!\langle\mathbf1_{\{m_+^{2/3}>\theta\}} P^+
                \rangle\!\rangle_T
   &\le 2 C_1\int_a^T\sqrt{\mathcal D_z}
                      \sum_{j:t_{j+2}\le t}\frac{B_j(t)}{\sqrt{h_j}}dt\\
   &\le2 C_1\sqrt{C_2\mathcal K(T)\int_a^T\mathcal D_zdt}.
 \end{split}                                                     \tag{15}
\]
第二步对出生段先用权 \(\sqrt{h(t)/h_j}\) 作 Cauchy–Schwarz，再对时间作一次。没有在每一对上重新扣一整份 \(\mathcal D_z\)。

因此任取 \(0<\varepsilon\le1/2\)，假想奇异要求
\[
 \mathcal R_T-\mathcal L(T)
 -\int_a^T\left[\tfrac{59}{64}\mathcal A+
       \tfrac9{16}\mathcal D_r+(1/2-\varepsilon)\mathcal D_z\right]dt
 +\frac{C_1^2 C_2}{\varepsilon}\mathcal K(T)
 \ge(5/64-o(1))S .                                               \tag{16}
\]
若前面不含 \(\mathcal K\) 的部分在这些报告上至多为 \((5/64-c)S,\ c>0\)，就必须有
\[
 \mathcal K(T)\ge\left(\frac{\varepsilon c}{C_1^2 C_2}-o(1)\right)S .
\]
若 (16) 左侧除以 \(S\) 的全前缀上极限严格低于 \(5/64\)，则排除该首次奇异。若拿不到近期上界，就不能宣称旧源必定负担固定比例。若只想估计强收缩组，可以在 (15) 内仅对该组使用 \(B_j\)，将其他组真实净功完整保留，且不再另用该份 \(\varepsilon\)。

## 4. 何处仍可能失效

* \(M_j\) 是高源的实际轴向总变差的一半。它可能增长，使单对门槛很小。没有独立证明 \(\mathcal K=o(S)\)。
* 两个时间段的路径差在每条路径上分开，但不同端点对的路径可以反复读取相同区域。不能把 (14) 的下界直接按对相加，当成实际黏性耗散。
* (13) 仍包含近期源，未证明真实接收位置不能随历史调整。下一步要检查同一首达分布如何被大量真实接收区间重复使用，优先保留 (5) 的方向相反项和未到达负项。只计到达次数或只在仿射模型中限制中心偏移，不足以解决 (16)。
