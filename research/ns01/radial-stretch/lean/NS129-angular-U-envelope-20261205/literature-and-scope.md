# 定向官方来源与范围

2026-12-05。原定义沿用[论文v0.2](../../manuscript-v0.2-20261129.md)§2、[FREEZE](../../FREEZE.md)、[#236导数输入](https://github.com/paynebrian713-stack/BRK/pull/236)及[#231物理范数桥](https://github.com/paynebrian713-stack/BRK/pull/231)。原Y为复Gaussian角平均；已有D*/V*的L²证明只覆盖所声明实际函数，不自动支付本轮六个真实导数的支配关系。旧任务ID不是公理，旧策略回执未升级。

本轮定向读取锁定mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842的官方源：

- [ExpDeriv](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/ExpDeriv.lean)：HasDerivAt.cexp与ContDiff.cexp用于原复Gaussian的实际导数及光滑性。
- [Complex/RealDeriv](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Complex/RealDeriv.lean)：HasDerivAt.real_of_complex将复曲线的实部与真实实导数连接。
- [Complex/Trigonometric](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Complex/Trigonometric.lean)：Complex.norm_exp给exp(s²−z²)的实际模，避免把上界exp(|w|²)错当轴向衰减。
- [ParametricIntervalIntegral](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/ParametricIntervalIntegral.lean)：紧角区间的真实参数导数；每次径向求导支付cosθ。
- [GaussianIntegral](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean)：integrable_rpow_mul_exp_neg_mul_sq用于逐个Gaussian矩的真实可积性。
- [ContDiff/Deriv](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/ContDiff/Deriv.lean)：原ρ的前两导数连续，允许在[0,2]取有限实际最大值。
- [IntervalIntegral/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean)：norm_integral_le_of_norm_le_const将点态核界接为角积分的二倍粗界。
- [Deriv/Mul](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/Deriv/Mul.lean)：const_smul/smul_const等标准标量作用求导规则；在实目标中通过smul_eq_mul保持原乘积。

这些是标准微分学、紧参数积分与Gaussian矩工具；本轮不以它们主张原创性。核验是内部解析自审、有限精确计算与实际形式回执，非外部独立同行审稿。未进行全面轴对称椭圆估计文献搜索。完整P02组合、C_T/S0、Cartesian径向提升、全记录/minimax及NS保持各自未结范围。
