# NS-129：经典轴商与同一实际源的加权 L²

2026-12-06（Asia/Shanghai）。来源 main `19dc0d96b8f770c668da14b7b8dcebc2a15dbfe6`（#288），整合基准 `75a76fe232d24a0857ebb9ceb3f13239e484f378`。并发 Ξ #289/#291/#293/#295 的实际原功估计和剩余补集均保留。

| 模块 | Formal 任务 | 精确范围 |
| --- | --- | --- |
| [Q](Q/target.json) | `lean_409680cbe42c4d028daab6d73a0b0eab` | 任意实际联合复 Schwartz G，明确 G(0,z)=0；经典商 G/r 的联合 C∞、真实 Taylor 积分表示、轴值 G_r 及全部阶函数值衰减 |
| [S](S/target.json) | `lean_dc98c964e58b4151ae1b57c763c7ef40` | 任意实际联合复 Schwartz U，明确 U_r(0,z)=0；同一源完整重放 W/Q，经典源 H_P=U_rr+3Q_ax+U_zz 的轴值、光滑性、联合可测和实际物理/谱乘积 L² 及 Plancherel 等距 |

两项均为闭合证明：五阶段 exit0、verified-lemma/current=true、实际标准三公理。源预算和谱联合连续性均为输出，不是假设；无 Gaussian 或可分离前提。Q 未声称全部导数的 Schwartz 衰减。S 的实际轴条件仍是明确输入，不由联合 Schwartz 独自推出。

经典轴值为 H_P(0,z)=4U_rr(0,z)+U_zz(0,z)，不是总除法给出的零商。离轴时与 #288 原算子一致，旧目标/源码/证书原样保留。真实物理测度仍为 r dr dz，谱采用原生 exp(-2pi i xi z)，k=2pi xi；零负频率全部保留。H_S 是同一 H_P 的实际轴向 Fourier，物理和谱的平方积分及 L² 范数均等距。

[数学导读](math-guide.md)、[严格自审](self-audit.md)、[一手文献对照](literature-and-scope.md)、[形式索引](formal-index.json)及[全部执行史](execution-history.json)给出可独立核对的接口。独立脚本直接复算原函数：46 项精确等式、13 个具体错误对照、4 组多项式源和 1 组耦合 Gaussian 通过，27 个几何点单列。移动中心例有真实轴条件和逐行 Schwartz，但物理源平方预算发散；它不是 NS 反例或 Lean 反例证书。

本任务 21 Explore、2 Formal、2 准备，共 25 次实际 attempt，包含 3 次普通编译失败、9 次明确标记的前缀诊断、9 次资源中止（诊断与资源类别有交集）。完整失败源码/实际空或非空日志均保留。已测完成阶段 user CPU 785.176841 秒，charged CPU 785.176841 秒，未知 attempt []；模型 tokens/父 CPU 未测，保留 null。限额、SDK 和累计用量不改，无宿主 Lean。两项完整 receipt/result 已逐页取回并哈希核对，公开保留指针及哈希，完整依赖图未下载。

运行 `python verify-export.py --output verification.json` 做离线字节/目标/回执核对；已有 SymPy 环境可运行 `python independent-audit.py --output rerun.json` 复算。离线脚本不执行 Lean 或刷新 live current。

下一有限任务：把本轮 S、#288 O 和 #285 B 对同一 U、同一经典源行完整组合，再处理原三维速度到联合 Schwartz U、轴条件及 H=Omega_z 的形式识别。原 P02、W 全类 FTC/对数预算、全类上界和三个 minimax 完整形式链仍开放。eps/K/eta、两独立平方范数渐近、三消费者/同记录、静态和固定 eps 非统一能量范围不变，不增 abs C+PiQ 下界。NS127/Gaussian 历史和 Ξ/Pc 有符号原门不改。本轮新生产支付 0、五根消费者未结；不宣称整篇 Lean/NS、最优性、原创性确认或外部同行评议。
