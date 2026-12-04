# 实际 J_z 与原 C_Jz 的定量验收

2026-12-04，科学基准a5cdb9a98f7f84ea09e02038618dd583ec768ac1，接续#221。Formal lean_b2d1adf422e74dc1b3fa8dc29fd9e1ed 在导出时verified-lemma/current=true，五阶段exit0，实际仅Classical.choice、Quot.sound、propext。

[精确目标](target.json)、[实际提交体](proof-body.txt)、[生成源](Candidate.lean)、[冻结源](FrozenBase.lean)证明从原χ/f/g/F、J=−F_z和实际deriv J出发的L²、原平方恒等式与‖J_z‖≤|γ|C_Jz。原Lg/m/C_Jz和全部δ/σ量词保持，原γ>0子类不变；任意实γ包括0亦覆盖。无目标导数、可积性、Gaussian矩、正交或预算前件。

[数学证明导读](math-guide.md)、[严格自审](self-audit.md)与[文献对照](literature-and-scope.md)给出符号、轴、正半轴测度、δ¹²与δ¹⁰、e^(−2z²)规范以及反射/平移边界。25项精确式及3个指定错误负例通过，非独立同行评议。

[正式回读](formal-readback.json)、[索引](formal-index.json)与[摘要核验](artifact-hash-checks.json)保留实际不可变定位。完整receipt本地分页重组且摘要通过；公开包保留FrozenBase/Candidate及全部正式日志，完整依赖图未下载，也未重验整个mathlib。

[全部执行历史](execution-history.json)有3项证明任务、4次尝试及1次准备。首次编译错误已记录；第二源首次缺可信度量而中断，同一源重试编译通过后才Formal。完成阶段用户CPU合计124.624869秒；含一次未知CPU，全部实际CPU合计未知，账本charged CPU合计304.624869秒；模型tokens/父进程成本null。原SDK、验证器、导入、心跳/CPU/源码限额不变，无宿主Lean。

离线运行 python verify-export.py --output verification.json 检查字节及冻结范围，不执行Lean；python independent-audit.py 使用已有SymPy复算有限精确式，不自动安装。重用前须在线刷新current。

本轮仅补原J_z界。完整T原CT及S0组合、全部Cartesian/记录/minimax形式组合仍待；三类minimax和静态/固定ε非统一能量、旧NS-127/Gaussian政策与修复史保持。并发Ξ #198/#199/#204、同父真实接收和/有符号曲率环量耦合及Pc/192门保持，新增Pc支付零，五根/生产绑定未结。下一有限项为完整T的原CT定量绑定，再做原S0组合。不宣称整篇Lean、独立同行评议或原创性确认。
