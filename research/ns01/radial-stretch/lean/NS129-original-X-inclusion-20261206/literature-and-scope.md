# 有针对性的来源对照

2026-12-06（Asia/Shanghai），本次检索只服务对象/记录像运输与物理规范，不是完整新颖性调查。

1. [mathlib PolarCoord 固定源](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/PolarCoord.lean)：实际 `Real.det_fderivPolarCoordSymm` 给 Jacobian r，`Real.integral_comp_polarCoord_symm` 给平面换元，排除的分支集合为零测集。沿 z 作 Fubini、对旋转不变欧氏平方作角积分即得到本稿原 r dr dz 规范。已逐字回读该提交，文件字节/Git blob见索引。本轮没有导入该文件或声称已把三维规范桥作为新 Lean 命题重放；它是导读解析核对的一手依据。浮动文档只用于发现位置。
2. [mathlib Deriv.Basic 固定源](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/Deriv/Basic.lean)：E 真正使用邻域等值的 `Filter.EventuallyEq.deriv_eq`，而非由轴点等值猜导数相同。新候选在固定SDK实际编译并验收。
3. [Bendory–Beinert–Eldar，1705.09590v3 §3.1](https://arxiv.org/html/1705.09590v3)：Fourier 模长的平移/共轭反射歧义是既有背景，不能把参数非唯一或记录像限制称为新发现。原稿的完整 Omega/八标量/T/PiQ 与对数尺度连接仍须具体构造支付；这篇离散综述不会自动认证本稿连续实际场消费者。

对本轮记录像包含，证明只是从实际见证同值构造像元素，再限制任意预测器；不主张此集合论原则新颖。对 Hadamard 轴恢复，导读提供直接积分推导，尚未单独核验全类 Lean 版本。对原解析上下界及 Palasek/Wei 等背景沿用 v0.2 和前轮针对性对照，本轮没有重新认证这些定理或扩大全部文献覆盖范围。

文献只支持相应基础事实；本轮新增证据是精确 E/I 目标及其实际验收。论文候选、隔离形式验收、原 NS 生产契约、数学新颖性和独立同行评议继续分别判断。
