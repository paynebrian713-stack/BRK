# 定向官方来源与边界

2026-12-05。科学来源为[论文v0.2](../../manuscript-v0.2-20261129.md)、[原显式C_T](../../manuscript-v0.2-explicit-constants-20261129.md)及[#230全局平方核](https://github.com/paynebrian713-stack/BRK/pull/230)。本轮重放#230的精确真实偏导与积分证明，旧任务ID只作来源，不是公理。

按实际工具链mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842定向读取以下官方文件，并由本轮实际编译与Formal检验调用：

- [Measure/Prod](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/Prod.lean)：restrict_prod_eq_prod_univ将径向限制与二维条带限制识别。
- [Measure/WithDensity](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/WithDensity.lean)：prod_withDensity_left识别原乘积密度测度。
- [Integral/Prod](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Prod.lean)：实际可积后调用Fubini，交换到原全轴向/正半径积分。
- [Function/L2Space](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L2Space.lean)：实际MemLp的toLp、范数及L²内积平方识别。

上述密度运输、Fubini和L²内积均为标准测度/泛函分析工具。本轮不是全面文献新颖性检索，不确认该一般估计或论文原创性；内部自审与独立内核重构均不等同于外部同行评审。

原Angular Gaussian U的具体导数、包络、支撑、L5U=Ω_z和完整C_T/S0组合仍单独验收；未因范数桥完成而宣布这些义务结清。旧NS-127与Gaussian历史回执保持其原政策/当前性，本文不改历史收据。
