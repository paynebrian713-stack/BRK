# 定向文献和接口对照

2026-12-01，接续前轮文献对照。本轮的增量是把完整记录及反射配对放入一个实际冻结目标，不把标准 Fourier 歧义或三角不等式作为原创性主张。

[Bendory–Beinert–Eldar, arXiv:1705.09590v3, §3.1](https://arxiv.org/html/1705.09590v3) 讨论离散 Fourier 模长的平移和共轭反射歧义。本次重新读回该节。这里的实值连续切片、单位化角频率以及全部固定 Ω/N 字段由具体 D/F/I 证明在本目标中重放，不能从该综述直接推得完整 T 或原三类 minimax。定向比较不等于完整新颖性检索或同行认证。

本轮新用的可积性接口来自固定 mathlib commit fc4f59e577feb1a4956671bc04ac18aaaf8cd842 的 [L1Space/Integrable](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L1Space/Integrable.lean)：MeasurePreserving.integrable_comp_emb 是保测可测嵌入下的可积性等价式。它在原 Lebesgue 反射上支付所有固定半径切片 L1，而不是误用一个不存在的 Integrable 方法。

[LpSeminorm/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/LpSeminorm/Basic.lean) 的 eLpNorm_comp_measurePreserving 需要显式可测性；本次由每项 MemLp 提供该前件，并使用⊤处理 Γ 的 L∞。取负不变与保测换元分别使用，避免高阶 rewrite 猜测函数参数。

[L2Space](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L2Space.lean) 的 MemLp.integrable_sq 支付真实背景和旋流的平方可积性。物理能量拆分使用合法积分加法及柱坐标正交三分量，不借用一个仅含自由能量标量的接口。

原 v0.1a、FREEZE、v0.2 和 PR #137 的 N/Π/Π_Q 定义逐项核对；本轮目标中的 Budget、Valid 分别是其数值支撑条件和可积性接口。原三维场到这些接口的全部实例化仍开放，文献不能代付它。Palasek 等已有上界的定位沿用前轮已发布对照，本轮不把其文献范围重标为完整证明或原创性结论。
