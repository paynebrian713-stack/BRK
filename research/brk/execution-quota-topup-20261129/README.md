# NS-128 执行额度恢复：实际验收与交接

基准：`4a8ccdc952bd404c67cedbdfac1549e27b614afe`。日期：2026-11-29（Asia/Shanghai）。归属 BRK-01 工程修复；接续数学证据见 [PR #72](https://github.com/paynebrian713-stack/BRK/pull/72)。

**已给原 NS 共享执行批次追加12次，总上限24次。原平方矩工作区无需重建，原准备任务已实际完成 `goal-prepared`。** 本轮没有提交平方矩证明，尚未产生该命题的 `verified-lemma`。

## 实际结果

| 项目 | 修复前 | 修复后 |
| --- | --- | --- |
| NS 批次尝试次数 | 12/12 | 13/24，剩余11次 |
| 原准备任务尝试次数 | 0 | 1 |
| 原任务状态 | budget-exhausted | goal-prepared |
| BRK_DEMO 批次上限 | 12 | 12 |
| 云端工具目录 | 33 | 33，无新增工具 |
| 数学契约 | revision 1；19 candidates；5项根义务开放 | 相同，核心账本文件摘要相同 |

原任务 `lean_2dd2ed2035954ad08f82855b572e7dd2`，原工作区 `ws_e35786f807c446a49af261908051724f`，新执行尝试 `attempt_b4849daa52ed46709c036de55c53aeda`。

冻结目标仍是实际 Lebesgue 积分的平方矩等式及正性：

```lean
(∫ z : ℝ, ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2))) ^ 2)
  = 3 * Real.sqrt (Real.pi / 2) ∧
0 < (∫ z : ℝ, ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2))) ^ 2)
```

target digest：`65a08a16aa37359a9d7a85f2c5586961c081cbf61ba19f8d3fa532686adac215`。原导入、任务ID、源码、目标和契约绑定均保持不变。最新源码修订仍为空；PR #72 的证明须由数学会话保存为修订后另行 Explore／Formal。

六个真实 AppContainer 阶段全部 `exit_code=0`，没有超时或资源限制触发：frozen-base-build、goal-data-extract-untrusted、kernel-goal-data-check、frozen-base-check、frozen-statements-build、independent-goal-inspect。

实际验证墙钟65.234秒；账本收取65.281秒（包含执行器外围开销）；子进程 user CPU 24.40625秒、kernel CPU 38.078125秒。账本的 CPU 预算口径仍为 user CPU，未将未知的父进程成本冒充零。批次累计收费墙钟735.529秒、user CPU 372.53125秒。原来的670.248秒与348.125秒全部保留。

`goal-prepared` 的 `current=false`、`acceptance_committed=false` 和 `mathematical_certificate=false` 是正常语义：目标已由内核检查，目标尚未被证明。目标定义依赖公理为 propext、Classical.choice、Quot.sound；本轮没有新证明的公理验收，证明公理字段为 null。

## 最小工程改动

新增本地操作者专用 `Ledger.grant_batch_attempts`，不注册为 MCP 工具。事务要求：队列已排空、没有活动执行、指定任务从未运行且确为 budget-exhausted、研究/head/批次匹配、实际已用次数与操作者预期一致。只允许追加 batch_attempts，硬上限50；单任务、单次、批次墙钟／CPU限额均不能通过该操作改变。

每次授权留下内容摘要、before/after配置、原用量、原因、request_id、原任务和前序记录引用。重复相同 request_id 不重复加额或重排任务，不同参数复用则拒绝。重启、入队和领取任务均校验有效配置必须有对应操作者记录；默认12次仍适用于其他批次。记录的摘要用于完整性追溯，**不是密码学签名或对数据库管理员的独立认证**；操作者授权仍依靠本地受保护服务及文件权限。

现有 get_lean_execution_budget 返回该批次有效上限及授权记录。get_lean_capabilities 的 execution_limits 保持基础默认值12，并新增说明指向逐批次查询，以免把默认值误读为当前授权值。无新模板、数学前件、可信公理或结清接口。

授权ID：`f9f6471f1300dc01f6f7be4f37b05e06d3d9f62fceef2beda9f7cb75e91d913a`。数据库私有备份已保护在本机服务数据目录，未发布数据库、令牌或私钥。

## 指纹与历史证据

本次网关源码变更，原指纹 `34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b` 明确更新为 `79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5`。

Lean 独立验收政策ID保持 `01d7580231884c041b49b11997bc0357a897f73634b9ea6f9a621e49decbdb20`；公理白名单、纯数据内核复查、隔离机制及冻结基础库均未放宽。Lean仍为4.36.0，mathlib仍固定在 `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`，没有运行 lake update。

18项历史执行、75项历史阶段、356项历史产物、2项重试、7个工作区、5个修订及27项声明登记的原有行逐项一致。所有非目标任务原始记录未改，旧证书原件及日志未删除。

必须注意：现有政策要求网关指纹精确匹配，所以先前已验收证明会显示 historical-verified-lemma／current=false，不能静默继承当前有效性。实际回读 Gaussian MemLp 任务 `lean_c58dd4411f1f4c7fb3467a45d6803dd2`：accepted-at-recorded-policy、evidence_integrity=true、context_current=true，policy_recognition=reassessment-required。其旧准备上下文也不自动升级；若要作为当前策略证据使用，须显式重新准备／核验。**本次零次运行的原平方矩工作区已直接在新策略下准备成功，不受该旧准备限制。** 这次没有替数学会话重新验收旧证明。

未来仅通过同一已部署操作者授权路径追加次数，不改网关源码时，无须再次旋转指纹；仍受硬上限、时间预算和显式授权约束。

## 测试、失败与范围

[quota-tests.log](quota-tests.log) 中18项SQLite测试实际通过，覆盖加额、上下文隔离、旧成本保留、幂等与冲突、陈旧用量/head、活动任务、已运行目标、跨研究绑定、50次硬上限、非法增量、墙钟／CPU不够时事务回滚、重启恢复、篡改记录／配置拒绝、新任务继承有效批次和不写数学验收。测试只操作临时账本，没有伪造 Lean 证明。

首次部署在额度事务前因源码基线重建多留两个空格而被指纹检查拒绝。随后从旧封存包恢复精确原文件并复现运行指纹，再继续部署；见 [engineering-failure.json](engineering-failure.json)。没有因此创建或收费一项 Lean 尝试。服务重启后另有一次只读 MCP 初始化错误，同一读取重试成功；未重复写入或提交。

真实运行证据见 [remote-readback.json](remote-readback.json)、[prepared-goal-graph.json](prepared-goal-graph.json)；原行保留、版本及服务检查见 [post-deployment-invariants.json](post-deployment-invariants.json)。原私有隧道客户端复用，服务在线。此次不声称穷尽测试33项接口。

交付包含 [runtime-quota.patch](runtime-quota.patch)、[test_operator_quota.py](test_operator_quota.py)、[deploy_operator_grant.py](deploy_operator_grant.py) 和离线指纹检查辅助脚本。运行时完整项目仍在本机；要复跑测试，设置 BRK_RUNTIME_OUTPUTS 指向该运行时的 outputs，再运行测试文件。部署脚本限定本次原任务及旧指纹，仅供审计和有界恢复，不应对新的活动账本直接重放或恢复旧数据库覆盖新尝试。

## 数学会话接续

继续读取原 task_id 和 workspace_id；用 get_lean_execution_budget 核对有效额度24及剩余11次。然后把 PR #72 的待验证明保存为原工作区不可变修订，执行 Explore，修正后 Formal，读取真实回执。无需为本次阻塞新建目标或数学模板。

本轮工程停止条件已达到。平方矩定理、后续 NS-128／129 函数空间结论及 PDE／NS 根债务均未结清；生产消费者、数学预算和研究方向未改。
