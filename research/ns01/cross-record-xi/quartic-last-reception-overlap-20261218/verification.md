# 核验范围

2026-12-18，基准 5bd9a44c760a08fd516fe37d65b9c02ee2d4e3dd。主张、原消费者及全部假设见[连续推导](README.md)。原时间选择取自 [#416](../quartic-chronological-reuse-20261216/README.md)，剩余出生门和原预算取自 [#421](../quartic-outward-off-ring-signed-work-20261217/README.md)。外部方程和判据采用 [Shahmurov v1 §2](https://arxiv.org/html/2610.24142v1#S2) 与 [§6](https://arxiv.org/html/2610.24142v1#S6)。

## 解析核对

- (3) 用原坏壳条件中的 \(Dj_A\) 一支。若接收为零，对余项贡献为零。对 \(n\ge m+2\)，最小年龄是 \(h_m/4-h_m/16\)，所有 \(n\ge p\) 的时长合计至多 \(h_p\)。这给 (5) 的 \(3m/2\) 界和每出生一致性。
- (6) 在同一报告中选接收。若用选出的超额接收重算先前的出生资格，会漏掉原余项。平方后先按两次接收的共同出生时间与较高幅度门积分，这保留同块和跨块两种交叉。
- (9) 先固定早段端点 \(b\)，令完整报告趋于候选终点，再令 \(b\) 趋于终点。证明只依赖原旋流质量尾 \(E_F(b)\) 趋零，允许 \(P_T/S(T)\) 无界，也允许不同时刻采用不同的原报告参数。
- (12) 中的轴端符号可直接由 \(2\int\psi_n\partial_r\psi_n\,dr\,dz=-\int\psi_n(0,z)^2dz\) 检查。读取权重的导数在块起点前后均为 \(-2\alpha p_n\)。首次到达前的 (13) 使用了同父向内应变的时间积分对门槛作折算。\(q_n\) 至 \(l_n\) 的历史另外按原方程计入。

推导已作会话内解析检查，连续 PDE 估计待独立复核。本轮没有指定流体轨迹的数据。标量例只用于检验由有限截止时间推出总额次线性的推论。

## 本地 Lean 与精确有理复算

[OrderedReceipt.lean](OrderedReceipt.lean) 在 Lean 4.36.0、mathlib 提交 fc4f59e577feb1a4956671bc04ac18aaaf8cd842 下用 \(\texttt{lake env lean OrderedReceipt.lean}\) 编译，退出码为零。命题 NS01.ordered_receipt_square 对所有连续实密度和任意三个实端点证明 (10) 中有序二重积分的平方差公式。核验的公理为 propext、Classical.choice 和 Quot.sound。对实际可测接收密度使用的 Tonelli、绝对连续性以及旋流方程仍由主稿证明。

使用 Python 3.9.13 执行 [check.py](check.py) 得到

~~~text
geometry: 612 cases; 60 earlier last reads; 163 strict mask bounds; 272 threshold equalities
weighted balance: 4 exact integrations
original gate, distant times, damped threshold, cubic schedule: OK
~~~

计算使用有理数。612 组情形逐一核对原门的直接累计、最后期限、有序对展开与去掉时间壳后的上界，含部分末块及稀疏接收。分段常密度的同一时间格内保留两倍三角积分。另用四组区间对权重下降项作精确分部积分检查。两个接收的例子中，原门给 \(7/8\)，误用超额子集重开出生门会得到 \(5/8\)。文件 SHA-256 如下。

| 文件 | SHA-256 |
| --- | --- |
| OrderedReceipt.lean | 03546c5aea9b870bf4af43411c2e2e3de56b7cf943d1ca71b979619f5b060e62 |
| check.py | c33f76b90ff191642948277b09cd3f6f0838b832d901297615676b0d51943778 |

BRK 在线研究状态、契约、前沿和 Lean 能力接口返回 “Session terminated”，未取得本轮 M5 回执。仓库交接、本地 Lean 命题和连续分析各按上述范围使用。流体目标依然需要在同父解上控制 (7) 或 (12)，并完成原报告上其余压缩的严格斜率检验。
