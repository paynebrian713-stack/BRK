# AH131 输运扣除究竟支付什么：压力、查询消费者与选根

日期：2026-11-28（Asia/Shanghai）。初始 main `92888f23017f4c9fc52f4b2c39aa21b0c7ec5b4b`；集成基准 `347b5ea0490441c2bac40b6df53397caf2a92850`，保留并行径向 NS-138 记录。接续 [热损失与压力审查](heat-loss-root-and-pressure-audit-20261128.md) 和 [AH25／AH131–133 Hall 接口](ah25-ah133-hall-dual-adapter-20261128.md)。保持 XI-FIRST-SINGULAR-HALL-DUAL-01；本篇只支付一个实际公式 adapter，不计为 Hall 下界或新的主任务完成。

## 1. 来源及本次恢复边界

本轮亲自读取用户给出的 AH25.md §12–16，SHA-256 `93928bdedb11ab855d6985e1692d8af7fe7a89ff78736ba6bbb72761b2b34982`，以及 REC-AH-04B 中 AH131 卡片第338–437行，SHA-256 `f5590c432330c6acf4f132a19b6cc724fbd5a1a75fbb527ac690e423d36ccbfc`。还读取了 AH93–96 恢复卡的 first-hit／root 限制相关段落。

仓库 Hall 接口另登记了 AH131 原回复20,000字符截断前缀及其指纹；本轮没有重新取得那个原回复，不能把该登记说成亲自读完原聊天。恢复卡明确给出 V=Z+c、Q=P div(V⊗V)、R=Q−d*·∇V 及 pair/address 分解；没有在已读材料中找到允许任意替换 first-hit root、并保留整个 source quotient 与支付区域的定理。

以下固定物理全空间、单位黏性，u 为正规区间上的光滑有限能量散度自由 NS 解，具有足够衰减和强解正则性以允许分部积分。P 为全空间 Leray 投影。时间依赖的常空间向量 d(s) 只是输运参数；不是任意空间向量场。将本篇物理公式绑定到 AH131 的移动归一化 chart，仍需原时间 Jacobian、尺度、漂移和测试权重 adapter，不能静默省略。

## 2. 常空间输运不改变压力源

取通常压力 p，满足

\[
-\Delta p=\partial_i\partial_j(u_i u_j),\qquad
Q=P[(u\cdot\nabla)u]=(u\cdot\nabla)u+\nabla p.
\]

对任意 d∈R³，div(d·∇u)=d·∇div u=0，故

\[
\boxed{R_d:=Q-d\cdot\nabla u
=P[((u-d)\cdot\nabla)u]
=((u-d)\cdot\nabla)u+\nabla p.}\tag{1}
\]

特别是 div[((u−d)·∇)u]=∂_iu_j∂_ju_i，与 d 无关。按同一个衰减压力规范，压力只差一个空间常数，梯度完全相同。最优选择 d* 不改变这个等式。它扣除常输运方向，不是把压力从真实源中删掉。

若 d∈L¹([r,t])，令 D'=d，采用有限能量 owner 的纯平移

\[
\widetilde u(y,s)=u(y+D(s),s),\qquad
\widetilde p(y,s)=p(y+D(s),s).
\]

则

\[
\partial_s\widetilde u
=\Delta\widetilde u-\widetilde R_d,
\quad
\widetilde R_d=((\widetilde u-d)\cdot\nabla)\widetilde u+\nabla\widetilde p.\tag{2}
\]

这里没有减去常速度，故 owner 仍在 L²，也不需要引入 d' 加速度项。不能将 u−d 当作全空间有限能量 owner。canonical best transport 是否具有所需 L¹ 时间控制，仍须独立检查；逐切片存在最小二乘解不自动给出该控制。

## 3. 上轮压力余项的精确 residual-query adapter

在平移 frame 中取固定 Schwartz 散度自由测试 η，令 η_s=e^{(t-s)Δ}η，S_s=Sym∇η_s，q_η(w)=−∫wᵀS_ηw。对(2)实际求导得到

\[
\boxed{
q_\eta(\widetilde u(t))-q_{e^{(t-r)\Delta}\eta}(\widetilde u(r))
=\mathcal V+2\int_r^t\!\int\widetilde R_d\cdot(S_s\widetilde u),
}\tag{3}
\]

其中 V=2∫∫∂_k ũ_i ∂_k ũ_j(S_s)_{ij}，|V|≤2||S_η||∞∫||∇u||²。证明与上轮热测试分部积分相同：ũ_t=Δũ−R̃_d 在 −∫ũᵀS_sũ 的导数中贡献 **+2**∫R̃_d·S_sũ；测试反向热方程消去 Laplacian 测试项。

展开(1)可核对

\[
2\int\widetilde R_d\cdot S_s\widetilde u
=-\int\widetilde u_i\widetilde u_j(\widetilde u_k-d_k)\partial_k(S_s)_{ij}
-2\int\widetilde p\,\partial_i(\widetilde u_j(S_s)_{ij}).\tag{4}
\]

因此压力没有消失，但输运与压力可以**精确合并**成残差 R_d 对消费者 S_s ũ 的查询。这比逐项粗估压力更明确；它不是余项已经小的证明。

AH131 的既有 residual work 消费者是 G_Θχ_R Z，而(3)需要 S_sũ。二者没有被证明相同，且后者不必散度自由。不能拿一个消费者上的 work 下界，替代另一个消费者上的小误差或上界。

## 4. Gaussian best transport 的正交性与测度转换

给定正 Gaussian 密度 g，令 Y=L²(g dx;R³)，T d=d·∇V，假设 Q、∂_iV∈Y。若 d* 是在全部 R³ 上最小化 ||Q−Td||²_Y 的 minimum-norm 解，则有限维最小二乘给

\[
R=(I-\Pi_T)Q,\qquad
\langle R,\partial_iV\rangle_Y=0,
\quad \Pi_T=\text{到 span}\{\partial_iV\}\text{的正交投影}.\tag{5}
\]

证明：沿每个常向量方向对目标二次式求导，得到 T*(Q−Td*)=0；有限维 range(T) 闭，故为正交分解。若原允许集另有限制，应改用其变分不等式，不能直接套用(5)。本篇没有补造未恢复的允许域。

对一个原本按 dx 配对的实际消费者 ω，正确转换是 ψ=ω/g。只有 ψ∈Y 时，才能写

\[
\int R\cdot\omega\,dx
=\langle R,\psi\rangle_Y
=\langle R,(I-\Pi_T)\psi\rangle_Y.\tag{6}
\]

所以正交性只删除 derivative span 的测试分量，不删除一般的压力／应变消费者。对 AH131 的 ω=G_Θχ_R Z，固定有限紧支撑 cutoff 和光滑场使 ψ 有定义且平方可积，但 R→∞ 时没有自动的统一界。对(3)所需 ω=S_sũ，新的消费者容量为

\[
\|\psi\|_Y^2=\int\frac{|S_s\widetilde u|^2}{g}\,dx.\tag{7}
\]

仅有 S_s 有界、ũ∈L²，甚至仅说测试为 Schwartz，均不保证(7)有限；Gaussian 逆权重不能忽略。这里不把物理 Leray 投影误当成 Gaussian 正交投影，它与 Π_T 是不同算子。

若(5)–(7)逐时合法且相关函数可测，记（g、Y、Π_T 均可随时间变化，以下省略时间下标；拟合测度必须与场和 d 一同拉回。不能在平移场以后擅自沿用未平移的 Gaussian 度量并宣称原 d 仍然最优）

\[
A_R=\int_r^t\|\widetilde R_d\|_Y^2ds,\qquad
C_\perp=\int_r^t\|(I-\Pi_T)(S_s\widetilde u/g)\|_Y^2ds.
\]

则由(3)、(6)及 Cauchy–Schwarz，

\[
\boxed{|\text{实际 native 查询差}|
\le2K D_{[r,t]}+2\sqrt{A_R C_\perp}.}\tag{8}
\]

这个条件性上界没有修改消费者，只把同一个查询精确改写。AH131 PAIR-RICH 给的是 residual action **下界**，不能用它证明(8)右侧小；C_perp 的适用性、统一性及实际 chart 绑定也尚未支付。这里没有获得真实 NS 小误差证书。

## 5. owner/address 分解为何仍须保留

对 AH131 的 V=Z+c、F=Q−c·∇V、R=Q−d·∇V，有 F=R+(d−c)·∇V。固定空间常量 c、d 和紧支撑权重 w=G_Θχ_R，直接分部积分得

\[
\boxed{2\rho\int w Z\cdot F
=2\rho\int w Z\cdot R
-\rho(d-c)\cdot\int|Z|^2\nabla w.}\tag{9}
\]

Z 不必全空间 L²，因为这里保留紧支撑权重；真正 pair owner 是 V。式(9)是 actual work 的精确分解。恢复卡将该 work 与 corner Σ 联系时另有已登记 o(1) 误差，不把 corner 等式升级成无误差等式。

这核对了 AH131 的 address flux 符号。改变 d 只会在 residual work 和 address flux 之间重新分配；丢掉后一项会改变实际查询。无额外支付，不能把这种迁移记为结清。

## 6. 选根：实际支付了一层，但不是整条记录

AH25 对同一物理父历史给出 U_v(t,r) 和 two-copy evolution U_v^(2)。由半群组合，对 r₁<r₂<t，

\[
\Theta(t,r_1)=\bigl(U_v^{(2)}(r_2,r_1)\bigr)^*\Theta(t,r_2),\qquad
\Theta(t,r_i)[v(r_i)\otimes v(r_i)]=q_\eta(v(t)).\tag{10}
\]

因此任意这样的根时刻确实可作为**同一终端 token 的精确 pair 表示**；不是完全没有选根定理。此结论来自 AH25 已有恒等式及其组合，不需要新的 good-root 假设。

但(10)没有保证回拉测试落在新根的 native catalogue，也没有保证原 first-hit clock、moving cutoff、source quotient、Xi、需求和 payment region 被保留。上轮由耗散平均得到的是“某个正测度 root 集存在好点”；尚缺原合法记录 root 集含有这样的好点或具有正测度，以及此 root 改写的记录／预算 adapter。不能据 terminal scalar 不变就宣布它是整个记录的 authorized replay。

因此已付的是 pair-token 的根组合律；未付的是 native consumer 与 Hall carrier 的根迁移。也不把有限兼容表中的 history=true 当作这条实际无限历史迁移证书。

## 7. 验收范围与下一责任

本轮解析完成：(1)常输运不改变压力源；(3)–(4)真实 NS 的压力／输运余项精确绑定到 R_d 查询；(5)–(8)给出 Gaussian quotient 的正确消费者与逆密度容量；(9)核对 residual/address 守恒；(10)区分精确 pair 选根与整记录 replay。这不是新的 first-singular PDE 上界，也不是 Hall 进展计数。

证据为手工解析／未 Lean／未独立同行复核／未 core binding。没有数学数值实验或新证书；原 AH131 全回复未恢复，当前结论只按明确来源和前件使用。BRK state／contract／frontier 本轮同 head 为 `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`，契约 `4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`，revision 1；五项根义务仍未 individually certified。其周期瞬时有限契约未扩展到本文全空间历史。

下一项可执行责任已具体化为：在原 AH131 chart 和测试权重上计算(3)消费者 S_sV 的实际 pullback，检查(7)是否可用；若要截断它，必须保留实际压力／Hodge 尾项，再判断该消费者是否受 AH132–133 的已有 work capacity 支付。同时核对 root adapter 的原允许域。不能再以“best transport 已经最优”直接删压力，或只对裸 Z／原 corner 测试有界就宣称这个新查询已支付。Hall 的 common parent carrier、record map、demand binding 与 joint nonduplication 继续开放。
