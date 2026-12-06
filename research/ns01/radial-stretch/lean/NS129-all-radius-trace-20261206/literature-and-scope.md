# 定向文献与工具链对照

查阅日期2026-12-06（Asia/Shanghai）。本轮只核对直接相关的椭圆平方展开、统一柱面迹路线和实际积分API，没有进行穷尽的新颖性检索。

[Wei 1508.03318v1，Lemma 2.1](https://arxiv.org/html/1508.03318v1) 使用r dr dz，展开L(U)=Omega_z的平方并保留轴端贡献；本轮的辅助A平方展开与之处于同一经典加权椭圆框架。真实Schwartz频率目标、所有端点和源代码的形式连接是本轮工作对象。其原时间解、速度恢复及正则性结论均未因此获得本轮形式认证，不为平方展开认领首次发现。

[Palasek 2610.29012v1，Lemma 3.2、4.1](https://arxiv.org/html/2610.29012v1) 给全半径柱面迹与sqrt(log K)伸展上界，前者使用二维Fourier/Cauchy–Schwarz/Plancherel，后者还处理W积分与外区项。原v0.2的P02复核沿Hankel路线保留精确sqrt2常数。本轮使用L的额外径向项，以实际平方展开、FTC与Young直接得到足够的sqrt3，再保留原需sqrt2输出。这里的算子与经典A型估计不同，未确认sqrt3最优性或现有文献中的首次性，也未形式核验上述论文整体结论。

固定工具链仍为mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` 与Lean4.36.0。沿#279已核过的Schwartz/deriv/复杂范数与半直线FTC接口使用同一版本；另读取该提交的实际[Bochner/Set](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Bochner/Set.lean)与[Bochner/Basic](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/Mathlib/MeasureTheory/Integral/Bochner/Basic.lean)：`setIntegral_mono_set`要求实际IntegrableOn、在大集合上非负及a.e.包含，本证明逐项支付；`integral_mono_ae`比较尾积分时也保留双方可积性。具体固定源Git blob与内容哈希见literature-source-index.json，非浮动网页推断。

Hankel变换与本轮直接实变量路线提供两种解析入口，不产生两份独立同行证据。原三消费者/完整记录的定量恢复下界沿原稿范围，本轮未重做其新颖性审查；原解析闭合候选地位不变。
