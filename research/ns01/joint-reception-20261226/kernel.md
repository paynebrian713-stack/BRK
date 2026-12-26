# 从热核到只用一次的真实耗散

2026-12-26 · NS-01 · [判断](README.md) · [原历史](history.md) · [全前缀](budget.md)

## 1. 三个核的阶数

记 \(\tau=t-u>0\)，读取点 \(x=(r,z)\)，输入点 \(Y=(\rho,\zeta)\)，令
\[
 d^2=r^2+\rho^2-2r\rho\cos\theta+(z-\zeta)^2,\qquad
 H^5_l(d)=(4\pi l)^{-5/2}e^{-d^2/(4l)} .
\]
相对 \(d\mu(Y)\)，\(\mathcal U H_\tau\) 的核为
\[
 K_\tau(x,Y)=4\pi\rho^2\int_0^\pi\sin^2\theta
                      \int_\tau^\infty \partial_z H_l^5(d)dl\,d\theta .
\]
因五维横向有四个坐标，角面积为 \(4\pi\sin^2\theta\,d\theta\)，径向测度比物理测度多 \(\rho^2\)。[式 (4)](history.md) 是用 \(\Pi(t,x)d\mu(x)\) 对 \(K_\tau\) 取平均。

令 \(R=d+\sqrt\tau\)。一、二阶高斯导数从 \(\tau\) 积到无穷，绝对值积分分别不超过 \(C R^{-4}, C R^{-5}\)。确实 \(m\) 阶导数至多为 \(C_m l^{-(5+m)/2}e^{-d^2/(8l)}\)，在 \(d\le\sqrt\tau\) 直接积分，否则作 \(d^2/l\) 代换。用 \(\rho\sin\theta\le d\) 得
\[
 \begin{split}
 |\nabla_Y K_\tau| &\le C\int_0^\pi R^{-3}d\theta,\\
 \rho^{-1}|\nabla_Y K_\tau| &\le C\int_0^\pi R^{-4}d\theta .
 \end{split}                                                      \tag{10}
\]
径向导数落在前置 \(\rho^2\) 上时，第一行用 \(\rho\sin^2\theta\le d\)，第二行只剩有界角因子。轴向部分还有精确符号
\[
 -\partial_\zeta K_\tau=
 4\pi\rho^2\int_0^\pi\sin^2\theta\int_\tau^\infty
       H_l^5(d)\frac{(z-\zeta)^2-2l}{4l^2}\,dl\,d\theta .            \tag{11}
\]
只要 \(|z-\zeta|\le\sqrt{2\tau}\)，此量非正。故纯热式中，正的旋流项要由离开这一轴向带的实际接收提供。带外仍可能为负。此处没有排除带内的子午项，也没有把这个固定坐标条件强加给真实移动路径。

## 2. 两个统一范数

把右侧角积分看成三维轴对称卷积，常数吸收角度归一化。记
\[
 Y_T(u)=\int_u^T\min\{(t-u)^{-3/2},
                   (t-u)^{-1/2}\mathcal D(t)\}\,dt .
\]
则存在只依赖归一化和 Sobolev 常数的 \(C_0\) 使
\[
 \left\|\int_u^T |\nabla_Y\Psi_{t,u}|dt\right\|_\infty+
 \left\|\int_u^T \rho^{-1}|\nabla_Y\Psi_{t,u}|dt\right\|_{3,\mu}
                     \le C_0 Y_T(u).                              \tag{12}
\]
证明用 \(\|\Pi\|_1=1,\ \|\Pi\|_3=\|W\|_6^2\le C_S^2\mathcal D(t)\)。第一行核 \(R^{-3}\) 的三维上确界和 \(L^{3/2}\) 范数分别为 \(\tau^{-3/2}\) 和 \(C\tau^{-1/2}\)。第二行核 \(R^{-4}\) 的 \(L^3\) 和 \(L^1\) 范数分别为 \(C\tau^{-3/2}\) 和 \(C\tau^{-1/2}\)。对每个 \(t\) 分别应用卷积不等式取小，再用积分三角不等式。另有
\(\|\nabla_Y\Psi_{t,u}\|_3\le C\tau^{-1/2}\|\Pi\|_{3/2}\)，这里用 \(R^{-3}\in L^{3/2}\)。这给[式 (7)](history.md) 所需的有限前缀范数。

固定正规前缀上 \(\mathcal D\) 有界，近端的 \(\tau^{-1/2}\) 可积。可先截去 \(t-u<\epsilon\)，对光滑紧支撑输入用热核公式，再由这些绝对界放宽。真实 \(J\) 在正规前缀时空一范数有限，真实 \(B\omega\in L^1_u L^{3/2}_\mu\)。对截断子场使用上节的 \(L^3\) 界和[输运平方估计](../meridional-pressure-20261226/transport.md) 对输入逼近的连续性。对固定正滞后，\(\Psi_{t,u}=O(\rho^2)\) 于轴，分部积分无轴端通量。空间无穷远先加截断，\(K_\tau\) 在固定正滞后有界，且 \(BQ\in L^1_\mu\)，故截断导数项消失。这里先使用真实光滑性保证有限前缀合法，(12) 的常数独立于前缀终点。

## 3. 实际费用与符号

用[式 (8)](history.md) 的 \(X_T,A_T,\mathcal F_T\)，令
\[
 d_\theta(u)=\int J\,d\mu,\quad
 d_B(u)=\int\omega^2d\mu,\qquad e(u)=d_\theta(u)+d_B(u).
\]
\(d_\theta\) 仅为旋流的角向梯度费用。两项在全场梯度平方中不重叠，\(\int_a^{T_*}e(u)du\le\tfrac12\int |{\bf u}(a)|^2d\mu\)，\({\bf u}\) 是三维全速度。由 Hölder 和三维 Sobolev，
\[
 \begin{split}
 |\mathcal F_T(u)|
 &\le d_\theta(u)\|A_T(u)\|_\infty+
         \|\omega(u)\|_2\|B(u)\|_6\|X_T(u)\|_3\\
 &\le C\, e(u)Y_T(u),\qquad C=C_0\max(1,C_S).
 \end{split}                                                      \tag{13}
\]
这一步在所有历史成分合并后只用了一个 \(\omega\) 和一个 \(B\)，两个因子各占 \(d_B^{1/2}\)。不需要给每个出生对指定一份新的耗散。对于只研究旧输入的式 (6)，这种替换不成立。

还有一种检查抵消的局部等式。以 \(X_T=X_T^r e_r+X_T^ze_z\) 作三维场，则 \(\operatorname{div}X_T=0\)，由流函数定义直接可见。令 \(E\) 是其对称梯度的子午二乘二块，令 \(a_X=X_T^r/\rho\)。由 \(\operatorname{tr}E=-a_X\) 有
\[
 \mathcal F_T(u)=\int
   \left[(f^2-\tfrac12|B|^2)a_X+
                   B^{\mathsf T}(E+\tfrac12a_X I_2)B\right]d\mu . \tag{14}
\]
确实 \(\omega(vX_T^z-bX_T^r)=(B\times\operatorname{curl}B)\cdot X_T\)。用
\(B\times\operatorname{curl}B=\nabla(|B|^2/2)-(B\cdot\nabla)B\)
分部积分，得到 \(\int B^{\mathsf T}EBd\mu\)。这里 \(B\) 指三维子午场，矩阵式中取其两个非零分量。可先对正滞后截断的测试做分部积分，再由 (12) 收敛，(14) 的矩阵积分亦可按这一极限理解。它与 (8) 的相等发生在空间积分后。两个表达的局部正负项不能分别挑选后相加。
