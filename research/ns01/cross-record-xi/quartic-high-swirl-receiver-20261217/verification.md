# 四次接收截断的核验范围

2026-12-17。连续解析、假设和预算在[主稿](README.md)。本次形式核验覆盖式 (5) 的逐点实数不等式。固定工作区的目标与实际编译源、候选及独立重建模块的内核重放日志均已回读。

## 逐点费用上界

取 \(w,k,g,i\ge0\)，代入主稿时 \(g=|\nabla f|^2,\ i=r^{-2}\)（物理测度下几乎处处）。冻结目标原文如下。

```lean
∀ (w k g i : ℝ), 0 ≤ w → 0 ≤ k → 0 ≤ g → 0 ≤ i → let d := 3 * w * g + w ^ 2 * i - (if k < w then (3 * w - k) * g + w * (w - k) * i else 0); 0 ≤ d ∧ d ≤ k * (3 * g + w * i)
```

工作区保存的证明体如下。

```lean
intro w k g i hw hk hg hi
dsimp only
split_ifs with h
· constructor
  · nlinarith only [mul_nonneg hk hg, mul_nonneg (mul_nonneg hk hw) hi]
  · nlinarith only [mul_nonneg hk hg]
· have hwk : 0 ≤ k - w := sub_nonneg.mpr (le_of_not_gt h)
  constructor
  · nlinarith only [mul_nonneg hw hg, mul_nonneg (sq_nonneg w) hi]
  · nlinarith only [mul_nonneg hwk (add_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 3) hg) (mul_nonneg hw hi))]
```

| 项目 | 可恢复值 |
| --- | --- |
| 研究与快照范围 | `NS_INTERACTION_DEV_V01`，历史恢复分支，周期瞬时场契约 |
| 契约 | `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5` |
| 研究 head | `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9` |
| 形式核验器 | `79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5` |
| 工作区 | `ws_d76df68520c74ac1a148c7b64c8bdef7` |
| 目标准备任务 | `lean_a8e98a4ecf4c4bad88d44a3d5a967fb8` |
| 修订 | `c92fc467a51eb853ea91b9ef9843b334f284d9046f74f68d9b5547d6b6cd1b0c` |
| 探索编译任务 | `lean_d89f94dd1c1d4ea692e4fc52a9b5e01d` |
| 正式任务 | `lean_c3775e604b4b4a5fa9aba8fdbee33749` |
| 正式尝试 | `attempt_152465dc778a4d0e8f135e4ee667d40d` |
| 生成的候选源码 SHA-256 | `c629636fe24ce9c7e4b22a77d79b62c912a0f09db6a5a737040c346934b374a6` |
| 冻结目标摘要 | `9eeefa0b73e5ef207fc478b13ffececfe67dfe7ead5e88450a22200384368e4d` |
| 正式验收证据标识 | `18cd17804d750a10f2e885fa2ceeb09c9c61cc7de1f3b087c946174326687eaa` |
| 状态与依赖 | `verified-lemma`，回读时 `current=true`；实际公理 `Classical.choice`、`Quot.sound`、`propext` |

首次准备使用整体 `Mathlib` 导入，安装的编译库缺少聚合模块，该准备任务 `lean_e4509409281c4735a1913a2062653658` 为 `unverified`。改用表中工作区及现有四个具体模块后，正式任务在独立重建和两次内核重放中通过。正式回执只覆盖上述冻结命题，`consumer_binding_status=not-established`，`debt_settlement=false`。研究状态、契约和前沿初读同头。服务记录的五项根义务仍开放。

## 有理数复算与解析缺口

运行 `python check.py`，使用 Python 标准库精确分数。256 组逐点算例包括等于阈值、零梯度与零场。460 个非零截断的有限加权剖面核对 (1)–(3)，含常值剖面对 (3) 的取等。每个剖面再用三个阈值变化率和有符号反应核对隐式微分、时钟项及 (6) 的校正方向，共 1,380 组。有限剖面上的动力学仅为指定的带符号反应和角向衰减。[复算脚本](check.py)

旋流 PDE 的积分恒等式、统一前缀误差、#416 的时空伴随接线及 \(1/8\) 必要条件使用主稿的手工解析。没有运行 NS 时间演化。这些分析以及实际高振幅配对的上界仍需独立研究或复核。
