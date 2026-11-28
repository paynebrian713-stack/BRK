# Gaussian 平方矩的直接原函数证明与待验收目标

2026-11-29。基准 main bd16e2a538bcd82d2c58544cc70c52eaaeec4ba3。接续[Gaussian 多项式 L² 当前证书](NS-128-gaussian-l2-accepted-20261129.md)。本轮完成所需平方矩的直接解析推导和 Lean 候选源码；正式验收因共享批次尝试数耗尽而未启动。未取得新的形式证书，不将工作区登记当作内核冻结完成。

## 直接解析证明

令 H(z)=(2−4z²)e^{-z²}、E(z)=e^{-2z²}、P(z)=(z−4z³)E(z)。直接求导：
\[
 P'(z)=(1-16z^2+16z^4)E(z)=H(z)^2-3E(z).
\]
P、P′、H² 均为有限多项式乘衰减 Gaussian，实际绝对可积；P 在两端趋零。故在整实轴积分，
\[
 \int_\mathbb R H^2
 =3\int_\mathbb R e^{-2z^2}
 =3\sqrt{\pi/2}>0.
\]
这里积分使用 dz，不含角向因子2π。这直接给 m 的精确值与正性，不把待证值加入假设，也不从数值积分推断精确值。与先求二、四阶矩相比，该证明仅需一个实际原函数和 Gaussian 基础积分。

本轮用标准库 Fraction 检查 P 的多项式系数求导与 −4z 乘积项，得到[1,−16,16]，与 H²−3E 的系数完全一致。此有限代数复算只辅助发现符号错误；解析全称论证如上，尚未形成形式接受。

## 原冻结规格对应的待验目标

~~~lean
(∫ z : ℝ, ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2))) ^ 2)
  = 3 * Real.sqrt (Real.pi / 2) ∧
0 < (∫ z : ℝ, ((2 - 4 * z ^ 2) * Real.exp (-(z ^ 2))) ^ 2)
~~~

请求 imports 为 GaussianIntegral、L2Space、IntegralEqImproper。已读本地锁定 Mathlib 中的 integrable_rpow_mul_exp_neg_mul_sq、integral_gaussian 和 MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable 的实际声明。后者在原函数和导数均可积的前提下，真实证明整轴导数积分为零，因而不必再引入抽象端点假设。

[完整待验 Lean 源码](evidence/gaussian-moment-20261129/Moment-proposed.lean) 按上述路线写成。文件是提议源码，未编译、未保存为远程 proof revision、未执行 explore/formal。后续仍可能需要语法、导入或战术修正。该源码由标准 Mathlib 引理重证所需可积性；没有把旧工作区 task ID 当作 Lean 定理引用。

## 实际阻塞回执

- research：NS_INTERACTION_DEV_V01。
- workspace：ws_e35786f807c446a49af261908051724f。
- prepare task：lean_2dd2ed2035954ad08f82855b572e7dd2。
- 实际状态：budget-exhausted、current=false、current_attempt=null。
- workspace preparation 同为 budget-exhausted，latest_revision=null。
- target digest：65a08a16aa37359a9d7a85f2c5586961c081cbf61ba19f8d3fa532686adac215。
- budget_context：bd9a1bb25676da0e31c78d912868a47425e109c3a7f719495d0f4fb6b8421b5d。
- batch：m3-dev-1；尝试数12/12，累计 wall约670.248s、user CPU348.125s；本任务尝试数0、wall/CPU均0，确实尚无子阶段运行。
- wall额度2880s、CPU额度2160s仍有余量；真正先触及的是共享 batch_attempts=12。
- 没有为绕过上限更换 research/head/batch、创建重复目标或在宿主直接运行候选。执行配额不是数学预算或数学反例；mathematical_budget_changed=false。

前一份 MemLp 子引理 lean_c58dd4411f1f4c7fb3467a45d6803dd2 本轮回读仍 verified-lemma/current=true。Gaussian 导入修复的先前验收不受本次执行额度阻塞否定。本次三个模块的新增组合则未启动检查，不能声称该组合已通过。

## 范围与恢复动作

state/contract/frontier 刷新一致于 head 945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；五项根义务未单独认证、生产消费者/支付/verified_results为空。新独立子引理不替换生产周期瞬时场契约或原消费者，不结清根债务。

下一项首先由有权限的操作者恢复或补充正式执行额度，再按现有任务/工作区恢复协议处理本次 budget-exhausted 请求，核对 goal-prepared 的真实内核目标后保存候选并 explore/formal。不要在旧批次未恢复时盲目重复提交。当前工具不提供重置批次预算的操作，本轮未改后台配置。

只有拿到本目标 current=true 的正式回执，才把 m 的形式状态改为接受；之后处理实际轴向缩放与具体包络。NS-128/129 整体、全论文、外部同行复核、原创性及 NS/Ξ 根债务仍开放。并发 Ξ 主轨按最新 STATUS 保留。
