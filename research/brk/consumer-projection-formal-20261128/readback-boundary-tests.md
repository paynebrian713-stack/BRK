# 现有证书的云端只读复用边界抽验

2026-11-28（Asia/Shanghai）；BRK-01，分支 `brk/certificate-readback-boundaries-20261128`。基准 `082fdfbce0ad0e1d0c8a792cf565ea741c9df6f7`。本轮未发现新待核请求；只检查 PR #33 已有任务的实际读取边界，不新建工作区或证明任务、不改变服务端或原证书。

输入只从仓库已发布的 receipt.json、target.json、evidence-index.json 恢复，不用本地私有数据库补写结果。预期如下；尚未执行，不把预期当观察。

| 类别 | 检查 |
|---|---|
| 正向 | Formal 当前有效及冻结身份与已发布回执相符 |
| 状态区分 | Prepare 为 goal-prepared、Explore 为 exploration-compiled，均非数学证书 |
| 恢复 | Workspace 目标和最新 revision 与已发布输入一致；精确修订源码可读 |
| 工件 | Formal Candidate.lean 原始字节摘要与正式回执相符 |
| 拒绝 | 跨 research 读取任务；Formal task 配 Explore attempt；Explore 读取仅 Formal 持有的 audit 工件；跨 workspace 读取 revision；伪造 artifact cursor |

错误只有服务端明确的领域拒绝才计为边界通过；连接失败或初始化409不计。出现只读传输故障，最多以相同输入重读一次；不重提证明。结束时检查生产研究字段、任务列表 revision、任务尝试与执行预算未变化。

这是已部署接口的回归抽验，不是新数学实验、独立跨会话盲恢复、撤销测试或全面安全审计；FLOW-02 不据此整体升级。所有原有证书和收据保留原样。完成后在本文件记录实际观察及作用域。
