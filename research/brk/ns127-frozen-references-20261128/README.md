# NS-127 冻结结构引用修复与实际验收

2026-11-28，Asia/Shanghai。原命题、五项径向目标、消费者、生产研究契约和执行预算均未更改。本次只修复实际工程阻塞；不激活另一条数学主轨。

## 失败来源与根因

原任务 `lean_be87643e2483405aa942262b831b4add`，原尝试 `attempt_5921c5a306174ed99cde3e09617d063b`。其冻结库、目标、候选编译和候选内核重检查通过，随后在 `candidate-data-extract-untrusted` 报错：`new root declaration kind unsupported: BRKCutoff.Hyp`。原日志 SHA-256 为 `921731c9fabd17371e8292a8a752e79f97730438fe8ee2b4aeebee595fb83c75`。

reviewed package 的候选源码包含依赖库的定义，因此候选模块中再次出现 `BRKCutoff.Hyp` 及 `Hyp.mk`。旧提取器只要在候选模块内找到声明，就将其送进“新定义／定理／opaque”序列化分支，没有区分可以解析到冻结环境的既有结构，故在独立环境核对之前错误拒绝。

## 修复与可信边界

- 提取器对结构类型、构造子、recursor 输出纯数据 `frozen_references`；普通定义和定理保持原有表达式通道。请求导出的定理不能被替换成引用。
- 独立 gate 从可信 `Statements`／`FrozenBase` 和受限安装库取得真实声明，核对名字、声明类别及完整元数据，再解析到该可信声明。元数据包含类型、宇宙参数、构造子字段与 arity、recursor 归约规则等。
- 身份编码使用固定 Lean 4.36.0 的完整结构 `Repr`。这是版本限定的内部编码，不是跨 Lean 版本的语义规范；代码和工具链受验证器指纹约束。
- 未知引用、身份不符、错误类别、重复引用与定义碰撞仍拒绝。不会从不可信 JSON 创建 inductive、constructor、recursor 或新公理。公理白名单不变。
- 证明表达式仍须在冻结环境重新构造、匹配目标、核对依赖，并对可信输出模块执行最终 `leanchecker`。候选 stdout 和提取器都不是验收权威。
- 旧数据没有 `frozen_references` 时保留兼容路径。没有新增模板、接口、客户端命令执行能力或宿主机回退。

补丁见 [frozen-reference-fix.patch](frozen-reference-fix.patch)。它针对既有本地服务源码；本仓库没有因此获得完整 BRK 服务端或运行数据库。源码测试脚本见 [verify_fix.py](verify_fix.py) 和 [extra_regressions.py](extra_regressions.py)，需要对应本地 BRK 工程和既有工件。不得将此解释为仓库独立可运行的完整服务发布。

## 实际验收

通过现有 MCP 的 `retry_lean_task` 对原任务重试；任务 ID 不变，新尝试为 `attempt_c599bf20e31548b0ab3267f7aa787ca1`。这次重试来自本地 MCP 客户端，之后由当前云端会话的 BRK 插件真实回读；没有声称产生了一次新的云端提交。

最终状态 `verified-lemma`、`current=true`、`acceptance_committed=true`；8 个执行阶段全部 `exit_code=0`，含独立环境审计和可信产物最终内核重检查。11 项声明均返回真实公理依赖 `Classical.choice`、`Quot.sound`、`propext`。墙钟 161.219 秒，用户 CPU 124.609375 秒，未触发超时或资源限制。

五项原目标仍为 BRKProduct.radial 下的实际函数 MemLp 与平方范数预算：`df_budget`、`e_budget`、`r3f_budget`、`rf_budget`、`rg_budget`。连同实际求导、支撑和辅助界，共验收 11 项声明。完整 checked statements、源码及各阶段日志保存在原服务的不可变工件中，通过 `get_lean_attempts`、`read_lean_artifact` 读取；本页不以自然语言摘要替代声明。

源码 SHA-256 保持 `4c0acdca9bbb23a3f142b25f850fda0b698cf6df7a3d9ac1d25056c84745c6b2`。Lean 为 4.36.0，mathlib commit 为 `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。其余摘要及实际阶段资源见 [验收数据](REPORT.json)，云端回读见 [cloud-readback.json](cloud-readback.json)。

11 项专项回归符合预期：2 项正常接受（原径向目标独立审计、旧格式 proof-body 数据），9 项拒绝（结构身份篡改、新结构冒充、重复引用、新公理、循环表达式、非法导入、伪造证明、构造子身份篡改、错误引用类别）。这不是整个 BRK 的全面安全审计。

开发失败如实保留：一次原候选编译触及原有 60 秒 CPU 限额；初版编码缺少 `Repr ConstantVal` 导致编译失败；专项测试脚本还曾遇到路径变量覆盖、重复安装快照和隔离输入未授权的错误。修正后重新运行；未放宽任何执行限额。最终线上验收是上述新尝试，不是这些失败的状态升级。

## 历史、部署与接续

原失败尝试全部文件的逐字节指纹保持一致；新尝试追加到同一任务，累计预算继续计费。生产数学账本的逻辑摘要、head、消费者和债务状态保持不变，`debt_settlement=false`。

原验证器指纹 `32a5d69f17fe56caab615bbc58b6915eda432bf1ce7f130cd4cd5bc6c8efdc9a`；新指纹 `34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b`。旧回执不删除、不静默继承当前有效性；旧策略的已验收结果会按既有动态规则显示为历史证据，需要重新评估。旧工作区 preparation 也不自动迁移到新策略；需要时明确建立新工作区。

启动入口继续使用原 Start-Gateway。原 M5 验收文件保持历史记录，新增显式 active-policy 部署清单供启动器核对实际指纹。服务和私有隧道已恢复，仍为 33 个接口；未修改插件目录或要求新增接口。

数学会话可直接读取原 task_id，并检查 `current_attempt` 为上述新尝试及 `current=true`。本次只认证原五项径向因子预算及其辅助声明，不认证完整速度场、高斯轴向积分、P04-b、PDE、NS 或 Ξ 主轨，也不自动结清任何核心债务。后续任务仍以 STATUS 和人类选择的研究消费者为准。
