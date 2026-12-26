# 同一原段上的角涡量方程

2026-12-27 · NS-01 · [判断](README.md) · [原接收](receiver.md)

## 1. 固定的对象

沿用[上轮 (1)–(6)](../inner-exchange-20261227/exchange.md) 的三维全空间无外力、黏性一、有限能量、光滑轴对称不可压 NS 强解，初值无散且属 \(H^m,\ m\ge3\)，有旋流。在正时刻 \(a\) 以后的正则前缀上令
\[
 v=u^r,\quad b=u^z,\quad f=u^\theta,\quad \omega=v_z-b_r,\quad
 d\mu=rdrdz,\quad V=\int f^4d\mu,\quad Y=\int\omega^2d\mu,\quad A_z=\int b_z^2d\mu .
\]
假想有限首次奇异时 \(X=\int_a^T V^2dt\to\infty\)。只取[原档分量](../annular-hodge-20261226/budget.md)，保持[原选时与环带](../cylinder-balance-20261226/work.md)。在一个 \(V>\lambda\) 分量 \(J\) 上，入口 \(t_0\) 满足 \(V(t_0)=\lambda\)，\(I=[t_0,u]\)，原接收环带 \(D=\{d<r<R_{\rm out}\}\)，\(R_{\rm out}<1\)。记 \(2\lambda<V\le4\lambda\) 档在该分量的用时、权重、最后时刻为 \(\ell,Z_J,u_*\)。定义
\[
 \begin{split}
 m_J&=\ell/d^2,\qquad q_J=\frac{\int_J Vdt}{\lambda\ell},\qquad
 a_J=\frac1\lambda\int_{t_0}^{u_*}\int_{r<R_{\rm out}} f^4/r^2\,d\mu dt,\\
 \alpha&=\frac{\eta^4}{\lambda\ell}\int_I Ydt,\qquad
 \beta=\frac{\eta^2}{\lambda\ell}\int_I A_zdt,\qquad
 \sigma=\eta d,\qquad L=\log(1/\eta)\longrightarrow\infty .
 \end{split}                                                       \tag{1}
\]
报告内 \(\eta\) 共同。以 \(U_{<\sigma}\) 记原角涡量限在 \(\rho<\sigma\) 后有符号反演得到的 \(v/r\) 部分。\(C_0=-\int_I\int_D U_{<\sigma}f^4d\mu dt\)。它只计向内功，全部原环带耗散仍留在[原式 (17)](../cylinder-balance-20261226/work.md)。

本稿首先对任一序列的分量推导，要求
\[
       a_J\le A,\quad \alpha\le A,\quad q_J\le Q,\quad
       0<m_0\le m_J\le m_1,\quad C_0\ge\gamma\lambda .              \tag{2}
\]
参数均固定且正。**需要 \(\beta\) 上界时另写**。不限制 \(N=\lambda d\) 的增长。常数可以依赖固定参数、父解和正截点。

## 2. 确认入口小段的费用

以 \(s\) 表示缩放后的源半径，入口时间始终写 \(t_0\)。令
\[
 \tau=(t-t_0)/\sigma^2,\qquad P=\ell/\sigma^2=m_J/\eta^2,\qquad
 0\le \tau\le H=(u-t_0)/\sigma^2\le QP .
\]
选光滑非减 \(0\le\chi\le1\)，在 \(\tau\le P/(2L)\) 为零、\(\tau\ge P/L\) 为一，\(|\chi'|\le C L/P\)。要求
\[
       e_J=\frac1{\lambda\ell}\int_{I\cap\{t-t_0<\ell/L\}}Vdt=o(1). \tag{3}
\]
由[上轮 (34)–(35)](../inner-exchange-20261227/coverage.md)，该段损失的绝对功除以 \(\lambda\) 至多 \(C m_J\sqrt{\alpha e_J}\)。而
\[
 \sum_J Z_J e_J
 \le X/\sqrt L+\sum_J Z_J q_J(I\cap\{V>\lambda\sqrt L\})
 \le 33X/\sqrt L .
\]
所以去掉 \(e_J>L^{-1/4}\) 只损失 \(o(X)\) 的档权重。后文统一采用这条显式上限。

若在 \(a_J,\alpha\le A,\ C_0\ge\gamma\lambda\) 的分量上有至少 \(\delta_* X\) 的权重，取 \(Q\ge128/\delta_*\)，因 \(\sum Z_J q_J\le32X\) 可再去掉 \(q_J>Q\)。\(a_J\) 控制 \(m_J\) 的上界，(34) 控制其正下界。因此至少 \(\delta_* X/2\) 的权重满足 (2)–(3)，而且可保留原族的其它附加约束。不假定这族一定存在。

## 3. 压力和轴向漂移的处理方式

在 \((\rho,\zeta)=(\sigma s,d y)\) 读取源场，记
\[
 U=\sigma v,\quad g=\sigma^2 b/d,\quad j=\sigma^2 f/d,\quad
 W=sU=\rho v,\qquad
 \Omega=\frac{\sigma^4}{d}\,\frac{\omega}{\rho}
       =\frac{\eta^2 U_y-g_s}{s} .
\]
\(U\) 只表示缩放后的径向速度。定义
\[
 {\cal L}=\partial_\tau+U\partial_s+g\partial_y
                    -\partial_{ss}-3s^{-1}\partial_s-\eta^2\partial_{yy}.
\]
在每个光滑原前缀上精确有
\[
     (sU)_s+s g_y=0,\qquad
     \boxed{\quad {\cal L}\Omega=\partial_y(j^2/s^2).\quad}          \tag{4}
\]
确实，原径向动量取 \(\partial_z\)，减去轴向动量的 \(\partial_r\)。压力混合偏导相消，速度导数交叉项为 \((v_r+b_z)\omega=-v\omega/r\)。将原角涡量方程除以 \(r\)，这一项与输运 \(1/r\) 的导数抵消，黏性项变为 \((\partial_{rr}+3r^{-1}\partial_r+\partial_{zz})(\omega/r)\)，右侧为 \(\partial_z(f^2/r^2)\)。缩放即得 (4)。这一步在取任何极限之前进行。压力对原 \(U,g\) 的作用全部保留。没有求证某个固定轴向条带的预算可以搬到移动条带。

## 4. 一次原段内的归一化

用
\[
       d\Lambda=\frac{sds\,dy\,d\tau}{NP},\qquad
       0<s<\infty,\quad y\in\mathbb R,\quad 0<\tau<H .
\]
由 \(d\mu\,dt=\sigma^4 d\,sds\,dy\,d\tau\)，直接得
\[
 \int s^2\Omega^2d\Lambda=\alpha,\qquad
 \int W^2/s^4\,d\Lambda\le\beta,\qquad
 \int j^4d\Lambda\le\eta^6 q_J,\qquad
 \boxed{\quad\int j^4/s^2\,d\Lambda\le C\eta^8 .\quad}              \tag{5}
\]
第二式用 \(\int v^2/r^2d\mu\le A_z\)。最后一式在 \(s<1/\eta\) 恰为
\(\eta^8 d^2(\lambda\ell)^{-1}\int_I\int_{\rho<d} f^4/\rho^2\,d\mu dt\)，故至多 \(\eta^8 A/m_0\)。外面用 \(s^{-2}\le\eta^2\) 和第三式。这是对原轴商和四次量的重用，未加收一次耗散。
