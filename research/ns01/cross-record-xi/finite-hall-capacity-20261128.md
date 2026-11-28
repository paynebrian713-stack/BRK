# Ξ 首次奇异 fresh-carrier 的有限 Hall 容量化

日期：2026-11-28（Asia/Shanghai）  
任务：NS-01 / XI-FIRST-SINGULAR-FRESH-CARRIER-01  
本轮窄化目标：XI-FIRST-SINGULAR-HALL-MARGIN-01  
Git 基准：ee9f3bb1450279892ed1b7b6a8cb1fc788cad6c8

状态：得到一个有限、精确、表示无关的容量刻画，把“fresh carrier”从全局选择问题改写为有限子族的 Hall cut 不等式。证明为手工解析证明，使用有限网络最大流—最小割与无原子测度的可分割性；不是新 Lean 证书，不结清 NS、Gate P、Ξ 或 BRK 根债务。

## 1. 本轮消费者与来源

当前消费者仍是：在同一有限耗散父历史中，对已经 source-quotient 的真实记录 \(r\) 赋予需求
\[
d_r=\frac{c_0}{\Xi(r)},
\]
其中 \(c_0>0\) 是统一单记录支付常数；记录具有实际支付区域 \(E_r\)，父耗散测度记为
\[
d\mu_u=|\nabla u|^2\,dx\,dt,
\qquad
\mu_u(X)<\infty .
\]

AH95 型单记录支付只给
\[
\mu_u(E_r)\ge d_r .
\tag{1.1}
\]
它是下面 Hall 条件的 singleton cuts，不控制多个记录是否重复使用同一物理耗散。

直接依赖：

- [Ξ v0.3](README.md)：层析恒等式、超稀疏账本反例及当前 fresh-carrier 前沿；
- [AH99 选择器审查](ah99-selector-audit-20261128.md)：source/selector 类型边界；
- [AH100–109／AH116 恢复审查](ah100-109-recovery-audit-20261128.md)：dense fan-in、generic packing stop 与 AH116 的 fresh-carrier 缺口；
- [固定记录 replay 桥](growth-replay-descent-20261128.md)：同一物理记录、同一窗口且相对换图速度为次主阶时，耗散不变且 \(\Xi'/\Xi\to1\)；
- [AH131–133 work ownership 审查](ah131-133-work-ownership-audit.md)：恢复 finite-energy owner、pair-work/address-flux 类型与四条跨记录桥；它没有给出 record quotient、统一 Ξ 权重或跨记录累加。

补充恢复的 AH147 私有历史回复没有公开迁入仓库。来源线程为 6a85c9e9-3f40-83ea-846f-6ab2764c0f65；回复字符数 17,248，UTF-8 字节数 20,868，SHA-256 为
\[
\texttt{447d11224860e168fdbac351f43ee88d54ea7a6dd05c972709ea0e552f7b4dde}.
\]
该回复完整落在当次 20,000 字符／项读取上限内。它给出 scoped 的 “parabolic dwell 或 smaller-scale heat-covariance source emission”，同时明确 cross-scale native reflection 与 non-Zeno 仍未支付。聊天标签不是独立证书。

## 2. 有限 Hall margin

令 \((X,\mathcal A,\mu)\) 是有限无原子测度空间，\(I\) 是非空有限指标集。每个 \(i\in I\) 有可测支付区域 \(E_i\subset X\) 与需求 \(d_i\ge0\)，并假设 \(D(I)>0\)。

对 \(J\subset I\) 定义
\[
D(J)=\sum_{j\in J}d_j,
\qquad
U(J)=\bigcup_{j\in J}E_j .
\]

忽略 \(D(J)=0\) 的子族，定义有限 Hall margin
\[
\boxed{
\eta_H(I)
=
\min_{\varnothing\ne J\subset I,\ D(J)>0}
\frac{\mu(U(J))}{D(J)} .
}
\tag{2.1}
\]

它只使用物理支付区域的并集、source-quotient 后的需求总和及有限子族，所以不依赖枚举顺序，也不需要先指定一个全局贪心 owner。

## 3. 定理：Hall cut 与 disjoint carrier allocation 等价

**定理 3.1（有限无原子 Hall allocation）。** 固定 \(\eta\ge0\)。下列两项等价：

1. 对所有 \(J\subset I\)，
   \[
   \mu(U(J))\ge \eta D(J);
   \tag{3.1}
   \]
2. 存在两两不交的可测集合 \(F_i\subset E_i\)，使
   \[
   \mu(F_i)=\eta d_i
   \qquad(i\in I).
   \tag{3.2}
   \]

因此能统一分配的最大需求比例恰为
\[
\boxed{
\sup\{\eta:\text{存在满足 (3.2) 的 disjoint allocation}\}
=
\eta_H(I).
}
\tag{3.3}
\]

### 证明

“2 \(\Rightarrow\) 1”立即成立。对任意 \(J\subset I\)，
\[
\eta D(J)
=
\sum_{j\in J}\mu(F_j)
=
\mu\!\left(\bigsqcup_{j\in J}F_j\right)
\le
\mu(U(J)).
\]

证明反向。把 \(\{E_i:i\in I\}\) 生成的有限 Boolean 代数分成非空 cells
\[
A_K
=
\left(\bigcap_{i\in K}E_i\right)
\setminus
\left(\bigcup_{i\notin K}E_i\right),
\qquad
\varnothing\ne K\subset I.
\]
忽略零测 cells。

构造有限流网络：

- 源点 \(s\) 到记录点 \(i\) 的容量为 \(\eta d_i\)；
- 若 \(i\in K\)，记录点 \(i\) 到 cell 点 \(A_K\) 的容量取大于 \(\eta D(I)+\mu(X)\) 的常数；
- cell 点 \(A_K\) 到汇点 \(t\) 的容量为 \(\mu(A_K)\)。

设一个有限容量割在源侧包含记录集合 \(J\)。为避免切断大容量边，它必须把所有与 \(J\) 相交的 cells 放在源侧。这些 cells 的并恰为 \(U(J)\)。该割的最小可能容量为
\[
\eta\sum_{i\notin J}d_i+\mu(U(J))
\ge
\eta\sum_{i\notin J}d_i+\eta\sum_{i\in J}d_i
=
\eta D(I),
\]
其中使用了 (3.1)。源点所有出边的总容量也是 \(\eta D(I)\)，故最大流—最小割给出一个饱和所有 \(s\to i\) 边的流。

记从 \(i\) 流入 cell \(A_K\) 的流量为 \(f_{i,K}\)。对每个 cell，
\[
\sum_{i\in K}f_{i,K}\le\mu(A_K).
\]
由于 \(\mu\) 无原子，可把 \(A_K\) 切成两两不交的可测块 \(A_{i,K}\) 及余块，使
\[
\mu(A_{i,K})=f_{i,K}.
\]
令
\[
F_i=\bigcup_{K\ni i}A_{i,K}.
\]
不同 \(F_i\) 两两不交，\(F_i\subset E_i\)，且流量守恒给
\[
\mu(F_i)=\sum_{K\ni i}f_{i,K}=\eta d_i.
\]
证毕。

**证据边界。** 这是经典有限 max-flow/min-cut 机制在无原子测度支付上的直接展开；本轮新增的是把它精确绑定到 Ξ/fresh-carrier 消费者，不主张一般 Hall 定理的首创性。

## 4. 可数消费者不需要先构造全局选择

设记录族可数，\(\mathcal F_N\) 是任意递增有限穷竭，且存在统一 \(\eta_0>0\)，使每个有限子族 \(\mathcal F\) 都满足
\[
\mu\!\left(\bigcup_{r\in\mathcal F}E_r\right)
\ge
\eta_0\sum_{r\in\mathcal F}d_r .
\tag{4.1}
\]

直接取 \(\mathcal F=\mathcal F_N\)：
\[
\eta_0\sum_{r\in\mathcal F_N}d_r
\le
\mu(X).
\]
令 \(N\to\infty\)，得到
\[
\boxed{
\sum_r d_r\le\eta_0^{-1}\mu(X)<\infty.
}
\tag{4.2}
\]

因此，为了与
\[
\sum_r\Xi(r)^{-1}=\infty
\tag{4.3}
\]
制造矛盾，不必先证明一个跨全部记录同时存在的全局可测 allocation。统一有限 Hall cuts 已经足够。

反过来，若 \(\sum_r d_r=\infty\)，则对任何穷竭
\[
\eta_H(\mathcal F_N)
\le
\frac{\mu(X)}{\sum_{r\in\mathcal F_N}d_r}
\longrightarrow0.
\tag{4.4}
\]

所以 dense fan-in 的精确、可否证签名是
\[
\boxed{
\text{finite-subfamily Hall margin collapse}.
}
\tag{4.5}
\]

## 5. 它比 bounded overlap 更弱，也更接近消费者

若每个点最多属于 \(D\) 个支付区域，则
\[
\sum_{r\in\mathcal F}\mu(E_r)
\le
D\,\mu\!\left(\bigcup_{r\in\mathcal F}E_r\right).
\]
结合 singleton payment \(\mu(E_r)\ge d_r\)，得到
\[
\mu\!\left(\bigcup_{r\in\mathcal F}E_r\right)
\ge
D^{-1}\sum_{r\in\mathcal F}d_r.
\tag{5.1}
\]
故 bounded overlap 是 Hall margin 的充分条件。

但它不是必要条件。支付区域本身可以高度重叠，只要其并集有足够容量在事后切出 disjoint subcarriers。定理 3.1 因而把以下三件事分开：

1. raw payment regions 是否重叠；
2. 是否存在足够的联合容量；
3. 是否已选择一个 canonical global owner。

当前矛盾消费者只需要第 2 项；第 3 项若为其他未来任务所需，必须另证，不能反向加重本消费者。

## 6. singleton payment 的最小回归反例

取
\[
X=(0,1],\qquad
E_n=(0,1/n],\qquad
d_n=1/n.
\]
则
\[
\mu(E_n)=d_n
\]
对每条记录都精确支付，但
\[
\sum_nd_n=\infty.
\]

对 \(\mathcal F_N=\{1,\dots,N\}\)，
\[
\bigcup_{n\le N}E_n=X,
\qquad
\sum_{n\le N}d_n=H_N,
\]
所以
\[
\eta_H(\mathcal F_N)\le H_N^{-1}\to0.
\]

这不是 NS realization。它只说明
\[
\boxed{
\text{所有 singleton cuts}
\not\Rightarrow
\text{统一 multi-record Hall margin}.
}
\]
这正是 nested dense fan-in 的容量版本。

## 7. 与层析增长的精确因子分解

最终矛盾需要两项彼此独立的输入。

### GROWTH

存在有限子族 \(\mathcal F_N\)，使
\[
D_N
:=
\sum_{r\in\mathcal F_N}\Xi(r)^{-1}
\longrightarrow\infty.
\tag{7.1}
\]
这可以来自 source-count 层析积分发散，但 generic anti-lacunarity 已被 v0.2 与 AH105–107 限定为不足。

### NONDUPLICATION

存在统一 \(\eta_0,c_0>0\)，使所有有限 source-quotient 子族满足
\[
\boxed{
\mu_u\!\left(\bigcup_{r\in\mathcal F}E_r\right)
\ge
\eta_0c_0
\sum_{r\in\mathcal F}\Xi(r)^{-1}.
}
\tag{7.2}
\]

两者结合给
\[
\mu_u(X)
\ge
\eta_0c_0D_N\to\infty,
\]
与有限父耗散矛盾。

因此原 fresh-carrier 目标可以精确重写为
\[
\boxed{
\textbf{DIVERGENT DEMAND}
+
\textbf{UNIFORM FINITE HALL MARGIN}.
}
\tag{7.3}
\]

这不是结论已证；它是消费者的无冗余因子化。

## 8. 固定记录 replay 怎样作用于 Hall margin

假设一个合法 replay 在记录层给出双射 \(r\leftrightarrow r'\)，实际支付区域由测度保持映射对应：
\[
\mu'(E'_{r'})=\mu(E_r),
\qquad
\mu'\!\left(\bigcup E'_{r'}\right)
=
\mu\!\left(\bigcup E_r\right),
\]
且
\[
a\le\frac{\Xi(r')}{\Xi(r)}\le b
\tag{8.1}
\]
有统一正有限常数。

若原表示满足 margin \(\eta\)，则
\[
\mu'\!\left(\bigcup_{r'\in\mathcal F'}E'_{r'}\right)
\ge
\eta a
\sum_{r'\in\mathcal F'}\frac{c_0}{\Xi(r')}.
\tag{8.2}
\]
反向同理损失至多 \(b\)。

所以统一可比权重与测度保持记录对应足以保持 Hall margin 是否为正。固定记录 replay 工件在其显式前件下给 \(\Xi'/\Xi\to1\) 和窗口耗散相等，因而只要 source quotient 与窗口对应另外支付，Hall 消费者在尾部稳定。

它仍不生成 Hall margin，也不证明重新执行 first-hit 后记录对应。

## 9. AH147 为什么没有旁路解决本问题

AH147 的 scoped 结果把一个 sharp landed token 分成
\[
\text{parabolic dwell}
\quad\vee\quad
\text{smaller-scale heat-covariance source emission}.
\]

这是 source ownership 的真实增量，但不推出 (7.2)：

1. emitted source 还缺 cross-scale native reflection，尚未成为事前声明的 child record；
2. 即使 reflection 支付，几何 scale descent 仍可 Zeno，AH147 自己保留了这一点；
3. 多个 emitted/dwell tokens 的支付区域仍可嵌套；逐 token provenance 只支付 singleton cuts；
4. Hall margin 要求每个有限子族的 union-capacity lower bound，不能从“每次都有某个 token”推出。

因此 AH147 可作为未来构造 \(E_r\) 与 source quotient 的输入，不能替代 multi-record joint payment。

并发合入的 AH131–133 审查与此结论相容：其实际 work 分解把二次 pair leg 与 address flux 分开，但明确保留“商类族 → 新鲜载体及发散”这条跨记录桥。Hall margin 给出了该桥的最弱 finite-union 消费者；AH131–133 没有支付它，也没有与它冲突。

## 10. BRK 对齐与证据边界

在线 BRK 状态在本轮开始时仍为：

- research id：NS_INTERACTION_DEV_V01；
- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；
- scope：normalized periodic smooth instantaneous fields；不含原始 NS 历史或全局定理；
- consumers、payments、verified results 为空，五项根义务未单独认证。

两次 related-debt 文本检索没有匹配。对 joint-budget / NonDuplicatedJointPayment 的关系查询返回 singleton、status unknown、无证书边。Hall margin 与该债务在概念上对齐，但没有 BRK transport/binding，不能记为 settlement。

本轮没有运行 Lean。有限 Hall 定理是手工证明；实际 AH payment sets、source quotient、首次奇异 Hall margin 和 divergent demand 均未形式化或 core-bound。

## 11. 下一项唯一可执行动作

下一项从模糊的 “fresh carrier theorem” 收紧为
\[
\boxed{
\texttt{XI-FIRST-SINGULAR-HALL-MARGIN-01}.
}
\]

在一个冻结的真实同父首次奇异分支上，二选一：

1. **正路线：**定义 source-quotient 记录与实际 \(E_r\)，证明存在 \(\eta_0>0\)，使 (7.2) 对每个有限子族成立；并另外支付 divergent demand (7.1)；
2. **负路线：**构造真实 divergence-free、same-parent、first-singular NS 实现，使某些有限子族
   \[
   \eta_H(\mathcal F_N)\to0
   \]
   且需求总和发散，同时满足既有 AH first-hit、source、窗口与支付约束。

成功标准不再是“看见很多记录”或“每条记录有来源”，而是得到一个实际 finite-union lower bound，或一个真实 Hall-margin-collapse 实现。没有新的首次奇异 PDE 输入时，停止继续改良普通 overlap/Carleson/record-count 论证。
