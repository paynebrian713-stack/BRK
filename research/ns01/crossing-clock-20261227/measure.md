# 原量词和真正需要扣除的测度

2026-12-27 · NS-01 · [判断](README.md) · [扩散时钟](clock.md)

## 1. 同一段和同一读法

本稿的上游是 [be2e388](https://github.com/paynebrian713-stack/BRK/commit/be2e3886e4a770e2b8cf3f9c3899a98757226373) 的[设定 (1)–(5)](../axial-drift-20261227/setup.md)、[原接收 (6)–(9)](../axial-drift-20261227/receiver.md) 和[共同命中 (33)–(37)](../axial-drift-20261227/joint.md)。只在该轮的光滑正则前缀上工作。三维全空间、无外力、黏性一、有限能量、光滑轴对称不可压 NS 强解，有旋流。记 \(v=u^r,\ b=u^z,\ f=u^\theta,\ \omega=v_z-b_r,\ d\mu=rdrdz\)。设
\[
 V=\int f^4 d\mu,\qquad Y=\int\omega^2d\mu,\qquad A_z=\int b_z^2d\mu,
 \qquad X=\int_a^T V^2 dt\to\infty .
\]
最后一项是假想有限首次奇异时的上游输入。沿用 \(V>\lambda\) 的分量 \(J\)、入口 \(t_0\)、选段 \(I=[t_0,u]\)、接收环带内半径 \(d\)、档用时 \(\ell\) 和档权 \(Z_J\)。写
\[
 \sigma=\eta d,\quad L=\log(1/\eta)\to\infty,\quad N=\lambda d,\quad
 P=\ell/\sigma^2,\quad H=(u-t_0)/\sigma^2 .
\]
每个报告共同使用 \(\eta\)。原环带上来自 \(\rho<\sigma\) 的角涡量反演所得向内功为 \(C_0\)。假设
\[
  C_0/\lambda\ge\gamma>0,\quad
  a_J,\quad\alpha=\frac{\eta^4\int_I Ydt}{\lambda\ell},\quad
  \beta=\frac{\eta^2\int_I A_zdt}{\lambda\ell}
                    \quad\text{均有固定上界}.                        \tag{1}
\]
其中 \(a_J\) 是原轴商费用。若这些分量持续占 \(X\) 固定正比例，按上轮 (2)–(3) 保留至少该比例的一半，\(\ell/d^2\asymp1,\ q_J=\int_J Vdt/(\lambda\ell)\le Q\)，且原入口长度 \(\ell/L\) 中的 \(V\) 积分除以 \(\lambda\ell\) 至多 \(L^{-1/4}\)。以下均在这样保留的分量上逐段证明，无需 \(N\) 上界。

## 2. 正负分开，最后恢复原符号

在 \((\rho,\zeta,t)=(\sigma s,d\cdot y,t_0+\sigma^2\tau)\) 读真实源场。写
\[
 U=\sigma v,\quad W=sU=\rho v,\quad g=\sigma^2 b/d,\quad
 \Omega=\frac{\sigma^4}{d}\frac{\omega}{\rho},\quad
 d\Lambda=\frac{s\,ds\,dy\,d\tau}{NP}.
\]
\(0<\tau<H\) 上有
\[
  (sU)_s+s g_y=0,\qquad
  \int s^2\Omega^2d\Lambda=\alpha,\qquad\int W^2s^{-4}d\Lambda\le\beta .
                                                                    \tag{2}
\]
保留上轮 \({\cal C}\) 的有符号核、原来的 \(f^4\) 和时空区域。\({\cal C}(\Omega)=C_0/\lambda\)。把核改取绝对值只用于误差，记 \({\cal R}(F)=\int M Fd\Lambda\)，则
\[
 |{\cal C}(F)|\le{\cal R}(|F|),\quad M\le C s^2{\bf1}_{s<1},\qquad
 {\cal R}(1)+{\cal R}(s^{-2})\le C .                                 \tag{3}
\]

固定 \(0<\theta<1,\ \mu_*=(1-\theta)/(4(2-\theta)),\ r_*=\eta^{\mu_*}\)。在
\(\mathcal D=\{\delta=2^{-j}: r_*\le\delta\le L^{-3}\}\)
记首尾为 \(\delta_{\max},\delta_{\min}\)。对每种符号 \(\varepsilon=\pm1\)，用[上轮 (27)–(32)](../axial-drift-20261227/tracking.md) 给定的同一组 \(h=\varepsilon\Omega,\ c,\ Z=Z_n^\varepsilon,\ a_n=c+d_n\)，其中 \(d_n\ge0\) 是超额惩罚产生的衰减。所需性质为
\[
 \begin{split}
 &0\le s^2c\le 2|W|,\qquad c>0\ \Longrightarrow\
   \eta/2<s<r_*,\quad W>\theta,\quad s^2h/W>\sqrt L,\\
 &0\le Z\le h_+ +L^{-3},\qquad
 Z(\mathsf X_0)=\mathbb E\int_0^\tau
      e^{-\int_0^t a_n(\mathsf X_l)dl}(ch)(\mathsf X_t)dt .
 \end{split}                                                       \tag{4}
\]
这里 \(\mathsf X_t\) 沿[上轮回看 (10)](../axial-drift-20261227/exterior.md) 演化，\(t\) 在该式中为缩放后向过去的时长。保持上轮选择的 \(n\)，不对本轮事件重新求解。

## 3. 误差必须乘上真实幅度

对从 \(s>\delta_{\max}\) 读取的每个符号，定义有限正测度 \(\nu_\varepsilon\)。对起点先积 \(\chi M{\bf1}_{s>\delta_{\max}} d\Lambda\)，其中 \(\chi\) 是上轮时间截断。再取回看路径，最后按 (4) 的整个含 \(h\) 的被积式在路径上选一个输入时刻。此测度**尚未**要求路径通过同号门槛。其总质量由 (2)–(4) 至多为常数，因
\(\int M|\Omega|d\Lambda\le {\cal R}(1)^{1/2}(C\alpha)^{1/2}\)。
记 \(\nu=\nu_++\nu_-\)。

上轮只保留每个半径首次命中时 \(h>1/(\delta^2 L^5)\) 的路径，得 \(J_n^\pm\)。本轮若再去掉 \(\nu\) 质量 \(o(1)\) 的事件，记余项为 \(\widehat J_n^\pm\)，则由 (3) 和上轮 (36)
\[
  {\cal R}\big(|\Omega-\chi(\widehat J_n^+-\widehat J_n^-)|\big)=o(1),
  \qquad {\cal C}\big(\chi(\widehat J_n^+-\widehat J_n^-)\big)
           =C_0/\lambda+o(1).                                       \tag{5}
\]
两次读取的消费者相同。以下所有例外均在 \(\nu\) 下估计，原环带的全部耗散不动。
