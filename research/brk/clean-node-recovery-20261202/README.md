# 干净节点恢复：申请阻塞与生产保护检查

**当前裁定：尚未完成干净节点恢复。创建接口返回 HTTP 500，未取得新实验 ID；新节点上的 Lean 验收均未运行。** 上一轮同宿主新 SDK 的通过结论保留其原范围。

[PLAN.md](PLAN.md) 与 [freeze.json](freeze.json)先冻结于 main `b75d32b3ccd47d5eafe3aa6655224a8ed08de62d`（PR #165）。目标仍是相同真实径向积分/L² 工作区、相同源码/目标及原验收策略；只申请一台四小时 raw Ubuntu24 节点，现有 BRK、绿电、摄像头节点均保持。

## 实际执行结果

| 检查 | 实际结果 |
| --- | --- |
| 原 CloudLab 实验列表、元数据 | 成功查询，已有四个实验均 ready |
| 原 profile 精确版本 | 成功回读 c02c29f0-840c-4b92-9ad0-9f4d9257ea5b；raw Ubuntu24，无应用启动脚本 |
| 服务端 OpenAPI | 成功取得；已按其 ExperimentCreate 格式核对 |
| 创建请求 | 5 次均返回 HTTP 500 / Internal server error |
| 创建后的对账 | 每次重试前查询并按名称/项目过滤；最终未列出 brk-recovery-1202，未取得可用节点 |
| 生产节点作为负向样本 | 实际只读运行 preflight，被四项检查拒绝，退出码 2；未上传、安装或 Formal |
| 生产服务与原证书 | broker/tunnel PID 105876/105878、重启计数 0；原证书仍 verified-lemma/current=true |

创建尝试分别保留了原适配器参数、显式空 bindings/group、标准名称重试、等价四小时 stop_at、精确 profile 版本作为标识的诊断性请求；最后一项是兼容性探针，不宣称该别名被服务端支持。均未取得成功响应。请求与错误摘要见 [RESULTS.json](RESULTS.json)，没有把一次创建失败后立刻无条件重发；列表的 name 查询参数实测未过滤结果，因此采用客户端精确名称/项目过滤。

HTTP 500 的根因尚未确定，不能据此断言配额不足、权限不足或 CloudLab 整体不可用。本轮未修改 CloudLab 适配器或其认证配置，也未改用已有实验节点。另保留本地 Node16 缺少 fetch、profile 名称查询顺序错误和另一 API 地址读取失败的诊断；实际成功查询使用现有 Node 24.22.1。这些属于操作记录，不是 Lean 或数学失败。

## 已准备的执行入口

- [provision_once.mjs](provision_once.mjs)：一次申请前后均回查；错误后不自动循环 POST；要求新的输出目录，保留既有尝试。
- [preflight.py](preflight.py)：只读检查不同物理主机、实验身份、Ubuntu24、资源、空 BRK/SDK/镜像状态和备份入口。原生产节点已实测拒绝。
- [install_system.py](install_system.py)：只对通过准入的新节点安装冻结版本；记录下载包摘要、实际包清单及日志；不部署第二个生产服务。
- [run_clean_node.py](run_clean_node.py)：准入通过后才允许上传、安装，并复用上一轮已执行过的 SDK 重建及三项 Formal 控制流程。

Python 源码编译、Node 语法及 CLI help 检查通过。**系统安装入口、新节点正向准入及完整恢复包装流程尚未实测。** 生产负例仅验证防误用边界，不能替代干净节点正例。

仅查询或执行一次后续申请，使用本机现代 Node 和已有用户授权的适配器：

```powershell
& 'C:/Users/lvtao/.cache/codex-runtimes/codex-primary-runtime/dependencies/node/bin/node.exe' research/brk/clean-node-recovery-20261202/provision_once.mjs --query-only --out outputs/clean-node-query-01
```

确认没有匹配实验且创建端已可用后，去掉 --query-only，并使用新的 --out 目录。成功取得新节点后，从仓库布局运行：

```powershell
python research/brk/clean-node-recovery-20261202/run_clean_node.py --ssh-config <已核对主机密钥的SSH配置> --host <新节点别名> --out outputs/clean-node-run-01
```

这里的新节点别名必须指向本次 brk-recovery-1202 实验；不能填生产别名。完成后还须按原计划归档并回读证据，再释放本次新节点。当前未取得实验 ID，没有执行释放操作。

## 证据与接续边界

[RESULTS.json](RESULTS.json)保留五次请求、HTTP 结果、摘要、最终列表和实际负例检查；[生产证书回读](production-receipt-check.json)绑定原源码、head 及验证器指纹。原始 API 响应和本地日志保留在授权工作区，不上传 JWT、私钥、完整 profile 数据或数据库。

本轮新 Lean 任务为 0、模型 API 调用为 0；未安装新节点软件、未产生新数学证书或结清债务。下一步是先通过接口取得同规格的新实验，回读其 UUID/profile/物理节点并通过准入，再继续原冻结证明；不需要重建数学目标或增加插件接口。
