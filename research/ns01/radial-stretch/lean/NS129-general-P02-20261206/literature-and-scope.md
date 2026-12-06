# 有针对性的原始来源对照

查阅日期2026-12-06（Asia/Shanghai）。目标是核对本轮平方核所用的边界处理、真实函数空间与原上界路线，不是穷尽文献或确认原创性。只记录对本轮有直接作用的一手来源。

1. [Wei 1508.03318v1，Lemma 2.1](https://arxiv.org/html/1508.03318v1)：采用 r dr dz 的柱面范数，计算 \((\Delta+2\partial_r/r)(u^r/r)=\Omega_z\)，再展开平方及交叉项。其轴端贡献为非负，和本轮 +2k²|v(0)|² 的方向一致。其时间解与速度恢复假设未被本轮形式证明；不能把本轮一维核反向当作该论文的时间正则性认证。平方分解和椭圆估计有经典先例，本轮不主张其新颖。
2. [Palasek 2610.29012v1，Lemma 3.2、4.1](https://arxiv.org/html/2610.29012v1)：前者通过二维 Fourier/Cauchy–Schwarz 与 Plancherel 给全径向截面控制，后者把它与 W 的积分界组合为 sqrt(log K) 伸展估计，并保留外区项。这与本轮仅轴值推论有明确差别。本文核对原 P02 拆分的合理性，不能由已核一维轴值界宣称全部上界完成；该文的隐常数表述也不替代本轮1/sqrt2的精确常数证明。完整上界及其对数阶均已有先例。

固定工具链是 mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`、Lean4.36.0。以下读取了该提交的实际源码，非浮动文档推断；Git blob和内容哈希见 literature-source-index.json。

| 固定源码 | 对本轮的实际作用 |
| --- | --- |
| [SchwartzSpace/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean)、[Deriv](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Deriv.lean) | derivCLM、真实 hasDerivAt、乘积/乘多项式/实虚部后合成、可积性及无穷远衰减 |
| [IntegralEqImproper](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntegralEqImproper.lean) | 实际半直线 FTC，需要导数可积与原函数极限；证明分别支付，而非另加前件 |
| [Topology/Order/Compact](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Topology/Order/Compact.lean) | 全局 atTop_le_cocompact，将 Schwartz 的 cocompact 衰减转为正无穷极限 |
| [L2Space](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L2Space.lean) | 实际L2内积与积分表示、实数平方/复范数平方的 MemLp 等价；防止以自由标量替代实际物理范数 |
| [Complex/Norm](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Complex/Norm.lean)、[Complex/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Basic/Complex/Basic.lean)、[Deriv/Comp](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/Deriv/Comp.lean) | 复值norm²、除实数的实虚部、真实导数与连续线性映射的交换 |

形式工作新增的是一般 Schwartz 频率核的可验收闭合源，替此前紧支撑/特定背景环节支付这一项。没有为经典平方恒等式、迹估计或上界认领首次发现。原相位恢复文献与三消费者的定量静态组合问题仍沿原稿范围；本轮未重新穷尽相位恢复文献，也未完成新增颖性审查。
