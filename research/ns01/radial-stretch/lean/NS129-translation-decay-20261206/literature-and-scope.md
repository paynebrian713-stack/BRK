# 有针对性的文献与基础设施对照

本轮用到的数学机制是经典 L² Holder 与支配收敛，以及多项式乘 Gaussian 的衰减。G 的一般机制不是原创性主张；新增工作的准确范围是在原实际记录、固定背景、原量词和真实物理积分之间建立可检查的有限连接。

1. [mathlib，积分支配收敛的精确固定版本](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/DominatedConvergence.lean)。使用 `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`；它要求可积共同界、适当可测性、几乎处处滤子极限，并对所用滤子要求可数生成。此处是实 L 的 atTop，不是只证离散序列。文件查找时曾遇到错误路径，最终以固定 commit 的实际文件和编译验收为准。
2. [mathlib，L² 函数空间的固定版本](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L2Space.lean)。使用 L² 乘积的 `MemLp.integrable_mul` 及 `MemLp.integrable_sq` 支付 DT/DQ；径向紧支撑没有使 z 方向总测度有限。
3. [mathlib，指数函数的固定版本](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Exp.lean)。`Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero` 给各次幂乘 exp(-t) 的极限；A 将实际 (1+t)^3 展开，并另付紧区间上的有界性。这是标准渐近机制，没有假设新 Gaussian 包络。

上述链接是基础定理和软件实现的一手来源，不是对本稿三类 minimax、P01–P08 或整体原创性的外部认可。在线文档只用于发现接口；冻结 Lean 4.36.0/mathlib commit 与实际 Formal 回执约束本轮使用的代码。

与旧稿的关系：v0.2 第6节绝对值消费者的平移论证需要先固定原参数、保持背景不动，再支付共同可积支配。本轮严格补上这一有限形式连接，并加强为 Qinf 衰减和所有 R 的共同阈值；没有将反射障碍扩展为 (|C_eps|,PiQ) 下界，没有改原 eta 量词及两个平方范数渐近，也没有由静态同记录配对推出实际 NS 历史或正则性最优性。

完整新颖性检索、独立同行评审和整篇联合形式认证不在此次文献对照的完成范围。原稿既有引用与审查边界保留；本轮不依据术语相似性登记新的跨领域理论等价或债务支付。
