# 证据索引与原文件定位

冻结日：2026-11-28。所有路径除明确标注宿主机报告外，均相对于本包根目录。回执为本轮 MCP 实际返回 JSON 的解析后再序列化；Candidate.lean 与 lean.log 为原字段 UTF-8 LF 字节，并已分别复算 SHA-256。JSON 文件不是任务库底层行或原传输字节的镜像。

## 1. 生产契约及 Lean 任务

完整生产状态：`evidence/state.json`、`evidence/contract_record.json`、`evidence/frontier.json`、`evidence/capabilities.json`。统一 research ID `NS_INTERACTION_DEV_V01`，契约/head 见主文档及原回执。以下为已知且成功定位的七项任务（非任务库全集）。全部运行 exit_code=0，`debt_settlement=false`；未重新执行。

| 提交时刻（+08:00） | task ID / request | 证据状态 | 墙钟秒 | 用户/内核 CPU 秒 |
|---|---|---|---:|---|
| 2026-11-28T05:08:31.210528+08:00 | `lean_e7cc06dbd58a461fa83ef9fc92681f90` / `NS-121-P04C-STRETCH-LOWER-v1` | L-historical | 11.714810 | 未记录 / 未记录 |
| 2026-11-28T05:08:53.723669+08:00 | `lean_11b0ffebc0344ba8a041b470b14c60da` / `NS-121-P04C-SATURATION-v1` | L-historical | 12.053546 | 未记录 / 未记录 |
| 2026-11-28T05:39:50.724566+08:00 | `lean_5226a5919d944a30850483deac98a84e` / `NS-123-P04A-RADIAL-LOG-INTEGRAL-v1` | L-historical | 11.617780 | 未记录 / 未记录 |
| 2026-11-28T06:11:24.534069+08:00 | `lean_4f6164de9ae7462d89f689ce8ed02297` / `NS-124-P04A-CUTOFF-INSTALL-v1` | L-historical | 21.687931 | 26.25 / 4.59375 |
| 2026-11-28T06:13:57.218133+08:00 | `lean_3567f1e01bd544d6a440148052b06ab7` / `NS-125-P04A-CUTOFF-REMOTE-v1` | L-historical | 22.986059 | 28.375 / 5.015625 |
| 2026-11-28T06:35:00.039301+08:00 | `lean_39eb8a2b5d704401a082946a68725f3c` / `NS-126-P04B-PRODUCT-LIFT-INSTALL-v1` | L-current | 16.875866 | 21.5625 / 3.859375 |
| 2026-11-28T15:26:26.172863+08:00 | `lean_84d1cafdf9d144f59cf93f49dc90d8fc` / `NS-126-P04B-PRODUCT-LIFT-REMOTE-v1` | L-current | 46.713615 | 28.40625 / 10.296875 |

所有工具链 Lean 4.36.0，mathlib commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`；实际公理依赖均为 propext、Classical.choice、Quot.sound（见各声明及原日志）。对旧标量任务，单项公理记录而非逐声明表。各任务的精确声明、candidate、绑定、依赖、资源、时间及适用域保留于回执。

### NS-121-P04C-STRETCH-LOWER-v1
- task ID `lean_e7cc06dbd58a461fa83ef9fc92681f90`；state `historical-verified-lemma`；current `false`；执行开始 2026-11-28T05:08:31.314126+08:00。
- 实际作用域：conditional real-arithmetic lemma; no analytic/PDE/consumer/history/payment binding。
- [回执](evidence/lean_tasks/lean_e7cc06dbd58a461fa83ef9fc92681f90/receipt.json) · [源码](evidence/lean_tasks/lean_e7cc06dbd58a461fa83ef9fc92681f90/Candidate.lean) · [日志](evidence/lean_tasks/lean_e7cc06dbd58a461fa83ef9fc92681f90/lean.log)。
- 源 SHA-256 `8303d7149c96f112f01ee3f0f29da110599d6314414d95ed552f1471c11cde9d`；日志 SHA-256 `142e4f80ae4ee1a5ed29f00a37ed698733e2dc57562caa39ce76473dce6a1fed`。
- 验证器指纹 `437a4476da9b4ec5d3378b0fb2b3031846be2ac2f1772548172c2396b78be1a1`。
- 工具链 `Lean (version 4.36.0, x86_64-w64-windows-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)`。
- 结果 JSON 内保留全部 checked_statement（及存在时 checked_statements、definitions、actual_axiom_dependencies_by_declaration、reused_evidence）；运行字段 `{"exit_code": 0, "job_limits_enforced": true, "memory_limit_mb": 4096, "process_limit": 1, "timed_out": false, "wall_seconds": 11.714810299999954}`。

### NS-121-P04C-SATURATION-v1
- task ID `lean_11b0ffebc0344ba8a041b470b14c60da`；state `historical-verified-lemma`；current `false`；执行开始 2026-11-28T05:08:53.752300+08:00。
- 实际作用域：conditional real-arithmetic lemma; no analytic/PDE/consumer/history/payment binding。
- [回执](evidence/lean_tasks/lean_11b0ffebc0344ba8a041b470b14c60da/receipt.json) · [源码](evidence/lean_tasks/lean_11b0ffebc0344ba8a041b470b14c60da/Candidate.lean) · [日志](evidence/lean_tasks/lean_11b0ffebc0344ba8a041b470b14c60da/lean.log)。
- 源 SHA-256 `1665fa05b3159ac179b7692ea6cfe610464255bed6ae193be508c7239f66c109`；日志 SHA-256 `142e4f80ae4ee1a5ed29f00a37ed698733e2dc57562caa39ce76473dce6a1fed`。
- 验证器指纹 `437a4476da9b4ec5d3378b0fb2b3031846be2ac2f1772548172c2396b78be1a1`。
- 工具链 `Lean (version 4.36.0, x86_64-w64-windows-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)`。
- 结果 JSON 内保留全部 checked_statement（及存在时 checked_statements、definitions、actual_axiom_dependencies_by_declaration、reused_evidence）；运行字段 `{"exit_code": 0, "job_limits_enforced": true, "memory_limit_mb": 4096, "process_limit": 1, "timed_out": false, "wall_seconds": 12.053545900002064}`。

### NS-123-P04A-RADIAL-LOG-INTEGRAL-v1
- task ID `lean_5226a5919d944a30850483deac98a84e`；state `historical-verified-lemma`；current `false`；执行开始 2026-11-28T05:39:50.847502+08:00。
- 实际作用域：actual finite interval integral and Real.log, all positive a and delta; no cutoff-annulus, P04-b, PDE, NS or consumer binding。
- [回执](evidence/lean_tasks/lean_5226a5919d944a30850483deac98a84e/receipt.json) · [源码](evidence/lean_tasks/lean_5226a5919d944a30850483deac98a84e/Candidate.lean) · [日志](evidence/lean_tasks/lean_5226a5919d944a30850483deac98a84e/lean.log)。
- 源 SHA-256 `4e580723b133f2235dfea2547ad4853692f247a624faadca0c92e6a364de51dc`；日志 SHA-256 `7860b4f29cf5fbf66e8a7e34883a818b31facd62a5307e5e6fa64abd28171e53`。
- 验证器指纹 `d03a97c9110a678874241a2a1e56c32e341be7ac585423d9178701bbedede88f`。
- 工具链 `Lean (version 4.36.0, x86_64-w64-windows-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)`。
- 结果 JSON 内保留全部 checked_statement（及存在时 checked_statements、definitions、actual_axiom_dependencies_by_declaration、reused_evidence）；运行字段 `{"exit_code": 0, "job_limits_enforced": true, "memory_limit_mb": 4096, "process_limit": 1, "timed_out": false, "wall_seconds": 11.617779899999732}`。

### NS-124-P04A-CUTOFF-INSTALL-v1
- task ID `lean_4f6164de9ae7462d89f689ce8ed02297`；state `historical-verified-lemma`；current `false`；执行开始 2026-11-28T06:11:24.542517+08:00。
- 实际作用域：NS-124 theorem124.1 and124.2 with actual C1 cutoff, deriv and finite interval integrals; P04-a.1-5 only, no P04-b product-space norm/PDE/NS binding。
- [回执](evidence/lean_tasks/lean_4f6164de9ae7462d89f689ce8ed02297/receipt.json) · [源码](evidence/lean_tasks/lean_4f6164de9ae7462d89f689ce8ed02297/Candidate.lean) · [日志](evidence/lean_tasks/lean_4f6164de9ae7462d89f689ce8ed02297/lean.log)。
- 源 SHA-256 `8079f595ebc52ad2d0a3b3b3805d39b93d0ae77c797cec667c8307be33fac481`；日志 SHA-256 `cb2a707b4069f08c8223eab02a4e6491ab6db94838252c35241694922348a91d`。
- 验证器指纹 `24f98432bb752627bcf91084a7872b8ee26b44123d37fc0c97813e1697cb1dcd`。
- 工具链 `Lean (version 4.36.0, x86_64-w64-windows-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)`。
- 结果 JSON 内保留全部 checked_statement（及存在时 checked_statements、definitions、actual_axiom_dependencies_by_declaration、reused_evidence）；运行字段 `{"cpu_seconds_limit": 45, "exit_code": 0, "job_limits_enforced": true, "kernel_cpu_seconds": 4.59375, "memory_limit_mb": 6144, "peak_private_commit_bytes": 4080189440, "peak_working_set_bytes": 1839071232, "process_limit": 1, "resource_limited": false, "timed_out": false, "user_cpu_seconds": 26.25, "wall_seconds": 21.68793050000386}`。

### NS-125-P04A-CUTOFF-REMOTE-v1
- task ID `lean_3567f1e01bd544d6a440148052b06ab7`；state `historical-verified-lemma`；current `false`；执行开始 2026-11-28T06:13:57.226592+08:00。
- 实际作用域：NS-124 theorem124.1 and124.2 with actual C1 cutoff, deriv and finite interval integrals; P04-a.1-5 only, no P04-b product-space norm/PDE/NS binding。
- [回执](evidence/lean_tasks/lean_3567f1e01bd544d6a440148052b06ab7/receipt.json) · [源码](evidence/lean_tasks/lean_3567f1e01bd544d6a440148052b06ab7/Candidate.lean) · [日志](evidence/lean_tasks/lean_3567f1e01bd544d6a440148052b06ab7/lean.log)。
- 源 SHA-256 `8079f595ebc52ad2d0a3b3b3805d39b93d0ae77c797cec667c8307be33fac481`；日志 SHA-256 `cb2a707b4069f08c8223eab02a4e6491ab6db94838252c35241694922348a91d`。
- 验证器指纹 `24f98432bb752627bcf91084a7872b8ee26b44123d37fc0c97813e1697cb1dcd`。
- 工具链 `Lean (version 4.36.0, x86_64-w64-windows-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)`。
- 结果 JSON 内保留全部 checked_statement（及存在时 checked_statements、definitions、actual_axiom_dependencies_by_declaration、reused_evidence）；运行字段 `{"cpu_seconds_limit": 45, "exit_code": 0, "job_limits_enforced": true, "kernel_cpu_seconds": 5.015625, "memory_limit_mb": 6144, "peak_private_commit_bytes": 4080316416, "peak_working_set_bytes": 1840427008, "process_limit": 1, "resource_limited": false, "timed_out": false, "user_cpu_seconds": 28.375, "wall_seconds": 22.986059299997578}`。

### NS-126-P04B-PRODUCT-LIFT-INSTALL-v1
- task ID `lean_39eb8a2b5d704401a082946a68725f3c`；state `verified-lemma`；current `true`；执行开始 2026-11-28T06:35:00.099087+08:00。
- 实际作用域：NS-126 P04-b.1 / theorem125.1 and125.2: actual positive radial r dr, product measure and L2 membership/norm; generic finite separable envelope bound125.3; no specific NS residual instance, Gaussian constants, full P04-b/PDE/NS settlement。
- [回执](evidence/lean_tasks/lean_39eb8a2b5d704401a082946a68725f3c/receipt.json) · [源码](evidence/lean_tasks/lean_39eb8a2b5d704401a082946a68725f3c/Candidate.lean) · [日志](evidence/lean_tasks/lean_39eb8a2b5d704401a082946a68725f3c/lean.log)。
- 源 SHA-256 `7bace3825dd9404c01ae9940bf34cbd285b2ec8fe1c563db5279f3b221640ee3`；日志 SHA-256 `cfdf516600c386cf8b3d644960aaf7190347e63a9089614a6991bddca3cf0245`。
- 验证器指纹 `3dcfb4dfcee9a492bd44cfcabace818a04d4b056f91fef819d61098c7c716d71`。
- 工具链 `Lean (version 4.36.0, x86_64-w64-windows-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)`。
- 结果 JSON 内保留全部 checked_statement（及存在时 checked_statements、definitions、actual_axiom_dependencies_by_declaration、reused_evidence）；运行字段 `{"cpu_seconds_limit": 45, "exit_code": 0, "job_limits_enforced": true, "kernel_cpu_seconds": 3.859375, "memory_limit_mb": 6144, "peak_private_commit_bytes": 4262072320, "peak_working_set_bytes": 1920614400, "process_limit": 1, "resource_limited": false, "timed_out": false, "user_cpu_seconds": 21.5625, "wall_seconds": 16.875866200003657}`。

### NS-126-P04B-PRODUCT-LIFT-REMOTE-v1
- task ID `lean_84d1cafdf9d144f59cf93f49dc90d8fc`；state `verified-lemma`；current `true`；执行开始 2026-11-28T15:26:26.425092+08:00。
- 实际作用域：NS-126 P04-b.1 / theorem125.1 and125.2: actual positive radial r dr, product measure and L2 membership/norm; generic finite separable envelope bound125.3; no specific NS residual instance, Gaussian constants, full P04-b/PDE/NS settlement。
- [回执](evidence/lean_tasks/lean_84d1cafdf9d144f59cf93f49dc90d8fc/receipt.json) · [源码](evidence/lean_tasks/lean_84d1cafdf9d144f59cf93f49dc90d8fc/Candidate.lean) · [日志](evidence/lean_tasks/lean_84d1cafdf9d144f59cf93f49dc90d8fc/lean.log)。
- 源 SHA-256 `7bace3825dd9404c01ae9940bf34cbd285b2ec8fe1c563db5279f3b221640ee3`；日志 SHA-256 `cfdf516600c386cf8b3d644960aaf7190347e63a9089614a6991bddca3cf0245`。
- 验证器指纹 `3dcfb4dfcee9a492bd44cfcabace818a04d4b056f91fef819d61098c7c716d71`。
- 工具链 `Lean (version 4.36.0, x86_64-w64-windows-gnu, commit 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9, Release)`。
- 结果 JSON 内保留全部 checked_statement（及存在时 checked_statements、definitions、actual_axiom_dependencies_by_declaration、reused_evidence）；运行字段 `{"cpu_seconds_limit": 45, "exit_code": 0, "job_limits_enforced": true, "kernel_cpu_seconds": 10.296875, "memory_limit_mb": 6144, "peak_private_commit_bytes": 4260847616, "peak_working_set_bytes": 1915613184, "process_limit": 1, "resource_limited": false, "timed_out": false, "user_cpu_seconds": 28.40625, "wall_seconds": 46.71361500000057}`。

### 组合链的字节级复用检查

v1.6 远程完整源码实际含 v1.5 截断完整源码，亦含 v1.4 内核完整源码；本地及远程 v1.6 源码与日志逐字节一致。源码中包含真实 Lean 声明引用；结合回执的实际编译通过，旧内核/截断结论在当前链重验。未把旧独立任务 current 状态改写；不能据此推导缓存复用或节约多少成本。

## 2. 历史文档原件与定位

| 包内原件 | Library 文件 ID | 范围 |
|---|---|---|
| [legacy_brk_audits_original.txt](historical_sources/legacy_brk_audits_original.txt) | `file_00000000965881fd9d0e47068d98fe93` | 2026-11-28.1 定向原件证据文本，63 个内嵌原文件；不是完整 ZIP；372947 bytes |
| [steps108_111_review_original.txt](historical_sources/steps108_111_review_original.txt) | `file_00000000e44c81fd8fc37373e0bdc861` | 108—111 复盘；28777 bytes |
| [steps108_111_corrective_review_original.txt](historical_sources/steps108_111_corrective_review_original.txt) | `file_00000000f93481fd98827e5e296066dc` | 108—111 校正审查；28790 bytes |
| [step114_review_original.txt](historical_sources/step114_review_original.txt) | `file_000000001a5c81fdbe66aee1d056458d` | 114步审稿；26495 bytes |
| [manuscript_v0.1a_original.txt](historical_sources/manuscript_v0.1a_original.txt) | `file_00000000413881fdb4a5a9baaff55765` | v0.1a 独立解析稿；20358 bytes |

上列是实际取回的文件，原上传名称/路径见原文件及 Library 记录。以下 63 个提取文件全部与原归档声明的字节数和 SHA-256 匹配。原 409 文件审核 ZIP 未取得；原文报告 SHA-256 `d6c233b9b82c38d5cee23b723d5556d1bc23c975028c717d0edc2366692fe50e`，本轮不能核验整个 ZIP。

### 七项旧审计的候选定位

| BRK candidate | 解析文档（`historical_sources/extracted/source/`） | 冻结 Lean/符号/回执（`historical_sources/extracted/results/`） | 宿主项目相对输出目录（报告所述） |
|---|---|---|---|
| #14 | [NS_BUDGET_ELLIPTIC_AUDIT.md](historical_sources/extracted/source/NS_BUDGET_ELLIPTIC_AUDIT.md) | [ns_budget_audit/candidate.json](historical_sources/extracted/results/ns_budget_audit/candidate.json)、[report.json](historical_sources/extracted/results/ns_budget_audit/report.json)、[lean.log](historical_sources/extracted/results/ns_budget_audit/lean.log)；同目录源码与计算 JSON | `artifacts/ns-budget-audit-v01/` |
| #15 | [NS_RADIAL_ENVELOPE.md](historical_sources/extracted/source/NS_RADIAL_ENVELOPE.md) | [ns_radial_audit/candidate.json](historical_sources/extracted/results/ns_radial_audit/candidate.json)、[report.json](historical_sources/extracted/results/ns_radial_audit/report.json)、[lean.log](historical_sources/extracted/results/ns_radial_audit/lean.log)；同目录源码与计算 JSON | `artifacts/ns-radial-audit-v01/` |
| #16 | [NS_MOVING_BAND.md](historical_sources/extracted/source/NS_MOVING_BAND.md) | [ns_moving_band_audit/candidate.json](historical_sources/extracted/results/ns_moving_band_audit/candidate.json)、[report.json](historical_sources/extracted/results/ns_moving_band_audit/report.json)、[lean.log](historical_sources/extracted/results/ns_moving_band_audit/lean.log)；同目录源码与计算 JSON | `artifacts/ns-moving-band-audit-v01/` |
| #17 | [NS_JOINT_LOCATION.md](historical_sources/extracted/source/NS_JOINT_LOCATION.md) | [ns_joint_location_audit/candidate.json](historical_sources/extracted/results/ns_joint_location_audit/candidate.json)、[report.json](historical_sources/extracted/results/ns_joint_location_audit/report.json)、[lean.log](historical_sources/extracted/results/ns_joint_location_audit/lean.log)；同目录源码与计算 JSON | `artifacts/ns-joint-location-audit-v01/` |
| #18 | [NS_OVERLAP_EVOLUTION.md](historical_sources/extracted/source/NS_OVERLAP_EVOLUTION.md) | [ns_overlap_evolution_audit/candidate.json](historical_sources/extracted/results/ns_overlap_evolution_audit/candidate.json)、[report.json](historical_sources/extracted/results/ns_overlap_evolution_audit/report.json)、[lean.log](historical_sources/extracted/results/ns_overlap_evolution_audit/lean.log)；同目录源码与计算 JSON | `artifacts/ns-overlap-evolution-audit-v02/` |
| #19 | [NS_PRESSURE_JET.md](historical_sources/extracted/source/NS_PRESSURE_JET.md) | [ns_pressure_jet_audit/candidate.json](historical_sources/extracted/results/ns_pressure_jet_audit/candidate.json)、[report.json](historical_sources/extracted/results/ns_pressure_jet_audit/report.json)、[lean.log](historical_sources/extracted/results/ns_pressure_jet_audit/lean.log)；同目录源码与计算 JSON | `artifacts/ns-pressure-jet-audit-v01/` |
| #20 | [NS_SWIRL_POTENTIAL.md](historical_sources/extracted/source/NS_SWIRL_POTENTIAL.md) | [ns_swirl_potential_audit/candidate.json](historical_sources/extracted/results/ns_swirl_potential_audit/candidate.json)、[report.json](historical_sources/extracted/results/ns_swirl_potential_audit/report.json)、[lean.log](historical_sources/extracted/results/ns_swirl_potential_audit/lean.log)；同目录源码与计算 JSON | `artifacts/ns-swirl-potential-audit-v02/` |

实际本地验收的候选状态均为 candidate-unverified（未绑定），原文件包含局部实际 Lean 源及日志、原始声明及符号/数值输出。七组 26 条子引理不是完整 PDE 定理；归档总索引 `historical_sources/extracted/results/MATHEMATICAL_EVIDENCE.json`、`acceptance.json`、`isolated-final-states.json`。#13 仅能定位历史恢复记录及其引用，原始完整 NS 历史原件未齐，不能冒称全历史已取回。

### 63 个字节一致的嵌入文件清单

| 原路径（归档内） | 字节数 | 原 SHA-256 |
|---|---:|---|
| [results/RELEASE_TEST_REPORT.md](historical_sources/extracted/results/RELEASE_TEST_REPORT.md) | 5987 | `88e52fab37bfc3e54e63f7911778f8d266a867fe39a75226048589eeabbac81b` |
| [results/MATHEMATICAL_EVIDENCE.json](historical_sources/extracted/results/MATHEMATICAL_EVIDENCE.json) | 15759 | `e45bf22e8ad7443e4d780be49bf2814d1ac5231aee143684d9141e7768e76ed9` |
| [results/acceptance.json](historical_sources/extracted/results/acceptance.json) | 23250 | `0db5797a82908add73f1e3a144a38aac4cf17d6c0bc944b7a818c652b2ce7903` |
| [results/isolated-final-states.json](historical_sources/extracted/results/isolated-final-states.json) | 3651 | `03fa14fcd7ceb63cf566a6b63fd0e71a2b79dafa649c94ddf33f3c681d70cfc4` |
| [results/REVIEW_TOOL_REVALIDATION.json](historical_sources/extracted/results/REVIEW_TOOL_REVALIDATION.json) | 737 | `4efd51b1243b2d2bdbec9c6f9982093550a52c893f4896a5130dcd1ab1e4f1d4` |
| [results/CLOUD_READ_CHECK.md](historical_sources/extracted/results/CLOUD_READ_CHECK.md) | 1071 | `6dfe03a917b63ffc227520cc111db3a969acad12883df78c2f207a492227cc1e` |
| [results/unit/tests.json](historical_sources/extracted/results/unit/tests.json) | 4905 | `94b3fcccf1f557c0e25353117019bec3015a1eea494783e730e09dabc96d083c` |
| [results/unit/tests.log](historical_sources/extracted/results/unit/tests.log) | 13902 | `52b4e90d082e4d84e6fbc8501b45348965a2d52c9a5da2736456e77d81990338` |
| [results/unit/mcp_tests.json](historical_sources/extracted/results/unit/mcp_tests.json) | 4910 | `451b7ba0b48ca99a93b15e56b059c63e83a11bfa0b5f4396da0e480ba6cf0a58` |
| [results/unit/mcp_tests.log](historical_sources/extracted/results/unit/mcp_tests.log) | 4031 | `6471d95f66b806761317a3a83b1d683d963ec64114f5be7a1c390c2ceba3b1ab` |
| [source/REVIEW_SCOPE.md](historical_sources/extracted/source/REVIEW_SCOPE.md) | 3497 | `2f17c483ccc0f74698e3f898a6abddb3281a58781aeb7f874d77902cb831fbd4` |
| [source/MATH_REVIEW_GUIDE.md](historical_sources/extracted/source/MATH_REVIEW_GUIDE.md) | 3442 | `fcc41e0957ff8d1b0e737441424d20c81f7ccdded3cb359925beec01b6a0e757` |
| [source/researchdebtbench/review.py](historical_sources/extracted/source/researchdebtbench/review.py) | 16817 | `347eebca405be80f5ca7db118953a9101c54f21d76a962dd961e802fed13f84a` |
| [source/tests/test_research_review.py](historical_sources/extracted/source/tests/test_research_review.py) | 11657 | `3d2ab5fed4f1c0033d60035e7add5cbc5098c30e1fdb2616d548a2deca34bbee` |
| [source/NS_BUDGET_ELLIPTIC_AUDIT.md](historical_sources/extracted/source/NS_BUDGET_ELLIPTIC_AUDIT.md) | 7142 | `43ca91e406681d0164030738d8df109b9640127903cce2c649d0379aa602c730` |
| [source/examples/ns_budget_audit.py](historical_sources/extracted/source/examples/ns_budget_audit.py) | 8559 | `85032d2f70cbeb53cec55498298292e88c084e1629485e536eb9757688e5575d` |
| [results/ns_budget_audit/candidate.json](historical_sources/extracted/results/ns_budget_audit/candidate.json) | 3447 | `c7f23d755732c7e0bb51ebcdc12bd42b7b39ff141a9a6b159f1177eadc52d7f0` |
| [results/ns_budget_audit/report.json](historical_sources/extracted/results/ns_budget_audit/report.json) | 4159 | `88b0d78cdc476ebf831a1f87f8f4ca604a3dc31c28785325cb169920b40e5354` |
| [results/ns_budget_audit/lean.log](historical_sources/extracted/results/ns_budget_audit/lean.log) | 388 | `b0e85a9beaeeb11535e57b7ae352ec87f7e277d1f4ce5fb47c3be22587ed6e40` |
| [results/ns_budget_audit/FrozenNSBudget.lean](historical_sources/extracted/results/ns_budget_audit/FrozenNSBudget.lean) | 1353 | `1797a8b7e7f4f09bdaf4de45f0ff13bf4b0a767e3a336a8322a515d85c8f3a25` |
| [results/ns_budget_audit/symbolic.json](historical_sources/extracted/results/ns_budget_audit/symbolic.json) | 440 | `7ffb665987ff05e68c8a7d0d005c8edbeb0a1efa7d74d066d1089c5d564c2c10` |
| [source/NS_RADIAL_ENVELOPE.md](historical_sources/extracted/source/NS_RADIAL_ENVELOPE.md) | 7451 | `80a885e50f10686344204a88ef3fdc937ca9789bb5bf89f48a487868d0eb2c02` |
| [source/examples/ns_radial_audit.py](historical_sources/extracted/source/examples/ns_radial_audit.py) | 10990 | `d252809580888642dbbb9a182f9254707766c6bf309ab242ce0bc1ee509a0dd3` |
| [results/ns_radial_audit/candidate.json](historical_sources/extracted/results/ns_radial_audit/candidate.json) | 3698 | `be6ae2387a940c1728ca8a212f7a0725a79e75210c01ba3365ec4834d8abd75b` |
| [results/ns_radial_audit/report.json](historical_sources/extracted/results/ns_radial_audit/report.json) | 4157 | `9c5dd55db242ced8bd021ad19af0a9f2f6ad97428987c91b19f9828fc000a766` |
| [results/ns_radial_audit/lean.log](historical_sources/extracted/results/ns_radial_audit/lean.log) | 481 | `d0eb1a7986ba265652a587516feb916b1d6491a361bb2ed394604ceb212867a6` |
| [results/ns_radial_audit/FrozenRadialEnvelope.lean](historical_sources/extracted/results/ns_radial_audit/FrozenRadialEnvelope.lean) | 1563 | `4a19ed40a65434f4aacaf28bec7b9d37cf6791f14014fb8b2d4d2d22408d144a` |
| [results/ns_radial_audit/numerical.json](historical_sources/extracted/results/ns_radial_audit/numerical.json) | 2813 | `d97ed90a687b2b993e55b68ea0a77983307be5699b52af8f7550de78ac35e920` |
| [source/NS_MOVING_BAND.md](historical_sources/extracted/source/NS_MOVING_BAND.md) | 6801 | `5a4e670c4425c60d6a69e8b324fcb1fe50ff78e854ccbaa2e67467d2897f2b66` |
| [source/examples/ns_moving_band_audit.py](historical_sources/extracted/source/examples/ns_moving_band_audit.py) | 11644 | `fa5b087ab0d16342ba6c38e57f04270f1f02d3fc94040c4a0e681c51877bfa8d` |
| [results/ns_moving_band_audit/candidate.json](historical_sources/extracted/results/ns_moving_band_audit/candidate.json) | 6312 | `242b7947add117008026c6311091b4401d81fb3c750ac63af66a109b256dff92` |
| [results/ns_moving_band_audit/report.json](historical_sources/extracted/results/ns_moving_band_audit/report.json) | 4189 | `9f27889b79c55f9f694d5f22fe2829cb7a16fa7a4ace9cfd8b43b2bc22f46f16` |
| [results/ns_moving_band_audit/lean.log](historical_sources/extracted/results/ns_moving_band_audit/lean.log) | 575 | `c42af062d7236f4e965c6ee70453245028fcd60bd4dacc36d1c3938b175e1068` |
| [results/ns_moving_band_audit/FrozenMovingBand.lean](historical_sources/extracted/results/ns_moving_band_audit/FrozenMovingBand.lean) | 1736 | `8a459d666e909136f2afd027c9b23de5082c0d88ae06fc59e5e2cc21342f79d1` |
| [results/ns_moving_band_audit/symbolic.json](historical_sources/extracted/results/ns_moving_band_audit/symbolic.json) | 2449 | `c392a512899aeba081b08207118e751f9f32362469d9e14634bb02a2341247b8` |
| [source/NS_JOINT_LOCATION.md](historical_sources/extracted/source/NS_JOINT_LOCATION.md) | 7281 | `b1e91c7bf5379abc3305d6070207b27e268e079466acd9364a9ff8cc15bedc2c` |
| [source/examples/ns_joint_location_audit.py](historical_sources/extracted/source/examples/ns_joint_location_audit.py) | 12166 | `278928c0c6bebd84990974a5abdde9b1fdfc74323b8649e1cb0159d068ed8460` |
| [results/ns_joint_location_audit/candidate.json](historical_sources/extracted/results/ns_joint_location_audit/candidate.json) | 5988 | `5d1e2da14fb9f5b9ce4eca6e58b5336fa0f471c7189551a8f8e1026dc6f16529` |
| [results/ns_joint_location_audit/report.json](historical_sources/extracted/results/ns_joint_location_audit/report.json) | 4187 | `393586df5ebde3109814db4dbd83093cb9112d66f4811afef97c31d54c027904` |
| [results/ns_joint_location_audit/lean.log](historical_sources/extracted/results/ns_joint_location_audit/lean.log) | 509 | `2d4ac7dedef8b5d8dd9448451af57ad83bb3df7a4dbae0f3dd4f7cbcccb2679a` |
| [results/ns_joint_location_audit/FrozenJointLocation.lean](historical_sources/extracted/results/ns_joint_location_audit/FrozenJointLocation.lean) | 1403 | `b8f15a0866364c112d9e74c4e10725d0077574cbc5e012ed6e08438d1c508b99` |
| [results/ns_joint_location_audit/symbolic.json](historical_sources/extracted/results/ns_joint_location_audit/symbolic.json) | 2882 | `0dc7168e22a060ff36d543a1c5f3ba307d7479d8b6445e3b004c396a2fdb71a0` |
| [source/NS_OVERLAP_EVOLUTION.md](historical_sources/extracted/source/NS_OVERLAP_EVOLUTION.md) | 7430 | `414549f8246a177a8b7723f937854540dd14d469ad5c090871c708bb2353fea9` |
| [source/examples/ns_overlap_evolution_audit.py](historical_sources/extracted/source/examples/ns_overlap_evolution_audit.py) | 13692 | `bb3d6346958f4745f54d80f02d01d5090604d01e2eebda86bc54fb271205394b` |
| [results/ns_overlap_evolution_audit/candidate.json](historical_sources/extracted/results/ns_overlap_evolution_audit/candidate.json) | 7026 | `eac7be8c00aec151369d3436289bb291b1e1cd72c6034089dd89ab526c19c824` |
| [results/ns_overlap_evolution_audit/report.json](historical_sources/extracted/results/ns_overlap_evolution_audit/report.json) | 4190 | `3b1da133b0603f535008dc9837e1da35cae2e7943cdd9f2dc519be9c3af65a36` |
| [results/ns_overlap_evolution_audit/lean.log](historical_sources/extracted/results/ns_overlap_evolution_audit/lean.log) | 541 | `8074e04494093d7286a3e2eb3356b53e0ed96d4e5979962e2abc3d100564dae7` |
| [results/ns_overlap_evolution_audit/FrozenOverlapEvolution.lean](historical_sources/extracted/results/ns_overlap_evolution_audit/FrozenOverlapEvolution.lean) | 1184 | `522dbe6cd5c839565f105b85bc6d1ed27d46b4e9c629e91eb02fd89a311d8f07` |
| [results/ns_overlap_evolution_audit/symbolic.json](historical_sources/extracted/results/ns_overlap_evolution_audit/symbolic.json) | 3542 | `8040f5b54b863d2c9981b510275a8e37df64fcddbbd8fba0e8fd389ac54c6fc5` |
| [source/NS_PRESSURE_JET.md](historical_sources/extracted/source/NS_PRESSURE_JET.md) | 6722 | `a2e103a13f10b86bd3745710a70ae775f7f501b6052afb0f28203d0494605538` |
| [source/examples/ns_pressure_jet_audit.py](historical_sources/extracted/source/examples/ns_pressure_jet_audit.py) | 12565 | `6ab37f1219864d1d36306b715afa60e9cafe3c8aedcf2d4ba35fc216ad4a17fe` |
| [results/ns_pressure_jet_audit/candidate.json](historical_sources/extracted/results/ns_pressure_jet_audit/candidate.json) | 9744 | `9ce93da98515f7bbe05e25978b67ccad455c4d1e3e04e689e2e1cf952f3a639e` |
| [results/ns_pressure_jet_audit/report.json](historical_sources/extracted/results/ns_pressure_jet_audit/report.json) | 4166 | `f811f2c0ee501a4342d1ee399d7ad5a2aceacc0bde6d0d1ae14d529c8e28fdd3` |
| [results/ns_pressure_jet_audit/lean.log](historical_sources/extracted/results/ns_pressure_jet_audit/lean.log) | 310 | `277b1550dcf5481a5035e35fc626e3add0a1090623d17d89431306d08cb62b9d` |
| [results/ns_pressure_jet_audit/FrozenPressureJet.lean](historical_sources/extracted/results/ns_pressure_jet_audit/FrozenPressureJet.lean) | 664 | `df3235b0a40508a0e8c30ac5ee01e4ea8f03ec82acd29427361b53f2df82b3ad` |
| [results/ns_pressure_jet_audit/calculation.json](historical_sources/extracted/results/ns_pressure_jet_audit/calculation.json) | 6887 | `61133928aa0b6f30028b8a7fd38da754eac862a1595031ba7af01e161a34e525` |
| [source/NS_SWIRL_POTENTIAL.md](historical_sources/extracted/source/NS_SWIRL_POTENTIAL.md) | 7352 | `12a46a88f15da85a67fcba984d25bff09c7d035e5fd1daa742f6eb0473312cbf` |
| [source/examples/ns_swirl_potential_audit.py](historical_sources/extracted/source/examples/ns_swirl_potential_audit.py) | 12248 | `be3223dd552839e253bfd6e01e4d02b45f05dca6bde268cd5274c30fa3d86446` |
| [results/ns_swirl_potential_audit/candidate.json](historical_sources/extracted/results/ns_swirl_potential_audit/candidate.json) | 6188 | `88605108a09772f2533e650745e114b9723b4c191b73d80a7e97e32c4c213da3` |
| [results/ns_swirl_potential_audit/report.json](historical_sources/extracted/results/ns_swirl_potential_audit/report.json) | 4166 | `1d3441f57d0c2d24ce93ab0cc9a19139d8428cbcb4114a0f044ec2b37ae4bc92` |
| [results/ns_swirl_potential_audit/lean.log](historical_sources/extracted/results/ns_swirl_potential_audit/lean.log) | 527 | `921aac0ea05838342c2c0443d3d574bbc0f2f1c545b53e358cf7270ec128d69f` |
| [results/ns_swirl_potential_audit/FrozenSwirlPotential.lean](historical_sources/extracted/results/ns_swirl_potential_audit/FrozenSwirlPotential.lean) | 1453 | `50961f8277ddf4f56d0832094ab95a66ea79b37377b4fbceaa5ef8599ed1ea00` |
| [results/ns_swirl_potential_audit/calculation.json](historical_sources/extracted/results/ns_swirl_potential_audit/calculation.json) | 3045 | `8f562097af9daa2b4e2d6a058be7ba97df391a5818100983911fc1539c73bf67` |

## 3. 尚未获取的原件及实际宿主机定位

以下均是用户、开发报告或历史文本提及的名称／路径，**未直接访问相应 Windows 文件系统**，不能将此清单当作已存在的本地文件验证。

| 类别 | 报告中的路径或文件名 | 当前处理 |
|---|---|---|
| 旧径向核/历史恢复 | `C:/Users/lvtao/Documents/Codex/2026-11-27/referenced-chatgpt-conversation-this-is-an/outputs/brk_v02/NS_RADIAL_ENVELOPE.md`；同目录 `NS_HISTORY_RECOVERY.md` | 前者已有归档字节一致副本；后者未定位原件 |
| 409文件完整审核包 | 原 ZIP 及 `EXTRACTION_MANIFEST.json`、`CASE_14.md`—`CASE_20.md`、`raw/`、review-source/status | 本包已提取定向原件63份；原全量 ZIP、分候选原封装未取得 |
| v0.1b 与 EN 最终稿 | 最终 Markdown/LaTeX、精确提交版本 | 未定位独立原件；仅恢复 v0.1a，主文档重建冻结声明，待做版本 diff |
| NS-118—120 旧符号/求积和隔离核验 | 原脚本、逐项日志、三条逻辑 Lean 子引理、独立审稿 A/B/C/D 原始回执 | 不完整；只登记 S-reported/历史报告，不伪造源文件 |
| v1.4 开发工件 | `RadialLogIntegral.lean`, `proof-compile.log`, `live-mcp-receipts.json`, `remote-user-task-receipt.json`, `tests-current.log` | 原目录未知；已保存实际远程任务源/日志/回执，其他开发文件未直接取得 |
| v1.5 开发工件 | `FROZEN_SPEC.md`, `Combined.lean`, `Cutoff.lean`, `remote-receipt.json`, `live-mcp-receipt.json`, `executed-Candidate.lean`, `executed-lean.log`, `limited-trial.json`, `before.json`, `reused-kernel-before.json`, `tests.log` | 原目录未知；本包含实际本地+远程回执及字节匹配执行源/日志；受限失败记录等原件待补 |
| v1.6 开发工件 | `Combined.lean`, `checked_statements.txt`, 12项回归、历史失败/数据库摘要 | 本包含实际本地+远程回执及声明/源码/日志；开发侧完整回归未独立复跑或取回 |
| AH 原文件 | 用户交接中 AH93–96、AH188–189、manifest v0.29 等宿主路径与省略哈希 | 待另一主轨冻结；本轮未访问、未复制、未审证明 |

## 4. 复现限制与诚信口径

本包是证据快照，不是整套 BRK 程序或可直接编译的完整 Mathlib 环境。七份现代任务可由所附源码、固定工具链、可信依赖和原执行配置进一步复核；不声称本轮已重建所有工具链产物、独立 leanchecker 或隔离环境。旧 examples/ 脚本依赖原项目代码，不能单独当作可执行的完整项目。`verify_evidence.py` 只核验字节摘要、回执一致及归档索引，不运行 Lean 或提升证据。完整研发成本、失败成本、外部独立同行评审和首创性均未认证；未知成本不计零。
