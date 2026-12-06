# 本轮一手来源与范围对照

平移下Schwartz空间闭合、仿射平移的导数链式法则和两点恢复误差是标准机制，本轮不将其一般原理登记为原创。新增连接限定为原实际场、预算、完整记录像与原消费者。

1. [mathlib固定版本SchwartzSpace.Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean)：实际使用`SchwartzMap.compCLM`。它需要tempered增长和控制原空间权重的反向增长界；本证明在内部支付这些条件，没有声称任意连续映射的复合都保持Schwartz。
2. [mathlib固定版本Deriv.Shift](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/Deriv/Shift.lean)：实际使用`HasDerivAt.comp_sub_const`，z-L的链系数为+1。它不把仅旋流移动改成整个背景也移动。
3. [原XC/像与带符号消费者](../NS129-X-record-image-20261206/math-guide.md)、[原完整记录反射/平移](../NS129-record-reflection-translation-20261205/math-guide.md)、[原真实积分衰减](../NS129-translation-decay-20261206/math-guide.md)是直接内部来源，分别保留其明确旧输入和证据范围，不是外部同行认可。

与原v0.2第6节的对照：只平移旋流、保持完整Pi、先固定d后取L、正分母归一化及绝对值消费者四分之一常数保持；本轮补实际平移后三维Geo/XC和真正记录像连接。完整原X上的像包含、原inf/sup及所有上下界组合仍待验收。

这里只作针对本有限连接的来源检查，不宣称完成穷尽新颖性检索、独立同行评审或整篇联合形式认证。旧稿/FREEZE与NS127/Gaussian政策和修复历史不改。
