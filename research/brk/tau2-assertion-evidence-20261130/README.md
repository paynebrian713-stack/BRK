# τ²-Bench 超时重放与业务断言审计

**一次写入超时，订单可能还在待处理，也可能已经取消。两条记录完全相同时，单凭日志无法区分这两种结果。** 我们用 τ²-Bench 的公开零售模拟器复跑了这一问题，随后在上游修复分支上测试了另一条评分路径。案例使用实际的上游工具、数据和评分器。超时由脚本在本地模拟，运行无需模型 API。

## 在公开案例中新增了什么

| 验证对象 | 状态 | 原始版本 | PR #609 | 本案例的证据判断 |
| --- | --- | --- | --- | --- |
| 零售数据库评分 | 写入前超时，订单仍待处理 | 宽松重放 1 分，严格重放报错 | 有真实哈希时 0 分 | 原告警可复算，PR 的数据库修复通过这一负对照 |
| 零售数据库评分 | 写入后超时，订单已取消 | 宽松重放 1 分，严格重放报错 | 有真实哈希时 1 分 | 同一条超时记录对应另一种真实结果 |
| 上游原生环境断言 | 任务状态写入前超时，实时断言为假 | 宽松重放 1 分 | 有真实哈希时仍为 1 分，同时报告重放分歧 | 重放证据给出不可判定，实际状态证据给出失败 |
| 上游原生环境断言 | 写入成功，或写入后超时 | 宽松重放均为 1 分 | 有真实哈希时均为 1 分 | 真实与重放的数据库摘要一致，可接受该断言 |

第三行使用官方 mock 任务 `update_task_with_history_and_env_assertions`。该任务的唯一计分项是 `ENV_ASSERTION`。PR 用真实终态哈希计算数据库得分，环境断言仍读取重放构建的状态。因此指示重放分歧的字段与 1 分可以同时出现。上游已公开的 600 次对照覆盖 airline 和 retail。该对照以及 PR 的数据库修复由对应作者完成，本案例的增量是原生环境断言对照与 BRK 的证据判定。 [公开 issue 与对照](https://github.com/sierra-research/tau2-bench/issues/608) · [上游 PR](https://github.com/sierra-research/tau2-bench/pull/609) · [官方 mock 任务](https://github.com/sierra-research/tau2-bench/blob/4ce7c0397c1eb65c9bbe59aeacfe1ca44a1cd699/data/tau2/domains/mock/tasks.json#L259-L315) · [PR 评分路径](https://github.com/astrogilda-forks/tau2-bench/blob/c7f66b2b1530ab22f58ec6b23ec111fefb977379/src/tau2/evaluator/evaluator_env.py#L222-L247)

## BRK 工件

令 `T(h)` 为去掉时钟戳的调用记录，`P(h)` 为真实终态满足的断言。零售两条历史的 `T(h)` 相同，订单是否取消的 `P(h)` 不同。因而任何只取 `T(h)` 的确定性判定器都无法对这两条历史同时给出正确布尔值。这里的反例有上游环境实际运行的状态与哈希作证。

[证据判定器](evidence_gate.py) 为只依赖终态数据库的确定性断言提供三值回执。输入数据库经可信来源绑定到同一终态时，按断言结果输出 `pass` 或 `fail`。输入缺失或重放哈希对不上时，输出 `undetermined` 并保留补证位置。边界包括相同数据库编码、可信取证、完整覆盖断言输入。历史顺序、外部系统副作用及跨库断言需要各自的证据。本次检查调用真实环境和评分器组件，覆盖两个固定任务配置与两种注入位置，范围见 [BRK 收据](RR-20261130-brk-tau2-assertion-evidence-r0.yaml)。

## 复跑

用 Python 3.12 安装依赖，在此目录运行以下命令。建议使用新目录 `tau2-src`，首次复跑用新的输出文件名。脚本会核对 Git 提交及已跟踪文件状态，并写出关键上游 Git 文件内容的摘要与具体评分。复跑直接载入评分器组件，跳过两处加载模型和可选语音服务的包初始化。

```sh
python -m pip install -r requirements.txt
git init tau2-src
git -C tau2-src config core.autocrlf false
git -C tau2-src remote add origin https://github.com/sierra-research/tau2-bench.git
git -C tau2-src config remote.origin.promisor true
git -C tau2-src config remote.origin.partialclonefilter blob:none
git -C tau2-src sparse-checkout set --no-cone /src/ /data/tau2/domains/mock/ /data/tau2/domains/retail/db.json /data/tau2/domains/retail/policy.md
git -C tau2-src fetch --filter=blob:none --no-tags --depth=1 origin 4ce7c0397c1eb65c9bbe59aeacfe1ca44a1cd699
git -C tau2-src checkout --detach 4ce7c0397c1eb65c9bbe59aeacfe1ca44a1cd699
python run_audit.py --profile issue-base --source tau2-src --output checked-base.json
git -C tau2-src fetch --filter=blob:none --no-tags --depth=1 origin refs/pull/609/head
git -C tau2-src checkout --detach c7f66b2b1530ab22f58ec6b23ec111fefb977379
python run_audit.py --profile pr-609 --source tau2-src --output checked-pr.json
```

如果 PR 头部移动，可从 `https://github.com/astrogilda-forks/tau2-bench.git` 按上述完整 SHA 获取固定版本。这里保存了 [原始版本结果](issue-base.json) 和 [PR 版本结果](pr-609.json)。

## 如何用这个作品展示能力

先展示原始的 1 分误判，再展示为什么 PR 的数据库分修好了，业务断言仍会给 1 分。现场让对方挑一个故障位置，解释手里有真实终态、只有日志、只有过期读数时分别能下什么结论。最后现场把被测断言改成“写入后曾经发生过什么”，指出为什么两次执行即使有同一个最终数据库也要另外保存历史。对交付方的价值是把某个验收争议变成可以复跑的缺陷、可定位的原因和可执行的回归条件。

**English summary.** Reproduced τ²-Bench issue #608 against the pinned upstream retail runtime. PR #609 correctly grades final database equality from live hashes in the retail case. In a separate upstream mock task, an environment assertion still passes against replayed state after the write was skipped. The companion BRK check reports undetermined when replay evidence cannot support the assertion, and reports the actual result when the assertion is evaluated against the live state.
