# 有效输运必须离接收多近

2026-12-26 · NS-01 · [判断](README.md) · [固定矩](moment.md) · [自由扩散和同一接收](heat.md)

## 1. 最后一次子午输运的有符号配对

沿用 (1)–(13)。只取上游合格、\(\lambda\ge\sqrt X\)、\(a_J\le A\) 的分量，\(\eta_J=\sigma/d\le\eta(T)\to0\)。低于此水平的归档贡献为 \(o(X)\)，因为 \(V\le4\sqrt X\) 的时间上 \(V^2/X\) 有界且逐点趋零。所有 \(o(1)\) 均相对于 \(T\uparrow T_*\)。固定 \(p\ge a\) 且 \(p<T_*\)，充分晚时 \(s>p\)。取 \(G^p,H,D_Q,\Psi_Q,S_Q\) 如[前页](heat.md)。\(H\) 从 \(p\) 的零入口开始，由真实旋流源经真实漂移演化。

对 \(p\le w<t\)，置
\[
 \mathcal T_Q(t,w)=
 \int H(w)\left[v(w)(\partial_\rho+2/\rho)\Psi_Q(t,w)
                   +b(w)\partial_\zeta\Psi_Q(t,w)\right]d\nu .
\]
这里 \(d\nu=\rho^3d\rho\,d\zeta\)。五维延拓的 \(B\) 有 \({\rm div}_5 B=2v/\rho\)，所以 \(\mathcal T_Q=\langle-B\cdot\nabla H,\Psi_Q\rangle_\nu\)。这个 \(2/\rho\) 项不能省去。任取 \(p\le t_0<t\)，由 Duhamel 等式
\[
 \begin{split}
 \langle G(t),D_Q(t)\rangle_\nu
 &=\langle G^p(t),D_Q(t)\rangle_\nu
    +\langle H(t_0),\Psi_Q(t,t_0)\rangle_\nu\\
 &\quad+\int_{t_0}^t\big(S_Q(t,w)+\mathcal T_Q(t,w)\big)dw .
 \end{split}                                                       \tag{14}
\]
固定正则前缀可先将接收半径截口作平滑逼近。在五维平方空间中 \(D_Q\) 由 (9) 可控，热核梯度的平方空间算子范数为 \(O((t-w)^{-1/2})\)。系数及 \(v/\rho\) 在前缀有界，故分部积分和截口极限可按时间局部可积的界处理。也可先用未分部积分的式子。源轴端无额外输入。

这里“最后”仅指从 \(w\) 到 \(t\) 在 (14) 中接上自由热核。更早的所有输运仍在 \(H(w)\) 中。这个式子没有划定某个流体粒子的最后运动时刻。\(t_0\) 可在每个接收时刻单独选择，不对移动初值求时间导数。

## 2. 一个无需加权涡量上界的时间窗

取
\[
    l=(\sigma^4/d)^{4/7}=\eta_J^{16/7}d^{12/7},\qquad
    \chi_l(\tau)=
      \begin{cases}
        1,&0\le\tau\le l,\\
        2-\tau/l,&l<\tau<2l,\\
        0,&\tau\ge2l .
      \end{cases}
\]
统一有 \(l\to0\)，因而 \(s-2l>p\) 对充分晚的报告成立。在每个 \(t\in I=[s,u]\) 将 (14) 对 \(t_0\in[t-2l,t-l]\) 平均，积分项恰好获得权 \(\chi_l\)。

先估计旧数据的自由扩散项。对 \(G(t_0)\) 用五维高斯平方范数，
\[
 \|e^{(t-t_0)\Delta_5}G(t_0)\|_\infty
                   \le C l^{-5/4}\sqrt{Y(t_0)} .
\]
再对 \(t_0\) 平均，至多 \(C l^{-7/4}(\int_{s-2l}^u Y)^{1/2}\)。由 (9)，这一项配回接收并积时，除以 \(\lambda\) 至多
\[
 C a_J \frac{\sigma^4}{d}l^{-7/4}
                  \left(\int_{s-2l}^{u}Y\,dw\right)^{1/2}=o(1).       \tag{15}
\]
因 \(s\to T_*\) 一致且 \(Y\) 可积。把 \(G(t_0)\) 换成 \(H(t_0)=G(t_0)-G^p(t_0)\) 的代价和 (14) 第一项都由 (10) 控制。显式源项由 (13) 控制。故对两种 \(Q\)，除合计 \(o(X)\) 的例外分量，
\[
      C_Q=\int_I\!\int_{t-2l}^t\chi_l(t-w)\mathcal T_Q(t,w)dw\,dt
                                                +o(\lambda).       \tag{16}
\]
误差还可按每个接收时刻对各被删项取绝对值再合计。\(Q=0\) 处理完整极内圈，无须先通过 (7) 的矩检验。

时间窗相对于档内用时的比值为
\[
            2l/\ell_J=2\eta_J^{16/7}(d^2/\ell_J)d^{-2/7}.
\]
它可以不小，(16) 本身不说明必须在同一档内更新。也没有要求 \(t-2l\) 落在 \(s\) 之后。

## 3. 输运发生的半径也可限制

令 \(0<H_0<1\) 为所取最大滞后，置
\[
     R_J^{\rm tr}(H_0)=2\sigma+16\sqrt{H_0\log(e/H_0)} .
\]
把 \(\mathcal T_Q\) 的显式积分限制到 \(\rho<R_J^{\rm tr}(H_0)\) 定义为 \(\mathcal T_Q^{\rm loc}\)。先完成 (14) 的分部积分再限制，不声称它等同于先硬切输运方程。对 \(\tau=t-w\le H_0\) 和 \(\rho\ge R_J^{\rm tr}(H_0)\)，由 \(D_Q\) 支撑在 \(\rho'<\sigma\)，五维高斯及其导数给
\[
 \sup_{\rho\ge R_J^{\rm tr}(H_0)}
 (1+\rho^2)\big(|\Psi_Q|+|\nabla\Psi_Q|\big)
                \le C H_0\|D_Q(t)\|_{1,\nu} .                       \tag{17}
\]
例如梯度用 \(C\tau^{-3}\exp(-(\rho-\sigma)^2/(8\tau))\)。因 \(\rho\le2(\rho-\sigma)\)，多项式因子用一半指数吸收，另一半留下至少 \((H_0/e)^{16}\) 的衰减，在 \(0<\tau\le H_0\) 上连同 \(\tau^{-3}\) 仍受 \(C H_0\) 控制。常数 16 只取方便值。

对 \(G(w)\) 的部分按 \(\|G(w)\|_{2,\nu}=\sqrt{Y(w)}\)、\(\|B(w)\|_{2,\mu}\le\|{\bf u}(a)\|_2\) 作 Cauchy–Schwarz，付出的系数为 \(\rho|\nabla\Psi_Q|+2|\Psi_Q|\)。对 \(G^p(w)\) 的部分用 \(\|G^p(w)\|_{2,\mu}\le\|G(p)\|_{2,\mu}\)，付出 \(\rho^2|\nabla\Psi_Q|+2\rho|\Psi_Q|\)。物理平方收缩由齐次方程乘 \(G^p\) 得到，额外径向项 \(2\rho^{-1}\partial_\rho\) 给有利轴迹，初值平方可积由正则前缀和角向模态保证。故被删的输运部分在时刻对上的绝对值至多
\[
          C_p H_0\|D_Q(t)\|_{1,\nu}(1+\sqrt{Y(w)}) .
\]
由 (9)、(2) 和 \(\int_a^{T_*}\sqrt Y<\infty\)，在 \(I\) 及允许滞后上合计至多 \(C_p H_0 \sigma^4 a_J\lambda/d=o(\lambda)\)。因此 (16) 可用 \(\mathcal T_Q^{\rm loc}\) 和 \(H_0=2l\)。这里缩小的是输运的径向范围，未固定轴向中心。

## 4. 若要缩到本档用时的一小部分

取全报告统一 \(0<\theta<1\)，每段 \(h=\theta\ell_J\)。令
\[
   I_e=I\cap[s,s+h),\quad I_l=I\setminus I_e,\quad
   R_T=\sup_{a_J\le A}R_J^{\rm tr}(\theta\ell_J),\qquad
   \mathcal Y_T=\int_a^T V(t)\!\int_{\rho<R_T}\omega^2d\mu dt .
\]
上确界只取本页受测的合格分量，空族取零。因 \(\ell_J\le d^2/c_A\)，统一 \(R_T\to0\)。对 \(I_l\) 在 (14) 中取 \(t_0=t-h\ge s\)。记
\[
     \mathcal P_{Q,J}=\int_{I_l}\!\int_{t-h}^t
                      \mathcal T_Q^{\rm loc}(t,w)dw\,dt ,
                    \qquad H_0=h .
\]
若 \(I_l\) 为空则 \(\mathcal P_{Q,J}=0\)，早段实际功不能漏掉。

**早段。** 对 \(Q=0,*\)，[核估计 (4)](../annular-hodge-20261226/kernel.md) 的空间版本给
\[
 |\langle G(t),D_Q(t)\rangle|
      \le C_a\eta_J^2 d^{-2}\sqrt{V(t)Y_{<R_T}(t)},
 \qquad Y_{<R_T}=\int_{\rho<R_T}\omega^2d\mu .
\]
在各分量乘 \(Z_J/\lambda\) 后，系数至多 \(C_A'\eta^2\lambda\)。逐时刻二倍层级满足
\((\sum_J\lambda{\bf1}_{I_e})^2\le4\sum_J\lambda^2{\bf1}_{I_e}\)，因为同一层不重叠。故
\[
 \sum_J\lambda\int_{I_e}Vdt
   \le\sqrt X(4\theta\sum_J\lambda^2\ell_J)^{1/2}\le\sqrt\theta X .
\]
而 \(\sum_J\lambda\int_{I_e}Y_{<R_T}\le2\mathcal Y_T\)。早段加权误差由 Cauchy–Schwarz 控制为 \(C_A'\eta^2\theta^{1/4}\sqrt{X\mathcal Y_T}\)。

**晚段旧数据。** 由 (9) 在四维径向变量取一范数、轴向取二范数，再用四维热核从一到二的范数 \(C/h\) 得
\[
       \|\Psi_Q(t,t-h)\|_{2,\nu}
         \le C_a h^{-1}\sigma^4 d^{-4}\sqrt{V(t)}.
\]
旧数据的 \(G^p\) 部分仍用 (10)。对 \(G(t-h)\) 在 \(\rho<R_T\) 用此界，乘 \(Z_J/\lambda\) 后至多
\[
 C_a\eta^4\theta^{-1}\lambda\int_{I_l}\sqrt{V(t)Y_{<R_T}(t-h)}dt .
\]
这里 \(I_l-h\subset J\)。尽管各段位移不同，逐时刻仍有 \(\sum_J\lambda{\bf1}_{I_l-h}\le2V\)。同样 \(\sum_J\lambda\int_{I_l}V\le2X\)，故加权和至多 \(C_a'\eta^4\theta^{-1}\sqrt{X\mathcal Y_T}\)。

在 \(\rho\ge R_T\)，由 (17) 及 \(\int(1+\rho^2)^{-2}\rho^3d\rho\) 在无穷远的临界性，不能只把 (17) 的逐点界直接积成五维二范数。改用热核尾部的平方范数
\[
 \|{\bf1}_{\rho\ge R_T}\Psi_Q(t,t-h)\|_{2,\nu}
   \le C h^{-5/4} e^{-(R_T-\sigma)^2/(8h)}\|D_Q(t)\|_{1,\nu}
   \le C h\|D_Q(t)\|_{1,\nu}.
\]
这是对每个初始点按完整五维距离积分高斯平方后用 Minkowski。由 (9) 及 \(\int_{I_l} V(t)\sqrt{Y(t-h)}dt\le C\sqrt X\le C\lambda\)，误差一致为 \(o(\lambda)\)。

**合计。** 对早段、晚段及 (10)、(13)、(17) 的误差先取绝对值再合计，得到
\[
 \boxed{\quad
 \sum_{a_J\le A}\frac{Z_J}{\lambda}|C_Q-\mathcal P_{Q,J}|
 \le o(X)+C_A'(\eta^2\theta^{1/4}+\eta^4/\theta)\sqrt{X\mathcal Y_T}.
 \quad}                                                            \tag{18}
\]
取 \(\theta=\eta^{8/5}\) 平衡两项。若
\[
             \mathcal Y_T=o(\eta^{-24/5}X),                         \tag{19}
\]
则除合计 \(o(X)\) 的例外，\(C_Q=\mathcal P_{Q,J}+o(\lambda)\)。而且由上轮 [核余项 (6)](../annular-hodge-20261226/kernel.md)，
\[
 \sum_{a_J\le A}\frac{Z_J}{\lambda}|C_0-C_*|
       \le C_A'\eta^4\sqrt{X\mathcal Y_T}=o(X)
\]
同样成立。这里用同一时刻的二倍权及 \(\sigma\le R_T\)。因此在 (19) 下，若 \(C_0\ge\gamma\lambda\) 的分量承载固定正比例 \(X\)，则在除 \(o(X)\) 权重外的这些分量上，完整极内圈功和矩主项都必须由本段内、滞后不超过 \(\eta^{8/5}\ell_J\) 的局部输运留下至少 \((\gamma-o(1))\lambda\)。

反过来，若在固定正比例权重上完整功达到 \(\gamma\lambda\)，而 \(\mathcal P_{0,J}\le\gamma\lambda/2\)，由 (18) 必有 \(\mathcal Y_T\ge c\eta^{-24/5}X\)。这比上轮仅由极内圈履约得到的四次幂要求更高。它只针对新增的近期输运不足情形。基本动能没有给出 (19)，该条件不是一般首次奇异的已知后果。
