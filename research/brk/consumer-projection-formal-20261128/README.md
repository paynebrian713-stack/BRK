# 消费者投影引理：M5 核验与本会话职责收束

2026-11-28（Asia/Shanghai）。认领：BRK 开发会话，分支 `brk/consumer-projection-formal-20261128`；归属 BRK-01，不领取 NS-01 数学主线。

本轮唯一核验目标来自 [PR #28 对应工件](../../ns01/cross-record-xi/best-transport-pressure-consumer-adapter-20261128.md) §4：实际正交投影产生的残差对测试 ψ 的查询，等于对 ψ 正交补分量的查询，并受两向量范数乘积控制。使用 mathlib 的真实 `Submodule.starProjection`、`inner` 和范数；不把目标等式或范数界作为前件。

目标与候选分别保存在 [target.json](target.json)、[proof_body.lean](proof_body.lean)。预期是通用内积空间中的经典投影/Cauchy–Schwarz 引理，不主张数学新颖性。Gaussian 密度转换、实际 derivative span、时间积分、PDE 压力、source quotient 与 Hall 联合支付均不在本轮形式范围。

当前状态：已冻结待提交规格，尚未编译或验收。后续仅按真实 M5 回执更新。执行上限沿现有策略，计划最多两次 Explore、一次 Formal；准备与所有失败按服务端实际预算计费，不重置或增加预算。无法验收时保留失败及未核验状态。

## 职责与历史保留

- 本会话本轮处理实际工具能力、冻结目标、证明源码、真实验收与证据交接。不给其他数学会话重新指定方向。
- PR #24、#26、#28 保留为手工解析附属材料；本会话不再沿其文末自动扩展热损失／压力／尾项支线，不将它们列成 Hall 必要前置条件。
- NS-01、径向 NS 和全局消费者继续以 STATUS 及人类决策为准。本轮不暂停其他会话、不删除既有历史。
- 已实际重新发现33个 BRK 工具，工作区隔离可用、无宿主机回退；旧的“当前开发会话无工作区工具”描述不再适用。该能力事实不等于 FLOW-02 仓库-only 恢复已通过。

## 冻结上下文

Research `NS_INTERACTION_DEV_V01`；head `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；契约 `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`，revision 1。M5 policy `m5-appcontainer-frozen-workspace-v1`，验证器指纹 `34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b`。

本次准备新独立引理不改变消费者、预算版本、scope 或五项核心债务；证书成功也须区分 theorem acceptance 与 consumer binding／debt settlement。
