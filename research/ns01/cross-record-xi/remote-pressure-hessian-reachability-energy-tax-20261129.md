# Ξ v0.23：远场 pressure-Hessian 点可达性与 \(d^5\) 能量税

日期：2026-11-29（Asia/Shanghai）  
任务：NS-01 / XI-PRESSURE-HESSIAN-COMPENSATED-EULER-CORE-01  
scoped 结果：

- XI-AXISYMMETRIC-REMOTE-HESSIAN-POINT-REACHABILITY-01；
- XI-REMOTE-HESSIAN-D5-ENERGY-TAX-01。

直接来源：

- [Ξ v0.22 fixed-ratio affine 大核局部化审计](fixed-ratio-affine-large-core-pressure-hessian-audit-20261129.md)，blob 66cbd79ec1f98242411ffe4d0b9fee328a21f89d；
- [Ξ v0.21 双阈值同时初空 weak-gap separator](double-initial-empty-weak-gap-crossing-separator-20261129.md)，blob 3349d9816a50ebe9409731cc65be15a87f08883d；
- [Ξ v0.20 frozen far-column competition](separated-threshold-frozen-far-column-separator-20261129.md)，blob 19840a8f7265739080502c1fa5f4302cd3a8847a。

证据状态：手工 Newton-potential、轴对称 stream-function 与尺度证明；未 Lean、未独立同行复核、未做穷尽新颖性检索、未接入 BRK formal acceptance。本文只支付原点的一阶速度 jet，不支付两个有限 cell 上的统一控制或正时间 Euler-core persistence。

## 1. 问题与结论

v0.22 证明：对固定紧支撑 profile \(V\)，自相似大核

\[
b_R(x)=R\,V(x/R)
\]

只把有效黏性降为 \(\nu/R^2\)；核心缺陷

\[
E_V=-A^2-\nabla^2p_V(0)
\]

不随 \(R\) 自动变小。留下的最小问题是：

> 在保持 \(V=Ax\) 于核心、保持有限能量、轴对称无旋流和奇对称的同时，远场 divergence-free corrector 能否把 \(\nabla^2p_V(0)\) 精确调到 \(-A^2\)？

对原点这一阶 jet，答案是肯定的。

固定

\[
A=\operatorname{diag}(-\alpha,-\alpha,2\alpha).
\]

设 \(V_0\in C_c^\infty(\mathbb R^3;\mathbb R^3)\) 是奇对称、轴对称无旋流、散度自由，并满足

\[
V_0(x)=Ax
\qquad
\text{于 }B_\rho.
\]

这类 baseline 非空：取一个关于 \(z\) 偶、在 \(B_\rho\) 恒为 \(1\) 的轴对称紧支撑 cutoff \(\chi\)，令

\[
\psi_0(r,z)=\alpha z\chi(r,z),
\qquad
V_0^r=-r\partial_z\psi_0,
\qquad
V_0^z=2\psi_0+r\partial_r\psi_0.
\]

则 \(V_0\) 具有上述对称与散度条件，并在 \(\chi=1\) 的核心精确等于 \(Ax\)。

给定任意 \(D>\operatorname{rad}(\operatorname{supp}V_0)\)，存在同类 corrector

\[
w\in C_c^\infty(\mathbb R^3;\mathbb R^3),
\qquad
\operatorname{supp}w\subset\mathbb R^3\setminus B_D,
\]

使 \(V=V_0+w\) 仍在 \(B_\rho\) 精确等于 \(Ax\)，并且

\[
\boxed{
-A^2-\nabla^2p_V(0)=0.
}
\]

所以远场 corrector 的 pressure-Hessian **点可达性成立**；v0.22 的缺陷不是代数不可达。

但该补偿带有精确尺度税。任何支撑于 \(B_D^c\) 且产生固定非零 Hessian 的 corrector 都满足

\[
\boxed{
\|w\|_{L^2}^2
\gtrsim
D^5\|\nabla^2p_w(0)\|.
}
\]

指数 \(5\) 在尺度意义下是 sharp 的。把 corrector 推远不会产生统一能量预算，也不会减慢其 Euler pressure-Hessian 时间演化。

## 2. 压力 Hessian 的远场 stress 公式

令

\[
\Phi(x)=\frac1{4\pi|x|}
\]

为 \(-\Delta\) 的 Newton 核。对光滑紧支撑 divergence-free 场 \(w\)，压力满足

\[
-\Delta p_w
=
\partial_iw_j\,\partial_jw_i
=
\partial_i\partial_j(w_iw_j).
\]

两次积分分部给

\[
p_w(x)
=
\int_{\mathbb R^3}
\partial_{ij}\Phi(x-y)\,
w_i(y)w_j(y)\,dy.
\]

若 \(\operatorname{supp}w\cap B_D=\varnothing\)，则 \(p_w\) 在 \(B_D\) 内调和，并且

\[
\boxed{
H_{ab}(w)
:=
\partial_{ab}p_w(0)
=
\int_{\mathbb R^3}
\partial_{abij}\Phi(-y)\,
w_i(y)w_j(y)\,dy.
}
\tag{2.1}
\]

因此远场压力 Hessian 是四阶 Newton 核对 Reynolds stress \(w\otimes w\) 的显式矩，不是一个未定的“边界误差”。

由调和性，

\[
\operatorname{tr}H(w)=0.
\]

若 \(w\) 轴对称，则旋转不变性进一步强迫

\[
\boxed{
H(w)
=
h(w)
\operatorname{diag}\left(-\frac12,-\frac12,1\right),
\qquad
h(w)=\partial_{zz}p_w(0).
}
\tag{2.2}
\]

所以在本轮对称类中，可达性只剩一个实标量。

## 3. 轴向远场包的正、负响应

### 3.1 奇对称轴对称无旋流包

取非零函数

\[
\eta\in C_c^\infty([0,1)),
\qquad
\zeta\in C_c^\infty((-1,1)),
\]

其中 \(\eta(r)\) 在轴端具有偶径向光滑 jet，\(\zeta\) 为偶函数。对 \(a,b,d>0\) 且 \(d>b\)，定义

\[
\psi_{a,b,d}(r,z)
=
\eta(r/a)
\left[
\zeta\left(\frac{z-d}{b}\right)
-
\zeta\left(\frac{z+d}{b}\right)
\right].
\]

令

\[
w^r=-r\partial_z\psi_{a,b,d},
\qquad
w^z=2\psi_{a,b,d}+r\partial_r\psi_{a,b,d},
\qquad
w^\theta=0.
\tag{3.1}
\]

直接计算得

\[
\partial_rw^r+\frac{w^r}{r}+\partial_zw^z=0.
\]

\(\psi\) 关于 \(z\) 为奇函数，所以 \(w^r(r,-z)=w^r(r,z)\)、\(w^z(r,-z)=-w^z(r,z)\)；换回三维坐标即

\[
w(-x)=-w(x).
\]

因此 \(w\) 光滑、紧支撑、轴对称无旋流、散度自由且奇对称。其支撑是位于 \(z=\pm d\) 附近的两个轴向包。

### 3.2 应力各向异性的精确尺度

记三维能量分量

\[
E_r=\int_{\mathbb R^3}|w^r|^2\,dx,
\qquad
E_z=\int_{\mathbb R^3}|w^z|^2\,dx.
\]

变量代换 \(r=as\)、\(z=d+bt\) 给

\[
E_r=C_r\frac{a^4}{b},
\qquad
E_z=C_z a^2b,
\tag{3.2}
\]

其中 \(C_r,C_z>0\) 只依赖 \(\eta,\zeta\)，且已经吸收 \(\pm d\) 两包与角向积分。因此

\[
\boxed{
\frac{E_r}{E_z}
=
\frac{C_r}{C_z}
\left(\frac ab\right)^2.
}
\tag{3.3}
\]

令 \(a/b\to0\) 可得到轴向能量占优；令 \(a/b\to\infty\) 可得到径向能量占优，同时仍可把 \(a,b\) 都取得远小于 \(d\)。

### 3.3 四阶 Newton 核在轴上的系数

在 \(de_z\) 处，

\[
\partial_{zzzz}|x|^{-1}
=
24d^{-5},
\]

\[
\partial_{zzxx}|x|^{-1}
=
\partial_{zzyy}|x|^{-1}
=
-12d^{-5}.
\tag{3.4}
\]

轴对称角向积分给

\[
\int w_x^2\,dx
=
\int w_y^2\,dx
=
\frac12E_r,
\qquad
\int w_z^2\,dx=E_z.
\]

若

\[
\varepsilon:=\max\{a,b\}\ll d,
\]

由四阶核在两个包上的 Taylor 展开及

\[
|w_iw_j|
\le\frac12(|w_i|^2+|w_j|^2),
\]

得到

\[
\boxed{
h(w)
=
\frac{24E_z-12E_r}{4\pi d^5}
+
O\left(
\frac{\varepsilon}{d^6}(E_r+E_z)
\right).
}
\tag{3.5}
\]

因此：

- 先令 \(a/b\) 足够小，再令 \(\varepsilon/d\) 足够小，可得 \(h(w)>0\)；
- 先令 \(a/b\) 足够大，再令 \(\varepsilon/d\) 足够小，可得 \(h(w)<0\)。

记所得两个 corrector 为 \(w_+\)、\(w_-\)。对任意 \(\lambda\in\mathbb R\)，

\[
H(\lambda w_\pm)=\lambda^2H(w_\pm).
\tag{3.6}
\]

所以任意给定实数 \(c\) 都可由某个远场 corrector 实现

\[
H(w)
=
c\operatorname{diag}\left(-\frac12,-\frac12,1\right).
\tag{3.7}
\]

若 \(c>0\) 使用 \(w_+\)，若 \(c<0\) 使用 \(w_-\)，并取相应 \(\lambda=\sqrt{|c|/|h(w_\pm)|}\)；\(c=0\) 时取 \(w=0\)。

## 4. 定理：原点 pressure-Hessian 的精确补偿

令 \(p_0\) 是 \(V_0\) 的压力，并写

\[
E_0
:=
-A^2-\nabla^2p_0(0).
\]

因为 \(V_0=Ax\) 于原点邻域，

\[
-\Delta p_0(0)=\operatorname{tr}(A^2),
\]

故

\[
\operatorname{tr}E_0=0.
\]

又因 \(V_0\) 轴对称，

\[
E_0
=
e_0
\operatorname{diag}\left(-\frac12,-\frac12,1\right)
\]

对某个 \(e_0\in\mathbb R\) 成立。

在 \(\operatorname{supp}V_0\) 外选取上一节的 corrector，并用振幅使

\[
H(w)=E_0.
\tag{4.1}
\]

由于两支撑有正距离，

\[
\partial_i(V_0)_j\,\partial_jw_i
=
\partial_iw_j\,\partial_j(V_0)_i
=
0
\]

逐点成立，因而压力源精确相加：

\[
p_{V_0+w}=p_0+p_w
\]

到一个无关常数。于是

\[
\begin{aligned}
-A^2-\nabla^2p_{V_0+w}(0)
&=
E_0-H(w)\\
&=0.
\end{aligned}
\tag{4.2}
\]

这证明：

\[
\boxed{
\text{任意轴对称一阶 pressure-Hessian 缺陷，
都可由保持核心 affine jet 不变的远场有限能量 corrector 精确消去。}
}
\]

在 \(B_\rho\) 内仍有 \(V_0+w=Ax\) 与 \(\Delta(V_0+w)=0\)。因此以该场为 Euler 或 NS 初值时，

\[
\nabla\partial_t(V_0+w)(0)=0.
\tag{4.3}
\]

奇对称还给 \(\partial_t(V_0+w)(0)=0\)。所以原点速度的常数 jet 与线性 jet 都在 \(t=0\) 匹配 stationary affine 模型。

## 5. 定理：远场补偿的 \(d^5\) 能量税

四阶 Newton 核满足

\[
|\nabla^4\Phi(y)|
\le C_4|y|^{-5}.
\]

若 \(\operatorname{supp}w\subset B_D^c\)，由 (2.1)

\[
\|H(w)\|
\le
C_4D^{-5}
\int_{\mathbb R^3}|w|^2dx.
\]

所以

\[
\boxed{
\|w\|_{L^2}^2
\ge
C_4^{-1}D^5\|H(w)\|.
}
\tag{5.1}
\]

特别地，若 \(H(w)=E_0\ne0\)，则把 corrector 推到更远处必使其能量至少按 \(D^5\) 增长。该结论只使用 divergence-free pressure identity 与支撑距离，不依赖本轮的特殊 packet。

指数 \(5\) 是尺度 sharp 的。取任一 \(H(w_1)\ne0\) 且支撑远离原点的 reference corrector，令

\[
w_D(x)=D\,w_1(x/D).
\tag{5.2}
\]

则

\[
H(w_D)=H(w_1),
\qquad
\|w_D\|_{L^2}^2
=
D^5\|w_1\|_{L^2}^2.
\tag{5.3}
\]

因此不存在通过“把补偿器放得更远”同时保持 Hessian 效果与统一物理能量的方案。

## 6. 为什么点补偿仍不是 finite-strain Euler core

令 \(u(t)\) 是保持奇对称的光滑 Euler 演化。原点始终是 stagnation point。写

\[
M(t)=\nabla u(t,0),
\qquad
P(t)=\nabla^2p(t,0).
\]

在原点对 Euler 方程求梯度得到

\[
\dot M+M^2+P=0.
\tag{6.1}
\]

本轮补偿使

\[
M(0)=A,
\qquad
P(0)=-A^2,
\qquad
\dot M(0)=0.
\tag{6.2}
\]

但再求一次时间导数，

\[
\ddot M(0)=-\dot P(0).
\tag{6.3}
\]

而由 stress 公式，

\[
\dot P_{ab}(0)
=
2\int_{\mathbb R^3}
\partial_{abij}\Phi(-y)\,
u_i(0,y)\,\partial_tu_j(0,y)\,dy.
\tag{6.4}
\]

这是一个新的 cubic、全局、非局部约束；\(P(0)=-A^2\) 不强迫 \(\dot P(0)=0\)。

距离也不提供时间小参数。若 \(w(t)\) 是一个光滑 Euler corrector 演化，则

\[
w_D(t,x)=D\,w(t,x/D)
\tag{6.5}
\]

在相同时间变量上仍解 Euler，并满足

\[
\nabla^2p_{w_D}(t,0)
=
\nabla^2p_w(t,0).
\tag{6.6}
\]

所以达到 sharp \(D^5\) 能量尺度的放远操作保持整个 pressure-Hessian 时间轨迹，而不是把它冻结。

这一步因此只支付 **pointwise first-time-jet compensation**，不支付：

- 两个有限 source/receiver cell 上的统一 pressure Hessian；
- \(0\le t\le T_m\) 的 \(\nabla u(t,0)\approx A\)；
- v0.20 三区 Hodge margin 的有限应变稳定性；
- 双阈值初空、fixed-ratio crossing 或真实 NS 小黏性转移；
- same-parent cofinal family、carrier leakage、AH/Gate P/Ξ 或 BRK 根义务。

## 7. 债务迁移与下一删除测试

本轮 scoped 支付：

\[
\boxed{
\textbf{XI-AXISYMMETRIC-REMOTE-HESSIAN-POINT-REACHABILITY-01}
}
\]

和

\[
\boxed{
\textbf{XI-REMOTE-HESSIAN-D5-ENERGY-TAX-01}.
}
\]

父目标 **XI-PRESSURE-HESSIAN-COMPENSATED-EULER-CORE-01** 只在“原点、\(t=0\)、一阶速度 jet”范围内完成；其正时间含义保持开放。

下一唯一目标为

\[
\textbf{XI-PRESSURE-HESSIAN-FIRST-TIME-JET-COMPENSATION-01}.
\]

有界成功测试：

1. 在保持 axisymmetric no-swirl、奇对称、核心 \(V=Ax\) 与远场支撑分离时，构造至少两参数 corrector；
2. 同时实现
   \[
   P(0)=-A^2,
   \qquad
   \dot P(0)=0;
   \]
3. 记录其能量与支撑距离的尺度，不能把 \(D^5\) 写成统一预算；
4. 若第二约束不可达，只能在明确 corrector 类内登记 rank/sign obstruction；
5. 即使两项都可达，仍须继续检查更高时间 jets 或直接建立
   \[
   \sup_{0\le t\le T_m}\|M(t)-A\|\le\varepsilon_*.
   \]

只取得 \(P(0)\) 补偿、数值上短时平坦或把补偿器继续推远，都不算 finite-strain persistence。

## 8. BRK 与证据边界

本轮刷新在线研究 NS_INTERACTION_DEV_V01：

- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；
- scope：normalized periodic smooth instantaneous fields；不包含本轮全空间 finite-energy Euler/NS 历史；
- consumers、payments、verified results 为空，五项根义务未单独认证；
- related-debt 文本检索无匹配，只是关键词结果；
- history 仍为 abstract-finite-model，real dynamics 与 infinite scale 未建立；
- mathematical bound mapping 未建立；
- representation-churn 只是 heuristic observation，不是本轮可达性或 \(d^5\) 税的证据。

因此本工件是 scoped 手工解析推进，不是 BRK debt migration、formal certificate 或同父 NS 历史结论。
