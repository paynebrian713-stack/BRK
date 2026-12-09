# BRK 隧道初始化 409：定位与修复

2026-12-09。修复基准主线 `da2b92460b225f71e0268bb3e5fe723a429bc91a`；不推进 NS 或界限论数学命题。

**直接原因已定位到官方 tunnel-client 的 stdio 初始化保护。已启用官方通知补发选项，生产云端三轮并发共 18 次调用均成功。**

原错误是 HTTP 409、JSON-RPC `-32002`、`error_type=mcp_initialization_required`、`origin=tunnel-client`。它在隧道向 BRK 前端写入请求之前产生。不是本次 Lean 证明失败、额度耗尽或研究数据库错误。

当前 `tunnel-client 0.0.21+714f2d67844b660af25754f1d19b0360b346b13b` 使用共享 stdio 子进程。旧式调用必须完成 `initialize → notifications/initialized → tools/call`。每次新的旧式 initialize 会重新关闭就绪门；通知到达前，并发工具请求会被正确拒绝。原配置没有开启通知补发，留下了这段间隔。原生产日志不包含完整入队时序，不能据此重建每条云端消息的全部先后；同版真实二进制已对该间隔做可控复现。

官方代码中的保护和补发顺序见 [固定版本源码](https://github.com/openai/tunnel-client/blob/714f2d67844b660af25754f1d19b0360b346b13b/pkg/mcpclient/serialized_forwarding_transport.go)，配置及 stdio 单实例要求见 [固定版本文档](https://github.com/openai/tunnel-client/blob/714f2d67844b660af25754f1d19b0360b346b13b/docs/configuration.md)。未升级二进制、MCP SDK、Lean 或 mathlib。

## 修改

在唯一隧道的 profile 生成器中加入：

```yaml
mcp:
  stdio_send_initialized_notification: true
```

该选项在成功的 initialize 响应后、放行下一条请求前，向子进程发送 `notifications/initialized`，并抑制调用方迟到的同一次重复通知。它不合成 initialize，不放行未初始化调用，不重放被拒请求，也不生成数学证书。

修改已进入 `outputs/brk_local_recovery_20261209/launch_tunnel.py` 及其重建来源 `prepare_entries.py`。先通过官方 doctor，再停止旧隧道、启动新隧道，避免同 ID 双实例。BRK broker PID 始终为 `33444`；三库、恢复范围、凭据字节和证明指纹未变。[部署回执](results/deployment-result.json)。11 日恢复线上时须保留此字段，不从旧缺省模板重新生成缺少它的配置。

## 实际测试

| 层次 | 结果 |
| --- | --- |
| 同版真实 tunnel-client，补发关闭 | 三次初始化间隔内请求均 409 |
| 同版真实 tunnel-client，补发开启 | 同样三次请求均 200 |
| 安全负例 | 两种配置下，未 initialize 的工具调用均被拒绝，且未写到子进程 |
| 通知重复 | 两种配置均只向子进程写入每轮一次 initialized 通知 |
| 当前生产云端插件 | 三轮、每轮 6 个并发只读调用，18/18 成功，没有重试 |
| 输入边界 | 陈旧 head 与未登记 preview ID 两次请求均正确拒绝 |
| 证据状态 | 原 Windows 小命题 current=true；NS 三读同 head、19 候选、五项未结义务不变 |
| 数据与执行 | 三库及恢复范围摘要、任务/尝试/工作区/修订数量未变；0 次新 Lean、0 次写工具、0 次模型 API |

[复核结果](results/verification-result.json)、[真实二进制正反控制](results/real-client-fixture-summary.json)、[20 次真实云端回读](results/remote-readback.json)。fixture 仅用本机合成控制面及合成 MCP 对端，验证真实隧道二进制的传输行为；**它不代表 OpenAI 控制面实现、BRK 数学验收或 Lean 证书**。生产回读单独运行和记录，不以 fixture 冒充。

## 复跑与边界

在原安装工作目录执行：

```powershell
outputs/brk_preview_mcp_20261209/test-env/Scripts/python.exe outputs/brk_local_recovery_20261209/control.py status
& outputs/brk_rollout_m5_20261128/Start-Gateway.ps1
```

常规启动会保留已配置的补发项并复用当前单实例。研究工具输入和原 33 接口均未修改。

真实二进制 fixture 使用 [测试脚本](src/test_real_client.py) 和 [合成对端](src/synthetic_stdio.py)，默认拒绝覆盖已有测试目录。要再次运行，给本次输出另设目录/名称；不得复用原 request ID 覆盖记录。生产修复 [apply_shim.py](src/apply_shim.py) 也拒绝重复覆盖已有部署尝试；正常使用不要再次执行它。

本轮只验收所列冷启动及两轮已连接并发读取，不是无限时长稳定性或所有协议版本的保证。原历史缺口、旧工件未全部本地恢复、11 日线上预约及迁移条件保持。本次配置不自动完成线上迁移或债务结清。

## 保留的测试开发失败

首次合成对照的命令行把 Windows 反斜线传入 shell 风格解析器，子进程未启动；修为与生产相同的带引号正斜线路径。随后测试用 `monotonic_ns()` 生成的两个请求 ID 在该环境碰撞，使控制面 fixture 误读缓存响应，换 UUID 后消除。对应失败目录、profile、日志及第三次失败 JSON 均保留；它们是测试程序问题，不归为生产隧道根因。最终同一真实二进制关闭补发与开启补发的 35 项断言均通过。
