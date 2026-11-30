# Agent 评测发布审计：英语 Retail 最小导出路径

2026-11-30 · BRK 开发分支的第一项路径审查。依据[评审方案固定稿](https://github.com/paynebrian713-stack/BRK/blob/17811fbe4d4b00cfed0e303efa6f80cb4f98db43/research/brk/agent-eval-release-audit-plan-20261130/README.md)，本轮只交回固定输入、复用模块、对照预期和最小接口，不提前执行待冻结的发布实验。

**结论：可以用原生 API 接通评分记录→真实 JSON 导出→请求范围汇总。最少补一个仓库侧审计入口，把逐项证据状态转成发布消费端读取的状态；不新增 MCP 工具，不改线上服务或 Lean 内核。** `RewardInfo` 到 `TaskTrial` 的投影是关键连接点。

实际完成了 31 份固定源文件的 Git blob 身份及 SHA-256 核对、JSON 成员检查和导出器 AST 检查，见 [source-inspection.json](source-inspection.json)。**没有运行 τ²-Bench、重算动态 binding、重新复跑 #499，或执行新的评分／导出实验；模型 API 调用为 0。** 下述运行结果均是待验预期。#499 原结果仅作有来源的历史依据，不挪作本轮 v2.0.0 结果。

## 一、固定版本和输入

| 对象 | 冻结值／核查结果 |
| --- | --- |
| 发布标签 | `v2.0.0` 的 annotated tag 为 `acd66c4d8681ce27ef0cbb4839d24f87218b9b9c`，实际指向提交 `989d3285ae669e49503324bdb9981bf14fccedeb` |
| 运行及原生导出代码 | 上述发布提交，Python `>=3.12,<3.14`，安装时沿用该提交的依赖锁；本轮可见本机解释器未满足要求，未用旧解释器冒充运行 |
| #580 候选组件 | 只替换提交 `c60c8c12c5289bf8667e05b571cb6a3996e386fa` 的 `evaluator_env.py`；其余运行时仍为 v2.0.0；不是声称 #580 已合并 |
| 发布 frame | `text-v1`，revision `regional-release-data-v16`，18 cells，每 cell 50 题，首轮 trial `[0]`，官方分母 **900** |
| 英语 Retail 声明绑定 | `e73f190f6820db05b0baa8472505f4676d3c40114bae0fe93f5fbd56d8321bf3`；这是发布清单中的值，本轮没有调用 `binding_revision` 独立重算 |
| 英语运行加载来源 | `en/pack.yaml` 声明 `source: registry`，但有 `retail_tasks_en.json` 和 `retail_metadata_en.json`；同 ID 的 50 份已发布任务替换注册表任务，不是直接使用 `domains/retail/tasks.json` 的全部最新内容 |
| 首轮请求范围 | 按发布顺序选 canonical IDs **17、64、105**，英语／Retail，单 trial。17 为正常写入控制，64 为可保留的 DB 消费者控制，105 为必需证据撤回控制 |
| 附属控制 | 68 的只读错误；44 的共享余额影响。44 不在 `retail_50` 内，不混入发布样本分母；可选项／明确失败使用单独标记的策略单元控制 |

三个 subset 的原始字节摘要均与 manifest 一致；50 个英语替换任务与 metadata 对应一致；17、64、105 均属于正式 subset。105 仍有 `106_0` 参考交换，64 仍有 `64_6` 失败交换和 `64_7` 合法修改。三题的 `reward_basis` 均是 `DB + NL_ASSERTION`；17、64 的 NL 断言列表为空，105 非空。

来源：[发布 manifest](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/data/tau2/benchmarks/text.json)、[英语绑定](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/data/tau2/multilingual/en/pack.yaml)、[任务替换逻辑](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/src/tau2/multilingual/runtime.py#L283-L347)。后者仍会加载未被替换的注册表任务；不能由某一题被覆盖推断整个注册表都不影响绑定。

## 二、最短调用路径和可复用模块

以下是待实现的测试夹具调用顺序，**不是已经存在的一条 BRK 发布审计命令**。不走 `tau2 run`，不启动 Agent 或用户模型。

| 顺序 | 复用入口 | 必须保留的语义 |
| --- | --- | --- |
| 1 | `runner.presets.resolve_benchmark(BenchmarkRequest(...))` | `preset="text"`；`TextRunConfig(num_trials=1, task_ids=["17","64","105"], workers=0)`；`languages=["en"]`、`domains=["retail"]`。由原生 resolver 生成完整 frame、三题 selection、条件指纹和执行计划，不手写缩小的官方分母 |
| 2 | `load_cell_language`、`select_run_tasks`、`get_info(config, tasks=tasks)` | 使用真正生效的语言任务、DB、policy、工具规则及任务上下文，保留 `benchmark`、`language_artifacts`、`language_tasks` 等原生元数据 |
| 3 | `Environment.get_response`／`set_state`；`evaluator.evaluate_simulation(..., EvaluationType.ALL, ...)` | 用原生工具构造受控消息轨迹、严格重放。正常题和 64 保存实际写入；105 使用空 Agent 轨迹。只对 105 的 NL 判定使用明确标记的通过桩，以隔离传播路径；桩不证明真实自然语言判断成立 |
| 4 | `Results(info=info, tasks=tasks, simulations=sims).save(...)` | 文本结果写入 `ROOT/en-retail/results.json`，`format="json"`；每个 simulation 绑定同次运行的 `language_context`；原生分数、诊断和消息均保留 |
| 5 | `metrics.benchmark.read_task_trials(results_path, frame)` | 必须实际通过权威语言包、条件、任务内容、上下文及 trial 对应检查。传文件路径，不传父目录；不能只造一个孤立 `RewardInfo` 就说导出已通过 |
| 6 | `export_submission(ROOT, frame, require_complete=False)`；`load_submission` | 保存并回读真正的原生 `BenchmarkSubmission` JSON，验证汇总可重算；原始 `native-submission.json` 不被 BRK 改写 |
| 7 | 新审计入口→`summarize_selection`／`summarize` | 逐项决定生成派生 `TaskTrial`，再复用原生聚合器。输出审计报告和派生统计，明确区别于未经修改的原生提交 |

#580 组件在 v2.0.0 上还需一个明确的兼容适配：候选调用 `Environment.is_mutating_tool`，发布版只有同义的 `_is_mutating_tool`。[#788 的脚本](https://github.com/sierra-research/tau2-bench/issues/788) 使用局部 `patch.object(..., create=True)` 建立别名，再临时替换顶层评分器引用；测试结束撤回。该 shim 的源码及摘要必须留存，不能直接换整个 #580 运行时或忽略这个调用差异。

原生、组件替换、最小 guard 和 BRK 各用独立输出 root，不混合 trial。原生条件元数据不能替代实际评分器代码身份；另记每组的运行时提交、被换组件摘要、shim 和桩版本。同一份样本可比较，不表示四种规则可合并为一组分数。依赖准备后，测试进程禁止未声明的模型调用；自然语言评分桩以外一旦尝试模型调用即失败，不借用线上凭据。

源码入口：[配置和 scope](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/src/tau2/runner/presets.py#L72-L88)、[三题解析和原生运行元数据](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/src/tau2/runner/presets.py#L157-L342)、[Info 构造](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/src/tau2/runner/helpers.py#L135-L280)、[真实评分器](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/src/tau2/evaluator/evaluator.py#L89)、[读取及导出](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/src/tau2/metrics/benchmark.py#L149-L384)。

最贴近本任务的现成夹具是 [`test_text_matrix_counts_inline_simulations`](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/tests/test_benchmark/test_matrix_workflows.py#L55-L92)。方案引用的 `test_judged_submission.py` 可复用 `Results.save` 的方法，但它是 Voice V2 的完整 18-cell 测试，不能原样冒充英语文本路径。

仓库已有 [`gold_reference_check.py`](https://github.com/paynebrian713-stack/BRK/blob/17811fbe4d4b00cfed0e303efa6f80cb4f98db43/research/brk/agent-eval-release-audit-plan-20261130/gold_reference_check.py) 可复用严格参考重放、双哈希及作用域控制思路；它硬编码校验旧提交 `c7f66b2…`、读取注册表任务、只返回 DB 子项，**不能原样当成 v2.0.0 语言绑定／导出适配器**。新夹具还需留出真实消息轨迹和本次运行身份。#580 自带的参考报告同样以注册表为入口，不自动覆盖语言替换后的实际任务。

### 导出和发布的界限

固定版本的 `read_task_trials` 在非基础设施异常且 `reward_info` 存在时使用总分生成 `SCORED`；源码未检查 `db_check` 或任务 `reward_basis`。本轮回读的最新主线 `768f3d8fe8528b4f32a5096f9ed008ae50f48ead` 仍有该分支。这是源码观察，不是本轮已经实测了 #105 的完整导出。

三题 selection 的完整性与官方 frame 分开：原生 JSON 可以导出局部结果，官方汇总仍应是 `expected=900`、`complete=false`、`score=null`。`requested` 汇总单独覆盖 3 题。原生完整发布入口 [`tau2 submit prepare`](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/src/tau2/scripts/leaderboard/prepare_submission.py#L1067-L1092) 已会拒绝这种不完整矩阵，不应归功于 BRK。

原生 `BenchmarkSummary` 没有独立的 `passed_trials` 字段；`scored_trials` 不是通过数。审计报告如需通过数，明确采用原生 [`is_successful`](https://github.com/sierra-research/tau2-bench/blob/989d3285ae669e49503324bdb9981bf14fccedeb/src/tau2/metrics/agent_metrics.py#L12-L16) 容差，且只计 `SCORED` 项。真正的完整排行榜打包／独立验证需要完整矩阵，或另行明确标记的纯合成覆盖夹具；不是本轮三题结果能宣称完成的事。

## 三、三类正负对照的待验预期

| 类别 | 正负对照 | 预期决定和必须回查的依据 |
| --- | --- | --- |
| 拦得住 | 105 空轨迹；原生与 #580 组件分别评分，其他必需项用标记桩隔离 | 原始 `1.0` 保留。已绑定的参考写入失败，必需 DB 无有效目标状态，审计视图为 `unscored/invalid_reference`，通过数不增加。#580 撤回 `db_check` 并不自动降低总分 |
| 留得住 | 64 只删参考中的失败 `64_6`，保留合法 `64_7`；同一候选轨迹 | 重新严格重放并比较 agent/user 两种终态，合法参考无失败且 DB 消费者目标相同，才准入 DB 结论。正确轨迹的 1 可保留；空轨迹的明确 0 也应保留。旧报告中 64 的 gate 是空轨迹的 **fail**，不是整题通过 |
| 留得住的反向控制 | 修改／删掉真正写入的 `64_7`，或改变其参数导致目标状态变化 | 撤回“同一 DB 目标”的等价依据；若 Agent 可见输入没变，优先用原存档轨迹重评。不能笼统把所有变动叫重跑，也不能把 DB 等价扩成 ACTION／NL 等价 |
| 追得准 | 只改注册表 105 的可见文本，保留已发布英语同 ID 替换任务 | 显示编辑文件和实际使用文件的区别；以实际任务内容及 binding 为准，不能报告补丁已进入运行。控制不得顺带改 task ID 或 write-profile，否则可能先被 subset 校验拒绝 |
| 追得准的反向控制 | 实际生效的英语任务可见输入改变，或冒用中文 binding | 旧 frame 应被原生检查拒绝；不伪造旧 pin 绕过。发布新数据必须另有新 frame，旧轨迹不能当作在新输入下已运行；生成新行为需重跑 |

三个主样本使用同一冻结清单、同一条件和各自受控轨迹；17 是正常写入控制。若 17 和经补证的 64 都有效通过而 105 仍缺证，审计请求范围的预期为 `passed=2, scored=2, unscored=1, missing=0`，`score=null`、`observed_score=1`；官方分母仍是 900。这些数字是待验预期，没有实际运行结果。

64 的参考修复先作为**额外证据**保存，不直接覆盖原生 Results 内的任务或已发布语言包。否则 `read_task_trials` 会因权威任务不一致而正确拒绝，无法用于“原证据还可否用于同一 DB 消费者”的对照。

补充策略控制：必需项有经验证的明确失败时，合取可判 fail，同时保留其他缺证；仅可选诊断缺失不阻止必需项通过；完整成功的 17、68 的只读错误及缺少整个 `reward_info` 各自核对。44 只用于共享 DB 余额变动的影响对照，不算入三题发布计数。局部可选控制不改写 105 的正式 `reward_basis`。

必须同时比较：原生 v2.0.0、同版本加 #580 组件、**原生加最小缺证导出 guard**，以及 BRK 逐项报告。不能只击败有已知缺陷的基线。第三项强基线和 BRK 若得到相同决定，且 BRK 没减少重评或人工核查，成果收束为上游回归案例，不扩建框架。接入工时和节省比例本轮均未测量。

## 四、需要新增的最小接口

建议只增加一个仓库侧 CLI，其内部入口为下列**待实现**函数：

```python
def audit_release(saved_root, frame_path, policy_path, *, evidence_roots=(), previous=None):
    ...
```

它沿用原生结果读取和版本检查，按同一次运行的 `simulation.id + canonical_task_id + trial + source digest` 定位证据，再调用现有 [`migration.plan`](https://github.com/paynebrian713-stack/BRK/blob/9266a0936603b42d0d4ad1591bddddbdecbbe82a/research/brk/eval-evidence-migration-20261130/migration.py) 生成逐项沿用、重评或补证决定；输入变化需生成新行为的“重跑”由适配层另列。下列职责不能委托给旧布尔核心猜测：

1. **准入及影响范围。** 从实际加载的 Task 和冻结策略确定必需项；核验参考重放、目标状态和来源。#580 的运行内诊断或独立原生重放是证据，不接受一份自报 `verified=true` 的 JSON。比较实际 Agent 输入与只供评分的参考数据；记录第一次失效的具体依赖，避免用全局文件摘要替代影响分析。作用域缩窄必须有明确依赖依据。
2. **适配旧核心。** `migration.py` 没有 required/optional、来源冲突和发布格式接口。先把必需项送入既有合取判定，可选项单列；冲突只冻结受影响项。没有已识别的验收项不能以空合取自动放行。未知证据不造 `Witness`，已验证的明确 false 不混同于未知。
3. **把状态送到消费者。** `pass → SCORED` 并保留有效分数，`fail → SCORED/0`，`hold → UNSCORED/None`；原生基础设施 `ERROR` 优先保留。`TaskTrial` 没有 reason 字段，因此原因、来源、首次失效边和所缺证据放在审计 sidecar，不向原生模型强塞字段。必需项全通过也不能擅自把本来未满足规则的原始分数升级为 1；任何重评分数须来自显式判定。
4. **输出可回查的报告。** 输出未经改写的 `native-submission.json`、逐项 `release-audit.json` 和人类可读报告；后两者绑定原始文件和策略摘要。派生 Trial 复用原生聚合器计算官方覆盖和请求范围覆盖，但标记为 BRK 审计视图，不冒充未经修改的原生发布包。原生 `submit validate --results` 会按原始评分规则重算，不能把它当作新审计语义的验收器。

首轮是“确定性 DB 证据＋已声明的传播测试”范围。NL 通过桩只对本地传播夹具有意义，不作为真实模型或生产上线的语言判断凭据。摘要保证引用身份，不单独证明业务事实或证据完整性。

下一步在认可的路径上冻结样本、三组基线、判定策略和停止条件，再实现这个小适配器并实际运行评分→保存→导出→审计汇总。建议沿用两个人日、零模型 API 调用的首轮上限。完整排行榜打包、EvalScope #1608、真实退款凭据和收费验证均未在本轮启动；线上 BRK、数学消费者和 NS／PDE／Ξ 债务保持原状。
