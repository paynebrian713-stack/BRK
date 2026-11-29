# Ξ v0.33 近轴高斯首达间隙的子午通量界

2026-11-29（Asia/Shanghai）。NS-01，推导基准 main 482494c0ceb70cdae1a8515fa80c173cf89e16f5。直接依赖为 [Ξ v0.32 的实际高斯间隙](xi-v032-mesoscopic-swirl-gaussian-transfer-20261129.md)、[Ξ v0.30 的同源接收球](xi-v030-regular-collar-source-local-work-20261129.md)、[Ξ v0.14 的移动锚恒等式](ah-first-hit-physical-pullback-source-only-no-go-20261129.md) 和 [NS-144 的实际无旋流 Hodge 恢复](../radial-stretch/NS-144-conservative-vorticity-hardy-20261128.md)。

本轮把总子午涡量按径向轴管切开。内管凭方位向量的圆周零均值获得半径增益，外管恢复出的速度在管内无旋，其动能与对应压力组成调和量。两项合用，真实首达间隙的整个子午输运／压力通量至多是 \(C_\kappa(1+\sqrt{r_{\max}/R})D\)。因此在 AH 原剩余分支的 \(\delta,D\to0\) 下，锚点若始终在热半径量级的近轴区，整个固定间隙趋于由实际锚点工作承担。固定近轴锚不能产生这种 good-D 间隙。

## 1. 保留的实际对象

沿 v0.32 取黏性一。全空间无外力、有限物理能量的真实轴对称带旋流 NS 解在所取前缀正规，初始环量上界 \(\Gamma_*=\sup|r u^\theta(0)|<\infty\)。写 \(u=b+f e_\theta\)，\(b=u^r e_r+u^z e_z\)。物理范数均用 \(dx\)。若 \(v\) 是散度自由向量场，记
\[
\pi_v=\mathcal R_i\mathcal R_j(v_i v_j),\qquad H_v=|v|^2+2\pi_v .
\]
\(\pi_v\) 是该应力的规范化压力。下面对分割后的 \(v\) 只用这个椭圆定义。轴对称 Biot–Savart 的背景见 [Gallay–Šverák，§2](https://arxiv.org/abs/1510.01036)。

保留同一真实固定阈值首达 \(\lambda<\kappa\)、中心时间 \(t_c\)、\(C^1\) 物理锚 \(x(\tau)\) 和三维热核 \(K_\tau(y)=G_\tau(x(\tau)-y)\)。各场取 \(t=t_c-\tau\)。使用 v0.32 的量
\[
\begin{gathered}
\Phi(\tau)=\tau\int K_\tau |u|^2dy,\qquad
\Phi(\tau)\le\kappa\quad(\tau_\lambda\le\tau\le\tau_\kappa),\\
R=\sqrt{\tau_\kappa},\quad
\delta=(\tau_\kappa-\tau_\lambda)/R^2\le1/2,\quad
I=[t_c-\tau_\kappa,t_c-\tau_\lambda],\\
D=R^{-1}\int_I\|\nabla u\|_2^2dt,\qquad
r_{\max}=\sup_{\tau_\lambda\le\tau\le\tau_\kappa}r(x(\tau)).
\end{gathered}
\tag{1.1}
\]
所以 \(\tau\asymp R^2\) 于整个间隙。待估计的子午项和实际锚点项仍是
\[
\mathcal B=-\int_{\tau_\lambda}^{\tau_\kappa}\tau\int\nabla_yK_\tau\cdot b H_b\,dy\,d\tau,\qquad
\mathcal A=\int_{\tau_\lambda}^{\tau_\kappa}\tau\,\dot x\cdot\nabla_x(P_\tau|u|^2)(x(\tau))\,d\tau .
\tag{1.2}
\]

## 2. 内管涡量的半径增益

在任一正规切片取实际方位涡量 \(g=\nabla\times b=\omega^\theta e_\theta\)。对任意 \(h>0\)，分割
\[
g_<=1_{\{r<h\}}g,\qquad g_>=g-g_<,\qquad
b_< =\nabla\times(-\Delta)^{-1}g_<,\qquad b_>=b-b_< .
\]
\(g_<,g_>\) 在分布意义下散度为零：对标量测试函数，方位积分是整周期 \(\partial_\theta\) 的积分。径向分割可用指标函数，轴端无需额外项。以下对 \(g_<\) 的估计也适用于沿角向不变、取值在 \([0,1]\) 的任意空间权所保留的实际轴管方位涡量。

对一般光滑紧支撑向量测试 \(\psi\)，用固定 Cartesian 分量对 \(\theta\) 取平均 \(\overline\psi(r,z)\)。因 \(g_<\) 的向量圆周均值为零，圆周 Poincaré 给
\[
\begin{split}
|\langle g_<,\psi\rangle|
&=|\langle r g_<,(\psi-\overline\psi)/r\rangle|\\
&\le \|r g_<\|_2\|r^{-1}\partial_\theta\psi\|_2
\le h\|g_<\|_2\|\nabla\psi\|_2.
\end{split}
\tag{2.1}
\]
因此 \(\|g_<\|_{\dot H^{-1}}\le h\|g_<\|_2\)。以 Fourier Hodge 恢复及 Sobolev 插值，记本切片 \(A_0=\|\nabla u\|_2\)，得到
\[
\|b_<\|_2\le h\|g_<\|_2,\quad
\|\nabla b_<\|_2=\|g_<\|_2,\quad
\|b_<\|_3\le C h^{1/2}A_0,\qquad
\|b\|_6+\|b_>\|_6\le C A_0 .
\tag{2.2}
\]
\(b_>\) 是 \(g_>\) 的同一有限能量 Hodge 恢复，由散度、旋度和有限能量分支唯一性得到。应力差的精确两项为
\(b\otimes b-b_>\otimes b_>=b_<\otimes b+b_>\otimes b_<\)。
所以由 Riesz 的 \(L^2\) 界，
\[
\|H_b-H_{b_>}\|_2\le C h^{1/2}A_0^2 .
\tag{2.3}
\]

对同一实际 \(b\) 作输运配对，仍由 \(\|\sqrt K b\|_2\le\sqrt{\kappa/\tau}\)、\(\|\nabla K/\sqrt K\|_\infty\lesssim R^{-5/2}\)，有
\[
\int_{\tau_\lambda}^{\tau_\kappa}\tau\int
       |\nabla K\cdot b|\,|H_b-H_{b_>}|\,dy\,d\tau
\le C_\kappa\sqrt{h/R}\,D .
\tag{2.4}
\]
取 \(h=\varepsilon R\) 时，该界覆盖内管涡量恢复出的二次自应力和与外管速度的混合应力，含它们的非局部压力。输运场保持原实际 \(b\)。这一步在原父解逐切片分割，使用的物理预算是总涡量的预算。

## 3. 外管的调和动能—压力组合

现在取 \(h=r_{\max}+4R\)，于是对每个锚点 \(x=x(\tau)\)，\(B_{3R}(x)\subset\{r<h\}\)。\(b_>\) 在这一区域散度、旋度均零，因而平滑无旋。规范化压力的 Poisson 式给
\[
\Delta\pi_{b_>}=-\partial_i\partial_j((b_>)_i(b_>)_j)=-|\nabla b_>|^2
\quad\text{于 }\{r<h\},
\]
因为 \(\nabla b_>\) 对称且 \(\operatorname{div}b_>=0\)。又 \(\Delta |b_>|^2=2|\nabla b_>|^2\)，从而
\[
\Delta H_{b_>}=0\quad\text{于 }\{r<h\},\qquad
\|H_{b_>}\|_3\le C\|b_>\|_6^2\le C A_0^2 .
\tag{3.1}
\]
第二式使用整个实际应力给的 Riesz \(L^3\) 界，后续内点估计从这个全空间界取预算。调和内估计给
\[
|H_{b_>}(x)|\le C R^{-1} A_0^2,\qquad
\sup_{B_R(x)}|\nabla H_{b_>}|\le C R^{-2}A_0^2.
\tag{3.2}
\]
指数可由单位球均值及梯度界在 \(B_{2R}(x)\) 直接缩放得到。

由于实际 \(\operatorname{div}b=0\)，\(\int\nabla_yK_\tau\cdot b=0\)，因此可在这一切片的有符号配对中减去 \(H_{b_>}(x)\)。在 \(B_R(x)\) 上，用 (3.2) 的梯度界乘 \(|y-x|\)。在球外，用 (3.1) 和 (3.2) 分别估计 \(H_{b_>}(y)\) 和减去的常数。所用三维热核范数为
\[
\||y-x|\nabla K/\sqrt K\|_2\lesssim1,\qquad
\|\nabla K/\sqrt K\|_6\lesssim R^{-2},\qquad
\|\nabla K/\sqrt K\|_2\lesssim R^{-1}.
\tag{3.3}
\]
因此内球为 \(C_\kappa R\cdot R^{-2}A_0^2\)，球外原值为 \(C_\kappa R\cdot R^{-2}A_0^2\)，球外常数为 \(C_\kappa R\cdot R^{-1}\cdot R^{-1}A_0^2\)。这里共同因子 \(C_\kappa R\) 来自 \(\tau\|\sqrt K b\|_2\)。三者均为 \(C_\kappa R^{-1}A_0^2\)。在时间积分并与 (2.4) 合用，
\[
\boxed{\ |\mathcal B|\le C_\kappa\big(1+\sqrt{r_{\max}/R}\big)D .\ }
\tag{3.4}
\]
外管步骤估计的是逐切片的有符号 Gaussian 通量。压强与动能组合、空间常数的相消都在同一物理锚下进行。

## 4. 原间隙的后果

v0.32 (3.3) 保留的线性、黏性、旋流输运及旋流压力余项与 (3.4) 合并，得到
\[
\boxed{
|\kappa-\lambda-\mathcal A|
\le C_\kappa\left[\delta+
             (1+\sqrt{r_{\max}/R})D+
             \Gamma_*\sqrt{\delta D}\right].
}
\tag{4.1}
\]
实际移动锚点的大小可独立核对。空间分部积分给
\[
|\tau\nabla_x(P_\tau|u|^2)(x)|\le 2\tau\|\sqrt K u\|_2\|\sqrt K\nabla u\|_2
\le C_\kappa R^{-1/2}\|\nabla u\|_2 .
\]
时间 Schwarz 因而给
\[
|\mathcal A|\le C_\kappa\sqrt D\,\|\dot x\|_{L^2([\tau_\lambda,\tau_\kappa])}.
\tag{4.2}
\]
所有项使用实际物理 \(\dot x\)。AH90 的残差输运参数仍按其原定义读取。恢复包 REC-AH-08G 的 AH88（341–357 行）回引的 AH85 输运作用有相同尺度结构。此次新增约束来自 (3.4) 对实际子午输运与压力的控制。

对同一父解的一列固定阈值间隙有如下后果。

- \(r_{\max}/R\) 有统一上界、\(\delta\to0\) 且 \(\mathcal A=o(1)\) 时，\(\liminf D>0\)。特别包括固定近轴锚。若这些间隙时间不交，有限父耗散给 \(\sum_j R_j<\infty\)。
- 原 AH good-D 有 \(D,\delta\to0\)。若 \(r_{\max}/R\) 有界，则 \(\mathcal A=\kappa-\lambda+o(1)\)，且 \(D\int|\dot x|^2d\tau\gtrsim_{\lambda,\kappa}1\)。
- 仍在 good-D 下，若 \(\mathcal A=o(1)\)，则必须 \(r_{\max}/R\gtrsim_{\lambda,\kappa}D^{-2}\) 最终成立。

因此 v0.32 的对齐情形中，原接收球以轴点为中心，且锚点始终距该中心 \(O(R)\)。在这个情形下，直接细轴管应力和外管的调和部分都已进入 \(O(D)\) 的真实子午通量界。保留原径向临界功的结论和两个时间段的区别。若下一步继续绑定实际 AH 记录，承重义务转成核对原选择器能否产生 (4.1)–(4.2) 所需的实际锚点工作，或是否必然在径向上离开原热球。这个约束不靠给轴管内的径向功重新换单位。

## 5. 证据与交接

以上为手工解析，复算了圆周 Poincaré 的物理权、Hodge 范数、调和分割与 Gaussian 指数，并和 v0.32 原间隙定义逐项对照。外部数学复核、形式核验及新颖性待查。结论的适用对象是在同一真实轴对称父解上的实际固定阈值高斯间隙。完整 AH 选择器的锚与场绑定、离轴逃逸、跨记录倒数和发散仍开放。

在线 BRK 实读 NS_INTERACTION_DEV_V01，契约 4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5，head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9。域为规范化周期瞬时场，当前无已验收结果与消费者。本稿解析条件和全空间实际历史仍依赖上述原始对象。
