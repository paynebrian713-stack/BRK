# 2026-12-14 本地重新上线

用户要求恢复本地 BRK。复用原 Windows 恢复分支 `recovery-local-20261209-windows`、`E:/brk-local-1209/data` 及原私有隧道，不切换 CloudLab，不改变数学消费者或验收政策。

## 实际操作

初检本地 health 不可用，未发现 broker、隧道或 Lean 进程；云端 capabilities 请求返回连接层 SSE 429。旧状态文件仍写着 running，不能作为服务在线的证据。退出原因未确定；12 月 9 日的日志解码修复及初始化通知补发配置仍在，本次没有修改它们，也没有把这次停机归因于同一个旧异常。

保存原运维日志和授权记录，确认无 queued/running 数学任务后，以原审核过的受限 SDK 操作恢复 10 个目录的遗留访问授权，再实际运行原入口：

```powershell
& outputs/brk_rollout_m5_20261128/Start-Gateway.ps1
```

broker 与 tunnel 以原独立隐藏进程方式恢复。再次运行该入口，复用同一 broker 和 tunnel，未启动第二个写入端。没有安装或升级 SDK，没有修改服务源码，没有重放或新建证明任务。

## 实测结果

- 认证本地后端 `http://127.0.0.1:18763/mcp` 与隧道均 ready，33 个工具可用。
- 上线后从本会话的实际 BRK 插件完成 10 次调用：8 次正常、2 次预期拒绝、0 次非预期错误、0 次重试。其中一轮 6 个并发请求全部通过。未登记预览 ID 和文件路径记录类型均正确拒绝。
- NS state / contract / frontier 同 head，revision 1、19 项候选、5 项未单独认证核心义务均保持。
- 当前 Windows NS393 / DEMO 回执仍为 verified-lemma、current=true。旧 Linux NS129 回执保持 historical-verified-lemma、current=false。这是回读，不是本轮重新运行 Lean。
- 三库及恢复范围元数据操作前后 SHA-256 完全相同；912 项现代任务、921 次尝试、141 个工作区、620 个修订未增减，所有任务状态计数不变。
- 原四项策略指纹、隔离能力、禁止 host fallback、日志解码及初始化通知补发配置保持。未认证本地请求返回 401，预览没有授予权限或数学验收。

具体记录：[操作前](results/before.json)、[准备阶段](results/preparation.json)、[本地后验](results/after.json)、[云端插件实测](results/remote-checks.json)。原始运维日志、凭据和 ACL 内容私下保留，没有公开。

## 保留边界与接续

零新 Lean 任务、零模型 API 调用，无数学债务结清。完整历史、旧 T-v4 效果、未完整计量费用以及未本地化的历史工件缺口保持；本次启动不补全这些记录。运维总成本未完整计量。

本轮没有申请或切换云端节点；12 月 11 日是既往计划日期，不是未来自动切换承诺。后续云端迁移仍需实际节点、保全全部本地新增尾部、唯一写入端和 Linux 独立验收。当前数学会话可继续使用原插件；新写入继续遵守原恢复请求前缀及旧 ID 只读约束。

本报告只覆盖启动与读取连通性；未另跑写入—Explore—Formal 闭环，也不承诺主机关闭或休眠时仍可提供本地服务。
