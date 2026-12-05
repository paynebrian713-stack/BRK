# 原统一 K 与实际归一化下界

2026-12-05（UTC+8），科学与发布基准 d07c0033a94fb6dfeb6396a7738fd0d110c91505。主目标 N 和五个原证书接口均独立 Formal 验收，导出时 verified-lemma/current=true、五阶段exit0，实际仅 Classical.choice、Quot.sound、propext。

**保留原 c0、Cs、S0、K0 和式(8)系数。** 对原实 C∞ 偶ρ/χ和原平台/支撑/C0/C1界，先固定全部常数，再对全部0<ε≤1、K≥K0和σ=±1，使用原S=(2/3)logK−Cs、δ=e⁻ˢ、γ=c0ε，连接实际M≤ε、λ≤εK、真实Dε>0及其上界，得到

\[
\sigma C_\varepsilon\ge c_\sharp\sqrt{\log K},\qquad
|C_\varepsilon|\ge c_\sharp\sqrt{\log K},\qquad
c_\sharp=\frac{c_0m}{2\sqrt3\,O[\sqrt{m+C_j}+C_{Jz}]}>0.
\]

T保留原两个方向，Dε=ε(‖Jr‖₂+‖Jz‖₂)O来自同一原F/J/Ω，µ=r dr dz无2π，分母正性在除法之前支付。没有新增剖面非负/单调假设或依赖ε的K0。

| 模块 | 实际Formal任务 | 冻结范围 |
| --- | --- | --- |
| [N](N/target.json) | `lean_036ce5d61c564390ae5d872962cc5ef3` | 共享原定义下五个实际函数族前件到原归一化下界 |
| [IK](IK/target.json) | `lean_4693066850dc44129ef1fac51edb6aa4` | 原完整M/λ/K命题到N的K选择前件 |
| [IO](IO/target.json) | `lean_beea8de6b5bd4f4c819a75ed6b7e1f2d` | 原完整O/D命题到N的实际背景有限正性前件 |
| [Ij](Ij/target.json) | `lean_62bc6cb2b7654f2d889d69e396ad2f6d` | 原完整j命题到N的真实平方误差和MemLp前件 |
| [IJz](IJz/target.json) | `lean_854b0b41fad04248b6919f9cb82b42f4` | 原完整Jz命题到N的原CJz界和MemLp前件 |
| [IT](IT/target.json) | `lean_9183d5eab35c4258aa62fe4ebfc12835` | #243的完整T/S0结论到N的完整T可积性/带符号界/实际j正性前件 |

五个接口的结论使用与N逐字相同的[共享定义](shared-stem.txt)及[对应前件](shared-premises.json)。[原目标和当前workspace](predecessor-current-evidence.json)逐字比对，外部17任务[在线回读](external-chain-current-evidence.json)均当前有效；S结论仍有#243的j/h/R/CT和CT的P02依赖。**这是六份条件命题的明确外部组合，不是单份无前提重放全部历史。** [范围索引](formal-index.json)、[数学导读](math-guide.md)、[严格自审](self-audit.md)、[定向来源](literature-and-scope.md)保留解释和开放义务。

勘误：原显式常数稿§4的“两个范数均≥γ²mS/2”应为“两个平方范数”。历史稿与FREEZE不覆盖，原形式目标一直采用正确的平方。

各模块目录包含实际proof-body、Candidate/FrozenBase、Formal回读和五段日志。完整receipt/verification-result本地逐页重组并核验，公开哈希索引保留指针；完整依赖图未下载，未重验全部mathlib或抽取最小依赖。`python verify-export.py --output verification.json`只检查离线字节、范围和接口，不执行Lean或刷新current；`python independent-audit.py`可用已有SymPy独立复算。

18精确式、10具体错误对照和512有限场景通过，含ε=2⁻⁴⁰、两个σ、S=1和边界logK=3S；标量表不声称来自共同物理见证或代替普遍证明。[实际执行史](execution-history.json)保留7 Explore（首项失败）、6 Formal、11准备（5失败/6成功），全部源、日志、真实度量及资源/编写失败。完成阶段user CPU 609.045924秒、charged CPU 609.045924秒，未知测量[]，模型tokens/父进程CPU为null。SDK、编译器、CPU/心跳/源/导入/隔离限额保持，无宿主Lean，未重置累计用量。

下一项补齐实际笛卡尔Schwartz见证/Ω支撑和同记录反射、平移，再分别接三个指定minimax。全Schwartz P02、完整记录/minimax/整篇及NS认证仍未完成；未声明abs+PiQ下界。原静态/固定ε非统一能量、旧NS127/Gaussian政策与修复史、并发Ξ #198/#199/#204和Pc原门保持，新支付0、生产五根和消费者未结。不宣称原创性确认或独立同行评审。
