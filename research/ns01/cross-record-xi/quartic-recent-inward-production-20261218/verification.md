# 核验与边界

2026-12-18，基准 9cc69f5002d48438924fa9b9245ad5e63d1acffb。本轮连续结论、假设、接收定义和未决条件见[主稿](README.md)。对照 [#422 的真实接收对与入口](../quartic-last-reception-overlap-20261218/README.md)、[#421 的原坏壳及预算](../quartic-outward-off-ring-signed-work-20261217/README.md)、[#414 的首次到达与涡量标签](../../paired-production-review-20261214/renewal.md)。

## 解析复核

- 实际取 \(K_b(v)\cap K_b(u)\)。同块与跨块均计算，空档经过真实时间的黏性。超额接收由 #421 原出生门决定，在该步之前用全部原接收确定出生资格。
- 积分因子在 \(X_n>0\) 的各个时间分支上解标量平衡。新分支的左端 \(X_n=0\)，其时间以前的继承项为零。\(b_zE_n\) 在未来的总积分至多一，因而可先对生产的两个符号分别换序。重复接收的全部权重仍在原来的二重积分中。
- 式 (2) 使用物理三维测度的 \(H^1\to L^6\)。时间平均的幂次为 \(d^{5/3}/(\int A_n)^{2/3}\)。式 (3) 的平均入口覆盖所有此前的净效应，支撑在 \(2d\) 内的生产取带符号积分。\(M_n=0\)、没有共同出生、部分末块以及早期超出 \(a\) 的平均窗口各有相应的零值或固定紧前缀处理。
- 在式 (9) 估计实际反传与涡量漂移时，小 \(Dj\) 用终端 \(L^3\) 收缩，大 \(Dj\) 用与终端相距至少 \(D/4\) 的 \(L^2,L^\infty\) 平滑。式 (11) 的净生产与同一高幅标签的能量平衡一致。新的涡量可以来自此前已存在的高旋流。同一场产生两个接收时，各自的必要下界可能重叠。
- 式 (6) 的指数小量约束每对接收的旧梯度贡献。把它乘接收权重、求和并除以 \(D_T^2\) 后才用于 #421 的上界余项。全净功的严格斜率仍需要其余出生分支和接收分支的原有符号估计。

一个标量例能说明未排除的行为。取 \(0\le t<1\) 上 \(X=1-t,\ Z^z=1,\ Z^r=p=0\)。即使没有新生产，两个不交时段 \(K=(0,1/4)\cup(1/2,3/4)\) 仍能各耗去 \(1/4\)。式 (1) 给总计 \(X(0)H_K(0)=1/2\)。它说明同一存量可以跨越多个接收，未将标量记录实现为一条 NS 轨迹。

## 形式命题与精确复算

在 Lean 4.36.0、mathlib 提交 fc4f59e577feb1a4956671bc04ac18aaaf8cd842 下，[MarkedDissipation.lean](MarkedDissipation.lean) 由 \(\texttt{lake env lean MarkedDissipation.lean}\) 编译，退出码为零。dissipation_integral 对连续实系数和任意三个端点证明总耗散的积分因子公式。marked_dissipation_le 允许可积的任意标记份额，在有序端点间只需逐点受总率控制，就给等待后的剩余上界。两条命题的实际公理均为 propext、Classical.choice、Quot.sound。由实际截断能量构造的局部可积率、跨零点、Sobolev 估计、涡量标签和原余项的接续属于主稿的解析证明。

用 Python 3.9.13 执行 [check.py](check.py)，输出如下。

~~~text
marked intervals: 256 cases, 40 zero reads, 118 negative recent production, 140 with a pre-record contribution
support clock: 192 exact inequalities, 12 equalities
~~~

在每个正分支取 \(X(t)=(14-t)Y(t)\)、\(b=1/(14-t)\) 和分片的轴向份额。直接积分轴向耗散，再独立计算单入口公式、均匀入口的旧份额、折线时间权重的净生产。被积函数逐段至多三次，复算用有理端点和精确 Simpson 积分。算例包括互斥或不连续的坏壳、报告在半块中结束、净生产为负、消失后重新生成。另一组以分片常数超水平体积核对式 (2) 的时间 Hölder 幂次。次数仅计相应解析恒等式的有限检查。

| 文件 | SHA-256 |
| --- | --- |
| MarkedDissipation.lean | 93c3d43828e10f0a5b735bd0827f6ca85eadafc5d75c1bb523d4eafc6de2a3e9 |
| check.py | c77676a4c1253764d95fcea8bfc5069356a884c1b72a68201e5ec3ca20712ac6 |

BRK 在线研究状态、契约、前沿、研究轨迹及 Lean 能力多次返回 “Session terminated”，本轮没有取得 M5 回执。连续流体估计已作会话内解析复核，待外部独立核验。本轮给出同父解上可检验的普遍不等式，未使用一条指定的候选奇异轨迹做数值测量。
