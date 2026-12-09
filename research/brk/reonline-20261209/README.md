# 本地重新上线与日志解码修复

2026-12-09，北京时间。按用户“重新上线”恢复原本地 Windows 恢复分支和原私有隧道。云端插件实际可用；本轮没有运行新的数学证明，也没有切换 CloudLab。

## 实际发现与处理

隧道启动器在读取合并的子进程日志时，以严格 UTF-8 解码遇到 `0xb3`，抛出 `UnicodeDecodeError` 后退出。原失败日志末尾为北京时间 20:11。检查时 broker 同样没有运行，尽管状态文件仍写着 running；broker 退出的原因本轮尚未确定，不据隧道异常推断它的退出原因。

将启动器 doctor 和持续日志读取的两处解码设置为 `errors='backslashreplace'`，并同步生成入口。有效 UTF-8 保留，异常字节用反斜杠转义显示，随后输出继续读取；原密钥遮蔽保持。它只改变运维日志解码，不改变数学验收。

先保存原日志和 ACL 记录；确认没有活动 Lean 任务后，用原审核过的、受范围限制的 SDK 恢复操作清理上次异常退出遗留的访问授权，再由原入口启动 broker。原隧道停止保护还正确拦住了一个已被 Codex 占用的旧 PID。通过原可执行文件身份检查确认两个旧 PID 记录已失效后，将记录私下留存；没有终止无关进程，也没有放宽身份保护。再次运行原启动入口成功，重复运行复用现有 broker 和 tunnel。

## 验收结果

- 实际插件：上线后 16 次调用，14 次正常、2 次预期拒绝、0 次非预期错误、0 次重试。其中两轮各 6 个并发查询全部成功。上线前那次 `Session terminated` 单独保留。
- NS state / contract / frontier 的 head 相同；仍为 revision 1、19 项候选和 5 项未单独认证的核心义务。
- 当前 Windows NS393 与 DEMO 回执仍为 `verified-lemma/current=true`；旧 Linux NS129 回执保持 `historical-verified-lemma/current=false`。这是回读，不是重新运行 Lean。
- 未登记预览 ID、把路径冒充记录类型均被正确拒绝；预览没有授予验收或权限。未认证的本地 health 请求返回 401。
- 三个 SQLite 文件和恢复范围元数据的 SHA-256 在操作前后完全相同；912 项现代任务、921 次尝试、141 个工作区、620 个修订均未增减。没有活动任务被中断、自动重放或清零成本。
- 原 33 工具、四项证明/执行策略指纹、`no_host_fallback`、初始化通知补发配置保持。实际 OS 隔离能力可读。零新 Lean 任务，零模型 API 调用。

详细数值见 [本机后验检查](results/after.json)、[真实插件调用](results/remote-checks.json)、[日志回归](results/logging-test.json)和[旧 PID 对账](results/stale-pid-reconciliation.json)。原始私有日志、凭据和 ACL 内容没有公开；公开的是摘要和相关源码。

## 可复跑的解码与遮蔽测试

从此目录运行，Python 3.11 即可，不需要模型 API、OpenAI 密钥或 SDK 安装：

```powershell
python tests/test_mixed_log.py --launcher src/launch_tunnel.py --output ./rerun
```

测试对实际部署源码提取两处解码设置与遮蔽函数，先复现严格解码的真实流式失败，再验证 doctor 和持续读取可保留后续输出及中文、转义坏字节、遮蔽合成密钥。它使用真实 Python 子进程和合成日志，既不是 Lean 证书，也不冒充 OpenAI 控制面测试。

首次测试误以为 Windows `subprocess.run(capture_output=True)` 一定向主线程抛出解码错误，实际错误发生在读取线程，导致测试断言失败。保留该失败版本；最终负对照改用与生产崩溃一致的 `Popen` 流式读取。生产修复没有为迁就该错误断言而改变。

## 运维与边界

当前后端为 `http://127.0.0.1:18763/mcp`，仍由原私有隧道提供云端访问。原启动入口为 `outputs/brk_rollout_m5_20261128/Start-Gateway.ps1`，实际运行源位于 `outputs/brk_local_recovery_20261209`；本目录只保存本次变更与证据，不是第二套部署。

保留全部历史缺口、未完整计量费用及本地未恢复的旧工件范围。没有增加自动重启服务，也不承诺无限时长可用。12 月 11 日仍先检查预约和节点，保存所有本地新增尾部，满足恢复及唯一写入端条件后才切云端；本轮未申请节点或自动切换。运维总 CPU 与人工成本未完整计量。

本轮仅处理 BRK 运维阻塞，不接手 NS / 界限论数学推导，不改变消费者或结清根债务。
