# BRK 只读预览接入：代码与本地协议验收

2026-12-09，接续 [离线预览器](../change-impact-preview-20261209/README.md)（PR #363）。**接入代码及本地 MCP 验收完成；云端部署与原隧道回读未完成。** CloudLab 原节点到期，两次替换申请均在节点分配前失败，原因未知。具体依据见 [报告](REPORT.md)。

本次只处理 BRK 工程。数学消费者、研究方向、证明目标、证书与债务状态均未变，没有新 Lean 或模型 API 调用。

## 接口与用途

复用原 `get_record(research_id, record_type, record_id=0)`，增加只读记录类型 `change_preview`，不增加 MCP 工具或写入入口。`record_id=0` 返回可用输入目录；正整数选择固定登记的输入。`get_lean_capabilities`、`get_workspace_capabilities` 的返回值增加 `readonly_change_preview`，初始化说明补充调用方法。33 个原工具的参数 schema、名称、描述及注解在本地协议测试中逐项相同。

**以下为服务恢复并接入后使用的调用示例，现在尚不能在云端执行成功：**

```python
get_record(research_id="NS_INTERACTION_DEV_V01", record_type="change_preview", record_id=0)
get_record(research_id="NS_INTERACTION_DEV_V01", record_type="change_preview", record_id=2)
get_record(research_id="NS_INTERACTION_DEV_V01", record_type="change_preview", record_id=3)
```

2 对照旧 S 记录与联合目标，返回缺少桥接或新证明；3 读取联合目标自己的历史记录，确认声明映射中的目标相同，仍不授予当前验收。NS 目录只含 2、3、11；`BRK_DEMO` 目录含全部 14 个已有回归输入，其中 BL356 只是外部解析材料示例，不是 BL 在线账本。

这一步接入的是**固定登记的回顾输入**，并非任意在线目标迁移。它不自动从工作区提取完整证明依赖，也不接受客户端上传新用途、文件路径、源码、上下文或政策覆盖。新的真实变更可以先用原离线工具制作输入，再由维护者核对来源、登记数据与新摘要；无需为每个公式增加工具或修改预览算法。

## 实现与边界

- [preview_records.py](preview_records.py)：研究访问限制、固定输入登记、整包及单次读取摘要检查、调用原预览算法、原接口委托。
- [preview-registry.json](preview-registry.json)：14 项不可变输入映射及来源提交、包摘要。它是复现锚点，不是数学证书或授权签名。
- [mount_preview.py](mount_preview.py)：维护端入口。核对既有恢复包装的源码摘要，在原构造函数之后安装只读适配；不改写原包装文件，不绕过其 baseline、历史、版本及隔离检查。
- [test_preview_records.py](test_preview_records.py)：16 项标准库测试。
- [run_mcp_checks.py](run_mcp_checks.py)、[测试服务](mcp_fixture_server.py)：真实 stdio MCP、原 33 工具注册和原恢复包装，使用临时 SQL 账本及明确的无执行后端。

只有维护者固定的 Python 源码被加载；登记的数学源码和结果文件仅作为字节数据读取。新增预览子类型在 SDK 参数转换前严格检查三个字段，拒绝多余字段、路径式 ID、布尔值、浮点数及数字字符串。原记录类型与其他 32 个工具保持原委托行为。

所有预览均返回 `formal_acceptance_granted=false`、`permission_granted=false`、`debt_settlement=false`、`current_now=null`。历史验收、显式用途、依赖覆盖、成本种类及建议路由继续分别呈现。原 Formal 验收路径仍独立存在，本轮没有运行或重新认证它。

## 复跑

在仓库根目录，Python 3.9 以上、无第三方依赖：

```bash
python research/brk/preview-read-integration-20261209/test_preview_records.py
python research/brk/change-impact-preview-20261209/test_preview.py
python research/brk/change-impact-preview-20261209/verify_package.py
python research/brk/preview-read-integration-20261209/verify_public_package.py
```

MCP 集成复跑另需 Python 3.11 以上、固定依赖及已有 BRK 运行时源码；普通仓库克隆不包含完整私有运行时。固定依赖见 [test-requirements.txt](test-requirements.txt)，Windows 还会安装 SDK 要求的 pywin32、pytest 要求的 colorama。本轮实测 Windows Python 3.11.0，而生产冻结版本是 Linux Python 3.12.3；不声称二者同构。

```bash
python run_validation.py --runtime-source /local/brk/src --bundle ../change-impact-preview-20261209 --recovery-broker /local/brk/ops/recovery_broker.py --output /tmp/brk-preview-check-new
```

此命令从本目录运行，输出目录必须尚不存在。测试包装固定为归档版本 `b7668d28…`；运行时源码身份逐项记录。完整 [实际测试记录](results/validation.json) 与 [MCP 记录](results/mcp/report.json) 保留，调用本地维护端的命令和调用云端工具严格区分。上述 Linux 路径是待恢复环境的复跑形式，本次实际传输测试在 Windows 完成，未测试 Linux HTTP、隧道或生产 worker。

## 仍待完成

先取得符合原授权的单台可用节点，恢复已核对快照并保留未知尾部，完成原版本／隔离／计量／历史边界检查；再挂接本适配并从原隧道实际读取目录、正负记录和原查询。线上这一步通过前，本目录不能作为上线完成回执。

即使接入成功，也仍需一项新的真实用途变更来比较遗漏、错误拒绝、重新核验及注意力成本。本轮是回归与接口边界测试，不证明新增数学错误检出或经济收益。
