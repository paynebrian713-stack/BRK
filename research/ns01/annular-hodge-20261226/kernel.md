# 环带上的有符号 Hodge 读数

2026-12-26 · NS-01 · [结论](README.md) · [费用和空间定位](budget.md) · [同一历史](history.md)

## 1. 固定上次的时间、环带和净功

三维全空间无外力、黏性一、有限能量、光滑轴对称不可压 NS 强解，无散初值属 \(H^m,\ m\ge3\)。固定正截点 \(a\)，非零旋流。写
\[
 {\bf u}=v e_r+ f e_\theta+b e_z,\quad B=v e_r+b e_z,\quad
 \omega=\partial_zv-\partial_rb,\quad U=v/r,\quad F=f^2,\quad P=F^2,
 \quad d\mu=r\,dr\,dz,\quad V=\int P\,d\mu .
\]
全空间平方范数除以角因子 \(2\pi\)，有 \(Y=\int\omega^2d\mu=\|\nabla B\|_2^2\)。沿用[环量界 (4)](../ns01-maintenance-review-20261225/proof.md) \(F\le C_\Gamma(1+r^{-2})\)。以下只读上次已选出的 \(I=[s,u]\) 和 \(D=\{d<r<R\}\)，充分晚时 \(R<1\)。不随涡量符号重新选择它们。记
\[
 V_D(t)=\int_D P\,d\mu,\quad B_D=\int_I V_Ddt,\quad
 G_i=\int_I\!\int_D |\partial_i F|^2d\mu dt\quad(i=r,z),
 \quad \mathcal L_D=\int_I\!\int_D P/r^2d\mu dt+\tfrac34(G_r+G_z).
\]
[上次环带式 (17)](../cylinder-balance-20261226/work.md) 的输入为
\[
              C-\mathcal L_D\ge\lambda/8,\qquad
              C=-\int_I\!\int_D U P\,d\mu dt .                     \tag{1}
\]
工作和耗散都未按 \(V(t)\) 归一化。这里的 \(\lambda\) 是入口四次量。上次筛选的覆盖与 \(\lambda\) 取值见[跨层部分](budget.md)。

## 2. 在同一次反演内切分

使用[五维 Hodge 核](../intermediate-ring-bound-20261225/ring.md)，\(U=-\partial_z(-\Delta_5)^{-1}(\omega/r)\)。用 \((\rho,\zeta)\) 表示源坐标，\(\tau=z-\zeta\)，尖括号表示四维径向变量的单位球面 \(S^3\) 上均匀平均，\(\xi\) 为其第一坐标。对源半径集 \(S\) 写
\[
 \begin{split}
 A&=r^2+\rho^2+\tau^2-2r\rho\xi,\\
 \Phi_S(r,z)&=\tfrac14\int_S\!\int_{\mathbb R}
              \langle A^{-3/2}\rangle\,\omega(\rho,\zeta)\rho^2d\zeta d\rho,\\
 U_S&=-\partial_z\Phi_S
    =\int_S\!\int_{\mathbb R}K(r,\rho,z-\zeta)\omega(\rho,\zeta)\rho^2d\zeta d\rho,
 \qquad K=\tfrac34\tau\langle A^{-5/2}\rangle .
 \end{split}                                                       \tag{2}
\]
势本身只在需要时对有限内源取用。一般源的速度按反演或平方空间极限理解。系数来自五维 Newton 核 \(1/(8\pi^2|x|^3)\)、角面积 \(2\pi^2\) 和输入中的 \(1/\rho\)。取
\[
 0<\eta\le1/2,\quad \sigma=\eta d,\quad L\ge2R,\qquad
 S_0=(0,\sigma),\ S_1=[\sigma,L],\ S_2=(L,\infty).
\]
记 \(C_i=-\int_I\int_D U_{S_i}P\,d\mu dt,\ E_i=\int_I\int_{S_i}\omega^2d\mu dt\)，源积分按源变量。则 \(C=C_0+C_1+C_2\)。这是当时涡量的空间切分，源跨过边界以后归属可以变动。并未把截断涡量当作一条无源演化。

因核关于 \(\tau\) 为奇，对 \(i=0,2\) 的实际读数，先把同一 \((r,\rho,\zeta)\) 对应的轴向两侧合并，得到
\[
 C_i=\int_I\!\int_d^R\!\int_{S_i}\!\int_{\mathbb R}
  \omega(\rho,\zeta)\int_0^\infty K(r,\rho,\tau)
    [P(r,\zeta-\tau)-P(r,\zeta+\tau)]\,d\tau\ d\zeta\,\rho^2d\rho\,rdr\,dt .
                                                                    \tag{3}
\]
若接收沿轴的两侧完全相同，这个源点没有贡献。仅有涡量大不能确定符号。交换积分可先用紧支撑逼近，下面的绝对核界保证极限。中间项直接用总场减去两侧即可。

## 3. 两侧的空间估计和轴向梯度

若 \(\rho<\sigma\)，则 \(A\ge r^2/4+\tau^2\)。由
\(\int_{\mathbb R}|\tau|(h^2+\tau^2)^{-5/2}d\tau=2/(3h^3)\)，
\(\int_{\mathbb R}(h^2+\tau^2)^{-3/2}d\tau=2/h^2\)，速度核和势核的轴向一范数分别至多 \(4/r^3,2/r^2\)。用轴向卷积平方界和
\[
 \int_0^\sigma \rho^2\|\omega(\rho,\cdot)\|_2d\rho
       \le\tfrac12\sigma^2\sqrt{Y_0(t)},\qquad
 Y_i(t)=\int_{S_i}\omega^2d\mu ,
\]
得到
\[
 \|U_{S_0}(r,\cdot)\|_2\le2\sigma^2 r^{-3}\sqrt{Y_0},\qquad
 \|\Phi_{S_0}(r,\cdot)\|_2\le\sigma^2 r^{-2}\sqrt{Y_0}.
\]
再沿半径积分，
\[
 \|U_{S_0}\|_{2,D}\le\eta^2\sqrt{Y_0},\qquad
 \|\Phi_{S_0}/r^2\|_{2,D}\le\frac{\eta^2}{\sqrt6\,d}\sqrt{Y_0}.
\]
分别用 \(P\le2C_\Gamma F/r^2\) 及
\(C_0=-2\int_I\int_D\Phi_{S_0} F F_z\,d\mu dt\)，得到
\[
 \boxed{\quad
 |C_0|\le\frac{2C_\Gamma\eta^2}{d^2}\sqrt{E_0 B_D},\qquad
 |C_0|\le\frac{4C_\Gamma\eta^2}{\sqrt6\,d}\sqrt{E_0 G_z}.
 \quad}                                                            \tag{4}
\]
第二式轴向分部积分没有径向边界项。两式分别估计同一项，不相加。

若 \(\rho>L\)，则 \(A\ge \rho^2/4+\tau^2\)，速度核一范数至多 \(4/\rho^3\)，因而
\(\|U_{S_2}(r,\cdot)\|_2\le 2\sqrt2\,L^{-1}\sqrt{Y_2}\)。
再用 \(\int_d^R\|F(r,\cdot)\|_2\,dr/r\le\sqrt{V_D}/(\sqrt2\,d)\)，得到
\[
              |C_2|\le \frac{4 C_\Gamma}{Ld}\sqrt{E_2 B_D}.          \tag{5}
\]
这里的远端按半径定义，未从 \(S_1\) 去掉轴向很远的源。

## 4. 极内圈真正被看见的轴向矩

定义同一瞬时的有符号矩和它的主项
\[
 M_\sigma(\zeta,t)=\int_0^\sigma \rho^2\omega(\rho,\zeta,t)d\rho,\qquad
 K_*(r,\tau)=\tfrac34\tau(r^2+\tau^2)^{-5/2},\qquad
 U_* = K_* *_z M_\sigma .
\]
在 (2) 中关于 \(\rho\) 作 Taylor 展开。零点一阶项经球面平均为零，因 \(\langle\xi\rangle=0\)。对 \(0\le\rho\le r/2\)，二阶导数绝对值至多 \(C|\tau|(r^2+\tau^2)^{-7/2}\)，因为 \((\rho-r\xi)^2\le A\)。故
\[
 \|K-K_*\|_{L^1_\tau}\le C\rho^2/r^5 .
\]
用 \(\int_0^\sigma \rho^4\|\omega(\rho,\cdot)\|_2d\rho
 \le \sigma^4\sqrt{Y_0/8}\)，再按 (4) 积分，得到
\[
 \left|C_0+\int_I\!\int_D U_*P\,d\mu dt\right|
                \le C C_\Gamma\frac{\eta^4}{d^2}\sqrt{E_0B_D}.        \tag{6}
\]
只有在轴向矩主项足够小或符号不利时，才可以用四次幂压制正贡献。若在内圈直接把 \(\omega\) 取绝对值，就丢掉了这种检验。由 \(\omega=v_z-b_\rho\) 还有
\[
 M_\sigma=\partial_z\int_0^\sigma \rho^2 v\,d\rho+
                     2\int_0^\sigma \rho[b(\rho,z)-b(\sigma,z)]d\rho.
\]
这个矩不能只由轴向平移造成。其符号与真实接收差的配对仍有待从演化控制。
