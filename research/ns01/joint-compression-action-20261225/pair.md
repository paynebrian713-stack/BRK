# 只固定原来的一对端点时，可以提高压缩下界

2026-12-25，NS-01。接[主稿 (1)–(12)](proof.md)和[时间估计](variation.md)。这里改变的是证明中检验轴向区间的方法。真实场、#414 标签、端点的选择来源、四次概率和净功目标均保持。连续推导待独立复核。

## 1. 比所有轴向区间同时稳定更贴近原问题

按[空间稿 §3.2–3.3](../joint-quartic-reception-20261225/proof.md)在每一固定的 \(t,r\) 上取 \(\xi=z/r,\ D_z=\partial_\xi\)。沿用该稿 \(g,\beta=c=\alpha=1/4\)，取 \(P'=g+\beta\)。在 \(\mathcal C\) 上向两侧各选第一次累积到 \(c\) 的长度
\[
 a_-=\min\{l\ge0:P(\xi)-P(\xi-l)=c\},\qquad
 a_+=\min\{l\ge0:P(\xi+l)-P(\xi)=c\}.
 \tag{19}
\]
空间稿定义的 \(K\) 保证这些长度存在，原函数连续，长度为正。用紧区间上最大增量是否达到 \(c\) 判断首次到达，故可测。由 \(g+\beta\le r v_i-1/4\) 可知，\(z_\pm=z\pm r a_\pm\) 就是主稿 (3) 的一对见证。这是原证明允许的固定选取，在时刻 \(t\) 选定，回看过程中不再更换。它不要求任意更远的另一对见证也有效。

把主稿 (5) 第二行的任意区间改成只测 \(I=[z_-,z],[z,z_+]\)。其余各项均保留，实际积分按 (6) 记为 \(\mathfrak a_\eta^{\rm pair}\ge\mathfrak a_\eta\)。定义
\[
 Z_T=1+A(T),\qquad \kappa_T=\frac{B_T}{B_T+Z_T},\qquad
 \mathcal L_0=\int_a^T\left(L_1+\tfrac14\int |D_r W|^2d\nu\right)dt ,
 \qquad d\nu=dr\,dz/r.
\]
\(L_1,D_r\) 用空间稿 (6a)。原 \(\mathcal L=\mathcal L_0+\int L_2dt\)，这里重新证明轴向 \(L_2\) 所在的一步，不沿用旧 \(L_2\) 的数值。

**结论。** 存在固定 \(c_\eta>0\)，使得在同一列必要报告上，充分晚时可取 \(E_T^{\rm pair}\subset D_T^*\cap D\) 满足
\[
 \boxed{\begin{aligned}
 \mathfrak a_\eta^{\rm pair}(t,x)&\ge c_\eta\,\kappa_T^{3/2}
                         &&((t,x)\in E_T^{\rm pair}),\\
 \mathfrak W(E_T^{\rm pair})&\ge\tfrac7{64}S+\tfrac13\mathcal G(T)+\mathcal L_0 .
 \end{aligned}}\tag{20}
\]
\(D\) 是主稿 (11) 后去掉例外所得的集合。原接收、两场及同一对端点均逐时稳定。主稿 (16)–(18) 的配对仍成立，退回量用 (20) 门槛的一半。这里不需要先假设 \(A=O(B_T)\)。

更精确地，对任意 \(0<\lambda\le1,\ \delta>0\)，可把 \(E_T^{\rm pair}\) 先选成满足 \(\mathfrak a_\eta^{\rm pair}\ge\lambda\) 的一批点，得到
\[
 \mathfrak W(E_T^{\rm pair})\ \ge\
 \mathcal N(T)+\left(\tfrac{1487}{4096}-\delta\right)\mathcal G(T)
 +\mathcal L_0-\tfrac{53}{4096}S
 -C_{\eta,\delta}\lambda^{2/3}Z_T-o(B_T).
 \tag{21}
\]
这是小积分对原有符号预算的限制，不声称去掉的全部正功单独只有 \(O(\lambda^{2/3}Z_T)\)。被换掉的旧 \(L_2\) 中可能已有相当的抵消。

## 2. 轴向区间截短后，边界项如何支付

令 \(L=L(t)>0\) 是物理长度。记 \(\mathcal C_L=\mathcal C\cap\{r a_\pm\le L\}\)，两侧都要通过。固定 \(t,r\)，把轴向分成长度 \(L/r\) 的 \(\xi\) 区间。每格内用同一个 \(P'=g+\beta\)，只把空间稿 (6b) 的左右极值各限制在本格。记所得 \(K,y\) 为 \(K_j,y_j\)。格内仍有
\[
 |y_j|\le c,\quad y_j=0\ \text{于 }K_j,\quad
 D_z y_j\ge\mathbf1_{K_j^c}(g+\beta).
\]
事实上，令格内两侧最大增量为 \(A_-,A_+\)。则 \(D_z A_-\) 和 \(-D_z A_+\) 几乎处处均不小于 \(g+\beta\)，在各自正值处取等。取 \(c_*=\min(c,(A_-+A_+)/2)\) 及 \(y_j=\min(A_-,c_*)-\min(A_+,c_*)\)，逐段求导即得。格内 \(K_j=\{A_-,A_+\ge c\}\) 上两个端点都在本格，故 \(\mathcal C_0\cap K_j\subset\mathcal C_L\)。没有在格子边界把真实流场设为零。

写空间稿 \(g=\mathbf1_{\mathcal C_0}h-d_{\rm ang}/2-b_-\)，其中 \(d_{\rm ang}\) 是该稿的角向缺额。由 \(c^2=\alpha\beta\)，每格 \(j\) 有
\[
 \int_j(gW^2-\alpha |D_z W|^2)d\xi
 \le \int_{j\cap\mathcal C_L} hW^2d\xi+[y_jW^2]_{\partial j}.
 \tag{22}
\]
因为在 \(K_j\) 外用 \(g\le D_z y_j-\beta\)，分部积分后
\(-2y_j W D_zW-\alpha|D_zW|^2\le y_j^2 W^2/\alpha\)，恰由该处的 \(\beta W^2\) 控制。在 \(K_j\) 内 \(y_j=0\) 且几乎处处导数为零，保留 \(\mathbf1_{\mathcal C_0}h\) 即可。两方向只完成一次平方。

每一边界至多付 \(2cW^2\)。在一个格长内均匀平移整套网格再平均，得到每根线至多 \((2cr/L)\int W^2 d\xi\)。可先在有限格求和再取极限，边界绝对值的平均有限。因为 \(dr\,d\xi=d\nu\)，所有半径合计为
\[
 \frac{2c}{L}\int r^{-1}d\pi_t\ \le\ \frac{4c}{L} X(t).
 \tag{23}
\]
末式用 \(\int W^2drdz=-2\int W\partial_rW\,d\mu\)。在 \(\mathcal C_L\) 上 \(h\,d\nu=q\,d\mu\)。把 (22) 接回空间稿 (6a)，保留四向检验 \(L_1\) 和径向余项，得到
\[
 \mathfrak W(\mathcal C_L)\ge\mathcal N(T)+\tfrac38\mathcal G+\mathcal L_0
                  -4c\int_a^T X(t)/L(t)\,dt-o(S).
 \tag{24}
\]
此处的 \(3/8\) 与旧稿相同。轴向平方已经用于 (22)，不能额外再减旧的 \(L_2\)。

## 3. 具体长度和三类失效

按主稿 §3 的分段，在每个 \(J\) 内令 \(d=t-b_J,\ M_i=M_{i(J)},\ w=M_i^2d\le c_0\)。选
\[
 L(t)=\lambda^{-1/3}w^{1/4}/M_i .
 \tag{25}
\]
取值只需在段的内部指定。每个 \(J\) 上，\(M_i^2dt=dw\)。因此
\[
 \int_a^T L^{-2}dt\le C_\eta\lambda^{2/3} Z_T,\qquad
 \int_a^T X/L\,dt\le C_\eta\lambda^{1/3}\sqrt{Z_T\mathcal G}.
 \tag{26}
\]
用到了 \(\int_0^{c_0}w^{-1/2}dw<\infty\) 和[附录 A](variation.md)的计段。取 \(w^{1/4}\) 是为兼顾段首的速度变化和边界项。

在 \(D\cap\mathcal C_L\) 上，定义
\[
 l_p=c'_\eta d\,p/M_i,\qquad l_I=c'_\eta d/(M_iL),\qquad
 l_*=\min(l_p,l_I,l_f).
\]
其中 \(l_f\) 是主稿 (12) 的全窗旋流时长。由 \(p\le2M_i\) 可选 \(c'_\eta\) 足够小令 \(l_p\le d/2\)。\(l_I\) 本身可大于 \(d/2\)，只用其与另两者的最小值。由[附录 (B2)](variation.md)在 \([t-l_*,t]\) 上，真实速度变化至多 \((\eta/2)p\)，两段的线积分变化又均至多 \(CM_i(l_*/d)L\le\eta/8\)。叠加主稿 (11) 后的差场估计，(5) 对所选两段成立，且 \(q(s)\ge(1-\eta)q(t)\)。故若 \(\mathfrak a_\eta^{\rm pair}<\lambda\)，至少有一项 \(q l_p,q l_I,q l_f\) 小于 \(2\lambda\)。

**点位压缩。** 如 \(q l_p<2\lambda\)，由 \(p=rq\)
\[
 q\le C_\eta\sqrt{\lambda M_i/(rd)} .
\]
因 \(\int r^{-1/2}d\pi_t\le(2X)^{1/2}\)，该批正功至多
\[
 C_\eta\sqrt\lambda
 \left(\sum_J\int_J (M_i/d)^{2/3}dt\right)^{3/4}
 \mathcal G^{1/4}
 \le C'_\eta\sqrt\lambda\,Z_T^{3/4}\mathcal G^{1/4}.
 \tag{27}
\]
每段括号内是 \(\int w^{-2/3}dw\)，由 (A1) 一致有界。这一步用当地梯度控制过分靠近轴的接收质量。

**固定两段。** 如 \(q l_I<2\lambda\)，则
\[
 q\le C_\eta\lambda M_i L/d
 = C_\eta\lambda^{2/3}M_i^2 w^{-3/4}.
\]
每段只付 \(C_\eta\lambda^{2/3}\int_0^{c_0}w^{-3/4}dw\)。所有段合计 \(C'_\eta\lambda^{2/3}Z_T\)。常长划分直接用同一估计会在段首多出一个对数。

**接收变化。** 主稿 (12) 给 \(\int(d/l_f)d\pi_t\le C_\eta\)，由 \(Y\) 的八次尾界积分即可。若 \(q l_f<2\lambda\)，在该时刻的费用至多 \(\min(M_i^2,C_\eta\lambda/d)\)。每段因此至多
\[
 \int_0^{c_0}\min(1,C_\eta\lambda/w)dw
 \le C'_\eta\lambda\log(e/\lambda)\le C''_\eta\lambda^{2/3}.
 \tag{28}
\]
这里保留了整窗每一刻的旋流要求。三项只是对同一失败集的并集上界。

## 4. 对齐原来的报告

取 \(E_T^{\rm pair}=\mathcal C_L\cap D_T^*\cap D\cap\{\mathfrak a_\eta^{\rm pair}\ge\lambda\}\)。从 (24) 出发，按主稿 (4) 两行相减得到
\[
 \mathfrak W(\mathcal C\setminus D_T^*)\le
 \tfrac{53}{4096}S+\tfrac{49}{4096}\mathcal G+o(B_T).
\]
相减时旧 \(\mathcal L\) 完全消去，只用这个差额来删除未通过老门的点。去掉 \(\mathcal C\setminus D\) 另付 \(o(B_T)\)。用 (26)–(28)，将
\[
 C_\eta\big(\lambda^{1/3}\sqrt{Z_T\mathcal G}+
             \sqrt\lambda\,Z_T^{3/4}\mathcal G^{1/4}\big)
 \le\delta\mathcal G+C_{\eta,\delta}\lambda^{2/3}Z_T
\]
代入，得到 (21)。\(\delta\) 来自 (24) 留下的同一份梯度。例外估计与 \(\lambda\) 无关，故可取 \(\delta=1/1024\)，再选 \(\lambda=c_\eta\kappa_T^{3/2}\)，其中 \(c_\eta\le1\) 充分小，令 \(C_{\eta,\delta}\lambda^{2/3}Z_T\le B_T/1024\)。沿必要报告，剩余 \(S,\mathcal G\) 的系数分别为 \(455/4096,\ 1479/4096\)，足以吸收 \(o(B_T)\) 并得 (20)。

## 5. 还能去掉哪些速度很小的点

在同一列报告上，(20) 的 \(E_T^{\rm pair}\) 还可以同时要求
\[
 \boxed{\qquad
 \frac{q(t,x)}{M_i^2}\ge b_\eta\kappa_T,\qquad
 \frac{p(t,x)}{M_i}\ge b_\eta\sqrt{\kappa_T}.
 \qquad}\tag{29}
\]
这里 \(M_i\) 是包含 \(t\) 的原段左端速度尺度，\(b_\eta>0\) 足够小且固定。事实上 \(\sum_J M_{i(J)}^2 |J|\le C_\eta Z_T\)。第一项失效至多花 \(C_\eta b_\eta\kappa_T Z_T\)。对第二项失效的点，用 (23) 的逆半径矩估计有
\[
 \int_a^T\int_{\{p<b_\eta\sqrt{\kappa_T} M_i\}}q\,d\pi_t dt
 \le 2 b_\eta\sqrt{\kappa_T}\sum_J M_{i(J)}\int_J X(t)dt
 \le C_\eta b_\eta\sqrt{\kappa_T Z_T\mathcal G}.
\]
两项合计至多 \(C'_\eta b_\eta B_T\)，可取 \(b_\eta\) 使之不超过 \(B_T/1024\)。从第 4 节未取整的两个系数各减 \(4/4096\)，仍有 \(451/4096>7/64,\ 1475/4096>1/3\)，所以 (20) 保持原样。使用的是同一份余量。

特别是，对任意固定 \(K>0\)，若保留点还满足 \(q/M_i^2\le K\kappa_T\)，则
\[
 \frac{b_\eta}{K\sqrt{\kappa_T}}\le r M_i
 =\frac{p/M_i}{q/M_i^2}\le\frac{2}{b_\eta\kappa_T}.
 \tag{30}
\]
因此当 \(\kappa_T\to0\)，接近这道速率下限的点只能发生在比 \(1/M_i\) 大得多的接收半径上。这里没有宣称这些点占据正功的固定比例。半径仍可趋零。

## 6. 和上一估计怎样比较

- 若只用全空间速度平方的累计上界，主稿 (13) 给 \(c_\eta\kappa_T^2\) 的保证，本稿 (20) 给 \(c_\eta'\kappa_T^{3/2}\) 的保证。比较的是小比值时的幂次。常数不同，第二个结论只要求原来选出的一对端点，保留的余项也不同。
- 若实际受测质量很小，主稿的 \(\mathcal R_T(D_T^*)\) 可能远小于 \(Z_T\)，主稿 (13) 反而能给更大门槛。不能把一条的门槛和另一条的余项拼在一起。
- 若 \(A(T)=O(S\log S)\)，(20) 至少容许 \(c/(\log S)^{3/2}\) 的实际积分。若 \(Z_T/B_T\to\infty\)，(20) 的保证仍趋零。这是保证的局限，未证明实际窗口一定缩短。固定点的持续和移动结构的维持仍有区别。

下一步在 \(\kappa_T\to0\) 的分支，检验 (30) 的半径与 \(q/M_i^2\le K\kappa_T\) 能否同时承担固定比例的必要正功。按 (25) 和 (20)，轴向检验长度至多为 \(C_\eta/(M_i\sqrt{\kappa_T})\)。当半径远超过此长度，须保留同一格内的反向流。若该层不足，再转向更大速率，不能假定 (30) 覆盖全部接收。
