# 定向原文与官方来源

本步支付原稿已有 CT 误差界的实际函数／物理积分连接，不主张新的解析不等式或确认原创性。原 manuscript-v0.2-explicit-constants-20261129.md 的式 (5) 使用 CT=2C0 CJz O/√8，本轮常数完全相同；原三类 minimax、全类 Fourier/Hankel 上界和外部文献定位不因这一子引理升级。

直接研究来源为 main de4b6f26bcaf5037dfe13723f5e62d4bc859b033 的 #223 原 Jz、#221 原 M/λ 及 #240 P02 连接。三项实际冻结目标与真实源重新读取，并与仓库原件比较；新源实际重放 #223，所需点态推导从 #221 明确节选而非假设其预算。

接口核对固定在 mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842 的官方源码：

- [L2Space](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L2Space.lean)：真实 L² 内积积分公式，用于 Cauchy–Schwarz 及范数平方连接。
- [LpSeminorm.Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/LpSeminorm/Basic.lean)：MemLp.mono 与真实可积支配；不会把 toReal 的默认值当有限范数。
- [Bochner.Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Bochner/Basic.lean)：真实积分、a.e. 传递与积分单调性。本轮在输出结论中明确给出 Integrable。

这些是实际使用的标准分析接口来源，不是对整稿的外部认证。本轮未扩充面向原创性的文献检索，不宣称独立同行评审或整篇 Lean。单份无前提 P02/CT、全 Schwartz P02、完整 T/S0 组合及 NS 仍保留其未结边界。
