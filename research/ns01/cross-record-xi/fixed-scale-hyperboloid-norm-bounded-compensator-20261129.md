# Ξ v0.25：固定尺度常 Hessian 双曲面与范数有界补偿

日期：2026-11-29（Asia/Shanghai）  
任务：NS-01 / XI-UNIFORM-NORM-COMPENSATED-EULER-CORE-01

scoped 结果：

- XI-FIXED-SCALE-CONSTANT-HESSIAN-HYPERBOLOID-01；
- XI-UNIFORM-NORM-COMPENSATED-EULER-CORE-01（fixed-baseline／compact-baseline qualitative scope）；
- XI-REMOTE-STEADY-CORRECTOR-PRESSURE-SILENCE-01。

直接来源：

- [Ξ v0.24 首时间 pressure-Hessian jet 补偿](pressure-hessian-first-time-jet-compensation-20261129.md)，main `2e8db513049189e9c9c5e464d1cde0db06c27e5f`；
- [Ξ v0.23 远场 pressure-Hessian 可达性与能量税](remote-pressure-hessian-reachability-energy-tax-20261129.md)，main `1b03773796bdecdcedbb9f5909816f140098b916`；
- 本轮开始时仓库 main `c3078e976098da89dbd9d1ec5b06ffe7a11fb3ad`。

证据状态：手工 Euler／Newton-potential／有限维拓扑论证；未 Lean、未独立同行复核、未做穷尽新颖性检索、未接入 BRK formal acceptance。本轮消除的是 v0.24 符号证明对“让 packet 内尺度趋零”的依赖，并给出固定 packet library 上的有限系数与范数界；它不证明这些界足够小，不证明两个有限 cell 在有限应变时段内保持 affine，也不支付真实 NS、AH、Gate P、Ξ 主桥或 BRK 根义务。

## 1. 结论

固定

\[
A=\operatorname{diag}(-\alpha,-\alpha,2\alpha),\qquad \alpha>0.
\]

设 \(V_0\in C_c^\infty(\mathbb R^3;\mathbb R^3)\) 光滑、紧支撑、散度自由、奇对称、轴对称无旋流，且

\[
V_0(x)=Ax
\qquad\text{于某个 }B_\rho.
\]

则可以先固定一个由有限个互不相交远场壳层组成的 packet library，再从其中的常 Hessian 双曲面上选取有限系数 \(c_*\)，得到同类 corrector \(w_*=w(c_*)\)，使

\[
V_*=V_0+w_*
\]

仍在 \(B_\rho\) 精确等于 \(Ax\)，并满足

\[
\boxed{
P_{V_*}(0)=-A^2,
\qquad
\dot P_{V_*}(0)=0.
}
\tag{1.1}
\]

与 v0.24 不同，最后的介值路径不再含 \(\varepsilon\downarrow0\) 的空间尺度。存在一个可由有限个三次型系数估计出的 \(T_*<\infty\)，使根可取在 \(|c_*|\lesssim T_*\) 的紧系数区间内。因此对每个整数 \(s\ge0\)，

\[
\|V_*\|_{H^s}+\|\nabla V_*\|_{L^\infty}
\le C_s(V_0,\mathcal Q,T_*)<\infty,
\tag{1.2}
\]

其中 \(\mathcal Q\) 是一次固定后的 packet library。若 baseline 取自一个支撑统一分离的紧族，则所有三次型系数、\(T_*\) 与 (1.2) 可统一选择。

所得初值属于光滑轴对称无旋流类；该类的经典 Euler 解全局光滑。因此任意固定

\[
T_m=\frac{\log m}{2\alpha}<\infty
\]

都落在 Euler 存在区间内，每个固定 \(T_m\) 上的高阶范数也是有限的。这里“范数有界”是 fixed-baseline／compact-baseline 的定性、一致有限结论，不是预先给定的小常数预算，也不对 \(m\to\infty\)、任意 baseline 或物理大核半径给统一常数。

真正剩余的墙因此不再是“这个补偿器是否存在到 \(T_m\)”；而是

\[
\sup_{0\le t\le T_m}
\|\nabla V_*(t)-A\|
\]

是否足够小。全局光滑性与有限范数不蕴含 finite-strain persistence。

## 2. 二次与三次泛函

对支撑远离原点的场 \(q\)，沿用 v0.24 的轴向标量

\[
\mathcal H(q)=\partial_{zz}p_q(0),
\qquad
\mathcal J(q)=\partial_{zz}\dot p_q(0).
\tag{2.1}
\]

\(\mathcal H\) 是偶二次型，\(\mathcal J\) 是奇三次型。更一般地，对任意光滑初值 \(u\)，定义

\[
\mathcal J(u):=\partial_{zz}\dot p_u(0),
\qquad
\mathcal E(u)=-u\cdot\nabla u-\nabla p_u.
\tag{2.2}
\]

压力的 Calderón–Zygmund 表示表明 \(u\mapsto\mathcal J(u)\) 是连续齐次三次多项式；若把 (2.2) 写成 Newton 核积分，对穿过原点的场须按通常的主值与局部项解释。本文后续只对远场 packets 使用无奇性的普通核积分。该三次多项式可由一个连续对称三线性型 \(\mathfrak C\) 极化：

\[
\mathcal J(u)=\mathfrak C(u,u,u).
\tag{2.3}
\]

若 \(q_1,\ldots,q_N\) 的 velocity supports 彼此有正距离，并与 \(V_0\) 分离，则 pointwise 交叉 stress 为零，故

\[
\mathcal H\!\left(V_0+\sum_a c_aq_a\right)
=\mathcal H(V_0)+\sum_a c_a^2\mathcal H(q_a)
\tag{2.4}
\]

精确成立。三次泛函不具这种完全可加性，因为各 packet 的压力在别的支撑上不为零；但它在系数 \(c_a\) 中仍是一个精确三次多项式。

## 3. 固定一个非退化的 null 三次方向

v0.24 已给两种紧支撑 packet，具有

\[
\mathcal H(q_+)>0,\quad \mathcal J(q_+)\ne0;
\qquad
\mathcal H(q_-)<0,\quad \mathcal J(q_-)\ne0.
\tag{3.1}
\]

需要一个二次响应为零、三次响应非零的固定方向。仅由 (3.1) 不能形式上排除三次型在某个二次 null cone 上退化；这里用 v0.24 的集中估计只做一次 seed 选择，而不把集中参数留在最终介值路径里。

取一个已归一化为

\[
\mathcal H(q_\varepsilon)=1
\]

的正响应小 packet，并在另一个固定壳层取

\[
\mathcal H(r)=-1.
\]

二者支撑分离。v0.24 给

\[
\mathcal J(q_\varepsilon)
=c_0\varepsilon^{-5/2}+o(\varepsilon^{-5/2}),
\qquad c_0\ne0,
\tag{3.2}
\]

以及

\[
\|q_\varepsilon\|_1=O(\varepsilon^{3/2}),
\qquad
\|q_\varepsilon\|_2^2=O(1).
\tag{3.3}
\]

由于支撑不交，

\[
\mathcal E(q_\varepsilon+r)
=\mathcal E(q_\varepsilon)+\mathcal E(r)
\]

精确成立。因此

\[
\begin{aligned}
\mathcal J(q_\varepsilon+r)
={}&\mathcal J(q_\varepsilon)+\mathcal J(r)\\
&+2\int K_{ij}
\big(q_{\varepsilon,i}\mathcal E_j(r)
+r_i\mathcal E_j(q_\varepsilon)\big),
\end{aligned}
\tag{3.4}
\]

其中 \(K_{ij}=\partial_{zzij}\Phi(-\cdot)\)。在 \(q_\varepsilon\) 的支撑上，\(\mathcal E(r)=-\nabla p_r\) 光滑一致有界，第一交叉项由 (3.3) 为 \(O(\varepsilon^{3/2})\)。在 \(r\) 的支撑上，\(\mathcal E(q_\varepsilon)=-\nabla p_{q_\varepsilon}\)；两支撑有固定正距离，而 \(q_\varepsilon\otimes q_\varepsilon\) 的 \(L^1\) 质量由 (3.3) 一致有界，所以第二交叉项为 \(O(1)\)。故

\[
\mathcal J(q_\varepsilon+r)
=c_0\varepsilon^{-5/2}+O(1).
\tag{3.5}
\]

取一次充分小但固定的 \(\varepsilon=\varepsilon_0>0\)，并从此把

\[
q_1:=q_{\varepsilon_0},
\qquad
q_3:=r,
\qquad
v:=q_1+q_3
\]

看成固定光滑场。于是

\[
\boxed{
\mathcal H(v)=0,
\qquad
\beta:=\mathcal J(v)\ne0.
}
\tag{3.6}
\]

这里 \(q_1\) 的范数可能很大，但它已经固定；后续没有任何 \(\varepsilon\to0\) 的根序列。

对目标 Hessian 符号为负的情形，交换正负 packet 的角色即得相同结论。

## 4. 常 Hessian 双曲面

先设 baseline 的轴向 Hessian 缺陷

\[
e:=\partial_{zz}\big(-A^2-P_{V_0}(0)\big)
\ne0,
\qquad s:=\operatorname{sign}e,
\qquad E:=|e|.
\tag{4.1}
\]

在三个互不相交壳层选择固定 packets \(q_1,q_2,q_3\)，归一化为

\[
\mathcal H(q_1)=\mathcal H(q_2)=s,
\qquad
\mathcal H(q_3)=-s,
\tag{4.2}
\]

并按第3节保证

\[
\mathcal J(q_1+q_3)=\beta\ne0.
\tag{4.3}
\]

取光滑函数 \(\theta:\mathbb R\to[0,\pi]\)，使

\[
\theta(t)=\pi\quad(t\le-1),
\qquad
\theta(t)=0\quad(t\ge1).
\]

定义

\[
\begin{aligned}
c_1(t)&=\sqrt{E+t^2}\cos\theta(t),\\
c_2(t)&=\sqrt{E+t^2}\sin\theta(t),\\
c_3(t)&=t,
\end{aligned}
\qquad
W_t=\sum_{a=1}^3c_a(t)q_a.
\tag{4.4}
\]

由 (2.4) 与 (4.2)，

\[
\mathcal H(W_t)
=s\big(c_1(t)^2+c_2(t)^2-c_3(t)^2\big)
=sE=e
\tag{4.5}
\]

对所有 \(t\in\mathbb R\) 精确成立。这是 signature \((2,1)\) 二次型的单叶双曲面；中间的 \(q_2\) 方向使路径能在不离开同一个 Hessian level 的情况下，把一个 null direction 连接到它的反方向。

在两端，

\[
W_t=t(q_1+q_3)+O(t^{-1})
\qquad(t\to+\infty),
\tag{4.6}
\]

而

\[
W_t=-|t|(q_1+q_3)+O(|t|^{-1})
\qquad(t\to-\infty).
\tag{4.7}
\]

## 5. 三次端点反号与有限系数根

令

\[
F_{V_0}(t)
:=\partial_{zz}\dot p_{V_0+W_t}(0)
=\mathcal J(V_0+W_t).
\tag{5.1}
\]

由 (2.3)，

\[
F_{V_0}(t)
=\mathfrak C(W_t,W_t,W_t)
+3\mathfrak C(V_0,W_t,W_t)
+3\mathfrak C(V_0,V_0,W_t)
+\mathcal J(V_0).
\tag{5.2}
\]

结合 (3.6)、(4.6)–(4.7)，得到

\[
F_{V_0}(t)
=\operatorname{sign}(t)\,|t|^3\beta
+O_{V_0,\mathcal Q,E}(t^2)
\qquad(|t|\to\infty).
\tag{5.3}
\]

故存在有限常数 \(C_*\)，使 \(|t|\ge1\) 时

\[
\left|
F_{V_0}(t)
-\operatorname{sign}(t)|t|^3\beta
\right|
\le C_*(1+t^2).
\tag{5.4}
\]

例如取

\[
T_*
\ge
1+\frac{4C_*}{|\beta|},
\tag{5.5}
\]

即可保证 \(F_{V_0}(T_*)F_{V_0}(-T_*)<0\)。连续性给某个

\[
t_*\in[-T_*,T_*]
\]

满足

\[
F_{V_0}(t_*)=0.
\tag{5.6}
\]

取 \(w_*=W_{t_*}\)。由 (4.5)，总场的 pressure Hessian 沿整条路径已固定为目标；(5.6) 消去轴向首时间 Hessian。轴对称使 \(\dot P(0)\) 的两个横向特征值相同，而

\[
\operatorname{tr}\dot P(0)
=-2\operatorname{tr}(M(0)\dot M(0))
=0
\]

因为 Hessian 补偿已给 \(\dot M(0)=0\)。所以 (5.6) 推出完整矩阵

\[
\dot P(0)=0.
\]

若原缺陷 \(e=0\)，且 baseline 的首时间 Hessian 已为零，则不必补偿。若 \(e=0\) 但首时间 Hessian 非零，先在第四个壳层加一个固定非零 Hessian packet \(R\)，把新的缺陷移到 \(-\mathcal H(R)\ne0\)，再用上述三包双曲面精确补回。所有支撑仍可互不相交。

## 6. 范数界与 compact-baseline 一致性

由 \(|t_*|\le T_*\) 及 (4.4)，

\[
|c_1(t_*)|+|c_2(t_*)|+|c_3(t_*)|
\le
(\sqrt2+1)\sqrt{E+T_*^2}.
\tag{6.1}
\]

所以对每个 \(s\ge0\)，

\[
\|w_*\|_{H^s}
\le
(\sqrt2+1)\sqrt{E+T_*^2}
\max_a\|q_a\|_{H^s},
\tag{6.2}
\]

并有同型的 \(C^k\) 与 Lipschitz 界。

更一般地，设 \(V_0\) 取自一个在足够高 Sobolev 拓扑中紧的 family，所有支撑位于同一固定集合并与 packet library 保持统一正距离，且核心 \(A\) 与目标缺陷有统一界。三线性型 \(\mathfrak C\) 在该紧集上连续，所以 (5.4) 的 \(C_*\) 可统一选取；有限的正／负／零缺陷 library 给统一 \(\beta\ne0\)。于是 \(T_*\) 与 (6.2) 也可统一选择。

这正是 v0.24 缺少的参数紧性：符号反转来自固定二次 level 上的系数无界端，而实际根被 (5.5) 截回一个紧区间；不需要让 packet 内尺度随根序列继续缩小。

但 (6.2) 没有“小”字。\(q_1\) 是一次固定的高响应 seed，\(T_*\) 也可能很大；正负 Hessian 的大项在 (4.5) 中相消时，能量和高阶范数不会相消。因此本轮没有证明任何预设的最优预算，也没有证明

\[
\sup_{0\le t\le T_m}
\|\nabla V_*(t)-A\|
\le\varepsilon_*.
\tag{6.3}
\]

## 7. Euler 存在时间已经不是本路线的阻塞

\(V_*\) 是光滑、紧支撑、轴对称无旋流初值。经典 global well-posedness 给唯一全局光滑 Euler 解；对每个有限 \(T\) 与每个固定 \(s\)，

\[
\sup_{0\le t\le T}\|V_*(t)\|_{H^s}<\infty.
\tag{7.1}
\]

故对任意固定 \(m>1\)，\(T_m=(\log m)/(2\alpha)\) 不会超出 Euler 寿命。若只要求“有一个与 \(T_m\) 相容的有限 norm／existence budget”，本轮在 fixed-baseline 或 compact-baseline scope 内已经给出。

但 (7.1) 只说明解存在且光滑，不说明原点或两个 cell 的 strain 保持接近 \(A\)。轴对称无旋流解甚至可以有显著的长期涡量增长；global regularity 不能替代 (6.3)。因此后续不应再把“局部存在时间”与“finite-strain persistence”混为一项债。

## 8. 定常捷径的两个阻断

一种自然设想是把 affine 核嵌入紧支撑定常 Euler 场，从而自动得到 (6.3)。当前对称类中有两个独立阻断。

### 8.1 远场紧支撑定常 corrector 对核心 pressure-silent

若 \(q\in C_c^\infty(\mathbb R^3)\) 本身是定常 Euler 场，

\[
(q\cdot\nabla)q+\nabla p_q=0.
\]

在 \(\operatorname{supp}q\) 外有 \(q=0\)，故 \(\nabla p_q=0\)。所以 \(p_q\) 在补集的每个连通分支上分别为常数；包含无穷远的分支可由 \(p_q\to0\) 归一化为零。若原点与 \(q\) 支撑分离，则原点有一个完全位于补集内的邻域，因而

\[
\nabla^k p_q(0)=0
\qquad(k\ge1),
\tag{8.1}
\]

特别是

\[
\mathcal H(q)=0.
\tag{8.2}
\]

所以 Gavrilov 型远场紧支撑定常环即使存在，也不能作为 v0.23–v0.25 所需的非零 pressure-Hessian corrector。

### 8.2 整个 compact axisymmetric no-swirl 场不能非平凡定常

Jiu–Xin 的 Liouville 型结果排除有限能量、远场趋于常数的非平凡 \(C^1\) 定常轴对称无旋流；Constantin–La–Vicol 也在 Grad–Shafranov 综述中明确指出，紧支撑定常轴对称 Euler 若 swirl 为零则必须消失。我们的目标场在核心等于非零 \(Ax\)，所以不可能在保持当前 axisymmetric no-swirl、finite-energy、compact-support 假设的同时成为全局定常场。

带 swirl 的 compact steady Euler 流确实存在，但改用它们会离开当前无旋流类，失去本轮所用的全局正则与矩阵降维；而由 (8.1)，单独放在远场的定常环仍不能提供所需 Hessian。故“加一个远场 steady ring”不是当前 finite-strain 债的捷径。

本轮 scoped 支付

\[
\boxed{
\textbf{XI-REMOTE-STEADY-CORRECTOR-PRESSURE-SILENCE-01}.
}
\]

它不排除某种整体非定常场在有限时间内近似稳态，也不排除放弃当前对称类后的全新构造。

## 9. 支付范围

本轮解析支付

\[
\boxed{
\textbf{XI-FIXED-SCALE-CONSTANT-HESSIAN-HYPERBOLOID-01}.
}
\]

精确含义是：两个同号、一个异号的固定远场 packet 把 Hessian level 变成 signature \((2,1)\) 的连通双曲面；若其 null direction 的三次响应非零，则该双曲面上的两端给任意 baseline 首时间 Hessian 的反号支配，从而在有限系数处得到根。

同时在 fixed-baseline／compact-baseline qualitative scope 内支付

\[
\boxed{
\textbf{XI-UNIFORM-NORM-COMPENSATED-EULER-CORE-01}.
}
\]

这里的“uniform”只指：固定 packet library 后，根位于事先有限的系数区间；compact baseline family 上可统一选取该区间和初始 Sobolev／Lipschitz 界，并且 axisymmetric no-swirl Euler 覆盖任意固定 \(T_m\)。它不含：

1. 预定的小 Lipschitz 常数；
2. 对 \(m\to\infty\)、大核半径或任意 baseline 的统一界；
3. \([0,T_m]\) 上靠近 affine strain 的估计；
4. two-cell、viscous NS 或 fixed-ratio 双初空 separator；
5. same-parent first-singular、AH、Gate P、Ξ 或 BRK 根义务。

## 10. 下一删除测试

下一唯一目标改为

\[
\textbf{XI-FINITE-STRAIN-EULER-CORE-PERSISTENCE-01}.
\]

先固定 \(m=2\)，对本轮的固定 packet library 与常 Hessian 双曲面，直接研究真实 Euler flow 的有限时间 functional，而不再堆点态时间 jet。成功测试可取：存在补偿根使某个固定核心球满足

\[
\sup_{0\le t\le T_2}
\|\nabla V(t)-A\|_{L^\infty(B_{\rho_*})}
\le\eta_*\alpha,
\qquad
T_2=\frac{\log2}{2\alpha},
\tag{10.1}
\]

其中 \(\eta_*\) 必须由 v0.20 的三区 Hodge margin 反向确定，不能临时选择。

若 (10.1) 不能在该有限维 family 上取得，失败信息应是：对所有 Hessian／首时间 Hessian 补偿根，有限应变偏差有一个正下界，或为了降低偏差必须让范数／能量超出哪一明确预算。仅再令 \(P^{(2)}(0),P^{(3)}(0)\) 等于零而没有 (10.1) 的 remainder 控制，不算推进。

## 11. 文献、BRK 与边界

本轮有界文献核对：

- Jiu–Xin, *Smooth Approximations and Exact Solutions of the 3D Steady Axisymmetric Euler Equations*, Commun. Math. Phys. 287 (2009), DOI: https://doi.org/10.1007/s00220-008-0687-y；用于当前无旋流有限能量定常路线的 Liouville 边界。
- Constantin–La–Vicol, *Remarks on a paper by Gavrilov...*, GAFA 29 (2019), arXiv: https://arxiv.org/abs/1903.11699，DOI: https://doi.org/10.1007/s00039-019-00516-1；其 Grad–Shafranov 讨论明确区分无旋流的消失结论与带 swirl 的 compact steady 构造。
- Egamberganov–Yao, *Growth estimates for axisymmetric Euler equations without swirl*, https://arxiv.org/abs/2512.13456；其引言回顾光滑无旋流类的经典 global well-posedness，并强调 global smoothness 仍允许显著增长。

未核查全部 steady-extension、Euler controllability 或 finite-strain 文献，故不作首创性声明。

本轮重新读取在线 BRK：research `NS_INTERACTION_DEV_V01`，contract `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`，head `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；scope 仍为 normalized periodic smooth instantaneous fields，consumers、payments、verified results 为空，五项根义务未单独认证。history 仍是 abstract-finite-model，budget mapping 未建立；related-debt 搜索没有命中。BRK 的 representation-churn 只是 heuristic，且其 model recommendation 要求先恢复原 consumer，不能用来验收本文的全空间 Euler 结果。

所以本文是 scoped 手工解析结果，不是 BRK debt migration、formal certificate、同父 NS 历史或完整 Ξ 结论。

