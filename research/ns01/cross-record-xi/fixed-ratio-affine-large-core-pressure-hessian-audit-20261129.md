# 固定阈值比 affine-strain 大核局部化：尺度无增益与 pressure-Hessian 债

日期：2026-11-29（Asia/Shanghai）  
任务：NS-01 / Ξ；XI-UNIFORM-RATIO-DOUBLE-EMPTY-COMPETITION-01  
本轮 scoped 结果：XI-SELF-SIMILAR-LARGE-CORE-AFFINE-LOCALIZATION-NOGO-01  
证据：手工解析恒等式与尺度审计；未 Lean、未独立同行复核、未接入 BRK formal acceptance

## 1. 审计目标

v0.21 已在真实有限能量 NS 短时历史中实现 low/high 双阈值同时初空、同一 high-source row 出生、near work 严格负、far work 严格占优以及 global row work 严格正，但其阈值比

\[
\frac{\ell_\delta}{k_\delta}=1+\delta\downarrow1
\]

不能消费 NS-154 §7 的固定倍数条件 \(m_j\ge2\)。

本轮固定 \(m>1\)，先取 \(m=2\)，检查最直接候选：

1. 以精确 affine 压缩流在有限时间内把 \(\mathcal F\) 放大 \(m\) 倍；
2. 把 affine 流截断成有限能量 divergence-free 场；
3. 把截断边界推到尺度 \(R\to\infty\)；
4. 期望两个固定物理 cell 在累计应变 \(O(\log m)\) 的全时段内看不到边界，并保留 v0.20 的严格 Hodge margin
   \[
   \Delta=\theta N_B-S_A>0.
   \]

审计问题是：**大核尺寸 \(R\) 本身是否给出使边界、压力和黏性误差同时趋零的小参数？**

答案是否定的。\(R\to\infty\) 只压低黏性；截断产生的 Euler pressure-Hessian 缺陷在核心中保持 \(R\)-不变。因而“把边界推远”不能单独证明固定比值 separator。

## 2. 理想 affine 压缩

取

\[
A=\operatorname{diag}(-\alpha,-\alpha,2\alpha),
\qquad \alpha>0,
\]

以及

\[
u_{\rm aff}(x)=Ax.
\]

它满足 \(\operatorname{tr}A=0\)、\(\Delta u_{\rm aff}=0\)，并且

\[
(u_{\rm aff}\cdot\nabla)u_{\rm aff}=A^2x.
\]

令

\[
p_{\rm aff}(x)=-\frac12 x\cdot A^2x.
\]

则

\[
\nabla p_{\rm aff}=-A^2x,
\qquad
\partial_tu_{\rm aff}
+(u_{\rm aff}\cdot\nabla)u_{\rm aff}
+\nabla p_{\rm aff}
-\nu\Delta u_{\rm aff}=0.
\]

在柱坐标中

\[
u_{\rm aff}^r=-\alpha r,\qquad
u_{\rm aff}^z=2\alpha z,\qquad
U_{\rm aff}:=\frac{u_{\rm aff}^r}{r}=-\alpha.
\]

忽略 profile diffusion、并沿 affine 特征看旋流变量时，

\[
\frac{d}{dt}\mathcal F=-2U_{\rm aff}\mathcal F
=2\alpha\mathcal F,
\]

所以从 \(k\) 放大到 \(\ell=mk\) 所需时间为

\[
T_m=\frac{\log m}{2\alpha}.
\]

这正是 fixed-ratio 路线必须控制的有限累计应变时段；它不是 v0.21 中随 \(\delta\downarrow0\) 消失的短时间。

## 3. 自相似大核局部化

固定一个光滑紧支撑 divergence-free 场

\[
V\in C_c^\infty(\mathbb R^3;\mathbb R^3),
\qquad
V(y)=Ay\quad\text{于 }B_\rho.
\]

如需固定原点并排除大平移，可再要求 \(V\) 为奇场；若保持径向主轨类型，可在 axisymmetric no-swirl 类中选取相应局部化。定义

\[
b_R(x)=R\,V(x/R).
\]

则

\[
\nabla\cdot b_R=0,\qquad
b_R(x)=Ax\quad\text{于 }B_{\rho R},
\]

且每个有限 \(R\) 都给出有限能量初值。其尺度为

\[
\|b_R\|_{L^2}^2
=R^5\|V\|_{L^2}^2,
\qquad
\|\nabla b_R\|_{L^2}^2
=R^3\|\nabla V\|_{L^2}^2.
\]

因此该族不是统一能量有界的；不过本轮的首要障碍甚至早于这一预算增长。

## 4. 精确的初始 pressure-Hessian 缺陷

令 \(p_V\) 为 \(V\) 的衰减压力：

\[
-\Delta p_V
=
\partial_iV_j\,\partial_jV_i.
\]

写

\[
G_V
:=
-\mathbb P(V\cdot\nabla V)
=
-(V\cdot\nabla)V-\nabla p_V.
\]

以 \(b_R\) 为初值的 NS 解在 \(t=0\) 满足

\[
\partial_tb_R(0,x)
=
R\,G_V(x/R)
+
\frac{\nu}{R}\Delta V(x/R).
\]

对 \(x\) 求梯度并在原点取值：

\[
\nabla_x\partial_tb_R(0,0)
=
\nabla G_V(0)
+
\frac{\nu}{R^2}\nabla\Delta V(0).
\]

因为 \(V=Ay\) 于原点邻域，\(\Delta V\) 在该邻域恒为零，所以

\[
\boxed{
\nabla_x\partial_tb_R(0,0)=E_V
}
\]

其中

\[
E_V:=\nabla G_V(0)
=
-A^2-\nabla^2p_V(0).
\]

这个矩阵与 \(R\) **完全无关**。

对未截断 affine 场，

\[
\nabla^2p_{\rm aff}=-A^2,
\]

故 \(E_{\rm aff}=0\)。对紧支撑局部化，压力由全空间 Poisson 方程决定；外部 cutoff 虽被移到物理距离 \(O(R)\)，其振幅也按 \(R\) 同时放大，所得核心 pressure Hessian 不随 \(R\) 衰减。

若 \(V\) 为奇场，则 \(G_V\) 亦为奇场，故 \(G_V(0)=0\)，不会出现 \(O(R)\) 的原点平移；但

\[
\nabla G_V(0)=E_V
\]

仍可非零。奇性只消去常数项，不支付 strain defect。

由局部光滑性得到小时间展开

\[
\nabla b_R(t,0)
=
A+tE_V+O(t^2)+O(\nu t/R^2).
\]

因此 \(R\to\infty\) 只能去掉黏性项，不能去掉 \(tE_V\)。

## 5. 全有限应变尺度：极限是 \(V\) 的 Euler 演化，不是 affine 演化

定义重标度解

\[
v_R(t,y):=R^{-1}b_R(t,Ry).
\]

则

\[
\partial_tv_R+\mathbb P(v_R\cdot\nabla v_R)
=
\frac{\nu}{R^2}\Delta v_R,
\qquad
v_R(0)=V.
\]

在 \(V\) 的光滑 Euler 存在时段内，\(R\to\infty\) 的局部极限是以 \(V\) 为初值的 Euler 解 \(v\)，而不是自动回到 \(Ay\)。对任意固定物理位置 \(x\)，

\[
\nabla b_R(t,x)
=
\nabla v_R(t,x/R)
\longrightarrow
\nabla v(t,0).
\]

所以大核极限真正保留的是 cutoff profile \(V\) 的 Euler 核心动力学。除非另证

\[
\nabla v(t,0)\approx A
\qquad
(0\le t\le T_m),
\]

否则两个固定物理 cell 即使距离 cutoff 越来越远，也不能获得所需的 affine strain 控制。

增大 \(\alpha\) 也不能把这个相对误差压小。若 \(V=\alpha W\)、\(A=\alpha A_0\)，则

\[
E_V=\alpha^2E_W,
\qquad
T_m=\frac{\log m}{2\alpha},
\]

故

\[
\frac{T_m\|E_V\|}{\|A\|}
=
\frac{\log m}{2}
\frac{\|E_W\|}{\|A_0\|},
\]

仍是与 \(\alpha\) 无关的 order-\(\log m\) 量。

## 6. 对 v0.20 Hodge margin 的影响

v0.20 的三区竞争依赖严格 margin

\[
\Delta=\theta N_B-S_A>0.
\]

相应 work 与 source/receiver profile 对有限时段内的速度梯度、输运映射和 threshold collar 连续。因此存在一个由

\[
(\Delta,p,a_A,b,\theta,m)
\]

决定的容差 \(\varepsilon_*>0\)：若实际核心动力学在 \([0,T_m]\) 内与 affine 模型足够接近，strict signs 与 far dominance 才能稳定保留。

然而自相似大核参数只给

\[
\nu/R^2\to0;
\]

它不推出

\[
\sup_{0\le t\le T_m}
\|\nabla v(t,0)-A\|
\le\varepsilon_*.
\]

特别地，若 \(E_V\ne0\)，一阶 strain drift 已经是 \(R\)-不变的。即使偶然有 \(E_V=0\)，也只消去 \(t=0\) 的一阶缺陷；二阶及整个 \([0,T_m]\) 的 Euler 演化仍是新的证明义务。

因此不能用“cell 与 cutoff 的物理距离趋于无穷”替代 pressure-Hessian 与 finite-strain persistence 估计。

## 7. scoped 裁定

本轮支付

**XI-SELF-SIMILAR-LARGE-CORE-AFFINE-LOCALIZATION-NOGO-01**：

> 对任意固定的紧支撑 divergence-free profile \(V\)，自相似族
> \[
> b_R(x)=R\,V(x/R)
> \]
> 中，大核参数 \(R\) 只把有效黏性降为 \(\nu/R^2\)。核心 Euler pressure-Hessian 缺陷
> \[
> E_V=-A^2-\nabla^2p_V(0)
> \]
> 不随 \(R\) 变小；全有限应变极限是 \(V\) 的 Euler 演化。故 \(R\to\infty\) 本身不能证明 fixed-ratio affine core、三区 Hodge margin 或双初空 separator。

这个结论的范围必须保持精确：

- 它不是所有 finite-energy affine 局部化的全局不可能性定理；
- 它不排除专门设计 \(V\) 使 \(E_V=0\)；
- 它不排除非自相似、随 \(R\) 调整的远场 corrector；
- 它不排除某个紧支撑 Euler profile 在所需时段内实际保持近 affine 核心；
- 它没有构造 \(\ell/k\ge2\) 的真实 NS separator；
- 它不结清 same-parent cofinal demand、carrier leakage、first-singular incidence、AH bridge、Gate P、Ξ 总墙或 BRK 根义务。

父目标

**XI-UNIFORM-RATIO-DOUBLE-EMPTY-COMPETITION-01**

保持开放。

## 8. 新暴露的可执行前置债

下一步不再把 \(R\) 当作尚未兑现的万能小参数，而先处理：

**XI-PRESSURE-HESSIAN-COMPENSATED-EULER-CORE-01**。

最小的一阶条件是

\[
\boxed{
-A^2-\nabla^2p_V(0)=0
}
\]

或至少小于由 \(\Delta\) 给出的显式容差。可测试的构造问题是：能否在保持 \(V=Ay\) 于两个目标 cell 邻域的同时，用远场 divergence-free correctors 调节

\[
\nabla^2p_V(0)
\]

到 \(-A^2\)？

即使这一步成功，仍须继续支付：

**XI-FINITE-STRAIN-EULER-CORE-PERSISTENCE-01**，

即在

\[
0\le t\le T_m=\frac{\log m}{2\alpha}
\]

上证明足够强的 Euler 核心控制、material cell 分离、threshold collar、三区 work margin 以及随后小黏性 NS 稳定性。一阶 Hessian compensation 不是 finite-time persistence 的替代品。

有界停止规则：

1. 先计算一类远场 corrector 对 \(\nabla^2p_V(0)\) 的可达线性化；
2. 若其像不能覆盖所需 trace-free/symmetric 分量，停止该 corrector 类；
3. 若可覆盖，先解一阶 compensation，再检查第二时间导数；
4. 只有得到 \([0,T_m]\) 的统一 core estimate，才返回双阈值初空与 v0.20 三区 margin；
5. 只得到 \(E_V=0\)、短时 Taylor 或数值上“看似平稳”，均不登记为 fixed-ratio separator。

## 9. BRK 与证据边界

本轮刷新在线账本：

- research：NS_INTERACTION_DEV_V01；
- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；
- related-debt 文本检索没有匹配项；
- history compatibility 仍为 abstract-finite-model，real dynamics 与 infinite scale 均未建立；
- budget dependencies 仍只描述 fixed-additive consumer payments，mathematical bound mapping 未建立。

因此本工件是一个新的 scoped 手工解析审计，不是 BRK 债务迁移、formal certificate 或原始 NS 历史结论。
