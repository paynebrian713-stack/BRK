# 固定背景旋流平移的 Geo/XC 与绝对值消费者

2026-12-06（UTC+8），基准 main 20865a9691dcca9c6e7f5e7da56142f61e94c9ab。T/B/A三项有限条件目标均通过实际五阶段Formal，导出时verified-lemma/current=true，实际仅Classical.choice、Quot.sound、propext。

| 模块 | Formal任务 | 精确范围 |
| --- | --- | --- |
| [T](T/target.json) | `lean_8c481e58adf7401faaf76d5164e9a8e9` | 前件为#262完整G结论；从原实际Geo(F)/Geo(0)构造全部实L、仅旋流平移后的真实Schwartz/div/curl/轴/闭支撑/旋转/柱面分量，背景Omega保持 |
| [B](B/target.json) | `lean_10ae7439b48e4d2da3ea251053f98e69` | 原完整N/R结论和同参数完整T输出为前件；原统一校准见证的所有实L平移接入真实XC，保持同完整Pi像、物理能量、八标量N和D |
| [A](A/target.json) | `lean_eaf2c24295374bdeac72e978d5c20b46` | 原完整D衰减结论及同参数完整B输出为前件；支付基点正D/C，不新加非退化假设，对真正Pi像上任意实预测器给(abs C,Pi)的原csharp/4 sqrt(logK)两点下界 |

核心恒等式为Cart(Tau_L F)=Cart(0)+(Cart(F)-Cart(0)) composed with S_L，其中S_L(a,b,z)=(a,b,z-L)。背景固定；减去移位背景不可省。全阶Schwartz由真实compCLM和已支付的增长界构造，九个Cartesian偏导逐项付清，角涡量中移位背景严格抵消；只在Rad>0除以Rad²，轴另付。Schwartz半范数可依赖L，未要求其统一有界。

原rho/chi/C0/C1/eps/K、统一S/d/gamma、csharp/K0、mu=r dr dz及三分量物理能量保持。B只对基点给带符号下界，全部L保持成员/预算/记录；A先固定eps/K/d/gamma再按半个初始绝对C选L0。D>0和C初始正由原校准支付，不需要新Q1>0前件。G无可测、有界或有限全局风险假设。

与#262合看，同一XC子类/记录像的三种指定消费者分别有条件两点下界；平移不保持PiQ，不增(abs C,PiQ)下界。XC仍是固定背景的原实际场子类，完整原X像包含、inf/sup及全部上下界组合仍开放。

[数学导读](math-guide.md)、[严格自审](self-audit.md)、[一手来源](literature-and-scope.md)、[原当前证据](predecessor-current-evidence.json)、[范围索引](formal-index.json)、[执行史](execution-history.json)可独立审阅。T到B、B到A的局部输出体和Geo/FS/XC定义逐字核对，按同参数外部组合；原G/N/R/D自己的依赖保留，未无前提重放整链。

34精确式、12具体错误对照、144个40位非区间原Gaussian局部场景通过。独立脚本首版的示意重叠系数校准为sqrt(pi)/2并补精确积分，v1源/输出留存；正式目标和原I0/m/csharp不改。全部5 Explore（0诊断）、3 Formal、4准备含嵌套abs词法、零函数/乘积投影/旋转规约修正与完整失败日志保留。完成阶段user CPU 308.604707秒、charged CPU 308.604707秒，未知测量[]，模型tokens/父进程CPU为null；限额不改，无宿主Lean或累计重置。

各模块含真实源、Candidate/FrozenBase、五段日志、Formal回读及哈希索引。完整receipt/result本地逐页核验，公开保留哈希指针；全依赖图未下载。`python verify-export.py --output verification.json`只核对离线字节/接口/范围，不执行Lean或刷新current；独立复算脚本需已有SymPy/mpmath。

旧稿/FREEZE、原eta与两平方范数独立渐近、静态/固定eps非统一能量、NS127/Gaussian历史及并发Xi/Pc原门保持，新支付0、生产五根与消费者未结。不宣称独立同行评审、原创性确认或整篇Lean/NS认证。下一项核对并形式化XC到原X的实际包含和记录像限制，再连三种原minimax表述。
