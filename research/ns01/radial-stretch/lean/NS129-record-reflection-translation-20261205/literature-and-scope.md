# 定向文献与原证明接口对照

原定义取自不可变 main 2725b743041bf08b5df4130881c052c64ab5edce 的 [v0.2](https://github.com/paynebrian713-stack/BRK/blob/2725b743041bf08b5df4130881c052c64ab5edce/research/ns01/radial-stretch/manuscript-v0.2-20261129.md)、[完整记录反射](https://github.com/paynebrian713-stack/BRK/blob/2725b743041bf08b5df4130881c052c64ab5edce/research/ns01/radial-stretch/lean/NS129-full-record-reflection-20261201/manual-full-record-proof.md)和[全字段解析证明](https://github.com/paynebrian713-stack/BRK/blob/2725b743041bf08b5df4130881c052c64ab5edce/research/ns01/radial-stretch/lean/NS129-record-fibers-20261201/manual-record-fiber-proof.md)。本轮将其中原Π平移及实际两尺度反射连接到新的精确有限冻结目标，不提出新的Fourier歧义机制。

[Bendory–Beinert–Eldar, Fourier Phase Retrieval: Uniqueness and Algorithms, arXiv:1705.09590v3](https://arxiv.org/html/1705.09590v3)，§3.1明确讨论平移与共轭反射保持Fourier模的经典歧义。该文主要讨论离散信号；本文的连续实值逐径向形式由实际Fourier积分换元独立支付，不把离散结论直接当连续证明。完整Ω、实际物理能量与N、Q_R、完整伸展T以及原对数见证的相容性都超出仅有Fourier歧义的陈述。本轮核查不证明这些结合的原创性。

实际形式环境固定为 mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842。新L重放旧Candidate内D/F/I的实际证明，其中所用[轴向导数平移](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/Deriv/Shift.lean)、[Haar积分换元](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Group/Integral.lean)和真实eLpNorm/保测接口以实际源和内核接受为准。源切片按精确去缩进子串和哈希核对，不从标准文献中假定待证的全记录结论。

为评估替代路线还读取了同版本TemperateGrowth/Schwartz接口；最终目标未依赖新“径向权测度自动温和增长”的假设，也未把产品最大范数转换成物理能量值。此为定向标准来源和原证明的范围审查，不是全领域原创性调查、独立科学复现、完整mathlib复验或完整Lean/NS认证。
