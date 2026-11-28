# 静态伸展见证的显式误差常数与尺度阈值

2026-11-29。基准 main 51213cf5f652014dc464a80b8e123d0fc82a18cb。本文补充[论文 v0.2](manuscript-v0.2-20261129.md) §3–6，将两个独立平方范数的 O(1)、完整伸展及近饱和的阈值写成固定公式。沿用该稿全部定义、测度、Gaussian 子午场及径向截断，不改变三个 minimax 消费者。证据为本会话手工解析推导和有理系数复算；不是独立同行评审或新增 Lean 接受。

## 1 固定常数

取 a=1/4、b=1/2，0<δ≤a，S=−logδ，ℓ=δ⁻⁴；χ 满足 v0.2 的实偶光滑截断条件，C₀≥‖χ‖∞≥1，C₁≥‖χ′‖∞。所有下列常数只依赖一次固定的 χ 及子午场，不依赖 δ、ε、σ。

令
\[
 I=\sqrt{\pi/2},\quad m=3I,\quad
 L_g={C_0^2b^2\over2}\left[(\log b)^2-\log b+\tfrac12\right],
 \quad B_f=2C_0^2+\tfrac3{16}C_1^2.
\]
于是 ‖g‖²≤L_g、δ⁴‖f′‖²≤B_f。第一式直接由 |g|≤C₀|log r| 及积分 ∫₀ᵇr(log r)²dr 得出；第二式是已有 NS-127 径向预算，也可由 v0.2 §3 的导数分拆直接得到。

定义
\[
 E_c=\log4+\tfrac32,\quad
 E_2=E_c+\tfrac3{32}(C_1\log4+4C_0)^2,\quad
 E_3=E_c+C_0^2\log2.
\]
这些不是最优常数。核心积分为 S−log4−1/2+R，0≤R≤1，所以核心与 S 之差绝对值≤E_c。环带上
\[
 |g'|\le C_1\log4+4C_0,\qquad
 r^3f^2\le C_0^2/r.
\]
利用 ∫ₐᵇr dr=3/32，得到各自独立的
\[
 |I_2^r-S|\le E_2,\qquad |I_3^r-S|\le E_3. \tag{1}
\]
两式分别从核心和自己的环带求得，没有利用对齐残差或另一范数。

## 2 Gaussian 包络的有限数值公式

沿用 v0.2 的 D_*、V_*、H、B。定义
\[
 K_D=647e^{1/2}I,\quad
 K_Z=\tfrac{57}{16}I,\quad Z=\tfrac74I,\quad
 K_B=\tfrac{87}{8}e^{1/2}\sqrt{\pi/4},
\]
\[
 K_{DV}=(104e^{1/2}+83e^{1/4})I.
\]
它们满足
\[
 \|D_*\|^2=K_D,\quad \|z^2H\|^2=K_Z,\quad
 \int z^2H^2=Z,\quad \|BV_*\|^2=K_B,
\quad \int D_*(V_*+|H|)\le K_{DV}. \tag{2}
\]

推导完全基于 Gaussian 矩。写 t=z²，有
D_*=e^{1/4}(25/2+28t+8t²)e^{-z²}、
V_*=e^{1/4}(3+4t)e^{-z²}。
对 I_n=∫z^{2n}e^{-2z²}，I_n/I₀=(2n−1)(2n−3)…1/4ⁿ。展开 D_*² 得系数647；z²H²、z⁴H²分别得7/4、57/16。B²V_*²=e^{1/2}(36z²+96z⁴+64z⁶)e^{-4z²}，改用分母8的矩递推得到87/8。最后 |H|≤(2+4t)e^{-z²}，两项积分分别得104及83。故 K_DV 是上界，其余是等式。本轮实际用标准库 Fraction 对上述有理系数展开复算，结果一致；这不是区间数值证明或形式证书。

## 3 两个独立平方范数及实际残差

设 j=J_r，h=u^θV。定义
\[
 C_j=B_fI+mE_2,
\quad
 C_h=mE_3+\tfrac{C_0^2}{8}K_{DV}
              +\tfrac{C_0^2}{32}Z+\tfrac{C_0^2}{8}K_B,
\]
\[
 C_R=5\left[B_fI+\tfrac38 C_1^2m
       +\tfrac{C_0^2}{64}K_D
       +\tfrac{C_0^2}{64}K_Z
       +\tfrac{C_0^2}{8}K_B\right].
\]
则对全部 δ、ε、σ，
\[
 \left|\gamma^{-2}\|j\|^2-mS\right|\le C_j,\qquad
 \left|\gamma^{-2}\|h\|^2-mS\right|\le C_h,\qquad
 \gamma^{-2}\|j+\sigma h\|^2\le C_R. \tag{3}
\]

第一式：奇偶正交给 γ⁻²‖j‖²=δ⁴I‖f′‖²+mI₂ʳ，应用(1)与B_f即可。

第二式：奇偶正交给背景平方与扰动平方之和。对背景，
\[
 \left|\int A_\ell^2V(r,z)^2dz-m\right|
 \le r^2K_{DV}+2\delta^8Z.
\]
乘 r³f² 积分，∫r⁵f²≤C₀²/8，且
\[
 \delta^8 I_3^r
 \le C_0^2\delta^4\int_0^b r^3dr
 \le C_0^2/64.
\]
结合(1)，即得 C_h 的前三项；扰动平方≤‖rg‖²‖BV_*‖²≤C₀²K_B/8，给最后一项。这一步没有调用残差界或 j 的范数渐近。

第三式用 v0.2 的实际五项残差恒等式，逐项代入(2)和 NS-127 径向预算，再用 |∑₁⁵x_i|²≤5∑₁⁵|x_i|²。第五项无 σ 的符号保持原样；这不是抽象自由 j,h 的替换。

## 4 完整伸展功与近饱和

定义
\[
 C_{Jz}=\sqrt{C_0^2m/2+15IL_g},\quad
 C_J=\sqrt{C_0^2I/2+mL_g},\quad
 C_F=\sqrt{C_0^2I/2+IL_g},\quad
 C_\lambda=\sqrt{C_FC_J}.
\]
实际奇偶正交与缩放给
\[
 \|J_z\|\le\gamma C_{Jz},\quad
 \|J\|\le\gamma C_J,\quad
 \|F\|\le\gamma C_F\delta^{-3},\quad
 \lambda\le\gamma C_\lambda\delta^{-3/2}. \tag{4}
\]
例如 ‖A_ℓ″‖²=δ¹²m，‖f‖²≤C₀²/(2δ²)，‖B″‖²=15I，故 J_z 的背景平方≤γ²C₀²mδ¹⁰/2。J 与 F 的其余项同样逐项控制，未删背景导数。

由 r²|g|≤C₀、r²|f|≤C₀、‖B‖∞≤1，有 M≤2C₀γ。固定
\[
 c_0=(2C_0)^{-1},\quad \gamma=c_0\varepsilon,\quad
 O=\|\Omega_z\|>0,\quad C_T=2C_0C_{Jz}O/\sqrt8.
\]
因此 M≤ε，且完整 T 的另一方向项满足
\[
 \left|\int u^\theta J_zU_r\,d\mu\right|\le\gamma^2 C_T. \tag{5}
\]
这是从 v0.2 全空间椭圆界 ‖U_r/r‖≤O/√8 得到，不依赖待证 signed 主项。

令
\[
 S_0=\max\left\{1,\log4,{2\max(C_j,C_h)\over m},
 {C_j+C_h+C_R+2C_T\over m}\right\}.
\]
对 S≥S₀，两个范数均≥γ²mS/2，分母严格正。极化及(3)(5)给
\[
 {\sigma T\over\gamma^2}
 \ge mS-\tfrac12(C_j+C_h+C_R)-C_T
 \ge \tfrac12mS. \tag{6}
\]

置 a_j=‖j‖/γ、a_h=‖h‖/γ、
P=−σ〈j,h〉/γ²。实际残差给
P=(a_j²+a_h²−R)/2≥a_ja_h−C_R/2，
且 a_ja_h≥mS/2。因此
\[
 1-{C_R\over mS}
 \le {|\langle j,h\rangle|\over\|j\|\|h\|}
 \le1. \tag{7}
\]
下界即便右侧为负也成立；取 S≥max(S₀,C_R/(mη)) 即保证比值≥1−η。这里 η>0、ε固定的原量词保持不变，且同一见证序列给极限1。

## 5 对全部 ε 统一的 K 阈值

取
\[
 C_*=\max\{0,\tfrac23\log(c_0C_\lambda)\},\qquad
 K_0=\exp\max\{\tfrac32(S_0+C_*),3C_*\}.
\]
给定任意 0<ε≤1、K≥K₀，令 S=(2/3)log K−C_*、
δ=e^{-S}。则 S≥S₀、S≥(1/3)log K，由(4)
λ≤εK，且 M≤ε、D_ε>0，故实际见证在原 X_(ε,K) 内。

由(3)(4)，
\[
 D_\varepsilon\le
 \varepsilon\gamma\,O\,[\sqrt{m+C_j}+C_{Jz}]\sqrt S,
\]
从而
\[
 |C_\varepsilon|\ge
 {c_0m\over2\sqrt3\,O[\sqrt{m+C_j}+C_{Jz}]}\sqrt{\log K}. \tag{8}
\]
反射的两种 signed minimax 下界可直接用(8)的系数；绝对值/Pi 用原平移论证可取其1/4。三个上界仍用 v0.2 §6 的 G=0。没有证明 abs+Pi_Q 的下界。

## 6 证据边界与下一项

本轮 state、contract、frontier 刷新一致：NS_INTERACTION_DEV_V01 head
945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，五项根义务未单独认证，consumers/payments/verified_results为空；周期瞬时场生产域未改。实际回读 NS-127 task lean_be87643e2483405aa942262b831b4add 为 verified-lemma/current=true，范围仅五径向预算；回读 Gaussian 准备 task lean_7edcf4022d974e2dba252d38f059a15d 仍 unverified/current=false，frozen-base-build 失败。未新增 Lean 任务，128/129 的 Gaussian 依赖及完整形式接受仍开放。

本文消除指定见证估计中的隐含阈值，不确认原创性、不完成外部同行复核、不改变静态范畴或固定 ε 下能量不统一的边界。未重启动态156，保留 Ξ v0.14 及其共同载体子目标。下一有限动作仍是取得专业外部审阅，重点检查 P02 的全类规范化与 P03 轴正则；上述显式 P04 常数可作为核查输入。没有实际联系外部审稿人，也没有把本次再推导记作独立同行验收。
