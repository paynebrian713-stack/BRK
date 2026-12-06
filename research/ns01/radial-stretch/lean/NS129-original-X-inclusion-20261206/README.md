# NS-129：实际 Cartesian 场、记录像与三个消费者

2026-12-06（Asia/Shanghai）。数学来源 main 81cd2693a825cd69e2da5e0d12bbb5195ee822f4；整合基准 ff28bc6e283bb9e4e4903e9ac6ad6b6591b50d1a。新 E/I 均通过实际五阶段 Formal，导出时 verified-lemma/current=true，实际仅 Classical.choice、Quot.sound、propext。

| 模块 | Formal任务 | 本轮准确范围 |
| --- | --- | --- |
| [E](E/target.json) | `lean_1f76a2a275a84111b04525a7cff4f7ea` | 对每个原 XC 成员从实际 Cart 速度/curl 恢复 F/U/Omega，构造实际 Cartesian 类 XP 成员；原柱面物理能量、完整 Pi/PiQ、八标量与 T/Q/D/C 同值，无外部结论前件 |
| [I](I/target.json) | `lean_239846e00fd747f290a1cd3a70e4070a` | 同参数完整 E 输出及旧 X/A 输出为明确前件；支付实际记录像包含、任意预测器限制及三种原条件两点下界 |

原完整记录和 eps/K 前固定的 csharp/K0 保持。r=0 的 F 用 curl3/2 恢复；OP 的零轴值只适用于原环带支撑类。r>0 的实际导数经邻域等值运输。能量使用三个实际分量欧氏平方和，mu=r dr dz；一般 Hadamard/极坐标与原全类识别在[数学导读](math-guide.md)解析核对，没有冒充本轮 Lean 已证明全类等价或通用 Cartesian Lebesgue/2pi 规范桥。

参数 F 的负半径有冗余，不能宣称参数到场单射；两个记录像的值复制映射则是真单射。由此限制实际类记录像上的任意实 G，不需可测、有界或有限风险。带符号两项保留原 csharp sqrt(log K)，绝对值+Pi 保留原 csharp/4 sqrt(log K)；不增 abs+PiQ。

[严格自审](self-audit.md)、[一手来源](literature-and-scope.md)、[原当前证据](predecessor-current-evidence.json)、[形式索引](formal-index.json)、[执行史](execution-history.json)与[目标计划](PLAN.md)可独立审阅。旧 X/A 输出逐字嵌入，完整旧目标/实际源/current 均核对；原 N/R/G/D 和各部件条件不删，非无前提整链重放。

独立脚本25精确式、12错误对照、625个有理报告场景通过；不读候选或证据，玩具场不冒充原环带见证，不称区间PDE证明。全部5 Explore/2 Formal/3准备及失败目标/源/完整日志保留。完成阶段 user CPU 241.273848秒，charged CPU 241.273848秒，未知测量[]，模型tokens/父CPU为null；资源限制、SDK与累计用量不改，无宿主Lean。首个 I 准备是 ReadP 成员/值类型笔误，其余失败为 if 规约、多余 tactic 和多态类型推断，修正不改数学范围。

各模块含目标、真实源、Candidate/FrozenBase、五段日志、验收回读与哈希索引；完整 receipt/result 本地逐页核验，公开保留哈希指针，全依赖图未下载。`python verify-export.py --output verification.json`只作离线核对，不执行Lean或刷新current。独立脚本需要已有SymPy。

原 v0.1a/v0.2/Freeze、全部量词/eta/两独立平方范数、静态/固定eps非统一能量、NS127/Gaussian历史与并发Xi/Pc原门保持。并发合入的工作流v0.3及问题形成文档已回读保留；只在原NS-01行追加本次结果。新支付0、生产五根及消费者未结。不宣称独立同行评审、原创性确认或整篇Lean/NS认证。下一项为原 inf/sup/minimax 及全类上界的形式连接；一般极坐标/轴正则全类形式桥也仍开放。
