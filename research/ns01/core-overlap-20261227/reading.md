# 从原先的式 (36) 出发

2026-12-27 · NS-01 · [判断](README.md) · [经过密度](energy.md)

## 1. 受测范围

基准 [c9615d5](https://github.com/paynebrian713-stack/BRK/commit/c9615d56416a2ce32db51a9b7db3bff0f13665f8)。沿用[原量词 (1)–(5)](../crossing-clock-20261227/measure.md) 与[原方程和选段](../axial-drift-20261227/setup.md)。三维全空间无外力、黏性一、有限能量的光滑轴对称不可压 NS 强解，有旋流。取正时刻后的正则前缀。写 \(v=u^r,\ b=u^z,\ f=u^\theta,\ \omega=v_z-b_r,\ d\mu=rdrdz\)。在假想有限首次奇异时 \(X=\int_a^T V^2dt\to\infty,\ V=\int f^4d\mu\)。固定原档分量 \(J\) 的入口 \(t_0\)、阈值 \(\lambda\)、档用时 \(\ell\)、原段 \(I=[t_0,u]\) 及接收环带内半径 \(d\)。置
\[
 \sigma=\eta d,\quad L=\log(1/\eta)\to\infty,\quad N=\lambda d,\quad
 P=\ell/\sigma^2,\quad H=(u-t_0)/\sigma^2 .
\]
仍要求原轴商 \(a_J\) 有界，来自 \(\rho<\sigma\) 的真实角涡量按[原有符号 Hodge 核及原接收](../axial-drift-20261227/receiver.md) 给出的向内功 \(C_0\) 满足
\[
 \frac{C_0}{\lambda}\ge\gamma>0,\qquad
 \alpha=\frac{\eta^4}{\lambda\ell}\int_I\!\int\omega^2d\mu dt\le A_0,\qquad
 \beta=\frac{\eta^2}{\lambda\ell}\int_I\!\int b_z^2d\mu dt\le B_0.       \tag{1}
\]
若这批分量持续占 \(X\) 固定正比例，按上游保留至少该比例的一半。逐段已有 \(\ell/d^2\asymp1,\ H\le QP,\ \int_J Vdt\le Q\lambda\ell\)，入口时长 \(\ell/L\) 中的 \(V\) 积分除以 \(\lambda\ell\) 至多 \(L^{-1/4}\)。本轮只需这些保留分量，不使用 \(N\) 上界。所有常数可依赖固定参数，不依赖报告、\(L\) 或 \(N\)。

## 2. 同一读取

在 \(\rho=\sigma s,\ \zeta=d y,\ t=t_0+\sigma^2\tau\) 读取原速度和涡量。置
\[
 \begin{gathered}
 D=-\log s,\quad W=\rho v,\quad g=\sigma^2 b/d,\quad
 \Omega=(\sigma^4/d)\omega/\rho,\quad d\Gamma=\frac{dD\,dy\,d\tau}{NP},\\
 F=s^2|\Omega|,\quad \int F^2d\Gamma=\alpha,\qquad
 d\beta_{\rm rad}=\frac{W^2}{s^2}d\Gamma,\quad
                      \int d\beta_{\rm rad}\le\beta .                 \tag{2}
 \end{gathered}
\]
按[原换钟 (6)–(9)](../crossing-clock-20261227/clock.md) 沿同一回看扩散取 \(dq=|dt|/\rho^2\)，
\[
 dD=(W-2)dq+\sqrt2\,dB,\quad
 dY=-s^2g\,dq+\sqrt2\,\eta s\,dB',\quad d\tau=-s^2dq .                \tag{3}
\]
这里 \(\mathbf X_q=(D_q,Y_q,\tau_q)\)，两条布朗运动独立。漂移在 \(d\Gamma\) 下无散，因 \(W_D=s^2g_y\)。固定噪声、固定钟点的存活流单射保体积。原 Hodge 绝对核在 \(s^2d\Gamma\) 下的密度记为 \(M\)，沿用原接入函数 \(\chi\)。起点密度
\[
 m=s^2\chi M\,{\bf1}_{s>\delta_{\max}},\quad \int m\,d\Gamma\le C,
 \qquad 0\le m\le C e^{-4D}{\bf1}_{0\le D\le3\log L+\log2}.            \tag{4}
\]
取固定 \(0<\theta<1,\ \mu_*=(1-\theta)/(4(2-\theta))\)，\(\delta_{\max},\delta_{\min}\) 为 \([\eta^{\mu_*},L^{-3}]\) 中最大、最小二倍半径 \(2^{-j}\)。令 \(d_*=-\log\delta_{\min}=\mu_*L+O(1)\)。\(q_*\) 为首达 \(d_*\) 的钟点，未达取无穷大。令 \(S\) 为 \(q_*\) 和原入口 \(\tau=0\) 的先到者。在 \(q<S\) 总有 \(s\ge e^{-d_*}\)，故逐分量 \(S\le H e^{2d_*}\)。

对每种符号 \(\varepsilon=\pm1\)，严格使用已选的[追踪解](../axial-drift-20261227/tracking.md) 和[共同输入](../axial-drift-20261227/joint.md)。\(h=\varepsilon\Omega,\ \bar a=s^2(c+d_n)\ge0,\ \bar c=s^2c,\ A_q=\int_0^q\bar a(\mathbf X_v)dv\)。真实的非负输入 \(\bar c h\) 只在 \(D>d_*\) 出现，因 \(s<\eta^{\mu_*}\le\delta_{\min}\)。从任意位置出发的未来读数
\[
 Z^\varepsilon=\mathbb E\int_0^{\rm 入口}
         e^{-A_q}(\bar c h)(\mathbf X_q)dq,\qquad
             0\le Z^\varepsilon\le h_++L^{-3}.                       \tag{5}
\]
将起点 \(m\,d\Gamma_0\)、路径律、输入钟点 \(v_*\) 的正权重 \(e^{-A_{v_*}}(\bar c h)(\mathbf X_{v_*})dv_*\) 相乘得到 \(\nu_\varepsilon\)。用 \(\nu\) 表示两符号带标签的不交和。其质量有统一上界，且 \(\nu\) 下 \(S=q_*<v_*\)。到 \(q<S\) 时条件化，未来全部权重恰为 \(e^{-A_q}Z^\varepsilon(\mathbf X_q)\)。

上轮先按同号门槛和路径检验筛选，得[原接收复原 (5)](../crossing-clock-20261227/measure.md) 和[时限 (17)](../crossing-clock-20261227/duration.md)。所留质量至少 \(\gamma-o(1)\)，且 \(q_*\le T_0=C_*L^3\)。本轮新加的共同噪声检验并入同一次混合。额外删除 \(\nu\) 质量 \(e\) 后，按原核合回的有符号功除以 \(\lambda\) 至少为 \(C_0/\lambda-o(1)-e\)。所有密度和下面的条件化都先对**未筛选**的 \(\nu\) 定义。

## 3. 哪个积分需要限制

固定 \(0<\theta'<1\)，置
\[
 a=\frac{1-\theta'}{2(2-\theta')},\quad
 \mathcal B=\{a d_*\le D\le d_*,\ W>\theta'\},\quad
 r_\varepsilon=\frac{s^2(\varepsilon\Omega)_+}{W}
       =\frac{\sigma^2}{d}\frac{(\varepsilon\omega)_+}{v}
                       \quad\text{在 }\mathcal B.                   \tag{6}
\]
\(p^\varepsilon\) 是[原式 (33)](../crossing-clock-20261227/budget.md) 中到 \(T_0\wedge S\) 为止带 \(e^{-A_q}\) 的经过密度。式 (36) 对 \(\sum_\varepsilon\int_{\mathcal B}p^\varepsilon r_\varepsilon d\beta_{\rm rad}\) 给出 \(cL\) 下界。若只看乘积，似乎可以把增长全部归因于经过密度。以下检验这种解释。保留 \(d_n\) 和原接收，不以人为改动后的场为新的父解。
