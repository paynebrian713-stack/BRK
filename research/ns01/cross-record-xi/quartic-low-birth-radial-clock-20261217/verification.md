# 径向扩散时间的核验范围

2026-12-17。解析结论和假设见[研究稿](README.md)。形式命题取自式 (11) 消去分母后的实数不等式。令 `i=I`、`l=ℓ`、`j=Q`、`z=log(1+Q)`、`k=κ`。形式目标容许独立的非负 `j,z`。

```lean
∀ (i l j z k : ℝ), 0 ≤ j → 0 ≤ z → 0 ≤ k → 2 * l ≤ k → (i - l - 2*j)^2 < (4*(1+j))*(l + 3*z/2 - k) → k < 3*z ∧ |l| ≤ 3*z/2 ∧ (i - l - 2*j)^2 < 6*(1+j)*z
```

已回读的证明体如下。

```lean
intro i l j z k hj hz hk hl hsq
have hfactor : 0 < 4 * (1 + j) := by linarith
have hprod : 0 < (4 * (1 + j)) * (l + 3*z/2 - k) :=
  lt_of_le_of_lt (sq_nonneg _) hsq
have hmargin : 0 < l + 3*z/2 - k := by
  apply lt_of_not_ge
  intro hn
  exact (not_lt_of_ge (mul_nonpos_of_nonneg_of_nonpos hfactor.le hn)) hprod
constructor
· linarith
· constructor
  · rw [abs_le]
    constructor <;> linarith
  · have hbound : l + 3*z/2 - k ≤ 3*z/2 := by linarith
    have hscaled := mul_le_mul_of_nonneg_left hbound hfactor.le
    nlinarith only [hsq, hscaled]
```

| 项目 | 记录 |
| --- | --- |
| 研究 ID | `NS_INTERACTION_DEV_V01` |
| 契约 | `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5` |
| 研究 head | `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9` |
| 验证器 | `79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5` |
| 工作区 | `ws_852112d14af648629c830b33dfbfbdc1` |
| 准备任务 | `lean_337999d7f6f1424e98e20d2e9f648763` |
| 修订 | `2f5c2610960ebc703ec85b2df94fc86d7596a1e412c78e862f882366ec0d3736` |
| 探索任务 | `lean_7513d88d38a04db4a4fbc166653d38b6` |
| 正式任务 | `lean_26c5bda1be3e469e919816174d86cbfa` |
| 正式尝试 | `attempt_37c68d57327a439fb54af4104589f602` |
| 候选源码 SHA-256 | `a9bb9faab30f4d99028f50696860fcca20df15e196aab2a6aa877a28e9e2d4bd` |
| 冻结目标摘要 | `84e55b7ed7e08b0ab96441382e1638bdce8c523c8bcff06f5036de901d981bfb` |
| 验收证据标识 | `f7fc3e58879abded741f78bcbd9482b4e22a5b64a25164082966a5e13472fc28` |
| 状态、实际公理 | `verified-lemma`，读取时 `current=true`，`Classical.choice`、`Quot.sound`、`propext` |

正式回执的 `consumer_binding_status=not-established`、`debt_settlement=false`。目标准备、冻结目标文本、实际候选源码及两个内核重放日志和独立审计日志已回读。#418 的逐点黏性标量任务 `lean_c3775e604b4b4a5fa9aba8fdbee33749` 本轮回读时仍为 `current=true`。BRK 的状态、契约和前沿同头，恢复的历史范围为周期瞬时场快照，五项根义务仍开放。

运行 `python check.py` 可复现 500 组指数配平方、271 组剩余路径标量余量、297 组环带包含及重叠、270 组长滞后块和四组有限卷积复算。程序使用有理数，检查实际取用的代数与分块关系。[复算脚本](check.py)

真实漂移的扩散表示、离轴圆筒的换测度、能量及 Nash 估计、环带 Poincaré、各出生与接收块的无限求和、预算绑定及原斜率的推论均由手工解析连接，待外部独立复核。本轮没有运行数值 NS 或路径采样。
