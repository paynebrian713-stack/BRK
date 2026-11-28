# Gaussian 导入依赖修复：BRK-01

2026-11-29（Asia/Shanghai）。本开发会话只修复实际 `.olean` 依赖阻塞，分支 `brk/gaussian-import-cache-fix-20261129`；不领取数学会话的 Gaussian 证明或 NS-128/129 形式化任务。

已实际回读原任务 `lean_7edcf4022d974e2dba252d38f059a15d`、原工作区 `ws_787ecfe3beed4c94acf84d2a46cb6ca9`：具体导入的 GaussianIntegral 源文件存在而 .olean 缺失，L2Space 已预编译。实际项目是本地 BRK core 的 analysis_case；Lean 4.36.0、mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`，版本和源码字节已做本地快照。

原冻结命题保持：`∀ n : ℕ, MeasureTheory.MemLp (fun z : ℝ => z ^ n * Real.exp (-(z ^ 2))) 2 MeasureTheory.volume`。原两个具体 imports 不变。

实施范围：在该项目执行按模块 `lake exe cache get`；固定版本缓存确不可用时再定向 `lake build`。不运行 lake update，不安装其他 Lean/mathlib 版本，不下载全库入口以掩盖 `import Mathlib` 的旧失败。补齐后在原 task 上追加一次 Prepare 重试；保留旧失败、上下文和累计计费。

停止／验收点：原目标在原策略下实际达到 goal-prepared，并核对 manifest／toolchain／目标／指纹及核心研究状态。goal-prepared 不是证明或 verified-lemma；Gaussian 引理、NS-128/129、P04-b/PDE/NS 债务继续开放。当前缓存与重试尚未执行，后续只根据实际日志和回执更新。
