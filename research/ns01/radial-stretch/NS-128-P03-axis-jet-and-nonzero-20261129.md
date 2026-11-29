# NS-128 / P03：实际截断场的轴端导数与非零性连接

2026-11-29 启动，2026-11-30 归档（Asia/Shanghai；任务与回执保留原编号）。起始 main：214d5c66577c2d398f5827839b1db17dffb4d96b。接续[R_* 的固定 Gaussian 预算](NS-128-Rstar-gaussian-budget-accepted-20261129.md)，逐字保留[论文 v0.2](manuscript-v0.2-20261129.md) §2 的 q、Y、H、ρ、y。本文区分实际轴端子命题、cutoff 极小点引理与完整 Ω_z 非零性解析证明的证据层级。

本轮两份有限目标均已实际获得 Linux 当前证书；完整 Ω_z 非零性另给内部解析证明，尚未组合为一个形式证书。

## 实际角平均与原 cutoff 前件

\[
q(s,z)=\operatorname{Re}e^{(s+iz)^2},\qquad
Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)\,d\theta,
\quad H(z)=(2-4z^2)e^{-z^2}.
\]
截断 y(r,z)=ρ(r)Y(r,z)，对任意满足原条件的实偶 C∞ 函数 ρ：ρ=1 于 |r|≤1，ρ=0 于 |r|≥2。没有加入 ρ 非负、单调或解析性条件。形式目标把光滑阶写成 N=↑(⊤:ℕ∞):WithTop ℕ∞，即 C∞；外层 ⊤ 对应解析阶 ω，不能混用，否则会排除原紧支撑 cutoff。

在有符号的整个 (r,z)∈ℝ² 上，Y、y 联合 C∞，且分别关于 r、z 偶。另有 y(r,z)=0（|r|≥2）。这里的二维有符号半径光滑不是已经验收的三维／五维笛卡尔径向提升定理；后者仍需绑定原解析偶幂展开。

## 轴值、符号与可去奇性

对每个实 z，实际目标给出
\[
y(0,z)=Y(0,z)=A(z)=e^{-z^2},\qquad
y_z(0,z)=-2ze^{-z^2},\qquad y_{zz}(0,z)=-H(z),
\]
\[
y_r(0,z)=Y_r(0,z)=0,\qquad
y_{rr}(0,z)=Y_{rr}(0,z)=H(z)/4,
\]
\[
\lim_{r\to0,\ r\ne0}\frac{y_r(r,z)}r=H(z)/4,\qquad
y_{zz}(0,z)+4y_{rr}(0,z)=0.\tag{1}
\]
最后一个等式对应 L₅ 的规范径向延拓：y_rr+3 lim(y_r/r)+y_zz。未在 r=0 使用 Lean 实数除零的默认值。诊断点 z=0 时 H=2，正确系数为 y_rr=1/2、y_zz=−2；若把 3y_r/r 在 r=0 直接置零，会错误得到 −3/2。原解析稿采用的是光滑延拓，并未发现需要修改原轴展开的符号或系数。

实际推导使用
\[
\frac2\pi\int_0^\pi\sin^2\theta\,d\theta=1,\qquad
\frac2\pi\int_0^\pi\sin^2\theta\cos^2\theta\,d\theta=\frac14,
\]
q_s(0,z)=0、q_ss(0,z)=H(z)。因此 Y=A+r²H/8+⋯，二次项系数与二阶导数相差 2!。有限角区间求导的合法性通过实际联合光滑性取得，没有假设待证的导数交换。ρ 在轴邻域恒为1，实际函数的局部相等关系及其导数将以上结论传给 y；没有用抽象 Taylor 余项替代实际构造。

目标还给 y_z(0,1)=−2e^(−1)≠0。这只证明该实际导数非零，不能直接写成 Ω_z 非零。

## cutoff 负极小点与实际 Ω 的非零性

另一个封闭目标对更一般的任意实 C² 函数 ρ，假设 ρ(0)=1 且 r≥2 时 ρ(r)=0，证明存在 r_*∈(0,3)，满足
\[
\rho'(r_*)<0,\qquad r_*\rho''(r_*)+3\rho'(r_*)=0.\tag{2}
\]
这是原 C∞ cutoff 的一个适用引理，不改变原场类。证明直接对实际 F(r)=r³ρ′(r) 使用均值定理、紧区间极小值及 Fermat 定理；没有把这些结论或 (2) 当作前件，也不要求 ρ 单调。

[完整非零性解析说明](NS-128-P03-annulus-nonzero-analytic-20261129.md) 将 (2) 连接到原场：先由实际角分部积分得 L₅Y=0（r>0），再由 Yr(r,0)>0 得 Ω(r_*,0)=−2ρ′(r_*)Yr(r_*,0)>0。Gaussian 衰减和一维均值定理给另一个实际点 Ω_z(r_*,z_*)<0，连续性与原 r dr dz 测度给 0<‖Ω_z‖²<∞。该全链是内部解析证明；(2) 的形式证书不能自动升级为实际 Ω／curl／物理范数的组合形式认证。

## 当前平台与证据边界

CloudLab/Linux 已接管生产服务；本轮使用恢复后的云端 BRK 插件，全部候选仅在 Linux 隔离容器执行，无普通宿主 Lean 回退。数学验收指纹为 `59d26762d47874d37361928f7ffd61ba7753fa1138efa104a34abdada76d4256`，与 Windows 旧指纹不同。

旧 R_* 任务 lean_da890a6fedc14cbcae7dd254b32c3229 当前为 historical-verified-lemma/current=false；迁移另已产生同源码、同目标和同修订的新 Linux 任务 lean_a1da57661c0647d081862857da8e6355，本轮实际回读 verified-lemma/current=true。因此不需要重复 R_* 证明，也没有把旧回执改写成 Linux 当前证据。详见[迁移记录](../../brk/cloudlab-linux-20261129/README.md)。本项未修改运行时、SDK、隔离限额或验收策略。

## 两份当前独立证书

| 精确范围 | Formal 任务 | 状态 / current | wall 秒 | user CPU 秒 |
| --- | --- | --- | --- | --- |
| 实际轴端目标 | `lean_f84b1855b0a7402f9c0ec6bec7ec04ee` | verified-lemma / true | 110.882 | 76.971684 |
| cutoff 负极小点目标 | `lean_75db412939484a1c85479c631d39be9d` | verified-lemma / true | 50.599 | 21.135796 |

- 工作区 `ws_fd0cb153786348df9a04ae5b944baf5b`；revision `fd8d1bfad7c62c211fa72b7dff33d09035cded6104070dc758b8a3eb7b4786a0`；target digest `b216dd3416c7a56c45ab1446555b3d748308a0b2177a050752a14bfe85e13100`；attempt `attempt_a136de1574414559969e541f17bf81c5`。实际公理依赖为 `Classical.choice`, `Quot.sound`, `propext`，无 sorryAx；五阶段 exit 0，acceptance_committed=true。
- [实际源码](lean/NS128-P03-axis-jet-20261129/Candidate.lean) SHA-256 `4f24ad193d503509a3415cd3df1dd31d499869e8ffb7efe48ec6d504ab16d471`；[冻结目标](lean/NS128-P03-axis-jet-20261129/FrozenBase.lean) SHA-256 `2c993b1fa6c441eb64a2a5f75caebcc37a85c51332f2437a395c4259a996868f`；[正式回读](lean/NS128-P03-axis-jet-20261129/formal-readback.json)、[完整字节核对](lean/NS128-P03-axis-jet-20261129/artifact-hash-checks.json)及[重放日志](lean/NS128-P03-axis-jet-20261129/trusted-artifact-kernel-recheck.log)保留精确身份与范围。

- 工作区 `ws_0f3682d570b94abb92739bcab3811e54`；revision `8faa9d25b97358112ed15b34d787af6d396d630a4bc6b39ee00d79f9318aa94d`；target digest `d3b476e3b536e0f5c6e28b80ea3a47b7be3a08744b5fc3aacd7e90c7bc1c3032`；attempt `attempt_83cb41ddfd71457fb418af63ad2fb6a8`。实际公理依赖为 `Classical.choice`, `Quot.sound`, `propext`，无 sorryAx；五阶段 exit 0，acceptance_committed=true。
- [实际源码](lean/NS128-cutoff-critical-20261129/Candidate.lean) SHA-256 `968a7d26eda0b579b8e71fbf90538fb4a79e8c7ab7994310f797ee3734fe973c`；[冻结目标](lean/NS128-cutoff-critical-20261129/FrozenBase.lean) SHA-256 `ad370d0defe639331d9c30c58728d92a6b8d3838eaf9a8d9ff4679780389d9f5`；[正式回读](lean/NS128-cutoff-critical-20261129/formal-readback.json)、[完整字节核对](lean/NS128-cutoff-critical-20261129/artifact-hash-checks.json)及[重放日志](lean/NS128-cutoff-critical-20261129/trusted-artifact-kernel-recheck.log)保留精确身份与范围。

上表是两次正式任务的测量值，不代表全部研发成本；探索／诊断另见历史摘录，parent CPU 与模型 token 成本未知。摘录删除 OS 身份和路径细节，不冒充原始 receipt 字节。沿用可信固定 imports，没有重新核验全部 mathlib 或声明最小依赖图。


## 自审、修正与剩余义务

轴端目标的前期宽泛复数化简、函数组合的点态写法、未指定积分测度、实数 NormedSpace 实例菱形及局部辅助引理对 let 定义的抽象均触发了真实编译／资源／内核拒绝。通过显式实虚部、具名链式中间函数、volume、实例规范化、提前展开原目标和保持 let 定义的证明结构修正；原目标、C∞ 前件和 H/4 系数未变。诊断检查点刻意停止以定位耗时，均未送 Formal；没有使用 sorry 作为最终证明。cutoff 首次因缺少标量均值定理 import 编译失败，建立同数学 term 的新冻结工作区补齐可信 import；随后用三次乘法求导代替未导入的 pow 接口。所有失败与成本保留于[历史摘录](lean/NS128-P03-axis-jet-20261129/history-readback.json)，不作为数学反例，不放宽限额。

[严格自审](lean/NS128-P03-axis-jet-20261129/self-audit.md)分别核对 C∞ 量词、轴端符号、2! 因子、真实极限、cutoff 适用性及非零性证据层级。[独立系数复算](lean/NS128-P03-axis-jet-20261129/axis-coefficient-check.json)仅为有理数诊断，不替代上述实际函数证明。

原三类 minimax、全部 η/ε 量词、静态对象类、同记录反射／平移、固定 ε 下能量不统一、两个必须独立建立的 mS+O(1) 平方范数，以及 NS-127 历史证书边界均保持。完整 P03 的笛卡尔径向提升、r>0 的 L₅Y=0、curl 身份、Schwartz 衰减与 Ω_z 物理 L² 正性尚未组合形式验收；五项实际残差、完整 T、完整 NS-128/129 和五项生产根义务也未结清。

下一有限形式目标：绑定原实际角积分的 L₅Y=0（r>0）、Yr(r,0)>0 与 (2)，先取得实际 Ω 的环带正点，再连接 Ω_z 的衰减和正范数。不能用 y_z(0,1)≠0 或 R_* 的正预算替代这一连接。

整合基准 main：0af1d7097014b81b4211e2549f4795cec87ce0ef。STATUS 只追加 NS-01 原行，保留并发 Ξ、CloudLab 与所有既有工件。state/contract/frontier 同 head；生产 consumers、payments、verified results 为空，consumer binding 未建立、debt_settlement=false。证据不代表独立同行评审、原创性确认、完整 Lean 或 NS 定理。
