# NS-129：一般联合 Schwartz 的径向 Fourier 接口

2026-12-06（Asia/Shanghai）。来源#285，整合基准`dcc6e23c972a7514cc74b6d36dd31ac14f09a981`，完整[数学导读](lean/NS129-joint-fourier-20261206/math-guide.md)、[自审](lean/NS129-joint-fourier-20261206/self-audit.md)、[形式索引及源码](lean/NS129-joint-fourier-20261206/README.md)。

J `lean_8c37945106a84899bbb71fa79011285d` 对任意实际复联合Schwartz U闭合构造真实轴向Schwartz行及径向Schwartz Fourier截面，支付真实一二径向导数移入积分；实际U_r(0,z)=0时传递轴导数0。O `lean_385de740b3b24794a6350c599dbf8538` 在同一源码逐字重放完整J，再构造同一U的源Schwartz行及r>0的真实Fourier算子识别。均current/五阶段exit0/实际标准三公理，无Gaussian/可分离或输出预算前件。k=2pi xi，物理r dr dz不添2pi。

轴前件不能从Schwartz独得；O的轴行总定义未当作经典4U_rr+U_zz。源联合可测/乘积MemLp、原三维U联合Schwartz及H=Omega_z仍须支付，#285完整F/C/B原场连接、P02/W/全类上界/minimax完整形式组合仍开放。56精确式/12具体错误对照/5剖面通过，48几何点另列；移动中心反例说明逐行Schwartz不能替代联合一致控制。旧54式版本保留。

6 Explore/2 Formal/2准备共10实际attempt及4失败源/日志，201.322166秒完成user CPU保留，限额不改。并发#287接收前缀估计逐字保留。原量词/eta/两平方范数/三消费者/同记录/静态非统一能量、NS127/Gaussian与Xi/Pc边界不改，新支付0。不宣称整篇Lean/NS、原创性、最优性或外部同行评议。
