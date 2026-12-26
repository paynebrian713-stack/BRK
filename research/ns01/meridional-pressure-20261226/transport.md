# 同一漂移下的涡量份额及剩余作用时间

2026-12-26 · NS-01 · [摘要](README.md) · [记号与原等式](pressure.md) · [压力读取](sources.md)

## 1. 一个以接收终点为限的权

取 \(a\le s\le T<T_*\)，令
\[
 R_T(s)=\int_s^T\|(v(t))_+\|_\infty dt,\quad
 m_T(s,r)=(r+R_T(s))^2,\quad
 \Lambda_T(s)=\left(\int_s^T\int r^2 v^4d\xi dt\right)^{1/2}.
\]
\(R_T\) 只读向外速度。对每个固定 \(T\)，这是事后估计用的权。下面的输运方程本身只使用当时已知的输入。用下标 \(*\) 表示积分上端改为 \(T_*\)。有
\[
 R_*(s)+\Lambda_*(s)<\infty,\qquad
 R_*(s)+\Lambda_*(s)\longrightarrow0\quad (s\uparrow T_*).         \tag{6}
\]
第一项用[上游时间速度界](../joint-quartic-reception-20261225/proof.md)。第二项用下文 (10) 对 \(v\) 的应用和动能耗散。真实 \(v e_r\) 的 \(L^2\) 梯度包含 \(v/r\)。

固定真实漂移 \((v,b)\)。将从 \(a\) 开始的涡量分成无源传递的入口 \(G_{\rm old}\) 和零入口源解。任一源权 \(\alpha(s,r,z)\) 的零入口解 \(G_\alpha\) 满足
\[
 (\partial_t+v\partial_r+b\partial_z-\Delta_3-2r^{-1}\partial_r)G_\alpha
     =\partial_z(\alpha J),\qquad J=(f/r)^2 .
                                                                    \tag{7}
\]
入口部分取 \(G(a)=\omega(a)/r\) 和零源。由[实际涡量方程](../entry-and-recent-swirl-20261225/local.md)，\(\omega=h_{\rm old}+h_1\)，其中 \(h=rG\) 按各部分记下标。注意导数在乘权后作用，不能改成 \(\alpha\,\partial_z J\)。下文先考虑光滑权，最后包括有界可测权。允许负权。

对 (7) 任一部分，用 \(G_c\) 表示其解，源为 \(\partial_z J_c\)，记
\[
 E_c(t)=\int m_T G_c^2d\mu,\quad Z_c(t)=\int m_T|\nabla G_c|^2d\mu,\qquad
 dN_c(s)=E_c(a)\,\delta_a(ds)+\left(\int m_T J_c^2d\mu\right)ds .
\]
乘 \(m_TG_c\) 径向分部积分，左侧为
\(\tfrac12 E_c'+Z_c+m_T(t,0)\int |G_c(t,0,z)|^2dz\)。右侧为
\[
 \frac12\int
   [\partial_t m_T+v\partial_r m_T+\partial_{rr}m_T-r^{-1}\partial_r m_T]G_c^2d\mu
     -\int m_T J_c\partial_z G_c\,d\mu .
\]
方括号等于
\(2(r+R_T)(v-\|v_+\|_\infty)-2R_T/r\le0\)。轴端的符号来自 \(2G_c\partial_r G_c\) 的积分。吸收一半梯度得到
\[
 E_c(t)+\int_a^t Z_c\,ds\le N_c([a,t]),\qquad
 \|h_c\|_{2,\mu}^2\le E_c,\quad
 \mathscr D(h_c):=\int(|\nabla h_c|^2+h_c^2/r^2)d\mu
                    =\int r^2|\nabla G_c|^2d\mu\le Z_c .          \tag{8}
\]
最后的等号来自 \(\int 2r^2G_c\partial_r G_c\,dr=-2\int r G_c^2dr\)。这一步把涡量在向外运动时的放大归入产生时的权。没有假设沿每条路径的径向位移都小于 \(R_T\)，扩散仍留在方程内。

**边界与定义域。** 在正规前缀上先取光滑紧支撑输入，按五维径向提升解线性漂移扩散方程。可用全空间热核迭代，固定正规段上漂移及其导数有界，卷积的一阶导数范数为 \(O((t-s)^{-1/2})\)，短段迭代后接续。光滑轴对称输入在轴端有偶延拓，径向导数为零。对空间紧支撑输入，远端截断可由热方程的加权平方估计放宽。具体可先在五维用 \((1+|X|^2)^p\) 的有界平滑截断作权，权的前两阶导数以常数倍的权控制，分部积分及 Gronwall 得任意固定多项式阶的积分界，空间导数按微分方程同样估计。近轴也可用五维 Hardy 界 \(\int H^2r\,dr\le\int H_r^2 r^3dr\)，由径向分部积分直接得到。

实际入口 \(G(a)\) 在 \(L^2((1+r)^2d\mu)\)，因 \(\omega(a)e_\theta\) 的梯度包含 \(\omega(a)/r\)。实际 \(J\) 在正规前缀属 \(L^2((1+r)^2d\mu dt)\)，用 \(f/r,f\) 的有界性和平方可积性即可。可在这些较强范数中逼近，使用 (8) 对差场的估计，亦可将 \(R_T\) 临时加一得到不退化的权。五维平方测度正比于 \(r^2d\mu\)，故极限与实际零入口解相同。上述办法覆盖有界可测权，在 (8) 中可丢掉非负轴端项。入口费用 \(E_{\rm old}(a)\le C_a\) 一致独立于 \(T\)。

## 2. 按每个来源实际剩下的时间积分

对时间函数 \(d(t)\ge0\) 记 \(l(s)=(\int_s^T d(t)dt)^{1/2}\)。由 (8) 有
\[
 \int_a^T l Z_c dt\le\int_{[a,T]}l\,dN_c,\qquad
 \int_a^T \sqrt{d E_c Z_c}\,dt\le\sqrt2\int_{[a,T]}l\,dN_c .      \tag{9}
\]
第一式把累计不等式对非增权分部积分。第二式用带权 Cauchy–Schwarz 及
\(\int_a^T d E_c/l\,dt\le\int dN_c(s)\int_s^T d/l\,dt=2\int l\,dN_c\)。
\(l=0\) 处取零，或先加正数再取极限。单一时刻的源只按它之后的余量付费。

对 \(k=v,h_c,\mathcal Vh_c\)，将 \(\sqrt r k\) 零延拓到整个平面，
\[
     \int r^2 k^4d\xi\le 2\|k\|_{2,\mu}^2\mathscr D(k).           \tag{10}
\]
确实对光滑紧支撑 \(\phi\)，用两坐标线上的 \(\phi^2\le 2\int|\phi\partial_i\phi|\) 相乘并积分，得 \(\int\phi^4\le2\|\phi\|_2^2\|\nabla\phi\|_2^2\)。对 \(\sqrt r k\) 径向导数的交叉项积分为零，剩余的轴商系数为 \(1/4\)。先取离轴截断，导数误差由 \(k/r\) 的平方可积性消失。\(\mathcal V\) 的向量 Fourier 乘子绝对值至多一，故它同时收缩 \(\|k\|_{2,\mu}\) 和 \(\mathscr D(k)^{1/2}\)。

对 \(k=h_c,\mathcal Vh_c\)，用 (10) 和 (9)，取 \(d(t)=\int r^2v^4 d\xi\)，得到
\[
 \boxed{\qquad
 \int_a^T\int r^2v^2 k^2d\xi dt
    \le\sqrt2\int_a^T\sqrt{d E_c Z_c}\,dt
    \le 2\int_{[a,T]}\Lambda_T\,dN_c .\qquad}                    \tag{11}
\]
这里 \(v\) 保持原解。初始涡量的这笔费用一致有界，后生源按各自余下的径向速度四次积分计入。
