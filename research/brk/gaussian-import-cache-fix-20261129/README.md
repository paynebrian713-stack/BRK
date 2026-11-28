# Gaussian 模块缺失缓存：依赖阻塞已解除

2026-11-29（Asia/Shanghai）。本轮归属 BRK-01，开工认领 PR #68，分支 `brk/gaussian-import-cache-fix-20261129`。只修复原数学请求的工程依赖；没有接手 Gaussian 证明或 NS-128/129 推导。

## 实际结果

已在 BRK 验证器真正使用的 `outputs/brk_v02/analysis_case` 中执行

```powershell
lake exe cache get Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral Mathlib.MeasureTheory.Function.L2Space
```

退出码0，墙钟75.843秒；从官方缓存补齐并解包49个文件，另有3097个文件已解包。所需缓存存在，未执行后备 `lake build`，未调用 `lake update`，没有安装其他 Lean/mathlib 版本。命令与日志见 [cache-result.json](cache-result.json)、[cache.log](cache.log)。具体模块及其传递依赖的缓存用法见该[固定版本的官方缓存说明](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Cache/README.md)。日志中的 mathlib4-master 是共享缓存容器名；本地源码 commit 和源码／工具链派生的 cache keys 没有改成另一版本。

`GaussianIntegral.olean` 从缺失变为存在，41920字节，SHA-256 `f4cbd7062b3eb2a82ac19ad69443808a0d6dfdaf17041412d1d0e279ba6ee57a`。L2Space 与已验收投影模块的既有 .olean 摘要均未变化。Lean仍4.36.0，mathlib仍 `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`；根 manifest SHA-256仍 `aa016d366e89243c89fa827b782e4b9996ddd51c04a1257ecf9b1c33b1b96a8b`。toolchain、lakefile.toml、两份 manifest、已检查源码及 mathlib tracked status 均与修复前一致，见 [before.json](before.json)、[after.json](after.json)。

## 原目标的真实 Prepare 重试

没有重写原目标或新建替代工作区，而是通过当前云端 `retry_lean_task` 对原任务追加一次新尝试。

- Research：`NS_INTERACTION_DEV_V01`。
- Workspace：`ws_787ecfe3beed4c94acf84d2a46cb6ca9`。
- Task：`lean_7edcf4022d974e2dba252d38f059a15d`。
- 原失败 attempt：`attempt_753a679944dc4f5f97b0e746d95af362`。
- 新 attempt：`attempt_daa8789d12ae4ee6bc5a2503ac28f141`。
- 重试 request_id：`BRK01-GAUSSIAN-DEPENDENCIES-20261129-retry-01`。
- 状态：**goal-prepared**，目标为 goal-kernel-checked；六个实际隔离阶段均 exit_code=0。

原两个 imports 和命题保持不变：

```lean
∀ n : ℕ, MeasureTheory.MemLp
  (fun z : ℝ => z ^ n * Real.exp (-(z ^ 2)))
  2 MeasureTheory.volume
```

精确输入见 [target.json](target.json)，生成目标源见 [FrozenBase.lean](FrozenBase.lean)，经内核核对的目标数据见 [verified-goal.json](verified-goal.json)。target digest仍 `ee3d3fbe20e34f782eb8c3131720012ef05f72ce0661e72511f9a2f0ba3bb855`；验证器指纹仍 `34b441bb39a98da8ed2d1613dd7d33f94b74c35a8f2313bee69eb0583c399b6b`。各阶段及实际资源见 [report.json](report.json)。Prepare墙钟82.296秒、用户CPU22.359375秒、内核CPU37.84375秒，未触发资源限制或超时。下载与Prepare计时分别测量，不代表完整会话成本；下载CPU、父进程CPU与模型token未测。

原失败仍在历史中，其已提交工件清单和摘要未变；[原失败日志](original-failure.log) 也已通过接口实际回读并重算摘要。新尝试追加计费，目标任务累计2次尝试；回读时批次累计8/12次，没有重置或扩预算。批次余量在后续提交前须重新读取。另一个使用全库 `import Mathlib` 的旧工作区／失败任务未重试，Mathlib.olean仍未生成；本轮完成的是具体模块导入链。

## 验收边界与交回数学会话

本轮只达到 **goal-prepared**。`mathematical_certificate=false`、`acceptance_committed=false`、`current=false` 是准备态的预期语义；没有 proof_body、Explore 或 Formal，latest_revision仍为null。goal_definition_axioms是目标定义所依赖的标准公理，不能冒充某个尚未提交证明的实际公理依赖。

数学会话可继续使用上面的原 workspace：先调用 get_lean_workspace 确认 preparation.state=goal-prepared，再以 expected_parent=null 保存真实 proof_body，随后 Explore 和独立 Formal。无需重新创建数学模板或新增接口。只有后续真实 verified-lemma 才覆盖该 Gaussian MemLp 命题；即使该引理通过，也不自动覆盖完整 Gaussian 包络、NS-128/129、P04-b、PDE/NS 或任何核心债务。

原 NS-127 与投影子引理回执均实际回读保持 verified-lemma/current=true；没有批量迁移或升级旧证据。生产 head `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`、契约 `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`、revision1、19项候选、五项根义务及 consumers/payments/budget/verified_results 均与修复前一致。consumer_binding仍未建立，debt_settlement=false。

源码和日志的逐页摘要核对结果保存在 report.json。一次并行只读回读遇到 MCP初始化409，按相同ID顺序读取后成功；没有重提重试请求或重启／弱化验证器。没有修改服务端源码、策略、接口或隔离边界。

本仓库不含完整部署工程或SDK二进制；本地版本快照／受限模块命令脚本仅适用于既有部署布局。已有数学主轨和原消费者不变；本开发会话到此完成实际依赖修复，后续证明由原数学任务继续。
