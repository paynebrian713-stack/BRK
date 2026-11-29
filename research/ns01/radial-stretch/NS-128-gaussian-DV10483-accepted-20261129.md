# NS-128：实际 Gaussian 混合绝对值预算 104/83

2026-11-29（Asia/Shanghai）。起始 main：16768422ca5cec5fef7afab93916b7e187a0b0af（PR #88）。接续 [H 加权矩与 BV_* 预算](NS-128-gaussian-H-BV-budgets-accepted-20261129.md)，对照 [v0.2 显式常数](manuscript-v0.2-explicit-constants-20261129.md) 第 2 节和 [原实际子午构造](manuscript-v0.2-20261129.md) 第 2 节。

## 冻结目标与实际函数

在整实轴 Lebesgue volume 下，沿用
\[
 D_*(z)=\tfrac12e^{1/4-z^2}
 [12+48(1/4+z^2)+16(1/4+z^2)^2],
\]
\[
 V_*(z)=e^{1/4-z^2}[2+4(1/4+z^2)],\qquad
 H(z)=(2-4z^2)e^{-z^2}.
\]
定义显式正包络 \(W(z)=(2+4z^2)e^{-z^2}\)。冻结目标同时断言：

1. 对所有实数 z，\(D_*(z)\ge0\)、\(|H(z)|\le W(z)\)。
2. \(D_*V_*\) 绝对可积，且
   \[
   \int D_*V_*=104e^{1/2}\sqrt{\pi/2}. \tag{1}
   \]
3. \(D_*W\) 绝对可积，且
   \[
   \int D_*W=83e^{1/4}\sqrt{\pi/2}. \tag{2}
   \]
4. \(D_*|H|\) 绝对可积，且积分不超过 (2) 的右端。
5. \(D_*(V_*+|H|)\) 绝对可积，且
   \[
   \int D_*(V_*+|H|)
   \le (104e^{1/2}+83e^{1/4})\sqrt{\pi/2}. \tag{3}
   \]

无新增数学假设，也没有把这些不等式作为输入。所有常数均针对固定原函数，与 δ、ε、S、σ 无关；此轴向积分不含角向 \(2\pi\) 因子。

## 系数复核

令 \(t=z^2\)，有 \(D_*=e^{1/4}(25/2+28t+8t^2)e^{-z^2}\)、\(V_*=e^{1/4}(3+4t)e^{-z^2}\)。实际乘积展开为
\[
 D_*V_*=e^{1/2}(75/2+134z^2+136z^4+32z^6)e^{-2z^2},
\]
\[
 D_*W=e^{1/4}(25+106z^2+128z^4+32z^6)e^{-2z^2}.
\]
对 \(I_n=\int z^ne^{-2z^2}\)，在本修订中重证单项式可积性及矩递推，使用
\(I_0=\sqrt{\pi/2}\) 和
\[
 (I_2,I_4,I_6)=(1/4,3/16,15/64)I_0.
\]
因此
\[
 \frac{75}{2}+\frac{134}{4}
 +136\frac3{16}+32\frac{15}{64}=104,
\]
\[
 25+\frac{106}{4}+128\frac3{16}+32\frac{15}{64}=83.
\]
指数乘积恒等式、完整多项式展开、每项可积性及积分线性都在候选源码中。辅助有理数复算一致，不作为形式证书。

## 绝对值、符号与可积性复核

\[
 |2-4z^2|\le 2+4z^2
\]
与指数正性给 \(|H|\le W\)。原 D_* 的全部因子非负，故乘法支配方向保持：
\[
 0\le D_*|H|\le D_*W.
\]
先由展开证明 \(D_*W\) 可积，再用实际可测性与范数支配，通过 `Integrable.mono'` 推出 \(D_*|H|\) 可积；随后才用积分单调性。因此没有将不可积函数的全定义积分当作可积性证据。最后用两项可积性、分配律与积分线性组合得到 (3)。

104 是原 \(D_*V_*\) 的精确积分系数；83 是正包络 \(D_*W\) 的精确系数，对 \(D_*|H|\) 只提供上界。未将绝对值去掉，也未把 (3) 升级为等式。原稿已把 K_DV 标为上界，本轮未发现需要更改原系数的错误。

## 修订与证据版本

证据类型：内部 AI 推导及隔离 Lean 核验，不是独立同行评审或原创性确认。

- research：`NS_INTERACTION_DEV_V01`。
- head：`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`。
- contract：`4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`。
- workspace：`ws_eec3481071fa45f5988c47607f71854a`。
- prepare：`lean_37fc6f6b4bfd48be91e0d3b3018ef8f9`，六阶段 exit 0，goal-prepared，实际目标回读一致。
- 第一修订：`d034a96ea2c6e85aee7161f17be5081a4d500632abbd00676457f150153f70f6`。
- 首次 explore：`lean_b9ea4f8f0d2e4903bec24990e626ca40`，未通过；实际日志只有第 121 行 `dsimp made no progress`。这是多余化简步骤，不是数学反例。
- 第二修订：`9fa4634fad5e67fc78181ffea322a84929f6bc0bfecdd678e338b6b3fcc06f88`，只删除该步骤，冻结目标未变。
- 第二次 explore：`lean_702fb25c41674e67974380e4677a4802`，`exploration-compiled`，无错误；仅有 unused-tactic 提示，编译通过本身不作为形式证书。
- Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
- verifier：`79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5`。

## 剩余义务与下一有限目标

本结果对应显式常数中的混合项 K_DV；不自动组合成五项残差、两个独立 \(mS+O(1)\) 平方范数、完整 T、近饱和或原三类 minimax 的形式证明。不据此改变原 η/ε 量词、静态范畴、预算范围及 NS-127 的证书版本边界。`Lp.toLp` 范数 API、实际第三导数 B'' 的后续预算绑定也未由本目标完成。

下一有限目标：P03 实际核的二阶 Taylor 余项。对
\(q(s,z)=\operatorname{Re}\exp((s+iz)^2)\) 及 \(|s|\le1/2\)，先形式核验
\[
 |q_{zz}(s,z)-q_{zz}(0,z)|\le s^2D_*(z),
\]
再处理原角平均定义到实际场 \(|V-H|\le r^2D_*\) 的提升；不得把待证场—包络关系当作前件。

生产 state/contract/frontier 同一 head，consumers、payments、verified results 仍为空，五根未单独认证。独立子命题不绑定生产消费者、debt_settlement=false；并发 Ξ 主轨保持，完整 NS-128/129 和独立专业复核仍开放。

## 正式结果与可复核产物

正式任务：`lean_7b66e1ba1ad14e79a30b649595394021`；attempt：`attempt_e30fc3f363124256b49c69a86033bb3f`。回读为 `verified-lemma/current=true`、`acceptance_committed=true`。五个正式阶段全部 exit 0；实际公理仅 `Classical.choice`、`Quot.sound`、`propext`，无 sorryAx。

`checked_statement` 指向 BRKWorkspace.target 的实际定义，已回读为以上全部可积性、两项精确积分、两项上界及点态控制。Lean 的 D/V 对应 D_*/V_*；实际场 V 的支配仍属于后续 P03 义务。冻结定义与提交目标逐字符一致，实际候选 proof body 与保存的第二修订一致。target digest：`8fb47c1e0c9724ada174249a99e5f7aa4aee120a94ec46f302817f9d829e13db`。

从正式 attempt 读取、解码并重新计算以下三份实际文件的 SHA-256，与产物索引逐项一致：

- [Candidate.lean](lean/NS128-gaussian-DV10483-20261129/Candidate.lean)：`f4c3c085f0694154ba528779ee058fcd5471a23abd270bcdea66b75160b5ba67`。
- [FrozenBase.lean](lean/NS128-gaussian-DV10483-20261129/FrozenBase.lean)：`b8f3904e6ebb67f285b967bfe3ba47c617e542af6644c82f19c3cd26cc00f7be`。
- [trusted-artifact-kernel-recheck.log](lean/NS128-gaussian-DV10483-20261129/trusted-artifact-kernel-recheck.log)：`9a7750960c62ed56e94bb5c3b9dd2a7aa3b78e23e642a6de3faa39a622a08c38`。

[正式回读摘录](lean/NS128-gaussian-DV10483-20261129/formal-readback.json) 是工具响应的结构化摘录，不冒充原始服务端 receipt。摘录中的 audit SHA 是服务端提供，未下载完整审计 JSON。可信重放依赖已安装可信 imports，不宣称重核整个 mathlib。正式 wall=174.156 秒、user CPU=51.625 秒；这不是总研发成本，首次失败尝试与其耗用保留在原任务记录中。

整合基准 main：651dac6b06a4e56bc2500336638969329aa19628。期间并发 Ξ v0.27 经 PR #89 合入，已读其新增文件列表及最新 STATUS；本轮保留它的局部源行长龄功与终端到达审查方向，只追加 NS-01 行，不改动 Ξ 文件。
