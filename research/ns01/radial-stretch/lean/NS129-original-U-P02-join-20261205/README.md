# 原固定 U 的 P02：精确三证书条件连接

2026-12-05（UTC+8），基准 main 8128fef6b21423482a2aa0fc33d5633b27746734。Formal `lean_b7ae9f797fdb4489becf6d0c118400e0` 导出时 verified-lemma/current=true，五阶段 exit0，实际仅 Classical.choice、Quot.sound、propext。

新[冻结目标](target.json)是 **J→E→P→B**：J、E、P 逐字嵌入 #236 原角平均正则／轴／支撑／正半轴 Ω 联结、#239 原六导数公共 L² 包络、#231 物理范数桥的完整目标。对原任意实 C∞ 偶 ρ，B 给出原真实 U 的 Ωz、A3U、Ur/r 属于 L²(r dr dz)、轴迹平方可积，及

**‖Ωz‖²=‖A3U‖²+8‖Ur/r‖²+2∫|Uz(0,z)|²dz，故 ‖Ur/r‖≤‖Ωz‖/√8。**

**新验收仅覆盖有三前件的条件连接。** 三前件各自本轮 current=true，实际冻结目标、真实源与仓库逐字匹配，见[依赖回读](predecessor-current-evidence.json)与[文本摘要](predecessor-statement-matches.json)。它们与连接的外部 modus ponens 组合是明确可审阅的证书链；本轮未在一个 M5 证明内无前提重放三份证明，`unconditional_original_U_P02_replayed=false`、`actual_P02_complete_formal=false`。任务 ID 仅是来源，未当作公理。

原全部 ρ 量词及角平均／真实 deriv／分段 Ω 保持；E 的 W 由同一 ρ、同一六导数构造，存在常数在所有 r,z 之前，不添加 ρ 正性、单调性或分离变量代理。J 的 Ω 联结仅用于 r>0，先证明物理测度下几乎处处等式，再传递 MemLp 与范数；轴线零测不删除正 2Tr。µ 无 2π。原轴迹解析值为 3√(π/2)，仅属内部符号复核，非本次 Lean 输出。

[数学导读](math-guide.md)、[自审](self-audit.md)、[官方接口对照](literature-and-scope.md)、[提交体](proof-body.txt)、[实际生成源](Candidate.lean)、[冻结源](FrozenBase.lean)、[正式回读](formal-readback.json)、[范围索引](formal-index.json)和[工件摘要](artifact-hash-checks.json)可审阅。完整 receipt／verification-result 已本地逐页重组核对，完整依赖图未下载，未重验全部 mathlib。`python verify-export.py --output verification.json` 为离线字节／范围核查，不执行 Lean，也不刷新在线 current。

19 项独立精确式和 8 个错误对照通过；[实际执行史](execution-history.json)保留 3 Explore、1 Formal、1 准备的源与日志。前两次 Explore 暴露并定位错误 API 字段，v3 实际修正；诊断版本不当作证书或数学反例。M5 限制与隔离不改，无宿主 Lean。完成阶段用户 CPU 68.262894 秒，charged CPU 68.262894 秒，未知测量 []；模型 tokens／父进程 CPU 保持 null，前件历史成本不算本轮。

下一数学项连接原实际旋流／Jz 的物理积积分，构造实际 CT；不得只填标量预算。单份无前提 U-P02 重放、全 Schwartz P02、CT/S0、完整 Cartesian／记录／minimax／NS 及整篇 Lean 仍开放。原三类 minimax、全部量词／常数、静态／固定 ε 非统一能量、旧 NS-127/Gaussian 政策与修复史、并发 Ξ #198/#199/#204 及 Pc 原门保持；新增支付零，生产五根／消费者未结。不宣称独立同行评审或确认原创性。
