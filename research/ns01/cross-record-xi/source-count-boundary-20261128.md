# XI-SOURCE-COUNT-01：有限支付、次线性计数与同父标量模型

日期：2026-11-28（Asia/Shanghai）。基准提交：`7b876728fe71f863604820e2349fb643215d11ff`；源恢复基准为 Ξ v0.1；整合时跟随 `09a93621802551b5a5fe6f6936c1b026ea2cb1e3` 的 [Ξ v0.2](README.md) 与 XI-NS-GROWTH-01，不回退消费者或主任务。

## 1. 来源、恢复纠正与证据状态

本轮起初读取 e153eb1，准备恢复径向 NS-127；再次核对时发现 PR #6 已将唯一主任务切换为 Ξ 源计数。未执行径向核验即关闭认领 PR #7，改接当前主轨。随后主会话又合入 v0.2 的层析公式与基础 scalar/measure no-go；本篇只作 FLOW-02 原文核对及附属账本细化，不把该主成果重复记作本轮发现。没有并行激活 BL-01。

用户随后提供私有原稿 `REC-AH-08H_AH93-96.md` 的可读路径。实际读取原始字节 26,001，851 行，SHA-256 为 `3fa6fd18d9fd888d566511ee84ed55bacec6b0077d315f99801fe5d83485b934`，与既有登记完全一致。本轮直接核对 §4、§5 及末尾冻结总结，主要定位如下：

| 原文行 | 本轮恢复的条件 |
| --- | --- |
| 489–495、535–544 | 固定合法阈值对下，$L_n\mathfrak d_n\ge c_{\lambda,\kappa}>0$；$\Lambda_n=M_n/\sqrt{B_n}$，$\mathfrak d_n=\Lambda_n\mu_u(I_n)$ |
| 515–529、592–620 | good-D 与 $1\ll L_n\ll B_n$；每个固定阈值子对同样适用，不能只检查一个自由数列 |
| 622–663 | 有限阈值细分只有同一物理区间的重分配；不授权用无穷阈值副本制造总支付 |
| 665–700 | 原文给出 single-timeline scalar separator 的结构；明确不是无散度 NS 实现 |
| 704–746 | $\Xi_n=\Lambda_nL_n$；同父不交抽取的倒数和有限，反稀疏性仍未支付 |

不能把 $\Xi$ 重新当成与 $M,B,L$ 无关的自由权重；不能将 `STRONG-PASS` 文本标签当成 Lean 证书。本轮没有复核 AH90–91 的全部场构造，也没有把整份私人原稿公开上传。

下文命题为完整写出的解析推导；程序仅做已知构造的有限前缀精确复算。**not Lean-certified / not core-bound / not a true NS counterexample**。不主张首创性，不启动收据试点 T0。

## 2. 有限支付给出的必要计数律

**命题 1（统一支付下的次线性计数）。** 设 $\mathcal S$ 是可数记录集，$\Xi(r)>0$；所有 $I_r$ 是同一父测度 $\mu$ 下的可测两两不交窗口，$\mu(P)<\infty$。固定 $\beta>0$，对每个 $r\in\mathcal S$ 都有

\[
\mu(I_r)\ge\frac{\beta}{\Xi(r)}.
\]

令 $N_{\mathcal S}(R)=\#\{r:\Xi(r)\le R\}$。则

\[
\sum_{r\in\mathcal S}\Xi(r)^{-1}\le\mu(P)/\beta<\infty,
\qquad N_{\mathcal S}(R)<\infty,
\qquad \boxed{N_{\mathcal S}(R)/R\longrightarrow0.}
\]

**证明。** 同父不交与可数可加性给第一式。若某个有限 $R>0$ 下有无穷个记录，每项至少 $1/R$，与第一式矛盾。任给 $\varepsilon>0$，选有限 $F\subset\mathcal S$ 使 $\sum_{r\notin F}\Xi(r)^{-1}<\varepsilon$，于是

\[
\frac{N_{\mathcal S}(R)}R
\le\frac{|F|}R+
\sum_{r\notin F,\,\Xi(r)\le R}\frac1R
\le\frac{|F|}R+\varepsilon.
\]

令 $R\to\infty$，再令 $\varepsilon\downarrow0$ 即得。证毕。

若窗口不完全不交，但有已证的统一参与度 $D<\infty$，即 $\sum_r\mathbf1_{I_r}\le D$ 在同父测度下几乎处处成立，同一证明把预算换为 $D\mu(P)$。这里的 $D$ 是跨记录条件，不是 NS-126 单个残差内部的因子5。

**对源条件的条件性应用。** 固定原 AH 合法阈值对及其统一支付常数后，对任一已合法取得的同父不交抽取，AH96 的可和性还可写成 $N(R)=o(R)$。因此目标 $N_\star(R)\ge cR$ 必须由另一个真实源生成机制给出；有限支付、余终或“canonical”这个名称本身不能支付它。取得真实源生成下界仍可能与有限父预算形成所需矛盾，本命题不排除那条路线。

**跟随 v0.2 的精确消费者。** 当前目标是 $\int_0^\infty N_\star(R)R^{-2}dR=\infty$，与倒数和发散等价；线性计数只是旧的一个充分条件。$N(R)=o(R)$ 是有限支付下的必要描述，不是可和性的充分判据，不能用它代替当前消费者。例如 $n\ge1$ 时 $\Xi_n=n\log(n+1)$ 的计数次线性，但倒数和仍发散：每个 $[2^k,2^{k+1})$ 块的倒数和有 $c/(k+2)$ 的下界。此例不满足有限统一支付前件，不与命题1冲突。

不混合不同阈值对的常数；不把全部有理子对重新当独立记录加入 $N$。

## 3. 一个精确且可复算的标量模型

下文 T⋆ 仅为模型端点，μ 是标量测度而非已构造的 μ_u；R_n 是模型尺度，不是计数函数的自变量 R。

下面构造同时绑定 $\Xi=\Lambda L$、good-D、固定子对下界、同父有限支付和表示无关的记录身份。它比自由指定一列 $\Xi$ 多这些显式关系；仍不是原 AH 的真实 physical collision 源。

取 $s_0=4$，$s_{n+1}=s_n^2$，定义

\[
R_n=s_n^2,\quad L_n=s_n^2(2s_n+1),\quad
M_n=L_n^2,\quad g_n=s_n^2+s_n,
\]
\[
B_n(v)=R_n^2+L_nv\quad(0\le v\le1),\qquad B_n(1)=g_n^2,
\]
\[
\Lambda_n=M_n/g_n,\quad
\Xi_n=\Lambda_nL_n=L_n^3/g_n,\quad
\ell_n=L_n/M_n^2=L_n^{-3}.
\]

这里 $M_n\asymp R_n^3$，$L_n\asymp R_n^{3/2}$；不是声称与原文的 $M_n=R_n^3$、对数阈值钟逐字相同。仿射阈值钟服务下面明确列出的标量条件；原 AH 的阈值查询、record-max 与 NS 场一致性另待证明。

### 3.1 单父时间线与光滑程度

在长度为 $\ell_n$ 的区间 $I_n$ 上设 $\mathfrak g(t)=g_n$。相邻平台之间连接成严格递增的 $C^1$ 过渡。记

\[
h_n=g_n^{-2},\quad\epsilon_n=h_{n+1}/4,\quad
D_n=(h_n-h_{n+1})/2-\epsilon_n>0.
\]

因 $g_{n+1}\ge2g_n$，有 $D_n>0$。用 $h=\mathfrak g^{-2}$ 描述一次过渡：第一段长度 $\epsilon_n$ 上
$h(u)=h_n-u^2/\epsilon_n$；第二段长度 $D_n$ 上
$h(v)=h_n-\epsilon_n-2v$；第三段长度 $\epsilon_n$ 上
$h(w)=h_{n+1}+(\epsilon_n-w)^2/\epsilon_n$。

三个连接点的值及一阶导数匹配；$h$ 始终为正，$-2\le h'\le0$。故 $\mathfrak g$ 在完整父时间线上为 $C^1$，在平台与过渡的连接处也满足

\[
0\le\mathfrak g'(t)=-\tfrac12 h'(t)\mathfrak g(t)^3
\le\mathfrak g(t)^3.
\]

过渡长度 $\tau_n=D_n+2\epsilon_n=(h_n-h_{n+1})/2+\epsilon_n$。依次连接全部平台与过渡，父终点
$T_\star=\sum_n(\ell_n+\tau_n)<\infty$。平台 $I_n$ 两两不交、余终于 $T_\star$，且 $\mathfrak g(t)\to\infty$。

定义同一个父测度 $d\mu=\mathfrak g(t)dt$。平台费用恰为

\[
\mu(I_n)=g_n\ell_n=g_n/L_n^3=\Xi_n^{-1},
\qquad \mathfrak d_n=\Lambda_n\mu(I_n)=1/L_n,
\qquad L_n\mathfrak d_n=1.
\]

每段过渡的两端斜坡总费用不超过
$2\epsilon_ng_{n+1}=1/(2g_{n+1})$；中段 $h'=-2$ 的费用为两个平方根之差，不超过 $1/g_n$。所以过渡费用至多 $3/(2g_n)$。又有 $s_n\ge4^{n+1}$，故

\[
\sum_n\mu(I_n)\le\sum_n\frac1{4s_n^7}
\le\frac1{65532},\qquad
\sum_n\mu(\text{过渡}_n)\le\frac32\sum_n s_n^{-2}\le\frac1{10}.
\]

父总质量有限。任给 $\nu>0,E_\infty\ge0$，令
$E(t)=E_\infty+2\nu\int_t^{T_\star}\mathfrak g(s)ds$，则有标量能量等式 $E'(t)=-2\nu\mathfrak g(t)$。这不是速度场的能量证明。

### 3.2 所有固定子对与阈值细分

对固定 $0\le a<b\le1$，令 $\theta=b-a$，子窗口占平台物理时长比例 $\theta$，因而

\[
L_n(a,b)=L_n\theta,\quad
\mu(I_n^{a|b})=\theta\mu(I_n),\quad
\Lambda_{n,b}=M_n/\sqrt{B_n(b)}.
\]

于是

\[
\mathfrak d_n(a,b)
=\frac{\theta}{L_n}\frac{g_n}{\sqrt{B_n(b)}}\to0,
\]
\[
L_n(a,b)\mathfrak d_n(a,b)
=\theta^2\frac{g_n}{\sqrt{B_n(b)}}\ge\theta^2.
\]

因为 $1\le g_n/\sqrt{B_n(b)}\le1+1/s_n$，good-D 甚至有同尺度的统一上界。每个固定正间隙的绝对宽度发散，且

\[
L_n/R_n^2=2/s_n+1/s_n^2\to0,
\qquad R_n/L_n=(2s_n+1)^{-1}\to0.
\]

有限分割 $0=q_0<\cdots<q_m=1$ 的 resistance 正好为

\[
\sum_j\frac{(q_j-q_{j-1})^2}{B_n(q_j)-B_n(q_{j-1})}=1/L_n.
\]

一般固定阈值区间 $[\lambda,\kappa]$ 可用 $v=(q-\lambda)/(\kappa-\lambda)$ 赋予同一模型；下界仅增加固定阈值常数。这不是把本模型的可加测度结构自动输送给真实 AH 阈值查询。

如果需要物理时钟方向，平台起点为 $a_n$，令中心 $t_{c,n}=a_n+B_n(1)/M_n^2$，则 $A_n(t)=M_n^2(t_{c,n}-t)$ 在 $I_n$ 上从 $B_n(1)$ 到 $B_n(0)$。子对的长度确为 $L_n(a,b)/M_n^2$。中心也在父时间线内：$4R_n^2g_n^2\le L_n^4$ 给出 $t_{c,n}-\sup I_n\le h_n/4\le\tau_n$。这里仅有标量时钟，没有实际流场查询的 first-hit 证明。

### 3.3 源身份与计数失败

在这个**已声明的标量生成器**中，把记录原子定义为父函数 $\mathfrak g$ 的最大常值平台；它们就是 $I_n$。身份由实际时间区间及平台值给出，不由聊天编号给出。合法重表示仅重命名这些原子，不能把一个平台的任意子片再次算成完整记录。全体最大平台给出规范选择，参与度为1。

$\Xi_n=L_n^3/g_n\to\infty$，且其倒数和有限。由命题1，该生成器的计数满足 $N_\star(R)=o(R)$，因此任何最终统一线性下界都失败。对每个 $n$ 取 $R=\Xi_n$ 也可直接见到增长极稀疏。

**界限：**这只说明“源拥有的唯一身份、规范完整选取、同父不交余终、标量 ODE、标量能量、全部固定子对 good-D 与支付”这些显示条件仍不能给出目标计数律。它不证明本生成器是合法 NS collision generator，也不证明满足 AH90–91 的 record-max、admissible cone、真实 quadratic residual/fixed-gap identity、空间结构或 critical record-scale 的全部定义。不能将它称为真实 NS 反例或完整 AH 反例。

## 4. 实际复算与未完成项

[scalar_model.py](scalar_model.py) 使用有理数精确检查8个平台、1,016个阈值子对、支付恒等式、$\Xi=\Lambda L$、两端斜坡接续和有限分割 resistance；结果在 [scalar-model-results.json](scalar-model-results.json)。复算用 `python scalar_model.py --output 新结果文件.json`；程序拒绝覆盖已有文件，默认只打印结果。这是已知构造的有限前缀复算，不证明无限量词；无限族结论由上面的解析估计给出。未运行 Lean、未发布新的 BRK 证书、未改变消费者或生产债务。

恢复记录：用户提供私有源路径1次；原稿指纹一致。整体恢复耗时、先前模型成本及人工总负担未完整测量，记为 unknown/null。没有独立新会话或盲恢复；原稿也尚不在公开 Git 中，因此 FLOW-02 的 repository-only 全主轨验收仍未通过。

## 5. 接续当前 v0.2 前沿

XI-SOURCE-COUNT-01 的基础 scalar/measure no-go 已由主会话完成，本篇不回退该状态。当前唯一目标是 **XI-NS-GROWTH-01**：在真实 pair-provenance source atoms 上证明层析积分发散，或给出真实无散度同父 NS 的超稀疏实现。

本篇只能进一步说明：标量 enstrophy ODE、能量等式、正确的 $\Xi=\Lambda L$ 和固定子对条件仍可一起嵌入可和账本。因此不能仅靠加入这些标量标签来排除已经公开的 ledger-level no-go。需要 NS 记录生成、真实 quadratic residual、空间耦合或其他已付物理约束，提供标量模型所没有的结构。

公开 v0.2 把 AH70 same-parent pair provenance modulo authorized replay 列作 source atom 候选；本轮没有读取 AH70 原件，也未核对 AH97 以后的 predecessor law。这些具体对象的恢复、计数及 NS 动态桥是下一项义务，而不是再要求抽象 source ownership 或 $D=1$ 本身。

不把线性计数失败误报为层析积分必然有限；不把本标量模型说成 NS 反例；不替换消费者或声明 Ξ 已关闭。
