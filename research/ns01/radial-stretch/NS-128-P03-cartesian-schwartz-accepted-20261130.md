# NS-128 / P03：原标量、子午速度与物理 Ω 的三维 Schwartz 实例

日期：2026-11-30（Asia/Shanghai）。整合基准 `48c55843f2c1ae4cdad1bba2567ff54f45fbf1ad`。本轮是原静态构造的一个有限形式步骤；保留并发 Ξ、CloudLab 和原论文所有历史材料。

Formal `lean_68d68355494045559dab5947db19902a`：**verified-lemma / current=true**，五阶段 exit0，acceptance_committed=true；实际公理仅 `propext`、`Classical.choice`、`Quot.sound`。工作区 `ws_7b7452128aeb4d669f40898c2a650ec8`，revision `bcf72be06753dcf03c885f8cd3c9287867ac98ce02b7642f939cdd965914169a`，target digest `f8a0de8e4701b4495aa7d9de9f770e43a5ca49869877cfe22e12168d738b0bb4`。

[实际 Candidate](lean/NS128-cartesian-schwartz-20261130/Candidate.lean) SHA-256 `07feeb7819ea2d6b4d5ab21e2f4a16c4041b7613fbf9ecf8fa8bf7415c714a56`；[实际 FrozenBase](lean/NS128-cartesian-schwartz-20261130/FrozenBase.lean) SHA-256 `30e6456b6bac2c7e454553608519802b82a18ffc8f26a9e8de53f5005222e497`。正式任务 wall 115.272秒、user CPU 80.727244秒；仅计该次 Formal，探索另列，parent CPU 与模型 token 成本未知。

[正式回读](lean/NS128-cartesian-schwartz-20261130/formal-readback.json)、[阶段与工件回读](lean/NS128-cartesian-schwartz-20261130/attempts-readback.json)、[全字节核对](lean/NS128-cartesian-schwartz-20261130/artifact-hash-checks.json)、[源码身份](lean/NS128-cartesian-schwartz-20261130/source-identity-checks.json)、[独立环境检查](lean/NS128-cartesian-schwartz-20261130/independent-environment-audit.log)、[可信内核重放](lean/NS128-cartesian-schwartz-20261130/trusted-artifact-kernel-recheck.log) 保存实际证据。Lean 4.36.0，mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`；沿用可信冻结 imports，不宣称重新核查全部 mathlib。


## 精确结论

取原 q(s,z)=Re exp((s+iz)²)，原 Y(r,z)=(2/π)∫₀^π sin²θ q(r cosθ,z)dθ，R(a,b)=√(a²+b²)，L5=∂rr+(3/r)∂r+∂zz。对**每一个**原实 C∞ 偶 cutoff ρ，保持 abs(r)≤1 时 ρ=1、2≤abs(r) 时 ρ=0；没有添加单调、非负或任何统一导数界。

令 y=ρY、yc(a,b,z)=y(R,z)。新冻结目标同时构造三个实际 SchwartzMap，分别逐点等于：

- 原 yc；
- 原子午速度 b=(−a y_z(R,z),−b y_z(R,z),2y(R,z)+R y_r(R,z))；
- 原物理 Ωc：R>0 时取 −L5y(R,z)，轴上明确取0。

这里是全空间 ((ℝ×ℝ)×ℝ)，包括物理轴；使用乘积最大范数。SchwartzMap 的实际定义要求每个 k,n 的完整 Fréchet 导数空间权重有界，**不是逐轴切片结论**。常数依赖截断及阶数，未给所有 cutoff 或 ε 族的一致能量预算。

## 可独立审阅的证明路线

1. 从复指数的真实导数递推得到显式辅助 K，再证明圆盘平均 M 的三个真实坐标导数和 Gaussian 值界。重新证明原 YC=M000，包括轴。冻结目标仍保留原 D/G 定义；内部 K/M 只服务本结论，不冒称新的 D/G 全恒等式验收。原 [全阶角积分证书](NS-128-P03-angular-allorders-accepted-20261130.md) 单独保留。
2. 以三个固定投影的连续线性映射分解真实 Fréchet 导数，归纳得到任意阶算子范数预算。使用真实 Fréchet Leibniz 估计、横向紧支撑导数界和支撑包含，构造 yc 的全三维 SchwartzMap。
3. 在 Schwartz 空间内取实际偏导、乘坐标和有限向量组装。全点 Euler 恒等式匹配原 b3；R=0 分支由 a=b=0 支付，未除零。
4. 重新证明原 L5Y=0（r>0）和 cutoff 乘积公式。令 ar=−(ρ''+3ρ'/r)、cr=−2ρ'/r，则 Ω=ar·Y+cr·(R Y_r)。ρ'/r 在内核邻域恒为零，两个径向系数在轴附近及外部截断区恒零；其光滑径向提升、同一乘积引理和 Euler 恒等式构造 W，并逐点匹配 Ωc 的轴值0。

[严格自审](lean/NS128-cartesian-schwartz-20261130/self-audit.md)、[定义身份](lean/NS128-cartesian-schwartz-20261130/definition-identity.json)、[另写精确代数复核](lean/NS128-cartesian-schwartz-20261130/independent-cartesian-audit.json) 及其 [源码](lean/NS128-cartesian-schwartz-20261130/independent-cartesian-audit.py) 列出符号、轴正则、空间权重、归一化和实际修正。25项辅助检查全部精确通过；它们不代替实际内核检查。[有针对性的标准来源对照](lean/NS128-cartesian-schwartz-20261130/literature-check.md) 核对固定 mathlib 的 Schwartz 定义、导数闭包、Leibniz 估计等，不构成原创性调查。

## 探索与资源

本轮实际 Explore 34次，其中资源失败 13次；已知计费 user CPU 合计 1123.816671秒，wall 合计 1270.454秒。

完整历史和原失败工件指纹见 [实际历史](lean/NS128-cartesian-schwartz-20261130/history-readback.json)。语法、类型、缩进、符号线性组合、接口及资源失败均保留。诊断检查点只提交 Explore，未提交 Formal。没有修改冻结数学 term、前件、SDK、import 上限、验证政策、心跳或单次资源限额；没有在宿主执行候选 Lean。源码排版压缩与辅助引理只用于保持原限额。

## 未结边界与下一步

这项证书补齐原 yc、子午 b 与物理 Ωc 的整体三维 SchwartzMap 层。既有 [全空间 div/curl 证书](NS-128-P03-global-divcurl-axis-accepted-20261130.md)、[原 Ω_z 物理平方积分证书](NS-128-P03-physical-L2-accepted-20261130.md) 及原 [Schwartz 解析闭合](NS-128-P03-schwartz-decay-20261130.md) 均保留原样；新回执不回填旧文件的历史状态。

下一有限项是把原构造的五项实际残差接入同一对象，之后再组合两个独立平方范数渐近和完整 T。完整 NS-128/129、整篇论文 Lean 化、生产周期消费者绑定及五项核心债务仍未完成。原三个 minimax 结论、全部 η/ε 量词、同记录反射/平移、静态范畴与非统一能量边界不变；NS-127 旧形式证书和早期 Gaussian 阻塞及后续局部修复分别保留。

这是同一会话的严格自审、辅助精确复算与 BRK 实际范围内的形式验收；**不是独立同行评审、原创性确认或完整 NS 认证**。[当前研究边界回读](lean/NS128-cartesian-schwartz-20261130/research-boundary-readback.json) 保留五根未结与消费者未绑定的实际状态。
