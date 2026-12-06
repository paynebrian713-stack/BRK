# 定向一手来源对照

查阅日期2026-12-06（Asia/Shanghai）。本轮核对变换规范、真实L²积分与原迹估计的关系，不是穷尽文献或原创性确认。

[Palasek 2610.29012v1，Lemma 3.2、4.1](https://arxiv.org/html/2610.29012v1) 使用Fourier/Cauchy–Schwarz和Plancherel控制所有柱面截面，再与W积分及外区项合成对数伸展上界。本轮只给实际一维Fourier与条件物理截面连接，未形式验收其全部原场正则、W或时间论证；上界和变换路线有经典先例，不主张新颖。

[Wei 1508.03318v1，Lemma 2.1](https://arxiv.org/html/1508.03318v1) 的椭圆关系L(U)=Omega_z和柱面测度为原源识别提供背景。本轮把该识别保持为B的正半轴输入，未以经典论文引用替代原全类U的实际形式证明，也不据本静态结果改写时间正则性结论。

工具链为mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` 与Lean4.36.0，读取其实际固定源并记录Git blob/内容哈希：

- [SchwartzSpace/Fourier](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean) 构造实际Schwartz Fourier连续线性映射及平方积分Plancherel；F无对应输出前件。
- [FourierTransformDeriv](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Fourier/FourierTransformDeriv.lean) 的Real.fourier_deriv给2pi i xi；[FourierTransform](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Fourier/FourierTransform.lean) 明示负2pi指数规范。
- [Integral/Prod](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Prod.lean) 的integrable_prod_iff与Fubini用在已支付的实际可测/可积函数上；[WithDensity](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/WithDensity.lean) 的绝对连续性把正半轴识别传到radial的a.e.。
- [Gaussian/FourierTransform](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Gaussian/FourierTransform.lean) 支持独立诊断所用Gaussian公式的规范核对；它不构成F/B的Gaussian前件，脚本也不读取该源码。

本轮形式工作是明确函数、量词和实际预算的连接，未对Fourier/Plancherel、经典迹原理或指定记录的原三类minimax组合确认原创性。原解析闭合候选及全篇文献审查边界保持。
