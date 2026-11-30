# 有针对性的标准文献与实现对照

对照日期：2026-12-01。只核对本轮直接使用的标准分析工具，没有完成文献穷尽、查新或原创性确认。以下原始源码均实际读取自检查环境锁定的 mathlib 提交 fc4f59e577feb1a4956671bc04ac18aaaf8cd842；宿主另一份 mathlib 仅用于接口检索，不把它的全部字节宣称为该提交。

| 步骤 | 原始来源 | 对照结果与限制 |
| --- | --- | --- |
| 多项式乘 Gaussian 的可积性 | [GaussianIntegral.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean) 的 integrable_rpow_mul_exp_neg_mul_sq | 保留 b>0、幂次大于 −1。B 对实际 A′、H、D*、z²H、BV* 与实际伸缩证明 MemLp，没有将待证归属或积分数值当作输入。 |
| 径向密度积分 | [ContinuousLinearMap.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Bochner/ContinuousLinearMap.lean) 的 integral_withDensity_eq_integral_toReal_smul | 该引理位于根命名空间；临时源码的 MeasureTheory 前缀已纠正。实际 ENNReal.ofReal r 支付密度可测性与几乎处处有限性。 |
| 乘积平方积分 | [Integral/Prod.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Prod.lean) 的 integral_prod_mul | 对应原 radial.prod volume。先支付因子 MemLp 与可积分的平方支配，不以未支付可积性的形式积分冒充物理范数。 |
| 实际 Lp.toLp 范数 | [L2Space.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L2Space.lean) 的 L2.inner_def | C 从实际 inner 与 toLp 的几乎处处代表证明范数平方等于平方积分，并在同一通用命题内给 γ² 缩放。 |
| 五项平方和 | 有限实数平方展开 | 直接证明 5∑t_i²−(∑t_i)²=∑_(i<j)(t_i−t_j)²。没有依赖 imports 中不存在的通用 Chebyshev 名称，不把标准因子 5 称为新的流体锐常数。 |

本轮重新编译实际角平均、实际求导、Gaussian 伸缩和径向预算；旧任务 ID 只承担来源追溯，不能自动导入为新定理。方法是标准求导、Gaussian 可积性、乘积积分及有限 Cauchy–Schwarz。本轮交付是将这些工具绑定到原对象并核查量词、符号、尺度和证据范围，不是方法首创性的确认。
