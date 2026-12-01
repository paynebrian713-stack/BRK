# BRK 生产复核与数学会话接续

2026-12-02，Asia/Shanghai。基准提交 `2648379db8a4e4cc4f60dd84afe744b66c9ddcff`。本轮是只读运行观察与交接，完整数据见 [OBSERVATIONS.json](OBSERVATIONS.json)，不产生新的 Lean 证书。

独立物理节点恢复已经在 [恢复验收 v2](../clean-node-recovery-20261202/README-V2.md) 完成。本轮回到实际使用：确认生产在线、任务可追溯及最近证书仍有效，结束这次恢复工程周期。继续数学研究使用现有接口；工程变更由具体失败任务驱动。

## 实际复核

- 云端实际加载 33 个 BRK 工具，工作区能力返回 Linux 隔离可用、禁止宿主回退；Lean 4.36.0、固定 mathlib 和验证器指纹保持原值。
- `NS_INTERACTION_DEV_V01` 的契约仍为 revision 1、19 项候选及 5 项未结清根义务。其冻结范围是 normalized periodic smooth instantaneous fields；原 NS 全历史与 Ξ 主轨没有因此完成消费者绑定。
- 以同一任务列表 revision `1261` 完成 9 页、411 个记录的读取，分页正常终止。另按状态查询，queued、running、budget-exhausted 均为 0。
- broker、私有隧道在线，PID 分别为 105876、105878，服务重启数均为 0。最近定时备份在北京时间 12 月 2 日 01:51:41—01:52:06 返回 success、exit 0。本轮未逐文件审计这一次最新备份；跨机恢复及私有归档摘要审计见上面的既有恢复报告。
- BRK CloudLab 实验 ready，实际租期为北京时间 **2026-12-06 20:29:28**；本轮没有创建、延租或删除实验。

| 列表状态 | 数量 | 含义 |
| --- | ---: | --- |
| verified-lemma | 46 | 历史任务状态；不等于 46 份证书全部当前有效 |
| goal-prepared | 79 | 目标准备成功 |
| exploration-compiled | 44 | 探索编译通过 |
| unverified | 163 | 未获验收，可能包括诊断与中间候选 |
| resource-limit | 79 | 历史资源受限，不能当成数学反例 |

这些记录混合目标准备、探索和 Formal，也包含失败后另起任务的修订，不能据此计算定理成功率、研究效率或工具净收益。本轮没有逐一审查全部失败原因。

连续研究策略仍为 `cumulative_limits_enforced=false`，不是重新启用累计 12 次封顶。每次执行的 CPU、内存、队列和隔离限制继续有效。抽查最近两项 resource-limit（`lean_b52a6fab9b3c47f48251966ebad276d9`、`lean_700d54ed54be47fa944799be2c0c767c`）均在 candidate-build 约 60 CPU 秒终止，exit -9、current=false；原记录保留。本轮没有放宽单次资源政策，也没有把它们推断成当前仍在排队的故障。

## 可以回读的近期证据

下表沿用原 request 名称，精确声明必须从对应工作区冻结目标恢复；B、S 或 reflection 名称不能代替数学声明或与论文的语义绑定。

| 原任务标识 | task_id | 本轮回读 | 原验收墙钟秒 |
| --- | --- | --- | ---: |
| ns129-full-record-reflection-formal1-20261201 | `lean_4859c9914f2242d9b8606081f28d3cfb` | verified-lemma / current=true | 67.825355 |
| ns129-actual-inputs-B-formal1-20261201 | `lean_c90a26e881494f23bb86bdf42fa427c6` | verified-lemma / current=true | 79.272400 |
| ns129-actual-inputs-S-formal1-20261201 | `lean_d1b8dee41120423aae4949a5c2b0e0b0` | verified-lemma / current=true | 88.786091 |

三份回执均显示五个执行阶段 exit 0、证据完整、上下文及目标当前、同一验证策略，实际公理为 Classical.choice、Quot.sound、propext。原恢复参考任务 `lean_84c6c7bd5e79457e86e42b19c6c34c12` 也回读 current=true。本轮检查的是服务端已有回执与动态有效性；没有重新运行这些证明，也没有重新下载并审计全部源码、证明 DAG 或原始日志。各摘要、工作区、修订、验收身份和阶段测量保存在 OBSERVATIONS。

`verified-lemma` 只覆盖各自冻结命题。三份回执的 consumer_binding 仍为 not-established、debt_settlement=false；不能据此结清 P04-b、完整 PDE、NS 或 Ξ 根债。

## 新数学会话的最短接续

1. 读取远程最新 README、AGENTS、STATUS，只接续当前已选的数学任务及其原文；本轮不改 NS-01 或消费者。
2. 调用 `get_workspace_capabilities`，再读取研究状态、contract 和 frontier，核对同一 head。此次观察的研究 head 为 `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；未来接手必须重新读取。
3. 复用上表证据时先调用 `get_lean_task`；用返回的 workspace_id 调用 `get_lean_workspace` 恢复冻结目标，再按 revision_hash 调用 `get_lean_revision` 取得原修订。需要完整证据时，用 `get_lean_attempts` 和 `read_lean_artifact` 读取并校验不可变工件。逐项核对量词、前件、定义、测度和论文消费者的对应。
4. 新命题继续用现有 create/save/run 工作区流程。Explore 成功后仍须 Formal 独立验收；写入请求使用稳定 request_id，未知提交先查询，避免盲目重复。
5. 实际受阻时交回具体 task_id、attempt_id、失败阶段和日志摘要，以及保持不变的原目标。BRK 会话区分数学证明问题、依赖缺失、服务错误和资源政策；先修复实际原因，再对原目标验收。目标／消费者改变及历史裁剪不由工程端代选。

## 本次停止边界

本轮交付是生产可用性与证据接续材料，零新 Lean 执行、零模型 API 调用。生产契约、源码、服务配置、数学预算和历史证据均未修改。当前观察未出现活跃任务或累计额度阻塞，不能外推为所有历史失败都已解决或所有 33 工具分支均通过。

工程周期停在已经实测的范围：不再为恢复演练扩建接口，不预先为每个新数学公式更新插件。数学会话按 STATUS 的 NS-01 原目标推进；BRK 保持服务并处理随后暴露的具体阻塞。完整首次奇异历史、Ξ 对原消费者的绑定以及研究效率增益仍须各自取得证据。
