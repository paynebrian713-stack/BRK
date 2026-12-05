# 原三维旋流、全场涡量与支撑

来源固定为 main ff52d0f9324b3119dc5ac2a41506e22d50c6678f 的原 v0.1a/v0.2、轴审查、2026-12-03 Cartesian 解析连接，以及当前有效的背景 Schwartz、轴值和 global-divcurl 证书。背景部分已有正式结果；本轮新增连接原两尺度旋流与同一完整场。

令 E=((ℝ×ℝ)×ℝ)、R(a,b)=√(a²+b²)。保留原实 C∞ 偶ρ/χ，ρ在|r|≤1为1、|r|≥2为0，χ在|r|≤1/4为1、|r|≥1/2为0，不加非负、单调或统一高阶导数界。0<δ≤1/4，ℓ=δ⁻⁴，γ、σ允许任意实数，包含原正γ及σ=±1。原

\[
F(r,z)=\gamma\left\{\frac{\chi(r)}{r^2+\delta^2}e^{-(z/\ell)^2}
-\frac\sigma2\chi(r)\log(r^2+\delta^2)(-2ze^{-z^2})\right\}
\]

经真实 Cartesian 提升得到 Fc(x)=F(R,z)、wc=(-bFc,aFc,0)、uc=bc+wc。

## S：完整 Fréchet Schwartz 性

横向 χ(R) 的光滑性使用原平台：R<1/4 时等于常数1；其余点 R>0 才对平方根使用链式法则。于是

\[
h_\delta(a,b)=\frac{\chi(R)}{a^2+b^2+\delta^2},\qquad
g_\delta(a,b)=-\frac12\chi(R)\log(a^2+b^2+\delta^2)
\]

均真实 C∞ 且横向紧支撑，分母处处正。它们没有对轴点的R求导，也没有额外假定 χ(R) 光滑。

在原背景标量的三维 SchwartzMap 上限制到轴，得到真实一维 A0(z)=e⁻ᶻ² 的 SchwartzMap；轴值由原 axis 证书支付。通过受控线性复合得到 A0(z/ℓ)，用坐标乘法得到 B0(z)=−2zA0(z)。横向紧支撑乘轴向 Schwartz 的通用引理使用真实 Fréchet Leibniz 估计、连续线性投影的导数范数估计和完整空间权重，输出 k,n 任意的 ‖x‖ᵏ‖Dⁿf(x)‖ 界。实际证明内重放原 Cp0/Hp0/Sk0 通用源；新一维投影及加权界另行支付。

由此构造实际 Fc、wc、uc、Oc 的四个三维 SchwartzMap，并逐点匹配原定义。坐标乘法、向量组装与同一背景相加都在 Schwartz 空间内进行。Oc在轴上取0，和旧 if R>0 else0 的定义逐点一致。

F在R=1/2端点也为0；其 tsupport 包含于闭圆柱R≤1/2，全部 Fréchet 导数在严格外部R>1/2为0。wc轴值0，uc轴值((0,0),2e⁻ᶻ²)。这些是三维全阶结果，非逐切片结论。

## C：同一全场的真实 div/curl

从 S 的完整函数族结论和原背景 global-divcurl 结论出发，所有偏导使用真实 deriv。R>0 时有

\[
\partial_aF_c=\frac aR F_r,\quad\partial_bF_c=\frac bR F_r,\quad
a\partial_aF_c+b\partial_bF_c=RF_r.
\]

R=0 时 a=b=0；证明单独处理此分支，从不把 a/R 当成轴上的平方根导数。真实乘积法则给

\[
\operatorname{div}u_c=0,\quad
\operatorname{curl}u_c=
(aJ-b\Omega_c,\ bJ+a\Omega_c,\ 2F+RF_r),\qquad J=-F_z.
\]

所以在R>0，

\[
\frac{a(\operatorname{curl}u_c)_2-b(\operatorname{curl}u_c)_1}{R^2}=\Omega_c.
\]

这正是物理ωθ/r；旋流对角向涡量的贡献抵消，原Ω保持同一对象。轴上Ωc=0，前两curl分量为0，第三分量是2F(0,z)。J(0,z)一般不为0，而Jr(0,z)=0，独立复算保留这一区别。

Ωc的tsupport包含于闭环1≤R≤2，Fc包含于R≤1/2。闭支撑的端点没有被误删；本目标不声称tsupport包含在开环或开圆柱。对任意旋转角θ，R不变且uc满足向量旋转等变关系，给出原轴对称含义。

全部 Schwartz 界允许依赖δ、剖面和导数阶。E使用乘积最大范数，定义与真实全阶Fréchet权重一致；这没有把最大范数平方当成物理dx/(2π)能量。µ=r dr dz的预算、原#247系数、原ε/K/η量词及固定ε非统一能量边界保持。新目标仍明确依赖旧背景命题，不是单份无前提重放整个历史；记录/反射/平移/minimax及整篇联合形式验收继续开放。
