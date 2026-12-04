# 原 U 的物理 P02 连接：精确陈述与推导

本轮的独立新定理是 `J → E → P → B`。J、E、P 分别是 #236、#239、#231 的完整目标文本；B 是下面的原固定角平均 U 结论。三个前件不是仅有名字的引用，也不是被声明为新的公理；它们作为命题前件逐字显示在冻结目标中。本轮 M5 仅验收这个条件连接。三份前件各自的当前验收、目标和真实源在 predecessor-current-evidence.json 中读回，并由 verify-export.py 比较。由三前件证书与连接做 modus ponens 的外部组合有明确可审阅的逻辑链；它尚不是服务端本轮无前提重放全部源的单份证书。

对任意原实值 C∞ 偶函数 ρ，假设 |r|≤1 时 ρ=1、|r|≥2 时 ρ=0，不假设 ρ 非负或单调。设

\[
Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,\Re e^{(r\cos\theta+iz)^2}\,d\theta,
\qquad y=\rho Y,\quad U=-y_z.
\]

所有 p=U_r、q=U_z、pr=p_r、pz=p_z、qr=q_r、qz=q_z 均是实际 `deriv`。令

\[
L_5f=f_{rr}+3f_r/r+f_{zz},\qquad
\Omega(r,z)=\begin{cases}0&r=0,\\-L_5y(r,z)&r\ne0,\end{cases}
\]

\[
\mu=((dr|_{r>0})\,r)\otimes dz,\quad
A_3U=p_r+p/r+q_z,\quad C=p/r,\quad O_z=\partial_z\Omega,
\quad \mathrm{Tr}=\int_\mathbb R q(0,z)^2dz.
\]

这里 µ 不含 2π。B 同时证明实际三函数 Oz、A3U、C 的 MemLp 2 µ、轴迹平方可积及 Tr≥0，并且

\[
L_5U=O_z\quad\mu\text{-a.e.},\qquad
\|O_z\|_{2,\mu}^2
=\|A_3U\|_{2,\mu}^2+8\|U_r/r\|_{2,\mu}^2+2\mathrm{Tr},
\]

\[
8\|U_r/r\|_{2,\mu}^2\le\|O_z\|_{2,\mu}^2,
\qquad\|U_r/r\|_{2,\mu}\le\|O_z\|_{2,\mu}/\sqrt8.
\]

J 给出六导数连续、真实偏导可微、pz=qr、p(0,z)=0、包含 r=2 端点的六项支撑以及 r>0 上的 L5U=Ωz。E 对同一个 ρ 和同一个 U 提供 Cρ≥1 及 W(z)=2048 Cρ exp(4)(1+z²)³exp(−z²)：W 非负且属于 L²(dz)，在 0≤r≤2 支配六导数。把这两组实际结果送入 P，取 R=2，得到真实物理范数结论；没有把 W、输出可积性、轴条件或已求得的范数作为另外的自由前件。

传递到 Ωz 前，证明中先从限制乘积测度 ν=(dr|r>0)⊗dz 获得 r>0 ν-a.e.，再用 µ=ν.withDensity(ofReal r) 获得同样的 µ-a.e. 性质。由 J 的正半轴联结得到 LL=Ωz µ-a.e.，其中 LL=pr+3p/r+qz 与真实 L5U 通过 iteratedDeriv 2=deriv∘deriv 及环恒等式相同。`memLp_congr_ae` 和 `eLpNorm_congr_ae` 分别传递可积性和范数。所有 `eLpNorm.toReal` 的有限性由实际 MemLp 保证。

另行复算说明轴项的来源。记 KR=∂r(p²−q²)、KZ=∂z(pq)，则 pz=qr 时

\[
r(L_5U)^2-r(A_3U)^2-8p^2/r=2KR+4KZ.
\]

径向边界给 (p²−q²)|∞−(p²−q²)|0=q(0,z)²；轴向通量在 P 的可积支配条件下为零。因此轴项系数为正 2。对原角平均，由 ∫sin²θ=π/2、∫sin²θcos²θ=π/8 得 q(0,z)=(2−4z²)e^(−z²)，故 Tr=3√(π/2)>0。这一精确数值只列作内部解析／符号复核，不是新 Lean 连接的输出。

轴上原始除零表达式是 (6z³−9z)e^(−z²)，z=1 时 −3/e；经典正则 L5U 的轴极限为 0，而所定义 Ω(0,z) 恒为 0。几乎处处传递不把三者的点值混为一谈，轴线 µ 零测也不消除分部积分的边界迹。

本结论仅涵盖原这族固定 U。它没有处理全 Schwartz 类的 Fourier/Hankel 规范化与上界，也没有连接实际旋流、Jz、CT 或 S0，更未认证三类 minimax、Cartesian 提升或 NS。原稿及 FREEZE 的全部量词、静态范畴、固定 ε 能量不统一边界保持不变。
