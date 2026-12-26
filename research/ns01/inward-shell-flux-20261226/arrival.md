# 从抵达以后估计接收，不限制起始半径

接[主稿](proof.md)。[上稿 (B4)](../receiver-turnover-20261226/balance.md) 从格初出发，测试函数在外侧为常数。远处的初始质量会带来起始半径比的四次方。现在从环内已经留下的四次量和它随后消失的方式倒推入流。

## 1. 时间格与确定删项

取
\[
  \xi=\kappa e^{64H_0},\qquad \zeta=\kappa e^{48H_0},\qquad
                \kappa\ll\zeta\ll\xi\ll\tau\ll h .
\]
各 \(J\) 从左端起分长度 \(\xi R^2\) 的 \(I\)，末格截短。只留
\(|I\cap\mathcal J_R|\ge\zeta R^2\) 的格，记为 \(\mathcal E\)，则
\[
           \#\mathcal E\le C\kappa B/\zeta=C e^{-48H_0}B .         \tag{1}
\]
这是所有 \(R\) 的总数。固定出生 \(v,r'\)，至多 \(C\mathcal L\) 个 \(R\)，每档在候选时间长度 \(3\mathcal L^3R^2\) 内最多 \(C\mathcal L^3/\xi\) 个细格，包括每个 \(J\) 的截短格。被删时刻在涡量终点核支撑上的前向时钟至多 \(C\mathcal L^4\zeta/\xi\)。按[上稿 (J1)](../receiver-turnover-20261226/returns.md) 的两向估计，反向时钟不变，总绝对误差
\[
             C\delta e^\Lambda(\mathcal L^4\zeta/\xi)^{1/2} B=o(B).
\]
这里只删接收很少的细格，未在细格左端冻结涡量，也无需删去涡量出生晚于该左端的项。保留原有时间权和原格 \(j\)。

## 2. 环内的加权四次量

对每个 \(I=[a_I,b_I)\) 置
\[
 \begin{gathered}
 N_I^+(t)=\max_{t\le v\le b_I}V(v),\quad \gamma_I(t)=1/N_I^+(t),
 \quad \psi_R(r)=\int_r^\infty\chi_R(x)x^{-5}dx,\quad w_R=r^4\psi_R,\\
 M_R(t)=\int\psi_R p(t)d\mu=V(t)\int w_R\Pi_t d\mu,\qquad
                   0\le w_R\le1/4 .
 \end{gathered}
\]
时间向前时 \(\gamma_I\) 非降。取 \(\chi_R\) 如[主稿 §2](proof.md)，记 \(C_\chi=\sup_{r>0}\sum_R\chi_R(r)<\infty\)，则 \(\sum_R w_R\le C_\chi/4\)。这里包含环带内侧的全部半径。积分定义自动给出重叠控制。

由[环量四次方方程 (B1)](../receiver-turnover-20261226/balance.md)，用 \(\psi_R\gamma_I\) 作测试函数，时空积分测度为 \(d\mu\,dt\)，有
\[
\begin{split}
 \int_I\!\!\int\chi_R(U_--U_+)\frac{p}{r^4N_I^+}
  &=[M_R\gamma_I]_{a_I}^{b_I}-\int_I M_R d\gamma_I\\
  &\quad+\int_I\!\!\int\frac{12\psi_R\Gamma^2|\nabla\Gamma|^2
                    -(\psi_R''+3\psi_R'/r)p}{N_I^+} .
\end{split}                                                      \tag{2}
\]
\(p=O(r^8)\) 于轴端。可先离轴、截断轴向，再穷竭。固定前缀的光滑性、能量以及 \(f/r\) 和 \(\nabla f\) 的平方可积性控制边界项。具体地，轴附近删去半径 \(<\varepsilon\) 时新增的二阶及奇异漂移项至多为 \(C_R\varepsilon^{-2}\int_{r<2\varepsilon}p\,d\mu\le C_R\varepsilon^2 V\)，轴向截止的一、二阶误差由 \(\psi_R p\le f^4/4\) 支配。时间最大值用 Stieltjes 分部积分。第一项至多 \(1/4\)，第二项非正。若改用从左端算起的最大值，该符号会反过来。

## 3. 原梯度费用的系数

在每个时刻先除以 \(V(t)\)，用
\(r w_R'=4w_R-\chi_R\) 以及
\(\psi_R''+3\psi_R'/r=2\chi_R/r^6-\chi_R'/r^5\)。则 (2) 的最后一个空间积分在乘 \(V/N_I^+\) 以前为
\[
\begin{split}
 &\int\left\{3w_R|\nabla W+2W e_r/r|^2
                  +(\chi_R'/r-2\chi_R/r^2)\Pi\right\}d\mu\\
 &=\int\left\{3w_R|\nabla W|^2+
       \left[\frac{4\chi_R-12w_R}{r^2}+\frac{\chi_R'}r\right]\Pi\right\}d\mu.
\end{split}                                                      \tag{3}
\]
交叉项为 \(6w_R\partial_r\Pi/r\)，积分后为 \(-6 w_R'\Pi/r\)。余项括号绝对值至多 \(C/R^2\)，因为 \(w_R=O((r/R)^4)\) 于内侧，外侧在 \(3R\) 以外为零。形式代入 \(\chi\equiv1\) 则 \(w=1/4\)，得到 (1) 中的 \(3/4\) 和 \(1/r^2\) 两项系数，符号相同。

保留与时间格相配的权
\[
 \alpha=\sum_{(R,I)\in\mathcal E}\mathbf1_I(t)\frac{V(t)}{N_I^+(t)}\chi_R(r),
 \qquad \beta_*=\sum_{(R,I)\in\mathcal E}\mathbf1_I(t)
                                       \frac{V(t)}{N_I^+(t)}w_R(r).
\]
\(\alpha\le C_\chi,\ \beta_*\le C_\chi/4\)。令
\[
 \begin{split}
 \mathfrak I_D&=\sum_{(R,I)\in\mathcal E}
  \int_{I\cap\mathcal J_R}\!\int_{F_{R,t}}
       \mathbf1_{N_I^+\le DV(t)}U_-\Pi\,d\mu dt,\\
 \mathfrak R_\alpha&=\iint\alpha U_+\Pi,\qquad
       \mathcal G_{\beta_*}=\iint\beta_*|\nabla W|^2 .
 \end{split}
\]
由 (1)–(3)，在实际接收上 \(\chi_R=1\)，其余向内项非负，故
\[
 \mathfrak I_D\le D\left(\mathfrak R_\alpha+3\mathcal G_{\beta_*}
                 + C(1+\xi)e^{-48H_0}B\right).                   \tag{4}
\]
此式还适用于任意更小的接收正份额。不需先选一个起始半径或限制向外累计。

## 4. 从 (4) 回到原符号功

用 \(m'\) 表示保留格中带 \(N_I^+\le DV(t)\) 的原 \(m\)。由[上稿 (B6)](../receiver-turnover-20261226/balance.md) 的同一逐点估计，
\[
             \sum_{R,j}\int_a^T R^2\|m'_{t,R,j}\|_2^2dt
                                   \le C\kappa\mathfrak I_D .      \tag{5}
\]
核行列、涡量端的有限重叠及[原两向估计 (R5)–(R6)](../signed-reuse-20261225/reuse.md) 给
\[
 \begin{split}
 |P_{\rm calm}(D)|&\le C\delta e^\Lambda\sqrt{G_z^W\mathfrak I_D}+o(B)\\
 &\le C\delta e^\Lambda
         \sqrt{D G_z^W(\mathfrak R_\alpha+3\mathcal G_{\beta_*})}+o(B)\\
 &\le C_1\delta e^\Lambda
         \sqrt{D G_z^W(\mathfrak R+\tfrac34\mathcal G)}+o(B).
 \end{split}                                                      \tag{6}
\]
\(C_1\) 包含 \(\sqrt{C_\chi}\)。误差一致，因为 \(G_z^W\le B,\ 1\le D\le e^{8H_0}\) 且 \(\Lambda\le H_0\)。也可直接在原接收乘 \(V/N_I^+\) 并去掉增长限制，(4)–(6) 的费用取 \(D=1\)。这最后一种读数带有折扣，未覆盖原功的全额。若是单端的非线性相消，(6) 对时间分流直接成立，按空间份额相减时只可用一阶 Lipschitz 误差控制。

与原同格预算比较时，仍有部分反向功可能已经被使用。具体系数见[分账](budget.md)。
