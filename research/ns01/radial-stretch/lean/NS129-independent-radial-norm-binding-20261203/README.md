# 实际径向两范数与定量绑定

2026-12-03。本轮新验收为实际 I₂、I₃ 的原 E₂/E₃ 估计：正式任务 `lean_1015f5fda1d74276867624ef21428708`，当前快照 verified-lemma/current=true，五阶段 exit0。`target.json`、实际 `FrozenBase.lean`、`Candidate.lean`、原提交体和日志保留。

[解析绑定](independent-norm-binding.md)从原实际 j、h 分别复算原 Cj、Ch 与正分母；完整 j/h 和分母的形式拼接仍未验收。j 冻结目标及三次资源受限源／日志可恢复；修正差异是未执行草稿。旧角平均回查仅历史接受，没有被升级。

[自审](self-audit.md)、[文献对照](literature-check.md)、[精确检查](independent-audit.json)、[执行历史](execution-history.json)、[正式索引](formal-index.json)分别说明证据范围。总计 2 次准备、7 次 Explore（3 编译失败、4 资源受限）和 1 次 Formal。已完成阶段 user CPU 合计 499.014290 秒，验证 wall 合计 626.069476 秒；模型 tokens 未知。

只读复核：`python verify-export.py --output verification.json`；若同时检查原仓库来源，添加 `--repo <BRK仓库路径>`。该入口只检查字节、目标与记录，不执行 Lean 或刷新在线证书。`python independent-audit.py` 重算 30 项精确式。需要 SymPy；不自动安装依赖。

通过 BRK 既有 get_lean_task／get_lean_attempts／read_lean_artifact 接口按正式索引回查当前状态与完整工件。完整原收据已本地 7 页重组并核 SHA；公开包保留定位和有界回读，未下载全依赖图。验证不等于独立同行评审、原创性确认、消费者绑定、五根结清或完整 NS。

本轮源基准 212c3d01ced4，整合基准 a9e4d5d2495daa585b98efb8be55ccdef9b1803c；并发 #198/#199 的原门内侧方差／真实历史差额和 Ξ v0.62 保留。
