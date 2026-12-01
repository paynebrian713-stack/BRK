# NS-129 完整记录与归一化反射：明确输入接口下的单一形式接受

2026-12-01，基准 c4ec0c3255a82da1ede837181bd85dab1c5a65e2，接续[原记录全字段与三类 minimax](NS-129-record-fibers-minimax-20261201.md)、[论文 v0.2](manuscript-v0.2-20261129.md)和[FREEZE](FREEZE.md)。

**本次结果：**在一个冻结目标中定义真实三分量能量、完整八标量 N、完整 Π/Π_Q，证明只反射旋流时记录全字段相等、完整 T 精确反号、Dε相同、Cε反号、原支撑与数值预算等价，并对两种完整记录的任意实预测器给带符号两点误差下界。背景 Ω 全函数固定，完整 T 两方向均保留。物理能量先用三分量平方可积性拆分，未用自由能量常数替代。

**形式验收：**任务 lean_4859c9914f2242d9b8606081f28d3cfb，workspace ws_f95f21d86fcb4f3298670a04e12502c9，revision 40211114b7da20a184c7a71fe62d4d20bc44750490c83b12a4581ede41aeee02；回读 verified-lemma/current=true、acceptance_committed=true，五阶段 exit0，实际公理仅 propext、Classical.choice、Quot.sound。[冻结目标](lean/NS129-full-record-reflection-20261201/FrozenBase.lean)、[完整候选](lean/NS129-full-record-reflection-20261201/Candidate.lean)和[正式回读](lean/NS129-full-record-reflection-20261201/formal-readback.json)均逐字节校验。D/F/I 的原证明体实际重放，未用 task ID 代替 Lean 引用。

**精确前件与边界：**原背景 br/bz 的 L² 和实际 F/J/Jr/Jz/rF 的 L²、Γ 的 L∞、轴向切片 L1 显式输入，且反射保持这些输入。目标中的 Valid、Budget 是可积性与原数值支撑条件，未定义成已全面核验的三维 Schwartz 场类。Ω 轴上取0对应原物理 Ωc；任意非原ρ的总公式不获得原场解释。原三维场到输入、完整 T/Q 可积性、原 Xε,K 的记录像及全部 minimax 实例化仍须逐项组合；记录像上的任意实函数可像外取0延拓的说明保留在[证明](lean/NS129-full-record-reflection-20261201/manual-full-record-proof.md)。没有新增预测器有界／可测／有限风险条件。

检查：[严格自审](lean/NS129-full-record-reflection-20261201/self-audit.md)、[独立符号与有理数诊断](lean/NS129-full-record-reflection-20261201/independent-reflection-audit.json)、[定向文献对照](lean/NS129-full-record-reflection-20261201/literature-check.md)、[来源和重放身份](lean/NS129-full-record-reflection-20261201/definition-identity.json)、[核验器](lean/NS129-full-record-reflection-20261201/verify-export.py)。73项字节／定义检查通过；21项符号复算与1353个有限有理数诊断通过，有限诊断不代替一般证明。1次prepare、2次explore、1次formal的源码、三处初次编译错误与原日志、成本全保留。账面charge为CPU 83.809361s、wall 159.406980s（任务费用加和，非会话时长；模型tokens未知为null）。未改目标、假设、SDK、政策或执行上限，未在宿主执行Lean。

**下一有限项：**把原两尺度旋流和背景接入上述 Valid／能量前件，并把原 Xε,K subtype、完整记录像与任意预测器量词组合；大平移支配收敛另列。原三类 minimax、全部η/ε量词、静态范畴与固定ε非统一能量边界保持；整篇／完整128/129 Lean、独立同行评审、原创性确认、五根义务与生产绑定仍开放。并发 Ξ v0.51、CloudLab 和全部旧证据保留。
