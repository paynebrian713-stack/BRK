# BRK 优化方案 · Agent 评测发布审计

2026-11-30 · 供 BRK 会话评审。建议先验证一个离线应用，不激活新的研究主任务。

## 决策

**用 τ²-Bench #499 → #580 → #788 作为主案例，交付一份能从发布决定追溯到具体证据的评测变更报告。** 现有 #608 用于回归。完成这条链以后，优先用 EvalScope 检查跨框架复用。公开案例通过后，最值得试的行业场景是一条真实退款流程的付费发布审计。

上线负责人要回答三个问题。哪个旧判断还能用，什么能用存档重评，什么必须重跑或补取业务证据。BRK 的价值要在实际报告中体现为准确的影响范围和更少的无谓复查。Inspect 已能重评与标记未评分，Harbor 已能按任务版本及执行锁分流，τ²-Bench 已有权威数据绑定和发布完整性检查。这些是必须对照的现有能力。 [Inspect 评分策略](https://inspect.aisi.org.uk/scoring-policy.html) · [Harbor 增量评测](https://github.com/harbor-framework/harbor/pull/2430) · [τ²-Bench 导出与绑定](https://github.com/sierra-research/tau2-bench/blob/768f3d8fe8528b4f32a5096f9ed008ae50f48ead/src/tau2/metrics/benchmark.py)

## 已有证据与可复用件

| 工件 | 这轮可继承的结论 | 证据范围 |
| --- | --- | --- |
| #608 及 BRK 迁移原型 | 同日志可以对应不同真实写入。相同起止状态也无法区分从未写入和写入后撤销。在受控状态覆盖模型内，满足前提的终态可以单向推出历史命题 | 固定原生案例及本机 Lean 引理。领域映射和生产取证仍需单独核对 |
| #499 的本地复跑 | 105 的参考写入失败，空轨迹 DB 子项为 1。64 删除失败重复步骤后完整重放，目标数据库哈希相同。把共享余额从 17 调到 25 的对照还会改变 44 的目标状态 | 原生评分器固定提交 `c7f66b2b1530ab22f58ec6b23ec111fefb977379`。双次复跑一致，只覆盖 DB 子项，余额调整为内存对照 |
| BRK 现有有限消费者审计 | 已有把反例、精确恢复、单侧界、阈值及覆盖范围分别记录的做法 | 当前公开 demo 的有限契约。评测适配和发布决策目前在仓库原型侧 |

起点是已有的 `migration.py`、证据收据与复跑控制。它当前做固定作用域的布尔判断和有限方向迁移。评测适配层要补的是必需项判定、证据状态传到发布消费端，以及实际生效输入的核对。 [BRK 前一轮代码与结果](https://github.com/paynebrian713-stack/BRK/tree/9266a0936603b42d0d4ad1591bddddbdecbbe82a/research/brk/eval-evidence-migration-20261130) · [BRK 现有衔接能力](https://github.com/paynebrian713-stack/BRK/blob/7aa6b45ea353969385bbed18743aa2850c78fea2/docs/BRK_PROJECT_INTEGRATION.md) · [#499 复跑数据](gold-reference-result.json)

## 主案例如何做出增量

#499 是金标准写入失败。#580 的候选修复在特定情形撤回 DB 判定。#788 的公开复现把该评分组件接入 v2.0.0，使用通过的自然语言评分桩，观察到 `db_check=None` 与总分 1.0 同时出现。公开复现的实测终点是评分记录，完整提交导出待实际核验。#571 的数据修复还涉及发布绑定问题。对注册表的 `tasks.json` 改动能否进入已发布语言包，必须从运行实际加载的绑定重新确认。 [#499](https://github.com/sierra-research/tau2-bench/issues/499) · [#580](https://github.com/sierra-research/tau2-bench/pull/580) · [#788](https://github.com/sierra-research/tau2-bench/issues/788) · [#571](https://github.com/sierra-research/tau2-bench/pull/571)

| 控制 | 预期验收 | 最早可定位的原因 |
| --- | --- | --- |
| 105 参考写入失败，原始标量为 1，DB 为必需项 | 明确未评分或待补证，发布通过数不增加；在约定的覆盖报告中可见 | 金标准参考无有效目标状态 |
| 64 的失败重复步被删，合法后续步和目标状态一致 | 已核对的 DB 判断仍有效，诊断单独记录。换掉真正写入的后续步应撤回该等价结论 | 成功操作及目标哈希的同作用域见证 |
| 改共享余额修 105，对照任务 44 | 报告连带影响。若只改 105 的任务文本，标出运行问题已改变，历史轨迹需要按新输入重跑才可用于新版比较 | 共享数据或 Agent 可见输入发生变化 |
| 必需项缺证，其他项通过；另测可选项缺证和有效的明确失败 | 必需项缺证阻止宣称通过。可选诊断按契约走。有效的必需项已失败时，合取可以判失败，同时保留其他缺证原因 | 声明的验收项与发布规则 |
| 注册表文件已更改，发布语言绑定仍装载旧任务 | 审计显示实际采用的旧工件。按需补证、重评或按新输入重跑 | 发布产物与编辑对象的绑定差异 |

首轮固定发布版 [v2.0.0](https://github.com/sierra-research/tau2-bench/releases/tag/v2.0.0) 的 Git 目标 `989d3285ae669e49503324bdb9981bf14fccedeb`，以及 #788 援引的 #580 组件 `c60c8c12c5289bf8667e05b571cb6a3996e386fa`。`text-v1` 的数据修订为 `regional-release-data-v16`，英语 Retail 绑定为 `e73f190f6820db05b0baa8472505f4676d3c40114bae0fe93f5fbd56d8321bf3`。先跑该 cell 的 105、64 和一个正常通过控制。44 属于注册表影响范围对照，在 `retail_50` 发布子集之外。中文绑定的不同摘要可用于绑定错配控制，中文评分需要另做复跑。 [发布 frame](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/data/tau2/benchmarks/text.json) · [发布任务集合](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/data/tau2/task_subsets/retail_50.json)

原生基线、公开候选组件与 BRK 报告使用同一个冻结样本清单。沿原生测试的方式用 `Results.save` 生成有效的运行元数据，再实际调用 `read_task_trials`、`export_submission` 与汇总。自然语言评分桩仅隔离传播路径。用明确的请求范围或构造小 frame，且按固定版本的聚合要求报告。v2.0.0 以 `scored == owed` 检查完整性，后续主线的基础设施错误处理有变化，以实际实现为依据。 [原生导出测试](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/tests/test_benchmark/test_judged_submission.py#L64-L112) · [固定版本聚合器](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/src/tau2/metrics/benchmark.py#L469-L494)

## 最小实现与验收

1. **接入数据，沿用收据。** 先做仓库侧 CLI。读实际发布 frame、语言绑定、任务、评分来源和结果文件；以受支持的真实输入建立最窄的依赖。收据记录同一次运行的资料来源、是否必需、所用规则与版本、当前证据状态、首次失效边和下一份缺件。优先引用上游已有强标识；对无从核准的输入保留待补证。
2. **按证据选择工作量。** 语义与核对过的依赖一致时沿用。条件改变但已有明确的单向蕴含时迁移。规则改变且旧证据仍覆盖时重评。Agent 实际所见输入改变时，按新输入重跑。历史凭据缺失时优先回源，重跑生成的是新运行证据。证据冲突保留两方来源并暂停受影响项。
3. **让发布消费端读到同一判断。** 保留原始数字，额外输出 `pass / fail / unscored` 及原因。必需且为合取的验收项全部已验证通过时才计入发布通过。评分样本、未评分、未执行与基础设施错误按固定 frame 记账。抽样或不完整批次明确标记适用范围，聚合覆盖与通过数一起显示。先跑真实导出链和本地发布报告，再决定是否把报告接入 CI。
4. **交付可复跑的差异。** 一条命令输出逐项 JSON 和一页人类可读报告，单项能回读至原始证据或缺件。给出同样本的原生及候选基线输出，报告错误复用、错误放行、经核对可保留的判断、重评／重跑次数和实际接入工时。阈值覆盖和语义一致时才谈时间节省。

首轮建议限定两个人日、零模型 API 调用。验收要求已知负例零错误放行、正对照全部保留、必需未评分在发布覆盖中可见。由另一会话只凭固定来源重跑并加入一条我们未用来设计判定器的对照。若最新上游基线已完整提供逐项证据和同样的发布决定，保留其中的对照测试，将开发预算用于有真实增量的案例。

## 更复杂、有商业意义的下一关

**跨框架优先验收 EvalScope #1608。** 公开报告确认旧版曾把 Terminal-Bench 缺失的验证器结果当作 0，跳过异常又可能隐去运行缺口。它与 τ² 案例构成双向控制，一边防止缺证误计为通过，一边防止缺证误计为模型失败。以已合并的 #1610 和 #1616 为强基线。用公开测试控制模拟完整通过、有效的 0、基础设施错误与补回缺件，测能否由同一个 BRK 核心定位和归类受影响项、沿用无关结论，并在补证后只更新受影响项。已有公开报告的完整原始运行不可取得，本计划按公开源码与测试复现。 [EvalScope 问题](https://github.com/modelscope/evalscope/issues/1608) · [拒收无效结果](https://github.com/modelscope/evalscope/pull/1610) · [报告运行完整性](https://github.com/modelscope/evalscope/pull/1616)

Harbor #4166 备选测输入变更。以 #4168 的内容摘要修复为基线。正对照可测对话文件位置改变但受控 Agent 实际解析的会话一致。只有实际读入内容、执行器版本和依赖经过核对，才考虑保留相应判断。内容变更和旧锁缺证用作负对照。 [Harbor 问题](https://github.com/harbor-framework/harbor/issues/4166) · [Harbor 修复](https://github.com/harbor-framework/harbor/pull/4168)

**首单候选是一次真实退款流程的离线发布审计。** 客户提供 5–10 条脱敏争议轨迹、两版验收条件及支付或订单系统的对账凭据。把「请求已收到」「截止点渠道状态」「完整观察期内无重复退款」写成三个独立验收项。Adyen 等支付链路会异步处理，接口收件和验证通过之后仍可能失败或冲回。无重复的断言要有覆盖指定时间窗的业务记录。交付误放行／误拒定位、哪些旧结论可留、缺哪份业务凭据和客户可在自己环境复跑的回归。由真实负责人确认是否改变上线决定，记录重评与重跑实际工时，再积累经确认的接口和规则。是否签单、续用和节省成本待实测。 [Adyen 退款证据语义](https://docs.adyen.com/unified-commerce/referenced-refunds/) · [Anthropic 真实故障回归实践](https://www.anthropic.com/research/demystifying-evals-for-ai-agents)

## 给 BRK 会话的第一项任务

请先检查发布版 v2.0.0 的实际英语 Retail 绑定和导出入口，列出一条可从评分记录走到真实导出状态的最小执行路径。只交回四件事。固定版本和输入、复用的现有文件、三类正负对照的预期、需要新增的最小接口。认可这条路径后再冻结实验并执行，可以优先用已有模块接出仓库侧回执。

本地 #499 对照可作为第一步回归。[复跑程序](gold_reference_check.py) 复用 [前一轮固定版本的 Python 环境与源码](https://github.com/paynebrian713-stack/BRK/tree/9266a0936603b42d0d4ad1591bddddbdecbbe82a/research/brk)。以下在能保留 Git 原始字节的 shell 中运行。报告记录历史复现；上面的发布导出实验仍待执行。

```sh
git -C TAU2_SRC show HEAD:data/tau2/domains/retail/tasks.json > retail-tasks.json
python gold_reference_check.py --source TAU2_SRC --tasks retail-tasks.json \
  --prior BRK_PRIOR_TAU2_CASE --migration BRK_PRIOR_MIGRATION_CASE --output rerun.json
```
