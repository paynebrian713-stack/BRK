# XI-NS-GROWTH-01A：AH97–99 恢复与 AH99 选择器谱几何纠正

日期：2026-11-28（Asia/Shanghai）  
任务：NS-01 / XI-NS-GROWTH-01 的一个有界子步骤  
状态：AH97–99 的相关历史记录已恢复；AH99 的 dense-fan-in、局部支付管与 Gaussian–Galilean Gram 负结果保留。其最后提出的 \(T_n^*T_n\) 选择器谱隙路线存在类型错误，本篇给出正确的受约束仿射最小二乘对象及一个条件稳定性定理。尚未推出 \(\Xi\) 层析积分发散，不结清 NS、Gate P、\(\Xi\) 或 BRK 根债务。

接续说明：本篇最初列出的 XI-SELECTOR-TRANSPORT-01 是该局部 operator 支线的内部下一动作。随后恢复的 [AH100–109／AH116 审查](ah100-109-recovery-audit-20261128.md) 显示历史主线已把该支线重新压回 D／\(O_\infty\)，并在 AH107、AH116 重新确认 fresh-carrier 缺口。因此全局当前任务以 README／STATUS 的 XI-FIRST-SINGULAR-FRESH-CARRIER-01 为准；本篇保留为 selector-binding 附属义务。

## 1. 本轮裁定

\[
\boxed{
\begin{array}{c}
\text{AH99 中 }\beta\mapsto\chi R_n^\beta\text{ 是仿射映射，不是线性算子};\\
K_n=T_n^*T_n\text{ 因而按原写法没有定义};\\
\text{若 selector 延续 AH90 的 admissible residual minimization，}\\
\text{正确对象是 constrained least squares 的 }G_n=\mathcal L_n^*\mathcal L_n;\\
\text{稳定性由底谱 coercivity 与数据／可行集连续性控制，}\\
\text{而不是最大特征值的谱隙控制。}
\end{array}}
\]

本轮结果标签：

    STRONG-PARTIAL-PASS / AH97-DENSE-FANIN-NOGO-RETAINED /
    AH98-LOCALIZED-PAYMENT-TUBE-RETAINED /
    AH99-COMMON-TIP-GRAM-NOGO-RETAINED /
    AH99-SOURCE-MAP-AS-STATED-AFFINE-NOT-LINEAR /
    K-EQUALS-TSTAR-T-UNTYPED /
    AH99-BETA-DOMAIN-AND-HILBERT-METRIC-NOT-TYPED /
    POINTWISE-TRANSPORT-FIBER-DIMENSION-THREE-BUT-WINDOWED-SELECTOR-FIBER-MAY-BE-INFINITE /
    GROWING-RANK-BRANCH-UNTYPED-NOT-REJECTED /
    TOP-SPECTRAL-GAP-NEITHER-NECESSARY-NOR-SUFFICIENT-FOR-ADM-SELECTOR-STABILITY /
    CONSTRAINED-LEAST-SQUARES-GRAM-AND-VARIATIONAL-STABILITY-PAID-CONDITIONALLY /
    CARRIER-DATA-CONTINUITY-ADM-SET-TRANSPORT-AND-COERCIVITY-NOT-PAID /
    APPROXIMATE-SYMMETRY-OR-SELECTOR-CHATTERING-REMAINS /
    XI-LAYER-CAKE-DIVERGENCE-NOT-PAID / LIFE1-OPEN

这只纠正 AH99 末尾的候选闭合机制，不撤销 AH97–99 已经给出的其他局部结论。

## 2. 来源、恢复范围与证据等级

### 2.1 直接来源

- AH95–96 私有恢复包：REC-AH-08H_AH93-96.md，26,001 字节，851 行，SHA-256  
  3fa6fd18d9fd888d566511ee84ed55bacec6b0077d315f99801fe5d83485b934。
- AH97、AH98、AH99 的历史聊天来源线程：
  - 6a84639d-273c-83ea-96de-b01e1624a23b；
  - 6a85c9e9-3f40-83ea-846f-6ab2764c0f65。
- 原共享链接曾登记为 https://chatgpt.com/share/6a951e75-4d44-83ea-b7d2-93e838f2ef7f；本轮直接 HTTP 取得失败，故不把网页可访问性写成已恢复条件。
- 当前历史读取留下的精确文本指纹：
  - AH97：12,000 字符恢复片段，SHA-256 be76b94335ddaefac56f78e015f849968717f8eb2a91894f91690fd95dbc6c90；
  - AH98：12,000 字符恢复片段，SHA-256 28b26bf3d559e39365017b563f9881a1610f28818febc481c434c5fa6e4eb141；
  - AH99：12,430 字符完整恢复回复，SHA-256 24c776b00fac49c81db87adb99e73b10dc2ed9e20462fd2178212845eea9f382。

AH97–98 的历史工具输出受每项 12,000 字符上限截断；本篇只使用已恢复片段中明确出现的裁定、公式和桥接义务，不声称已公开归档两条完整回复。AH99 的本轮读取未触及该上限。

这些来源属于 CHAT-EXACT 历史会话证据；它们不是 Lean 证书、独立同行评议或 BRK formal acceptance。公开仓库不复制完整私有聊天，只登记稳定标识、文本指纹、所用结论和边界。

### 2.2 本轮直接核对的 AH95 类型

AH95 的真实 BF residual 是

\[
R_n^\beta
=
\mathbb P[(W_n\cdot\nabla)W_n]
-\beta_n\cdot\nabla W_n,
\qquad |\beta_n|\le C.
\]

AH90 的 selector 不是自由射线，而受物理可行球约束：

\[
\mathcal D_n^{\rm adm}(s)
=
\left\{
d:\,
|\sqrt{A_n(s)}\,a_n+d|
\le \gamma_n\sqrt{A_n(s)}
\right\},
\]

并定义 admissible residual distance

\[
\inf_{d\in\mathcal D_n^{\rm adm}}
\|S_n-G_nd\|_{L^2(\gamma)}.
\]

因此，若 AH99 的 \(\beta_n\) 仍指 AH90–95 的 transport selector，其自然问题是一个带移动球约束的仿射最小二乘问题。

## 3. AH97–99 对当前 \(\Xi\) 消费者实际给了什么

### 3.1 AH97：非稀疏记录仍可无限 fan-in

AH97 的标量分离器取

\[
H(t)=(T_\star-t)^{-1/2},\qquad
t_k=T_\star-k^{-2},
\]

并得到一组尺度律

\[
L_k\asymp k^{1/3},\qquad
\Lambda_k\asymp k^{2/3},\qquad
\Xi_k\asymp k.
\]

单窗费用为 \(\mu(I_k)\asymp k^{-1}\)，但窗中心间距比窗长更小，重叠重数约为 \(k^{2/3}\to\infty\)。任一统一有界重叠子族在 dyadic block \(K\le k\le2K\) 中只能取 \(O(K^{1/3})\) 项，故其带权倒数和仍可有限。

所以即使 \(\Xi_k\asymp k\) 已经是非稀疏增长，时间窗几何也不能提供所需的共同支付；缺失的是区分 descendant fan-in 的 source-owned 空间—时间载体。

### 3.2 AH98：支付可局部化，但 tube packing 仍会重复

AH98 把 AH95 支付局部化到 Galilean tube，并得到

\[
\int_{Q_n^{\rm pay}}|\nabla u|^2
\gtrsim \Xi_n^{-1},
\qquad
\rho_n^{\rm pay}\to0.
\]

这支付了“每条记录有一个物理局部载体”，但没有支付“不同记录的载体有统一重叠上界”。对应恒等式仍是

\[
\sum_n \frac{w_n}{\Xi_n}
\lesssim
\int
\left(\sum_nw_n\mathbf1_{Q_n^{\rm pay}}\right)d\nu.
\]

若同一载体被许多 descendant records 重复读取，右侧的 multiplicity 仍可无界。

### 3.3 AH99：target-blind Bessel 路线失败，coherent records 应先合并

AH99 对 common-tip Gaussian–Galilean atoms 算出

\[
\langle\Phi_v,\Phi_w\rangle
=
\left(1+\frac{\rho^2|v-w|^2}{4}\right)^{-1/2}.
\]

其尾部只有 \(1/|v-w|\) 量级；即使一维 unit-separated slopes，Gram 最大特征值也至少按 \(\log N\) 增长。因此，固定 target-blind Gaussian/Hodge queries 不能给统一 Bessel packing。

AH99 的正面推进是：在尺度、时间、中心与速度都相干时，下一条 payment tube 包含在上一条放大常数后的 tube 中。相干记录看到的是同一物理 carrier，应先在 genealogy 中合并，而不是尝试用正交化把它们逐条收费。

这一点与当前 \(\Xi\) 层析消费者相容：下一步必须把“同 carrier 的哪些 records 属于同一个 source atom”说清楚。但 AH99 随后提出的 selector 谱隙对象需要重新类型化。

## 4. 类型纠正：\(T_n\) 是仿射的

固定一个与 \(\beta\) 无关的局部化 cutoff \(\chi_n\)，记

\[
a_n
:=
\chi_n\mathbb P[(W_n\cdot\nabla)W_n],
\qquad
\mathcal L_n\beta
:=
\chi_n(\beta\cdot\nabla W_n).
\]

于是 AH99 所写的 source map 实际是

\[
T_n(\beta)=a_n-\mathcal L_n\beta.
\]

除非 \(a_n=0\)，它不是线性映射。因此：

1. 仿射映射没有按原写法定义的 adjoint \(T_n^*\)；
2. \(T_n^*T_n\) 不是一个已经类型正确的正算子；
3. 若 cutoff、tube 或 query 本身还依赖 \(\beta\)，则 \(T_n\) 甚至不再是固定仿射映射，需要额外的非线性连续性分析。

可以把它齐次化为

\[
\widetilde T_n(c,\beta)
=
c\,a_n-\mathcal L_n\beta
\]

并在 \(\mathbb R\oplus\mathbb R^3\) 上定义
\(\widetilde T_n^*\widetilde T_n\)。但真实 selector 位于仿射切片 \(c=1\) 及 admissible ball 内；无约束最大特征向量一般既不留在该切片，也不解决 residual minimization。

最简单的一维例子是

\[
T(\beta)=1-\beta,\qquad \beta\in[-1,1].
\]

残差最小点是 \(\beta=1\)。齐次矩阵对应

\[
\widetilde K
=
\begin{pmatrix}
1&-1\\
-1&1
\end{pmatrix}.
\]

其最大特征向量是 \((1,-1)\)，在 \(c=1\) 切片上给出 \(\beta=-1\)，恰是该区间上的残差最大端点。故“齐次化以后取最大谱方向”不能修复原选择规则。

还必须区分 selector 的定义域。AH95 在每个固定 \(A\) 上有 \(\beta_n(A)\in\mathbb R^3\)，但 AH99 的 (99.24) 没有说明 \(T_n\) 的输入是：

1. 单个冻结的三维 transport vector；
2. 整个 collision window 上的函数 \(\beta(\cdot)\)；
3. 还是另一个 projective Hodge/query label。

若取第一种解释，\(\mathcal L_n^*\mathcal L_n\) 至多是 \(3\times3\) 矩阵，efficient rank 不可能随 \(n\) 无界增长。若取第二或第三种解释，定义域可以是无限维，增长 rank 不能仅凭维数排除；但必须先给出 Hilbert metric、admissible set、transport cocycle，并证明相应算子紧致或谱投影／trace 有定义。

因此本轮裁定不是“degenerate-rank 分支已被否定”，而是：AH99 的 growing-rank branch 按现有文字尚未类型化。无论采用哪种定义域，仿射项 \(a_n\) 与 admissible constraint 都不能被省略。

## 5. 正确对象：受约束仿射最小二乘

令 \(V\) 为已经明确选择的 selector Hilbert space，\(H\) 为局部 source Hilbert space，\(C_n\subset V\) 为对应的 AH90 admissible set。点态解释下 \(V=\mathbb R^3\)；windowed 解释下必须另行指定函数空间与范数。若 selector 延续 AH90 的 admissible residual minimization，定义

\[
J_n(\beta)
=
\frac12\|a_n-\mathcal L_n\beta\|_H^2,
\qquad \beta\in C_n.
\]

写成二次型：

\[
J_n(\beta)
=
\frac12\langle G_n\beta,\beta\rangle
-\langle b_n,\beta\rangle
+\frac12\|a_n\|^2,
\]

其中

\[
G_n=\mathcal L_n^*\mathcal L_n,
\qquad
b_n=\mathcal L_n^*a_n.
\]

selector 的几何由 \((G_n,b_n,C_n)\) 三者共同决定。只看 \(G_n\) 的最大特征向量会丢掉仿射项 \(b_n\) 和可行集 \(C_n\)。

更具体地：

- \(G=I_2\) 没有最大特征值谱隙，但对任意 \(b\) 的无约束问题都有唯一稳定 minimizer \(\beta=b\)；
- \(G=\operatorname{diag}(1,0)\) 有严格最大谱隙，但当 \(b=(1,0)\) 时目标函数不依赖 \(\beta_2\)，selector 可沿第二方向任意 chattering。

因此最大谱隙对 admissible selector 的唯一性与稳定性既非必要，也非充分。正确的非退化条件是 \(G_n\) 在可行差方向上的底谱 coercivity。

## 6. 条件稳定性定理

**定理（共同可行集上的 selector 稳定性）。**  
设 \(V\) 为实 Hilbert 空间，\(C\subset V\) 为非空闭凸集。对 \(i=0,1\)，令

\[
J_i(\beta)
=
\frac12\langle G_i\beta,\beta\rangle
-\langle b_i,\beta\rangle+c_i,
\qquad \beta\in C,
\]

其中 \(G_i\) 自伴非负。设 \(\beta_i\) 是 \(J_i\) 在 \(C\) 上的 minimizer，并且对所有 \(v\in\overline{\operatorname{span}}(C-C)\) 有

\[
\langle G_1v,v\rangle\ge m\|v\|^2
\]

其中 \(m>0\)。则 \(\beta_1\) 唯一，且

\[
\boxed{
\|\beta_1-\beta_0\|
\le
\frac{
\|b_1-b_0\|
+
\|G_1-G_0\|\,\|\beta_0\|
}{m}.}
\]

**证明。** 闭凸约束的一阶变分不等式给

\[
\langle G_0\beta_0-b_0,\beta_1-\beta_0\rangle\ge0,
\]

\[
\langle G_1\beta_1-b_1,\beta_0-\beta_1\rangle\ge0.
\]

令 \(d=\beta_1-\beta_0\)。第二式与第一式相加整理得

\[
\langle G_1d,d\rangle
\le
\left\langle
(b_1-b_0)-(G_1-G_0)\beta_0,
d
\right\rangle.
\]

用 coercivity 与 Cauchy–Schwarz，

\[
m\|d\|^2
\le
\left(
\|b_1-b_0\|
+
\|G_1-G_0\|\,\|\beta_0\|
\right)\|d\|.
\]

若 \(d=0\) 已证；否则约去 \(\|d\|\) 即得。\(G_1\) 在可行差方向上的强凸性给出 \(\beta_1\) 的唯一性；若 \(G_0\) 也满足相同类型的 coercivity，则 \(\beta_0\) 也唯一。证毕。

### 6.1 跨记录运输形式

若 \(U_n:V_n\to V_{n+1}\) 是 selector frame 的正交识别，且

\[
C_{n+1}=U_nC_n,
\]

把下一记录的数据拉回 \(V_n\)：

\[
\bar G_{n+1}=U_n^*G_{n+1}U_n,
\qquad
\bar b_{n+1}=U_n^*b_{n+1}.
\]

定理给

\[
\|U_n^*\beta_{n+1}-\beta_n\|
\le
\frac{
\|\bar b_{n+1}-b_n\|
+
\|\bar G_{n+1}-G_n\|\,\|\beta_n\|
}{m_n}.
\]

这才是“同 carrier 推出 same-selector recurrence”的一个类型正确的条件版本。

### 6.2 从 source data 连续性到 \((G,b)\) 连续性

把 carrier Hilbert spaces 也用一个等距识别拉到同一空间，记拉回后的数据为
\((\bar a_{n+1},\bar{\mathcal L}_{n+1})\)。若

\[
e_a=\|\bar a_{n+1}-a_n\|,
\qquad
e_{\mathcal L}
=
\|\bar{\mathcal L}_{n+1}-\mathcal L_n\|,
\]

则直接展开得

\[
\|\bar G_{n+1}-G_n\|
\le
\big(
\|\bar{\mathcal L}_{n+1}\|
+\|\mathcal L_n\|
\big)e_{\mathcal L},
\]

\[
\|\bar b_{n+1}-b_n\|
\le
\|\bar{\mathcal L}_{n+1}\|e_a
+
e_{\mathcal L}\|a_n\|.
\]

所以 AH100 真正需要支付的是 localized source data 的 zoom/frame 连续性、admissible set 的运输以及底谱 coercivity；Davis–Kahan 型最大谱投影估计不是这里缺失的主桥。

## 7. 底谱退化与 trace：必须先固定 selector 空间

### 7.1 冻结三维 selector

若每条 record 只选择一个固定 \(\beta\in\mathbb R^3\)，则在标准坐标下

\[
(G_n)_{ij}
=
\langle
\chi_n\partial_iW_n,
\chi_n\partial_jW_n
\rangle,
\]

且

\[
\operatorname{tr}G_n
=
\sum_{j=1}^3
\|\chi_n\partial_jW_n\|_2^2
=
\int\chi_n^2|\nabla W_n|^2.
\]

此时：

- rank 至多为三；
- 顶谱／trace 测量局部梯度能量；
- 底谱小意味着存在单位方向 \(e_n\) 使
  \[
  \|\chi_n(e_n\cdot\nabla)W_n\|_2^2
  =
  \langle G_ne_n,e_n\rangle
  \ll1,
  \]
  即 carrier 在某个方向近似平移不变；
- 这是一种 approximate symmetry／shear／低维化分支，不是高维 rank growth。

### 7.2 Windowed 或 projective selector

若输入是 \(\beta(A)\) 或更大的 query label，\(V\) 可以是函数空间。此时 \(G_n=\mathcal L_n^*\mathcal L_n\) 仍是正确的二次 Hessian，但：

- 它未必紧致；
- \(\lambda_1,\lambda_2\) 未必是离散特征值；
- spectral projector 的区间必须避开 essential spectrum；
- \(\operatorname{tr}G_n\) 可能不存在或为无穷；
- “efficient rank 增长”必须先定义阈值、度量与有限性。

所以 AH99 的 trace-packing 分支在这种解释下不是被否定，而是还缺 operator class 与 budget binding。若要使用它，必须先证明 \(G_n\) 是 trace class／有受控的有限维截断，并说明该 trace 如何对应同一个 parent currency。

两种解释共有的正确分叉是：

\[
\text{coercive Hessian on feasible differences}
\quad\text{or}\quad
\text{near-null feasible directions}.
\]

后者可能表现为 approximate symmetry、函数空间中的高维退化，或 selector chattering；不能在定义域未固定时提前命名为其中某一种。

即使在冻结三维情形，trace 与局部耗散同型，AH97–99 仍显示同一 carrier 可被许多 records 重复读取。没有 carrier quotient 或统一 multiplicity，逐记录求和仍会重复收费。

## 8. 对 \(\Xi\) 层析消费者的影响

当前消费者仍是

\[
\int_0^\infty N_\star(R)R^{-2}\,dR=\infty.
\]

本篇没有证明它。得到的是一个更窄、可执行的桥接结构：

\[
\text{carrier recurrence}
+
\text{source-data continuity}
+
\text{admissible-set transport}
+
\text{bottom coercivity}
\Longrightarrow
\text{selector recurrence}.
\]

只有在 selector recurrence 与 AH95 payment/query 的实际选择规则绑定后，才可能把同 carrier、同 selector 的重复 records 商成一个 source atom，再研究该原子的 predecessor law 与 \(\Xi\) 计数。

AH97 的 dense fan-in separator、AH98 的 localized tube payment 和 AH99 的 Gram no-go 共同排除了三条捷径：

1. 仅靠时间窗有界重叠；
2. 仅靠 payment tubes 半径趋零；
3. 仅靠固定 Gaussian/Hodge queries 的 Bessel 正交化。

本篇又排除第四条捷径：把仿射 admissible selector 静默改成 \(T^*T\) 的最大谱方向。

## 9. 未支付义务与下一项唯一动作

### 已支付

1. 恢复并核对 AH97–99 对当前任务直接相关的结论；
2. 证明 AH99 的 \(T_n\) 按 AH95 定义是仿射而非线性；
3. 证明齐次化的最大谱方向不等于 admissible residual minimizer；
4. 证明最大谱隙对 selector 稳定性既非必要也非充分；
5. 给出共同闭凸可行集、底谱 coercivity 下的精确稳定性估计；
6. 区分点态三维 selector 与 windowed／projective selector；在前者中给出 rank／trace 恒等式，在后者中明确 trace-class 与谱类型仍未支付。

### 未支付

1. AH99 中 \(\beta\)-domain、Hilbert metric、admissible set 与 operator class 的精确定义；
2. AH99 carrier inclusion 与实际 cutoff/query 的同一对象绑定；
3. 相邻 records 间 \(a_n,\mathcal L_n\) 的 zoom/frame 连续性；
4. AH90 admissible sets 的精确或定量运输；
5. \(G_n\) 在可行差方向上的统一底谱下界；
6. 底谱退化时的 same-parent NS approximate-symmetry／高维退化 realization 或排除；
7. 稳定 minimizer 与 AH95 实际 selector/query 的绑定；
8. recurrent carrier quotient 后的 source identity、predecessor law 与 \(\Xi\) 层析计数；
9. 任何非重复父预算、LIFE-1 或 NS 全局结论。

### 本局部支线的未支付动作：XI-SELECTOR-TRANSPORT-01

在 AH99 已给的 recurrent-carrier 几何上，先固定 \(\beta\)-domain、Hilbert metric、admissible set 和 localized cutoff/query，再二选一：

1. 证明拉回后的 \((a_n,\mathcal L_n,C_n)\) 连续，并在可行差方向上得到尺度正确的底谱 coercivity，从而应用本篇定理得到 selector recurrence；或
2. 构造真实 divergence-free same-parent NS recurrent carrier，使
   \(\lambda_{\min}(G_n)\to0\) 且 admissible selectors 发生 chattering，证明该路线仍不足。

若 cutoff/query 依赖 \(\beta\)，先写出其非线性依赖并证明相应连续性；若采用 windowed selector，先证明所用谱与 trace 的 operator-class 前提；不得继续使用未类型化的固定线性 \(T_n^*T_n\) 记号。完成该动作后，才返回 XI-NS-GROWTH-01 的 source atom quotient 与层析计数。

## 10. BRK 现态

本轮重新读取 NS_INTERACTION_DEV_V01 的 state、contract 与 frontier，三者一致：

- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；
- scope：normalized periodic smooth instantaneous fields；不含全局 NS 定理或原始 NS history；
- consumers、payments、verified results 仍为空；
- 五项根义务仍均为 not-individually-certified。

对“selector stability constrained least squares”“degenerate efficient source fiber trace packing”“same carrier selector chattering”做 textual debt search，均无匹配。无匹配不表示不存在数学关系，只表示本轮没有可迁移的 frozen debt 或 acceptance record。

本篇的新定理是 human-readable analytic proof / not Lean-certified / not core-bound。当前工具目录仍未暴露 M5 workspace/revision/task-discovery 操作，因此未创建或运行新的 Lean workspace；legacy bounded-algebra 模板也不覆盖这个带 Hilbert 算子和闭凸约束的命题。
