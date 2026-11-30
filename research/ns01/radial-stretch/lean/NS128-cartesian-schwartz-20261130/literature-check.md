# 原始三维场的 Schwartz 性：有针对性的文献与库对照

日期：2026-11-30（Asia/Shanghai）。沿用论文原有文献对照，不改写其原创性边界。本补充只核对本次 Schwartz 构造所用的标准分析事实和实际固定库接口。

固定 mathlib 提交：fc4f59e577feb1a4956671bc04ac18aaaf8cd842；Lean 4.36.0。在线读取与隔离环境一致的固定版本原始文件，同时查阅本地只读副本；不执行候选 Lean。

| 本次步骤 | 直接来源 | 对照结论 |
| --- | --- | --- |
| 完整 Fréchet 导数与空间权重定义 Schwartz 类 | [SchwartzSpace/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean) | 库本身采用所有 k,n 的 norm(x)^k·norm(D^n f) 有界。必须完成从坐标导数族到真实多线性算子范数的桥，不能只援引逐轴切片。 |
| 导数、固定向量求值、坐标多项式乘法及有限向量组装 | [SchwartzSpace/Deriv.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Deriv.lean)；上述 Basic.lean | 使用 fderivCLM、evalCLM、smulLeftCLM、postcompCLM 的实际定义及取值公式；不另立一个弱于 SchwartzMap 的名称。 |
| Fréchet Leibniz 有限二项式估计 | [ContDiff/Bounds.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/ContDiff/Bounds.lean) | norm_iteratedFDeriv_mul_le 需要相应平滑假设；其系数及导数阶在本次泛型紧支撑乘积桥中逐项使用。 |
| 原始二阶径向及轴向导数 | [IteratedDeriv/Lemmas.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/IteratedDeriv/Lemmas.lean)；[Defs.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/IteratedDeriv/Defs.lean) | 使用实际 iteratedDeriv、一次递推和真实 HasDerivAt 的唯一性；不存在将形式多项式自动认作实际高阶导数的额外公理。 |

这些是标准 Schwartz 分析与形式库支持。对原始 q/Y、径向圆盘表示、截断与物理轴延拓的具体匹配仍须在本候选中证明。本次不是新的系统文献检索或原创性调查，也不支持“已确认原创”“已独立同行评审”或“整篇已 Lean 认证”的表述。
