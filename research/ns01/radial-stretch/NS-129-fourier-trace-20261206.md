# NS-129：实际 Fourier 与条件截面连接

2026-12-06，来源main `91fe7b0953eb70a7f18e0343bff36d70a6e6d6a7`、整合基准 `91fe7b0953eb70a7f18e0343bff36d70a6e6d6a7`。[审阅包](lean/NS129-fourier-trace-20261206/README.md)接#282。

F `lean_6d78d4df9da84fd39963960331539fba` 闭合证明任意实际复Schwartz f的2pi i xi导数乘子、频率乘积可积及真实Plancherel积分/范数。B `lean_c7f2275de5494d18bad5b7f2a11ab8ad` 以完整F/旧C及明确的同一U/H实际Fourier/径向正则/轴/源L²接口为前件，证明实际mu=r dr dz的源部分Fourier等距和每个r≥0的真实U_z截面sqrt3/原sqrt2预算。原频率k=2pi xi，仅r>0识别物理算子，轴以a.e.范数连接处理。输出可积/预算未预设，零负频率保留。均五阶段Formal/current，实际标准三公理；旧C源/目标/current逐字核对，B非同一源无前提整链。

39精确式/15具体错误对照/4剖面通过，28数值点另列。初版自由重标的消费者对照已改成真实U/U_z函数比较，旧版保留。5 Explore/2 Formal/2准备共9次attempt及3次失败源/日志、266.652301秒完成user CPU保留，限额不改。

下一项从一般联合Schwartz U支付这组接口；原三维U/H=Omega_z、W全类预算及原P02/上界/minimax完整形式组合仍开放，原解析闭合候选地位不变。原eps/K/eta、两平方范数、三消费者/同记录、静态非统一能量、NS127/Gaussian及Xi/Pc原门保持。新支付0、五根消费者未结；不宣称整篇Lean/NS、原创性、sqrt3最优或外部同行评议。
