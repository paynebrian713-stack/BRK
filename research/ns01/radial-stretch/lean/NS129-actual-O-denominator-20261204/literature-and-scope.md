# 本轮定向原始文献与接口对照

下列接口均锁定实际验证环境的mathlib提交 fc4f59e577feb1a4956671bc04ac18aaaf8cd842。它们说明所用数学工具及前件，不提供BRK整篇理论的原创性结论。

- [ParametricIntervalIntegral](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/ParametricIntervalIntegral.lean)：有限角区间上的实际参数求导与连续性。原核及qs/qz/qsz的联合光滑性和实际导数在证明中给出；不能把微分移入积分视为无前件规则。
- [Deriv/MeanValue](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/Deriv/MeanValue.lean)与[LocalExtr/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/LocalExtr/Basic.lean)：原环带临界点及沿z导数恒零所对应的常值性。原函数的实际可微/连续前件均支付；这不是NS时间轨道的唯一性或动态延拓定理。
- [WithDensity](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/WithDensity.lean)、[Prod](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/Prod.lean)与[OpenPos](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/OpenPos.lean)：先恢复几乎处处的切片性质，再用r>0处密度非零以及开域连续性恢复逐点等式。原径向测度在负半轴不是全支撑；不能直接套用全空间连续函数的AE唯一性。
- [GaussianIntegral](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean)：实际多项式Gaussian可积性。本轮仅需有限性，不据此重算或替换原Cj/Ch锐常数。
- [LpSeminorm/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/LpSeminorm/Basic.lean)与[L2Space](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L2Space.lean)：常数在无限Lebesgue测度上的L²条件、eLpNorm为零与AE零的等价，以及有限性后的toReal严格正性。无穷eLpNorm转实数的总定义不能用来跳过L²前件。

本轮对照重点是O与原Dε的实际绑定；不重新声称完成领域优先权检索。原论文的公开NS前沿与锐性文献对照保留既有版本，不能由本次库接口核查自动升级。形式核验、内部复算、独立同行评议与原创性确认分别验收。
