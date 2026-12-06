# NS-129：一般联合 Schwartz 的实际部分 Fourier 接口

2026-12-06（Asia/Shanghai）。来源 main `5b5cabe8387d95d3694c06411a8bccbf7fd2f201`（#285），整合基准 `dcc6e23c972a7514cc74b6d36dd31ac14f09a981`（并发#287）。

| 模块 | Formal任务 | 精确范围 |
| --- | --- | --- |
| [J](J/target.json) | `lean_8c37945106a84899bbb71fa79011285d` | 任意实际联合复Schwartz U，构造真实轴向行/径向Schwartz频率截面、一二径向导数移入实际Fourier积分；在实际U_r(0,z)=0条件下传递q'_xi(0)=0 |
| [O](O/target.json) | `lean_385de740b3b24794a6350c599dbf8538` | 同一源码逐字重放完整J，构造同一U的真实源Schwartz行，证明r>0的U_rr+3U_r/r+U_zz对应q''+3q'/r-(2pi xi)^2q |

两项均闭合证明，没有Gaussian/可分离或待证输出前件，实际五阶段exit0、verified-lemma/current=true、标准三公理。J的轴输出有明确原U轴前件，联合Schwartz本身不推出它。O只在r>0识别物理算子；总除法给出的轴行值尚未变成经典4U_rr+U_zz延拓。

[数学导读](math-guide.md)、[自审](self-audit.md)、[文献对照](literature-and-scope.md)、[形式索引](formal-index.json)和[执行史](execution-history.json)给出实际边界。实际q来自原生exp(-2pi i xi z)变换，接旧核k=2pi xi；物理r dr dz无额外2pi，保留零负频率。

独立脚本56精确式/12具体错误对照/5组含耦合剖面通过，48几何点单列；逐行Schwartz不足以保证径向导数快速衰减的移动中心反例已直接核对实际q导数范数。旧54式版本保留，新增两式加强实际函数对应。非一般证明、NS反例或外部同行评议。

全部6 Explore/2 Formal/2准备，共10次实际attempt，含4次失败源及完整日志；完成阶段user CPU/charged CPU为201.322166/201.322166秒，未知测量[]，模型tokens/父CPU未测为null。限额/SDK/累计用量不改，无宿主Lean；两项完整receipt/result本地逐页哈希核验，公开保留哈希指针，完整依赖图未下载。`python verify-export.py --output verification.json`只做离线核对；已有SymPy可运行`python independent-audit.py --output rerun.json`复算。

下一有限任务：处理实际轴商的经典延拓和源的联合可测/加权L²，再接原三维U及H=Omega_z。原U联合Schwartz识别、#285完整F/C/B链的原场接口、W全类FTC/对数预算、原P02/全类上界/三minimax完整形式组合仍开放。原解析闭合候选地位及eps/K/eta、两独立平方范数、三消费者/同记录、静态非统一能量、NS127/Gaussian历史和Xi/Pc原门保持；并发#287字节保留。新支付0、五根生产消费者未结，不宣称整篇Lean/NS、原创性、最优性或外部同行评议。
