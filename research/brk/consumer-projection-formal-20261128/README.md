# 消费者投影引理：真实 M5 核验与本会话职责收束

2026-11-28（Asia/Shanghai）。本轮归属 BRK-01，分支 `brk/consumer-projection-formal-20261128`，开工认领见 PR #33。初始 Git main `2c4c1d77c5739bc1b60b91b2ef5c28f9e73d9862`；集成时保留主线其他会话的新提交。

## 实际核验结果

已在当前云端开发会话直接调用 M5 工作区写入和独立验收接口，取得 `verified-lemma / current=true / acceptance_committed=true`。不是转述本地 smoke test。

本轮只核验 [PR #28 工件](../../ns01/cross-record-xi/best-transport-pressure-consumer-adapter-20261128.md) §4 使用的一个经典投影／Cauchy–Schwarz 子引理：在实内积赋范空间 E 和完备子空间 K 上，令 Π 为 mathlib 的实际 `K.starProjection`、R=Q−ΠQ，则

\[
\langle R,\psi\rangle=\langle R,\psi-\Pi\psi\rangle,\qquad
|\langle R,\psi\rangle|\le\|R\|\,\|\psi-\Pi\psi\|.
\]

目标假设是标准空间结构及 K 完备；没有把残差正交性、目标等式或范数界加入前件，也没有把范数变成独立实变量。证明直接调用可信已安装 mathlib 的正交投影性质与内积范数界；不主张新数学发现。精确量词及导入见 [target.json](target.json)，不可变候选见 [proof_body.lean](proof_body.lean)。

| 阶段 | 实际状态 | 墙钟秒 | 用户 CPU 秒 | 内核 CPU 秒 |
|---|---|---:|---:|---:|
| Prepare | goal-prepared，非证明 | 75.468 | 26.828125 | 45 |
| Explore | exploration-compiled，非证书 | 10.969 | 6.40625 | 3.9375 |
| Formal | verified-lemma，current=true | 72.953 | 17.890625 | 50.5 |

三个阶段合计墙钟约 159.390 秒；计费／预留与实测的差别如实保存在 [receipt.json](receipt.json)。父进程 CPU、模型 token 成本未知。一次 Explore 即通过，随后一次 Formal；没有增加或重置执行预算。Formal 五个隔离执行阶段全部 exit_code=0，实际公理均为 Classical.choice、Quot.sound、propext。Lean 4.36.0，mathlib commit `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`；本轮没有重新核验整个 mathlib。

## 可跨会话回读的凭据

- Research：`NS_INTERACTION_DEV_V01`。
- Workspace：`ws_b7a05f1247e94458a566f4a7e0ab38e8`。
- Revision：`43292246919632e81ef398236c149df5d0a73034d2459b96f802f29535f73245`。
- Prepare task：`lean_a7477421b7644bd7bbb6c6caf25e6ab9`。
- Explore task：`lean_25a843f95bc841eea8e2e52d577fd6f5`。
- Formal task：`lean_9e85f4b6d7454edcae042b9273bd4b95`；attempt：`attempt_a424ff47ccaf4547be86ae2c9a5e9388`。
- 验收证据 identity：`9ad0194b9d2f38149acb716f804905fe784e3f252d934f13f5778d2493dc6149`。
- 验证器指纹：`34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b`。

复用前以 `get_lean_task` 重新检查 current，再通过 `get_lean_attempts` 和 `read_lean_artifact` 回读；Git 中的导出不是验收器。已实际回读并重算源码、日志和纯证明数据摘要：[FrozenBase.lean](FrozenBase.lean)、[Candidate.lean](Candidate.lean)、[Statements.lean](Statements.lean)、[证据索引](evidence-index.json)。FrozenBase.lean 是服务端生成的目标源文件；目标声明另经独立纯表达式重建、清理和内核冻结，不能仅以该文件中的解析命令视为信任依据。

[checked-statement.json](checked-statement.json) 如实保存 Formal 回执的包装声明：它只指向 `BRKWorkspace.target`，不是展开后的全部量词。[prepared-goal.json](prepared-goal.json) 另保存 Prepare 阶段经内核检查的真实目标、纯表达式及自有定义闭包；结合实际目标源码、target digest 和 frozen_definition_identity 审核，不能只检查包装定理名字；[untrusted-proof-data.json](untrusted-proof-data.json) 是从候选提取、再交独立内核检查的数据，文件本身不是证书。完整 audit 仍保存在服务端不可变工件中，索引保留其 ID、大小和摘要。本轮没有下载并人工审完全部 audit，也不把 actual_axiom_dependencies 当作完整或最小化的证明依赖图。

五份原始日志位于 logs/。其中编译和提取日志为空，内核日志分别记录 replaying Candidate、AUDIT BRKWorkspace.candidate / definition identities、replaying VerifiedCandidate。一次并行只读工件回读遇到 HTTP409 `mcp_initialization_required`；按同一不可变工件 ID 顺序重读成功。没有因此重提证明、重启验证器或修改证书。

## 与实际数学研究的绑定边界

该证书可实例化于满足目标假设的实内积空间／完备子空间。PR #28 的预期对应是 E=L²(g dx)、K=span{∂iV}、ψ=ω/g；但实际函数的归属、K 与拟合允许域的对应、Gaussian 逆密度、时间积分与移动 chart 均未由本证明认证。尤其不覆盖原压力余项的统一上界、截断尾部、首次奇异记录、Hall 联合支付或 NS 定理。服务端 consumer_binding 仍为 not-established，debt_settlement=false。

## 本会话职责和停止点

本轮只处理实际工具能力、固定目标、证明源码、真实验收与交接。今后本开发会话按明确数学请求处理 BRK 工程阻塞／核验，不从全局 NS-01 的下一动作自动领取数学主线。PR #24、#26、#28 保留为手工解析附属材料，由相应数学主轨评估是否采用；本会话的热损失／压力／尾项连续探索到此收束，不列为 Hall 必经前置条件。

33个工具实际可见，工作区隔离能力查询可用、禁止宿主机回退。旧的“当前开发会话无工作区工具”描述已在 STATUS 更正；工具可用并不代表 FLOW-02 仓库-only／独立语义恢复通过。

研究 head `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`、契约 `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`、revision 1、19项候选及五项根义务均与核验前一致。新增工作区、修订及验收任务正常持久化，没有替换生产消费者、数学预算或债务状态。下一步接收数学主轨明确指定的待核命题及原函数绑定；本轮不自行扩展新的 PDE 推导或验证接口。
