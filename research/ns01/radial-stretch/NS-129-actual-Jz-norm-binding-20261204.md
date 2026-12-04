# NS-129 实际 J_z 的原 C_Jz 定量界

2026-12-04；基准a5cdb9a98f7f84ea09e02038618dd583ec768ac1，接续#221。[完整审阅包](lean/NS129-actual-Jz-norm-20261204/README.md)包含实际证明、原始定位、严格自审和文献规范对照。

从原F=γ[fA(z/ℓ)+σgB]、J=−F_z及实际J_z=deriv J推出J_z=γ[fδ⁸H(δ⁴z)−σgC]，H=(2−4z²)e^(−z²)、C=B″=(12z−8z³)e^(−z²)。真实Gaussian矩∫H²=3I、∫C²=15I、缩放及反射奇偶正交给

‖J_z‖²=γ²[(3Iδ¹²)∫f²rdr+15I∫g²rdr]
≤γ²[C0²(3I)δ¹⁰/2+15ILg]≤γ²C_Jz²。

因此原C_Jz=√[C0²m/2+15ILg]、m=3I保持，‖J_z‖≤|γ|C_Jz；原γ>0子类得到原式。原变号/非单调χ、0<δ≤1/4、全部σ²=1及r dr dz不变；L²、原Lg和导数/矩/正交在同一链实际证明，无待证预算前件，也无附加因子2。

Formal lean_b2d1adf422e74dc1b3fa8dc29fd9e1ed 导出时verified-lemma/current=true、五阶段exit0、实际仅标准三公理。25项精确式与3个错误负例通过；首次源错误、一次度量中断及同源重试完整保留，未知CPU不记0。未发现需要更改原数学常数的错误。

完整T原CT和S0组合、全部Cartesian/记录/minimax形式组合仍待。原三类minimax、静态/固定ε非统一能量、旧NS-127/Gaussian历史和并发Ξ #198/#199/#204保持，新增Pc支付零，不改变五根或生产消费者。下一有限项为实际完整T的原CT绑定，再接原S0；不是独立同行评审、原创性确认或整篇Lean。
