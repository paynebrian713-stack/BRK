# NS-129：实际 Fourier 与条件截面预算桥

2026-12-06（Asia/Shanghai）。来源main `91fe7b0953eb70a7f18e0343bff36d70a6e6d6a7`，整合基准 `91fe7b0953eb70a7f18e0343bff36d70a6e6d6a7`。本轮接#282，区分闭合的一维Fourier引理与有明确原场接口的条件连接。

| 模块 | Formal任务 | 实际范围 |
| --- | --- | --- |
| [F](F/target.json) | `lean_6d78d4df9da84fd39963960331539fba` | 任意实际复Schwartz函数的真实Fourier、deriv乘子2pi i xi、频率乘积可积及实际Plancherel积分/范数；闭合证明 |
| [B](B/target.json) | `lean_c7f2275de5494d18bad5b7f2a11ab8ad` | 以完整F和旧C结论及同一U/H的明确Fourier/正则/源L²接口为前件，证明实际乘积Fourier等距和每个r≥0的真实U_z截面sqrt3及原sqrt2界 |

原生变换是exp(-2pi i xi z)，接频率核时k=2pi xi，物理测度r dr dz无额外2pi。B的源H输入实际MemLp及联合可测，输出HS的平方可积/MemLp、真实norm等距与U_z截面界均未预设。算子识别只要求r>0，利用a.e.连接范数，截面结论仍包括轴。没有Gaussian或separable前件，零/负频率完整保留，不除以频率，不把sup与积分交换成等号。

两项导出时verified-lemma/current=true、五阶段exit0、实际标准三公理。旧C也已刷新，完整实际目标、源与版本对应B前件；B是条件连接，`unconditional_combined_replay=false`。这些接口尚未从原三维速度恢复的U/H=Omega_z全部支付，原全类P02与上界/minimax的完整形式组合仍开放。

[数学导读](math-guide.md)、[严格自审](self-audit.md)、[一手来源](literature-and-scope.md)、[形式索引](formal-index.json)及[执行史](execution-history.json)可独立审阅。脚本不读候选/回执，39精确式、15具体错误对照、4组剖面通过，28点数值诊断另列。初版消费者对照已改为实际exp(-2z²)的U/U_z范数，旧源和结果按-v1保留。

全部5 Explore/2 Formal/2准备，共9次attempt，含3次失败源和完整日志；完成阶段user CPU及charged CPU为266.652301秒，未知测量[]，模型tokens/父CPU未测为null。限额/SDK/累计用量不改，无宿主Lean。完整receipt/result本地逐页哈希核验，公开保留哈希指针，完整依赖图未下载。`python verify-export.py --output verification.json`只做离线核对；已有SymPy时可运行`python independent-audit.py --output rerun.json`复算。

下一项从一般联合Schwartz U支付实际部分Fourier接口，优先径向正则、轴导数与算子/导数交换，再接原三维U与H=Omega_z。W全类FTC/对数预算仍开放。原解析闭合候选地位及eps/K/eta、两独立平方范数、三消费者/同记录、静态非统一能量、NS127/Gaussian历史和并发Xi/Pc原门保持。新支付0、五根生产消费者未结，不宣称整篇Lean/NS、sqrt3最优性、原创性或外部同行评审。
