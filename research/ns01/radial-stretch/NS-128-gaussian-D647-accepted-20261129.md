# NS-128：Gaussian 矩递推与 D_* 平方积分精确系数 647

2026-11-29（Asia/Shanghai）。起始 main：87e23c3f3b90f54b21f13668f877442c07db74c6（PR #85）。接续[实际包络 L² 与有限矩上界](NS-128-gaussian-envelopes-accepted-20261129.md)，核对[论文显式常数补充](manuscript-v0.2-explicit-constants-20261129.md)。本轮只处理下面的独立积分命题，不改变并发 Ξ 主轨。

## 精确目标

在整实轴 Lebesgue volume 下，定义
\[
 I_n=\int_{\mathbb R}z^n e^{-2z^2}\,dz,\qquad n\in\mathbb N.
\]
冻结目标包含：
\[
 \forall n\in\mathbb N,\qquad 4I_{n+2}=(n+1)I_n, \tag{1}
\]
以及对原实际函数
\[
 D_*(z)=\tfrac12e^{1/4-z^2}
 [12+48(1/4+z^2)+16(1/4+z^2)^2]
\]
的精确等式
\[
 \int_{\mathbb R} D_*(z)^2\,dz
 =647e^{1/2}\sqrt{\pi/2}. \tag{2}
\]
没有新增数学前件。此处 I_n 的指标是单项式次数；与原稿使用 \(\int z^{2k}e^{-2z^2}\) 的偶矩指标不同，偶矩取本式的 n=2k。

## 递推复核

先证明任意自然数 n 的 \(z^ne^{-2z^2}\) 绝对可积，调用锁定 mathlib 的
`integrable_rpow_mul_exp_neg_mul_sq` 和 `Real.rpow_natCast`。

对 \(f_n(z)=z^{n+1}e^{-2z^2}\)，真实导数为
\[
 f_n'(z)=(n+1)z^ne^{-2z^2}-4z^{n+2}e^{-2z^2}.
\]
f_n 与 f_n' 均可积。调用
`MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable`
得到整轴导数积分为零，再使用已证明的可积性拆分积分，得 (1)。因而没有把边界衰减或积分分部等式当作额外假设，也没有用不可积函数的全定义积分凑等式。

## 系数 647 复核

\(I_0=\sqrt{\pi/2}\) 由实际 `integral_gaussian 2` 得到。(1) 在 n=0,2,4,6 处给出
\[
 (I_2,I_4,I_6,I_8)=
 (1/4,3/16,15/64,105/256)I_0.
\]
令 \(t=z^2\)，则
\[
 D_*=e^{1/4}(25/2+28t+8t^2)e^{-z^2},
\]
\[
 D_*^2=e^{1/2}
 \left(\frac{625}{4}+700z^2+984z^4+448z^6+64z^8\right)e^{-2z^2}.
\]
每一项均先有独立可积性，才应用积分线性。系数求和为
\[
 \frac{625}{4}+\frac{700}{4}
 +984\frac3{16}+448\frac{15}{64}
 +64\frac{105}{256}=647.
\]
候选中实际检查指数平方恒等式、完整五项展开、积分拆分及最后有理线性代数。有理数辅助复算结果一致；辅助复算不是形式证书。未发现原解析系数错误。前一步粗上界保留为原记录，本轮新增精确等式，不改写旧回执。

## 核验证据与版本

证据类型：内部 AI 推导与实际隔离 Lean 核验，不是独立同行评审或原创性确认。

- research：`NS_INTERACTION_DEV_V01`。
- head：`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`。
- contract：`4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`。
- workspace：`ws_351e7bcc531f4d86b42cfb9e5a299822`。
- prepare：`lean_d93ff81927bd42de812ed7a647ae24db`，实际 goal-prepared，目标已回读。
- revision：`1e98b1d868b17f12c83c1d4949eb7f5e9c92793beb213a232edf8a4e31d6ef7c`。
- explore：`lean_f1e310dd84d74d55a91c55c2773ec258`，首份候选 exploration-compiled；有 unused-tactic 提示，无错误。编译通过本身不作证书。
- formal：`lean_2787890e4d124ff2ac5237c34fa635f7`，实际回读 `verified-lemma/current=true`、`acceptance_committed=true`。五阶段全部 exit 0；实际公理仅 `Classical.choice`、`Quot.sound`、`propext`，无 sorryAx。
- Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
- verifier fingerprint：`79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5`。

## 未结义务与下一有限任务

本次只处理 D_* 精确平方积分的独立形式子目标。V_*、BV_*、z²H 的具体数值预算及混合绝对值预算仍须形式绑定；P03 的实际场—包络支配、五项残差、两个独立 \(mS+O(1)\) 平方范数、完整 T 及原三类 minimax 的组合形式验收仍开放。

下一有限任务：在实际函数定义下形式核验 \(\int (z^2H)^2=(57/16)\sqrt{\pi/2}\)、\(\int z^2H^2=(7/4)\sqrt{\pi/2}\) 及 BV_* 的数值平方预算；如需指数参数 4 的递推，显式推广并核验，不把参数 2 的结果直接套用。

原静态范畴、全部 η/ε 量词、NS-127 的证书版本边界及并发 Ξ 任务保持。state/contract/frontier 同 head；生产消费者、支付、verified results 仍为空，五根未单独认证。本独立引理 consumer binding 未建立、debt_settlement=false；不宣称完整 NS-128/129、完整 Lean 认证或 NS 定理。

## 实际产物与回读

整合基准 main：aef26a42195830a65e6351940fb167b7170312a3；保留其 Ξ v0.26 及 XI-UNIT-SCALE-EULER-STRAIN-SHOOTING-01 状态，只向 NS-01 行追加本项。Ξ 文中的动态最小值 D_* 与本文 Gaussian 包络 D_* 是不同对象，不能混用。

正式 attempt：`attempt_2e1256ecfcd046d0a70ead5369505bd7`。下列三份实际文件从服务端读取并解码，重新计算 SHA-256 与产物索引逐项一致：

- [Candidate.lean](lean/NS128-gaussian-D647-20261129/Candidate.lean)：`dd11fe9136a4259c552fac2de72da145480ecf84e1aeb430abed22a11a2c359c`。
- [FrozenBase.lean](lean/NS128-gaussian-D647-20261129/FrozenBase.lean)：`9093b279bacf9c1cd8515a681aee878cf9ded96bd3983d76fbe3e6af118fdff1`。
- [trusted-artifact-kernel-recheck.log](lean/NS128-gaussian-D647-20261129/trusted-artifact-kernel-recheck.log)：`9a7750960c62ed56e94bb5c3b9dd2a7aa3b78e23e642a6de3faa39a622a08c38`。

[正式回读摘录](lean/NS128-gaussian-D647-20261129/formal-readback.json) 是工具响应的结构化摘录，不冒充原始服务端 receipt。冻结目标源码逐项回读与 (1)–(2) 相同；`checked_statement` 指向该实际定义的 BRKWorkspace.target。target digest：`3b40217ab40c413d44510db05ff237296f2b627e8cbad79648439254a8b660ec`。

正式核验 wall=140.484 秒、user CPU=38.828125 秒；不是总研发成本。重放依赖已安装可信 imports，不宣称重新核验整个 mathlib。第一次候选即通过 explore 和 formal；没有用先前任务 ID 代替当前证明或导入历史成功标记。
