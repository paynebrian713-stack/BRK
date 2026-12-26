# 无散投影后，实际动能耗散和轴向变化各需多少

2026-12-26 · NS-01 · [判断](README.md) · [双向要求 (6)](cutoff.md) · [入口检验 (12)](response.md)

## 1. 实际投影与一份共同预算

下文保留 \(x\in I=(0,L]\)，所有速度和密度在 \(t+x\) 计算。取
\[
 M=\|{\bf u}(a)\|_2,\qquad Y=\|\nabla B\|_2^2,\quad
 E_B=\int_I Ydx,\quad E=\int_I\|\nabla{\bf u}\|_2^2dx .
\]
有 \(\|U\|_2^2\le Y\)，\(E_B\le E\)，不交区间合计 \(\sum E\le M^2/2\)。取 \(\eta=1,\sqrt\alpha,\Lambda\alpha\) 中任一个，晚期按 (6) 可用同一下界 \(c_0=1/32\)。

对轴对称标量 \(g\)，置
\[
 H_g(r,z)=\int_r^\infty g(\rho,z)\,\frac{d\rho}{\rho},
 \qquad D_g=\mathbb P(g e_r/r)=\mathbb P((\partial_zH_g)e_z).
                                                                    \tag{14}
\]
第二式来自 \(\nabla H_g=-g e_r/r+(\partial_zH_g)e_z\)。按径向分部积分，\(\int H_g^2rdr=\int H_g g\,rdr\)，故 \(\|H_g\|_2\le\|g\|_2\)。先取光滑紧支撑测试，再取平方空间极限。记 \(\|\cdot\|_{-1}\) 为[无散齐次梯度对偶范数](../opposed-stretch-20261226/switching.md)。对 (6) 的权，
\[
 \langle B,D_g\rangle=\int U g\,d\mu=\int b\,\partial_z H_g\,d\mu,
 \qquad
 \|D_g\|_{-1}\le\|g\|_2,\qquad
 \|D_g\|_2\le\|\partial_z g\|_2 .                                    \tag{15}
\]
前一范数界把轴向导数移给测试，后一界用投影收缩。即使两个径向权在空间上分开，也必须检验无散速度真正读到的轴向变化。

写 \(D_i=D_{g_i}\)。对任意常数 \(\lambda\in[0,1]\)，令 \(D_\lambda=\lambda D_1+(1-\lambda)D_2\)，下文用 \(D_\lambda\) 表示此组合，\(D_1,D_2\) 单列时指原两项。由 (6)、(15)
\[
 E_B\,\min_{0\le\lambda\le1}\int_I\|D_\lambda\|_{-1}^2dx\ge c_0^2 .     \tag{16}
\]
令 \(A_1=\int_I\|D_1\|_{-1}^2dx,\ A_2=\int_I\|D_2\|_{-1}^2dx\)，\(C_{12}\) 为相应的交叉内积。若 \(A_1+A_2-2C_{12}>0\)，最小点为 \((A_2-C_{12})/(A_1+A_2-2C_{12})\) 截到 \([0,1]\)，否则两测试相同。必须保留交叉项。不能改取每时刻的最小值，因为只在整段分别知道两项为正。

## 2. 平台本身的三次下界

对 \(g_1=-F\min(F,k)/V_*\)，有
\[
 \int_I\|g_1\|_2^2dx\le 2 k^2 h/V_*,\qquad
 \int_I\|D_1\|_2^2dx\le 8 k^2 d_z/V_* .
\]
第二式用 \(|\partial_z g_1|\le2k|F_z|/V_*\)。代入 (16)，另用 \(\|B\|_2\le M\) 与时间 Cauchy–Schwarz。取 \(\eta=\Lambda\alpha\)，即 \(k=\Lambda\alpha/h\)，得到
\[
 \boxed{\quad
       \alpha^2 E_B\gtrsim V_* h,\qquad
       \alpha^2 M^2 d_z\gtrsim V_* h,\qquad
       \alpha+d_z\gtrsim (V_* h/M^2)^{1/3}\asymp h^{1/9}.
 \quad}                                                             \tag{17}
\]
常数可依赖固定解的入口界。第一式只收平台费用，快速增长段已经花掉的动能耗散不能再帮它通过。第二式从轴向导数取得，没有把径向梯度算成轴向梯度。第三式排除了 \(\int_t^{t+h}(\mathcal A+\mathcal D_z)du=o(h^{1/9})\)。在 (1) 下 \(h=o(h^{1/9})\)。这仍允许两项都趋零。

## 3. 轴向变化很小时的联合限制

还可把有限的子午耗散和同一区域的轴向变化相乘。令
\[
  \bar b(r,z)=2r^{-2}\int_0^r b(\rho,z)\rho\,d\rho .
\]
用 (14) 换序有 \(\int U g_1d\mu=\tfrac12\int\bar b\,\partial_z g_1d\mu\)。从
\(\bar b=2\int_0^1 s b(sr,z)ds\)
及径向平方范数的缩放，得 \(\|\partial_z\bar b\|_2\le2\|\partial_z b\|_2\)，并且对几乎每个 \(z\)，
\(\|\partial_r\bar b\|_{L^2(rdr)}\le\|\partial_r b\|_{L^2(rdr)}\)。故对任意 \(R>0\)
\[
 |\bar b(r,z)-\bar b(R,z)|^2
     \le|\log(r/R)|\int_0^\infty|\partial_r b(\rho,z)|^2\rho d\rho .
\]
在 \(r\le1\)，\(\min(F,k)\le\min(k,2C_\Gamma/r^2)\)。代换 \(y=\sqrt k\,r\) 给
\[
 \int_0^1\min(F,k)^2(1+|\log(r/R)|)rdr
       \le C k(1+|\log(R\sqrt k)|).
\]
延长后的积分以 \(\min(1,2C_\Gamma/y^2)^2(1+|\log y|)y\) 为可积权。无对数时同样有 \(Ck\) 的界。

把内圈的 \(\bar b\) 拆成上述差和 \(\bar b(R,z)\)。差项用
\(|\partial_z g_1|\le2\min(F,k)|F_z|/V_*\)
及 Cauchy–Schwarz。常值项把导数移回 \(\bar b(R,z)\)，用
\[
 \|\partial_z\bar b(R,\cdot)\|_{L^2_z}\le\sqrt{2Y}/R,\qquad
 \left\|\int_0^1 g_1 r\,dr\right\|_{L^2_z}\le C\sqrt{k/V_*}.
\]
外圈 \(r>1\) 也把导数移回，用 \(F\le2C_\Gamma\) 得 \(\|{\bf1}_{r>1}g_1\|_2\le C/\sqrt{V_*}\)。三项合并给出
\[
 \left|\int U g_1d\mu\right|\le
 C\sqrt{Y/V_*}\left(
   \sqrt{k(1+|\log(R\sqrt k)|)\mathcal D_z}+\sqrt k/R+1\right).       \tag{18}
\]
由 (17) 已知 \(d_z>0\)。取 \(R=\max(k^{-1/2},\sqrt{h/d_z})\)，再对时间积分。尾项 \(C\sqrt{h E_B/V_*}=o(1)\)。取 \(\eta=\Lambda\alpha\)，并记 \(\log_+ x=\max(\log x,0)\)，吸收固定常数得到
\[
 \boxed{\qquad
  E_B\,\alpha\,d_z\,\big(1+\log_+(\alpha/d_z)\big)
                       \gtrsim V_*h .
 \qquad}                                                           \tag{19}
\]
若 \(d_z=o(\alpha)\)，这比 (17) 的第一项强。它不假定同一时刻有两种速度符号。

对任意互不重叠的平台，由 (17)、(19) 可知
\[
 \sum_n\frac{V_{*,n}h_n}
  {\alpha_n\min\{\alpha_n,\,d_{z,n}(1+\log_+(\alpha_n/d_{z,n}))\}}
                  <\infty .                                        \tag{20}
\]
每段只取更强下界。举例说，若 \(h_n\asymp e^{-n}\)，\(\alpha_n\) 至多为固定倍数的 \(h_n^{1/6}\)，每个该类平台已要求固定正量的 \(E_B\)，与耗散可积冲突。但若只看幂次，取
\(\alpha_n=d_{z,n}=h_n^{1/10},\ E_{B,n}=h_n^{1/8}\)
则 (17)、(19) 允许，(20) 的级数也收敛。这是说明下界力度的数列，没有构造 NS 解，更未通过全部投影和时间检查。
