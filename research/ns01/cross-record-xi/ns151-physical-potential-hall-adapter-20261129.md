# NS-151 物理势到 Hall 的桥接审查：同父增长与尺度裕量塌缩

研究日期：2026-11-29（Asia/Shanghai）。  
任务：NS-01 / XI-FIRST-SINGULAR-DISJOINT-GROWTH-01（source-owned form）。  
基准：BRK main 082d4a229aa063cd1c8fca4562f42ef79ce74f4a；直接数学输入为 [NS-151](../radial-stretch/NS-151-radial-dissipation-potential-20261129.md) 的 151D，历史接口为 [NS-150](../radial-stretch/NS-150-stage-audit-fresh-birth-20261129.md)，Ξ 消费者见 [cross-record-xi v0.11](README.md)。

本工件只做一个有界桥接审查：把 NS-151 的条件同父末端物理势抽取放进有限 Hall／Ξ 账本，判断它是否已经支付 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01。结果是一个精确的中间结论：

> NS-151 已在假设首次奇异的同一个真实父解上给出严格时间不交、物理载体不重复且加权势需求发散的事件族；但相对于有限物理耗散测度，它的 Hall 裕量必按事件末端尺度趋零。若按末端尺度重新归一化载体，Hall 可恢复，而总归一化预算必发散。

因此这是一个真实 same-parent、source/transport-generated、weighted-query Hall-collapse survivor；不是 AH95–96 的 reciprocal-\(\Xi\) growth，也不是满足完整 AH 条件的 Hall-collapse realization。

证据等级：手工解析推论与消费者审查；未 Lean、未独立专家复核、未 core/BRK binding。

## 1. 冻结对象与假设

采用 NS-151 的全部作用域。假设存在同一真实三维全空间光滑轴对称无外力 NS 父解，在 \([0,T_\star)\) 正规而 \(T_\star<\infty\) 为首次不能续解时刻。这里是假设奇异后的必要条件，不是奇异解构造。

记 NS-151 的有限物理主导测度为

\[
d\mu_\sharp
=
\nu\bigl(|S|+|U\eta|\bigr)\,d\bar x\,dt,
\qquad
\mu_\sharp([0,T_\star)\times\mathbb R^3)\le E_0,
\]

其中 \(S=\partial_z(f^2/r)\)，\(U=b^r/r\)，\(\eta=\omega^\theta\)。该测度由同一父解的实际 source 与 transport 项生成，并由同一物理耗散控制；它不是 AH95 的父耗散测度，也不是 signed work。

NS-151D 给出严格时间不交区间

\[
I_j=[a_j,t_j],\qquad a_j<t_j<a_{j+1},\qquad t_j\uparrow T_\star,
\]

半径 \(h_j\downarrow0\)、接收尺度 \(R_j\downarrow0\)，以及

\[
E_j
=
I_j\times\{r<h_j\},
\qquad
m_j=\mu_\sharp(E_j),
\]

使

\[
m_j\le \varepsilon_j\nu^2h_j,
\qquad
\sum_jm_j\le E_0,
\tag{A}
\]

并对记录依赖的核

\[
K_j(s,r)
=
K_{R_j}(t_j-s,r)
\]

有

\[
q_j
:=
\int_{E_j}K_j\,d\mu_\sharp
\ge c_\star\nu^2.
\tag{B}
\]

此外，令

\[
\rho_j=\frac{2m_j}{c_\star\nu^2},
\]

则 \(\rho_j/h_j\le2\varepsilon_j/c_\star\to0\)，且末端抛物楔

\[
W_j
=
E_j\cap
\left\{
r+\sqrt{\nu(t_j-s)}<\rho_j
\right\}
\]

满足

\[
\int_{W_j}K_j\,d\mu_\sharp
\ge \frac{c_\star}{2}\nu^2.
\tag{C}
\]

本工件不改变上述量词次序。特别地，\(R_j\) 在 NS-151D 中于 \(a_j\) 之后选取，不能免费恢复 NS-150B 对任意预设 \(R_j/h_j\) 的全部自由度。

## 2. 定理 A：真实同父加权需求增长

定义无量纲势需求

\[
d_j=\frac{q_j}{\nu^2}.
\]

由 (B)，

\[
d_j\ge c_\star,
\qquad
\sum_{j=1}^{\infty}d_j=\infty.
\tag{2.1}
\]

这不是由标签复制制造的发散：

1. 所有 \(E_j\) 属于同一真实父解；
2. \(I_j\) 严格时间不交，因此 \(E_j\) 两两不交；
3. 每个 \(q_j\) 使用该事件自己的真实终端 \(t_j\)、接收尺度 \(R_j\) 和 NS-151 核；
4. \(\mu_\sharp\) 是同一父时空测度，没有为每个记录重新注入一份物理耗散。

所以 NS-151 已经给出一个真实 same-parent、source/transport-generated、physical-carrier-disjoint 的无限 weighted-query family。它比一般标量超稀疏账本更接近当前主轨，但其需求是 \(q_j\)，不是 \(\Xi_j^{-1}\)。

## 3. 定理 B：相对于原物理测度的 Hall 裕量必塌缩

对任意有限非空指标集 \(J\)，以原物理载体 \(E_j\)、父测度 \(\mu_\sharp\) 和势需求 \(q_j\) 定义尺度化 Hall 比

\[
\eta_\sharp(J)
=
\frac{
\mu_\sharp\!\left(\bigcup_{j\in J}E_j\right)
}{
\sum_{j\in J}q_j
}.
\tag{3.1}
\]

由于 \(E_j\) 两两不交，

\[
\eta_\sharp(J)
=
\frac{\sum_{j\in J}m_j}{\sum_{j\in J}q_j}.
\tag{3.2}
\]

特别对 singleton，

\[
\eta_\sharp(\{j\})
=
\frac{m_j}{q_j}
\le
\frac{\varepsilon_jh_j}{c_\star}
\longrightarrow0.
\tag{3.3}
\]

对前 \(N\) 个事件，

\[
\eta_\sharp(\{1,\ldots,N\})
\le
\frac{E_0}{Nc_\star\nu^2}
\longrightarrow0.
\tag{3.4}
\]

因此不存在与事件无关的正尺度常数 \(\eta_0\)，使所有有限族满足

\[
\mu_\sharp\!\left(\bigcup_{j\in J}E_j\right)
\ge
\eta_0\sum_{j\in J}q_j.
\]

这不是 carrier overlap：载体已经严格不交。塌缩完全来自记录依赖核 \(K_j\) 把有限物理质量放大成临界势需求。换言之，NS-151 在原物理货币上支付了 NONDUPLICATION，却没有支付 SCALE-UNIFORM DEMAND BINDING。

比值 \(\eta_\sharp\) 具有长度量纲，并在 NS 自然缩放下按长度缩放；本结论不能冒称 AH 的无量纲 Hall 常数已经塌缩。它精确说明：任何到 AH 的桥必须提供一个合法的事件尺度归一化，并证明归一化后的共同父预算仍有限。

## 4. 定理 C：末端核心半径给出精确的“恢复 Hall／失去有限预算”二选一

由 \(\rho_j=2m_j/(c_\star\nu^2)\)，

\[
\frac{m_j}{\rho_j}
=
\frac{c_\star}{2}\nu^2.
\tag{4.1}
\]

而 (C) 给出

\[
\int_{W_j}K_j\,d\mu_\sharp
\ge
\frac{c_\star}{2}\nu^2.
\tag{4.2}
\]

因此若把每个事件的保证阈值需求冻结为

\[
d_j^0=\frac{c_\star}{2}\nu^2,
\]

则以 \(\rho_j^{-1}\mu_\sharp\) 作为尺度归一化载体时，恰有 \(\rho_j^{-1}m_j=d_j^0\)。这只支付 NS-151 保证的阈值需求，不是对可能更大的实际 \(q_j\) 给上界。可是

\[
\sum_j\frac{m_j}{\rho_j}
=
\sum_j\frac{c_\star}{2}\nu^2
=
\infty.
\tag{4.3}
\]

故有精确二选一：

- 使用原物理测度 \(\mu_\sharp\)：总预算有限、载体不交，但 Hall 裕量趋零；
- 使用事件尺度归一化测度 \(\rho_j^{-1}\mu_\sharp\)：每个事件的保证阈值支付恢复，但共同父总预算发散；实际 \(q_j\) 若更大仍需额外支付。

这解释了为什么

\[
\sum_j q_j=\infty,
\qquad
\sum_jm_j<\infty
\]

不产生矛盾。末端核不是一份新的有限物理容量；它是对同一有限容量施加的无界记录依赖权重。

## 5. 与 Ξ 层析公式的关系

cross-record-xi v0.11 的消费者要求同一 source-owned AH occurrence family \(\mathcal O_\star\) 满足

\[
\sum_{o\in\mathcal O_\star}\Xi(o)^{-1}=\infty
\]

并在同一 family 上保留 AH95–96 的统一 finite Hall lower bound。

NS-151 目前只给

\[
\sum_j\frac{q_j}{\nu^2}=\infty.
\]

二者之间没有已证比较。尤其尚未证明

\[
\Xi(o_j)^{-1}
\gtrsim
\frac{q_j}{\nu^2},
\]

也没有把 \((I_j,t_j,R_j,h_j,\rho_j,K_j)\) 识别为 AH95–96 的 physical collision record、阈值对、first-hit window 或 \(\Xi=\Lambda L\)。

反过来，若直接定义一个新符号令其倒数等于 \(q_j/\nu^2\)，只是重命名消费者；(3.3)–(4.3) 已证明这种重命名不能同时继承有限物理 Hall 支付。它不能记作 XI-FIRST-SINGULAR-DISJOINT-GROWTH-01 已完成。

NS-151 的事件选择还依赖 limsup、任意 \(\varepsilon_j,h_j\) 及递归时刻。严格时间不交保证本次物理预算不重复，却没有给出跨不同合法抽取的 canonical occurrence identity。v0.11 的 source-provenance lift 与 replay-anchor descent不能自动把这些新事件识别为原 AH occurrences。

## 6. 精确桥接义务

将本轮新义务记为

\[
\textbf{XI-NS151-TO-AH-SCALE-RECORD-BRIDGE-01}.
\]

它至少需要同时支付：

1. **对象绑定：**从 NS-151 事件得到真实 AH physical occurrence \(o_j\)，而非只因都含“source／window／scale”字样就视为同一对象；
2. **需求比较：**证明 \(q_j/\nu^2\) 与 \(\Xi(o_j)^{-1}\) 的足够方向比较，且常数独立于 \(j\)；
3. **尺度归一化：**解释 \(\rho_j\)、\(R_j\)、\(h_j\) 中哪一个进入 AH 的 \(\Lambda,L,B\)，并防止 (4.3) 的归一化总预算发散；
4. **同族支付：**比较后的 divergent demand 与 AH95 的 payment window 必须属于同一 occurrence family；
5. **选择保守性：**不同 NS-151 合法抽取之间不能通过稀疏化、重复或重新选终端改变 demand 的收敛类型；
6. **消费者绑定：**绝对物理势必须绑定到 AH 的实际 consumer；大 \(|S|\)、大 \(|U\eta|\) 或大 \(q_j\) 本身不是 signed radial work、badness 或 first-hit collision。

任何一项缺失，都只能得到 source-potential growth，不能得到 reciprocal-\(\Xi\) growth。

另一条合法出口是证明真实 signed source/transport 相位在大部分 NS-151 事件中抵消，使剩余正事件拥有由原物理测度直接支付的统一尺度成本；这仍需同父、同族与选择保守性，不能由绝对值势自动推出。

## 7. 证据、预算与历史边界

本轮定理 A–C 是 NS-151D 的直接解析推论，使用的新增数学只有不交可加性和有限 Hall 比的定义。无需为此新建 Lean 任务；这不把 NS-151 的 PDE 核估计升级为形式证书。

在线 BRK 研究仍为 NS_INTERACTION_DEV_V01：

- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；
- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- scope：normalized periodic smooth instantaneous fields，不含本轮真实全空间 first-singular history；
- consumers、payments、verified results 为空；
- consumer-control、commutator、joint-budget、scale-uniformity、formal-binding 五项根义务仍未单独认证；
- mathematical bound mapping、real dynamics、infinite scale 与 cross-object binding 未建立。

因此本轮不提交生产 BRK candidate，不结清任何债务。它对 BRK 的意义只是定位：raw \(\mu_\sharp\) 的不交可加性对应 joint-payment 候选，而 \(K_j\)／\(\rho_j\) 的记录依赖放大正是未付的 scale-uniformity 与 consumer binding。

## 8. 裁定与下一动作

本轮裁定为：

\[
\boxed{
\begin{array}{c}
\text{NS-151 gives genuine same-parent disjoint weighted-query growth},\\
\text{the raw physical carriers are nonduplicated and have finite total mass},\\
\text{but their Hall margin against the weighted demand tends to zero},\\
\text{and scale normalization restores payment only by making the parent budget infinite}.
\end{array}
}
\]

所以 NS-151 是当前主桥的一个真实、条件性的 Hall-collapse mechanism，但不是“满足完整 AH 条件”的 Hall-collapse realization。Ξ v0.11 的主目标不变。

下一项只做有决定性的比较：从 AH95–96 原定义中提取 \(\Lambda,L,B,\Xi\) 与 physical window 的精确尺度，测试是否存在不经过 \(\rho_j^{-1}\mu_\sharp\) 发散预算的 NS-151→AH 映射。若没有该对象级比较，不继续把径向势增加为新的代理范数；若比较必然带 \(1/\rho_j\) 或等价无界权，则记录为该桥的尺度失败，而不是继续宣称 growth 已接近闭合。
