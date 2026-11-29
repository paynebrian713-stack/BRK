# NS-128 / P03：实际核二阶余项的预算修复与形式验收

2026-11-29（Asia/Shanghai）。接续 [PR #94 原候选及失败记录](NS-128-P03-kernel-taylor-candidate-20261129.md)、[论文 v0.2](manuscript-v0.2-20261129.md) §2 和 [104/83 混合预算证书](NS-128-gaussian-DV10483-accepted-20261129.md)。原候选和已发布收据保持原样；本文件记录后续实际发生的修复、证明修订和新验收。

**实际结果：原冻结的实际 q 核二阶余项引理正式通过，`verified-lemma/current=true`。该证书覆盖下述完整标量目标；实际角平均场和完整 NS-128/129 组合仍未通过形式验收。**

## 原冻结数学目标

令
\[
q(s,z)=\operatorname{Re}\exp((s+iz)^2),\qquad F(s,z)=\operatorname{iteratedDeriv}_z^2 q(s,z),
\]
\[
H(z)=(2-4z^2)e^{-z^2},\quad
V_*(z)=e^{1/4-z^2}[2+4(1/4+z^2)],
\]
\[
D_*(z)=\tfrac12e^{1/4-z^2}
[12+48(1/4+z^2)+16(1/4+z^2)^2].
\]
目标同时断言
\[
\forall z\in\mathbb R,\quad F(0,z)=-H(z),\qquad \partial_sF(0,z)=0,
\]
以及
\[
\forall s,z\in\mathbb R,\quad |s|\le\tfrac12\ \Longrightarrow\
\begin{cases}
|F(s,z)|\le V_*(z),\\
|\partial_s^2F(s,z)|\le2D_*(z),\\
|F(s,z)-F(0,z)|\le s^2D_*(z).
\end{cases}
\]
两种二阶导数均为实际 `iteratedDeriv 2`；中心一阶导数为实际 `deriv`。量词包含全部正负 z、正负 s 及 s=0；不添加导数公式、偶性、正则性或待证包络作为前件。工作区仍为 `ws_92c809db801f4771bde7086356f8d5ec`，目标 digest 仍为 `6c2fae33bfa708a352ebd653cdc965fd4a995135488f69e74cf65d9575f9b9af`。

## 证明修订及数学复核

原导数链保持：对实际复函数 E(w)=exp(w²)，P₁=2wE、P₂=(2+4w²)E、P₃=(12w+8w³)E、P₄=(12+48w²+16w⁴)E。复导数及实参数链式法则给 F=−Re P₂、F_s=−Re P₃、F_ss=−Re P₄。两次 z 求导产生 i²=−1，轴上 P₃ 纯虚，故中心符号与中心导数不变。

在 |s|≤1/2 内，以 ‖s+iz‖²=s²+z² 和 ‖exp((s+iz)²)‖=exp(s²−z²) 支配实际 P₂/P₄，得到 V_* 与 2D_*。沿 t↦st（0≤t≤1）作两次均值比较：G(t)=sF_s(st,z)，|G′(t)|≤2D_*(z)s²，G(0)=0；再以 B(t)=D_*(z)s²t² 比较 R(t)=F(st,z)−F(0,z)。最终常数仍为 D_*，没有损失成 2D_*，也没有把负 s 排除。

执行修订只导出 22 个局部证明为辅助引理，并在最初 q/F/H/V/D 定义后用 `change` 提前展开原目标。`change` 由 Lean 检查定义相等；冻结命题、导入及数学前件均未改变。诊断版加入过进度输出，最终版删除全部输出。没有使用 `sorry`、新增公理或宿主 Lean 编译作为替代。

## 失败、成功与版本边界

命令级修复、45 项测试、实际正反向 Formal 及十一份核心摘要的保护见 [BRK 工程归档](../../brk/command-heartbeats-20261129/README.md)。候选命令的 heartbeat 上限为有限的 2,000,000；原阶段 90 秒 wall / 60 秒 user CPU、8 GiB、原完整 Formal 流程保持。

| 修订／任务 | 实际结果及可作结论 |
| --- | --- |
| 原修订 11；`lean_a28e2e4545d14a81aa5d18586924b2e3` | 真实选项已生效；随后 resource-limit，user CPU 63.375 秒，验证 wall 89.469 秒，未获证书 |
| 修订 12；`e7beee91027e…` | 保存后发现新增辅助引理的缩进问题，在执行前修正；未运行，不计作一次执行失败 |
| 修订 13；`lean_e10d0decc7e843e895bc051e441312cf` | 单独导出辅助引理仍 resource-limit，user CPU 62.046875 秒，wall 81.391 秒 |
| 修订 14；`lean_915ab29fa98e4ba5bd05815b87b6918d` | 定位日志接口写为未定义的 liftIO，实际编译拒绝；这是诊断接口错误，未作为数学失败隐去 |
| 修订 15；`lean_1c2fcbd564704e12b35b32f25056770d` | 提前展开原目标并修正诊断输出后，exploration-compiled；user CPU 27.390625 秒，wall 55.016 秒；编译成功不是证书 |
| 修订 16；`lean_602c077bbed64ddeb04f7322897a51fa` | 删除诊断输出后，exploration-compiled；user CPU 25.546875 秒，wall 40.125 秒 |
| 修订 16；Formal `lean_793c959f74d44ab1a5b4b9561e6062be` | verified-lemma/current=true，五阶段 exit 0；user CPU 50.640625 秒，验证 wall 203.718 秒 |

最终修订为 `9141840e4675cf8aeeca59be3b259a6b13c0a8fbb910315014f3ce1ec8913469`。核心数学验证器仍为 `79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5`；新增编译执行策略为 `032088dc21e9f501cd01ac7aeace52214326169673bb9efa532c78862c1ec082`，两种身份分开披露。

同一生产 head 为 `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`，contract 为 `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`。生产消费者、支付、verified results 仍为空，五根义务仍未单独认证；独立引理验收不改变这些值。旧证书保持各自实际版本边界，不因部署或 Git 合并自动升级。

## 实际独立验收与源码回读

- Formal attempt：`attempt_7ecc16f8ed054856ba6382b2d8d22eab`；`acceptance_committed=true`、`debt_settlement=false`。
- 实际公理依赖为 `Classical.choice`、`Quot.sound`、`propext`。这是实际提取结果，不是只列允许公理；无 `sorryAx` 或新增公理。
- 实际五阶段均 exit 0：候选编译、候选及冻结模块内核重放、不可信证明数据提取、固定程序中的独立纯表达式环境重建/目标匹配/公理审计、可信重建产物的内核重放。该流程依赖固定可信导入，并未重新核验全部 mathlib。
- acceptance evidence identity：`c786d08ed18c36a776685362b2195fdce28355c3e53aabe01e52d9cd8ad38967`。它绑定这一份目标、证明和实际执行记录，不是生产消费者或预算迁移证书。

以下来源通过 `read_lean_artifact` 实际读取、解码并独立重算 SHA-256；未在宿主执行候选：

| 实际文件 | SHA-256 |
| --- | --- |
| [Candidate.lean](lean/NS128-P03-kernel-taylor-accepted-20261129/Candidate.lean) | `231743df958594b5f899ee6582134d25b8bd0e3763a262c56c937579ba1198b6` |
| [FrozenBase.lean](lean/NS128-P03-kernel-taylor-accepted-20261129/FrozenBase.lean) | `b6b7a48858afffd57f8f14227c6e97928985335a8f1f98b1f5a5cf1e2b1cce84` |
| [可信产物内核重放日志](lean/NS128-P03-kernel-taylor-accepted-20261129/trusted-artifact-kernel-recheck.log) | `9a7750960c62ed56e94bb5c3b9dd2a7aa3b78e23e642a6de3faa39a622a08c38` |

[源码身份复核](lean/NS128-P03-kernel-taylor-accepted-20261129/source-identity-checks.json) 确认实际 FrozenBase 与原失败 attempt 逐字节相同，原 term 仍在实际冻结源码内。[MCP 回读摘录](lean/NS128-P03-kernel-taylor-accepted-20261129/p03-readback.json) 保留各次结果、实际依赖、绑定和成本；[产物哈希复核](lean/NS128-P03-kernel-taylor-accepted-20261129/artifact-hash-checks.json) 区分服务端原始日志 SHA 与去宿主路径后的规范化日志。完整独立审计 JSON 的服务端索引 SHA 为 `9e07730e9a59d7b85a489beaf5b627ae8c3513bfbe639486709ce7e349e10c1e`，本轮没有把完整 3 MB 依赖图复制到公开仓库，也不称其为最小依赖图。

上述 203.718 秒为这一 Formal attempt 的验证 wall，包含实际运行阶段，不包含此前探索、上下文构造或模型推导总成本；parent CPU 与模型 token 成本未知。一次产物读取返回 MCP 初始化冲突，随后按相同不可变 task/attempt/artifact 重读成功；未重跑证明、改变验收或丢弃失败成本。

## 下一有限数学目标与范围

本核引理通过后，仍需绑定原实际角平均
\[
Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)\,d\theta.
\]
下一有限目标是证明实际二阶 z 导数与积分可交换、正权质量为 1，并在 0≤r≤1/2 得到实际 V=−Y_zz 的 |V−H|≤r²D_*、|V|≤V_*。需要实际权重及实际函数的可积性和支配绑定；抽象概率平均引理本身不覆盖这个场。

径向 cutoff、调和性、完整轴正则、Ω_z 非零、五项残差、两个独立 mS+O(1) 平方范数、完整 T 和 NS-128/129 的组合形式验收仍开放。论文 v0.2 的原三类 minimax、全部 η/ε 量词、静态范畴、预算与同记录限制不改。整合前 main 已更新至 `6cf12432a1a082ab86bce343174b735916d9c054`；并发 Ξ v0.33 的局部源行、轴向接收位置与 cofinal incidence 主轨逐项保留，本轮只在 NS-01/BRK-01 行追加本次结论。此为内部解析与 BRK 有限形式核验，不宣称独立同行评审、原创性确认或完整 Lean 认证。
