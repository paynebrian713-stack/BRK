# NS-129：一般 Schwartz 频率层 P02 平方核

2026-12-06（Asia/Shanghai）。来源 main `0f4c68ff768dea0455a3654afbbf2205f0ca38c5`，整合基准 `0a1472f3243d21681fca61da6b78576a9a5396b3`。本轮从 #275 留下的全类上界缺口推进一个频率层引理。

对任意真实实值或复值 Schwartz v、实际 v'(0)=0、任意实 k，A=v''+v'/r−k²v，L=v''+3v'/r−k²v。实际证明输出加权平方可积、L²(r dr)归属及

    ||L||² = ||A||² + 8||v'/r||² + 2k²|v(0)|²,

再得 ||v'/r||≤||L||/sqrt8 与轴上 |k v(0)|≤||L||/sqrt2。输入没有 Gaussian、径向紧支撑或输出可积性前件；k=0与负频率均包含。轴外/a.e.的p/r不冒充其经典轴极限。

| 模块 | Formal 任务 | 范围 |
| --- | --- | --- |
| [R](R/target.json) | `lean_d4745a65946a44a6ba8a843350c623ba` | 实际实值 Schwartz 及真实导数的完整频率层恒等式 |
| [C](C/target.json) | `lean_f7053357cbcf4e84b884d656cf72426f` | 在同一证明内逐字重放R，再以实际re/im导数和范数分解得到复值目标；没有假定R结论的前件 |

两者导出时 verified-lemma/current=true，五阶段均exit0，实际只有Classical.choice、Quot.sound、propext。[数学导读](math-guide.md)、[严格自审](self-audit.md)、[定向文献对照](literature-and-scope.md)、[形式索引](formal-index.json)及[执行史](execution-history.json)提供精确范围和复核入口。经典平方分解和上界有先例，本轮不认领其原创性。

独立脚本不读取Lean源/回执，73项精确等式、18组剖面/频率、11个具体错误对照通过；这是内部独立复算，不是外部同行评议。共5 Explore/2 Formal/2准备，含全部失败源与完整日志；完成阶段user CPU和charged CPU为234.290625秒，未知测量[]，模型tokens/父CPU未测为null。限额和SDK不改，无宿主Lean。receipt/result已本地逐页完整哈希核验，公开保留哈希指针，全依赖图未下载。

在本目录运行 `python verify-export.py --output verification.json` 可复核离线字节、接口、验收快照和范围；它不执行Lean或刷新current。已有SymPy时，运行 `python independent-audit.py --output rerun.json` 可独立复算。

全半径sqrt2迹估计、一般原U的几何/Schwartz/轴正则与Fourier/Plancherel绑定、W的全类FTC对数预算、原完整上界/两侧minimax的形式组合仍开放。原NS128/129解析闭合候选的地位不变。下一有限项是一般复值频率剖面的全半径迹界。原量词/eta/两独立平方范数/三消费者/静态非统一能量、NS127/Gaussian历史及并发Ξ/Pc原门保持，并发#277按字节保留，新支付0、五根生产消费者未结。不宣称整篇Lean、NS认证、独立同行评审或原创性确认。
