# BRK 平台恢复验收与跨会话交接 · 2026-12-07

**当前可用形态是用户批准的新恢复分支。原服务历史仍不完整，未将恢复分支冒充原生产历史。** 新节点恢复了原 Lean／mathlib、三库、证据和冻结上下文，原私有 MCP 隧道已接通。新增工程验收只使用 `BRK_DEMO`；没有重新执行原 T 命题，没有结清 NS 或 PDE 债务。

本文依据本次实际程序、MCP 返回和操作日志整理。AI 静态交叉审阅与另一条 SSH 连接的回读是内部工程检查，不称独立科学复现。

## 1. 授权、租期与范围

用户先批准两周平台运维，随后明确选择“保留缺口，开新恢复分支继续”。

| 项目 | 实际范围 |
| --- | --- |
| 运维授权截止 | 2026-12-21 13:53:23，北京时间 |
| 当前 CloudLab 租期截止 | **2026-12-09 13:55:37，北京时间** |
| 新实验 | `brk-diag-1207` / `d689c165-9135-4f4b-a303-e066bd0affaf` |
| 新节点 | `pc610.emulab.net`，Ubuntu 24.04.5，64 CPU，约 126 GiB 内存 |
| 并发资源边界 | 最多一台 BRK 节点，不修改绿电、摄像头等其他实验 |
| 恢复分支 | `recovery-20261207-d689c165` |
| 新写入请求前缀 | `recovery-20261207-` |

两周是授权窗口，**不是 CloudLab 已提供的两周租约**。平台实际批准了上述租期；本次没有保证到期自动续租或持续监控。新的节点不改变原生产实例已过期、原尾部历史缺失的事实。

## 2. 已恢复的冻结输入

原快照为 `snapshot-20261206T123013Z`，manifest SHA-256：

```text
deb12d42f8573b6391275c4eaa384408d4ca2e7ae0f2691b5fe2a6a230c3c0ac
```

| 输入 | 实测结果 |
| --- | --- |
| `research.sqlite3`、`tasks.db`、`legacy.sqlite3` | 三库 SHA-256、字节数、SQLite integrity 和登记计数匹配 |
| 已登记证据 | 12,881 文件，1,378,960,759 字节，逐文件哈希核对 |
| 冻结上下文 | 112 个已准备上下文、560 文件、8,183,047 字节恢复；22 个未准备工作区保持未准备 |
| Lean | `4.36.0`，commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` |
| mathlib | `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` |
| Python／模块依赖 | 35 个固定 Python 包；48 个所需 Mathlib 模块，包含原 T 的八项导入 |
| 固定 OCI 运行镜像 | `sha256:0ed2e40901674f62c89b6d4b51a0e0b9ce29c831c7aa4d6f65198993d732d7f6` |

原快照先恢复到只读 `checkpoint-data`，随后复制到独立 `branch-data`。原快照、原全局 `LATEST` 和原始归档不承担新写入。

四个原策略身份在新节点上实际匹配：

```text
verifier:   59d26762d47874d37361928f7ffd61ba7753fa1138efa104a34abdada76d4256
acceptance: 991f365cef211423c1d4d1a6f21281358d0646241e38c7eae8b4176fc1594381
execution:  04bca636edb36278f7748a9480826e5349ad2e2f512cfd6fdeacf85b253b6250
compiler:   2a76e9856b45e6fdf07dc5ed566467e52c1ba508b205614f31cf074c17fee0f6
```

这些是运行时身份；不能用 profile 文件的字节摘要代替。新增的是恢复作用域适配器，原证明核心和公理政策未改变。适配器自身身份另行保存，不隐去其新增的读写限制。

## 3. 新分支怎样保留历史缺口

- 原 134 个工作区与 903 个任务 ID 对外只读，不能保存修订、运行旧修订或重试旧任务。需要继续数学工作时，创建新的工作区并保留来源引用。
- 原历史证书保留原字节、原状态和策略身份；恢复接口明确返回 `historical`、`recorded_current` 等字段，旧证书不会仅因恢复而取得当前有效性。
- 新工作区可以实际准备目标、保存不可变修订、Explore 和 Formal；`current=true` 只指向新恢复分支中的精确命题及证据范围。
- 五个写入口沿用原接口；所有新请求必须有恢复前缀。直接模板提交在恢复模式下禁用，使用工作区流程。没有新增 shell、文件路径或直接结清债务接口。
- 启动及新写入之后，按主键与行哈希核对的 **18,473 条历史行实测未变**。这是 API 写禁令及检查结果，不是数据库触发器提供的不可变保证。

原 T 工作区为 `ws_bedaf9ceea7c405785b0fd680506ab3b`。快照仍止于 v2；v3 失败尝试 `lean_929d01c0735c467199bf3805715d7184` 只保存在客户端尾部证据包，仍为 `unverified`，已知 CPU `31.340226` 秒单独列示，**没有补造服务端行**。`NS129-source-trace-T-v4-save` 的保存效果和更晚全局尾部仍为未知。已知 T CPU 合计 `182.633019` 秒，完整生命周期成本为 `null`；旧的不完整计量没有清零或补成完整。

## 4. 实际正负对照

| 检查 | 观测与边界 |
| --- | --- |
| 原隔离探针 | 实际非 root、无 capabilities、网络隔离、SDK 只读、主机文件不可见；子进程、链接越界和 CPU／墙钟限额探针按预期工作 |
| 原 T 八项导入 | 容器内退出码 `0`；只检查依赖可用，不证明 T |
| 缺失模块反向对照 | 仅从单次诊断进程搜索路径移除 Mathlib，实际退出码 `1`；恢复路径后 Gaussian 导入退出码 `0`，SDK 文件未修改 |
| Loopback MCP | **61 次实际调用，19/19 检查通过**；调用次数包含轮询 |
| 旧状态保护 | 旧保存、旧运行、旧重试、直接模板提交、错误前缀和错误 head 均预期拒绝；NS head、候选数和债务状态未改 |
| 新演示工作流 | 创建 → 目标准备 → 修订 → Explore → Formal 全部实际执行；Explore 不成为证书 |
| 原隧道与云端 | 当前会话真实调用能力、状态和新 Formal 回读成功；没有依赖本地转述确认连接 |
| 自启动配置 | broker、tunnel、SDK warm 和新分支 backup timer 已 enable；broker／tunnel 使用 `Restart=on-failure`，10 秒间隔，五分钟最多三次 |

61 次调用没有穷尽全部 33 个接口的业务分支，也没有对全部数学库重新核验。

Loopback 新演示命题为：

```lean
∀ n : Nat, (n, (true, false)) = (n, (true, false))
```

证明体为 `intro n; rfl`。正式任务 `lean_af621c2fc1984d0f96fac2d773f6696e` 实际返回 `verified-lemma`、`current=true`、`acceptance_committed=true`，五阶段退出码均为 `0`，实际公理依赖 `[]`，`consumer_binding_status=not-established`，`debt_settlement=false`。Formal 墙钟为 `29.309882` 秒，已完成隔离阶段用户 CPU 为 `12.242431` 秒；后者不含 broker、容器 supervisor 或既有缓存构建成本。

### 云端写入闭环与受控重启

本会话另经原私有隧道实际创建了演示目标 `∀ n : Nat, (n, true) = (n, true)`：

| 对象 | 身份／已观察状态 |
| --- | --- |
| workspace | `ws_ddb92ecd50ec4f2e853c28cf46118d3f` |
| prepare | `lean_13d392c82bdc446c96c354ae245b7e3c`，`goal-prepared` |
| revision | `9f445955990c6262938fb24d47c3711c3bed6162bc0be14cbc01d573f8684908` |
| explore | `lean_d6e10c3d72cb4c47ad1431e83af31f17`，`exploration-compiled` |
| formal | `lean_6bde69dff23f492eb6d713b12f2cd1eb`，`verified-lemma`、`current=true` |

这项经云端提交的 Formal 五阶段实际退出码均为 `0`，公理依赖 `[]`，墙钟 `30.476861` 秒。验收身份为 `3cf305efef95bc7ef7a2b0a92cee61628ffe528a6095c3ce3a039b3b1217fd41`。

随后实际重启 broker／tunnel；本会话再次经云端读取同一任务，仍为 `current=true`、`evidence_integrity=true`，验收身份未变。重启后另经云端提交新 Explore 任务 `lean_8d26d47c8630410889144e287f83c02f`，实际返回 `exploration-compiled`、`current=false`，墙钟 `3.997391` 秒，确认 worker 继续执行。这是服务受控重启检查，不是整机重启或再次分配节点的恢复演练。

## 5. 备份与故障记录

新分支每五分钟备份三库、已登记不可变证据、三项恢复元数据及适配器源码，路径独立于旧快照。首次实测快照为 `snapshot-20261207T071116Z`，manifest SHA-256：

```text
c1a29805f3e55849b173ded9c45c5d022cd44d0e3714619f732b4e8fb4f28dfb
```

三库解压后哈希及 SQLite integrity、三项元数据、fresh Formal 行与旧全局 `LATEST` 均已核对；manifest 登记 12,943 项证据。服务凭据不在该备份内。该结果是**新分支账本与证据快照**，不是全机镜像或完整第二节点重建演练。SDK、原源码、冻结上下文的重建仍依赖此前归档和恢复操作。

末次审计于 2026-12-07 15:28:04（北京时间）通过。末次快照为 `snapshot-20261207T072710Z`，manifest SHA-256 为 `a6d49080bb946087226b86ad6ffe683097b136053a668e4e13728762715cb4b8`，登记 13,016 项证据；本次再次核对了三库解压哈希／integrity、三项恢复元数据、两份新 Formal 记录及 18,473 条历史行，没有把 manifest 条目数称为本次又逐字节重审了全部证据。broker、tunnel、SDK warm 与新分支 backup timer 均 active／enabled；原 backup timer 未启用。磁盘相对准入新增 `11,902,185,472` 字节，在 20 GiB 预算内。

实际失败尝试保留原日志，修复追加新记录。其中首次隧道检查把健康端点的纯文本响应误按 JSON 解析，脚本退出 `1`；后续按 HTTP 状态和原始字节核对，返回 `200`，并以真实云端工具调用确认连通。这个解析错误不是 Lean 失败，也不是服务未启动的证据。另一次云端创建用了不受支持的 `goal` 字段，被正确拒绝；改用公开格式的 `term` 和新 request ID 后创建成功，原失败没有覆盖。

源码身份按实际执行字节记录：上传的 SDK bootstrap Python 文件含 CRLF，其末次远端 SHA-256 为 `44a4e278156f5649c19d9f55d438949c8fffcec70385399db4a5185daf9d1ab3`。最初准备记录中的规范化文本摘要不能冒充这个上传字节摘要；原准备记录保留，二者的层次明确区分。

## 6. 新数学会话怎样接续

先实际调用 `get_workspace_capabilities(research_id="BRK_DEMO")`，确认 `recovery.branch_id` 为 `recovery-20261207-d689c165`、`history_complete=false`、`isolation_available=true`。若只加载旧目录，可在新会话重新加载已连接插件；33 个原接口没有变更。

可只读复核本次真实证据：

```text
get_lean_workspace(
  research_id="BRK_DEMO",
  workspace_id="ws_a455ec6d8cc14321bd29b8562803ad01")

get_lean_task(
  research_id="BRK_DEMO",
  task_id="lean_af621c2fc1984d0f96fac2d773f6696e")
```

继续原 T 时，先读回原工作区的冻结目标、imports、来源修订与客户端尾部证据，再以当前契约 head 创建**新的**恢复工作区。新 request ID 使用 `recovery-20261207-` 前缀。不要重放效果未知的 v4 保存，不把已知客户端失败插成服务端成功。保存候选、Explore 诊断和独立 Formal 仍分开执行；对原精确数学命题重新核验的工作尚待数学会话完成。

管理员可以在当前节点只读核查服务配置：

```bash
systemctl is-active brk-broker brk-tunnel brk-recovery-backup.timer
systemctl is-enabled brk-broker brk-tunnel brk-sdk-warm.service brk-recovery-backup.timer
systemctl show brk-broker brk-tunnel -p Restart -p RestartUSec -p StartLimitBurst
```

HTTP `/health` 只用于初始化身份和连通检查；其 `ready` 字段不独立证明 worker 活性、最近备份成功或数学验收。具体任务状态仍须读取真实回执，备份新鲜度须检查实际 snapshot。

已有相同受控恢复环境的管理员可复跑末次审计：

```bash
bash operations/final-branch-audit.sh
```

该入口会先触发一次新的分支备份，再检查历史行、原全局指针、三库、恢复元数据、两份工程 Formal 与服务状态；它不执行新数学证明、不重放旧请求。脚本需要本次恢复环境的固定路径及已授权 sudo／项目存储访问，不能脱离这些前置条件当作独立安装器。新审计应保留新的输出文件及 snapshot 身份，不能覆盖本报告的已发布结果。

## 7. 停止点与剩余责任

本次服务恢复允许在新分支继续研究，同时保留历史缺口。原完整历史、旧 T 的 v4 保存效果与后续尾部、T／NS 数学验收、消费者恢复和核心债务均没有因此完成。当前新分支沿用原 `continuous-research` 累计策略（指纹未改），实际用量继续记账；单次资源、队列、源码及隔离限制仍适用。

原 `test-recovery-mcp.py` 是保留原输出与 request ID 的一次性验收记录；不要将重复执行它称为无副作用的复跑。只读回读与末次分支审计使用上列独立入口。公开包的逐文件摘要由 verify_package.py 核对；本报告不把仓库归档本身当作新的数学证书。


## 8. 公开证据与校验入口

本目录保存恢复适配器及运维脚本，不是完整 BRK 后端发行包。原后端源码、SDK、context 与镜像仍按原冻结部署归档恢复。

- [环境恢复汇总](evidence/environment-summary.json)、[最终分支审计](evidence/branch-final-audit.json)、[一次性 MCP 测试报告](evidence/loopback-test-report.json)。
- [云端冻结目标与修订](evidence/cloud-workspace.json)、[云端 Formal 实际回执](evidence/cloud-formal-receipt.json)、[重启后新任务回执](evidence/cloud-after-restart-explore.json)。
- [恢复写口适配器](operations/recovery_broker.py)、[分支备份](operations/backup-recovery-branch.py)、[原一次性验收程序](operations/test-recovery-mcp.py)、[末次运维审计程序](operations/final-branch-audit.sh)。
- [已失败操作及更正](evidence/operational-failures.json)、[SDK 引导脚本字节摘要更正](evidence/sdk-bootstrap-byte-correction.json)。

无需连接服务即可检查本公开包的字节摘要、JSON、Python 语法、相对链接与证据范围：

```bash
python verify_package.py
```

此命令重检归档一致性，不重新运行 Lean，不证明原服务历史完整。

最终私有运维归档为 `BRK-platform-20261207-recovery-branch-v1`，inventory SHA-256 `528cc40a42139dfcdb3b3304824c6f000ea85496292104a33ec7f62ad4a2270c`。另一条 SSH 连接于北京时间 2026-12-07 15:31:27 实际回读32文件、7,623,369字节，逐项哈希、长度及精确集合匹配，旧 LATEST／manifest 未变；见[实际回读记录](evidence/independent-SSH-readback.json)。这次校验不读取数据库正文或凭据。
