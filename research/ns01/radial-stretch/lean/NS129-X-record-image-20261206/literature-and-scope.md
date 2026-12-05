# 本轮的一手来源与范围对照

本轮新增的是原实际对象之间的有限连接。两点恢复下界直接由实数绝对值和三角不等式证明；记录像采用通常的 Set.range/Subtype。一般原理、Schwartz 概念及闭支撑的基本性质不登记为原创发现。

[mathlib 固定版本的迭代导数定义](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/IteratedDeriv/Defs.lean) 是本轮实际查阅的一手软件来源。`iteratedDeriv_succ` 和 `iteratedDeriv_one` 支付二阶迭代导数与两次 deriv 的等价；iteratedDeriv 的实际定义经由高阶 Fréchet 导数，不能假定两个表达式可定义相等。实际证明在固定 Lean 4.36.0/mathlib commit 下验收，不用浮动在线文档代替冻结版本。

[原统一 K 与归一化下界](../NS129-uniform-K-normalized-20261205/math-guide.md)、[原实际三维 Schwartz/div-curl](../NS129-cartesian-witness-20261205/math-guide.md)、[原完整记录反射](../NS129-record-reflection-translation-20261205/math-guide.md) 是本轮的直接研究来源，分别保留其明确旧输入。它们是内部研究与形式证据，不是独立文献对本稿的认可。[平移衰减](../NS129-translation-decay-20261206/math-guide.md) 只作保留上下文，未被本包重新标为新成果或未经三维接入就升级成 XC 的平移闭合。

与原论文候选的对照：本步把“见证满足预算”拆开核对到实际 Geo、Valid、严格正 D 和真正记录像；参数仍是原统一选择。两个带符号消费者完成该子类上的条件两点连接；第三个绝对值消费者、全体原 X 与参数化子类的完整形式包含、原 inf/sup 的全部组合及上界仍需各自验收。本步不重写原 v0.2/FREEZE 或 P01–P08，不改变 eta 和两平方范数结论。

没有完成新的穷尽新颖性检索、独立同行评审或整篇联合形式认证。原 NS127/Gaussian 阻塞及修复历史、静态/能量边界和并发 Xi/Pc 原门保持；没有由术语相似性登记跨领域等价或生产债务结算。
