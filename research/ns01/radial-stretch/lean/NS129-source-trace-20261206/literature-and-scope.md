# 本轮的一手来源对照

2026-12-06（Asia/Shanghai），mathlib 固定 fc4f59e577feb1a4956671bc04ac18aaaf8cd842。本轮核对 Fourier/FTC/Fubini 的实际接口及原径向能量证明，不作完整新颖性检索。

- [SchwartzSpace/Fourier.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean)：真实 Schwartz Fourier 与平方积分等距。内部 F 子结论使用实际 Real.fourier_deriv 及 Schwartz Plancherel；Fourier 标准结论不声称为本项目的新定理。
- [Integral/Prod.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Prod.lean)：在实际可积性下使用 integral_prod_symm、integral_prod_right。正半轴 r dr 与轴向 Lebesgue 的乘积角色固定；这里没有免费的 sup/积分交换。
- [IntegralEqImproper.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntegralEqImproper.lean)：内部 R 使用真实无穷远极限和导数可积的 Ioi FTC，边界不是形式删项。
- [FundThmCalculus.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean)：重放 S 中经典轴商及 R 中商的实际近轴控制。经典轴值和物理加权可积性分别支付。
- [Tao, 245C Notes 2](https://terrytao.wordpress.com/2009/04/06/the-fourier-transform/)：Fourier 导数乘子、Plancherel 和尺度变换属于标准分析背景。本轮新增核验对象是这些标准工具对同一个 U、经典轴源和已固定消费者的实际组合；没有据此确认全局最近文献、原创性或最优常数。

内部径向能量来源是 #279/#282 的真实平方核与全半径迹；本轮读取 #282 C 精确目标和完整源，对所需子结论重新验收。#285 B 的所有真实场前件由 #288 O 与 #296 S 支付，但旧总定义行与经典行只在 r>0 对应。有限 Gaussian 计算用于精确核对和错误对照，新的普遍目标不限制为 Gaussian 类。

原三维 U/轴条件/H=Omega_z、原 P02/W/全类上界/三个 minimax 的完整形式组合仍是另一层义务。保留原解析候选、NS127 与 Gaussian 依赖修复历史，不宣称整篇 Lean/NS、外部同行评议、原创性确认或 sqrt3 最优。
