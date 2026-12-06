# NS-129 一般联合 Schwartz 的实际部分 Fourier 接口

2026-12-06（Asia/Shanghai）。唯一主任务 NS-01，来源 main `5b5cabe8387d95d3694c06411a8bccbf7fd2f201`（#285）；工作目录 outputs/ns129-joint-fourier-20261206，独立分支 math/ns129-joint-fourier-20261206。已刷新 README/AGENTS/STATUS/工作流、原稿轴端复核及 #285 全部直接目标/源码；67 个开放 PR 的 head 与上一轮逐一相同，已恢复其全部文件名缓存。BRK 原 head/契约及五根生产消费者不变。

精确有限任务：J 对任意实际 U∈S(R²;C)，构造真正的轴向 Schwartz 行 rows(r) 和径向频率 Schwartz 截面 q(xi)，q 等于同一 U 的实际轴向 Fourier；证明真实一、二阶径向 deriv 逐次移入积分；若实际 U_r(0,z)=0，证明 q_xi'(0)=0。Schwartz 本身不保证轴导数0，不添 Gaussian、有限秩或可分离前件。O 从同一个 J 构造 rows/q 后识别实际源行 H=U_rr+3U_r/r+U_zz 的部分 Fourier 正半轴算子；若重放 J 则明确保留实际源码，否则必须保留整个 J 为前件，不用 task ID 冒充 Lean 引用。

方法：D 为实际 r 方向 Schwartz 导数。对任意 k 和每个 D^n U，联合 Schwartz 半范数给出 C 使 |r|^k |D^n U(r,z)|≤C w(z)，w 是实际可积的 (1+|z|)^(-N)，N 由 Lebesgue 的 temperate-growth 证明选出。由此支付全部移入积分的可测/可积/局部支配，再支付任意阶径向导数及所有径向衰减。原生核 exp(-2pi i xi z)，k=2pi xi；物理测度 r dr dz 无额外2pi；零和负频率保留。

成功标准为实际冻结目标的五阶段 Formal/current、源/日志/回执与所有失败/实际成本完整保留，独立一般耦合 Gaussian 多项式复算及具体错误对照、必要一手文献对照，独立分支 PR 合入与不可变提交回读。每进程/源码/导入/心跳/SDK限额不改，无宿主 Lean。工具参数无效读取如实记录，不算数学反例或 Lean attempt；所有实际 attempt 计费保持原样。

本轮不是从原三维物理速度类导出 U∈S(R²)，也未支付源 H 在 r=0 的经典延拓、物理源的联合可测/L² 和原 H=Omega_z 的全部接口。#285 F/C/B 条件链及原 P02、W 全类 FTC/对数预算、原全类上界/三 minimax 完整形式组合仍须明确保留。原解析闭合候选地位不变，eps/K/eta、两独立平方范数、三消费者/同记录、静态及固定eps非统一能量、NS127/Gaussian历史、并发 Xi/Pc 与有符号功原门保持，新支付0。不宣称整篇 Lean/NS、原创性、最优性或外部同行评议。
