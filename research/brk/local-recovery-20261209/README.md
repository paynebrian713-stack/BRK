# BRK 本地临时恢复与 12 月 11 日线上交接

2026-12-09，北京时间。用户要求先启动本地，将后端地址配置为本地，11 日再切线上。

**本地服务和原私有隧道已运行，真实 Lean 正反验收通过；线上迁移尚未执行。** 本轮沿用原来审核过的 Windows AppContainer 验证器，不改变 Lean 4.36.0、mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`、公理白名单或独立内核验收。Linux 历史证据不继承当前有效性。

| 项目 | 实际结果 |
| --- | --- |
| 后端 | `http://127.0.0.1:18763/mcp`，仅回环、Bearer 认证 |
| 插件连接 | 原私有隧道身份保留，前端转至本地后端；本会话已实际回读 |
| 接口 | 原 33 个工具，参数、描述和 annotations 全部逐项相同 |
| 数据 | `E:/brk-local-1209/data`，独立恢复分支；没有启动迁移前的旧本地数据库 |
| 恢复分支 | `recovery-local-20261209-windows` |
| 新写入前缀 | `recovery-local-20261209-` |
| 历史基线 | 136 个工作区、900 个现代任务、10 个旧任务；全部历史保护行复查未变 |
| 新验收 | 1 个 BRK_DEMO 工作区、4 个任务；不修改 NS 契约 |
| 已验收正例 | `lean_845f840b91714164a67680fee7751274`，`verified-lemma/current=true`，实际公理 `[]` |
| 反例 | `lean_1e68e76e740245039400610518969dc0`，`sorryAx` 被拒绝，非当前证书 |
| 模型 API | 0 次；私有隧道控制面和工具协议请求不属于模型推理调用 |

## 证据与限制

- [验收报告](REPORT.md)、[最终检查](results/final-checks-02.json)、[HTTP MCP 完整测试](results/acceptance-report-03.json)。本轮 125 次实际 HTTP MCP 调用含 4 次预期拒绝，12 项断言通过；其中含状态轮询，不能视为 125 种业务分支。未声称全部 33 个接口业务分支都经过测试。
- [云端真实回读](results/plugin-formal-readback.json)：通过已连接插件读取本地正式回执。首次并发建立连接时发生一次初始化 409，后续单独回读成功；原失败保留在 [首次记录](results/plugin-readback-first.json)，没有伪装为全程零故障。
- [保护行、成本、鉴权与接口检查](results/final-checks-02.json)、[隔离探针](results/isolation-result.json)、[验证策略](results/service-policy.json)。网络探针观察为超时且没有收到容器连接，另核对实际 token 无网络 capability；不把超时改写成显式拒绝错误码。
- [正式生成源码](proofs/formal/generated-source.lean)和 [完整回执](proofs/formal/receipt.json)。正例仅证明冻结的自然数恒等式与真实运行链，不证明 Gaussian、PDE、NS 或所有 mathlib。
- 三库来自 `snapshot-20261207T092849Z`，manifest SHA-256 为 `efddeee6f9d74a1c1cfd2f470c5d361dd0fafba0da24f9e85998c2e7cd6aaf27`。源压缩档、解压摘要与 SQLite 完整性通过，[传输记录](results/snapshot-transfer.json)。原项目存储与全局 LATEST 未修改。
- **历史仍不完整，旧证书及工作区只读。** 客户端独有 T-v3、T-v4 保存效果和后续缺失尾部均原样标明，不补造历史。历史原始工件总集尚未全部复制到本机；本地缺文件表示不可读取，不证明原备份损坏。新任务工件、日志、成本和公理审计均真实保存在本地。
- 无自动结清、消费者改变或数学预算改变。连续执行模式继续保留原授权：不设置累计次数上限，但维持单次资源、队列和隔离约束，成本不清零。

## 本机复跑

以下适用于已有 BRK 安装，不是从空机重建 SDK。操作脚本依赖原安装的目录及已授权私有凭据；本公开包不含数据库、API key、DPAPI 字节、分页签名密钥或 SDK。

在原工作目录运行：

```powershell
& outputs/brk_rollout_m5_20261128/Start-Gateway.ps1
outputs/brk_preview_mcp_20261209/test-env/Scripts/python.exe outputs/brk_local_recovery_20261209/control.py status
```

原 `Start-Gateway.ps1` 已指向新本地恢复分支，重复启动会复用当前服务和隧道。原入口和部署标记另存，旧本地归档的启动保护继续保留。服务由独立隐藏进程承载，不依赖当前工具命令持续运行。电脑关闭、休眠或网络中断仍会影响本地可用性。

[测试脚本](src/run_acceptance.py)通过真实 HTTP MCP 创建隔离的 BRK_DEMO 小命题，保存修订、Explore、Formal，再提交包含 `sorry` 的负例。冻结目标和新旧研究头分别读取；NS 数据库字节与五项核心义务测试前后未变。

只读影响预览已接入原 `get_record` 的 `change_preview` 子类型，没有新增工具。调用 `get_record(research_id="NS_INTERACTION_DEV_V01",record_type="change_preview",record_id=0)` 读取允许的案例。预览的 `current_now=null`，不授予数学验收或写入权限。源实现沿用 [只读接入包](../preview-read-integration-20261209/README.md)。

## 12 月 11 日切换边界

已通过 Windows Task Scheduler 创建并回读一次性检查，**北京时间 2026-12-11 01:05**，对应现有预约窗口开始后 5 分钟。[任务回执](results/scheduled-cutover-check.json)。电脑需开机且用户已登录；`StartWhenAvailable` 可在错过后补检查。这是检查任务，**不是已完成自动部署或迁移的承诺**。

截至本轮检查，CloudLab 预约 `223a857c-2227-4ad1-a608-7fa4c32d5f48` 仍未批准；窗口仅为北京时间 12 月 11 日 01:00–05:00，不能把四小时预约当作持续在线租期。没有新建或启动实验。

11 日实际切换必须依次完成：确认预约／可持续租期及节点；保留本地全部新增行和工件；冻结写入并备份；只在新云端分支恢复；重新核对 Linux 固定策略及独立 Lean 正反验收；确认云端读取、历史与新尾部齐备后，修改唯一隧道后端并开放新写入。不得双写、丢弃本轮成本、把 Windows 回执静默认作 Linux 当前证书，或通过日期直接跳过检查。未通过时继续本地。

本次完成的是本地可用性恢复及真实工具链验收；线上实际恢复、完整历史工件本地化和旧目标复核均未完成。
