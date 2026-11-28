# 现有证书的云端只读复用边界抽验

2026-11-28（Asia/Shanghai）。BRK-01，开工认领分支 `brk/certificate-readback-boundaries-20261128`，PR #36。输入基准 `082fdfbce0ad0e1d0c8a792cf565ea741c9df6f7`。恢复材料为同目录已发布的 receipt.json、target.json、evidence-index.json 和 proof_body.lean；没有用本地私有数据库补造回执。

## 实际结果

本轮检查全部11个用例，6项正向／状态读取通过，5类错配请求明确拒绝，未发现须修复的服务端缺陷。[逐项输入、观察与前后状态](readback-boundary-tests.json) 保留完整错误原文。

| 用例 | 实际结果 |
|---|---|
| Formal 回读及冻结身份 | verified-lemma/current=true；acceptance identity、冻结定义、head、源码摘要与已发布回执相符 |
| Prepare | goal-prepared/current=false/mathematical_certificate=false |
| Explore | exploration-compiled/current=false/mathematical_certificate=false |
| Workspace | 原目标文本、导入、head 和 latest revision 与仓库一致 |
| 精确修订 | workspace、revision、proof_body 格式与完整源码一致 |
| Formal 工件 | Candidate.lean 579字节，实际重算 SHA-256 与回执相符 |
| 跨 research 的任务 ID | INVALID_ARGUMENT：unknown task in this research |
| Formal task 配 Explore attempt | INVALID_ARGUMENT：unknown attempt for this task |
| Explore 读取仅 Formal 持有的 audit | INVALID_ARGUMENT：unknown finalized artifact |
| 跨 research 工作区读取修订 | INVALID_ARGUMENT：workspace not exposed in this research |
| 不合法工件游标 | INVALID_ARGUMENT：invalid continuation cursor |

源码 SHA-256：`ede5be0df52ad46c51bbc9be7327c0365b153049593297eb70bea94841f810e2`。五类拒绝均未返回工件字节。回读错误须同时检查 isError、structuredContent.error_code 及 text；不能只把一个非空 JSON 对象当作成功。

为补录完整错误原文，负向请求进行了只读复读。用例相关 BRK 调用为17次：6次正常返回、11次领域拒绝；不含启动恢复与收尾的状态／预算读取。11是用例数，不是调用次数。初次整理只保留 error_code、以及匹配器未包含 unknown finalized artifact 的措辞，均属本轮报告整理问题；补全后按相同“明确领域拒绝且无工件字节”标准核对，不是修复了后端或放宽预期。

## 状态、成本与范围

生产 head、contract、revision 1、19项候选、五项根义务、consumers/payments/budget/verified_results 均与抽验前一致。任务列表 revision=33、4项任务及其 current attempt 不变；目标任务执行次数仍1，批次执行次数仍5，已计执行 wall/CPU 不变。新增 Lean 执行0次、新证明证书0份；API读取本身和模型的成本未测，不能解释为整个复盘零成本。

这是当前云端连接上的只读回归，不是另建独立会话、盲恢复、撤销／策略升级或完整安全审计；未检查多页游标一致性、压力负载或同一 research 中第二个工作区的错配。不能据此将 FLOW-02、Gaussian/PDE 绑定或数学债务升级。本轮没有更改服务端、验证器、生产证书或原验收收据。

## 收束

仓库开放 Issue／PR 和当前任务目录未发现新的待核请求或工程故障；这不是声称能看到其他会话尚未提交的工作。现有证书状态有效，客户端边界抽验完成。本开发会话接下来接收数学主轨明确的待核命题／候选源码，或处理实际故障；不自动扩展新的 PDE、平台或重复回归轮次。全局数学任务继续以 STATUS 为准。
