# 定向官方来源与证据范围

2026-12-05。原数学定义见[论文v0.2](../../manuscript-v0.2-20261129.md)§2、[FREEZE](../../FREEZE.md)及[#231物理范数桥](https://github.com/paynebrian713-stack/BRK/pull/231)。Ω的轴上置零定义与原O正式目标保持一致，旧task ID只作来源，不作公理。

已定向读取实际mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842的以下官方源，并以本轮隔离编译/正式回执核对实际调用：

- [ParametricIntervalIntegral](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/ParametricIntervalIntegral.lean)：ContDiff.parametric_intervalIntegral在紧角区间上给原Y的C∞。
- [ContDiff/Defs](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/ContDiff/Defs.lean)：contDiff_infty_iff_fderiv将C∞微分后保留C∞。
- [FDeriv/Symmetric](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/FDeriv/Symmetric.lean)：ContDiffAt.isSymmSndFDerivAt以真实二阶导数对称性支付混合偏导交换。
- [Deriv/Comp](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/Deriv/Comp.lean)及[Deriv/Prod](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/Deriv/Prod.lean)：原坐标曲线的链式法则与双坐标导数。
- [ContDiff/Operations](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/ContDiff/Operations.lean)：常数乘法实际使用ContDiff.mul及contDiff_const；没有ContDiff.const_mul这一API。
- [Trigonometric/Deriv](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Trigonometric/Deriv.lean)：Real.contDiff_sin/cos及对应复合引理；本轮通过官方Integrals.Basic的可信导入链补足，数学目标不改。

这些是标准微分学与参数积分工具，不是本轮原创性主张。本轮不构成全面轴对称椭圆估计文献检索，不确认论文首创，也没有外部同行审稿。二维C∞/导数/轴迹/支撑/Ω连接，与L²包络、物理范数的整体组合及C_T/S0分别验收；不升级旧NS-127/Gaussian历史收据。
