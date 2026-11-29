# Ξ v0.32 AH 大热龄间隙中的旋流通量与同源功

2026-11-29（Asia/Shanghai）。NS-01，基准 main 468225214a3d587c84cbc7521877c522e8653106。公开依赖为 [Ξ v0.31](xi-v031-parabolic-carrier-bounded-age-first-hits-20261129.md)、[Ξ v0.30](xi-v030-regular-collar-source-local-work-20261129.md)、[Ξ v0.14 的 AH 物理拉回](ah-first-hit-physical-pullback-source-only-no-go-20261129.md)、[NS-144 的 Hodge–Hardy 形式界](../radial-stretch/NS-144-conservative-vorticity-hardy-20261128.md)。

本轮直接核对本地 AH 恢复原件。AH60／95–96 的剩余分支使用发散的归一化热龄和绝对间隔，且相对间隔和扩散尺度归一化耗散趋零。对这组条件，证明全速度高斯间隙中的直接旋流输运、旋流压力以及实际径向伸展有统一趋零上界。对 v0.30 的同一出生标签，尺度对齐时它的直接高斯伸展也趋零。若该行在同一首达间隙中仍有非消失的原径向功，这部分功必须落在比热半径更窄的近轴区域。

## 1. 直接原源核对

本轮读取原件相应行并复核 SHA-256，只在公开仓库记录指纹和数学接口。

| 原件 | SHA-256 | 读取位置与约束 |
| --- | --- | --- |
| REC-AH-08B_AH57-62.md | 9c561589315fd6c1db5541c4b8624fd99505ecac5abc7dd12e406ba3322dcbdb | AH60，426–493 行。归一化 \(F_n(A)\) 的首达定义。所有固定正有理阈值首达年龄发散是所审分支的前件，因此固定绝对热龄窗上的 profile 一致趋零。 |
| REC-AH-08G_AH87-92.md | 49801408bdd5057b9f196d259f615edd47569d1d52b539dec2c09109820baa6c | AH90–91，558–597、684–730 行。admissible transport 是分解残差的允许域。 |
| REC-AH-08H_AH93-96.md | 3fa6fd18d9fd888d566511ee84ed55bacec6b0077d315f99801fe5d83485b934 | AH95，400–548 行。record-max 给归一化速度上界，固定间隙上 \(L_n\mathfrak d_n\gtrsim1\)；good-D 分支有 \(\mathfrak d_n\to0\) 和 \(1\ll L_n\ll B_n\)。AH96，590–620、702–746 行。固定子阈值对宽度发散，真正跨记录的发散义务开放。 |

v0.31 构造的有界归一化热龄首达属于另一范围。本轮直接使用原剩余分支的尺度约束。所读原件给出 record-max 所提供的速度控制及首达条件；尖峰时刻、时间集 \(K_n\) 的完整生成选择器仍未从这三包恢复。AH90 的 \(\beta_n\) 是残差中的允许 transport 系数，实际物理锚点的导数另在下面的恒等式中保留。

## 2. 物理恒等式与三项尺度

按 AH 取黏性一。对正规前缀的同一真实全空间轴对称带旋流 NS 解写
\[
u=b+w,\qquad b=u^r e_r+u^z e_z,\qquad w=f e_\theta,\qquad
F=f/r,\quad U=u^r/r,\quad \Gamma=rf .
\]
使用三维物理测度 \(dx\)，记初始环量上界 \(\Gamma_*=\|\Gamma(0)\|_\infty\)。最大值原理及角向梯度给
\[
\|f^2\|_2\le\Gamma_*\|F\|_2,\qquad
\|F\|_2^2+\|U\|_2^2\le\|\nabla u\|_2^2 .
\tag{2.1}
\]
换回任意正黏性可用 v0.31 的单位黏性变换。轴对称方程及环量背景见 [Chen–Fang–Zhang](https://www.aimsciences.org/article/doi/10.3934/dcds.2017081)。

保留 v0.14 的实际物理锚点 \(x(\tau)\) 和中心时刻 \(t_c\)，其中锚路径取 \(C^1\)。以 \(K_\tau(y)=G_\tau(x(\tau)-y)\) 表示单位质量的三维热核，以下各速度与压力取时刻 \(t=t_c-\tau\)。定义 \(\Phi=\tau\int K_\tau|u|^2dy\)。在一个真实固定阈值首达对 \(\lambda<\kappa\) 上，\(\Phi\le\kappa\) 于 \([\tau_\lambda,\tau_\kappa]\)。写
\[
I=[t_c-\tau_\kappa,t_c-\tau_\lambda],\quad
R=\sqrt{\tau_\kappa},\quad
\delta=\frac{\tau_\kappa-\tau_\lambda}{R^2},\qquad
D=\frac{1}{R}\int_I\|\nabla u(t)\|_2^2\,dt.
\tag{2.2}
\]
这给 \(B=M_{\rm rec}^2R^2\)，\(\delta=L/B\)，\(D=\mathfrak d\)，规范化常数至多差固定的物理测度因子。以下只需 \(\delta\le1/2\)，所以全间隙 \(\tau\asymp R^2\)。原剩余分支有 \(\delta,D\to0\)。

规范化压力精确分作 \(\pi=\pi_b+\pi_\theta\)，其中 \(\pi_b=\mathcal R_i\mathcal R_j(b_i b_j)\)、\(\pi_\theta=\mathcal R_i\mathcal R_j(w_i w_j)\)。因为 \((b\cdot\nabla)w+(w\cdot\nabla)b\) 为轴对称纯方位向量、散度为零，交叉应力不给压力。三项均可在实际正规切片用 Riesz 变换定义。又任意轴对称标量 \(H\) 有 \(\operatorname{div}(wH)=0\)，故 \(\int \nabla_yK_\tau\cdot wH=0\)，即使锚点离轴。

全速度恒等式因此给
\[
\begin{split}
\kappa-\lambda={}&
\int_{\tau_\lambda}^{\tau_\kappa}(P_\tau|u|^2+2\tau P_\tau|\nabla u|^2)\,d\tau\\
&+\mathcal B+\mathcal C_\theta+\mathcal A,\\
\mathcal B={}&-\int_{\tau_\lambda}^{\tau_\kappa}\tau\!\int
\nabla_y K_\tau\cdot b\, (|b|^2+2\pi_b)\,dy\,d\tau,\\
\mathcal C_\theta={}&-\int_{\tau_\lambda}^{\tau_\kappa}\tau\!\int
\nabla_y K_\tau\cdot b\, (f^2+2\pi_\theta)\,dy\,d\tau,\\
\mathcal A={}&\int_{\tau_\lambda}^{\tau_\kappa}\tau\,\dot x(\tau)\cdot
\nabla_x(P_\tau |u|^2)(x(\tau))\,d\tau .
\end{split}
\tag{2.3}
\]
这里 \(P_\tau\) 在无写明位置的式子按原当时锚点评估。

## 3. 直接旋流通量的消失

Calderón–Zygmund 的 \(L^2\) 界及 (2.1) 给
\(\|f^2+2\pi_\theta\|_2\le C\Gamma_*\|F\|_2\)。真实首达上界给 \(\|\sqrt{K_\tau}\,b\|_2\le(\kappa/\tau)^{1/2}\)。三维 Gaussian 满足 \(\|\nabla K_\tau/\sqrt{K_\tau}\|_\infty\le C\tau^{-5/4}\)，所以
\[
\begin{split}
\tau\int\big|\nabla_yK_\tau\cdot b\,(f^2+2\pi_\theta)\big|\,dy
&\le C\sqrt\kappa\,\Gamma_* R^{-3/2}\|\nabla u\|_2,\\
|\mathcal C_\theta|&\le C\sqrt\kappa\,\Gamma_*\sqrt{\delta D}.
\end{split}
\tag{3.1}
\]
分别取 \(f^2,\pi_\theta\) 得各项的相同绝对积分上界。对任意轴对称 \(0\le\alpha\le1\)，以 \(\alpha f^2\) 和 \(\mathcal R_i\mathcal R_j(\alpha w_i w_j)\) 代替原项，证明相同。特别是 \(r^2pH_\ell(F)\) 或 \(r^2qH_K(F)\) 的瞬时高振幅应力都有这个界，不需要对 \(\alpha\) 求导。

实际总径向伸展还满足
\[
\int_{\tau_\lambda}^{\tau_\kappa}\tau\int K_\tau |U|f^2\,dy\,d\tau
\le C\Gamma_*D .
\tag{3.2}
\]
这是 \(\|\tau K_\tau\|_\infty\lesssim R^{-1}\) 与 (2.1) 的直接结果。旋流分量自身的方程 \(\partial_t f^2+b\cdot\nabla f^2=\Delta f^2-2(|\nabla f|^2+F^2)-2Uf^2\) 显示该项是物理能量内的径向交换。全速度的子午方程和旋流方程相加时，该同点交换相消。由 (3.1)–(3.2)，固定锚下旋流高斯动能在整段首达间隙的振幅变化至多为 \(C_\kappa(1+\Gamma_*)(\delta+D+\sqrt{\delta D})\)。移动锚下须另加其旋流锚点项；其绝对值至多
\[
C\Gamma_*\sqrt D\,\|\dot x\|_{L^2([\tau_\lambda,\tau_\kappa])},
\]
由 \(\tau\|\nabla K_\tau\|_2\lesssim R^{-1/2}\) 和时间 Schwarz 得出。

(2.3) 中线性动能和黏性项各为 \(O_\kappa(\delta)\) 与 \(O(D)\)，所以
\[
\boxed{\ \mathcal B+\mathcal A
=\kappa-\lambda+O_\kappa(\delta+D+\Gamma_*\sqrt{\delta D}) .\ }
\tag{3.3}
\]
固定锚或 \(\mathcal A=o(1)\) 时，主间隙必须由实际子午二次输运／压力承担。此时再以 \(\||b|^2+2\pi_b\|_2\le C\|b\|_4^2\) 重用 (3.1) 的 Gaussian 估计，得到必要条件
\[
\frac{\delta}{R}\int_I\|b(t)\|_4^4dt\gtrsim_{\lambda,\kappa}1 .
\tag{3.4}
\]
这与旋流应力的定量对比为 \((\delta/R)\int_I\|f(t)\|_4^4dt\le\Gamma_*^2\delta D\to0\)。

## 4. 同一出生行的高斯强度与径向功的支撑

在 v0.30 中固定一个实际出生权 \(p\)、原时间查询 \(Q\) 和接收权 \(q\)。令 \(R_{\rm rec}\) 为 v0.30 的原终端测试球半径。以下把 \(Q\) 的原查询沿物理历史保留到每个接收时刻，首达窗 \(I\) 位于这一径向外窗内。沿用 v0.30 的选点 \(a>T_*-\tau_0\)，其中 \(\tau_0\) 是短物理滞后上限。此时长物理滞后部分为空，由 v0.30 (2.2) 得
\[
U_{p,Q}=\mathcal H[p\Omega]+\mathcal H[E_p]-\mathcal H[\Omega_{p,\rm rec}],
\qquad \Omega=\omega^\theta/r,\quad
C_p=\sup_t\|E_p(t)\|_2<\infty,\quad
\|\Omega_{p,\rm rec}\|_1\le C .
\tag{4.1}
\]
\(\mathcal H[G]=-\partial_z(-\mathcal L_5)^{-1}G\) 为径向速度因子。最后一项是原短耗散龄标签；在 \(d\bar x=dx/(2\pi)\) 下其 \(L^1\) 上界为 \(1/48\)。

第一项有 \(\|\mathcal H[p\Omega]\|_2\le\|p\,\omega^\theta\|_2\le\|\nabla u\|_2\)，由实际无旋流 Hodge 速度的物理 curl–gradient 恒等式及角向梯度。它的 Gaussian 绝对伸展按 (3.2) 估计。第二项有 \(\|\mathcal H[E_p]\|_6\le C C_p\)。用 \(\|\tau K_\tau\|_3\le C\)、(2.1) 和时间 Schwarz 后为 \(C\Gamma_* C_p R^{3/2}\sqrt{\delta D}\)。第三项用 NS-144.5 测试 \(\sqrt{\tau K_\tau}\,f\)。由 \(\|\tau K_\tau\|_\infty+\|\tau|\nabla\sqrt{K_\tau}|^2\|_{3/2}\lesssim R^{-1}\)，以及 \(\|f\|_6\lesssim\|\nabla f\|_2\)，该项累计至多 \(CD\)。因此对任意可测 \(0\le\alpha\le1\) 有
\[
\boxed{\quad
\int_{\tau_\lambda}^{\tau_\kappa}\tau\int K_\tau
       |U_{p,Q}|\,\alpha f^2\,dy\,d\tau
\le C(1+\Gamma_*)D+C\Gamma_* C_p R^{3/2}\sqrt{\delta D} .
\quad}
\tag{4.2}
\]
该界不依赖锚点运动速度。它约束对同一实际出生标签的物理 Gaussian 测试。

若 \(R\lesssim R_{\rm rec}\)，v0.30 (3.1) 已有 \(C_pR_{\rm rec}^{3/2}\lesssim1\)，所以 (4.2) 在 AH95–96 的条件下趋零。若再有 \(R_{\rm rec}\lesssim R\)，并且 Gaussian 锚点到原接收球中心的距离在间隙中一致为 \(O(R)\)，则在接收球上 \(\tau K_\tau\gtrsim R^{-1}\)。取 \(\alpha=qH_K(F)/F^2\)（\(F=0\) 处取零）。物理 \(dy\) 经角积分多带一项 \(r\)，从 (4.2) 得对每个 \(0<\varepsilon\le1\)
\[
\int_I\int_{r\ge\varepsilon R}|U_{p,Q}|\,qH_K(F)r^2\,dr\,dz\,dt
\ \le\
\frac{C_{\Gamma_*}}{\varepsilon}\big(D+\sqrt{\delta D}\big) .
\tag{4.3}
\]
对临界耗散同样有 \(P_c^q(I;\,r\ge\varepsilon R)\le CD/\varepsilon\)，由 v0.30 (1.1)。于是假如在这段实际 AH 间隙中还保有非消失的同源径向功或局部耗散需求，它必须集中在 \(r/R\to0\) 的轴管内。比如取 \(\varepsilon=(D+\sqrt{\delta D})^{1/2}\)（截到 \(\le1\)），轴管外的上述功趋零。

## 5. 交接与证据

本次支付的是 AH 原件分支核对、实际 Gaussian 的旋流输运与压力及径向伸展估计、已对齐热半径时的同一出生行绝对测试，以及径向功在真实间隙的次热尺度必要性。它给出剩余的可检验接口：原径向功是否集中到实际首达间隔，以及它能否通过子午速度的二次输运／压力在热尺度上给出 (3.3) 所需的量。移动锚工作仍在 \(\mathcal A\) 中，原选择器的全部适用性、热半径与原球对齐及跨记录 \(\sum\Xi^{-1}\) 发散均开放。

手工解析。已复算三维 Gaussian 范数、交叉压力和各物理体积权；待独立数学复核、形式核验与新颖性审查。在线 BRK 本轮刷新 NS_INTERACTION_DEV_V01，契约 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，域为周期瞬时场，当前已验收结果及消费者为空。本稿涉及全空间真实历史，不在该形式域。
