# 原 j、h 两个平方范数的独立对数渐近

2026-12-01。本文承接论文 v0.2 及其显式常数补充的原实际构造。以下是可逐行审阅的有限解析证明；各形式分件的范围另见 formal-index.json。本文中的奇偶正交、径向环带分拆及最终范数拼接尚不是单一完整 Lean 命题的接受记录。

## 1 对象、测度与量词

固定原实偶 C∞ 截断 ρ、χ：ρ=1 于 |r|≤1、ρ=0 于 |r|≥2；χ=1 于 |r|≤a=1/4、χ=0 于 |r|≥b=1/2。先固定 C₀、C₁，使 |χ|≤C₀、|χ′|≤C₁，C₀,C₁≥0；因 χ(0)=1，必有 C₀≥1。不要求 χ 非负或单调。径向论证实际上只需要 C¹，原 C∞ 假设仍满足它。

对每个 0<δ≤a、γ>0、σ∈{−1,1}，令

\[
 S=-\log\delta,\quad \ell=\delta^{-4},\quad
 A(z)=e^{-z^2},\ B=A',\ H=-A''=(2-4z^2)e^{-z^2},\quad
 A_\ell(z)=A(z/\ell)=e^{-\delta^8z^2},
\]
\[
 f(r)=\frac{\chi(r)}{r^2+\delta^2},\qquad
 g(r)=-\frac12\chi(r)\log(r^2+\delta^2),
\]
\[
 q(s,z)=\operatorname{Re}e^{(s+iz)^2}
       =e^{s^2-z^2}\cos(2sz),\qquad
 Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)\,d\theta,
\]
\[
 y=\rho Y,\quad U=-y_z,\quad V=U_z=-\rho Y_{zz},\quad
 F=\gamma(fA_\ell+\sigma gB),\quad J=-F_z,\quad
 j=J_r,\quad h=(rF)V.
\]

所有范数、内积均取实际物理测度
\[
 d\mu=r\,dr\,dz\quad(r>0,z\in\mathbb R),\qquad
 d\nu=r\,dr\quad(r>0).
\]
没有吸收 2π，也没有换成五维的 r³dr。所有常数在固定 χ、C₀、C₁ 后确定，随后对 δ、γ、σ 和所有满足原条件的 ρ 一致。代入原 γ=c₀ε 时，只是对每个原 ε 实例化；不改变原 η、ε 或三类 minimax 的量词。

定义原常数
\[
 I=\sqrt{\pi/2},\quad m=3I,\quad B_f=2C_0^2+\frac3{16}C_1^2,
\]
\[
 E_c=\log4+\frac32,\quad
 E_2=E_c+\frac3{32}(C_1\log4+4C_0)^2,\quad
 E_3=E_c+C_0^2\log2,
\]
\[
 Z=\frac74I,\quad K_B=\frac{87}{8}e^{1/2}\sqrt{\pi/4},\quad
 K_{DV}=(104e^{1/2}+83e^{1/4})I,
\]
\[
 C_j=B_fI+mE_2,\qquad
 C_h=mE_3+\frac{C_0^2}{8}K_{DV}
                 +\frac{C_0^2}{32}Z+\frac{C_0^2}{8}K_B.
\]
结论是分别成立的
\[
 \boxed{\left|\gamma^{-2}\|j\|_{L^2(\mu)}^2-mS\right|\le C_j},\qquad
 \boxed{\left|\gamma^{-2}\|h\|_{L^2(\mu)}^2-mS\right|\le C_h}.
 \tag{N}
\]
两条证明均不调用对齐残差 C_R；后一条也不调用前一条。

## 2 径向对数主项各自支付

写
\[
 I_2=\int (g')^2\,d\nu,\qquad I_3=\int (rf)^2\,d\nu.
\]
它们对每个固定 δ 有限：g′、rf 连续，并在 r≥b 消失。C¹ 截断的导数在内区及外区都为零，包括端点；这一点可由常值区间内部的导数为零和导数连续性得到。

在 [0,a] 上，f=1/(r²+δ²)、g′=−r/(r²+δ²)，两个积分有同一个核心，但有各自的环带：
\[
 K_\delta=\int_0^a\frac{r^3}{(r^2+\delta^2)^2}\,dr,
\quad I_2=K_\delta+T_2,\quad I_3=K_\delta+T_3,
\]
其中 T₂=∫ₐᵇr(g′)²dr≥0、T₃=∫ₐᵇr³f²dr≥0。

直接求导可得原函数
\[
 P_\delta(r)=\frac12\left[\log(r^2+\delta^2)+
                           \frac{\delta^2}{r^2+\delta^2}\right].
\]
因此，令 x=δ²/a²，
\[
 K_\delta=\log a-\log\delta-\frac12+R(x),\qquad
 R(x)=\frac12\left[\log(1+x)+\frac{x}{1+x}\right].
\]
由 0≤log(1+x)≤x、0≤x/(1+x)≤x 得 0≤R(x)≤x≤1。于是
\[
 |K_\delta-S|\le\log4+\frac12+1=E_c.
 \tag{R0}
\]
这里 S=−logδ，不能换成 −logδ²。

在 a≤r≤b 上，a²≤r²+δ²≤b²+a²=5/16<1，故
\[
 |\log(r^2+\delta^2)|\le-2\log a=2\log4,
\]
\[
 g'=-\frac12\chi'\log(r^2+\delta^2)-rf,\qquad
 |rf|\le C_0/r\le4C_0.
\]
所以
\[
 0\le T_2\le(C_1\log4+4C_0)^2\int_a^br\,dr
            =\frac3{32}(C_1\log4+4C_0)^2,
\]
\[
 0\le T_3\le C_0^2\int_a^b\frac{dr}{r}=C_0^2\log2.
\]
分别与 (R0) 相加，得到
\[
 |I_2-S|\le E_2,\qquad |I_3-S|\le E_3.\tag{R}
\]
此处没有由某个范数或残差推导另一个径向渐近。

## 3 j 所需的导数预算

令 Q=r²+δ²。实际 f′=χ′/Q−2rχ/Q²。由 (u−v)²≤2u²+2v²、χ′只在环带非零，
\[
 \delta^4\int(f')^2\,d\nu
 \le2C_1^2\int_a^br\,dr
   +8C_0^2\delta^4\int_0^b\frac{r^3}{Q^4}\,dr.
\]
用 r²≤Q、以及原函数 −1/(4Q²) 给出
\[
 \int_0^b\frac{r^3}{Q^4}\,dr
 \le\int_0^b\frac{r}{Q^3}\,dr\le\frac1{4\delta^4}.
\]
故 δ⁴∥f′∥²≤B_f。该常数与前轮实际 D1 分件一致，不更改历史 NS-127 的身份。

## 4 实际 V 的近轴界、奇偶性和 Gaussian 常数

在 0≤r≤b 上，ρ=1，V=−Yzz；因此此区的界不需要 ρ 的导数预算。令
\[
 V_*(z)=e^{1/4-z^2}(3+4z^2),\qquad
 D_*(z)=e^{1/4-z^2}(25/2+28z^2+8z^4).
\]
对 w=s+iz，复指数的二阶 z 导数为 −(2+4w²)e^{w²}，二阶 s、二阶 z 混合导数为 −(12+48w²+16w⁴)e^{w²}。取实部及绝对值，|s|≤b 时，二者分别被 V_* 和 2D_* 支配。qzz 关于 s 为偶函数，其 s 导数在 s=0 为零；二阶 Taylor 余项及归一化正权平均给
\[
 |V(r,z)|\le V_*(z),\qquad |V(r,z)-H(z)|\le r^2D_*(z).
 \tag{V}
\]
确实 V(0,z)=H(z)，因为 (2/π)∫₀πsin²θdθ=1。q 关于 z 为偶函数，故 Y、V 关于 z 为偶函数，U 为奇函数；Al、H 为偶函数，Al′、B 为奇函数。q 关于 s 也为偶函数，Y、V 的一阶 r 导数在轴上为零。原更强的笛卡尔光滑性仍由既有 Schwartz 分件限定，此处未把一阶轴检验冒充全阶轴正则。

用 Gaussian 矩递推，或逐项积分，得到
\[
 \int B^2=I,\qquad\int H^2=m,\qquad
 \int (A_\ell')^2=\ell^{-1}I=\delta^4I,
\]
\[
 \int z^2H^2=Z=\frac74I,\qquad
 \int (B V_*)^2=K_B.
\]
将 |H|≤W=(2+4z²)e^{−z²} 代入，有
\[
 \int D_*(V_*+|H|)
 \le\int D_*V_*+\int D_*W
 =104e^{1/2}I+83e^{1/4}I=K_{DV}.
 \tag{G}
\]
K_DV 仅为上界；这里的 Z 与 ∫(z²H)²=(57/16)I 不同。所有这些函数是多项式乘 Gaussian，所需平方积分或绝对积分均有限。M0、M1 的冻结目标直接证明实际函数的积分与可积性，没有把这些数值作为前件输入。

## 5 j 的独立平方范数

实际导数和 B′=−H 给出
\[
 \frac j\gamma=-f'A_\ell'+\sigma g'H.
\]
两项均在 L²(μ)：f′、g′径向连续紧支撑，Al′、H 轴向在 L²。它们的乘积在 L¹，故可用 Fubini 或 z↦−z 的测度不变性。交叉项关于 z 为奇函数，积分为零，σ²=1，因而
\[
 \gamma^{-2}\|j\|^2
   =\|f'\|_{L^2(\nu)}^2\|A_\ell'\|_{L^2(dz)}^2+mI_2
   =\delta^4I\|f'\|^2+mI_2.
\]
于是
\[
 |\gamma^{-2}\|j\|^2-mS|
 \le B_fI+m|I_2-S|\le C_j.
\]
证明未使用 h、G 或 C_R。

## 6 h 的独立平方范数

令 h₀=rf Al V、h₁=rg B V，则 h/γ=h₀+σh₁。它们分别为 z 偶函数和奇函数。|h₀|≤|rf|V_*、|h₁|≤|rg||B V_*|，径向紧支撑和 Gaussian 可积性给 h₀,h₁∈L²；交叉项属于 L¹ 且积分为零。因此
\[
 \gamma^{-2}\|h\|^2
 =\int_0^br^3f^2\left(\int A_\ell^2V^2\,dz\right)dr
  +\int_0^br^3g^2\left(\int B^2V^2\,dz\right)dr.
 \tag{H0}
\]
背景项逐点与 H² 比较。由 0<Al≤1 及 1−Al²≤2δ⁸z²，
\[
 A_\ell^2V^2-H^2
 =A_\ell^2(V^2-H^2)+(A_\ell^2-1)H^2,
\]
\[
 |A_\ell^2V^2-H^2|
 \le r^2D_*(V_*+|H|)+2\delta^8z^2H^2.
\]
由 (G)，
\[
 \left|\int A_\ell^2V^2\,dz-m\right|
 \le r^2K_{DV}+2\delta^8Z.
 \tag{H1}
\]
以下三个预算逐项支付其积分，不依靠另一个范数：
\[
 J_5:=\int_0^br^5f^2dr\le C_0^2\int_0^brdr=C_0^2/8,
\]
因为 r²|f|≤C₀。又因 δ⁴/Q²≤1，
\[
 \delta^4I_3\le C_0^2\int_0^br^3dr=C_0^2/64,
 \quad
 \delta^8I_3\le\delta^4 C_0^2/64\le C_0^2/64.
 \tag{R1}
\]
最后，0<r≤b 时 Q≤5/16<1、Q≥r²，所以
\[
 r|g|\le C_0(-r\log r)\le C_0.
\]
最后一步由 log(1/r)≤1/r−1 得出。因此
\[
 I_g:=\int_0^br^3g^2dr\le C_0^2/8,
\quad
 \int_0^br^3g^2\int B^2V^2\,dz\,dr\le I_g K_B.
\]
将 (H1)、(R1) 代入 (H0)，
\[
 |\gamma^{-2}\|h\|^2-mI_3|
 \le J_5K_{DV}+2\delta^8I_3Z+I_gK_B
 \le\frac{C_0^2}{8}K_{DV}+\frac{C_0^2}{32}Z+\frac{C_0^2}{8}K_B.
\]
再单独使用 |I₃−S|≤E₃，得到 (N) 的第二式。证明未使用 j 的范数、残差或由范数差的三角不等式产生的 O(√S) 估计。

## 7 覆盖范围与后续接口

本证明保留原显式 Cj、Ch 及全部先后量词，给出有界加性误差。M0 是实际 Gaussian 归一化及加权矩；M1 是实际混合上界；R0 是实际径向核心及原 S 下的界；R1 是实际 rf、r²f 的径向 L² 及新增 δ⁴、δ⁸ 预算。各分件均以自身冻结目标为准；它们没有包含本文件的整段径向环带／奇偶积分／范数实例化拼接。

上一轮 C_R 的五件解析拼接仍可与 (N) 一起进入完整 T 的审查，但本轮未把完整 T、近饱和、原三类 minimax、同记录反射／平移逐一重认证。静态范畴、固定 ε 时能量不统一、旧 NS-127 的形式范围与历史收据、Gaussian 历史记录及完整 128/129 尚未形成单一接受证书的边界均保留。五项根债务和生产消费者绑定不由这些独立命题结清；不宣称独立同行评审、原创性确认或整篇 Lean 认证。
