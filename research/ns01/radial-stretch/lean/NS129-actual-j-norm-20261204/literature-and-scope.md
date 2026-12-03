# 本轮原始接口与范围对照

本轮接续 #201 的实际 j 目标，只处理数学证明的完整形式拼接及具体编译阻塞。没有重新进行 NS 全前沿检索，也没有由编译通过推断文献原创性。

- [锁定 mathlib GaussianIntegral](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/SpecialFunctions/Gaussian/GaussianIntegral.lean)：实际多项式 Gaussian 的可积性与 integral_gaussian。辅助递推使用可积导数零积分，导数及原函数可积性都在证明内支付。
- [锁定 IntegralEqImproper](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntegralEqImproper.lean)：integral_eq_zero_of_hasDerivAt_of_integrable 的应用范围是这两个实际 Gaussian 函数，不把任意形式导数的积分自动设零。
- [锁定 Haar/NormedSpace](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/Haar/NormedSpace.lean)：非零伸缩的积分换元带逆伸缩因子；δ>0 保证 δ⁴ 非零。对应 Aℓ′ 平方积分是 δ⁴I。
- [锁定 Integral/Prod](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Prod.lean)：两个实际平方张量的乘积积分分离及实际 L² 乘积的 L¹。反射读的是完整正半轴乘全实轴测度；没有引入不对称 z 截断。
- [锁定 L2Space](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/L2Space.lean)、[LpSpace/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/LpSpace/Basic.lean)：以真实 MemLp、toLp 的 a.e. 等式和 Hilbert 内积连接 eLpNorm.toReal² 与 ∫j²。来源里的通用接口不是目标已成立的替代物。

Lean 版本为固定 4.36.0、提交 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9；数学判断依赖实际核验范围，不依赖候选程序的进度打印。候选级 IO 只在受控 Explore 中尝试向标准输出报告位置／单调毫秒值，未读写任意文件、未启动子进程；这些诊断输出不作为可信时钟或证明证据，最终正式源已去掉该诊断。正式过程重放候选与冻结模块，并使用锁定安装的 mathlib 导入；没有重新从头核验整个 mathlib。

本轮还实读[锁定 IntervalIntegral/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean)中 IntervalIntegrable 的双限制测度定义与 integral_of_le。泛函数加法的表示、常数提取及实际导数回接均在最终证明中支付。该对照是证明接口与适用条件审查，不是 Navier–Stokes 原创性检索。

原 NS-127、旧 Gaussian 阻塞与后续修复、旧角平均的历史状态继续按各自在线回执理解。新 j 的独立命题不能自动升级 h、分母、整篇 Lean、静态 minimax 完整形式接口或生产根义务。未取得独立同行评审或原创性确认。
