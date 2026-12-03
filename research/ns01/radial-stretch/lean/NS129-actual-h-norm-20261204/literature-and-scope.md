# 本轮原始文献与接口对照

本轮推进实际h的原Ch形式绑定；没有由证明工具运行推断NS原创性，也没有重新声称整个领域的优先权检索。下列来源均绑定mathlib提交fc4f59e577feb1a4956671bc04ac18aaaf8cd842。

- [Complex/RealDeriv](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Complex/RealDeriv.lean)：复可微函数限制到实轴后取实部的导数。角平均比较中的复指数核使用此真实接口；Real的继承实例与原生实例的表示需要明确匹配。
- [ParametricIntervalIntegral](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/ParametricIntervalIntegral.lean)：有限角区间上的参数积分、实际求导交换及连续性。实际核的联合连续性与角变量可积性在证明中给出，不能把形式微分移入积分当作自由规则。
- [MeanValue](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/MeanValue.lean)：原角核关于径向参数的二阶Taylor控制。利用轴处一阶导数为零，取得二次径向误差；不是任意自由V的假设。
- [GaussianIntegral](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean)与[IntegralEqImproper](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntegralEqImproper.lean)：实际多项式Gaussian可积性、基础积分、可积导数的零积分。递推的原函数及导函数可积性不能从形式积分分部自动省掉。
- [Integrals/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Integrals/Basic.lean)：角权质量、有限区间幂积分与原对数尾积分。归一化角权的质量是1，物理测度仍为r dr dz。
- [Integral/Prod](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Prod.lean)与[L2Space](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L2Space.lean)：先支付实际L²/L¹，再作产品积分、反射零交叉及eLpNorm平方桥。正半轴测度和整个轴向实线保持。

正式核验使用锁定安装的mathlib导入，不声称从头重验全部mathlib。旧角平均回执只保留其历史政策身份；本轮是否获得当前覆盖以实际正式任务、冻结目标和公理回读为准。没有独立同行评审、原创性确认、生产消费者绑定或动态Pc结算。
