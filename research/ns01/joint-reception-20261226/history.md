# 合并旧输入的速度项，再接回真实涡量

2026-12-26 · NS-01 · [判断](README.md) · [中线覆盖](centers.md) · [核与费用](kernel.md) · [前缀](budget.md)

## 1. 在取上界之前换积分顺序

沿用[上次的原解与方程](../signed-reception-20261226/budget.md)。记 \(u\) 为速度作用的时间，空间位置为 \(Y=(\rho,\zeta)\)。取子午速度 \(B=(v,b)=(u^r,u^z)\)，角涡量 \(\omega=v_z-b_r\)，\(G=\omega/\rho,\ J=f^2/\rho^2\)。则
\[
 (\partial_u-\Delta_5)G=\partial_\zeta J-B\cdot\nabla G,\qquad
 \operatorname{div}_\mu B=\rho^{-1}(\rho v)_\rho+b_\zeta=0 .
\]
用 \(H_\tau=e^{\tau\Delta_5}\)，\(\mathcal U=\partial_z(-\Delta_5)^{-1}\)。定义热传播后的接收测试
\[
 \int \Psi_{t,u}(Y)g(Y)d\mu(Y)
   =\int\Pi(t,X)\mathcal U H_{t-u}g(X)d\mu(X),\quad u<t,
 \qquad
 \Psi_T(u)=\int_u^T\Psi_{t,u}dt .                                  \tag{4}
\]
积分与求导的估计见[核稿](kernel.md)。对真实漂移下的任一有符号子场 \(Q\)，若入口 \(Q(a)\)，源为 \(\partial_\zeta j\)，则
\[
 \begin{split}
 \langle\Pi(t),\mathcal U Q(t)\rangle_\mu
 &=\langle\Psi_{t,a},Q(a)\rangle_\mu\\
 &\quad+\int_a^t\!\int
      [-j(u)\partial_\zeta\Psi_{t,u}
        +Q(u)B(u)\cdot\nabla\Psi_{t,u}]\,d\mu\,du .
 \end{split}                                                       \tag{5}
\]
这是热 Duhamel 式。先对 \(\partial_\zeta j\) 分部积分，再用物理测度下的无散性处理 \(-B\cdot\nabla Q\)。第二项中的 \(Q\) 仍由真实漂移演化。将它换成纯热解会遗漏后续输运。

## 2. 原高旧源只需要三份已有场

令 \(j_j\) 为[上次 (1)](../signed-reception-20261226/budget.md) 只在 \(I_j\) 开启的 \(\mathbf1_{\rho<\ell_j}F_H/\rho^2\)。记从零入口按真实漂移、源 \(\partial_\zeta j_j\) 生成的子场为 \(Q_j(u)\)，令 \(Q_{\le m}=\sum_{j=0}^m Q_j\)，空和为零。对 \(t\in I_n\) 要读的是 \(Q_{\le n-2}(t)\)。将 (5) 积到 \(T\)，再固定 \(u\in I_k\)。令
\[
 \Psi^0=\int_{[u,T]\cap I_k}\Psi_{t,u}dt,\quad
 \Psi^1=\int_{[u,T]\cap I_{k+1}}\Psi_{t,u}dt,\quad
 \Psi^2=\int_{[u,T]\cap[t_{k+2},T]}\Psi_{t,u}dt .
\]
不存在的段取零。则
\[
 \begin{split}
 P_H(T)&=\int_a^T\!\int[-j_k(u)\partial_\zeta\Psi^2
                                      +B(u)\cdot L_T(u)]d\mu du,\\
 L_T(u)&=Q_{\le k-2}(u)\nabla\Psi^0+
         Q_{\le k-1}(u)\nabla\Psi^1+
         Q_{\le k}(u)\nabla\Psi^2 .                              \tag{6}
 \end{split}
\]
因为 \(j>k\) 的输入尚未发生，所有 \(n\ge k+2\) 在 \(u\) 用的都是同一个 \(Q_{\le k}\)。而时刻 \(u\) 的新源只在第三组里有资格被接收。三份场相互嵌套，不能给它们各用一整份耗散。实际应对向量和 \(L_T\) 取范数，保留交叉项。

设 \(d_B(u)=\int(|\nabla v|^2+v^2/\rho^2+|\nabla b|^2)d\mu=\int\omega^2d\mu\)。最后一步由三维无散场的旋度平方恒等式，角度因子已除去。由三维 Sobolev 与 Cauchy–Schwarz，
\[
 \left|\int_a^T\!\int B\cdot L_T\,d\mu du\right|
       \le C_S\left(\int_a^T d_Bdu\right)^{1/2}
               \left(\int_a^T\|L_T\|_{6/5,\mu}^2du\right)^{1/2}.   \tag{7}
\]
对固定正规前缀，\(Q_j\) 在 \(L^\infty_uL^2_\mu\) 有界，由[原输运平方估计](../meridional-pressure-20261226/transport.md) 或直接测试 \(Q_j\) 得到。\(\|\nabla\Psi^i\|_3\) 有界见核稿。这里尚无 \(T\uparrow T_*\) 时第二因子的统一界。若只研究高旧源，不能把其中某一份 \(Q_{\le m}\) 直接替换成 \(G\)。

## 3. 对完整接收先相加，才能只用实际物理量

现在回到原增长式，早于上次删去任何输入的那一步。固定接收 \(t\)，把 (5) 的入口、全部旧输入、近期输入和先前略去的部分一起加回去。每个 \(u<t\) 的原函数和为 \(J(u)\)，当时已经产生的所有子场连同入口之和为 \(G(u)\)。这是同一真实漂移下的线性叠加。也可以直接对完整 \(G\) 用 (5)，得到相同结果。

置
\[
 X_T=(-\partial_\zeta\Psi_T/\rho,\ \partial_\rho\Psi_T/\rho),
 \qquad A_T=\rho X_T^r=-\partial_\zeta\Psi_T,\quad
 \mathcal F_T(u)=\int\left[J A_T+
            \omega(vX_T^z-bX_T^r)\right]d\mu .                    \tag{8}
\]
这里 \(A_T\) 是随空间变化的有符号测试，勿与 \(\mathcal A=\int\Pi/r^2d\mu\) 混淆。等价地，被积函数为
\[
                  (J-bG)A_T+vG\partial_\rho\Psi_T .
\]
同一位置的轴向两项可以直接相消。由[四次增长恒等式 (23)](../meridional-pressure-20261226/axial.md)，
\[
 \boxed{\quad
 \tfrac14\log\frac{V(T)}{V(a)}
  =I_a(T)+\int_a^T\big[\mathcal F_T-\mathcal A-\tfrac34\mathcal D\big]du,
 \quad
 I_a(T)=\int_a^T\langle \Pi(t),\mathcal U H_{t-a}G(a)\rangle_\mu dt .
 \quad}                                                          \tag{9}
\]
\(I_a(T)=O_a(1)\)，用固定正时间 \(G(a)\in L^\infty\cap L^2(d\mu)\)、热收缩和上游 (25) 在单位球内外分开。\(\mathcal D=\int|\nabla W|^2d\mu\)。整个历史由原接收确定，\(X_T\) 使用未来资料，仅作事后估计。

式 (9) 的热测试坐标没有跟随物质中线。中线的真实移动、涡量的后续输运，均由第二项的真实 \(\omega,B\) 保留。不能把 (3) 的负功再从 (9) 扣一次。也不能将 (8) 的两项称作原来的旧和近期两部分。
