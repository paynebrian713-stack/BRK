# NS-129 原五项残差与统一二次预算：分件验收及解析拼接

2026-12-01，整合基准 `94d1ac70efaac633bc041f82c4ea76afe6a4d7cb`。本轮承接[论文 v0.2](manuscript-v0.2-20261129.md)、[FREEZE](FREEZE.md) 与[128/129 解析闭合候选](NS-128-129-static-analytic-closure-20261129.md)的原构造，不改写既有论文和证据。

**结果：**原实际 G=(j+σh)/γ 的五项恒等式、外区消失和可分离包络得到当前分件形式验收；五个径向、五个 Gaussian 轴向预算及通用乘积范数步骤也分别验收。[完整有限解析证明](lean/NS129-five-residuals-20261201/manual-assembly-proof.md)逐项拼接，得到原 r dr dz 测度下实际 G、j+σh 的 L² 归属，以及原 C_R 和 γ²C_R 上界。第⑤项不带 σ，首项缩放抵消，第四径向平方为 δ¹⁶。

**形式范围：五个独立目标均 verified-lemma/current=true、acceptance_committed=true，25 个阶段全部 exit0，实际公理仅 propext、Classical.choice、Quot.sound。原单一完整合取仍未验收。** 分件之间的具体实例化由解析证明及源码身份审查承担，不称作单份完整合取的 Lean 证书。

| 分件及冻结目标 | 精确范围 | 正式任务 |
| --- | --- | --- |
| [A](lean/NS129-five-residuals-20261201/A/FrozenBase.lean) | 原实际五项恒等式、外区消失、全正半轴包络、非负因子及实际 G 可测性 | `lean_3f83dc86c3c34cfa88c541076bcdf918` |
| [B](lean/NS129-five-residuals-20261201/B/FrozenBase.lean) | 五个实际 Gaussian 轴向因子的 MemLp、精确平方积分与首项伸缩抵消 | `lean_a8c6fe693e0c497bab5404183451fab3` |
| [D1](lean/NS129-five-residuals-20261201/D1/FrozenBase.lean) | 实际 f′ 的径向 MemLp 与 δ⁴ 平方积分预算 | `lean_f89027e95f194557b3a7c17040353292` |
| [D2](lean/NS129-five-residuals-20261201/D2/FrozenBase.lean) | 实际 e、r³f、rf、rg 的四个径向 MemLp 与平方积分预算 | `lean_9a757ef303e740c2b719ac76de95967e` |
| [C](lean/NS129-five-residuals-20261201/C/FrozenBase.lean) | 通用五项乘积支配、实际 L²/toLp 范数及 γ² 缩放；前件在解析拼接中支付 | `lean_038585655e8e46e5b8879cc1ffd807ba` |

[索引](lean/NS129-five-residuals-20261201/formal-index.json)给出每件 revision、target digest 与实际源码 SHA；各分件目录保存实际 Candidate、FrozenBase、两份可信重放日志、全字节核对及有界正式回读。完整依赖图保留服务端工件 ID/SHA，没有把字段摘要称为原始签名收据，也没有宣称重查全部 mathlib。

A 保留任意原 C∞ 偶 ρ/χ、原内外截断条件、先 C0/C1 后 δ/γ/σ 的全部前件。D1/D2 对更广的 C¹ 实截断证明实际积分预算，未增加 χ 非负或单调性。B 不输入 Gaussian L² 归属或积分数值；C 的通用 MemLp、包络及预算前件由 A/B/D1/D2 的具体实例逐项支付。C_R 保留对 C0/C1 的依赖，之后才对 δ、γ、σ、ρ 一致。

[17 项另写精确复算](lean/NS129-five-residuals-20261201/independent-residual-audit.json)全部通过；[34 项源码与对象核对](lean/NS129-five-residuals-20261201/definition-identity.json)确认实际旧 Schwartz 源中的 N/q/Y/y、原全部定义与量词前缀、五个 Gaussian 因子、径向实际 f/g/e、cutoff Hyp 及同一物理测度。[只读核对程序](lean/NS129-five-residuals-20261201/verify-export.py)可在包含旧来源的仓库副本运行（--require-prior），不执行 Lean。它们是自审方法，不是额外的内核运输证书或独立同行评审。[自审](lean/NS129-five-residuals-20261201/self-audit.md)明确列出实现修正和一处临时任务 ID 映射纠正；[定向文献对照](lean/NS129-five-residuals-20261201/literature-check.md)只核对锁定版 mathlib 的标准工具，不确认原创性。

全部实际运行及失败见[历史工件索引](lean/NS129-five-residuals-20261201/history-readback.json)：原完整目标 Explore 36 次，其中资源失败 21 次；分件 Explore 12 次；准备任务 8 次；旧 reviewed package 重验 2 次均资源失败；正式分件 5 次。已知账目合计 user CPU 2576.338562 秒、wall 3161.993 秒，仅计本轮这些任务，缓存更早构造与模型 token 成本不在其中。另 8 次 API 参数拒绝单列。失败、诊断检查点或编译通过均不冒充验收，资源失败不作数学反例。没有宿主 Lean 候选执行或政策、心跳、限额、SDK 修改。

[研究边界回读](lean/NS129-five-residuals-20261201/research-boundary-readback.json)：原 Schwartz 证书仍 current；旧 NS-127、旧 Gaussian 收据保持历史身份。新命题由各 FrozenBase 限定，根契约仍是原规范化周期瞬时研究范围，没有生产消费者／历史／预算绑定，五项根债务均 not-individually-certified。

下一有限任务是分别核对原 j、h 的两个平方范数的共同 mS 主阶与各自 O(1) 余项，先核准 S 和 Gaussian 常数的原规范，再接完整 T。完整 128/129、整篇 Lean 与生产绑定继续开放。原三类 minimax、全部 η/ε 量词、同记录反射／平移、静态范畴及固定 ε 下能量不统一边界保持；保留并发 Ξ v0.51 与 CloudLab。
