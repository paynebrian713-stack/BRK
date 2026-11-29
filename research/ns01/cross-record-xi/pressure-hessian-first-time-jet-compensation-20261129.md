# Ξ v0.24：pressure-Hessian 首时间 jet 的点态同时补偿

日期：2026-11-29（Asia/Shanghai）  
任务：NS-01 / XI-PRESSURE-HESSIAN-FIRST-TIME-JET-COMPENSATION-01

scoped 结果：

- XI-PRESSURE-HESSIAN-FIRST-TIME-JET-REACHABILITY-01；
- XI-FIRST-TIME-JET-CONCENTRATION-MECHANISM-01（构造机制，不是必要成本下界）。

直接来源：

- [Ξ v0.23 远场 pressure-Hessian 点可达性与 d^5 能量税](remote-pressure-hessian-reachability-energy-tax-20261129.md)，main `1b03773796bdecdcedbb9f5909816f140098b916`；
- [Ξ v0.22 fixed-ratio affine 大核局部化审计](fixed-ratio-affine-large-core-pressure-hessian-audit-20261129.md)；
- [Ξ v0.21 双阈值同时初空 weak-gap separator](double-initial-empty-weak-gap-crossing-separator-20261129.md)。

证据状态：手工 Euler／Newton-potential／Gaussian Fourier 计算与连续性论证；未 Lean、未独立同行复核、未做穷尽新颖性检索、未接入 BRK formal acceptance。本文只证明原点处 \(P(0)\) 与 \(\dot P(0)\) 的代数可达性；构造依赖小尺度集中，不提供统一 Lipschitz／高 Sobolev 预算、两个有限 cell 的一致控制或正时间 finite-strain persistence。

## 1. 结论

固定

\[
A=\operatorname{diag}(-\alpha,-\alpha,2\alpha),\qquad \alpha>0.
\]

设 \(V_0\in C_c^\infty(\mathbb R^3;\mathbb R^3)\) 光滑、紧支撑、散度自由、奇对称、轴对称无旋流，并且

\[
V_0(x)=Ax
\qquad\text{于某个 }B_\rho.
\]

则存在同类远场 corrector \(w\)，其支撑与 \(V_0\) 有正距离，且总初值

\[
V=V_0+w
\]

仍在 \(B_\rho\) 精确等于 \(Ax\)，并同时满足

\[
\boxed{
P_V(0):=\nabla^2p_V(0)=-A^2,
\qquad
\dot P_V(0)=0.
}
\tag{1.1}
\]

这里时间导数沿光滑 Euler 演化取值。于是若

\[
M(t)=\nabla V(t,0),
\]

则

\[
M(0)=A,
\qquad
\dot M(0)=0,
\qquad
\ddot M(0)=0.
\tag{1.2}
\]

所以 v0.23 留下的首时间 pressure-Hessian 约束在这一对称类中也没有有限维 rank/sign 障碍。

但证明不是 finite-strain 结果。它的符号改变步骤使用一个 Hessian 固定而内部尺度 \(\varepsilon\downarrow0\) 的 packet，使其三次时间响应增长为 \(\varepsilon^{-5/2}\)。该 packet 的物理 \(L^2\) 能量仍与 v0.23 的 \(D^5\) 税同阶，但梯度与 Lipschitz 尺度发散；介值论证本身没有输出统一高阶范数。该构造因此不能给出统一 Euler 生存时间或

\[
\sup_{0\le t\le T_m}\|M(t)-A\|\ll\alpha,
\qquad
T_m=\frac{\log m}{2\alpha}.
\]

## 2. 二次 Hessian 与三次首时间泛函

令

\[
\mathcal E(u)=-u\cdot\nabla u-\nabla p_u
\]

为 Euler 初始加速度，压力满足

\[
-\Delta p_u=\partial_i\partial_j(u_i u_j).
\]

对支撑远离原点的场 \(q\)，记

\[
K_{ij}(y)=\partial_{zzij}\Phi(-y),
\qquad
\Phi(y)=\frac1{4\pi|y|}.
\]

v0.23 的二次标量响应为

\[
\mathcal H(q)
:=
\partial_{zz}p_q(0)
=
\int K_{ij}(y)q_i(y)q_j(y)\,dy.
\tag{2.1}
\]

沿 Euler 演化求导得到三次泛函

\[
\boxed{
\mathcal J(q)
:=
\partial_{zz}\dot p_q(0)
=
2\int K_{ij}(y)q_i(y)\mathcal E_j(q)(y)\,dy.
}
\tag{2.2}
\]

因此

\[
\mathcal H(-q)=\mathcal H(q),
\qquad
\mathcal J(-q)=-\mathcal J(q).
\tag{2.3}
\]

这说明速度反号保留 pressure Hessian 而翻转其首时间导数。单个 packet 的反号不能保持核心 \(Ax\)，但可以在两个互不相交、Hessian 相同的远场 packet 之间构造常 Hessian 圆周。

若 \(q\) 是一个孤立的轴对称无旋流 packet，令

\[
E_r(q)=\int |q^r|^2,
\qquad
E_z(q)=\int |q^z|^2,
\]

以及

\[
\sigma(q)=24E_z(q)-12E_r(q).
\tag{2.4}
\]

总能量守恒给 \(\dot E_r=-\dot E_z\)，故

\[
\tau(q)
:=
\frac d{dt}\sigma(q(t))\Big|_{t=0}
=36\dot E_z(q).
\tag{2.5}
\]

远离原点的小 packet 的 \(\mathcal H\) 与 \(\mathcal J\) 的首项分别由 \(\sigma\) 与 \(\tau\) 决定。

## 3. 显式非零三次方向

取 Schwartz stream function

\[
\psi_\varrho(r,z)
=
z\exp\!\left(-\frac{r^2}{\varrho^2}-z^2\right),
\qquad \varrho>0,
\]

并令

\[
q_\varrho^r=-r\partial_z\psi_\varrho,
\qquad
q_\varrho^z=2\psi_\varrho+r\partial_r\psi_\varrho,
\qquad
q_\varrho^\theta=0.
\tag{3.1}
\]

该场光滑、散度自由、奇对称且轴对称无旋流。记 \(I_0=\sqrt{\pi/2}\)。直接 Gaussian 积分给

\[
E_r(q_\varrho)
=
\frac{3\pi I_0}{16}\varrho^4,
\qquad
E_z(q_\varrho)
=
\frac{\pi I_0}{4}\varrho^2,
\]

从而

\[
\boxed{
\sigma(q_\varrho)
=
\pi I_0\left(6\varrho^2-\frac94\varrho^4\right).
}
\tag{3.2}
\]

特别地，\(\sigma(q_1)>0\)，而 \(\varrho>\sqrt{8/3}\) 时 \(\sigma(q_\varrho)<0\)。

还需确认三次泛函不恒为零。对 \(\varrho=1\)，写 \(q=q_1\)、\(f=\partial_zq^z\)。Fourier 约定

\[
\widehat g(k)=\int e^{-ik\cdot x}g(x)\,dx
\]

下，令 \(\kappa^2=k_x^2+k_y^2\)、\(s=k_z^2\)，则

\[
\widehat f(k)
=
\frac{\pi^{3/2}}4\kappa^2s\,e^{-|k|^2/4},
\]

且

\[
k_i k_j\widehat{q_iq_j}(k)
=
\left(\frac\pi2\right)^{3/2}
N(\kappa^2,s)e^{-|k|^2/8},
\]

其中

\[
N(\kappa^2,s)
=
\frac12s-\frac18s^2+\frac3{16}\kappa^2
-\frac1{32}\kappa^2s+\frac1{256}\kappa^2s^2
-\frac3{64}\kappa^4+\frac1{256}\kappa^4s.
\]

由

\[
\widehat p(k)
=
-\frac{k_i k_j}{|k|^2}\widehat{q_iq_j}(k)
\]

及各向同性 Gaussian 矩可得

\[
\int p\,\partial_zq^z\,dx
=
\frac{16\pi^{3/2}}{567\sqrt3}>0.
\tag{3.3}
\]

Euler 方程给

\[
\dot E_z(q)
=
2\int p\,\partial_zq^z\,dx
=
\frac{32\pi^{3/2}}{567\sqrt3},
\]

所以

\[
\boxed{
\tau(q_1)
=
\frac{128\pi^{3/2}}{63\sqrt3}>0.
}
\tag{3.4}
\]

函数 \(\varrho\mapsto\tau(q_\varrho)\) 是实解析的：在 Fourier 侧它是 Gaussian 与 \(|k|^{-2}\) 乘积的绝对收敛参数积分，可在任意紧 \(\varrho\)-区间逐阶求导。因为 (3.4) 表明它不恒为零，其零集不能包含开区间。因此在 \(\sigma(q_\varrho)<0\) 的区间内也存在 \(\tau(q_\varrho)\ne0\) 的 \(\varrho\)。

最后对 stream function 乘轴正则、关于 \(z\) 偶的径向 cutoff，并令 cutoff 半径趋于无穷。所得紧支撑场在高阶 Sobolev 中趋于 \(q_\varrho\)；Riesz 压力映射与上述三次积分连续，所以 \(\sigma\) 与非零 \(\tau\) 的符号保持。由此得到两类紧支撑 reference packet：

\[
\sigma(q_+)>0,\quad \tau(q_+)\ne0;
\qquad
\sigma(q_-)<0,\quad \tau(q_-)\ne0.
\tag{3.5}
\]

再用 \(q\mapsto-q\) 可任意选择 \(\tau\) 的符号而不改变 \(\sigma\)。

## 4. Hessian 固定、三次响应发散的集中 packet

固定 \(d>0\)，取上述某个紧支撑奇场 \(q\)。对足够小 \(\varepsilon>0\)，定义位于 \(z=\pm d\) 的成对 packet

\[
Q_{a,\varepsilon,d}(x)
=
a\left[
q\!\left(\frac{x-de_z}{\varepsilon}\right)
+
q\!\left(\frac{x+de_z}{\varepsilon}\right)
\right].
\tag{4.1}
\]

因为 \(q\) 自身为奇场，(4.1) 仍关于原点奇对称；它保持轴对称无旋流与散度自由。两包及其他既有支撑可取为互不相交。

四阶 Newton 核在 \(\pm de_z\) 的展开给

\[
\mathcal H(Q_{a,\varepsilon,d})
=
\frac{2a^2\varepsilon^3}{4\pi d^5}
\left[
\sigma(q)+O\!\left(\frac\varepsilon d\right)
\right].
\tag{4.2}
\]

Euler 自加速度在缩放下为 \(a^2\varepsilon^{-1}\mathcal E(q)\)，所以

\[
\mathcal J(Q_{a,\varepsilon,d})
=
\frac{2a^3\varepsilon^2}{4\pi d^5}
\left[
\tau(q)+O\!\left(\frac\varepsilon d\right)
\right]
+o(a^3\varepsilon^2d^{-5}).
\tag{4.3}
\]

最后一项包含两远包之间的压力耦合；因固定正分离，它低于单包自响应。

给定任意非零目标 \(e\)，选择 \(\operatorname{sign}\sigma(q)=\operatorname{sign}e\)。对充分小 \(\varepsilon\)，可唯一选取正振幅 \(a_\varepsilon\) 使

\[
\mathcal H(Q_{a_\varepsilon,\varepsilon,d})=e.
\tag{4.4}
\]

由 (4.2)，

\[
a_\varepsilon
\asymp
|e|^{1/2}d^{5/2}\varepsilon^{-3/2}.
\tag{4.5}
\]

代入 (4.3) 得

\[
\boxed{
|\mathcal J(Q_{a_\varepsilon,\varepsilon,d})|
\asymp
|e|^{3/2}d^{5/2}\varepsilon^{-5/2}
\longrightarrow\infty.
}
\tag{4.6}
\]

其符号由 reference packet 的整体反号控制。另一方面

\[
\|Q_{a_\varepsilon,\varepsilon,d}\|_2^2
\asymp |e|d^5,
\tag{4.7}
\]

与 v0.23 的 \(D^5\) 能量税一致；但对 \(m\ge1\)，

\[
\|\nabla^mQ_{a_\varepsilon,\varepsilon,d}\|_2^2
\asymp
|e|d^5\varepsilon^{-2m},
\qquad
\|\nabla Q_{a_\varepsilon,\varepsilon,d}\|_\infty
\asymp
|e|^{1/2}d^{5/2}\varepsilon^{-5/2}.
\tag{4.8}
\]

(4.8) 是本构造的代价，不是对所有可能补偿器的必要下界。

## 5. 常 Hessian 圆周与介值补偿

先设 baseline 的点缺陷标量 \(e\ne0\)，即

\[
-A^2-P_{V_0}(0)
=
e\,\operatorname{diag}\left(-\frac12,-\frac12,1\right).
\tag{5.1}
\]

在两个不同远场距离／壳层上构造互不相交的 packet \(Q_{1,\varepsilon}\)、\(Q_2\)，并分别调整振幅使

\[
\mathcal H(Q_{1,\varepsilon})
=
\mathcal H(Q_2)
=e.
\tag{5.2}
\]

所有 velocity supports 与 \(V_0\) 及彼此均有正距离。定义

\[
W_\theta
=
\cos\theta\,Q_{1,\varepsilon}
+
\sin\theta\,Q_2,
\qquad 0\le\theta\le\pi.
\tag{5.3}
\]

由于支撑不交，二次压力源没有交叉项，故

\[
\mathcal H(W_\theta)
=
\cos^2\theta\,e+
\sin^2\theta\,e
=e
\tag{5.4}
\]

对所有 \(\theta\) 精确成立。于是

\[
P_{V_0+W_\theta}(0)=-A^2
\tag{5.5}
\]

沿整个圆周保持。

令

\[
F_\varepsilon(\theta)
=
\partial_{zz}\dot p_{V_0+W_\theta}(0).
\]

这是 \(\theta\) 的连续函数。端点分别是 \(V_0+Q_{1,\varepsilon}\) 与 \(V_0-Q_{1,\varepsilon}\)。其共同偶部由 baseline 自响应和 baseline–packet 压力耦合组成。由于 packet 的总二次 stress 在 (4.4) 下为 \(O(1)\)，且支撑保持固定正分离，该偶部关于 \(\varepsilon\) 一致有界。端点的奇部则为

\[
\pm\mathcal J(Q_{1,\varepsilon})+O(\varepsilon^{3/2}),
\]

其中误差来自 packet 与 baseline 加速度的交叉配对。由 (4.6)，充分小的 \(\varepsilon\) 使

\[
F_\varepsilon(0)F_\varepsilon(\pi)<0.
\tag{5.6}
\]

介值定理给出某个 \(\theta_\varepsilon\in(0,\pi)\)，满足

\[
F_\varepsilon(\theta_\varepsilon)=0.
\tag{5.7}
\]

取 \(w=W_{\theta_\varepsilon}\)。因为整个场轴对称，\(\dot P(0)\) 的横向两个特征值相同；又因 (5.5) 给 \(\dot M(0)=0\)，压力 Poisson 方程给

\[
\operatorname{tr}\dot P(0)
=
-2\operatorname{tr}(M(0)\dot M(0))
=0.
\]

所以 (5.7) 的轴向分量为零即推出

\[
\dot P(0)=0.
\]

## 6. 零点缺陷情形

若 (5.1) 中 \(e=0\) 且 baseline 已满足 \(\dot P_{V_0}(0)=0\)，取 \(w=0\) 即可。

若 \(e=0\) 但 \(\dot P_{V_0}(0)\ne0\)，先在一个独立远场壳层加入任意固定 packet \(R\)，使

\[
\mathcal H(R)=h\ne0.
\]

把 \(V_0+R\) 作为新的 baseline；它的点缺陷变为 \(-h\ne0\)。再应用第5节，以另两个远场壳层构造 Hessian 为 \(-h\) 的常 Hessian 圆周。最终总 Hessian 恢复为原目标，介值论证同时消去首时间导数。因此 (1.1) 对任意原 baseline 都成立，而不是只覆盖非零初始缺陷。

## 7. 支付范围与不能升级之处

本轮 scoped 支付

\[
\boxed{
\textbf{XI-PRESSURE-HESSIAN-FIRST-TIME-JET-REACHABILITY-01}.
}
\]

精确含义是：在奇对称、轴对称无旋流、紧支撑、核心 affine jet 与远场支撑分离的类中，\(P(0)=-A^2\) 与 \(\dot P(0)=0\) 可以同时实现。它是存在性与 rank/sign 审计，不是统一预算定理。

同时记录

\[
\boxed{
\textbf{XI-FIRST-TIME-JET-CONCENTRATION-MECHANISM-01}.
}
\]

本证明保持 \(L^2\) 能量为 \(D^5\) 量级，却依赖 \(\varepsilon^{-5/2}\) 的三次响应和发散的高阶范数。只说明这一构造没有 uniform-norm 输出；不证明所有首时间 jet 补偿都必须集中。

仍未支付：

1. 在固定 Lipschitz／高 Sobolev 预算下的同时补偿；
2. 两个有限 source/receiver cell 上的统一 affine jet；
3. \(0\le t\le T_m\) 的 finite-strain Euler persistence；
4. 小黏性真实 NS 转移与 fixed-ratio 双初空 separator；
5. source-row coherence、near-column incidence、carrier leakage；
6. same-parent cofinal demand、AH first-hit、Hall growth、Gate P 或 BRK 根义务。

尤其不能从有限个时间 jet 推出正时间控制。本轮符号改变 family 的控制 packet 满足 \(\|\nabla Q_\varepsilon\|_\infty\to\infty\)，而介值选出的根没有获得任何独立 uniform-norm 估计；除非某个非集中圆周点本来就已补偿，标准局部存在估计给出的可控时间窗反而随集中收缩。继续逐阶匹配更高 jet 可能只是在累积不可消费的高频成本。

## 8. 下一删除测试

下一唯一目标改为

\[
\textbf{XI-UNIFORM-NORM-COMPENSATED-EULER-CORE-01}.
\]

有界成功测试：在保持核心 \(Ax\)、点 Hessian 和首时间 Hessian 补偿时，获得一个与目标应变时段相容的统一控制，例如

\[
T_m\|\nabla V\|_\infty\le C_m
\]

及足以给出统一 Euler 局部存在／稳定性的高阶范数；随后才检查两个 cell 上的

\[
\sup_{0\le t\le T_m}\|\nabla V(t)-A\|\le\varepsilon_*.
\]

若任何补偿都被迫承担与本轮相同的尺度集中，可尝试证明真正的 norm-cost lower bound；若能找到不集中的有限参数 family，则直接进入 finite-strain persistence。只增加第三、第四个点态时间 jet 而没有统一时间预算，不算父目标推进。

## 9. 有界文献核对、BRK 与证据边界

本轮只做了与承重结论直接相关的有限检索，不作首创性认证：

- *Dynamics of the Jacobian matrices arising in three-dimensional Euler equations: application of Riccati theory*（Proc. R. Soc. A 466 (2010), DOI: https://doi.org/10.1098/rspa.2009.0477）在假设 pressure Hessian 具有时间对称性后推导速度梯度的 Taylor 约束；它说明时间 jet 链是已知的重要对象，但检索到的摘要没有提供本文这种远场 compact corrector 的同时可达性。
- Egamberganov–Yao, *Growth estimates for axisymmetric Euler equations without swirl*（arXiv:2512.13456，https://arxiv.org/abs/2512.13456）回顾并使用光滑轴对称无旋 Euler 的全局适定框架，同时研究长期增长。本文每个固定 smooth datum 的存在性与该框架相容；当前缺口是集中 family 上与 \(T_m\) 相容的统一 norm 控制，不是单个初值是否存在光滑 Euler 演化。

未逐篇核查全部 pressure-Hessian、restricted-Euler、compact Euler flow 或 axisymmetric growth 文献，故本工件不声称新颖性已经确定。

本轮开始时实际核对的同日最近在线状态仍为：research `NS_INTERACTION_DEV_V01`，contract `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`，head `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；scope 仍为 normalized periodic smooth instantaneous fields，consumers、payments、verified results 为空，五项根义务未单独认证。写作中间两次刷新连接曾返回 429；合并后再次刷新成功，确认上述 contract/head、空 consumers/payments/verified results 与五项开放根义务均未变化。

该生产契约不覆盖本文的全空间 finite-energy Euler 初值、远场 packet、真实时间 jet 或 infinite history。本文因此是 scoped 手工解析结果，不是 BRK debt migration、formal certificate 或同父 NS 历史结论。

