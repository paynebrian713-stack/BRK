# XI-NS-GROWTH-01：AH131–133 实际 work 接口与来源版本审查

日期：2026-11-28（Asia/Shanghai）。基准提交：`1553ea739ebe3799f54d89f46f5a3ef8336ff5a6`。本次完成用户提供的六份恢复材料的身份登记及定向原文复核；不声称完成全部历史证明的独立验证。当前消费者仍为 [Ξ v0.3](README.md) 的同父、不重复支付及层析积分发散目标。

## 1. 实际取得的材料与版本纠正

六份文件均已从用户给出的本地位置读取原始字节，完整 SHA-256、字节数和行数见 [来源索引](ah131-133-source-index-20261128.json)。原文件未修改，未把私有原件公开上传。

这些材料是历史恢复卡片及 inventory，不是 Lean 证书，也不能等同于全部原始聊天逐字稿。REC-AH-02B 开头明确说明公式是证明骨架，不重新证明六门；REC-AH-04B 同样说明只恢复旧裁定。文件的 CHAT-EXACT/R0 标签不消除这种材料类型边界；恢复文件的哈希也不是原始助手回复的哈希。

特别地，`NS_RECOVERY_MANIFEST_v0_1.md` 的 basename 是稳定引用；实际头部为 **v1.06，日期 2026-09-04**，并非冻结在 2026-08-31 的 v0.1。该文件共 818563 字节、21276 行。本次只定向核对头部、AH25 inventory、AH131 相关入口及 §107 的后期综合裁定，未审计其中全部路线和依赖。

manifest 的后期语料记录了 current-corpus authorization closure、CKN primary/Q2 subordinate 与 forward-line paused；它也明确区分此类审计停止与 NS 真值／普遍方法不可能。本文把这些作为需登记的历史事实，不当作覆盖本轮用户请求的指令，不自动切换当前消费者，不据此宣布 NS、Ξ 或 fresh-carrier 为假。其所依赖的完整后期 E0 文档未由本轮逐项审计。

## 2. 逐层恢复结果

| 层 | 卡片直接支持的历史内容 | 没有由此得到的内容 |
| --- | --- | --- |
| AH97–98 | dense fan-in；输入侧 Leray 局部化；每条记录的物理支付管；有界重叠抽取不足 | source token 与支付管同址；跨记录统一 Bessel；真实 first-singular fan-in 实现 |
| AH106–107 | fresh-carrier entropy 的条件标准；ordinary Carleson 和二次 arity 不给 fresh branching；smooth periodic shared pump 控制例 | 真实全空间 finite-energy first-singular 新鲜载体、重叠上界及非 Zeno 权重 |
| AH116 | root-left 补给与条件性非零全局 L² source core；root-right shrinking collision 的同步缺口 | source core 自动成为普通极限态的二次源；pair/native bonding；multirow fresh carriers |
| AH131 | 恢复 finite-energy owner；二次 leg 的 AH25 two-copy provenance；pair-work/address-flux 分岔 | 记录等价类、原子计数、统一 Ξ 权重或跨记录累加 |
| AH132 | raw source-spectrum 修订为实际 corner-work 谱；有条件的 damping-effective source action 下界 | root-centered 谱范数自动变成 co-moving state replenishment 或 future-nullity |
| AH133 | exact clock、移动 cutoff/Hermite mixing、CONN/TC 分岔及 one-step endpoint scope | 一个检测阶数或一次 OU endpoint-null 自动推出 SFKE、跨记录新鲜性或 NS 结论 |

这些是本轮恢复的历史声明；除下文写出的局部代数核对外，未把各卡 PAID 标签重新认证成数学证书。

## 3. AH131 的精确类型：owner、source、transport 与 work

REC-AH-04B 第 335–441 行给出 AH131。其核心对象为

\[
V_n=Z_n+c_n,\qquad
Q_n=\mathbb P\nabla\!\cdot(V_n\otimes V_n),\qquad
F_n=Q_n-c_n\cdot\nabla V_n,
\]
\[
R_n^{\mathrm{src}}=Q_n-d_n^*\cdot\nabla V_n.
\]

### 3.1 有限能量 owner 不是可省略的标签

在全空间，若 \(c_n\ne0\)、\(V_n\in L^2(\mathbb R^3)\)，则 \(Z_n=V_n-c_n\notin L^2\)：否则非零常数 \(c_n=V_n-Z_n\) 也属于 L²，矛盾。因此不能把 relative field Z 直接当作 AH25 中的全局有限能量 pair owner。

二次 leg 是 \(Q_n\) 及其指定的 two-copy adapter；整个 \(R_n^{\mathrm{src}}\) 还含依赖 selector 的输运减项。不能仅因出现二次源就把 residual、address flux、query 和离散事件一起当成同一种 pair token。

### 3.2 一个可独立核对的实际 work 分解

省略 n。假设 c、d* 在空间上为常向量，函数足够正则，\(\chi_R\) 为光滑紧支撑 cutoff；所有以下积分存在。允许 d* 随时间变化，但这里只做空间分部积分。取卡片实际出现的测试场

\[
\psi_R(\tau,x)=G_{\Theta}(\tau,x)\chi_R(x)Z(\tau,x).
\]

由定义逐点成立

\[
F=R^{\mathrm{src}}+(d^*-c)\cdot\nabla V.
\]

定义本次复核用的两个配对（波浪号用于避免冒充历史原文未展开的定义）

\[
\widetilde W_R=2\rho\int_0^\delta\!\int G_{\Theta}\chi_R Z\cdot R^{\mathrm{src}},
\qquad
\widetilde A_R=2\rho\int_0^\delta\!\int G_{\Theta}\chi_R Z\cdot[(d^*-c)\cdot\nabla V].
\]

于是实际积分满足

\[
2\rho\int_0^\delta\!\int G_{\Theta}\chi_R Z\cdot F
=\widetilde W_R+\widetilde A_R.
\]

又因 \(\nabla V=\nabla Z\)，令 \(a=d^*-c\)，有

\[
Z\cdot(a\cdot\nabla V)=\tfrac12a\cdot\nabla|Z|^2,
\qquad
\boxed{\widetilde A_R=-\rho\int_0^\delta\!\int |Z|^2a\cdot\nabla(G_{\Theta}\chi_R).}
\]

这说明该输运 leg 是对指定 Gaussian/cutoff 的空间通量；它不能仅靠重命名就变为独立的正 quadratic-production payment。这个等式由真实函数代数及实际积分分部得到，不是假设三个自由标量之间的关系。

卡片另外报告 \(\Sigma_n[\chi_R]=W^{BF}_{n,R}+A^{addr}_{n,R}+o(1)\)，且误差对 R 一致。但本包没有逐式展开历史 \(W^{BF},A^{addr}\) 的全部定义、\(\Theta_n\) adapter 与 kinetic correction 证明。因此上述复核配对到历史对象的完整相等关系仍需核对对应原回复／E0；不凭名称直接认定已经绑定。

### 3.3 最佳输运仍需其优化域与度量

卡片称 d* 为 Gaussian source space 中的 canonical best transport，但没有在此段完整写出优化可行集、tie-break 与跨记录数据输送。不能把它自动认作 AH90 的 admissible ball，也不能套用一个未定义的线性 top-eigenvector selector。

还须严格区分：\(d_n^*\) 是输运向量；AH132 的 \(d_n\) 是标量耗散预算。二者不是同一个变量。固定场上的最佳残差存在／唯一，与跨记录统一稳定性是不同义务。

## 4. AH132 必须连同 AH133 使用

卡片给的是 work ownership，而不是 raw source norm ownership。其正量 \(p_{n,m}\) 是 work variation 的分配；不能把 signed net work 和绝对 variation 混为同一支付，也不能从 source 高阶直接推出 state 高阶。

用于审查这类下界的准确对偶机制如下。对一个已定义的非负自伴算子 A 及避开零模的高谱投影 P，若 f、实际测试态 ψ 满足相关定义域／可积性，令

\[
w=\int|\langle Pf,P\psi\rangle|,\quad
B=\int\|A^{-1/2}Pf\|^2,\quad
E_\psi=\int\|A^{1/2}P\psi\|^2.
\]

谱对偶及时间 Cauchy–Schwarz 给 \(w^2\le BE_\psi\)。只有已经证明 \(w\ge w_*>0\) 和 **实际测试态** 的 \(E_\psi\le Ce\)，才可推出 \(B\ge w_*^2/(Ce)\)。

本例实际测试态含 \(\chi_{R_n}Z_n\)，不是裸 Z。裸态能量界到测试态能量界，需要 cutoff 的乘子／交换子与 Gaussian 权重估计；卡片中的历史强结论不能因写出抽象 Cauchy 就被本轮重新认证。该观察不是断言历史下界为假，而是明确本轮未核验的 adapter。

AH133 已明确修订：

- exact clock 是 \(\sigma_n=-\log\rho_n\)，\(\delta_n=1-\rho_n\) 只是一阶等价；
- 移动 cutoff 会混合 Hermite degree，测试场的高阶不自动等于 source 本征高阶；
- 必须保留 transport-covariant／connection 分岔，不能在后者上直接使用 forced-OU endpoint 结论；
- 一次 endpoint-null 不是对后续 source/pair/address/pressure 都稳定的 SFKE。

因此 AH131–132 是有内容的单记录 work 接口，但没有自动提供 source atom、跨记录等价关系、计数或非 Zeno 求和。

## 5. 四条未闭合的跨记录桥

1. **provenance → 标记记录：**取得 AH25 的实际 two-copy domain、配对核、owner 与回拉规则，再与当前 work 查询绑定。manifest 第 801 行列出 `P2Q14C12_A1AH25_TWO_COPY_SOURCE_PRODUCTION_TRANSLATION_DEFECT_v0_1.md`，证据标为 E0 DOC-EXACT；该文档不在本轮六份附件中，在所查下载目录也未找到，不能把 inventory 条目当作已读证明。
2. **记录 → replay quotient：**明确哪些完整物理标签、selector、窗口和查询随同变换；global regularity 的 replay-nullity 不自动支付这个消费者的协变。已有 [固定记录换图引理](growth-replay-descent-20261128.md) 仅在其显式前件下适用。
3. **商类 → Ξ 权重：**核对 \(\Xi=\Lambda L\) 的实际尺度来源及同父支付管，证明合法对应下足够的统一可比性。不能用后期 \(\Lambda^{-1}\) D-rate 代替 AH95 的 \((\Lambda L)^{-1}\)。
4. **商类族 → 新鲜载体及发散：**证明 source-owned fresh carrier、同父归属和可加／有界参与度，以及足够的权重。AH97、AH106–107、AH116 的原卡直接说明记录数、first-hit chain、局部 source core 和 bilinear arity 不能免费支付这一条。

本次没有找到这四条已全部闭合的定义或定理。也没有证明它们不可能闭合。

## 6. 交接与验收边界

取得六份文件属于本会话的来源恢复增量，不等于对原历史 corpus 的新 PDE 输入，更不等于新的 first-paid growth theorem。manifest 后期语料登记了更晚的停研裁定；这要求后续使用者先核对历史依赖和版本，而不是将“新下载”当成重开已经耗尽路线的数学证据。

本轮产物为来源指纹、定向原文复核、真实 work 配对的局部解析恒等式及精确缺口清单。未运行 Lean、未生成新证书，未执行数值研究实验，也不声明首创性。AH131–133 的完整 PDE 证明、后期 manifest 的全部元结论与 AH25 原件均未由本轮独立验收。

BRK state／contract／frontier 已读取，head 为 `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；state 首次读取发生初始化冲突，单独重读成功。revision 1、候选19、返回 verified results 为空，五项根义务仍未单独认证。该契约仅为规范化周期光滑瞬时场，不能替代本篇全空间历史的正式绑定。

下一项可执行恢复对象是 manifest 已明确命名的 AH25 原文及 AH131 完整 work／best-transport 定义；在取得并核对前，不编造跨记录 atom。当前 XI-FIRST-SINGULAR-FRESH-CARRIER-01 仍未完成，不自动更换消费者、不重开普通 packing、不结清 PDE 或 NS。
