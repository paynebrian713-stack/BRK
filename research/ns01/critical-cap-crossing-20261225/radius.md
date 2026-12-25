# 终点接近时，中途半径能否始终接近

接[主稿 (4)–(5)](proof.md)。本节额外检验的是同一三维噪声下的**半径**差。若两条路径在横截面内方位不一致，径向布朗增量也会不同，不能把两个对数半径方程的鞅项直接相消。

## 1. 结论

在单侧事件上令
\[
    J_r=\int_v^t(1/R_{p,w}-1/R_{f,w})^2dw,\qquad
    \mathcal L_0=\{|Y_p-Y_f|\le\eta^2 R,\quad J_r\le\eta^8\},
    \qquad \eta=\kappa^\alpha,\quad 0<\alpha<1/20 .
\]
这里 \(R_{i,w}\) 是相应路径的实际半径，\(R\) 是接收档。用[合计稿 (B2)](bounds.md) 的范数，有
\[
 \boxed{\begin{split}
 \|\mathbf1_{\mathcal L_0} S_p\|_{\rm pair}
                      &\le (C/\mathcal L+\kappa^{\alpha-o(1)})\sqrt B,\\
 \|\mathbf1_{\mathcal L_0}\mathbf1_{E_f\le K+\ell_T}(A-C)\|_{\rm pair}
                      &\le (C/\mathcal L+\kappa^{\alpha-o(1)})\sqrt B,
 \qquad 0\le\ell_T=o(L).
 \end{split}}                                                     \tag{R1}
\]
第二行是对实际落选端的一个子集作估计。\(K\) 从未移动。尤其对[时间占用稿](occupation.md) 的窄跨越，可以取 \(\ell_T=h\)，即使两端首尾的正向速度都很小也能使用。第一行不限另一端超出 \(K\) 多少。对超出很多的落选端自身没有给出第二行的界。

## 2. 同噪声下的两个局部鞅

每次固定 \(v,t\) 和两起点，预先指定哪端记作 \(p\)，最后再限制到实际通过事件。记 \(e_i(w)\) 为径向水平单位向量，\(e_i^\perp\) 为其在水平面中逆时针转九十度的向量。令 \(\phi_i\) 为沿路径连续提升的方位角，初始方位相同。因真实传播漂移是子午速度 \(b\)，没有方位漂移，二维的 \(\log r\) 与局部角度函数都在离轴处调和。故
\[
 \begin{split}
   \log (R_{i,t}/r') &= I_i+N_i,\qquad
   dN_i=\sqrt2\,e_i/R_{i,w}\cdot dB_w,\\
   d\phi_i&=\sqrt2\,e_i^\perp/R_{i,w}\cdot dB_w .
 \end{split}
\]
可先止于内外圆筒，再穷竭。所用扩散正半径起点几乎必不触轴。对角差 \(\Phi=\phi_p-\phi_f\) 和 \(N_p-N_f\)，二次变差各为 \(2J\)，其中
\[
 J=\int_v^t\left|\frac{e_p}{R_{p,w}}-\frac{e_f}{R_{f,w}}\right|^2dw
   =J_r+\int_v^t\frac{2(1-\cos\Phi_w)}{R_{p,w}R_{f,w}}dw .          \tag{R2}
\]
在中间时刻写 \(J_r(w),J(w),Q_i(w)\) 表示积分至 \(w\)。不使用两鞅独立性。

## 3. 角度误差的估计

固定充分大的常数 \(C_2\)。在 \(J_r(w)\) 达到 \(2\eta^8\)、\(Q_p(w)\) 达到 \(2C_2 L\)、\(|\Phi_w|\) 达到 \(\eta^2\) 或运行到 \(t\) 的最早时刻停止。停止前
\[
      |\sqrt{Q_p(w)}-\sqrt{Q_f(w)}|\le\sqrt{J_r(w)}
\]
由二范数三角不等式得到，因此 \(\int_v^{\rm stop}dw/(R_{p,w}R_{f,w})\le C_3 L\)。

取 \(\delta_0=\eta^4\) 及 \(F(z)=\sqrt{\delta_0^2+z^2}\)。有
\[
  F''(z)\le1/\delta_0,\qquad F''(z)z^2\le\delta_0 .
\]
因 \(\Phi_v=0\)，由 Itô 公式、(R2) 和 \(2(1-\cos z)\le z^2\)，
\[
 \mathbb E F(\Phi_{\rm stop})
   \le \delta_0+2\eta^8/\delta_0+C_3\delta_0 L
   \le C_4\eta^4\mathcal L .
\]
停止鞅可积，由 \(|F'|\le1\) 及停止后的二次变差界即得。故
\[
 \Pr\{J_r\le\eta^8,\ Q_p\le C_2 L,\
                         \sup_{v\le w\le t}|\Phi_w|\ge\eta^2\}
                       \le C_4\eta^2\mathcal L .                  \tag{R3}
\]
余下的 \(J_r\le\eta^8,\ Q_p\le C_2L\) 路径有
\(J\le\eta^8+C_3\eta^4 L\le\eta^3\)，充分晚时成立。用指数局部鞅
\(\exp(\xi(N_p-N_f)-\xi^2 J)\)，正负两侧分别取 \(|\xi|=\eta/(4\eta^3)\)，得
\[
         \Pr\{J\le\eta^3,\ |N_p-N_f|\ge\eta/2\}
                             \le 2e^{-1/(16\eta)} .               \tag{R4}
\]
上面是对每一对确定起点和确定时间的无条件界。没有条件于通过筛选之后再使用原来的布朗分布。

由 (R3)–(R4)，在 \(J_r\le\eta^8,\ Q_p\le C_2L\) 上，除去概率至多 \(C_5\eta^2\mathcal L\) 的事件，均有 \(|N_p-N_f|\le\eta/2\)。且在这些时钟条件下
\[
 |Q_p-Q_f|\le\sqrt{J_r}(\sqrt{Q_p}+\sqrt{Q_f})\le C\eta^4\sqrt L .
\]
若 \(\mathcal L_0\) 成立且至少一端 \(g(Y_i)\ne0\)，两终点半径都与 \(R\) 可比，故
\[
 |x_p-x_f|=\left|\log(R_{p,t}/R_{f,t})-(N_p-N_f)-(Q_p-Q_f)\right|
       \le C\eta^2+\eta/2+C\eta^4\sqrt L\le\eta .                 \tag{R5}
\]
这里最后一行限于上述非例外路径。

## 4. 不能直接把小概率乘以净功

先看 (R1) 第一行。\(S_p\) 非零时 \(A\ne0\)，故 \(\mathcal P_p\) 成立。由[旧四项检验第一行](../outward-source-return-20261225/proof.md)
\[
       I_p-(1-1/\mathcal L)Q_p+\tfrac12\log(V(v)/V(t))
                  > L/2-2\log\mathcal L .
\]
配合 \(I_p\le\sqrt{E_pQ_p}\) 及 \(E_p\le K\)，得 \(Q_p\le C_2 L\)。第二行只要 \(A-C\ne0\)，至少一端通过原四项且 \(E_i\le K+\ell_T=(2+o(1))L\)，同理该端 \(Q_i\le C L\)。由 \(J_r\le\eta^8\) 可取共同的大常数 \(C_2\) 使 \(Q_p\le C_2 L\)。因此 (R5) 外的例外概率界覆盖所需的全部非零情形。

在 (R5) 内直接用[相消稿 (A3)](balance.md)。例外部分在第一行用 \(|S_p|\le |A|\)，在第二行用 \(|A|+|C|\)。对所需要的每一端，均有 \(E_i\le(2+o(1))L\)，可用[合计稿 (B3) 的指数界](bounds.md)。先固定一对起点，以 Cauchy–Schwarz 取出例外概率。含四次量比的单端期望至多为
\[
    C\kappa^{-1/2-o(1)}(\eta^2\mathcal L)^{1/2}
       \left(\mathbb E_{v,X_i}
                       [e^{-2Q_i/\mathcal L}|g_{t,R,j}(X_t)|^2]\right)^{1/2}.
\]
剩余期望只依单端，沿用[时间占用稿 §4](occupation.md) 的求和顺序，时间和格因子至多 \(9DR^2\)。用 (C3) 对 \(v\) 积分、(B2) 换元，再合计 \(R,j\) 的输入，故例外部分的 \(\|\cdot\|_{\rm pair}^2\) 至多
\[
     C\kappa^{-1-o(1)}\eta^2\sum_{R,j}\int R^2\|g_{t,R,j}\|_2^2dt
                        \le\kappa^{2\alpha-o(1)}B .
\]
这就得到 (R1)。若 \(E_f\) 可以任意大，最后的指数界不适用于 \(C\)，因此不能把第二行无条件扩大到所有超限路径。

## 5. 剩余机制

由 (R1)，只要通过端相消后的 \(S_p\) 留下 \(cB\) 的正功，除 \(o(B)\) 外须由以下两类提供
\[
     |Y_p-Y_f|>\eta^2 R
       \qquad\text{或}\qquad
     J_r=\int_v^t\left(1-\frac{R_{p,w}}{R_{f,w}}\right)^2
                                  \frac{dw}{R_{p,w}^2}>\eta^8 .   \tag{R6}
\]
对终点接近的一类，还必须同时保留[主稿 (5)](proof.md) 中的偏差差额条件。若限制到[上稿 (2)](../edge-return-20261225/proof.md) 的出生端点，第一类在相同噪声下要求两轨道有至少 \((1-\theta-2\alpha-o(1))L\) 的对数相对伸长，沿用[上稿 (O9)](../edge-return-20261225/overlap.md)。第二类体现中途的相对半径差，允许最后重新靠近。阈值 \(\eta^8\) 随报告趋零，不能声称两轨道在某段固定时长内必须相差固定倍数。这里未获得可以从原预算中另行扣除的耗散。
