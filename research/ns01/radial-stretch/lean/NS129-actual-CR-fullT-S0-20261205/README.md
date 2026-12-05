# 原实际 CR 与完整 T/S0：明确依赖的函数级连接

2026-12-05（UTC+8），科学基准 2280cbdf36789634dd1e4e72d533e9bacacabd27。两份新 Formal 导出时均 verified-lemma/current=true、五阶段 exit0、实际仅 Classical.choice、Quot.sound、propext：残差 `lean_883acb4179514bce946fdadf1b85e24c`；完整 T/S0 `lean_61a5786fbd9a424788b798146402f4cb`。

**本轮是两个明确条件的函数级命题，不是单份无前提重放整个历史。** [R 目标](R/target.json)逐字列出原五残差 A/B/C/D1/D2 的完整陈述，从原真实 R=j+σh 推出 MemLp 与原数值 ‖R‖²≤γ²CR，并在证明内计算五个 Gaussian 矩，保留原系数5。[S 目标](S/target.json)的四个完整函数前件是原实际 j、原实际 h、R 的实际结论和 #241 的实际 CT 结论；新证明支付完整 T 积分及实际 T=e−〈j,h〉，重放原 Hilbert 阈值证明，将原 S0 接到同一实际见证。

**S≥原 S0 时：σT/γ²≥mS/2；两实际范数及其乘积严格正；实际 |∫jh|/(‖j‖‖h‖) 位于 [1−CR/(mS),1]，任意 η>0 且 S≥CR/(mη) 时比值≥1−η。** 原 Cj/Ch/CR/CT、四项 max 的 S0、2CT、极化符号、原 r dr dz 与正轴边界保持，无2π。CR/CT/S0 在 δ/γ/σ 前定义，保留原实 C∞ 偶ρ和χ、全部平台／支撑与C0/C1界、0<δ≤1/4、γ>0、σ=±1，覆盖原 ε 校准；无剖面正性或单调性新增，无代理子午场。

R 的五前件、原 j/h 与 #241 及 Hilbert 源均本轮读回 current=true 并逐字比较。S 使用的 R、CT 是相应已验收条件命题的完整结论，外部组合有明确依赖；**CT 仍沿用 #241 的三份 P02 前件。** [范围索引](formal-index.json)、[前件回读](predecessor-current-evidence.json)、[P02读回](P02-chain-readback.json)、[来源](source-provenance.json)、[数学导读](math-guide.md)、[自审](self-audit.md)与[官方接口](literature-and-scope.md)供审阅。

两模块各有实际 [R 源](R/proof-body.txt)、[R 冻结源](R/FrozenBase.lean)、[R 生成源](R/Candidate.lean)、[R 回读](R/formal-readback.json)，及 [S 源](S/proof-body.txt)、[S 冻结源](S/FrozenBase.lean)、[S 生成源](S/Candidate.lean)、[S 回读](S/formal-readback.json)。完整 receipt／verification-result 已本地逐页重组核对，完整依赖图未下载，未重验全部 mathlib，不声称已抽取最小依赖。`python verify-export.py --output verification.json` 仅核对离线字节和范围，不执行 Lean 或刷新 current。

20 项独立精确式、8 个错误对照、153 个有限 Hilbert 场景和432个η子场景通过；有理诊断使用2≥log4，正式目标保留精确log4。它们不代替普遍形式证明，不是原物理场的替换。[执行史](execution-history.json)保留 11 Explore、2 Formal、2 准备的实际源／日志／阶段测量，包含故意未完成的前缀诊断和资源失败；它们不是证书或数学反例。新源与目标限额、编译器、CPU／心跳／隔离政策不改，无宿主 Lean。完成阶段用户 CPU 620.321435 秒、charged CPU 620.321435 秒，未知测量 []；模型tokens／父进程CPU为null，旧前件和缓存／监督成本不伪作本轮测量。

下一项把原统一 K 选择、γ 校准、实际 O 和非退化分母接入归一化见证。单份无前提部件重放、全 Schwartz P02、全K归一化、完整记录／三类 minimax／整篇与 NS 联合认证仍开放。原量词、静态／固定ε非统一能量、旧NS-127/Gaussian政策与修复史、并发Ξ #198/#199/#204及Pc原门保持，新支付0、五生产根／消费者未结。不宣称独立同行评审或确认原创性。
