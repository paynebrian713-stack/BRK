# 原角平均 Gaussian U 的实际导数输入

2026-12-05（UTC+8），接续[#231物理范数桥](https://github.com/paynebrian713-stack/BRK/pull/231)，科学基准4e9f2608225323f842724a9ff315cae4e7ad37a5。Formal `lean_0ee56c62c32f457aaffb388f06fdcd28` 导出时verified-lemma/current=true，五阶段exit0，实际公理仅Classical.choice、Quot.sound、propext。

[精确目标](target.json)直接使用原qker(s,z)=Re exp((s+iz)²)、原sin²角平均Y=(2/π)∫₀^πsin²θ qker(r cosθ,z)dθ，以及全部原允许的实C∞偶ρ（|r|≤1为1，|r|≥2为0）。令y=ρY、U=−y_z，p=U_r、q=U_z，pr/pz/qr/qz均为实际deriv，Ω(r,z)在r=0取0、其余为−L5y。没有以可分离Gaussian代替Y，没有假设U/jet的正则、相容、轴迹、支撑或连接结论。

**本轮正式支付：U及六jet的二维C∞，四实际偏导存在，pz=qr，p(0,z)=0，r≥2包括端点时六jet全为0，以及仅r>0上的L5U=∂zΩ。** 原内外截断半径、符号与ρ全称量词保持。标准参数积分、坐标链式法则和Hessian对称性在同一证明中完成，旧task ID不是公理。

轴的范围经过专门自审：直接把3/0解释为0所得的L5，不等于经典正则轴值。原角矩给解析值L5U(0,1)=−3/e，而Ω轴上置零使Ω_z(0,1)=0。因此不能把当前联结扩大到r≥0。该轴数值是内部解析与精确有限复算，本目标没有将其作为形式输出；原r dr dz范数的轴点零测与P02的正轴边界迹分别处理。

**非负轴向W∈L²统一包络仍开放。** 本轮没有重放#231物理范数桥；原U至完整P02、原O/J_z预算及实际C_T/S0的同一形式组合尚未完成。二维C∞不是整套Cartesian径向提升、完整记录/minimax或NS轨道认证。

[数学导读](math-guide.md)、[自审](self-audit.md)、[定向官方来源](literature-and-scope.md)、[提交体](proof-body.txt)、[生成源](Candidate.lean)、[冻结源](FrozenBase.lean)、[正式回读](formal-readback.json)、[索引](formal-index.json)和[字节核对](artifact-hash-checks.json)可独立审阅。完整receipt已在本地逐页重组核验；未下载完整依赖图，未重验全部mathlib。离线 `python verify-export.py --output verification.json` 只检查导出完整性和范围；复用前须在线刷新current。

46项精确式与5个错误负例通过，覆盖原核、三阶以内偏导、角矩、原负号、轴差异及截断导数。局部代数错误负例不是满足全部原ρ条件的全局反例。[执行史](execution-history.json)保留11次Explore、1次Formal、2次准备，以及所有实际失败源和日志。诊断前缀主动停止，不是证书；资源受限不是数学反例。只补6→7可信导入以取得实三角光滑性，两个工作区的数学term逐字相同；全部SDK/验证器/实际限额未改，无宿主Lean执行。完成阶段用户CPU 520.500899秒，账本charged CPU 520.500899秒，未知测量[]；模型tokens/父进程CPU为null，缓存建设和监督进程开销不在该测量中。

下一有限项：原角平均核至三阶偏导在|s|≤2上的统一多项式Gaussian界，结合ρ及其一、二阶导数的紧区间界，构造非负W∈L²，再送入#231并沿r>0连接Ω_z。保留原三类minimax、全部量词/常数、静态/固定ε非统一能量、旧NS-127/Gaussian政策与修复史、并发Ξ #198/#199/#204和Pc原门；新增Pc支付零，五生产根/消费者仍未结。不宣称独立同行评审、原创性确认或整篇Lean。
