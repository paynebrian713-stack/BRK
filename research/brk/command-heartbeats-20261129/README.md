# 候选编译的有限命令级 heartbeat 修复

2026-11-29（Asia/Shanghai）。本记录为实际部署与回归观测的事后归档，不是数学证书。起始 main 为 `0a8ed274937f3db667e3343e4318f094f1f2ab28`（PR #94）；本次分支从 `468225214a3d587c84cbc7521877c522e8653106` 建立。直接阻塞及原候选见 [P03 原归档](../../ns01/radial-stretch/NS-128-P03-kernel-taylor-candidate-20261129.md)。

整合前重新读取 main 至 `6cf12432a1a082ab86bce343174b735916d9c054`，保留并发 Ξ v0.33 全部工件和消费者；本次只在 NS-01/BRK-01 行追加本次证据。

## 改动及身份

此前候选内部的局部 `set_option maxHeartbeats 2000000` 未更新 Lean 命令上下文缓存的限制。新增 [compile_budget.py](compile_budget.py)，只在 `candidate-build` 的既有隔离编译命令中加入 `-DmaxHeartbeats=2000000`。上限有限，配置只接受 200,000 至 2,000,000；运行中的配置为 2,000,000。[配置](compiler-profile.json) 限定既有三个 research IDs，启动时检查完整配置摘要、执行适配器摘要与全部十一份受保护核心源码摘要。共享 verifier 不接受只声明部分 research ID 而对全部请求悄悄生效的配置。

数学验证器 fingerprint 仍为 `79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5`，原验收策略 ID 仍为 `01d7580231884c041b49b11997bc0357a897f73634b9ea6f9a621e49decbdb20`。新增编译执行策略 fingerprint 为 `032088dc21e9f501cd01ac7aeace52214326169673bb9efa532c78862c1ec082`，由配置及适配器实际字节共同确定；原连续模式策略 `0fd4f92a6faea8b6ddbf8a5568d9ba4f40eb00413b9339ea375426e8a2cdf578` 保持。编译阶段的返回记录包含实际选项及新执行策略，参与原证据身份的阶段绑定；不能把“数学验证器未改”解释成执行环境没有版本变化。

AppContainer、SDK 只读租约、无网络 capability、8 GiB 内存、单进程/单执行器、队列 16、阶段 wall 90 秒/user CPU 60 秒、尝试 wall 240 秒/user CPU 180 秒均保持。候选模块内核重放、纯表达式提取、独立环境重建、目标匹配、公理审计及可信产物重放命令均未修改。Lean 4.36.0 / mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` 保持。代码变动见 [broker.patch](broker.patch)。

## 真实检查

- [45 项测试](tests.json)：8 项新增有限预算、完整性、阶段选择和入口结构对照检查；19 项连续执行回归；18 项既有额度策略回归。全部通过。日志保留在本目录。测试没有在普通宿主进程执行候选 Lean。
- [部署前后不变量](deployment-invariants.json)：63 tasks、69 attempts、217 stages、1,174 artifacts、6 retries、16 workspaces、34 revisions、73 declarations 的旧行计数和摘要逐项相同；核心研究账本字节摘要相同。未重置用量、失败记录或既有验收。新任务随后正常追加，不属于“旧表仍保持原总行数”的断言。
- 正向真实 Formal：`lean_df8ca09176694b0fad1814ff0b91b3f7`，`verified-lemma/current=true`、五阶段 exit 0、实际公理依赖为空。目标仍为既有 BRK_DEMO 的有限小命题，不代表 NS 通过。
- 反向真实 Formal：`lean_72aae92424084f40b276dcb0df9fd966`，`unverified/current=false`，明确拒绝 `unsupported actual axioms: sorryAx`。该结果不能省略成“编译失败”：候选先通过编译与模块重放，独立公理检查拒绝了它。
- 既有 NS D647 证书 `lean_2787890e4d124ff2ac5237c34fa635f7` 与 104/83 证书 `lean_7b66e1ba1ad14e79a30b649595394021` 回读仍为 `verified-lemma/current=true`；较旧历史证书没有被改写或自动升级。

[部署回读](deployment-readback.json) 与 [实际 MCP 回归摘录](brk-regression-readback.json) 提供对应身份、阶段、成本和状态。摘录移除原始 OS 身份标识与进程号，不冒充原始产物字节；服务端产物的独立 SHA-256 保持。

## P03 实际结果与边界

同一工作区 `ws_92c809db801f4771bde7086356f8d5ec`、同一冻结目标、同一原修订 `2d31d58eaa0c4a78871e416943f886009e09e068be3385fb4afca70d721d2813` 已经真实重跑。阶段记录确认新增命令选项生效；随后候选在原 user CPU 60 秒保护下终止，实际测得 user CPU 63.375 秒、验证 wall 89.469 秒，状态 `resource-limit/current=false`，日志为空。测量可能超过上限边界；没有把测得值写成新的许可额度。目标或证明为假的结论不能由此推出。

随后通过提前展开原目标并导出局部证明，最终修订在原资源限制内完成：P03 标量核 Formal `lean_793c959f74d44ab1a5b4b9561e6062be` 为 `verified-lemma/current=true`，五阶段 exit 0，实际公理依赖为 `Classical.choice`、`Quot.sound`、`propext`，验证 wall 203.718 秒/user CPU 50.640625 秒。失败修订、诊断接口错误、最终源码及精确范围见 [P03 后续记录](../../ns01/radial-stretch/NS-128-P03-command-budget-readback-20261129.md)。新增的是实际核二阶余项证书，尚不覆盖实际角平均场、完整 P03 或 NS-128/129 的组合形式验收。

生产 head/contract、消费者、支付和五根义务未变；原三类 minimax、η/ε 量词、静态范畴和并发 Ξ 主轨保留。下一步由 P03 后续记录的实际阻塞决定；不自动放宽单次时间/内存、公理或消费者边界。

## 复用与部署条件

这是现有 Windows M5 部署的有限补丁，不是完整 BRK 服务端发行版。[准备脚本](prepare_release.py)、[测试入口](run_tests.py)、[部署脚本](deploy_release.py) 需要既有运行目录，以 `BRK_RUNTIME_OUTPUTS` 指定；不会从公开仓库读取或生成凭据。先准备并复核摘要、完成测试、确认无 queued/running 任务，再经原受控入口停止/启动。部署脚本保留私有回滚备份，异常恢复旧入口；归档不包含备份、配置凭据或数据库。已部署记录不能作为可直接再次执行的初始配置使用。

测试中的 [旧入口](baseline/broker.py) 与 [新入口](broker.updated.py) 供结构对照；实际部署文件的字节摘要以部署回读为准。Git 文本传输可能规范化换行；如换行变化，应重新计算并复核适配器/部署摘要，不能静默复用原 fingerprint。测试入口使用固定本地 Python 运行单元测试，不直接运行 Lean 候选。
