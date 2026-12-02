# NS129 原输入与完整记录反射：联合 Lean 验收

2026-12-02，Asia/Shanghai。BRK 工程支持，接续 PR #186。

**真实远程 Formal 已通过：`verified-lemma / current=true`。** 原 B/S 函数空间输入与完整记录反射已在同一冻结目标、同一可信编译链中组合，不再把待证 `MemLp br`、`MemLp bz` 或 `Valid F` 放在前件。生产契约、消费者、预算、19 项候选及五项未单独认证的根义务均未改变。

## 回读与证据

| 项目 | 实际值 |
| --- | --- |
| research_id | `NS_INTERACTION_DEV_V01` |
| workspace_id | `ws_c843ede28f7248dbaafaa1b7134aab82` |
| 准备任务 | `lean_9d27b98e6d6b4d02a370cd6f7f2a7327` |
| 修订 | `a045de4f5ba99ad56071dadda7da9c731f9c5a41957a18bfbd397aa6e040fc9d` |
| Explore | `lean_9cdfb169f79649c5b886d3aee442ef12`；`exploration-compiled`，不是证书 |
| Formal | `lean_c5b83269d2734aa09d46637e1ce2a1a6` |
| acceptance evidence identity | `ec9cbd88524d521f85d4cda75f185d29a0ae92ed5225ecf21b37b7a9f7805dcc` |
| proposition identity | `a550244cc853860389307a7c9e81f5e58cf6b917de26dd1c29c43f87e7f82300` |
| 实际公理依赖 | `Classical.choice`、`Quot.sound`、`propext` |
| 消费者绑定 / 债务结清 | `not-established` / `false` |

新数学会话可调用：

```json
{"research_id":"NS_INTERACTION_DEV_V01","task_id":"lean_c5b83269d2734aa09d46637e1ce2a1a6"}
```

上述为 `get_lean_task` 参数。`current=true` 是本轮最终实际回读结果；后续会话必须重新回读，不能从 Git 快照推定当前有效性。

精确前件和全称结论见 [TARGET.json](TARGET.json)。服务端实际生成文件为 [FrozenBase.lean](FrozenBase.lean)、[Candidate.lean](Candidate.lean) 和 [Statements.lean](Statements.lean)。[proof-body.txt](proof-body.txt) 是实际提交的原始证明体，65,406 字节；生成 Candidate 包括包装，67,894 字节，两者摘要不同是预期行为。

原始 [Formal 回执](evidence/formal-receipt.raw.json)、[最终在线任务快照](evidence/formal-task.json)、[Kernel 准备的目标数据](evidence/prepared-goal.raw.json)、[工件定位及摘要](evidence/artifact-index.json) 均保留。完整 6,764,720 字节的依赖审计图仍在 BRK 不可变工件中，定位和 SHA-256 见索引；本轮未下载或人工逐节点审阅该大图。实际独立环境审计已运行通过；不宣称最小化证明 DAG 或重新检查整个 mathlib。

## 具体证明了什么

原始 `rho` 的光滑、偶性、内外截断，`chi` 的 C¹ 截断条件与上界，`0<d≤1/4` 和任意实数 `gamma,sigma` 保持不变。实际函数为

\[
\ell=d^{-4},\quad A(z)=e^{-z^2},\quad B(z)=-2ze^{-z^2},\quad
f(r)=\frac{\chi(r)}{r^2+d^2},\quad
g(r)=-\frac{\chi(r)\log(r^2+d^2)}2,
\]
\[
F(r,z)=\gamma\bigl(f(r)A(z/\ell)+\sigma g(r)B(z)\bigr).
\]

实际导数 `J/jr/jz`、背景、物理能量、径向测度 `r dr dz`、完整 `Pi/PiQ`、`T/D/C/Budget` 均沿用原定义。先重放 B/S 的实际证明，内部取得 `Valid F` 及背景输入，再证明 `Valid(R F)`、能量与完整记录不变、伸展符号反转、`D` 不变、`C` 反号、Budget 等价，以及任意整个记录预测器的两点误差下界。

证明体中在取得实际输入归属之后局部泛化 `F`，以减少 Lean 展开成本；冻结目标仍包含上述实际 `F`，没有替换为自由函数。仅删除旧证明中未被该目标使用的高斯数值常数及平移辅助结论。原文件与旧回执保留；[来源与固定版本](evidence/source-provenance.json) 记录 B/S/R 三项来源。任务 ID 只作来源定位，所需证明在本次编译链内重放，没有把任务 ID 或待证积分式作为公理。

## 实际执行与成本

| Formal 阶段 | exit | 墙钟秒 | user CPU 秒 | kernel CPU 秒 |
| --- | --- | --- | --- | --- |
| candidate-build | 0 | 45.808 | 44.710376 | 2.800647 |
| candidate-kernel-recheck | 0 | 7.022 | 2.811588 | 4.170041 |
| candidate-data-extract-untrusted | 0 | 4.052 | 4.155594 | 0.832918 |
| independent-environment-audit | 0 | 19.622 | 15.720128 | 4.667771 |
| trusted-artifact-kernel-recheck | 0 | 6.962 | 2.849718 | 4.085560 |

Formal 验证器实际总墙钟 **104.533147 秒**；已完成阶段 user CPU 合计 **70.247404 秒**，kernel CPU **16.556937 秒**，合计 **86.804341 秒**。阶段墙钟之和不包含阶段间编排，不能代替总墙钟。最高阶段内存约 5.48 GiB，未触发资源限制或墙钟超时。

准备、七次 Explore 和一次 Formal 共九个真实执行尝试，账本计费墙钟合计 **451.892964 秒**，已测阶段 user CPU **353.705580 秒**、kernel CPU **50.969858 秒**。这些数值不包含聊天推理用量、容器监督器、broker CPU 或完整人工工时；`model_tokens=null`，不能写成零 token。本轮没有另行调用模型 API。

六次未通过 Explore 原样保留：[源码和原因](evidence/history.json)、[完整 attempt/stage 测量](evidence/attempts.json) 及各自日志。v1/v2 为压缩格式错误；v3 为 `Real.pi` 名称与 let 引入问题；v4/v5 为单阶段约 60.4 CPU 秒触发限制；v6 为两处局部表达／投影错误。v7 Explore 通过后再独立 Formal。失败不是数学反例；空日志也不表示未运行或零成本。

本次没有增加源文件限制、CPU/内存限额或心跳额度。通过证明重构解决编译成本。Lean **4.36.0**、mathlib **fc4f59e577feb1a4956671bc04ac18aaaf8cd842**、原 33 个接口和生产服务配置保持不变。验证器指纹为 `59d26762d47874d37361928f7ffd61ba7753fa1138efa104a34abdada76d4256`；其他实际策略身份见原始回执与任务快照。

## 复跑

在仓库根目录运行以下离线完整性检查，不访问网络或调用模型：

```sh
python research/brk/ns129-joint-record-20261202/verify_bundle.py
```

此命令检查归档字节摘要、实际源码／日志与回执的绑定、全部独立阶段和契约未变记录；**它不运行 Lean，也不产生新证书**。`checksums.json` 固定公开包字节，权威验收仍需回读 BRK。

如需新 Lean 执行，使用现有 M5 工作流：以最新实际 head 和新的 request_id，向 `create_lean_workspace` 传入原样 `TARGET.json`；等待 `goal-prepared`；向 `save_lean_revision` 传入 `format="proof_body"`、原样 `proof-body.txt`、首版 `expected_parent=null`；再 `run_lean_revision(mode="formal")` 并回读新任务。不得把较大的生成 Candidate 文件直接当作 65,536 字节内的原始证明体提交。复跑会产生新任务和实际资源成本，本报告不预先宣称其成功。

## 验收边界和下一步

- 已完成：真实 B/S 输入到完整记录反射的联合 Kernel 组合；候选编译、独立环境审计和可信产物复检；源码、失败历史、日志、成本与跨会话回读凭据归档。
- 未完成：原三维 Cartesian Schwartz／轴类与 `X_{ε,K}` 记录像实例化、全部定量预算及正分母实例、近平饱和代入、大平移极限、完整论文与 PDE/NS/Ξ 根义务。Budget **等价**不证明 Budget 为真或分母严格正。原 `T/Q` 使用 Lean Bochner 总定义，本证书不补出其全部物理可积性责任。
- 本轮未更改插件、内核、SDK、服务配置、消费者或数学预算；[最终契约和根义务对照](evidence/context-check.json) 八项均未变化。没有证明 BRK 比直接核对同证据更省人工或模型成本。
- 下一项数学工作由 NS 会话判断原三维场类与定量预算绑定；BRK 仅处理实际遇到的工程阻塞，不自动推广消费者。

本轮另发现两项可维护性问题：capabilities 未明示实际八项 imports 上限；结构化诊断遗漏 `error(lean.unknownIdentifier):` 等带标签的 Lean 错误（v3 完整日志仍可读，编译失败状态正确）。后续可针对能力说明和诊断解析做小修复，并用本轮真实负例回归；本次未改生产服务。它们不影响已通过的独立 Kernel 验收。

[PLAN.md](PLAN.md) 保留在第三次 Explore 提交时的原阶段记录，已经包含此前失败，不是事前盲测预测；本文件为随后真实结果。两份文件不互相覆盖。
