# 定向来源与证据范围

2026-12-04，本轮只审查原C_T所用P02系数及轴端处理，不重复宣布完成完整NS论文文献检索。

原科学目标来自[显式常数稿§4](../../manuscript-v0.2-explicit-constants-20261129.md)的C_T及[P02/P03轴端复核§2](../../manuscript-v0.2-p02-p03-axis-audit-20261129.md)。原稿先轴向Fourier再径向分部积分，已保留+2k²|v(0)|²。新实空间推导将其写作+2∫|U_z(0,z)|²dz，二者由酉Plancherel相容；不把原稿描述成漏掉轴项，也不据此确认已有文献的新颖性。

形式工具固定Lean4.36.0及mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842。已定向读取官方源码：

- [FTC](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean)的intervalIntegral.integral_eq_sub_of_hasDerivAt，用真实偏导支付端点差；作者Yury Kudryashov、Patrick Massot、Sébastien Gouëzel，Apache2.0。
- [乘积积分](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Prod.lean)的integral_prod/integral_prod_symm及相应可积性。作者Floris van Doorn，Apache2.0。这里Fubini仅在已证可积的有限矩形调用，不用其总定义跨越未经证明的无限域。
- [区间积分基本定义](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean)区分Ioc/Icc端点，有限矩形使用两个Ioc的限制乘积测度；Lebesgue轴/边界零测与实际通量取值分别处理。

微分乘积法则、FTC、Fubini、Schwartz积分分部积分和L∞×L²×L²的Hölder均是标准工具。本轮新增的是原对象/常数下的实空间核对、真实有限通量形式目标及C_T依赖缺口定位。17项精确复算、4个Gaussian诊断和5个错误负例的有限成功不证明全称Schwartz极限；未宣称新的普遍椭圆理论、独立同行审阅或原创性确认。

实际编译另核对了同一固定提交的[Deriv.Mul](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/Deriv/Mul.lean)公开乘积法则。单独导入Deriv.Pow不自动公开Mul/除常数规则；新目标以4个可信导入明确保留实际依赖，未靠修改环境或提高资源限制处理。
