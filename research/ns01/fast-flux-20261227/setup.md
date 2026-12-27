# 保持原读取，检验第二档速度以上的贡献

2026-12-27 · NS-01 · [判断](README.md) · [局部峰值](peaks.md) · [前段检验](trigger.md)

## 1. 量词

基准 [14e1051a890912a9554aa2b0dc14179be15d8664](https://github.com/paynebrian713-stack/BRK/commit/14e1051a890912a9554aa2b0dc14179be15d8664)。沿用[上一稿 (1)–(6)](../core-overlap-20261227/reading.md) 的原分量筛选和[实际方程](../axial-drift-20261227/setup.md)。三维全空间、无外力、黏性一、光滑、有限能量、有旋流的轴对称不可压 NS 强解。写 \(v=u^r,\ b=u^z,\ f=u^\theta,\ \omega=v_z-b_r,\ d\mu=rdrdz\)。在假想有限首次奇异时 \(X=\int_a^T V^2dt\to\infty,\ V=\int f^4d\mu\)。原档分量 \(J\) 有阈值 \(\lambda\)、档用时 \(\ell\)、选段 \(I=[t_0,u]\)、接收环带内半径 \(d\)。令
\[
 \sigma=\eta d,\quad L=\log(1/\eta)\to\infty,\quad
 N=\lambda d,\quad P=\ell/\sigma^2,\quad H=(u-t_0)/\sigma^2 .
\]
原轴商 \(a_J\) 有界，原有符号 Hodge 核仅取 \(\rho<\sigma\) 的角涡量，对原环带的向内功为 \(C_0\)。仍设
\[
 C_0/\lambda\ge\gamma>0,\quad
 \alpha=\frac{\eta^4}{\lambda\ell}\int_I\!\int\omega^2d\mu dt\le A_0,\quad
 \beta=\frac{\eta^2}{\lambda\ell}\int_I\!\int b_z^2d\mu dt\le B_0 .       \tag{1}
\]
若这样的分量持续占 \(X\) 固定正比例，按上游保留至少该比例的一半再逐分量论证。沿用 \(\ell/d^2\asymp1,\ H\le QP,\ \int_J Vdt\le Q\lambda\ell\)，入口时长 \(\ell/L\) 的 \(V\) 积分除以 \(\lambda\ell\) 至多 \(L^{-1/4}\)。不限制 \(N\) 的增长。不依赖旧 \(\kappa\) 分支。

## 2. 同点和同一段

在 \(\rho=\sigma s,\ \zeta=d y,\ t=t_0+\sigma^2\tau,\ 0<\tau<H\) 读真实场，记
\[
 D=-\log s,\quad W=\rho v,\quad g=\sigma^2 b/d,\quad
 \Omega=\frac{\sigma^4}{d}\frac\omega\rho,\quad
 F=s^2|\Omega|,\quad d\Gamma=\frac{dD\,dy\,d\tau}{NP}.
\]
不可压及涡量公式给
\[
 W_D=s^2 g_y,\qquad s^2\Omega=g_D+\eta^2 W_y .
\]
因全空间 \(\int|\nabla(v e_r+b e_z)|^2d\mu=\int\omega^2d\mu\)，轴对称基的导数已计入，故
\[
 \begin{split}
  \int F^2d\Gamma=\alpha,\qquad
  \int\eta^4 W_y^2d\Gamma\le\alpha,\qquad
  \int\frac{W_D^2}{s^2}d\Gamma=\beta,\qquad
  \int d\beta_{\rm rad}=\int\frac{W^2}{s^2}d\Gamma\le\beta .            \tag{2}
 \end{split}
\]
最后一个不等式也由展开
\(\int(v_r+v/r)^2 r dr=\int (v_r^2+v^2/r^2)r dr\) 得到。几种读数重用同一费用。

固定 \(0<\theta,\theta'<1\)。设 \(\mu_*=(1-\theta)/(4(2-\theta))<1/8\)，\(d_*=-\log\delta_{\min}=\mu_* L+O(1)\)，\(\delta_{\min}\) 为不小于 \(\eta^{\mu_*}\) 的最小二倍半径。按上轮固定
\[
 a=\frac{1-\theta'}{2(2-\theta')},\quad
 I_i\subset[a d_*,d_*],\qquad d_i=\sup I_i,\qquad s_i=e^{-d_i}.
\]
\(I_i\) 从左向右每单位深度一层，最后一层可短。公共端点只分配一次。令 \(Q_i=\{D\in I_i,\ P/(4L)\le\tau\le H\}\)，\(\mathcal B_i=\{D\in I_i,\ W>\theta'\}\)。

## 3. 所检验的积分

取[上轮 (29)–(33)](../core-overlap-20261227/payment.md) 的同一符号 \(\varepsilon\)、同一正测度 \(\nu_\varepsilon\) 及其保留集 \(\mathcal G\)。这批路径在原核的该符号上，有符号功除以 \(\lambda\) 至少为 \(\gamma/4\)。正质量在 \([\gamma/4,C]\) 内。删去正质量 \(x\) 至多损失 \(x\) 的归一化有符号功。写
\[
 h=\varepsilon\Omega,\quad r_\varepsilon=s^2 h_+/W\ \ (W>\theta'),\quad
 p=p^\varepsilon,\quad p_\infty=p^\varepsilon_\infty,\quad Z=Z^\varepsilon .
\]
\(p\) 是按原起点密度和衰减积分至首次达到末层、原时间入口或钟限 \(T_0=C_*L^3\) 的先到者所得的经过密度，\(p_\infty\) 仅放宽钟限。沿 \(\mathcal G\) 到首次命中末层以前，几乎处处 \(p\le p_\infty\le R\)，\(R\) 为固定常数。\(Z\) 是[真实后续输入的带衰减期望](../core-overlap-20261227/reading.md)，\(0\le Z\le h_++L^{-3}\)。仍用已选 \(d_n\)，没有更换父解或重启读取。

取[上轮 (37)–(41) 第二行](../core-overlap-20261227/shear.md) 的固定小参数 \(\delta,z>0\)，定义
\[
 \begin{aligned}
 E_i&=\mathcal B_i\cap\{p_\infty\le R,\ p r_\varepsilon\ge\delta L\},
 &K_i&=z^2 L^3\eta^{-2}s_i^3,\\
 H_i^{\rm fast}&=\int_{E_i\cap Q_i\cap\{W>K_i\}}p W h\,d\Gamma,
 &l_L(x)&=\log(1+\min\{x,T_0\})\quad(x\ge0).                       \tag{3}
 \end{aligned}
\]
在 \(E_i\)，\(p W h\,d\Gamma=p r_\varepsilon d\beta_{\rm rad}\)。\(z\) 是阈值参数，轴向坐标用 \(\zeta\) 表示。本文先对给定固定参数估计 (3)。随后沿用上轮允许的“充分小”选择，进一步给出一项前段与后段同时受限的替代结论。所有阈值先于选路径固定。

必须区分两个问题。证明 \(\sum_i l_L(H_i^{\rm fast})=o(L)\) 会直接改善上轮 (41)。若只能限制**实际带输入的路径**，则要用 (3) 以前的条件期望重新计算下界。后一种限制不自动成为 (3) 的上界。
