# 定向来源与复用边界

2026-12-04。科学来源为[原P02/P03轴端稿](../../manuscript-v0.2-p02-p03-axis-audit-20261129.md)、[原显式C_T常数](../../manuscript-v0.2-explicit-constants-20261129.md)及[有限核#226](https://github.com/paynebrian713-stack/BRK/pull/226)。本轮在新冻结目标内真实重放局部微分与通量代数，旧task ID只作来源，不是公理。

已定向读取固定mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842 的以下官方源码：

- [IntervalIntegral/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean)：norm_integral_le_of_norm_le_const以实际积分推出轴商界。
- [IntegralEqImproper](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntegralEqImproper.lean)：integral_eq_zero_of_hasDerivAt_of_integrable要求原函数与导数均可积，由此推出导数积分为0。本链分别由W²证明两项可积；未把边界极限放在前件中。该源码作者Anatole Dedecker、Bhavik Mehta，Apache2.0。
- [FTC](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean)与[Prod](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Prod.lean)：有限径向FTC及两个方向的Fubini。API按实际固定版本及Formal回执核对，未以滚动文档代替工具链。

全实轴FTC、Hölder、Fubini、径向正则迹与积分分部积分均为标准分析工具。原稿已有Fourier形式轴端项；新实空间全局化不构成发现原稿漏项。当前未穷尽全套轴对称椭圆估计文献，也不确认该一般恒等式或整篇静态minimax定理原创。

本轮Formal范围以精确目标为准：给定明确包络和支撑的通用梯度jet真实加权积分。原U的具体输入、μ下Lp范数运输、实际Ω_z和C_T/S0仍是独立组合义务。没有联系外部审稿人，不称为独立同行验收。
