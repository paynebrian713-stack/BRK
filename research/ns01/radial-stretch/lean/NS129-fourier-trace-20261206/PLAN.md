# 实际 Fourier/Plancherel 截面预算桥

2026-12-06（Asia/Shanghai）。来源main 91fe7b0953eb70a7f18e0343bff36d70a6e6d6a7（#282）；唯一NS-01，分支math/ns129-fourier-trace-20261206。已读最新README/AGENTS/STATUS、原P02轴端复核与#282完整C目标/源码、65个同head开放PR的全部文件名。原C current=true。BRK head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9、契约/生产消费者不变。

本轮精确有限任务分两项：F对任意实际一维复Schwartz函数证明真实Fourier、实际deriv的2pi i xi乘子、加权频谱L2与Plancherel积分/真实范数；B把完整F与#282完整C结论作为显式前件，在同一U/H实际轴向Schwartz行、实际Fourier径向Schwartz剖面、轴导数0、仅r>0的物理算子识别、实际源H的原mu下L2输入和联合可测性下，证明源H的部分Fourier实际乘积L2等距及所有r>=0的实际U_z截面sqrt3/原sqrt2界。

mathlib原生Fourier为exp(-2pi i xi z)，原频率核取k=2pi xi。轴向测度d xi，径向r dr，物理r dr dz，不额外加2pi；与原稿单位化角频率变换通过k=2pi xi及幅度1/sqrt(2pi)对应。整个B的几何/正则/算子输入是独立明确接口，未从原三维速度类支付；不是把新假设加入原全类定理。输出U_z截面预算、谱H可积性与等距不作为前件。算子识别只要求r>0，避免把除零总定义误当轴的经典L极限。

B按完整实际证书输出作条件组合，不冒称同一目标无前提重放所有旧证明；F独立闭合。成功标准：新冻结目标真实五阶段Formal/current，原C/F接口逐字与实际目标对应，源/五段日志/完整回执哈希与所有失败/真实成本，独立符号和积分/具体错误对照及规范化核对，独立分支PR合入和合并SHA回读。实际源/目标/导入/每进程限额与SDK不改，无宿主Lean。

原U的全类Cartesian/Schwartz/轴正则、这些Fourier接口及H=Omega_z的输入识别，W全类FTC/对数预算、原上界/三类minimax的完整形式组合仍开放。原解析闭合候选地位不变，eps/K/eta、两独立平方范数、三消费者/同记录、静态非统一能量、NS127/Gaussian历史、并发Xi/Pc及有符号功原门保持，新支付0、五根生产消费者未结。不宣称整篇Lean/NS、原创性或外部同行评议。
