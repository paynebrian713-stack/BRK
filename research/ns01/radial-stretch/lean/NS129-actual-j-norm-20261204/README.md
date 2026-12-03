# 实际 j 的原 Cj 与正性：完整形式绑定

在 #201 的同一冻结工作区完成实际 j=Jᵣ 的 L²、原 Cj 平方范数对数估计与原阈值下非零性。正式任务 lean_111ba07d8c944927a609c72f9315d850 在线快照为 verified-lemma/current=true，五阶段 exit0，实际公理仅 Classical.choice、Quot.sound、propext。精确目标保存在 [target.json](target.json)，原提交体和实际生成源均保留。

[独立数学复算](proof-guide.md)说明实际函数、测度、原量词和常数；[严格自审](self-audit.md)列出修正、性能定位和未结边界；[原始文献与接口对照](literature-and-scope.md)定位锁定的 Gaussian、换元、产品积分和 L² 原始来源。22 项符号／Gaussian 矩等式复算通过，不能替代完整内核核验或独立同行评审。

[正式索引](formal-index.json)和[当前回读](formal-readback.json)可用于按 BRK 接口恢复。完整原收据已本地8页重组并核 SHA；公开包提供其不可变工件定位、哈希与有界回读，没有下载整个依赖图。FrozenBase、Candidate 和五段日志均为原字节。

[执行历史](execution-history.json)保留本轮29项任务、28个独立修订、全部提交体及日志。其中1项正式接受、2项Explore编译通过（其中1项含诊断sorry），其余包含故意fail、具体编译错误与资源中止。可信完成阶段 user CPU合计 1149.846648 秒，验证wall合计 1312.985778 秒；模型tokens与父进程费用未知。没有变更SDK、验证器、容器或限额；没有宿主Lean执行。

只读复核入口为 python verify-export.py --output verification.json，检查实际工件字节、冻结目标、回执范围及全部清单，不执行Lean或刷新在线证书。python independent-audit.py 以现有SymPy重算22项精确式，不自动安装依赖。复用前须在线刷新正式任务的current状态。

本子证书不结清完整h、原正分母、整篇Lean、PDE或生产五根，不更改三类minimax、静态/非统一能量边界及旧127/Gaussian历史。并发#198/#199/#204与Ξ v0.62保留；不领取新增Pc份额。下一静态有限项是独立处理实际h的原Ch，并保留实际V比较及原参数。
