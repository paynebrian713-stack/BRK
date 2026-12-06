# NS-129：轴商经典延拓与实际物理/谱源预算

2026-12-06（Asia/Shanghai）。承接 #288，整合基准 `75a76fe232d24a0857ebb9ceb3f13239e484f378`。完整[数学导读](lean/NS129-axis-source-20261206/math-guide.md)、[自审](lean/NS129-axis-source-20261206/self-audit.md)、[文献对照](lean/NS129-axis-source-20261206/literature-and-scope.md)和[正式证据/执行史](lean/NS129-axis-source-20261206/README.md)。

Q Formal `lean_409680cbe42c4d028daab6d73a0b0eab` 对实际联合复 Schwartz G 且 G(0,z)=0，证明经典商等于真实 Taylor 积分，联合 C∞、轴值 G_r 及全部阶函数值衰减。S Formal `lean_dc98c964e58b4151ae1b57c763c7ef40` 在同一源码完整重放 W/Q，对实际联合复 Schwartz U 且 U_r(0,z)=0，构造同一源 H_P=U_rr+3Q_ax+U_zz 及实际轴向 Schwartz 行。轴值正确为 4U_rr+U_zz，离轴与 #288 原算子一致；实际联合光滑/可测、物理 r dr dz 下 MemLp/平方可积、真实 Fourier 源联合连续/可测/MemLp 和乘积平方积分/范数等距都是输出。原生核 k=2pi xi，不添角向 2pi，不删零负频率。均 current、五阶段 exit0、标准三公理，无 Gaussian/可分离或输出预算前件。

独立复算 46 精确式/13 具体错误对照/4 多项式源/1 耦合剖面通过，27 几何点另列。移动中心例直接说明逐行 Schwartz 和轴条件不足以替代联合物理预算；非 NS/形式反例。25 次实际 attempt 含 3 普通失败、9 前缀诊断、9 资源中止（后两类有交集），完整源/日志及 785.176841 秒已测完成 user CPU 均保留，限额不改。

原三维 U/轴条件/H=Omega_z、同一 U 的 S/O/B 完整形式组合、原 P02/W/全类上界/三 minimax 整链仍待证明。原量词/eta/两平方范数/三消费者/同记录/静态非统一能量、NS127/Gaussian 与 Ξ/Pc 边界保持；并发 #289/#291/#293/#295 的解析已付部分和剩余目标原样保留。本轮新支付 0，不宣称整篇 Lean/NS、原创性、最优性或外部同行评议。
