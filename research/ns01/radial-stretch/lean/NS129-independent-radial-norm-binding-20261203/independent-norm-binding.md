# 实际两个平方范数的独立定量绑定与正分母

2026-12-03；来源基准 212c3d01ced45723a2ab8377051ef951594df868。本文是对原 2026-12-01 两范数解析证明的独立复算与证据接口说明。形式接受范围另见正式索引；以下没有标成完整 Lean 证明。消费者是静态论文中的近饱和构造，不是周期瞬时 BRK 根消费者或动态 Ξ 父历史。

## 1. 固定定义、量词与测度

固定原来的实、光滑、偶径向截断 ρ、χ，ρ=1 于 |r|≤1，ρ=0 于 |r|≥2，χ=1 于 |r|≤a=1/4，χ=0 于 |r|≥b=1/2。固定 C₀,C₁≥0，满足正半轴 |χ|≤C₀、|χ′|≤C₁。χ 可以变号，不添加单调性或 0≤χ≤1。

对任意 0<δ≤a、任意实 γ 和 σ²=1，设
\[
 S=-\log\delta,\quad\ell=\delta^{-4},\quad
 A(z)=e^{-z^2},\ B(z)=-2ze^{-z^2},\ H(z)=(2-4z^2)e^{-z^2},
\]
\[
 Q=r^2+\delta^2,\quad f=\chi/Q,\quad g=-\chi\log Q/2,\quad
 F(r,z)=\gamma[f(r)A(z/\ell)+\sigma g(r)B(z)].
\]
背景保持实际定义
\[
 q(s,z)=\Re e^{(s+iz)^2},\quad Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)\,d\theta,
\quad U=-\partial_z(\rho Y),\quad V=U_z,
\]
并令 J=−F_z、j=J_r、h=(rF)V。所有平方范数使用 dμ=r dr dz=dx/(2π)，径向测度 dν=r dr。γ=0 的情形采用未除以 γ² 的结论；原 γ⁻² 写法只有在 γ≠0 时使用。

常数先依赖固定截断，再对 δ 统一；没有把一个随 δ 改变的截断或能量上界偷换成固定数据。

## 2. 径向两条主项各自成立

令
\[
 K_\delta=\int_0^a\frac{r^3}{(r^2+\delta^2)^2}\,dr,
\quad I_2=\int(g')^2d\nu,\quad I_3=\int(rf)^2d\nu.
\]
直接求导原函数给出
\[
 K_\delta=S+\log a-\tfrac12+R(\delta^2/a^2),\qquad
 R(x)=\tfrac12[\log(1+x)+x/(1+x)],\quad0\le R(x)\le x.
\]
因此 |Kδ−S|≤Ec=log4+3/2。这个常数保留原来的松界。

在 [0,a]，g′=−r/Q、rf=r/Q；在 [a,b]，
\[
 g'=-\chi'\log Q/2-rf,\qquad |\log Q|\le2\log4,\qquad r/Q\le4.
\]
于是实际非负尾积分满足
\[
 0\le I_2-K_\delta\le\frac3{32}(C_1\log4+4C_0)^2,
\qquad0\le I_3-K_\delta\le C_0^2\int_a^b\frac{dr}{r}=C_0^2\log2.
\]
两条独立地推出
\[
 |I_2-S|\le E_2=E_c+\tfrac3{32}(C_1\log4+4C_0)^2,
\quad |I_3-S|\le E_3=E_c+C_0^2\log2.
\tag{R}
\]
C¹ 正则与紧径向支撑先保证 g′、rf 属于 L²(ν)，再作分拆；没有利用不可积函数的形式积分消项。

## 3. j：实际导数、伸缩和正交

写 Aℓ(z)=A(z/ℓ)，Aℓ′=δ⁴B(δ⁴z)，B′=−H。逐次求原 F 的实际偏导：
\[
 J=\gamma[-fA_\ell'+\sigma gH],\qquad
 j=\gamma[-f'A_\ell'+\sigma g'H].
\tag{J}
\]
令 I=√(π/2)、m=3I。Gaussian 矩复算给出
\[
 \int B^2=I,\quad\int H^2=m,\quad
 \int(A_\ell')^2=\ell^{-1}I=\delta^4I.
\]
最后一式必须同时支付导数因子 δ⁸ 和换元因子 δ⁻⁴；不能写成 δ⁸I。

由前轮实际 f′ 的独立预算
\[
 \delta^4\int(f')^2d\nu\le B_f=2C_0^2+\tfrac3{16}C_1^2,
\]
两张张量因子均属 L²(μ)，其乘积由 Cauchy–Schwarz 属于 L¹。Aℓ′ 为奇函数、H 为偶函数；反射 (r,z)↦(r,−z) 保持 μ，所以交叉积分严格为零。Fubini 与 (J) 给出
\[
 \|j\|_2^2=\gamma^2\left[\delta^4I\int(f')^2d\nu+m I_2\right],
\]
从 (R) 独立得到
\[
 \boxed{|\|j\|_2^2-\gamma^2mS|\le\gamma^2 C_j},\qquad
 C_j=B_fI+mE_2.
\tag{N-j}
\]
这一路不调用 h 范数、残差 C_R 或有符号功 T。

## 4. h：实际背景比较与三项预算

在 r≤b 的支撑上 ρ=1，因而 V=−Yzz。实际角平均给出 V 关于 z 偶，且
\[
 |V|\le V_*=e^{1/4-z^2}(3+4z^2),\qquad
 |V-H|\le r^2D_*,\quad D_*=e^{1/4-z^2}(25/2+28z^2+8z^4).
\]
只在这个支撑使用比较，不能声称其对整个被截断背景均成立。

设 h₀=rf Aℓ V、h₁=rg B V。实际 h=γ(h₀+σh₁)。分别用 (rf)²V*² 和 (rg)²(BV*)² 作可积平方包络，先得到 h₀,h₁∈L²；其乘积 L¹。h₀ 偶、h₁ 奇，反射后交叉项为零，因此
\[
 \gamma^{-2}\|h\|_2^2=\|h_0\|_2^2+\|h_1\|_2^2\quad(\gamma\ne0).
\]
γ=0 时直接使用 h=0，以下未除以 γ² 的结论仍成立。

复算矩与预算为
\[
 Z=\int z^2H^2=\tfrac74I,\quad
 K_B=\int(BV_*)^2=\tfrac{87}8e^{1/2}\sqrt{\pi/4},
\]
\[
 \int D_*(V_*+|H|)\le K_{DV}=(104e^{1/2}+83e^{1/4})I,
\]
\[
 J_5=\int(r^2f)^2d\nu\le C_0^2/8,\quad
 \delta^8 I_3\le C_0^2/64,\quad
 I_g=\int(rg)^2d\nu\le C_0^2/8.
\]
这里 Z 不是 ∫(z²H)²=57I/16；KDV 只是上界。旧 δ¹⁶I₃ 不蕴含所需的 δ⁸I₃，必须调用已经补出的 R1。

由 0≤Aℓ²≤1、1−Aℓ²≤2δ⁸z²，逐点有
\[
 |A_\ell^2V^2-H^2|\le r^2D_*(V_*+|H|)+2\delta^8z^2H^2.
\]
将其乘 (rf)² 后用上述可积包络与产品积分，得到
\[
 |\|h_0\|_2^2-mI_3|\le J_5K_{DV}+2\delta^8I_3 Z,
\quad 0\le\|h_1\|_2^2\le I_gK_B.
\]
结合 (R) 的 I₃ 结论，独立得到
\[
 \boxed{|\|h\|_2^2-\gamma^2mS|\le\gamma^2 C_h},
\quad C_h=mE_3+\tfrac{C_0^2}8K_{DV}+\tfrac{C_0^2}{32}Z+\tfrac{C_0^2}8K_B.
\tag{N-h}
\]
没有以 ∥j+σh∥ 小来推 h 的主阶，也没有从 (N-j) 推 (N-h)。两条解析估计各自支付 O(1)。

## 5. 正性阈值与原近饱和分母

记原 C_R,C_T≥0，保持原阈值
\[
 S_0=\max\{1,\log4,\ 2\max(C_j,C_h)/m,\ (C_j+C_h+C_R+2C_T)/m\}.
\]
对 γ≠0、S≥S₀，两条范数估计分别给出
\[
 \|j\|_2^2\ge\gamma^2mS/2>0,\qquad
 \|h\|_2^2\ge\gamma^2mS/2>0.
\]
原实际背景的轴正则与衰减允许分部积分；令 Δa=∂rr+r⁻¹∂r+∂zz、L₅=∂rr+3r⁻¹∂r+∂zz。具体地，Uᵣ(0,z)=0；径向分部积分给 ∫UrrUr dr dz=0，轴向再径向分部积分给 ∫UzzUr dr dz=(1/2)∫Uz(0,z)²dz。因而 ∫(ΔaU)(Ur/r)dμ=∥Ur/r∥₂²+(1/2)∫Uz(0,z)²dz。展开 L₅U=ΔaU+2Ur/r 得到原 P02 恒等式
\[
 \|L_5U\|_2^2=\|\Delta_aU\|_2^2+8\|U_r/r\|_2^2+2\int U_z(0,z)^2dz.
\]
原 Ω=−L₅(ρY)、U=−∂z(ρY)，所以 Ωz=L₅U。由于 U_z(0,z)=H(z)，O=∥Ωz∥₂=∥L₅U∥₂ 满足 O²≥2m>0。对 ε>0、γ=c₀ε、c₀>0，原分母
\[
 D_\varepsilon=\varepsilon(\|j\|_2+\|J_z\|_2)O
 \ge\varepsilon|\gamma|\sqrt{mS/2}\sqrt{2m}
 =\varepsilon|\gamma|m\sqrt S>0.
\]
此处只用 ∥Jz∥₂≥0 和其已证有限性；没有重新推销椭圆上界为下界。若 γ=0 或 ε=0，不声称这个分母为正。正性不是完整近饱和比值或动态延拓定理的形式验收。

## 6. 范畴边界

本证明在原全空间静态轴对称光滑构造上，δ→0 的常数对固定截断统一。两范数渐近、分母正性不建立同一 NS 解的正时间历史，不支付 Ξ 的 P_c、有符号预算或首次奇异历史排除义务。三类 minimax 原量词、原静态能量边界、NS-127 形式证书以及历史 Gaussian 阻塞／后续修复的区别保持。没有独立同行评审、原创性确认或整篇 Lean 认证。
