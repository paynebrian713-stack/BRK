# 本接口的标准来源对照

2026-12-03。此轮针对函数空间、实际积分与原对象的连接核查标准工具，不进行新的穷尽原创性检索。

Hölder 的 MemLp 乘积和 L¹ 结论是标准函数空间事实。实际编译所用 mathlib 固定为 `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`：[LpSeminorm/CompareExp.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/LpSeminorm/CompareExp.lean) 的 `MemLp.mul` 与 [L1Space/Integrable.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L1Space/Integrable.lean) 的 `MemLp.integrable_mul`。本轮实际读取这些一手源码并用相同版本完成正式验收。指示函数与几乎处处相等须使用对应接口，不能把本地记忆的旧名称当成功编译。

固定有限角区间的参数积分用该版本 [ParametricIntervalIntegral.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/ParametricIntervalIntegral.lean)。证明内部先取得实际核的 C¹ 与偏导，才对原 Y 积分求导；没有把待证导数公式放进目标前件。

横向紧支撑光滑函数乘轴向 Gaussian 的 Schwartz 性、有限维范数等价、极坐标及支配收敛均是标准分析。本轮给出实际 χ/δ/ℓ 的实例与原记录的逐项对应，并明确乘积最大范数和物理平方能量的区别，不把这些一般机制称为新定理。

原静态对数锐性论文关于 Palasek 伸展上界及 Fourier 相位歧义的文献边界继续采用原稿与 #190/#192 的对照。本步没有新增正则性指数、动力学判据或新的相位恢复不可能性；不确认完整论文原创性，也不声称已获外部同行审查。
