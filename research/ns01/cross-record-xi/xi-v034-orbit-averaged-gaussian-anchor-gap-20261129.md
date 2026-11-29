# Ξ v0.34 任意物理锚的高斯通量与位移下界

2026-11-29（Asia/Shanghai）。NS-01，基准 main e97ac893da25b9fd7ca2b909bd6c6c7bb56281a0。直接依赖为 [Ξ v0.33](xi-v033-near-axis-meridional-gaussian-gap-20261129.md)、[Ξ v0.32](xi-v032-mesoscopic-swirl-gaussian-transfer-20261129.md)、[Ξ v0.14](ah-first-hit-physical-pullback-source-only-no-go-20261129.md) 和 [有限能量坐标回放](finite-energy-owner-replay-descent-20261129.md)。

对同一全空间轴对称带旋流 NS 父解的全速度高斯首达，圆周平均消掉 v0.33 的离轴损失。整个子午输运与压力通量由 \(C_\kappa D\) 控制，常数与物理锚距轴距离无关。相对薄且 \(D\to0\) 的固定阈值间隙因而要求实际锚点承担阈值差。对移动锚，两个端点在 \((r,z)\) 平面中的距离至少为 \(c R/\sqrt{\log(e+D/\delta)}\)。以下也核对该结论可以接到 AH 什么样的第一层表示。

## 1. AH 选择器的物理锚

本轮在本地恢复原件中核对了 AH55（REC-AH-08A，700–712、790–800 行）、AH59–60（REC-AH-08B，312–336、426–444 行）、AH83（REC-AH-08F，340–365 行）、AH90–91（REC-AH-08G，558–583、684–714 行）。指纹见 [v0.32 原件表](xi-v032-mesoscopic-swirl-gaussian-transfer-20261129.md#1-直接原源核对) 和 [有限能量坐标回放原件表](finite-energy-owner-replay-descent-20261129.md#1-私有来源指纹与读取边界)。

- KNSS 原始 (6.2)–(6.3) 先选物理点 \((x_n,t_n)\)，使用 \(v_n(y,s)=M_n^{-1}u(x_n+y/M_n,t_n+s/M_n^2)\)。在这个实际第一层缩放中，所有热龄共享物理中心 \(x_n\)。AH83 保留了这类记录的末端单位速度和过去速度上界。[Koch–Nadirashvili–Seregin–Šverák，§6](https://www-users.cse.umn.edu/~sverak/publications/liouville.pdf)
- AH59–60 的 Gaussian 读取以第一层空间原点为中心，在所有 \(A\) 上使用同一个 \(W_n\) 历史。AH90–91 的 \(\beta_n\) 作用于该历史的源残差分解。它的许可幅值没有同时给出实际物理锚的导数。
- AH55 的时间依赖回放把背景速度与中心一起变换。真正运输既有定点记录时，按有限能量坐标回放的 §4 回到 owner 后，中心仍是同一个物理定点。若在移动图中重新声明原点为读取中心，应先恢复其物理路径。

当前恢复段落分别给出了 AH83 的 \(v_n\) 和 AH60 的 \(W_n\)，尚缺二者第一层场及背景扣除的直接绑定。如果 \(W_n\) 是同一 \(v_n\) 的全速度读取，(6.2) 的定点锚正落入下文排除范围。若 \(W_n\) 读取相同物理切片上的 \(u-c\)，其 Gaussian 数值应按新场计算。对空间常向量 \(c\) 定义 \(\Phi_c=\tau\int G_\tau(x-y)|u-c|^2\,dy\)，则在同一切片和同一锚精确有
\[
\Phi_c-\Phi_0=-2\tau c\cdot(P_\tau u)(x)+\tau|c|^2,\qquad
\big|\sqrt{\Phi_c}-\sqrt{\Phi_0}\big|\le\sqrt{\tau}|c|,
\qquad
\sqrt{\Phi_c}+\sqrt{\Phi_0}\ge\sqrt{\tau}|c|.
\tag{1.1}
\]
所以即使坐标回到了同一有限能量父解，若两种读数在 \(B=M_n^2\tau\to\infty\) 的切片同时维持固定上界，仍须 \(|c|/M_n=O(B^{-1/2})\)。式 (1.1) 对每个切片可单独使用，含时间依赖的背景速度。

## 2. 高斯圆周平均

沿 v0.32–33 使用黏性一、\(dx\)、实际规范化压力。父解在所取前缀正规，\(u=b+f e_\theta\)，\(b\) 是子午速度，\(\Gamma_*=\|rf(0)\|_\infty<\infty\)。在任一切片令 \(\ell=\sqrt{\tau}\)、\(t=t_c-\tau\)、\(V=\|\nabla u(t)\|_2\)。记
\[
\Phi_x(\tau)=\tau\int K(y)|u(y,t)|^2dy,\quad K(y)=G_\tau(x-y),
\quad H_b=|b|^2+2\mathcal R_i\mathcal R_j(b_i b_j).
\]
令 \(Q_\theta\) 是绕轴的旋转、\(r_0=r(x)\)，取 \(\bar K(y)=\int_{-\pi}^{\pi}G_\tau(Q_\theta x-y)\,d\theta/(2\pi)\)。对轴对称标量 \(H\)，旋转改元给
\[
\int\bar K|u|^2=\int K|u|^2,\qquad
\int\nabla\bar K\cdot bH=\int\nabla K\cdot bH .
\tag{2.1}
\]
这里实际子午速度满足旋转协变 \(b(Q_\theta y)=Q_\theta b(y)\)。

设 \(r=r(y)\)、\(z=z(y)\)。核公式为
\[
\bar K(y)=(4\pi\tau)^{-3/2}e^{-((r-r_0)^2+(z-z(x))^2)/(4\tau)}
\int_{-\pi}^{\pi} e^{-rr_0(1-\cos\theta)/(2\tau)}\frac{d\theta}{2\pi}.
\]
在 \(r\ge r_0/2\) 使用 \(1-\cos\theta\ge c\theta^2\)，其角积分至多为 \(C(1+r_0/\ell)^{-1}\)。在 \(r<r_0/2\) 使用径向指数的衰减，给同一界。对梯度用加权 Schwarz，再用 \(|\nabla G_\tau|^2/G_\tau\le C\tau^{-1}G_{2\tau}\)，得到
\[
\|\bar K\|_\infty\le \frac{C\ell^{-3}}{1+r_0/\ell},\qquad
\left\|\frac{\nabla\bar K}{\sqrt{\bar K}}\right\|_\infty
\le \frac{C\ell^{-5/2}}{\sqrt{1+r_0/\ell}} .
\tag{2.2}
\]
这两个估计一致涵盖轴上、轴旁和远离轴的中心。

## 3. 统一的实际子午通量

定义 \(J_b(x,\tau)=-\tau\int\nabla K\cdot bH_b\)，在同一真实父场内按 v0.33 §2 分割总方位涡量。取管半径 \(h=r_0+4\ell\)，\(b_>\) 为外管涡量恢复的子午速度。由 v0.33 (2.3)，
\[
\|H_b-H_{b_>}\|_2\le C h^{1/2}V^2 .
\]
Hodge 与压力运算随旋转协变，该差是轴对称标量。对它使用 (2.1)–(2.2)，且 \(\|\sqrt{\bar K}b\|_2\le\sqrt{\Phi_x(\tau)/\tau}\)。于是
\[
\tau\left|\int\nabla K\cdot b(H_b-H_{b_>})\right|
\le C\sqrt{\Phi_x(\tau)}\,\ell^{-3/2}
                 \frac{h^{1/2}}{\sqrt{1+r_0/\ell}}V^2
\le C\sqrt{\Phi_x(\tau)}\,\ell^{-1}V^2 .
\tag{3.1}
\]
\(h\) 逐切片选取，式中没有对分割求时间导数。

对外管项使用原核 \(K\)。在 \(B_{3\ell}(x)\) 内 \(H_{b_>}\) 调和，而全空间 \(\|H_{b_>}\|_3\le C V^2\)。这是 v0.33 (3.1) 的同一椭圆恒等式，因 \(B_{3\ell}(x)\subset\{r<h\}\) 适用于上述每个 \(r_0\)。由调和内估计，
\[
|H_{b_>}(x)|\le C\ell^{-1}V^2,\qquad
\|\nabla H_{b_>}\|_{L^\infty(B_\ell(x))}\le C\ell^{-2}V^2 .
\]
沿用 v0.33 §3 在真实散度自由配对中减去 \(H_{b_>}(x)\)。内球配对用 \(\||y-x|\nabla K/\sqrt K\|_2\le C\)，外部原值配对用 \(\|\nabla K/\sqrt K\|_6\le C\ell^{-2}\) 与全空间 \(L^3\)，外部常数配对用 \(\|\nabla K/\sqrt K\|_2\le C\ell^{-1}\)。三项都给 \(C\sqrt{\Phi_x(\tau)}\,\ell^{-1}V^2\)。这完成逐切片、任意 \(x\) 的界
\[
\boxed{|J_b(x,\tau)|\le C\,\sqrt{\Phi_x(\tau)}\,\tau^{-1/2}\|\nabla u(t_c-\tau)\|_2^2.}
\tag{3.2}
\]

在真实固定阈值对 \(\tau_\lambda<\tau_\kappa\) 上令 \(R=\sqrt{\tau_\kappa}\)、\(\delta=(\tau_\kappa-\tau_\lambda)/R^2\le1/2\)、\(D=\mu_u([t_c-\tau_\kappa,t_c-\tau_\lambda])/R\)，\(\mu_u\) 是单位黏性的物理耗散。真实移动锚 \(x(\tau)\) 上有首达上界 \(\Phi_{x(\tau)}(\tau)\le\kappa\)。所以原 \(\mathcal B=\int J_b(x(\tau),\tau)d\tau\) 至多 \(C_\kappa D\)。保留 v0.32 的旋流、线性、黏性项与实际锚工作 \(\mathcal A\)，得到
\[
\boxed{|\kappa-\lambda-\mathcal A|
\le C_\kappa\left[\delta+D+\Gamma_*\sqrt{\delta D}\right].}
\tag{3.3}
\]
常数对锚点的 \(r,z\) 位置一致。任何固定物理锚，或实际锚工作趋零的族，相对薄固定阈值间隙均要求 \(D\) 有正下界。Good-D 的 \(\delta,D\to0\) 迫使实际锚工作趋于 \(\kappa-\lambda\)。

## 4. 移动锚的物理代价

设 \(\rho(\tau)=(r(x(\tau)),z(x(\tau)))\)。对轴对称 \(g=|u|^2\)，\(P_\tau g\) 在方位方向常值，空间分部积分和旋转给
\[
|\dot x\cdot\nabla_x P_\tau g(x)|\le |\dot\rho|\int\bar K|\nabla g| .
\]
具体地，先去掉 \(\dot x\) 的方位分量，再将中心及该方向向量同步旋转，绝对值由转后的 \(|\nabla g|\) 配对控制，取平均即得。轴上径向导数为零，\(\rho\) 的导数按几乎处处解释。由 (2.2) 和物理 \(\|\sqrt{\bar K}\nabla u\|_2\le\|\bar K\|_\infty^{1/2}V\)，
\[
|\mathcal A|\le C_\kappa\sqrt{D}
\left(\int_{\tau_\lambda}^{\tau_\kappa}\frac{|\dot\rho|^2}{1+r(x(\tau))/R}\,d\tau\right)^{1/2}.
\tag{4.1}
\]
在 good-D 上，(3.3) 因而给上式中加权平方作用至少为 \(c_{\lambda,\kappa}/D\)。

也可由同一通量界得到端点位移。对任何固定 \(x\)，令 \(Y_x(\tau)=\sqrt{1+\Phi_x(\tau)}\)。黏性项用 \(\tau\|K\|_\infty\lesssim R^{-1}\)，旋流项用 v0.32 (3.1) 的逐片界并把 \(\sqrt\kappa\) 换为实际 \(\sqrt{\Phi_x}\)。结合 (3.2) 得
\[
|Y_x'|\le C R^{-2}Y_x+C\left(R^{-1}V^2+
                                    \Gamma_* R^{-3/2}V\right).
\]
若某个 \(\tau_0\) 上 \(\Phi_x(\tau_0)\le\kappa\)，双向积分和 Gronwall 给
\[
\sup_{\tau_\lambda\le\tau\le\tau_\kappa}|Y_x(\tau)-Y_x(\tau_0)|
\le C_\kappa\,[\delta+D+\Gamma_*\sqrt{\delta D}] .
\tag{4.2}
\]
常数同样与 \(x\) 无关。故在 good-D 上，移动两端的原阈值差可以在同一中间切片以两处空间读数恢复，误差趋零。 特别地，若下阈值时刻选择全空间的 Gaussian 最大值，则上阈值所用位置在该固定时刻的读数也至多为 \(\lambda\)。对这个位置使用 (4.2)，上阈值 \(\kappa\) 在 good-D 上便不可能。

取一片 \(\tau_*\) 满足 \(V^2\le 2D/(\delta R)\)，由时间平均保证。令 \(\Psi(x)=\Phi_x(\tau_*)\)。对任意 \(s\ge1\)，在 \(|y-x|\le s R\) 用 \(|\nabla K|\lesssim (s/R)K\)，在外部用 \(\|\nabla K\|_{3/2,\ |y-x|>sR}\lesssim R^{-2}e^{-c s^2}\) 与 \(\|u\|_6^2\lesssim V^2\)，给
\[
|\nabla\Psi(x)|
\le \frac{Cs}{R}\Psi(x)+\frac{C}{R}\frac{D}{\delta}e^{-c s^2}.
\]
取 \(s=C_0\sqrt{\log(e+D/\delta)}\)，得 \(|\nabla\log(1+\Psi)|\le Cs/R\)。在两端分别以固定 \(x=x(\tau_\lambda),x(\tau_\kappa)\) 使用 (4.2)，\(\log(1+\Psi)\) 的差趋于 \(\log((1+\kappa)/(1+\lambda))>0\)。由轴对称可将这两个端点旋到同一子午平面，再在线段上积分，得到
\[
\boxed{
|\rho(\tau_\kappa)-\rho(\tau_\lambda)|
 \ge \frac{c_{\lambda,\kappa} R}{\sqrt{\log(e+D/\delta)}} .
}
\tag{4.3}
\]
该结论适用于 good-D 的充分晚间隙。实际锚若另有速度上界 \(|\dot x|\le C M_{\rm rec}\)，由 \(B=M_{\rm rec}^2R^2,\ L=B\delta\) 可推出
\((L/\sqrt B)\sqrt{\log(e+DB/L)}\gtrsim_{\lambda,\kappa}1\)。这是对物理路径的条件推论，AH90 对残差速度的幅值约束需要独立绑定才能使用。

## 5. 证据与接续

本轮所排除的是轴对称父解上以同一个实际全速度场读取的固定物理锚 good-D 分支，涵盖任意锚距轴距离。移动分支须保留真实空间路径，并满足 (4.1)–(4.3)。AH 的实际迁移需要补出由 \(W_n\) 到有限能量速度、所扣常速度与物理锚的首层公式，再按对应的 Gaussian 函数核对。v0.30 的同源历史沿用原读取对象。跨记录发散与原 AH 的场绑定仍待完成。

本文为手工解析。复算了圆周平均、梯度的加权 Schwarz、Hodge 半径增益的抵消、位移估计的高斯范数及背景变换。独立数学复核和形式核验待做。本轮在线 BRK 契约、状态与前沿的刷新返回 429，重试状态仍返回 429。仓库回读用于版本核对，本文为全空间实际历史上的解析推导。
