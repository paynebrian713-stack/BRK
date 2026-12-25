# 两个时间估计和一次轴向取迹

2026-12-25，NS-01。供[主推导](proof.md)使用。第一部分只用真实三维强解。第二部分使用 [#414 的同一标签](../paired-production-review-20261214/renewal.md)和[上轮附录 (V5)–(V6)](../joint-chord-duration-20261225/variation.md)。计算取在紧正规前缀上，所有常数均不依赖此前缀的终点。本文 \(L^p\) 对三维场用全空间，对轴对称标量用 \(d\mu=r\,dr\,dz\)，相差的固定角因子吸收在常数中。

## A. 用真实速度给时间分段

记 \(M(s)=\max(\|u(s)\|_\infty,(T_*-s)^{-1/2})\)，\(A(T)=\int_a^T M^2dt\)。从 \(s_0=a\) 开始，令
\[
 M_i=M(s_i),\qquad l_i=c_0/M_i^2,\qquad s_{i+1}=s_i+l_i
 \tag{A1}
\]
直至覆盖 \(T\)，最后一段按 \(T\) 截断。\(c_0>0\) 是充分小的绝对常数。每段内有
\[
 M(v)\le 2M_i .
 \tag{A2}
\]
证明用三维热核 \(K_\lambda\) 及 \(B_\lambda=e^{\lambda\Delta}\mathbb P\operatorname{div}\)，\(\mathbb P\) 为 Leray 投影。其张量核的分量是热核一阶导数和从 \(\lambda\) 到无穷的热核三阶导数积分的线性组合，直接用高斯缩放有
\[
 \|B_\lambda\|_{L^1_{\rm kernel}}\le C\lambda^{-1/2},\quad
 \|\partial_\lambda B_\lambda\|_{L^1_{\rm kernel}}\le C\lambda^{-3/2},\quad
 \|\partial_\lambda K_\lambda\|_1\le C/\lambda .
\]
从 \(s_i\) 写
\(u(v)=e^{(v-s_i)\Delta}u(s_i)-\int_{s_i}^vB_{v-w}(u\otimes u)(w)dw\)。
若此前范数至多 \(2M_i\)，右边至多 \((1+C\sqrt{c_0})M_i<2M_i\)。由首次到达法和 \(l_i\le c_0(T_*-s_i)\)，得到 (A2)。

**计段。** 若一完整段上 \(\int M^2<c_0/16\)，其中有 \(M(v)<M_i/4\)。从 \(v\) 再用 (A2)，其保证长度至少是 \(16l_i\)，故 \(M_{i+1}\le M_i/2\)。其余完整段各耗至少 \(c_0/16\)，且 \(M_{i+1}\le2M_i\)。把相邻比值连乘，末个起点的 \(M\) 至少是 \((T_*-a)^{-1/2}\)。因此前一类段数至多为后一类段数加 \(\log_2(M(a)\sqrt{T_*-a})\)。最后一段至多多计一次。每个固定 \(T<T_*\) 上也可直接由 \(M\) 有界看出段数有限。

按主稿的块界、标签起点及 \(\mathcal N\) 的总变差继续切段。由于
\[
 \mathcal N'\le\sup_{r>0}(\|u\|_\infty/r-r^{-2})=\|u\|_\infty^2/4,\qquad
 \int_a^T|\mathcal N'|=2\int_a^T(\mathcal N')_+-\mathcal N(T),
\]
若 \(\mathcal N(T)\ge0\)，其变差至多 \(A(T)/2\)。每个块至多一个内部标签起点，块数至多 \(1+S/\log4\) 且 \(S\le A\)。故切成任一固定小变差的子段后，总段数至多 \(C_\eta(1+A)\)。不要求每个短段都单独消耗一份固定的速度积分。

## B. 同一时间段内真实速度及旋流的变化

令 \(J\) 为上述任一子段，左端 \(b\)，属于第 \(i\) 个原段。设 \(\mathbf w=f\mathbf e_\theta\) 为三维旋流向量，\(\mathbf u_m=u-\mathbf w\)。则在 \(b<v\in J\) 有
\[
 \|\partial_v u(v)\|_\infty\le C M_i/(v-b),\qquad
 \|\partial_v\mathbf w(v)\|_4\le C\|\mathbf w(b)\|_4/(v-b).
 \tag{B1}
\]
这里从三维方程直接估计旋流，无需给 \(u^r/r\) 的时间导数另加假设。

取穿过轴的平面反射 \(R=\operatorname{diag}(1,-1,1)\)。按轴对称性，
\(Ru(v,Rx)=\mathbf u_m(v,x)-\mathbf w(v,x)\)。
方程、热核和投影都与正交变换相容。将两份积分式作差再除二，\(\mathbf w\) 的非线性张量恰是
\[
 F_w=\mathbf u_m\otimes\mathbf w+\mathbf w\otimes\mathbf u_m.
\]
这只使用同一条真实解。由四次恒等式 \(\mathcal N'\le\|u\|_\infty^2/4\)，有 \(\|\mathbf w(v)\|_4\le e^{c_0}\|\mathbf w(b)\|_4\)。

说明 (B1) 的时间微分。把 \(b\) 平移到零。对 \(z=u\) 或 \(\mathbf w\) 的积分项分为
\[
 \int_0^{v/2} B_{v-y} F(y)dy+
 \int_0^{v/2} B_y F(v-y)dy,\qquad
 F=u\otimes u\ \text{或}\ F_w .
\]
在 \(L^p\) 范数下，对第一项求核导数，加上两项的边界值，总量至多 \(C v^{-1/2}\sup_{0\le y\le v}\|F(y)\|_p\)。余项至多
\[
 C\int_0^{v/2} y^{-1/2}\|F'(v-y)\|_pdy .
\]
先取 \(u,p=\infty\)。记 \(Y=\sup_{0<y\le v} y\|u'(y)\|_\infty\)。初值的热项及上述各项给
\[
 Y\le C M_i+C\sqrt v\, M_i^2+C\sqrt v\,M_iY .
\]
由 \(v\le l_i\) 选小 \(c_0\) 吸收末项。再取 \(\mathbf w,p=4\)，记 \(Z=\sup_{0<y\le v} y\|\mathbf w'(y)\|_4\)。用已经证明的 \(\|\mathbf u_m'(y)\|_\infty\le CM_i/y\) 和 \(F_w\) 的乘积式，得到
\[
 Z\le C\|\mathbf w(0)\|_4+C\sqrt v\,M_i(\|\mathbf w(0)\|_4+Z).
\]
同样吸收。因 \(a>0\) 且只在紧正规前缀求导，起初的两个上确界有限，估计与该先验有限值无关。

设 \(\int_J|\mathcal N'|\le\eta/32\)，\(t\in J,\ d=t-b,\ 0<l\le d/2\)。于是
\[
 \sup_{s\in[t-l,t]}\|u(s)-u(t)\|_\infty\le C M_i l/d,\qquad
 \left\|\sup_{s\in[t-l,t]} |f(s)-f(t)|\right\|_{4,\mu}
       \le C(l/d)V(t)^{1/4}.
 \tag{B2}
\]
第二项先沿时间积分绝对导数，再用 Minkowski，不交换上确界与空间范数。此处 \(\|\mathbf w(b)\|_4/\|\mathbf w(t)\|_4\le e^{\eta/32}\)。

## C. 真实场与同一标签之差

在 \(J\subset I_n\) 且 \(b\ge q_n\) 上，记 \(h=h_n,\ \varepsilon=\epsilon_n\to0\)，后者为 [#414 §1](../paired-production-review-20261214/renewal.md) 的递推量。写
\[
 D=G-g_n^+,\quad H=(-\Delta_5)^{-1}D,\quad U_D=U-U_g=-H_z,\quad Q=\min((f/r)^2,L_n).
\]
由该稿 §3，
\[
 \sup_J\|D\|_2^2+\int_J(\|\nabla D\|_2^2+\|Q\|_2^2)dv
 \le C\varepsilon h^{-3/2}.
\]
用[前稿附录 (V5)–(V6)](../joint-chord-duration-20261225/variation.md)。这次对真实输运的两项均用 (V5) 的 \(p=2\)，即
\(\|\nabla_5(-\Delta_5)^{-1}\operatorname{div}_5(\mathbf u_mD)\|_2+
 \|\nabla_5(-\Delta_5)^{-1}(u^rD/r)\|_2\le C M_i\|D\|_2\)，
其中子午场取五维提升。对任意 \(b<t\in J,\ d=t-b\)，得到
\[
 \left\|\int_b^t|\partial_v\nabla_5 H|dv\right\|_2
 \le C\sqrt\varepsilon\,h^{-3/4}(\sqrt d+M_i d)
 \le C\sqrt\varepsilon\,h^{-3/4}\sqrt d,\quad
 \sup_J\|\nabla_5^2H\|_2\le C\sqrt\varepsilon\,h^{-3/4}.
 \tag{C1}
\]
第一式控制包括原位置上 \(U_D\) 在内的整窗变化。以下估计同一半径的端点差，不能仅用点位的 \(L^2\) 估计取迹。

若在 \(t,r,z\) 有 \(q(t,r,z)\ge \alpha/h\)，其中 \(\alpha=\sqrt\varepsilon\le1\)，记 \(L=M_i\sqrt h\)。因 \(M_i\ge (T_*-s_i)^{-1/2}\)，\(h\ge T_*-t\ge (1-c_0)(T_*-s_i)\)，故 \(L\ge\sqrt{1-c_0}\)。又因 \(q\le 2M_i/r\)，有 \(r/\sqrt h\le 2L/\alpha\)。对任意 \(s\in[b,t]\) 及轴向中心 \(z_0\)，令
\[
 Z(x,y)=r(H(s)-H(t))(rx,z_0+ry),\qquad Q_0=(1/2,3)\times(-2,2).
\]
用 (C1)，\(\mu\) 的三次缩放以及固定矩形上 \(L^2\) 控制 \(L^{3/2}\)，有
\[
 \begin{aligned}
 \|\nabla Z\|_{3/2,Q_0}
 &\le C\sqrt\varepsilon\, r^{1/2}h^{-3/4}\sqrt d
 \le C\sqrt\varepsilon\,\alpha^{-1/2}L^{-1/2},\\
 \|\nabla^2 Z\|_{2,Q_0}
 &\le C\sqrt\varepsilon\,r^{3/2}h^{-3/4}
 \le C\sqrt\varepsilon\,\alpha^{-3/2}L^{3/2}.
 \end{aligned}
\]
取 \(\lambda=\alpha^{3/4}L^{-3/2}/16\le1/4\)。在 \(Q_1=[1,2]\times[-1,1]\) 上，前稿附录的二维振幅估计给
\[
 \operatorname{osc}_{Q_1}Z
 \le C(\lambda^{-1/3}\|\nabla Z\|_{3/2,Q_0}+\lambda\|\nabla^2 Z\|_{2,Q_0})
 \le C\sqrt\varepsilon\,\alpha^{-3/4}=C\varepsilon^{1/8}.
\]
第一步亦可直接对减去均值的 \(Z\) 用二维 \(W^{1,3/2}\) 到 \(L^6\) 的嵌入估计小球均值，球心与均值的差用减去仿射项后的 \(H^2\) 估计。长度不超过 \(r\) 的线积分是势的端点差，长段切成至多 \(1+|I|/r\) 段。得到
\[
 \sup_{s\in[b,t],\, I}
 \frac{\left|\int_I r(U_D(s)-U_D(t))\,dz\right|}{1+|I|/r}
 \le C\epsilon_n^{1/8}.
 \tag{C2}
\]
上确界包括所有有限轴向区间。取迹和点位采用前稿 (V6) 后说明的代表。没有延拓标签到 \(q_n\) 以前，也没有要求 \(q_n\) 靠近 \(t_n\)。
