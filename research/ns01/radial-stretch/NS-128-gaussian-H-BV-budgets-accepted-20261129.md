# NS-128：H 的加权平方矩与 BV_* 精确预算

2026-11-29（Asia/Shanghai）。起始 main：d55d95c6ee5699fd5051691713cb425236ae25c1（PR #87）。接续[矩递推与 D_* 的精确系数 647](NS-128-gaussian-D647-accepted-20261129.md)，对照[显式常数补充](manuscript-v0.2-explicit-constants-20261129.md) 第 2 节，保留[实际包络 L² 证书](NS-128-gaussian-envelopes-accepted-20261129.md)。

## 精确目标和测度

所有积分均为整实轴 Lebesgue volume，无角向 \(2\pi\) 因子。沿用实际函数
\[
 H(z)=(2-4z^2)e^{-z^2},\quad B(z)=-2ze^{-z^2},
\]
\[
 V_*(z)=e^{1/4-z^2}[2+4(1/4+z^2)].
\]
冻结目标明确断言下列三个 integrand 的可积性及精确积分：
\[
 \int (z^2H)^2=\frac{57}{16}\sqrt{\pi/2}, \tag{1}
\]
\[
 \int z^2H^2=\frac74\sqrt{\pi/2}, \tag{2}
\]
\[
 \int (BV_*)^2=\frac{87}{8}e^{1/2}\sqrt{\pi/4}. \tag{3}
\]
(1) 的权重为 z⁴，(2) 的权重为 z²；不交换这两个常数。Lean 目标中的 Q 是完整实际 BV_*，不是自由抽象输入。

## 正参数矩递推

为处理 (3) 的指数 4，本次将递推重新证明为：
\[
 \forall\beta>0,\ \forall n\in\mathbb N,\quad
 z^ne^{-\beta z^2}\in L^1(\mathbb R),\qquad
 2\beta I_{\beta,n+2}=(n+1)I_{\beta,n},
 \quad I_{\beta,n}=\int z^ne^{-\beta z^2}. \tag{4}
\]
这里 \(\beta\) 对应 Lean 的 b，是 Gaussian 指数参数，与原稿径向 cutoff 端点 b=1/2 无关。

可积性由锁定 mathlib 的 `integrable_rpow_mul_exp_neg_mul_sq` 得到。对
\(f(z)=z^{n+1}e^{-\beta z^2}\) 实际求导，导数是
\[
 (n+1)z^ne^{-\beta z^2}-2\beta z^{n+2}e^{-\beta z^2}.
\]
f 及其导数均可积后，才用 `integral_eq_zero_of_hasDerivAt_of_integrable` 和积分线性得到 (4)。当前候选包含完整证明，不把 PR #87 的任务 ID 当作已导入的 Lean 定理。

## 三项数值复核

实际展开为
\[
 (z^2H)^2=(4z^4-16z^6+16z^8)e^{-2z^2},
\]
\[
 z^2H^2=(4z^2-16z^4+16z^6)e^{-2z^2},
\]
\[
 (BV_*)^2=e^{1/2}(36z^2+96z^4+64z^6)e^{-4z^2}.
\]
BV_* 本身为 \(e^{1/4}(-6z-8z^3)e^{-2z^2}\)；平方后的指数是 −4z²，前因子是 e^(1/2)。符号、指数和常数都在实际函数恒等式中核验。

由 `integral_gaussian 2`、`integral_gaussian 4` 及 (4) 得
\[
 \frac{(I_{2,2},I_{2,4},I_{2,6},I_{2,8})}{I_{2,0}}
 =(1/4,3/16,15/64,105/256),
\]
\[
 \frac{(I_{4,2},I_{4,4},I_{4,6})}{I_{4,0}}
 =(1/8,3/64,15/512).
\]
故三项系数分别为
\[
 4\frac3{16}-16\frac{15}{64}+16\frac{105}{256}=\frac{57}{16},
\]
\[
 4\frac14-16\frac3{16}+16\frac{15}{64}=\frac74,
\]
\[
 36\frac18+96\frac3{64}+64\frac{15}{512}=\frac{87}{8}.
\]
每个单项式先证绝对可积，再拆分积分；三个实际 integrand 的可积性也出现在冻结结论中。有理数辅助复算一致，不冒充形式证书。

## 核验范围与版本

证据类型：内部 AI 数学推导与隔离 Lean 核验。不是独立同行评审、原创性判断、完整论文认证或生产债务结清。

- research：`NS_INTERACTION_DEV_V01`。
- head：`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`。
- contract：`4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`。
- workspace：`ws_c378c70a75e143fdb3848ad972146716`。
- prepare：`lean_cc1dbc67ae114ce19253617dde77513b`，goal-prepared。
- revision：`c90ca623d387db9fda0ac3881bc85295f7c34ad5d21f0ce72e385b636875c084`。
- explore：`lean_43297941334e4ffaa238d2990f1ee49f`，首份候选 `exploration-compiled`；只有 unused-tactic 提示，无错误。编译通过本身不是形式证书。
- Lean 4.36.0；mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`。
- verifier：`79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5`。

## 剩余义务与下一有限任务

本次不改写旧回执，不把平方积分等式升级为已绑定的 `Lp.toLp` 范数 API。P03 实际场—包络不等式、五项残差、两个独立 \(mS+O(1)\) 平方范数、完整 T 和三类 minimax 的组合形式验收继续开放；原静态范畴、全部 η/ε 量词与 NS-127 的证书版本边界保持。

下一有限目标：实际混合预算
\[
 \int D_*(V_*+|H|)
 \le(104e^{1/2}+83e^{1/4})\sqrt{\pi/2},
\]
同时证明可积性，并逐项处理 |H| 的点态控制及 D_* 非负性。不能仅由当前三个平方预算宣称这个混合常数已核验。

state/contract/frontier 同一 head，生产 consumers、payments、verified results 仍为空，五根未单独认证。本结果 consumer binding 未建立、debt_settlement=false；并发 Ξ 主轨保持。

## 正式结果及实际产物

正式任务：`lean_9bc6c9fa763b49898656ed57e8de3bdf`；attempt：`attempt_1e614777913d4b76b43a7908fc42ded6`。实际回读 `verified-lemma/current=true`、`acceptance_committed=true`，五个正式阶段 exit 0。实际公理仅 `Classical.choice`、`Quot.sound`、`propext`，无 sorryAx。首份候选同时通过 explore 和 formal，未发现需要修改原数值常数的错误。

`checked_statement` 指向实际定义的 BRKWorkspace.target；冻结定义回读包含 (1)–(4) 和三项可积性，与提交目标逐字符一致，实际候选 proof body 与保存修订一致。target digest：`4d3c63d7b35e7b40ccdae82c8853210016a9168dbf5f1d2a9e0ff65e7cd31ae0`。

从正式 attempt 读取下列三份实际文件，解码并重新计算 SHA-256，与产物索引一致：

- [Candidate.lean](lean/NS128-gaussian-H-BV-budgets-20261129/Candidate.lean)：`6b19896849a0be3386731c546bc2c83aeb492e68f72bd9ad0d591c41f069bdac`。
- [FrozenBase.lean](lean/NS128-gaussian-H-BV-budgets-20261129/FrozenBase.lean)：`d79cd3f7f211f670d6ea5196f9a68d12d248c17f509bd4ccc9af2936dba4c24e`。
- [trusted-artifact-kernel-recheck.log](lean/NS128-gaussian-H-BV-budgets-20261129/trusted-artifact-kernel-recheck.log)：`9a7750960c62ed56e94bb5c3b9dd2a7aa3b78e23e642a6de3faa39a622a08c38`。

[正式回读摘录](lean/NS128-gaussian-H-BV-budgets-20261129/formal-readback.json) 为工具响应的结构化摘录，不冒充原始服务端 receipt。摘录中的 audit SHA 是服务端提供，未下载完整审计 JSON。可信重放依赖已安装可信 imports，不宣称重验全部 mathlib。正式 wall=141.828 秒、user CPU=42.234375 秒；不是总研发成本。

整合基准 main：d55d95c6ee5699fd5051691713cb425236ae25c1。保留 Ξ v0.26 与 XI-UNIT-SCALE-EULER-STRAIN-SHOOTING-01；STATUS 只向已有 NS-01 行追加本项，未更改并发 Ξ 文件。
