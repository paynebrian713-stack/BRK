# 完整伸展项的定向文献对照

核查日：2026-12-01。只核对本有限任务的消费者符号、另一方向项、椭圆轴端及标准 Hilbert 工具，不确认原创性或整篇论文正确性。

## 原消费者和经典椭圆预算

[Wei, arXiv:1508.03318v1，§2 Lemma 2.1](https://arxiv.org/html/1508.03318v1#S2) 使用 r dr dz 范数，给出 L₅(uʳ/r)=Ωz；其证明保留轴迹，展开了 ΔU 与 Ur/r 的交叉项。把该交叉项的显式表达代回平方展开，得到本轮重新推导的系数8和正的轴向导数迹项。这里的 1/√8 是本文对该恒等式的明确展开，不冒称文献直接陈述了该最优常数。

本轮进一步对原实际 Gaussian 轴迹 Uz(0,z)=H 作解析实例化，得到 O²≥2m>0；这不是把 Wei 的时间正则性结论迁移到本静态见证。

## 完整 T 必须保留两个方向

[Palasek, arXiv:2610.29012v1，式(2.6)、Lemma 2.2、§4 Lemma 4.1](https://arxiv.org/html/2610.29012v1#S4) 的 T₂ 包含 JzUr 与 −JrUz 两项；证明逐项处理，前项由 Hessian/椭圆预算控制，后项产生尺度对数损失。本文 T 的两方向结构与此一致。本轮所做是保留前项并为指定静态见证支付固定 CT，不能把 −〈j,h〉单独当作完整 T。

该文对一般场还保留外区误差。本文使用原旋流紧径向支撑的特殊见证，不能据此从一般场估计删除外区项。文中的正则性准则与本文静态恢复下界是不同命题；本轮不声称反驳或证明其对数指数最优。

## 锁定版标准库

[mathlib InnerProductSpace/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/InnerProductSpace/Basic.lean) 原始文件已读取，实际包含 `norm_add_sq_real` 与 `abs_real_inner_le_norm`。H 的冻结目标调用它们并证明原最大值阈值及正分母；没有把 Cauchy–Schwarz 或近饱和结论作前件。

G 的 Gaussian 积分和可积性使用同一锁定提交的 [GaussianIntegral.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean)，矩递推由可积全导数积分为零推导。R 的正参数原函数使用 [FundThmCalculus.lean](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean)。实际函数目标、导数、积分与 import 均以三件冻结源码及正式内核记录为准。

本次只做定向比较，没有穷尽相关文献、联系审稿人或获得外部独立认证。原论文其他文献定位保持历史原文，不据本轮读取推断原创性。
