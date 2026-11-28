# Ξ 跨记录表示不变性：稀疏化障碍与源计数目标 v0.1

日期：2026-11-28（Asia/Shanghai）  
任务：NS-01 / A1AH97 cross-record representation-invariant anti-lacunarity  
状态：有界结构性推进；手工证明已写出，尚无当前 Lean 证书，不结清 NS、Gate P、Ξ 或 BRK 根债务。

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

- Git 基线：`e153eb17698c4e798fbfbc5186ab7703ba6f6f63`。
- AH95–96 精确恢复源：`REC-AH-08H_AH93-96.md`，851 行，SHA-256  
  `3fa6fd18d9fd888d566511ee84ed55bacec6b0077d315f99801fe5d83485b934`。该源目前未提交到公开仓库，本文件不替代原文。
- Gate P 源仅用于边界核对，未进入本轮证明：
  - `REC-AH-07A_AH176-181.md`，SHA-256 `bd7cb83826004e129b9e64c7193ed99247f5ca56e94a60a3814f7c526badaa24`；
  - `REC-AH-07B_AH182-187.md`，SHA-256 `f404e268024a3123dfec9a253536da22f4d9e3d76fbf8fbba1601e50806f22a3`；
  - `REC-AH-07C_AH188-189.md`，SHA-256 `d84540fe935287e2097079adabba95271dcfa9fafff9da16b6ec45cf9220e225`。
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

## 7. 径向结果怎样进入、怎样不能进入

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

## 8. 证据状态与 BRK 更新

本文件的命题 A–D 是本轮写出的解析证明，证据等级为：

\[
\texttt{human-readable analytic proof / not Lean-certified / not core-bound}.
\]

在线 BRK 能力目录已经升级为 M5 持久工作区策略，并列出 reviewed package `brk.radial-budgets`，digest  
`abbfecc96ca1c6bb7784094eeeb3fedc73fb47abc60247ef60dcbcd1fe63aa3d`。但“package available”不等于某个命题已经通过 formal acceptance。

Git 已另行归档 [M5 的 BRK_DEMO 工程验收](../../brk/m5-cloud-workspace-20261128/README.md) 与 [项目衔接边界](../../../docs/BRK_PROJECT_INTEGRATION.md)；该归档证明受控工作区链路可用，不是 NS-127、XI-SOURCE-COUNT-01 或任何 NS 消费者的证书。

本会话当前可见工具目录尚未暴露 `find_lean_tasks`、workspace、revision 与 formal-run 操作，因而未能读取 NS-127 的实际 M5 task id、checked statement、source/log hashes 与 axioms。本文件不把能力清单或工作流文字升级成证书。旧远程回执在 M5 active policy 下只可作为 historical 读取，除非有新的当前任务重新验收。

## 9. 下一项唯一任务：XI-SOURCE-COUNT-01

**精确目标。** 在 AH95–96 的真实记录生成机制中，定义一个不依赖编号的 source-owned 记录集合 \(\mathcal R_\star\)，并二选一：

1. 证明存在统一 \(c>0\)，使
   \[
   N_\star(R)\ge cR
   \quad\text{对所有充分大的 }R;
   \]
   或
2. 构造满足当前已付 AH95–96 条件的同父模型，证明该计数律可失败，并指出缺失的最小结构假设。

**必须同时登记的桥接义务：**

- source atom 与合法表示等价关系；
- canonical selection 对父历史的依赖；
- pairwise-disjoint 与 cofinal；
- 跨记录重数／参与度上界；
- \(\Xi\) 与 AH 原定义的一致性；
- 与父耗散 \(\mu_u\) 的同一支付对象绑定。

**成功标准。** 得到一个可逐项检查的计数定理或同父失败模型；仅给出新的编号、阈值细分、固定倍数递推或瞬时径向见证不算成功。

**停止／重开条件。** 若 AH 原源不足以定义 source identity，则停止在精确缺失定义处；取得原定义、M5 工具刷新或同父构造后重开。

## 10. 本轮结论

\[
\boxed{
\begin{array}{c}
\text{cofinality does not prevent summable thinning},\\
\text{constant-factor predecessor control is insufficient},\\
\text{unbounded record multiplicity destroys invariance},\\
\text{a source-owned counting lower law is a precise sufficient target}.
\end{array}}
\]

这是一项 reformulation + reduction，不是 Ξ 墙已经关闭。
