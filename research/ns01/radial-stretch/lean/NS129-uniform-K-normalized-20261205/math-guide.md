# 原统一 K 下实际归一化下界

来源为 main d07c0033a94fb6dfeb6396a7738fd0d110c91505 的显式常数稿 §5、实际 M/λ/K、O/D、j、Jz 和 #243 完整 T/S0。主目标 N 共享原定义，以 K、O、j、Jz、T 五个实际函数族估计为明确前件；五个接口目标分别以原完整 M、O、j、Jz 命题和 S 结论为唯一前件，推出逐字匹配的对应估计。S 结论本身仍需 #243 的 j/h/R/CT 及 CT 的 P02 依赖。本轮没有把任务 ID、文献或 Git 文件当成 Lean 公理。

固定原实 C∞ 偶ρ/χ及全部平台、支撑和 C0/C1 界。平台 χ(0)=1 与 |χ(0)|≤C0 给 C0≥1，故 c0=(2C0)⁻¹>0。原实际 O=‖Ωz‖₂ 有限且严格正。沿用原 m、Cj、Ch、CR、CJz、CT、CF、CJ、Cλ 和

\[
S_0=\max\{1,\log4,2\max(C_j,C_h)/m,(C_j+C_h+C_R+2C_T)/m\},
\quad C_*=\max\{0,\tfrac23\log(c_0C_\lambda)\},
\quad K_0=\exp\max\{\tfrac32(S_0+C_*),3C_*\}.
\]

这些量位于 ε/K/σ 之前。原 M/λ/K 前件按本轮实际 S0 实例化，给出对全部 0<ε≤1、K≥K0、σ=±1 的同一选择 S=(2/3)logK−C*、δ=e⁻ˢ、γ=c0ε，满足 S≥S0、S≥(logK)/3、0<δ≤1/4、M≤ε、λ≤εK。γ=ε/(2C0) 严格正。

实际 j 与 Jz 的证书给出

\[
\|j\|_2^2\le\gamma^2(mS+C_j)
\le\gamma^2(m+C_j)S,\qquad
\|J_z\|_2\le\gamma C_{Jz}.
\]

第二个比较使用 Cj≥0、S≥1。因此令 B=√(m+Cj)+CJz，得到

\[
0<D_\varepsilon=\varepsilon(\|j\|_2+\|J_z\|_2)O
\le \varepsilon\gamma O B\sqrt S.
\]

正性用同一实际 j 在原 S0 下的严格正范数、Jz 范数非负和 O>0 支付。Jz 仅需非负范数，不删掉其定量上界中的项。由 S≥1 吸收 CJz≤CJz√S。背景、j、Jz 的 MemLp 以及完整 T 的真实 integrand 可积性均在输出中保留。

#243 的完整 T 结论提供 σT≥γ²mS/2。因 Dε>0，且右侧严格正，除法时用 Dε 的上界，得到

\[
\sigma C_\varepsilon
\ge\frac{c_0m}{2OB}\sqrt S
\ge c_\sharp\sqrt{\log K},\qquad
c_\sharp=\frac{c_0m}{2\sqrt3\,O[\sqrt{m+C_j}+C_{Jz}]}>0.
\]

最后一步只用 logK≥0、S≥(logK)/3。系数正好等于显式常数稿式(8)，未降低 K0 或增添依赖 ε 的常数；由 σ=±1 推出 |Cε|≥csharp√logK。这里 T 是完整 (rF)(JzUr−JrV) 的积分，Dε 是同一真实 F/J/Ω 的范数表达式；未用任意自由标量替代实际场。内部通用实数辅助引理的前件在同一证明中由上述实际证书支付。

勘误：原显式常数稿 §4 的“两个范数均≥γ²mS/2”应读为“两个平方范数”。既有正式目标一直采用正确的平方；新说明明确订正文字，旧稿与历史回执保持原样。

本轮仅连接实际函数预算和归一化下界，不自动认证完整笛卡尔 Schwartz 见证、Ω 支撑、同记录反射/平移或三个 minimax 的联合目标。静态范畴、固定 ε 下能量不统一、未声明 abs+PiQ 下界、旧 NS127/Gaussian 政策历史和并发 Ξ/Pc 原门保持。
