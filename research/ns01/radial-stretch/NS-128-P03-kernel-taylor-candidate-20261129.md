# NS-128 / P03：实际核二阶余项候选及命令级检查阻塞

2026-11-29（Asia/Shanghai）。起始 main：c8ae5b2d64c11d46289ca8879e5a989977cfa9f2（PR #90）。接续[混合预算 104/83](NS-128-gaussian-DV10483-accepted-20261129.md)，直接对照[论文 v0.2](manuscript-v0.2-20261129.md) 第 2 节。

**当前状态：解析推导与完整 Lean 候选已归档；正式认证未完成。** 最后 Explore 为 `unverified/current=false`，编译仅返回命令级 200,000 heartbeat 超时，未进入 Formal。下列数学论证为内部解析复核与待验源码，不能作为当前形式证书。

## 精确目标与符号

固定实际函数
\[
 q(s,z)=\operatorname{Re}\exp((s+iz)^2),\qquad
 F(s,z)=\partial_z^2q(s,z).
\]
Lean 的 F 明确定义为 `iteratedDeriv 2 (q s) z`，不是任意满足包络的抽象函数。D、V、H 分别为论文原 \(D_*,V_*,H\)：
\[
 D_*(z)=\tfrac12e^{1/4-z^2}
 [12+48(1/4+z^2)+16(1/4+z^2)^2],
\]
\[
 V_*(z)=e^{1/4-z^2}[2+4(1/4+z^2)],\quad
 H(z)=(2-4z^2)e^{-z^2}.
\]
冻结目标同时断言
\[
 \forall z\in\mathbb R,\qquad F(0,z)=-H(z),\quad
 \partial_sF(0,z)=0, \tag{1}
\]
以及
\[
 \forall s,z\in\mathbb R,\quad |s|\le\tfrac12
 \ \Longrightarrow\
 \begin{cases}
 |F(s,z)|\le V_*(z),\\
 |\partial_s^2F(s,z)|\le2D_*(z),\\
 |F(s,z)-F(0,z)|\le s^2D_*(z).
 \end{cases} \tag{2}
\]
二阶径向导数同样使用实际 `iteratedDeriv`；中心一阶导数使用实际 `deriv`。无额外光滑性、导数公式、端点消失或待证包络前件。

## 导数链复核

令 \(E(w)=e^{w^2}\)，依次定义实际复函数
\[
 P_1=2wE,\quad P_2=(2+4w^2)E,\quad
 P_3=(12w+8w^3)E,\quad
 P_4=(12+48w^2+16w^4)E.
\]
解析推导及待验候选逐项给出 \(E'=P_1,P_1'=P_2,P_2'=P_3,P_3'=P_4\)，再用复函数限制到实轴的实际求导规则及仿射复参数链式法则，得到
\[
 F=-\operatorname{Re}P_2(s+iz),\quad
 \partial_sF=-\operatorname{Re}P_3(s+iz),\quad
 \partial_s^2F=-\operatorname{Re}P_4(s+iz).
\]
特别地，z 微分两次产生 \(i^2=-1\)，不能漏掉 F 的负号。轴上 \(E(iz)=e^{-z^2}\) 为实数；P_3(iz) 为纯虚数，给 (1)。这不是以偶性口头替代实际导数核验。

## 复范数与常数

写 \(w=s+iz\)、\(p=1/4+z^2\)。在原区间 \(|s|\le1/2\)，
\[
 \|w\|^2=s^2+z^2\le p,\qquad
 \|e^{w^2}\|=e^{s^2-z^2}\le e^{1/4-z^2}.
\]
用实部绝对值不超过复范数、复乘法范数与三角不等式：
\[
 \|P_2(w)\|\le(2+4p)e^{1/4-z^2}=V_*(z),
\]
\[
 \|P_4(w)\|\le(12+48p+16p^2)e^{1/4-z^2}=2D_*(z).
\]
以上针对实际多项式、实际 exp 与范数，不将四阶导数上界当作假设。

## 二阶余项与负 s

为避免依赖未预编译的 Taylor 模块，对固定 s,z 沿原线段参数化：
\[
 R(t)=F(st,z)-F(0,z),\quad
 G(t)=R'(t)=s\,\partial_sF(st,z),\quad 0\le t\le1.
\]
此时 \(|st|\le1/2\)，实际二阶导数满足
\[
 |G'(t)|\le2D_*(z)s^2,\qquad G(0)=0.
\]
第一次均值估计给
\[
 |G(t)|\le2D_*(z)s^2t.
\]
再取实际二次比较函数 \(\mathcal B(t)=D_*(z)s^2t^2\)，其导数等于右端，且 \(R(0)=\mathcal B(0)=0\)。应用 mathlib 的
`image_norm_le_of_norm_deriv_right_le_deriv_boundary`
得到 \(|R(1)|\le D_*(z)s^2\)，即 (2) 的第三式。

该证明保留了通常 Taylor 系数 \(1/2\) 的效果：二阶导数界 2D_* 产生最终 D_*，没有损失为 2D_*。线段参数对正、负 s 统一成立，也包含 s=0；未增加 s≥0 前件。

## 依赖与证据边界

首次 prepare `lean_fc3fe84397e74092ad818eaa45416d70` 未通过，实际日志表明 `Mathlib.Analysis.Calculus.Taylor.olean` 不存在；这是环境缺少预编译模块，不是数学反例。保留原工作区 `ws_c75c80c6563443b4b76b360c6bf1075c`。

改用已安装的 `Mathlib.Analysis.Calculus.MeanValue` 后，新工作区保持完全相同的数学 term，只更换可信导入列表；没有声称 Taylor 模块已修复。当前候选只在隔离执行器内运行，未用普通宿主进程编译候选作为替代。

证据为内部 AI 推导和 BRK 隔离 Lean 核验，不是独立同行评审。研究 head、contract、实际 revision、任务和产物哈希见最终回读。

## 未结义务与下一有限目标

本次只覆盖实际 q 核的标量结论，不覆盖完整 P03 的角平均场。下一有限目标为原
\[
 Y(r,z)=\frac2\pi\int_0^\pi\sin^2\theta\,q(r\cos\theta,z)\,d\theta
\]
的实际二阶 z 导数与积分交换、正权总质量为 1，再推出核心 \(0\le r\le1/2\) 上实际 V=-y_zz 的 \(|V-H|\le r^2D_*\)、\(|V|\le V_*\)。不得仅给任意概率测度的抽象平均引理便宣称实际场已绑定。径向 cutoff、调和性、轴正则、Ω_z 非零及完整场的后续形式义务仍保留。

原静态范围、三类 minimax 及全部 η/ε 量词、NS-127 证书版本边界保持。五项残差、两个独立 \(mS+O(1)\) 平方范数、完整 T 和 NS-128/129 的组合形式验收仍开放。生产 consumers/payments/verified results 仍为空，五根未单独认证；不结清生产债务或声明完整 Lean 认证，并发 Ξ 主轨保持。

## 当前证据与真实阻塞

- research：`NS_INTERACTION_DEV_V01`；head：`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`。
- contract：`4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`；verifier：`79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5`。
- Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
- MeanValue 工作区：`ws_92c809db801f4771bde7086356f8d5ec`；prepare：`lean_ee36e60f13fa43a49ba774fd160e7807`，实际 goal-prepared，目标 term 与原 Taylor-import 工作区相同。
- 最终修订：`2d31d58eaa0c4a78871e416943f886009e09e068be3385fb4afca70d721d2813`。
- 最后 Explore：`lean_662a042f92c04b8ebbe5c239ce6c1290`；attempt：`attempt_4f08182287c54a7e94ca45170f2fe88e`。
- target digest：`6c2fae33bfa708a352ebd653cdc965fd4a995135488f69e74cf65d9575f9b9af`。
- 实际结果：`unverified`、`current=false`、`acceptance_committed=false`、`debt_settlement=false`。实际公理依赖未提取，保持 null；没有 Formal 任务、内核接受或可信重放成功记录。

最终候选的实际编译日志只有 Candidate.lean 第 3 行命令级 `whnf` 检查超过 200,000 heartbeats 的错误。较早修订修正过求导接口、函数逐点运算、实复归一化和三角不等式推断；第六修订起没有未解数学子目标的诊断，随后尝试辅助引理、较小求导转换与关闭样式 linter，仍未通过最终声明检查。**没有未解目标诊断不等于形式证明通过。** 后期优化修订中的临时接口错误也未隐去，完整顺序列在下表。

| 修订 | Explore task | 状态 |
| --- | --- | --- |
| 1 / `5ac51d1baf1f` | `lean_b56743da18ce4a25ad34fc39f0d5c453` | unverified |
| 2 / `fd5caf9d53b5` | `lean_f7f821f2c3eb4c709a44e4a26778710c` | unverified |
| 3 / `ee949060d26e` | `lean_1b52dcf6840148328e8da1cbff613e42` | unverified |
| 4 / `75e97e2a91ab` | `lean_a8e2c6ca58424546942aa99f56176ce0` | unverified |
| 5 / `209b01e58e87` | `lean_125e54f21e2447c595933c194f218467` | unverified |
| 6 / `40153b9aa026` | `lean_f77a95ee15644583a88b2bf8330f9388` | unverified |
| 7 / `de17b6e08697` | `lean_3cc3ee6652584b54856ce72e72497159` | unverified |
| 8 / `bfa8912c4d0f` | `lean_343b06fa50f4439997e3eb10a2941810` | unverified |
| 9 / `a313777ca670` | `lean_74da1d996b9d47448adf0d4af4d56d78` | unverified |
| 10 / `43e7f3d8c497` | `lean_ac455c7f9f054fcb9e80874246e82a6f` | unverified |
| 11 / `2d31d58eaa0c` | `lean_662a042f92c04b8ebbe5c239ce6c1290` | unverified |

只读核对固定版本 Lean 源码发现：CoreM.Context 的 maxHeartbeats 是命令级缓存字段；withOptionsUnrestricted 更新 options 和 maxRecDepth，却不更新该字段。候选内的局部 `set_option maxHeartbeats 2000000` 未改变实际观察到的 200,000 限制。此处记录源码与运行现象，不把该局部选项写成已经生效的加额。现有 workspace API 未广告命令级编译参数；部署入口又按 [连续执行记录](../../brk/continuous-execution-20261129/README.md) 检查核心摘要。本轮没有改动共享验证器、策略、账本用量或已有证书，也未在宿主直接编译候选。

下一有限动作应先处理这个真实工程接口：提供明确有限的命令级 Lean 检查步数配置，保持原 AppContainer、单次墙钟/CPU/内存、公理审计、冻结目标匹配和纯表达式内核重建；在同一数学 term 上重跑当前修订的 Explore，再执行 Formal。必须配套 sorry 拒绝回归。若验证器身份改变，应按新身份核验，不自动升级旧证书。完成后才恢复上述角平均提升任务。

## 实际源码与日志归档

以下两份文件来自最后实际 attempt，已解码并重新计算 SHA-256，与服务端索引一致：

- [Candidate.lean](lean/NS128-P03-kernel-taylor-candidate-20261129/Candidate.lean)：`c45e83a7216f303b7917b4ab049120bfd631432462945d9d8a8f9e291aefc60f`。
- [FrozenBase.lean](lean/NS128-P03-kernel-taylor-candidate-20261129/FrozenBase.lean)：`b6b7a48858afffd57f8f14227c6e97928985335a8f1f98b1f5a5cf1e2b1cce84`。

[规范化编译日志](lean/NS128-P03-kernel-taylor-candidate-20261129/candidate-build.normalized.log) 保留诊断，移除了宿主路径，不冒充原始日志字节。原日志已实际读取并重算 SHA-256 为 `9fb1492d50b127f47d31b88bde967dd4d02ca2e04cf0a2dbfaf69ec4f8a4d2f1`。[Explore 回读摘录](lean/NS128-P03-kernel-taylor-candidate-20261129/explore-readback.json) 为结构化工具响应摘录，不是验收回执。实际候选 body 与保存修订相同，实际 FrozenBase 定义与提交目标逐字符一致。

最后 Explore 的 wall=62.546 秒、user CPU=53.140625 秒；不是全部 11 次探索或完整研发成本。失败记录及计费保留，累计限额仍为 null；本问题不是累计额度耗尽。

整合基准 main：4ca4a9e212c528a8e518abd064a4cc91fdcc2ad4。并发 Ξ 已推进至 v0.30（含 v0.28、v0.29 工件），本轮只追加 NS-01 行，保留全部并发文件及当前子目标。生产 state/contract/frontier 同一 head，根义务、消费者和支付无变化。
