# AH55／AH79／AH81–83／AH95–96：固定抽取的锚定 occurrence 商与 Hall 证书保守性

研究日期：2026-11-29（Asia/Shanghai）。  
Git 基准：BRK main 3437931119af2151c33b312f3d039a3262203294。  
任务：NS-01 / XI-NS-GROWTH-01；主桥为 **XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01**；本轮支付一个严格受限的子结果 **XI-ANCHORED-FIXED-EXTRACTION-CONSERVATIVITY-01**，并把当前缺口缩成 **XI-REPLAY-ANCHOR-DESCENT-01**。  
证据等级：私有恢复源定向核对 + 既有公开工件组合 + 测度论手工证明；未 Lean、未 core-bound、未结清任何 NS／Gate P／Ξ／BRK 根义务。

本轮只回答一个问题：

> 在已经选定的一条 AH96 余终、两两不交 physical-window 抽取上，能否定义一个不会因内部标签、future consumer quotient 或重新编号而误删／重复支付的 occurrence 身份？

答案是：**可以，但只能在“物理 occurrence 锚已经随记录给出”的子域上。** 固定 parent、固定阈值对与实际外层 physical collision interval 已足以区分该抽取中的 occurrences；内部标签进入同一 alias fibre，不同窗口保持 additive。AH95 的逐窗口支付与 AH96 的不交性进一步保证：任意 future quotient 只要对不同 physical occurrences 的 demand 求和、carrier 取并，就保留同一个统一 Hall 下界，因而不会出现 v0.8 一般 quotient 中可能隐藏的 class-internal Hall collapse。

这没有构造全域
\[
q_{\rm occ}:R_{\rm AH}\to\mathcal O_\star.
\]
AH55 没有证明重新执行 record-max／first-hit 后仍落到同一物理窗，也没有证明重算的 \(\Xi\) 精确不变；既有 replay-descent 工件只在“同一物理记录、同一窗口”作为前件且相对换图速度次主阶时给出 \(\Xi'/\Xi\to1\)。因此本轮得到的是 **anchored conservative core**，不是完整 representation-invariant cross-record quotient。

## 1. 私有来源、指纹与读取边界

以下恢复包只在项目本地定向读取；完整私有原文没有复制到公开仓库：

| 恢复包 | 字节 / LF 数 | SHA-256 | 本轮使用范围 |
| --- | ---: | --- | --- |
| REC-AH-08A_AH51-56.md | 30,261 / 1,056 | 0dc76075eb6ee19c26e103e01b63082d8759be2705f0c1dc039490d84280fc8c | AH55，约 700–803 行：authorized replay、orbit quotient 及 record covariance 未付边界 |
| REC-AH-08E_AH75-80.md | 26,543 / 559 | 2653379ffe5e6b75627b8aeb98b317ede7bb2b26799de3a641999994aaad78d8 | AH79，约 361–418 行：occurrence-genuine／parent-consumer-null 分离 |
| REC-AH-08F_AH81-86.md | 31,426 / 973 | 474f4ce3c6184c9d21ad400395c89b55bb7e2ed1d2a0ca4649a3b5cc330a5fc5 | AH81–83，约 145–190、320–404 行：full-record future factorization、full／ordinary record 分型 |
| REC-AH-08H_AH93-96.md | 26,001 / 851 | 3fa6fd18d9fd888d566511ee84ed55bacec6b0077d315f99801fe5d83485b934 | AH95–96，约 386–770 行：实际窗口支付、\(\Xi\)、不交抽取与 summability |

公开直接依赖：

- [AH95–96 物理窗口 Hall／fibre-load](ah95-96-physical-window-fiber-load-20261128.md)；
- [occurrence bundle 主线纠正](occurrence-bundle-mainline-correction-20261128.md)；
- [consumer／payment quotient 保守性审查](consumer-vs-payment-quotient-conservativity-20261128.md)；
- [固定记录上的 replay 协变桥](growth-replay-descent-20261128.md)。

本篇不重新研究已经验收的径向内核、乘积空间引理或 v0.6 的一般 fibre-load 公式，只组合与当前 occurrence 身份直接相关的结果。

## 2. 固定抽取上的原生物理数据

固定：

1. 一条同父物理历史 \(P=(u,T_*)\)；
2. 一个合法阈值对 \((\lambda,\kappa)\)；
3. AH96 给出的某一条余终、两两不交 physical collision-window 抽取
   \[
   \mathcal K=(n_k)_{k\ge1}.
   \]

记
\[
I_k:=I_{n_k}^{\lambda\mid\kappa},
\qquad
\Xi_k:=\Lambda_{n_k}L_{n_k},
\qquad
d_k:=c_{\lambda,\kappa}\Xi_k^{-1}.
\]

AH95 给出
\[
\boxed{\mu_u(I_k)\ge d_k,}
\tag{2.1}
\]
AH96 给出 \(I_k\) 两两不交，并由有限父耗散推出
\[
\sum_{k=1}^{\infty}\Xi_k^{-1}<\infty.
\tag{2.2}
\]

式 (2.2) 是 survivor 的必要条件，不是矛盾。尤其，本篇不能把这条固定抽取变成 divergent-demand family。

为了避免把尚未证明的全域 descent 偷放进定义，令 \(R_{\mathcal K}^{\rm anch}\) 只包含那些已经由源记录明确附着到某个选定 occurrence \(n_k\) 的表示。换言之，存在已给定的 attachment
\[
a:R_{\mathcal K}^{\rm anch}\longrightarrow\mathcal K.
\tag{2.3}
\]
这里的 \(a\) 是本节的输入，不是本轮从任意 raw AH record 构造出的结论。

## 3. 定理一：最小物理锚与 alias／additive 角色

对每个 \(k\) 定义
\[
\omega_k
:=
\bigl(P,\lambda,\kappa,I_k\bigr).
\tag{3.1}
\]

\(\omega_k\) 的各字段角色不同：

- \(P\)：防止跨 parent 合并；
- \((\lambda,\kappa)\)：固定 AH95 支付合同的类型；
- \(I_k\)：该 occurrence 的实际外层 physical carrier；
- \(\Xi_k\)：是附着在 \(\omega_k\) 上的 quantitative payload，不参与“两个不交窗口是否同一 occurrence”的判定；
- full record、root anchor、relative holonomy、pair provenance：可以作为 attachment 的证明 witness，但不能仅因 future 输出相同而覆盖 physical-window identity。

定义
\[
q_{\mathcal K}^{\rm anch}(r)
:=
\omega_{a(r)}.
\tag{3.2}
\]

**定理 1（fixed-extraction anchored identity）。** 在上述固定数据上：

1. \(k\ne j\) 时 \(\omega_k\ne\omega_j\)；
2. 同一 occurrence 的 threshold／truncation／fixed-window detector／F-P-E／provenance 内部标签经 \(q_{\mathcal K}^{\rm anch}\) 幂等合并；
3. 对 \(\mathcal K\) 的重新编号及 fibre 内部标签的重命名、复制或细分，\(\{\omega_k\}\) 与 occurrence-level demand 不变；
4. 不同 \(\omega_k\) 即使对某个 future consumer 等价，也必须保持 additive，不能只留一个 representative demand。

**证明。** 每个 physical collision interval 非空；AH96 的选定窗口两两不交。因此两个不同 \(k,j\) 不可能有 \(I_k=I_j\)，从而 (1) 成立。(2) 是 attachment (2.3) 与 v0.7 已核定的内部标签类型的直接组合；每个 fibre 只定义一次 \((I_k,\Xi_k,d_k)\)。(3) 中的重命名不改变 (3.1)，而 fibre 细分只改变 \(a^{-1}(k)\) 的 presentation multiplicity，不改变其像。(4) 来自 v0.8 的 payment typing：consumer-nullity 只允许合并输出，不允许删除不同 physical occurrences 的 demand。证毕。

**范围。** 定理 1 是“抽取固定、attachment 已知”时的内在身份，不是不同 AH96 抽取之间的 canonical selection theorem，也不是 raw records 到 attachment (2.3) 的全域构造。

## 4. 定理二：不交窗口使 additive consumer quotient 保留 Hall 证书

令
\[
\mathcal O_{\mathcal K}:=\{\omega_k:k\ge1\},
\qquad
E_{\omega_k}:=I_k,
\qquad
d_{\omega_k}:=d_k.
\]

先对任意有限非空 \(J\subset\mathcal O_{\mathcal K}\)，由两两不交与 (2.1) 得
\[
\mu_u\!\left(\bigcup_{\omega_k\in J}E_{\omega_k}\right)
=
\sum_{\omega_k\in J}\mu_u(I_k)
\ge
\sum_{\omega_k\in J}d_k.
\tag{4.1}
\]

现在令
\[
\rho:\mathcal O_{\mathcal K}\longrightarrow\mathcal C
\]
是任意 consumer quotient。对每个 class \(C\in\mathcal C\) 使用 v0.8 的保守聚合：
\[
D_C:=\sum_{\rho(\omega_k)=C}d_k,
\qquad
U_C:=\bigcup_{\rho(\omega_k)=C}I_k.
\tag{4.2}
\]

**定理 2（certificate-conservative additive quotient）。** 对任意有限非空 \(\mathcal A\subset\mathcal C\)，
\[
\boxed{
\mu_u\!\left(\bigcup_{C\in\mathcal A}U_C\right)
\ge
\sum_{C\in\mathcal A}D_C.
}
\tag{4.3}
\]
同时，每一个非 saturated raw cut 仍由 (4.1) 独立满足同一个下界。因此在该固定抽取上，additive consumer quotient 不会隐藏低于常数 \(1\) 的 class-internal Hall collapse。

**证明。** \(\{I_k\}\) 全局两两不交，所以
\[
\begin{aligned}
\mu_u\!\left(\bigcup_{C\in\mathcal A}U_C\right)
&=
\sum_{\rho(\omega_k)\in\mathcal A}\mu_u(I_k)\\
&\ge
\sum_{\rho(\omega_k)\in\mathcal A}d_k
=
\sum_{C\in\mathcal A}D_C.
\end{aligned}
\]
raw cuts 的结论正是 (4.1)。证毕。

若使用未吸收常数的需求 \(\widetilde d_k=\Xi_k^{-1}\)，则 (4.1)–(4.3) 的统一 Hall 常数是 \(c_{\lambda,\kappa}\)。

对 countable classes，(2.2) 与非负项的单调收敛／可数可加性给出同样结论。特别地，
\[
\sum_C D_C=\sum_kd_k<\infty.
\tag{4.4}
\]

### 与 v0.8 一般定理的关系

v0.8 对任意 carrier family 只能说 quotient cuts 是 raw cuts 的 saturated 子族，故 \(\eta_{\rm raw}\le\eta_Q\)，且可严格。定理 2 没有推翻这一点：

- 它不声称 exact numerical margins 满足 \(\eta_{\rm raw}=\eta_Q\)；
- 它使用 AH96 的额外结构——所有 occurrence carriers 全局两两不交；
- 该额外结构直接认证每一个 raw cut，故即使 quotient 本身不显示 unsaturated cuts，也不存在低于已证常数的隐藏 collapse。

因此，**固定不交抽取上的 Hall cut fidelity 已支付；一般重叠 occurrence family 上仍未支付。**

## 5. Authorized replay：哪些量已经协变，哪些没有

AH55 的授权换图写成空间 recentering
\[
\widetilde u(x,t)=u(x-h(t),t)+\dot h(t).
\tag{5.1}
\]
时间坐标不变，且
\[
\nabla\widetilde u(x,t)=\nabla u(x-h(t),t).
\]
所以在“同一 physical interval \(I_k\) 已经作为锚被携带”的前件下，
\[
\mu_{\widetilde u}(I_k)=\mu_u(I_k).
\tag{5.2}
\]
这一点也已在 [固定记录上的 replay 协变桥](growth-replay-descent-20261128.md) 中直接证明。

但必须区分两件事：

1. **携带原锚。** 表示 \(r\) 已知来自同一 parent occurrence，并保留 \(I_k\) 与源 \(\Xi_k\)。这时 \(q_{\mathcal K}^{\rm anch}\) 按定义不变，(5.2) 精确成立。
2. **在换图后重新抽取。** 对 \(\widetilde u\) 重新执行 record-max、first-hit、admissible-cone 与 collision-window 选择，得到 \(I'_k,\Xi'_k\)。AH55 没有证明 \((I'_k,\Xi'_k)\) 与 \((I_k,\Xi_k)\) 对应。

既有 replay-descent 工件在以下前件下给出
\[
\frac{\Xi'_k}{\Xi_k}\to1:
\]
新旧标记已指向同一物理记录、同一窗口，并且相对换图速度相对于 \(M_k\) 是次主阶。该结果只支付固定锚上的 conditional weight comparability；它没有构造锚，也没有授权 record-dependent 任意 replay。

AH79 的 occurrence-level holonomy／parent-consumer-null 分离和 AH81–83 的 full-record future factorization同样不能替代这一步：它们说明 consumer 可以忘掉某些表示历史，却不证明重新抽取的 physical window 与 \(\Xi\) 保持不变。

所以当前精确裁定是：
\[
\boxed{
\begin{array}{c}
\text{fixed anchored interval and parent measure: exact replay covariance},\\
\text{recomputed first-hit window and raw }\Xi:\text{ not yet covariant}.
\end{array}}
\tag{5.3}
\]

## 6. 最小 occurrence certificate 的字段分型

本轮建议把未来需要证明的 certificate 写成
\[
\mathsf{OccAnchor}(r)
=
\bigl(
\underbrace{P,\lambda,\kappa,I}_{\text{physical identity}},
\underbrace{\Xi,\mu_u|_I}_{\text{quantitative payload}},
\underbrace{W_{\rm root/record/pair}}_{\text{descent witness}}
\bigr).
\tag{6.1}
\]

这是字段分型，不是宣称 certificate 已存在。

- **physical identity** 决定 alias／additive 角色；
- **quantitative payload** 决定 demand 与 Hall 常数；
- **descent witness** 用来证明 raw representation 确实落到该锚，但 witness 的 future equality 不得反向覆盖 identity。

相对于固定 \(\mathcal K\)，定理 1–2 已说明：只要 (6.1) 的前两组字段已给定，full record state、holonomy 或 pair provenance 都不是 payment identity 的额外必要坐标。它们真正的职责是支付全域 descent、唯一性与 replay covariance。

## 7. 已支付、未支付与下一子目标

### 已支付：严格限于固定抽取的 anchored core

本轮支付 **XI-ANCHORED-FIXED-EXTRACTION-CONSERVATIVITY-01**：

1. 固定 parent、阈值对和 AH96 不交抽取后，\((P,\lambda,\kappa,I_k)\) 区分 selected occurrences；
2. 已附着到同一 occurrence 的内部 labels 幂等去重；
3. 不同 physical windows 始终 additive，不因 future equality 去重；
4. AH95 demand 与 carrier 下推到 anchored occurrences；
5. 任意 additive consumer quotient 保留同一统一 Hall 下界，且所有 raw cuts 仍直接受证；
6. 结果不依赖抽取的重新编号或 fibre 内 presentation refinement。

### 未支付

以下仍然开放：

1. 从任意相关 raw AH record 构造 attachment \(a\) 的 totality；
2. attachment 的 uniqueness 与不同提取程序之间的一致性；
3. authorized replay 后重新 first-hit／record-max 所得窗口的 covariance；
4. 重算 \(\Xi\) 的 exact invariance，或至少统一双边可比；
5. 不同 AH96 抽取之间的 canonical／source-owned selection；
6. 同一 source-owned family 上的 divergent reciprocal-\(\Xi\) demand；
7. overlapping occurrence family 的一般 Hall fidelity；
8. 满足完整 AH 前件的真实同父 first-singular NS realization或排除。

### 当前立即子目标

当前前置义务缩成
\[
\boxed{\texttt{XI-REPLAY-ANCHOR-DESCENT-01}.}
\]

成功标准：对实际 AH raw records 与 authorized replay \(g\)，构造唯一的 \(\mathsf{OccAnchor}\)，并证明
\[
(P,\lambda,\kappa,I)(gr)
=
(P,\lambda,\kappa,I)(r),
\tag{7.1}
\]
\[
\mu_{gr}|_I=\mu_r|_I,
\tag{7.2}
\]
以及至少存在与 occurrence 无关的 \(C<\infty\) 使
\[
C^{-1}\Xi(r)\le\Xi(gr)\le C\Xi(r).
\tag{7.3}
\]
式 (7.3) 已足以保持 reciprocal-\(\Xi\) 的收敛／发散类型和正 Hall 常数；逐项严格相等是更强条件。若 (7.1)–(7.3) 对完整 AH 条件不成立，也接受给出真实 same-parent first-singular counterexample。

支付 descent 后，增长端仍须完成
\[
\texttt{XI-FIRST-SINGULAR-DISJOINT-GROWTH-01}:
\]
由 genuine first-singular record generation 产生 source-owned、replay-covariant family，并在同一 family 上证明 reciprocal-\(\Xi\) divergence。固定 AH96 抽取本身不能完成它，因为 (2.2) 已给出 summability。

## 8. BRK 账本刷新

本轮重新读取：

- research id：NS_INTERACTION_DEV_V01；
- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9。

结果：

- 五项根义务仍均为 not-individually-certified；
- consumers、payments、verified results 仍为空；
- “physical window occurrence quotient carrier replay Xi Hall”债务文本检索无匹配；只表示无文本命中；
- history compatibility 仍是 abstract finite model；real dynamics、infinite scale 与 cross-component object binding 未建立；
- budget slots 为空，mathematical bound mapping 未建立，general sharing／measure overlap 不受支持。

因此本轮解析结果没有改变 BRK settlement，也不能写入当前瞬时周期 contract 充当同父 NS history 证书。

## 9. 为什么本轮仍不新建 Lean 任务

定理 1–2 的证明只使用：

- 已给定 attachment；
- 不交集合的测度可加性；
- AH95 singleton payment floor；
- 非负需求的加法聚合。

形式化这些抽象步骤不能构造 (2.3)、证明 replay re-extraction covariance、生成 canonical family 或获得 growth。当前最高价值仍是绑定真实 PDE occurrence certificate。待 \(\mathsf{OccAnchor}\) 的 raw-record 类型与 descent law 冻结后，再考虑形式核验其唯一性和组合引理。

## 10. 本轮裁定

\[
\boxed{
\begin{array}{c}
\text{on any fixed AH96 disjoint extraction,}\\
(P,\lambda,\kappa,I_k)\text{ is a sufficient anchored payment identity};\\
\text{internal labels are aliases and distinct windows are additive};\\
\text{AH95 + disjointness certifies every raw Hall cut};\\
\text{hence every additive future quotient preserves that certified lower bound};\\
\text{but this identity is extraction-relative and attachment-dependent};\\
\text{AH55 does not descend re-extracted windows or raw }\Xi;\\
\text{the remaining immediate bridge is replay-anchor descent};\\
\text{and the fixed extraction remains summable, so growth is still open}.
\end{array}}
\]

这一步把 v0.8 的一般 carrier-conservativity 义务切成了“固定锚已支付”和“raw representation 到物理锚的 descent 未支付”两部分。它没有关闭 Ξ 墙，没有构造 canonical nonsummable family，也没有把瞬时场或 future-null 结果升级为同父 NS 历史结论。
