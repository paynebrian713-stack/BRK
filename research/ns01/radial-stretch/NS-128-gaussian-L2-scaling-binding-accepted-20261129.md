# Gaussian 前三阶轴向输入的 L² 与缩放绑定证书

2026-11-29。整合基准 main c1bbdcb1ce4a73bca684af282ebfb61bfe68a805。接续[实际缩放积分证书](NS-128-gaussian-scaling-accepted-20261129.md)，本轮实际证明原来单独开放的可积性与导数绑定，不改变原论文静态对象类或minimax量词。

## 精确目标

A(z)=exp(−z²)、A_l(z)=A(z/l)。对每个l>0及n∈ℕ、n≤2，实际接受：
1. iteratedDeriv n A_l 属于 MemLp 2 Lebesgue；
2. 其实际平方函数 Integrable；
3. 实际平方积分等于 l/(l^n)² 乘基准实际导数的平方积分。

完整冻结命题：
```lean
∀ (l : ℝ), 0 < l → ∀ n : ℕ, n ≤ 2 → MeasureTheory.MemLp (iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2)))) 2 MeasureTheory.volume ∧ MeasureTheory.Integrable (fun z : ℝ => (iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2))) z) ^ 2) ∧ (∫ z : ℝ, (iteratedDeriv n (fun x : ℝ => Real.exp (-((x / l) ^ 2))) z) ^ 2) = (l / (l ^ n) ^ 2) * (∫ z : ℝ, (iteratedDeriv n (fun x : ℝ => Real.exp (-(x ^ 2))) z) ^ 2)
```

取l=1给基准A、A′、A″的L²归属；对l=δ⁻⁴，n=0/1/2的积分缩放因子分别是δ⁻⁴、δ⁴、δ¹²。本次目标使用真实迭代导数，证明内部实际计算A′=−2zexp(−z²)、A″=(4z²−2)exp(−z²)，不是把三个形式函数的可积性冒充真实导数可积性。

证明在现行Mathlib中重证所有自然幂Gaussian的MemLp2，再以线性组合取得基准三函数；真实链式导数、非零尺度的可积性换元与平方积分换元支付缩放。没有把待证L²/范数界加入假设，也未把旧task ID当作可导入的Lean定理。本证书没有显式陈述Lp.toLp商类范数等式，后续涉及该API时仍须具体接入；本轮完成的是实际函数、可积性和平方积分的合取绑定。

## 实际核验与复算

- workspace：ws_6f18006e94814042a188de8f808ba325；prepare：lean_c2afe5e54e5d48dda2b75616b5d404b2，goal-prepared。
- revision：56559d08061a58bfafa1824fd1d08bc900ebfd17c424e08badb78f39ec283786。
- 首两份explore lean_6be2182406d848228b62055a4415b44c、lean_6306da9fb19d425d8b9a977b30e298e1失败，分别涉及simp无进展、iteratedDeriv 0未展开，以及函数相等需外延；读取实际日志后修正表达，不改命题或前件。
- 成功explore：lean_fa0e30574ce743248cc16a7d03d6e873，exploration-compiled，单独不是证书。
- formal：lean_4ef2793a79604f8692e36b76866ee7d8；attempt：attempt_7190bf8a243447b5a873e93ffd08d52e。
- 实际回读verified-lemma/current=true，acceptance_committed=true，debt_settlement=false；正式五阶段均exit_code=0。
- 实际公理依赖Classical.choice、Quot.sound、propext；无sorryAx或新增自定义数学公理。
- formal wall=142.46799999999985s、user CPU=41.25s，非全部研发成本。

已实际read_lean_artifact、base64解码并逐字节SHA-256核对：
- [Candidate.lean](evidence/gaussian-L2-binding-20261129/Candidate.lean)：2087c38f2ea708b602be718625a2dbd6eeefb51def1fa2757b7a50b5cb00dd6f。
- [FrozenBase.lean](evidence/gaussian-L2-binding-20261129/FrozenBase.lean)：7593fe16edd58e9fe1141eac402c61c83cb72dcb196e8f6c1db9ca7694379049。

checked_statement 为BRKWorkspace.target；已回读冻结定义，与上述实际合取目标一致。
acceptance evidence identity：2f4b385cda78846c2ce5ad0fb8acddb79e720a03526cecf3ca5724020057826e。
target digest：961ccd59b192b7cbce7ad8c68325da7d8058571cdd584c39efb9e9bf9ab50404。
audit SHA-256（正式回执提供，未下载完整审计文件）：9c54423727e40b288e61335e3026e66170d83197cded30977198272db2e0a823。
verifier fingerprint：79db2a2c18e419176db2f4b09806b35162f8f4192ebd0e205b6e91709d66d6f5。
Lean4.36.0，Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842。核验重放候选及冻结模块，未从头重验全部Mathlib；未声称提取最小依赖图。阶段日志哈希来自回执，本文仅下载核对两个必要源码。

## 运行策略与研究边界

本轮预算接口实际返回continuous-research，累计执行上限不再强制，单次wall/CPU限制及使用计量保留；该状态由实际服务返回，本会话未修改策略或重置使用量。仍采用本次有限目标，不据此自动扩大到整篇形式化。

state/contract/frontier 仍同NS_INTERACTION_DEV_V01 head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9，生产周期瞬时场域、消费者/预算映射与五项未认证根义务不变。正式接受是新独立数学命题，不结清NS、Ξ或BRK债务，不确认原创性或独立同行评审。

本轮补上了原前三阶轴向Gaussian输入的L²归属与真实导数/缩放平方积分绑定。NS-128仍剩实际D_*、V_*、BV_*等包络及P03函数构造连接；NS-129仍剩真实五项残差及两个独立平方范数的完整形式组合。下一有限目标应为这些具体Gaussian多项式包络的L²及预算，避免重复认证通用乘积引理。并发Ξ主轨依最新STATUS保留，本轮不改其数学结论。
