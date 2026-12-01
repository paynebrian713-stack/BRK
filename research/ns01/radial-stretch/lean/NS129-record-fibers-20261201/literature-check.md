# 定向文献与原规范对照

2026-12-01。本次只核对同记录反射、平移与 minimax 接口；不是完整新颖性检索。

1. [Bendory–Beinert–Eldar, Fourier Phase Retrieval: Uniqueness and Algorithms, arXiv:1705.09590v3, §3.1](https://arxiv.org/html/1705.09590v3) 的离散信号讨论包含平移和共轭反射的 Fourier 模长歧义。这里使用连续轴向、实值切片和单位化角频率核 e^(−ikz)，并在 F 冻结目标中直接证明公式。离散结果不替代连续换元；经典歧义本身不是本文的原创性主张。该综述也不证明本稿固定完整 Ω、八个 N 字段、完整 T 和对数归一化后的三类 minimax 下界。
2. 原 v0.1a、FREEZE、v0.2 和 128/129 解析闭合文件均从同一基准 main 读回。原 v0.1a 允许记录像上的全部实值预测器，故风险应允许 +∞；不能为了使用实数 sSup 而擅加有界性。M 使用 ENNReal 的完备序，有限个配对的三角不等式给直径一半，下确界仍遍历全部预测器；G=0 的原全类上界保证最后 minimax 值有限。这是直接证明，不以外部统计 minimax 文献代付。
3. mathlib 固定于 fc4f59e577feb1a4956671bc04ac18aaaf8cd842。导数使用 [Deriv/Shift](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/Deriv/Shift.lean) 的总反射、平移公式；[Deriv/Add](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/Deriv/Add.lean) 的 deriv.neg 是函数取负的导数，deriv_neg 则是 Neg.neg 本身的导数，二者不混用。函数式与逐点式的匹配已按实际编译日志修正。
4. [Group/Integral](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Group/Integral.lean)、[Measure/Prod](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/Prod.lean)、[Bochner/ContinuousLinearMap](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Bochner/ContinuousLinearMap.lean) 提供保测换元、乘积与共轭积分接口。这里 integral_conj 位于全局命名空间；Lebesgue 反射不变实例由合法的 Haar.Unique 导入提供。I 明列径向正半轴密度 r，而非全轴无权测度。

前轮的 Palasek 迹与伸展上界、Gaussian 子午构造、双平方范数及完整 T 常数对照仍在其已发布文件中，本轮不将它们重标为独立同行认证。以上文献比较不能确认原创性、完整 Lean 认证、动态 NS 覆盖或根义务结算。
