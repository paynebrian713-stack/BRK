# 有针对性的一手来源对照

2026-12-06（Asia/Shanghai）。对照目的为核对标准分析事实及本轮实际形式接口，不作穷尽原创性检索。mathlib版本固定为fc4f59e577feb1a4956671bc04ac18aaaf8cd842，实际源码路径/内容哈希另存索引。

- [SchwartzSpace/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean)：实际SchwartzMap定义、联合迭代Fréchet半范数及one_add_le_sup_seminorm_apply；compCLM给出真实仿射轴向切片。定理不是从每行单独Schwartz得到联合一致控制。
- [TemperateGrowth.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/TemperateGrowth.lean)：实际Lebesgue可积负幂，用于本轮支配；依赖名称为MeasureTheory.Measure.integrable_pow_neg_integrablePower，不是归于MeasureTheory顶层的同名常量。
- [ParametricIntegral.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/ParametricIntegral.lean)：hasDerivAt_integral_of_dominated_loc_of_deriv_le的可测、输入可积、统一可积导数界和实际HasDerivAt前件均在J内支付，没有假定其结论。
- [SchwartzSpace/Deriv.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Deriv.lean)、[Fourier.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean)及实际FourierTransformDeriv源码：r方向是Fréchet导数求值，z方向是实际derivCLM；O用原生2pi i xi导数公式两次，非新定义的谱导数。
- [Tao, 245C Notes 2（2009）](https://terrytao.wordpress.com/2009/04/06/the-fourier-transform/)，Schwartz定义、Exercises34–38及Theorem43：提供半范数拓扑、Fourier保持Schwartz和Plancherel的标准背景。本轮采用其相同的负指数2pi convention。对保留变量的统一支配、轴条件和当前源算子的具体衔接是本轮逐项推导/核验；不能因一般标准定理存在就跳过实际接口。这里不是声称新的Fourier保持Schwartz定理。

Tao相关段落已实际读取；初步搜索中的MIT讲义全文未能取得，不用其未读内容支持结论。UCLA另一本加权不等式讲义虽取得但与本轮接口不直接相干，不据此补充权威。本轮未重做原轴对称涡量文献的全面首创性检索，也未将局部形式验收升级为对原稿全部结论的确认。
