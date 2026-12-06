# NS-129：一般 Schwartz 的全半径频率迹界

2026-12-06（Asia/Shanghai）。来源main `cbe8803930a0a8eaccad70b06302dec4c080be5c`（#279），整合基准 `71306ce184eb218d935b53657d2ee59699bd6220`。本轮从只核验轴值推进到每个r≥0；原NS128/129解析闭合候选地位不变。

对真实实/复Schwartz v、实际v'(0)=0和任意实k，L=v''+3v'/r−k²v，范数为实际L²(r dr)，证明

    3k² abs(v(r))² ≤ n2(L)²,
    abs(k v(r)) ≤ n2(L)/sqrt3,
    abs(k v(r)) ≤ n2(L)/sqrt2       对所有 r≥0。

原#279完整可积性、真实MemLp、正轴端平方恒等式及sqrt8梯度/轴值推论均在新目标保留。新辅助展开EA=Ea+Eg+2k²Ep+k⁴Ev，以及尾部FTC/Young和非负尾积分控制支付全半径界；没有Gaussian、径向紧支撑、输出可积性或预设迹界前件。sqrt3只作充分常数，不声称最优；原需sqrt2保持。右端使用L，未把A型经典迹界也改为sqrt3。

| 模块 | Formal任务 | 实际范围 |
| --- | --- | --- |
| [R](R/target.json) | `lean_47051fafa7594e53a130ee44dbd87a7c` | 实值一般Schwartz；保留旧完整输出，新增实际A能量展开及每个非负半径的三个界 |
| [C](C/target.json) | `lean_caebd6e83d1049a2a751c41d2bcede64` | 在自身证明内逐字重放整个新R，再由真实re/im导数及实际L²范数分解接到复值所有半径；无R结论前件 |

两项导出时verified-lemma/current=true，均五阶段exit0、实际只有Classical.choice、Quot.sound、propext。[数学导读](math-guide.md)、[严格自审](self-audit.md)、[一手来源](literature-and-scope.md)、[形式索引](formal-index.json)与[执行史](execution-history.json)可审阅。所有实k包括0、负数；不除以k。轴处总定义不冒充经典极限，没有使用无界实数sup的默认值。

独立脚本不读候选/回执；112精确式、20个具体错误对照、18组新增能量剖面通过，108点80位数值检查单列为诊断。6 Explore/2 Formal/2准备，共10次attempt，包括全部4次失败源和完整日志；完成阶段user CPU及charged CPU为310.779182秒，未知测量[]，模型tokens/父CPU未测为null。实际限额/SDK/累计用量不改，无宿主Lean。完整receipt/result本地逐页校验，公开保留哈希指针，完整依赖图未下载。

本目录可运行 `python verify-export.py --output verification.json` 作离线字节/接口/验收快照检查，不执行Lean或刷新current；已有SymPy时可运行 `python independent-audit.py --output rerun.json` 独立复算。原新旧目标输出、失败历史、实际源码与日志均保留。

下一有限项接实际轴向Fourier/Plancherel的L²_z截面预算。原速度恢复U的全类Schwartz/轴正则/L(U)=Omega_z识别、W全类FTC与对数预算及原上界/两侧minimax的完整形式组合仍开放。原eps/K/eta、两独立平方范数、三消费者/同记录反射平移、静态非统一能量、NS127/Gaussian历史和并发Xi/Pc原门保持，并发#281按字节保留，新支付0、五根生产消费者未结。不宣称整篇Lean、NS、sqrt3最优性、原创性确认或外部同行评议。
