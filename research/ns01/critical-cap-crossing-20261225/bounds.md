# 合并所有接收的比较界与终点位移

接[主稿](proof.md)。用[上稿 (T1)](../edge-return-20261225/transport.md) 的符号，\(g_{t,R,j}\) 已含同一接收的全部实际选择。以下所有物理积分使用 \(d\mu\)。常数可依固定上游参数和原解，不依本次报告。

## 1. 输入、输出和路径选择

令 \(m_{t,R,j}\) 为实际接收分布乘 \(\sqrt{V(t)}\) 的密度，\(g(Y)=\int k(X;Y)m(X)d\mu(X)\)。由[接收界 (9)–(11)](../exterior-pairing-20261225/phase.md) 和[上稿 §1](../edge-return-20261225/transport.md)
\[
 \sum_{R,j}\int R^2(\|m_{t,R,j}\|_2^2+\|g_{t,R,j}\|_2^2)dt\le C\kappa B ,
 \qquad
 \begin{cases}
 |k|\le C/(R^2\ell),\\
 |\nabla_Y k|\le C/(R^2\ell^2),
 \end{cases}                                                     \tag{B1}
\]
其中 \(R\le r_X<2R\)，\(\ell=|X-Y|\) 为子午面距离。核和导数只在
\(R\sqrt\kappa/\mathcal L\le\ell\le4\delta R,\ R/2<r_Y<3R\) 内工作。固定 \(R,t\) 最多三格。每个出生能读取的接收时间在 \([v,v+3DR^2]\) 内。固定 \(r'\) 满足[主稿 (1)](proof.md) 的 \(R\) 至多 \(C\mathcal L\) 个。

对每个端点对上的随机读数 \(F\) 写
\[
 \|F\|_{\rm pair}^2=
         \int\sum_{(z_-,z_+)}\frac{{\cal R}(|F|)^2}{H}d\vartheta .
\]
这是正包络的平方，故连在取期望以前进行的误差比较也受控制。由[上稿 (E1)](../edge-return-20261225/edges.md)
\[
 {\cal N}(F)\le\sqrt{G_z^W}\|F\|_{\rm pair},\qquad
 {\cal R}(|F|)\le J(v,r',z_-)+J(v,r',z_+)
   \ \Longrightarrow\
 \|F\|_{\rm pair}^2\le\int J^2\,d\mu\,dv .                        \tag{B2}
\]
对单侧上界可仅用一端。不能对任意依赖另一端的量直接换元，需要先给出单端上界，或者在换元前消除对另一端的依赖。

对任何非负终端包络 \(g^*_{t,R,j}\) 支撑在 \(R/4<r_Y<4R\)，记
\[
 J_*=\sum_{R,j}\int R^2\|g^*_{t,R,j}\|_2^2dt .
\]
若在单侧事件上 \(|F|\le e^{x_p}g^*(Y_p)\)，或者再乘任意更小的标记，则
\[
               \|F\|_{\rm pair}^2\le\kappa^{-1-o(1)}J_* .          \tag{B3}
\]
事实上，令 \(d_0=1/\mathcal L\)。通过端逐路径有
\[
 e^{x_p}\sqrt{V(v)/V(t)}
   \le \exp\!\left(\frac K{4(1-d_0)}+\tfrac12\epsilon_T L\right)e^{-d_0 Q_p}
   \le\kappa^{-1/2-o(1)}e^{-d_0 Q_p}.
\]
忘掉两端的其他路径限制后，用两端各自的正传播作 (B2) 的上界。[上游全时间 (T4)](../outward-source-return-20261225/transfer.md) 取 \(q=0,d=d_0\)，对合计输入 \(\sum_{R,j}g^*\) 给二范数至多 \(C d_0^{-1}\sqrt{J_*}\)，这里用到输出环带有限重叠。得到 (B3)。

对于在 (1) 半径档内恢复或去掉原四行检验 \(\mathcal P\) 产生的差，有
\[
 \left\|\mathbf1_{\mathcal P_i^c} e^{x_i}|g(Y_i)|\right\|_{\rm pair}
                  \le C\sqrt B/\mathcal L,\qquad i=p,f .          \tag{B4}
\]
此处仍只在单侧事件上读数。证明使用[上稿 (T4) 的正包络](../edge-return-20261225/transport.md)。最后一行检验在 (1) 和原核支撑内自动通过。前三行失败的并集由[上游 (T5)–(T6)](../outward-source-return-20261225/transfer.md) 以 \(C\kappa^{-1/2}\mathcal L^{-1}\sqrt{J_*}\) 控制，取 \(g^*=|g|\) 再用 (B2)。这个失败界不使用 \(E\le K\)，因而也能用于 \(f\) 端。对 \(f\) 端不能直接使用 (B3)。

## 2. 两个终点可以依同一噪声自由移动

对 \(0<\rho\le 1/8\) 取
\[
 \Omega_\rho g(Y)=\sup_{|Y'-Y|\le\rho R}|g(Y')-g(Y)|,\qquad
 G_\rho^*(Y)=\sup_{|Y'-Y|\le\rho R}|g(Y')| .
\]
两者都支撑在 \(R/4<r_Y<4R\)。有
\[
 \boxed{\quad
 \|\Omega_\rho g\|_2\le C\rho\mathcal L\|m\|_2,\qquad
 \|G_\rho^*\|_2\le C\mathcal L\|m\|_2 .\quad}                     \tag{B5}
\]
证明中取 \(\rho=\kappa^\alpha\) 或 \(1/8\)，更一般情况也成立。对每个 \(Y\)，先把输入切到 \(|X-Y|\le2\rho R\)。对给定 \(Y'\) 和 \(Y\)，由 (B1) 的环形支撑，核在 \(X\) 上的平方积分至多 \(C\mathcal L/R^3\)。由 Cauchy–Schwarz，近处差的上确界平方不超过
\[
       \frac{C\mathcal L}{R^3}\int_{|X-Y|\le2\rho R}|m(X)|^2d\mu(X).
\]
对 \(Y\) 的积分至多 \(C\rho^2\mathcal L\|m\|_2^2\)，因为每个 \(X\) 只涉及物理体积至多 \(C\rho^2R^3\) 的终点。

远处有 \(|X-Y|>2\rho R\)。连接 \(Y,Y'\) 的线段上，距离与 \(|X-Y|\) 可比。用 (B1) 的核导数，差的上确界受非负核
\[
     \frac{C\rho}{R|X-Y|^2}
       \mathbf1_{\{cR\sqrt\kappa/\mathcal L\le |X-Y|\le CR\}}
\]
对 \(|m|\) 的作用控制。该核只需在上述输入与扩大输出环上使用。以物理测度估计行和、列和，二者都至多 \(C\rho\mathcal L\)，故由 Schur 估计得到第一式。第二式用 \(G_\rho^*\le |g|+\Omega_\rho g\) 及原核的有界行列和。这一估计允许 \(Y'\) 由另一端的整段路径决定，并未要求位移与输入独立。
