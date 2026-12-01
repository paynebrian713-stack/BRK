# 本轮定向文献和库接口对照

2026-12-01。本轮增量为原具体场的可积性输入，所用Gaussian、有限乘积及紧区间方法均为标准方法，不作为原创性主张。这里不重标前轮文献审查范围。

固定mathlib commit fc4f59e577feb1a4956671bc04ac18aaaf8cd842，已读回以下主源：

- [GaussianIntegral](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean)：真实Gaussian及多项式乘Gaussian的可积性，用于轴向L1、平方可积及G₄的平方；前轮G的导数/伸缩/矩结果实际重放。它不自动证明径向截断乘积或三维场覆盖。
- [L2Space](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L2Space.lean)：MemLp₂与真实平方积分的接口。新证明分别给出可测性、各因子平方可积性和乘积积分，不把范数预算作为自由标量前件。
- [LpSeminorm/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/LpSeminorm/Basic.lean)：memLp_top_of_bound及MemLp.mono'要求的实际可测性和a.e.界均显式支付。
- [Measure/Prod](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/Prod.lean)：a.e.乘积性质位于MeasureTheory.Measure命名空间；radial几乎处处正半径经该接口转移至真实μ，而非使用全轴点态替代。
- [Haar/NormedSpace](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/Haar/NormedSpace.lean)：Integrable.comp_div在非零比例下给轴向切片的可积性。L²伸缩的Jacobian保留在前轮G中，两种接口各按精确陈述使用。
- [ContDiff/Deriv](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/ContDiff/Deriv.lean)：ContDiff.deriv'的阶数为n+1到n，C²到C¹使用显式阶数转换；不是为让形式证明通过而降低实际导数要求。

原v0.1a、FREEZE、v0.2、完整记录反射目标和原q/Y、f/g定义逐项对照。χ的原C∞规格涵盖本轮所需C¹，ρ的原完整cutoff量词保留。原幅度、η与ε/K量词、Gaussian规范和测度不变。定向库对照不能替代NS文献完整检索、独立同行复核、原创性确认或整篇形式认证。

