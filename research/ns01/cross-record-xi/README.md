# Ξ 跨记录表示不变性：层析判据、超稀疏账本与选择器纠正 v0.3

日期：2026-11-28（Asia/Shanghai）  
任务：NS-01 / XI-NS-GROWTH-01；当前子门卡 XI-SELECTOR-TRANSPORT-01  
状态：第三个有界结构性推进。v0.2 已得到精确层析判据及同一有限父测度上的超稀疏账本反例；本轮又恢复 AH97–99，并纠正 AH99 末尾选择器谱隙路线的类型。手工证明已写出，尚无当前 Lean 证书，不结清 NS、Gate P、Ξ 或 BRK 根债务。

## 1. 本轮消费者

AH96 留下的消费者不是“找到很多记录”，而是：

> 在同一父历史内，从真实 physical collision records 中给出规范的、source-owned、表示无关、余终且两两不交的抽取 \(\mathcal R_\star\)，并证明
> \[
> \sum_{r\in\mathcal R_\star}\Xi(r)^{-1}=\infty .
> \]

与 AH95 的单记录支付
\[
\mu_u(I_r)\gtrsim \Xi(r)^{-1}
\]
及有限父耗散结合，才会产生矛盾。当前已知的是某个余终两两不交抽取必须满足倒数和有限；这本身不是矛盾。

本轮只分析“怎样使倒数和成为表示不变量”。不处理 Gate P，不把瞬时径向场升级为同父 NS 历史。

## 2. 来源与版本

- Git 基线：`7b876728fe71f863604820e2349fb643215d11ff`。
- AH95–96 精确恢复源：`REC-AH-08H_AH93-96.md`，851 行，SHA-256  
  `3fa6fd18d9fd888d566511ee84ed55bacec6b0077d315f99801fe5d83485b934`。该源目前未提交到公开仓库，本文件不替代原文。
- Gate P 源仅用于边界核对，未进入本轮证明：
  - `REC-AH-07A_AH176-181.md`，SHA-256 `bd7cb83826004e129b9e64c7193ed99247f5ca56e94a60a3814f7c526badaa24`；
  - `REC-AH-07B_AH182-187.md`，SHA-256 `f404e268024a3123dfec9a253536da22f4d9e3d76fbf8fbba1601e50806f22a3`；
  - `REC-AH-07C_AH188-189.md`，SHA-256 `d84540fe935287e2097079adabba95271dcfa9fafff9da16b6ec45cf9220e225`。
- AH97–99 历史恢复与本轮审查： [AH99 选择器谱几何纠正](ah99-selector-audit-20261128.md)。AH97、AH98 为各 12,000 字符的精确恢复片段；AH99 为 12,430 字符的完整恢复回复。文本指纹、线程 ID 与截断边界登记在该工件内，完整私有聊天未上传公开仓库。
- 径向支线：[`radial-stretch/FREEZE.md`](../radial-stretch/FREEZE.md) Freeze 1.0。
- BRK 现态：
  - research id：`NS_INTERACTION_DEV_V01`；
  - head：`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；
  - scope 仍是 normalized periodic smooth instantaneous fields；
  - consumers、payments、verified results 仍为空，五项根义务均未单独认证。

## 3. 定理 A：余终性不能阻止可和稀疏化

**命题 A。** 设 \(a_n>0\) 且 \(a_n\to0\)。则存在严格递增的 \(\phi:\mathbb N\to\mathbb N\)，使
\[
\sum_{k=0}^{\infty}a_{\phi(k)}<\infty .
\]

**证明。** 对每个 \(k\)，由 \(a_n\to0\)，存在 \(N_k\)，使 \(n\ge N_k\) 时
\[
a_n\le 2^{-(k+1)}.
\]
递归选择
\[
\phi(0)\ge N_0,\qquad
\phi(k+1)\ge\max\{N_{k+1},\phi(k)+1\}.
\]
于是 \(\phi\) 严格递增、因而余终，并且
\[
\sum_k a_{\phi(k)}
\le \sum_k2^{-(k+1)}=1.
\]
证毕。

**对 AH96 的直接推论。** 取 \(a_n=\Xi_n^{-1}\)。因为 AH96 主线有 \(\Xi_n\to\infty\)，任何余终抽取都还能继续稀疏化成倒数和有限的余终子抽取。若原抽取已经两两不交，其子抽取仍两两不交。

因此：

\[
\boxed{\text{“余终 + 两两不交”本身绝不蕴含 }\sum\Xi^{-1}=\infty.}
\]

任何有效结论必须禁止任意稀疏化；“canonical/source-owned”不是修辞，而是数学假设。

## 4. 定理 B：固定倍数前驱增长上界仍然不够

常数倍递推
\[
\Xi_{k+1}\le C\Xi_k
\]
在 \(C>1\) 时不能推出倒数和发散。

反例取
\[
\Xi_k=2^k.
\]
它满足 \(\Xi_{k+1}=2\Xi_k\)，但
\[
\sum_k\Xi_k^{-1}=\sum_k2^{-k}<\infty.
\]

所以 AH96 所述“cross-record growth upper law”若只实现为固定常数倍上界，仍未关闭 survivor。足够的典型条件是
\[
\Xi_k\lesssim k,
\]
或可推出同一线性增长结论的 source-owned 加法递推
\[
\Xi_{k+1}\le\Xi_k+C.
\]

## 5. 定理 C：无界重复可把可和列改造成发散列

**命题 C。** 给定任意 \(a_n>0\)，令
\[
m_n=\lceil a_n^{-1}\rceil .
\]
把第 \(n\) 项重复 \(m_n\) 次。每个原项只重复有限次，但
\[
m_na_n\ge1,
\]
故重复后的总和发散。

因此“每条记录只被有限次表示”仍然不够；若表示允许随尺度增长的无界重复，倒数和可以被纯记账方式从可和改成发散。

反之，若每个 source-owned 原子在任一合法表示中出现的重数 \(m_n\) 满足
\[
1\le m_n\le D<\infty,
\]
则
\[
\sum_na_n
\le \sum_nm_na_n
\le D\sum_na_n,
\]
收敛／发散类型才在该类表示之间保持。

这正是 cross-record bounded participation 必须独立证明的原因；NS-126 的“五项残差因子 5”只发生在一个残差内部，不能充当这里的跨记录 \(D\)。

## 6. 定理 D：源拥有计数律是一个充分且标签无关的目标

设 \(\mathcal R_\star\) 是已经去重、source-owned、同父、两两不交的记录集合，且每条记录有 \(\Xi(r)>0\)。定义无关于枚举标签的次水平计数函数
\[
N_\star(R)
=
\#\{r\in\mathcal R_\star:\Xi(r)\le R\}.
\]

**命题 D。** 若存在 \(c>0,R_0>0\)，使所有 \(R\ge R_0\) 都有
\[
N_\star(R)\ge cR,
\]
则
\[
\sum_{r\in\mathcal R_\star}\Xi(r)^{-1}=\infty.
\]

**证明。** 若某个有限 \(R\) 的次水平集已无限，则结论立即成立。否则按 \(\Xi\) 非降次序列出记录 \(r_1,r_2,\ldots\)。对充分大的 \(k\)，取 \(R=k/c\)，由 \(N_\star(k/c)\ge k\) 得
\[
\Xi(r_k)\le k/c.
\]
于是
\[
\sum_k\Xi(r_k)^{-1}
\ge c\sum_k\frac1k
=\infty.
\]
证毕。

该条件不是必要条件，但它把 AH96 的模糊“反稀疏性”改写成一个明确、可否证、对重标号不变的消费者。其表示不变性仍依赖：

1. \(\mathcal R_\star\) 的 source identity 已定义；
2. 重复表示已商掉，或有统一 bounded participation；
3. 抽取规则由父历史／物理源决定，而不是由聊天中的记录编号决定；
4. 同父、两两不交、余终性质分别证明。

## 7. 定理 E：倒数和的精确 source-count 层析公式

设 \(\mathcal R_\star\) 是可数、已经去重的 source-owned 记录集合，\(\Xi(r)>0\)，并仍记
\[
N_\star(R)=\#\{r\in\mathcal R_\star:\Xi(r)\le R\}.
\]

**命题 E（layer-cake identity）。** 在扩展非负实数意义下，
\[
\boxed{
\sum_{r\in\mathcal R_\star}\frac1{\Xi(r)}
=
\int_0^\infty \frac{N_\star(R)}{R^2}\,dR.
}
\]

**证明。** 对每个 \(x>0\)，
\[
\frac1x
=
\int_x^\infty R^{-2}\,dR
=
\int_0^\infty
\mathbf 1_{\{x\le R\}}R^{-2}\,dR.
\]
令 \(x=\Xi(r)\)，对 \(r\in\mathcal R_\star\) 求和。被积函数非负，Tonelli 定理允许交换求和与积分：
\[
\sum_r\frac1{\Xi(r)}
=
\int_0^\infty
\left(\sum_r\mathbf 1_{\{\Xi(r)\le R\}}\right)R^{-2}\,dR
=
\int_0^\infty N_\star(R)R^{-2}\,dR.
\]
证毕。

因此表示不变的 anti-lacunarity 消费者可精确写成
\[
\boxed{
\int_0^\infty N_\star(R)R^{-2}\,dR=\infty.
}
\]
命题 D 的线性计数律只是一个方便的充分条件，不是必要条件。这个公式不依赖记录枚举次序；它仍依赖 \(\mathcal R_\star\) 已经按真实 source identity 去重。

## 8. 超稀疏同父测度账本：source ownership 仍然不够

以下构造把 AH96 已给出的 superlacunary scalar separator 压成只含本轮消费者的精确模型。

固定
\[
0<\lambda<\kappa,
\qquad
1<\vartheta<2,
\qquad
c_0=\log(\kappa/\lambda)>0.
\]
取充分大的整数 \(N_0\)，并令
\[
R_n=2^{\,2^{n+N_0}}.
\]
定义
\[
B_n(q)
=
R_n^2+R_n^\vartheta\log(q/\lambda),
\qquad q\in[\lambda,\kappa],
\]
\[
L_n
=
B_n(\kappa)-B_n(\lambda)
=
c_0R_n^\vartheta,
\qquad
M_n=R_n^3,
\]
\[
\Lambda_n
=
\frac{M_n}{\sqrt{B_n(\kappa)}},
\qquad
\Xi_n=\Lambda_nL_n,
\qquad
\mu_n=\Xi_n^{-1},
\qquad
\mathfrak d_n=\Lambda_n\mu_n.
\]

这些量满足：

\[
\mathfrak d_n=\frac1{L_n}\to0,
\qquad
L_n\mathfrak d_n=1,
\]
\[
L_n\to\infty,
\qquad
\frac{L_n}{B_n(\kappa)}\to0,
\qquad
1\ll L_n\ll B_n(\kappa),
\]
以及
\[
\Xi_n
\sim
c_0R_n^{2+\vartheta},
\qquad
\sum_n\mu_n
=
\sum_n\Xi_n^{-1}
<\infty.
\]

现在把所有记录放在同一个 parent timeline \((0,1)\) 上。令
\[
J_n=(1-2^{-n},\,1-2^{-(n+1)}).
\]
增大 \(N_0\) 后可保证 \(\mu_n<|J_n|\)。取 \(I_n\subset J_n\) 且
\[
|I_n|=\mu_n.
\]
以 Lebesgue 测度作为 parent payment \(\mu_u\)，则：

- \(I_n\) 两两不交并余终趋于 \(T_\star=1\)；
- \(\mu_u(I_n)=\Xi_n^{-1}\)；
- 总 parent payment 有限；
- 取一族不可变的抽象 source atoms \(\{\sigma_n\}\)，并令 \(\Xi(\sigma_n)=\Xi_n\)；\(n\) 只是这些原子的固定名称，不是由记录表示临时生成的重标号。每个 source atom 在账本中恰出现一次，故 participation 常数为 \(D=1\)；
- 所选记录集合是整个已固定 source set 的一一实现，没有靠重标号或重复制造发散。

但
\[
\Xi_n
\asymp
2^{(2+\vartheta)2^{n+N_0}},
\]
故其 source-count 只有
\[
N_\star(R)=O(\log\log R),
\qquad
\frac{N_\star(R)}R\to0,
\]
并且命题 E 的层析积分有限。

**结论。** 下列条件合在一起仍不推出 Ξ anti-lacunarity：

1. canonical source ownership；
2. 同一 parent measure；
3. pairwise-disjoint cofinal record/payment windows；
4. bounded participation，甚至 \(D=1\)；
5. good-D：\(\mathfrak d_n\to0\)；
6. fixed-gap coercivity：\(L_n\mathfrak d_n\ge c>0\)；
7. \(1\ll L_n\ll B_n\)；
8. finite parent payment。

这是一个 same-parent scalar/measure ledger countermodel，不是 divergence-free NS trajectory。它证明：从当前已付 scalar rate ledger 加上“记录去重”仍无法推出本轮计数律；缺失条件必须来自真实 NS record-generation rigidity，而不能只是更换索引或规定 canonical extraction。

AH70 已把 raw event count／genealogy BV 撤销为 final invariant currency，并把 pair provenance 指为 representation-invariant dynamic completion。因此下一步可把 source atom 候选定为“same-parent pair provenance modulo authorized replay”；但当前材料没有把该对象与 \(\Xi\) 的跨记录增长、次水平计数或 predecessor law 绑定起来。

## 9. 径向结果怎样进入、怎样不能进入

可合法复用：

- R1 的真实轨道 \(L^1_t\) 径向预算可在对象绑定后提供“有限总支付”一侧；
- R4 表明仅有 \(L^1\) 预算不足以支付任意自适应移动频带；
- R5 表明丢弃位置／相位的粗瞬时记录不能恢复某些有符号响应，因此可作为 source identity 是否被记录保留的测试；
- NS-126 的有限和引理可用于一次具体残差的内部估计。

不能据此推出：

- \(\mathcal R_\star\) 的同父历史存在；
- \(N_\star(R)\gtrsim R\)；
- 跨记录 bounded participation；
- Gate P 的合法同纤维分裂；
- 任何 NS 全局结论。

## 10. 证据状态与 BRK 更新

本文件的命题 A–E 及超稀疏 scalar/measure countermodel 是本轮写出的解析结果，证据等级为：

\[
\texttt{human-readable analytic proof / not Lean-certified / not core-bound}.
\]

在线 BRK 能力目录已经升级为 M5 持久工作区策略，并列出 reviewed package `brk.radial-budgets`，digest  
`abbfecc96ca1c6bb7784094eeeb3fedc73fb47abc60247ef60dcbcd1fe63aa3d`。但“package available”不等于某个命题已经通过 formal acceptance。

Git 已另行归档 [M5 的 BRK_DEMO 工程验收](../../brk/m5-cloud-workspace-20261128/README.md) 与 [项目衔接边界](../../../docs/BRK_PROJECT_INTEGRATION.md)；该归档证明受控工作区链路可用，不是 NS-127、XI-SOURCE-COUNT-01 或任何 NS 消费者的证书。

本会话当前可见工具目录尚未暴露 `find_lean_tasks`、workspace、revision 与 formal-run 操作，因而未能读取 NS-127 的实际 M5 task id、checked statement、source/log hashes 与 axioms。本文件不把能力清单或工作流文字升级成证书。旧远程回执在 M5 active policy 下只可作为 historical 读取，除非有新的当前任务重新验收。

## 11. 当前主任务与下一子门卡

主任务仍是 **XI-NS-GROWTH-01**：在真实 pair-provenance source atoms 上证明

\[
\int_0^\infty N_\star(R)R^{-2}\,dR=\infty,
\]

或构造真实 divergence-free same-parent NS 超稀疏实现。v0.2 的 scalar/measure countermodel 已经完成，不能再把 source-owned、canonical、disjoint、bounded participation、标量 enstrophy ODE 或正确的 \(\Xi=\Lambda L\) 本身当作缺失条件。

AH97–99 的恢复进一步给出：

1. \(\Xi_k\asymp k\) 的 dense records 仍可通过时间 fan-in 重复使用有限支付；
2. AH95 支付可局部化到半径趋零的 Galilean tubes，但 tube multiplicity 仍可无界；
3. common-tip Gaussian–Galilean Gram 只有 \(1/|v-w|\) 尾部，固定 target-blind Bessel packing 失败；
4. coherent records 应先按同一 carrier 合并，再处理 selector 是否递推。

本轮 [AH99 选择器审查](ah99-selector-audit-20261128.md) 又证明：AH99 所写
\(\beta\mapsto\chi R_n^\beta\) 是仿射映射，\(T_n^*T_n\) 按原写法没有定义；即使齐次化，最大谱方向也不解决 AH90 的 admissible residual minimization。正确对象是

\[
J_n(\beta)=\frac12\|a_n-\mathcal L_n\beta\|^2,
\qquad
G_n=\mathcal L_n^*\mathcal L_n,
\qquad
b_n=\mathcal L_n^*a_n,
\]

而 selector 稳定性由底谱 coercivity、source-data continuity 与 admissible-set transport 控制。工件内已给出共同闭凸可行集上的精确变分稳定性定理。

### 下一项唯一可执行动作：XI-SELECTOR-TRANSPORT-01

在 AH99 recurrent-carrier 几何上先固定 selector domain／Hilbert metric／operator class 及明确的 localized cutoff/query，再二选一：

1. 证明拉回后的 \((a_n,\mathcal L_n,C_n)\) 连续，并在可行差方向得到尺度正确的底谱 coercivity，由此推出 selector recurrence；或
2. 构造真实 divergence-free same-parent NS recurrent carrier，使
   \(\lambda_{\min}(G_n)\to0\) 且 admissible selectors chattering。

**必须保留的桥接义务：**

- source atom 与合法表示等价关系；
- carrier、cutoff、query 与 AH95 payment tube 的同一对象绑定；
- selector 是点态三维 transport 还是 windowed／projective function space；
- AH90 admissible sets 的跨记录运输；
- selector minimizer 与实际 AH95 query 的绑定；
- recurrent carrier quotient 后的跨记录 multiplicity；
- \(\Xi\) 与 AH 原定义以及父耗散支付的同一对象绑定。

**成功标准。** 得到真实 recurrent carrier 上的 selector recurrence，或得到真实 NS 的底谱退化／chattering realization；随后才能进入 source-atom predecessor law 和层析计数。仅给固定线性谱隙、trace 大、tube 半径趋零或瞬时径向见证不算成功。

**停止／重开条件。** 若 selector domain 仍未类型化，先固定它及所用谱／trace 的存在条件；若 cutoff/query 依赖 \(\beta\)，先写出其非线性依赖；若无法把 AH99 carrier inclusion 与 AH95 selector 绑定，停在该缺口并登记所需原定义。取得实际 cocycle、M5 task discovery 或真实同父构造后重开。

## 12. 本轮结论

\[
\boxed{
\begin{array}{c}
\displaystyle \sum_r\Xi(r)^{-1}
=
\displaystyle\int_0^\infty N_\star(R)R^{-2}\,dR,\\
\text{cofinality does not prevent summable thinning},\\
\text{constant-factor predecessor control is insufficient},\\
\text{source ownership and }D=1\text{ still allow a superlacunary finite ledger},\\
\text{the missing input must be genuine NS record-generation rigidity},\\
\text{and AH99 selector stability is a constrained affine bottom-spectrum problem}.
\end{array}}
\]

这是 exact reformulation + scoped ledger-level no-go，不是 Ξ 墙已经关闭，也不是同父 NS 反例。
