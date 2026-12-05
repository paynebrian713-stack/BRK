# 原实际记录的反射连接与固定背景平移

2026-12-05（UTC+8），基准 2725b743041bf08b5df4130881c052c64ab5edce。L/A 两项均通过正式五阶段验收；导出时 verified-lemma/current=true，五阶段exit0，实际仅 Classical.choice、Quot.sound、propext。原完整反射及B/Sw输入早已接受，本轮不重复标为新发现。

| 新目标 | Formal 任务 | 精确范围 |
| --- | --- | --- |
| [L](L/target.json) | `lean_0ba8b96c70834e549782a0ca810fe32a` | 原Valid和br/bz物理L²输入下，实际重放D/F/I证明，完整Π平移、能量可积及相同、原八标量N/D/Budget保持；T/Q换元保留z+L背景因子 |
| [A](A/target.json) | `lean_fa77523eacdc4b01af8140d4ff4282a5` | 四完整旧目标B/Sw/RF/IT与完整L为前件，将原Fp=F^σ、Fm=F^(−σ)接入Valid、真实能量、W值集有界、反射Π/ΠQ与T/C反号、任意实预测器两点界、两侧真实T/Q可积，以及每个固定L的Π平移 |

背景始终固定，只变换旋流。原Π包含W、完整Ω、全部非负径向/实频率的单位化Fourier模和八个N标量，Π_Q含全部正R的Q_R。energy为实际三个柱面分量平方和的μ=r dr dz积分，既未遗漏子午场，也未与产品最大范数平方混同。原Fourier核e^(-ikz)的平移相位为e^(-ikL)。

原ρ/χ为实C∞偶，全部平台/支撑和C0/C1界保持；C0/C1固定在0<δ≤1/4、γ/σ之前，ℓ=δ⁻⁴，γ/σ任意实。未增加剖面非负/单调、预测器可测/有界/有限全局风险或统一能量。R Fp=Fm，不是Fm=−Fp；J/Jr反射取负，Jz不取负。A显式支付反射两侧完整T的两个方向及每个Q_R的真实可积性，不靠不可积积分的默认零值。

L没有把T或Π_Q写成平移不变量；其T/Q恒等式明确含P(r,z+L)、V(r,z+L)。一般Valid输入的这些等式保留Bochner总定义范围；A也未增加全部平移T/Q可积性或L→∞输出。任意γ（含0）的Valid不等于原X_(ε,K)归属；原Budget等价不等于Budget成立。

[五个精确前件与当前旧证据](predecessor-current-evidence.json)、[数学导读](math-guide.md)、[严格自审](self-audit.md)、[文献和范围](literature-and-scope.md)、[范围索引](formal-index.json)可独立审阅。A前件逐字匹配B/Sw/RF/IT/L；S/C仅是#251的Cartesian背景上下文，未作为A新输出或偷换成X subtype。A仍是条件连接，没有无前提重放四份旧证明。原Ω/Ωz、#247统一K/归一化下界及其前件保持各自原范围。

26精确式、10具体错误对照和72个40位非区间的原Gaussian轴邻域场景通过；标量Gaussian重叠负例不是原完整Π_Q的新形式反例。全部7 Explore（含1个故意done诊断）、2 Formal、3准备的源/日志/退出状态及真实度量见[执行史](execution-history.json)。完成阶段user CPU 276.413632秒、charged CPU 276.413632秒；未知测量[]，模型tokens/父进程CPU为null。首次准备缺导入、函数表达式/词法/变量遮蔽错误、资源中止均保留，限额不改，无宿主Lean或累计用量重置。

各模块含实际proof-body、Candidate/FrozenBase、Formal回读及五段日志。完整receipt/verification-result本地逐页重组并核验，公开索引保留哈希指针；完整依赖图未下载，未重验全部mathlib或最小化依赖。`python verify-export.py --output verification.json`只验离线字节/接口/范围，不执行Lean或刷新current；`python independent-audit.py`可用已有SymPy复算。

下一项在固定δ/γ/σ后支付平移T/Q共同可积支配与L→∞，再接原X/记录像和三个指定minimax。全Schwartz P02/整篇联合认证仍开放；未声明abs+Π_Q下界。原量词、静态/固定ε非统一能量、NS127/Gaussian历史、并发Ξ #198/#199/#204/Pc原门保留，新支付0、生产五根/消费者未结。不宣称独立同行评审、原创性确认或完整Lean/NS认证。
