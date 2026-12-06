# 有针对性的定义与文献对照

2026-12-06（Asia/Shanghai）。本次核查聚焦风险值域、条件完备sup/inf和裁剪。没有开展完整新颖性调查，也不主张这些通用原则新颖。

- [mathlib Basic.ENNReal.Operations 固定源](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Basic/ENNReal/Operations.lean)：实际 `ofReal_iInf`、`toReal_iSup` 和 `iSup_natCast` 分别用于有限实数连接与闭合反例。`toReal_iSup` 本身也可以在无界时返回实数总定义的默认值，因此不能单独当成风险有限证据；R另外证明裁剪风险≤ofReal(2B)且非∞，再使用ofReal_toReal。
- [mathlib Basic.ENNReal.Real 固定源](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Basic/ENNReal/Real.lean)：实际 `ofReal_le_iff_le_toReal` 需要非∞，R实际支付这个条件；全体任意预测器不满足该条件。源码与固定SDK相同，非浮动网页推定。
- [mathlib 条件完备格固定源](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/Order/ConditionallyCompleteLattice/Basic.lean)：`ciSup_of_not_bddAbove`明确给无界实数iSup的总定义落到空集sSup；C在真实固定工具链核验实数情况下为0。R的所有实数sup只在裁剪和已付全类界后使用。

发现路径经过 mathlib 浮动官方文档；依据是逐字回读的固定提交源及真实验收，不将浮动文档当固定证书。Data.ENNReal路径在该版本只是转引Basic路径，索引同时保留此取得过程。

普通两点恢复下界、区间裁剪和记录像限制是通用确定性恢复原理，本轮贡献限于把原实际场/完整记录/量词接到准确冻结目标，修复可能的形式编码误用。C不是新的相位恢复现象，不是NS反例。原v0.2中Palasek上界与Fourier相位歧义文献的定位沿用其原范围；本轮没有补证全类P02或确认原三minimax组合的原创性。

论文候选、内部自审、形式范围、生产BRK根义务和外部同行评价分别判断。本轮定向核查不足以确认首创性。
