# NS-128：实际 Gaussian 包络的 L² 与有限矩上界

日期：2026-11-29（Asia/Shanghai）。基准 main：ff3dc673ef8d97696afd61b39b498736b5216a9d（PR #84）。本工件接续 [前三阶 L²／缩放绑定](NS-128-gaussian-L2-scaling-binding-accepted-20261129.md)，并核对 [v0.2 显式常数](manuscript-v0.2-explicit-constants-20261129.md) 的实际包络。

## 精确命题与范围

所有函数定义于实轴，测度为 Lebesgue volume。令
\[
 E_{b,n}(z)=z^n e^{-bz^2},\quad
 D_*(z)=\tfrac12 e^{1/4-z^2}[12+48(1/4+z^2)+16(1/4+z^2)^2],
\]
\[
 V_*(z)=e^{1/4-z^2}[2+4(1/4+z^2)],\quad
 B(z)=-2ze^{-z^2},\quad H(z)=(2-4z^2)e^{-z^2}.
\]
本次冻结目标同时断言四个**实际函数** \(D_*,V_*,BV_*,z^2H\) 的 `MemLp … 2 volume`，并断言
\[
 \int D_*^2\le 3e^{1/2}\left[
 (25/2)^2\int E_{1,0}^2+
 28^2\int E_{1,2}^2+
 8^2\int E_{1,4}^2\right]. \tag{1}
\]
三个矩均可积；右端是与 \(\delta,\varepsilon,S\) 无关的有限固定量。这里证明的是平方积分上界；没有声明 Lean 的 `Lp.toLp` 范数 API 绑定。

## 证明复核

先对任意 \(b>0,n\in\mathbb N\) 证明 \(E_{b,n}\in L^2\)：平方化为 \(z^{2n}e^{-2bz^2}\)，调用锁定 mathlib 中 `integrable_rpow_mul_exp_neg_mul_sq`，再用 `memLp_two_iff_integrable_sq`。实际包络的代数恒等式为
\[
\begin{aligned}
D_*&=e^{1/4}[(25/2)E_{1,0}+28E_{1,2}+8E_{1,4}],\\
V_*&=e^{1/4}[3E_{1,0}+4E_{1,2}],\\
BV_*&=e^{1/4}[-6E_{2,1}-8E_{2,3}],\\
z^2H&=2E_{1,2}-4E_{1,4}.
\end{aligned}
\]
特别地，乘积 \(BV_*\) 的指数为 \(-2z^2\)，负号及两个系数均保留。利用 `MemLp` 的线性闭合取得四项；再将
\((a+b+c)^2\le3(a^2+b^2+c^2)\)
逐点应用于 D 的三项，使用两侧真实可积性及积分单调性得到 (1)。没有把 Lean 对不可积函数的全定义积分当作平方可积证明。

首次探索有三处表达式重写失败：指数平方重写误先命中 \(z^2\)、积分比较的 lambda 未约化、积分和中的函数加法与逐点加法匹配。第二修订显式写指数恒等式、约化 lambda、给出逐点和的可积性后编译通过；未改变冻结目标或数学常数。未发现需要更改 v0.2 解析结论的错误。

## 可复核证据

证据类型：内部 AI 数学推导，以及 BRK 隔离 Lean 正式核验；不是独立同行评审。

- 研究 head：`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`。
- contract：`4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`。
- workspace：`ws_ae4737fa600b4363a0202c06cde8cf08`；prepare：`lean_451f6b84d56d481e82d0c85bf67c9688`（六阶段 exit 0）。
- 冻结 target digest：`5aa98e81842c3c474c0ac6ab44376858ba57ad2a3c90832b4af3b45c4a3713fa`。
- 修订：`abecc5304d3af5bb8879eede0823ce2c0289f8ff0c8c7b329ce5dab19ede225a`。
- 探索：`lean_9896fe844d6d4863afad076bd935324b`，`exploration-compiled`，不构成数学证书。
- 正式任务：`lean_5bbcd6c9a2634fc4b14d03e787188eaa`。最终回读为 `verified-lemma`、`current=true`、`acceptance_committed=true`；五个正式阶段 exit 0，实际公理仅 `Classical.choice`、`Quot.sound`、`propext`，无 sorryAx。
- Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`；verifier `79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5`。

## 未结义务与下一有限任务

(1) 是一个较粗的有限矩上界，**没有形式证明** \(\int D_*^2=647e^{1/2}\sqrt{\pi/2}\)。v0.2 中该精确系数仍是既有解析计算，不能用本证书替代其形式核验。V、BV、z²H 的数值矩预算以及混合绝对值预算仍待逐项形式绑定。

下一有限任务：证明 Gaussian 偶矩递推并接入实际 D 平方展开，形式核验系数 647；随后逐项处理其他数值预算及 P03 的实际场—包络不等式。完整 NS-128/129、五项残差、两个独立 \(mS+O(1)\) 平方范数、完整 T 与三类 minimax 的组合形式验收仍开放。原量词、静态范畴、NS-127 的历史／当前策略边界不作升级；不宣称完整 Lean 认证或原创性确认。

生产消费者、支付和 verified results 仍为空；本独立引理不绑定生产消费者、不结清五项根义务。并发 Ξ 主轨及其当前子目标保持原样。

## 正式产物与回读

- [实际 Candidate.lean](lean/NS128-gaussian-envelopes-20261129/Candidate.lean)，SHA-256：`b4a9ab553fc94129fdbbc98913e159d09061cc02c29a633db2c93e8e9ad9bd92`。
- [实际 FrozenBase.lean](lean/NS128-gaussian-envelopes-20261129/FrozenBase.lean)，SHA-256：`a054e1bbf449649b6923d5d8a688638a59b673e54ad654a08b2a2771583a84a5`。
- [实际可信重放日志](lean/NS128-gaussian-envelopes-20261129/trusted-artifact-kernel-recheck.log)，SHA-256：`9a7750960c62ed56e94bb5c3b9dd2a7aa3b78e23e642a6de3faa39a622a08c38`。
- [正式回读摘录](lean/NS128-gaussian-envelopes-20261129/formal-readback.json) 是工具响应的结构化摘录，不冒充服务端原始 receipt 文件。

以上三份实际文件均从正式 attempt `attempt_4e1945ba614641299b28cf47f219ecb4` 读取并重新计算 SHA-256，与产物索引一致。源码中的 Q 表示 BV_*，Z 表示 z²H，不是另行替换的抽象变量。目标定义回读与上文四函数和不等式逐项一致。正式核验用时 142.953 秒，用户 CPU 44.171875 秒；使用已有准备上下文，非全库从零重编译。可信重放覆盖 candidate／frozen-base 并依赖已安装可信 imports，不宣称重核全部 mathlib。
