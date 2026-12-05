# 定向标准来源与接口审查

原对象、参数及解析连接来自 [v0.2](https://github.com/paynebrian713-stack/BRK/blob/ff52d0f9324b3119dc5ac2a41506e22d50c6678f/research/ns01/radial-stretch/manuscript-v0.2-20261129.md) 和 [Cartesian实际绑定解析证明](https://github.com/paynebrian713-stack/BRK/blob/ff52d0f9324b3119dc5ac2a41506e22d50c6678f/research/ns01/radial-stretch/lean/NS129-cartesian-record-integrability-20261203/manual-binding-proof.md)。本轮将原旋流的光滑/全阶衰减、同背景全场div/curl、物理Ω、闭支撑及旋转关系接入受控冻结目标，没有主张新标准不等式或确认原创性。

官方 mathlib 固定为 fc4f59e577feb1a4956671bc04ac18aaaf8cd842：

- [SchwartzSpace.Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean)：实际定义包含完整 Fréchet 导数与任意空间权重；one_add_le_sup_seminorm_apply、compCLM、坐标乘法和向量线性组装服务该定义。
- [SchwartzSpace.Deriv](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/Deriv.lean)：真实偏导/Fréchet导数闭包。没有以有限轴端jet代替C∞或Schwartz。
- [SchwartzSpace.CompactSupport](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Distribution/SchwartzSpace/CompactSupport.lean)：紧支撑与Schwartz标准关系。新证明的横向紧支撑乘轴向Schwartz预算在实际候选内支付，没有从文档引用直接假定三维结论。

旧背景证书与被重放的Hp0/Cp0/Sk0辅助源按当前任务、目标、源码及不可变Git版本核查。它们来自同一研究流程，不是外部同行审稿。检索到的候选 Gaussian/Deriv 文件不存在，404只记录为查找失败；证明未依赖该文件，而从已接受原背景和轴值构造真实一维Gaussian。

这是定向接口与原证明对照，不是全领域原创性调查，不代表独立同行评审、重新验证全部mathlib、最小化依赖或完整NS认证。
