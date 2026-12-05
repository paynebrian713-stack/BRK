# 原三维旋流与同一全场的 Schwartz / 几何连接

2026-12-05（UTC+8），科学与发布基准 ff52d0f9324b3119dc5ac2a41506e22d50c6678f。新增两份条件命题 S/C 均通过独立 Formal 五阶段验收；导出时 verified-lemma/current=true、五阶段exit0，实际仅 Classical.choice、Quot.sound、propext。这里的“独立”指隔离正式验收流程，不表示独立同行评审。

原背景 Schwartz、轴值和 global-divcurl 在本轮之前已获接受；2026-12-03 的解析稿也已说明完整场的 Schwartz 性。本轮补的是**原两尺度旋流和同一全场的形式连接**。保留原实 C∞ 偶ρ/χ及全部平台/支撑，0<δ≤1/4、ℓ=δ⁻⁴，γ/σ允许任意实数，包含原正γ和σ=±1；不加剖面非负/单调或统一导数界。

| 模块 | 实际 Formal 任务 | 冻结范围 |
| --- | --- | --- |
| [S](S/target.json) | `lean_8ae7a3024e3d4db8bdd364a5b5abddc5` | 原完整背景 Schwartz/axis 命题为前件；构造实际 Fc、wc、uc、Oc 四个三维 SchwartzMap，含全阶 Fréchet 衰减、C∞、轴值及外部导数消失 |
| [C](C/target.json) | `lean_8db9d736af72411db6212ba8a045be51` | 原完整背景 global-divcurl 与 S 完整结论为前件；同一 uc 的全域 div/curl、R>0 的物理Ω、闭支撑、轴值及旋转等变 |

令R=√(a²+b²)、wc=(-bFc,aFc,0)、uc=bc+wc、J=-Fz，得到全域

\[
\operatorname{div}u_c=0,\qquad
\operatorname{curl}u_c=(aJ-b\Omega_c,\ bJ+a\Omega_c,\ 2F+RF_r).
\]

物理ωθ/r由(a curl₂−b curl₁)/R²=Ωc识别，除法只在R>0使用。轴上Ωc=0、curl横向为0、curl竖直=2F(0,z)；J(0,z)一般非零，Jr轴为0。Fc的tsupport⊆闭R≤1/2，Ωc的tsupport⊆闭1≤R≤2，不误删端点。χ平台处理轴邻域，仅在R>0对平方根求导。全部Schwartz常数允许依赖固定δ、剖面和阶数；乘积最大范数不替代物理dx/(2π)能量，未推出统一能量。

[原背景当前任务与目标](predecessor-current-evidence.json)、[数学导读](math-guide.md)、[严格自审](self-audit.md)、[定向标准来源](literature-and-scope.md)及[范围索引](formal-index.json)可单独审阅。S的两个前件与原目标逐字匹配，C第二前件与[S完整结论](S-conclusion-term.txt)逐字匹配；背景证书scope原样保留。**两份条件命题及外部原证书的明确组合，不是单份无前提重放全部历史。** #247 的原统一K/归一化下界边界不变。

25精确式、10错误对照和108个轴附近场景通过；局部场景只在原χ平台内使用实际公式，不冒充完整全域NS模拟。全部21 Explore（其中9个故意不闭合的诊断检查点）、2 Formal、2准备的源/日志/真实成本见[执行史](execution-history.json)。完成阶段user CPU 685.811189秒、charged CPU 685.811189秒；未知测量[]，模型tokens/父进程CPU为null。资源中止、编写错误和检查点均不算数学反例；SDK、CPU/心跳/源/导入/隔离限额不改，无宿主Lean、未重置累计用量。

每个模块含实际proof-body、Candidate/FrozenBase、Formal回读和五段日志；完整receipt/verification-result本地逐页重组并核验，公开哈希索引保留指针。完整依赖图未下载，不声称重验全部mathlib或最小依赖。`python verify-export.py --output verification.json`只检查离线字节/接口/范围，不执行Lean或刷新current；`python independent-audit.py`可用已有SymPy独立复算。

下一有限项是同一见证的原记录Π/ΠQ及反射/平移，再接三个指定minimax。完整记录/minimax、全Schwartz P02和整篇联合认证仍开放；未声明abs+ΠQ下界。原量词、静态范畴、固定ε非统一能量、NS127/Gaussian历史政策与修复边界、并发Ξ #198/#199/#204及Pc原门保持，新支付0，生产五根和消费者未结。不宣称确认原创性、独立同行评审或完整Lean/NS认证。
