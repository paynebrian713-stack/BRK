# 定向来源对照与边界

本步处理实际 L² 证书间的连接，不作新颖性断言。原文的 Fourier/Hankel 全类上界、三类 minimax、同记录反射／平移和两平方渐近保持原证据等级；本轮没有扩大文献检索范围，不能称为再次确认原创性或全类 P02。

逐字比较的主来源是 main 8128fef6b21423482a2aa0fc33d5633b27746734 中 #236 原角平均正则／轴／支撑／Ω 联结、#239 真实六导数公共包络和 #231 物理范数桥。三项的服务端不可变目标与证明源本轮重新读取，对应各自 current=true 的正式验收。

定向官方 API 来源固定在 mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842：

- [LpSeminorm.Basic：memLp_congr_ae、eLpNorm_congr_ae](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Function/LpSeminorm/Basic.lean)。前者传递真实 MemLp，后者只传递范数；本轮两者都实际调用。
- [WithDensity：ae_withDensity_iff](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Measure/WithDensity.lean)。用于把限制乘积测度的 r>0 a.e. 结论传到物理密度测度；不提供点wise 轴联结。
- [IteratedDeriv.Lemmas](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Analysis/Calculus/IteratedDeriv/Lemmas.lean)。用于真实 iteratedDeriv 2 与 deriv∘deriv 的连接。

这些是所调用标准接口的来源，不是对本稿原创性的外部评价。本轮只下载／核查选定源码与实际验收工件；没有重新核验全部 mathlib 或下载完整依赖图。
