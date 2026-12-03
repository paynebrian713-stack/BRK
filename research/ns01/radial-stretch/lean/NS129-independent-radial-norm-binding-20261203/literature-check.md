# 定向原始文献与库接口对照

核对日期 2026-12-03。只核对本轮范数拼接实际用到的标准积分与范数接口，不是原创性检索或外部同行审稿。

| 对照点 | 取得的原始来源 | 本轮使用与边界 |
| --- | --- | --- |
| 全实轴 Gaussian 矩 | [NIST DLMF 5.9.1／5.9.3](https://dlmf.nist.gov/5.9) | 对正实 b，取 μ=2、ν=2n+1 并利用偶性可得全实轴矩。B²,H²,Z,KB 的具体系数仍由本轮自行展开复算；文献不证明本构造的角平均、径向界或 NS。 |
| Gaussian 归一化与可积性 | [锁定版 GaussianIntegral.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean) | 对照 integral_gaussian 与多项式乘 Gaussian 的可积性。形式运行只承诺锁定的 mathlib，不把当前默认分支搜索结果冒充锁定源。 |
| 伸缩及 Jacobian | [锁定版 Haar/NormedSpace.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/Haar/NormedSpace.lean) | integral_comp_mul_left 含逆伸缩的绝对值因子；Integrable.comp_mul_left′ 要求伸缩非零。δ>0 支付该条件。 |
| 积空间分离与合法积分 | [锁定版 Integral/Prod.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Prod.lean) | integral_prod_mul 对照实际平方张量；交叉项在解析证明中先独立保证 L¹。默认 Bochner 零值约定不替代可积性。 |
| 实际 L² 范数和平方积分 | [锁定版 L2Space.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L2Space.lean)、[LpSpace/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/LpSpace/Basic.lean) | MemLp.integrable_sq、L2.inner_def、Lp.norm_toLp 说明 eLpNorm.toReal² 与平方积分之间所需的真实 MemLp 桥。完整实际 j/h 的新桥本轮尚无接受，不以接口存在代替完成证明。 |

还打开 DLMF §7.2、§7.4；其误差函数定义与对称性不提供实际背景 V 的奇偶及近轴估计，未把这些页面当作该步骤的证明来源。h 的背景比较仍定位到原 q/Y 角平均证明和本轮解析复算，旧角平均形式任务当前仅为历史接受。

本轮没有提出新的 NS 正则性判据，也没有证明原三类 minimax 的新颖性。此前针对公开 NS 声明与轴对称文献的对照继续见仓库 2026-12-03 前沿复盘；本稿不以 Gaussian 标准恒等式重新包装为新定理。
