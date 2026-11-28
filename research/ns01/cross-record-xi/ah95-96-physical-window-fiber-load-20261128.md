# AH95–96 物理窗口 Hall 证书与 source-quotient 纤维负载公式

日期：2026-11-28（Asia/Shanghai）。Git 基准：`92888f23017f4c9fc52f4b2c39aa21b0c7ec5b4b`。  
任务：NS-01 / XI-NS-GROWTH-01；桥接子目标：`XI-FIRST-SINGULAR-FIBER-LOAD-01`。  
状态：手工解析定理与历史对象审查；未 Lean、未 core binding、未结清 NS、Gate P、Ξ 或 BRK 根债务。

## 1. 范围与来源边界

本篇直接核对三份私有恢复包，只公开必要的来源指纹、行段与数学结论，不上传完整原文：

- `REC-AH-08H_AH93-96.md`：26,001 bytes，851 LF，SHA-256  
  `3fa6fd18d9fd888d566511ee84ed55bacec6b0077d315f99801fe5d83485b934`。本篇使用 AH95 第 535–548 行与 AH96 第 702–746 行。
- `REC-AH-08A_AH51-56.md`：30,261 bytes，1,056 LF，SHA-256  
  `0dc76075eb6ee19c26e103e01b63082d8759be2705f0c1dc039490d84280fc8c`。本篇使用 AH55 的 history-fibre / replay-orbit 语义，第 660–805 行。
- `REC-AH-08D_AH69-74.md`：30,834 bytes，634 LF，SHA-256  
  `91906f712fd2ba29d79e0e9e9cdf423c17ed27829033698b71d48c0b455376b0`。本篇使用 AH70 的 root residual / pair provenance 语义（第 158–224 行），并使用 AH74 对 provenance 与 quotient-source activation 的分型（第 505–558 行）。

本篇不使用网页摘要替代这些原文，也不把瞬时场、抽象测度账本或径向候选升级成同父首次奇异 NS 历史。

## 2. AH95–96 已经给出的共同父空间

固定一个合法阈值对 \((\lambda,\kappa)\)。AH95 定义

\[
\Lambda_n=\frac{M_n}{\sqrt{B_n}},
\qquad
\Xi_n=\Lambda_nL_n,
\]

并在同一物理父历史的耗散测度 \(\mu_u\) 上给出

\[
\boxed{
\mu_u(I_n)\ge
\frac{c_{\lambda,\kappa}}{\Lambda_nL_n}
=
c_{\lambda,\kappa}\Xi_n^{-1},
}
\tag{1}
\]

其中 \(c_{\lambda,\kappa}>0\) 在阈值对固定后与 \(n\) 无关。

AH96 又给出：所有 physical collision intervals 趋于 \(T_*\)，因而可抽取余终、两两不交的子列

\[
I_{n_1},I_{n_2},\ldots .
\tag{2}
\]

这里的“可抽取”只是存在性结论；AH96 没有指定 canonical／source-owned 选择规则。以下 Hall 结论对每一条已经选定的两两不交抽取都成立，但不自动给出不同抽取之间的表示不变性。

有限父耗散与 (1) 随即推出

\[
\boxed{
\sum_{k=1}^{\infty}\Xi_{n_k}^{-1}<\infty .
}
\tag{3}
\]

AH96 同时明确：threshold subdivision 只是切分同一个物理区间，不产生跨记录 multiplicity；所缺的是同一抽取上的 representation-invariant anti-lacunarity，例如

\[
\sum_k\Xi_{n_k}^{-1}=\infty,
\tag{4}
\]

而 (4) 当前未支付。

## 3. 定理一：物理窗口轨道的 Hall／weighted dual 已经支付

**定理 1（AH95–96 physical-window Hall certificate）。**  
取 AH96 的任意一条余终两两不交抽取 (2)。令

\[
E_k=I_{n_k},
\qquad
d_k=\Xi_{n_k}^{-1}.
\]

则对每个有限 \(J\subset\mathbb N\)，

\[
\boxed{
\mu_u\!\left(\bigcup_{k\in J}E_k\right)
\ge
c_{\lambda,\kappa}\sum_{k\in J}d_k.
}
\tag{5}
\]

并且对所有非负权重 \(a_k\ge0\)，

\[
\boxed{
\int
\max_{k\in J}
\bigl(a_k\mathbf 1_{E_k}\bigr)
\,d\mu_u
\ge
c_{\lambda,\kappa}
\sum_{k\in J}a_kd_k.
}
\tag{6}
\]

**证明。** \(E_k\) 两两不交，所以

\[
\mu_u\!\left(\bigcup_{k\in J}E_k\right)
=
\sum_{k\in J}\mu_u(E_k)
\]

且

\[
\max_{k\in J}
\bigl(a_k\mathbf 1_{E_k}\bigr)
=
\sum_{k\in J}a_k\mathbf 1_{E_k}.
\]

分别代入 (1) 即得 (5)–(6)。证毕。

若沿用此前 Hall 工件的归一化需求

\[
\widetilde d_k=\alpha_0\Xi_{n_k}^{-1}
\qquad(\alpha_0>0),
\]

则 uniform Hall margin 至少为 \(c_{\lambda,\kappa}/\alpha_0\)。

这个结论不需要先证明 \(\mu_u\) 无原子：finite Hall cuts 与 weighted max-support inequality 已经成立。只有进一步把窗口切成指定测度的 disjoint subcarriers 时，才需要无原子前件。

因此，在 **AH95–96 physical collision record** 这一层：

- COMMON BASE 已有：同一父历史的物理时间线与 \(\mu_u\)；
- PAYMENT REGION 已有：\(E_k=I_{n_k}\)；
- DEMAND BINDING 已有：\(d_k=\Xi_{n_k}^{-1}\)；
- NONDUPLICATION 在每条已选定的两两不交抽取上已有：直接给出 (5)–(6)；canonical／source-owned 抽取规则仍未付；
- 未付的是 GROWTH／anti-lacunarity；而当前实际抽取反而满足 (3)。

所以本定理没有产生矛盾，也没有关闭 Ξ 墙。它只是把原来的“Hall 与 growth 都未知”精确修正为：**物理窗口轨道上 Hall 已付，growth 未付。**

## 4. 定理二：coarse whole-window 纤维负载公式与一般 fibre-Hall 分解

物理窗口记录与 source-quotient records 不能未经绑定混为一谈。下面给出二者之间的精确 adapter。

设 \((X,\mu)\) 是测度空间，\(\{I_k\}_{k\in K}\) 两两不交，且

\[
m_k=\mu(I_k).
\]

设 \(R\) 是可数记录集，并有记录到物理窗口的映射

\[
\pi:R\to K.
\]

给每个 \(r\in R\) 一个需求 \(d_r\ge0\)，并令

\[
E_r=I_{\pi(r)},
\qquad
D_k=\sum_{\pi(r)=k}d_r
\]

为第 \(k\) 个物理窗口上的总纤维负载；允许 \(D_k=+\infty\)。

定义所有 finite Hall cuts 的最优统一常数

\[
\eta_*=
\inf_{\substack{\varnothing\ne F\subset R\\F\ {\rm finite}\\
\sum_{r\in F}d_r>0}}
\frac{\mu(\bigcup_{r\in F}E_r)}
{\sum_{r\in F}d_r}.
\tag{7}
\]

**定理 2（disjoint-window fibre-load formula）。**

\[
\boxed{
\eta_*
=
\inf_{k:D_k>0}\frac{m_k}{D_k}.
}
\tag{8}
\]

约定 \(m_k/\infty=0\)，零负载纤维从下确界中略去。

**证明。**

先证下界。任取有限 \(F\subset R\)，由窗口两两不交，

\[
\mu\!\left(\bigcup_{r\in F}E_r\right)
=
\sum_{k\in\pi(F)}m_k.
\]

若 \(\eta\le \inf_{k:D_k>0}m_k/D_k\)，则 \(m_k\ge\eta D_k\)，故

\[
\sum_{k\in\pi(F)}m_k
\ge
\eta\sum_{k\in\pi(F)}D_k
\ge
\eta\sum_{r\in F}d_r.
\]

所以 \(\eta_*\ge\inf_k m_k/D_k\)。

反向固定一个 \(D_k>0\)。取同一纤维中的有限子集 \(F_j\) 使
\(\sum_{r\in F_j}d_r\uparrow D_k\)。这些集合的联合支付区域始终只是 \(I_k\)，故

\[
\eta_*
\le
\frac{m_k}{\sum_{r\in F_j}d_r}.
\]

令 \(j\to\infty\)，得到 \(\eta_*\le m_k/D_k\)。再对 \(k\) 取下确界即得 (8)。证毕。

同一常数也是 weighted max-support inequality 的最优常数。事实上，对有限 \(F\subset R\) 与 \(a_r\ge0\)，

\[
\int_X
\max_{r\in F}
\bigl(a_r\mathbf1_{E_r}\bigr)d\mu
=
\sum_{k\in\pi(F)}
m_k
\max_{\substack{r\in F\\\pi(r)=k}}a_r.
\tag{9}
\]

若 \(m_k\ge\eta D_k\)，则 (9) 至少为

\[
\eta\sum_{k\in\pi(F)}
D_k
\max_{\substack{r\in F\\\pi(r)=k}}a_r
\ge
\eta\sum_{r\in F}a_rd_r.
\tag{10}
\]

反过来，在单一纤维内取有限子集并令全部权重为 1，即恢复 \(m_k\ge\eta D_k\)。

**精确含义与适用条件。** 公式 (8)–(10) 使用了明确前件

\[
E_r=I_{\pi(r)}:
\]

同一纤维中的每个 record 都被授权使用整个 coarse physical window。只有在这个前件已由实际 source/payment 定义支付时，global Hall 才完全等价于逐窗口 uniform fibre-load bound。

更一般地，若实际 payment regions 仅满足

\[
E_r\subseteq I_{\pi(r)},
\]

定义第 \(k\) 个纤维自身的最优 Hall 常数

\[
\eta_k=
\inf_{\substack{\varnothing\ne F\subset\pi^{-1}(k)\\F\ {\rm finite}\\
\sum_{r\in F}d_r>0}}
\frac{\mu(\bigcup_{r\in F}E_r)}
{\sum_{r\in F}d_r}.
\tag{10a}
\]

由于不同 \(I_k\) 两两不交，整个记录族的最优常数精确为

\[
\boxed{\eta_*=\inf_k\eta_k.}
\tag{10b}
\]

证明只需把任意 finite cut 按纤维分组；其比值是各非空纤维 cut 比值的、以需求为权的平均，反向则取单个纤维。此时单独控制 \(D_k\) 只是必要的 coarse capacity bound，不足以排除同一窗口内部的重叠。公式 (8) 正是 (10b) 在 \(E_r=I_{\pi(r)}\) 时的特例。

## 5. AH55 与 AH70 没有提供映射 \(\pi\)

### 5.1 AH55 的 quotient 类型

AH55 定义的是 saturated-\(O\) **same-parent history fibre** 上的 authorized replay groupoid orbit：

\[
\mathscr Q_\Delta^{rep}
=
\mathscr F_\Delta^{O,0}/\mathcal G_{rep}.
\]

它支付 exact authorized replay 对 global regularity predicate 的 scoped nullity，并明确 frozen-root / record consumer replay covariance 仍未支付。

因此 AH55：

- 给出了哪些 representations 可视为同一历史轨道；
- 没有把 quotient orbit 映到 AH95 的某个 physical collision window；
- 没有给出一个窗口内保留多少 source records；
- 没有控制这些 records 的 reciprocal-\(\Xi\) 总需求。

### 5.2 AH70 的 provenance 类型

AH70 把 full marked root field 识别为 same-parent PDE future-sufficient state，区分 PORT-NET-ZERO 与 ROOT-NULL，并把 raw event count／genealogy BV 撤销为 final invariant currency。它把 pair provenance / root-effective response tail 指为 representation-invariant dynamic completion。

因此 AH70：

- 说明 raw loop count 不能充当最终 source identity；
- 指定了更合理的动态 source atom 候选；
- 仍没有定义 pair-provenance atom 到 AH95 物理窗口的映射 \(\pi\)；
- 也没有把 pair residual、\(\Xi\) 与单窗口总负载 \(D_k\) 绑定。

故从现有历史不能合法声称 source quotient 已经是 physical-window extraction 的一一重命名。

### 5.3 AH74 明确拒绝 provenance 到 quotient source 的免费升级

AH74 在预声明 log-time interval 上定义 quotient-source activation currency

\[
\mathscr A_{n,M}^{qsrc}(I)
=
\int_I\mathfrak R_{n,M}(s)^2\,ds,
\qquad
\mathscr A_{n,\infty}^{qsrc}(I)
=
\sup_M\mathscr A_{n,M}^{qsrc}(I),
\]

并明确写出：AH42 source provenance 是 collision port/current 的来源账，AH17 quotient nonlinear source 是 modulo uniform transport 的 source；二者类型不同，现有 D/O current ledger 不蕴含 qsrc activation floor。

这不仅没有支付 \(E_r=I_{\pi(r)}\)，反而禁止把“一个物理窗口内有 provenance”直接解释成“每个 quotient-source record 获准使用整个窗口”。因此 whole-window carrier 必须作为独立 binding 证明；在此之前只能保留一般的 intra-window fibre Hall 义务。

## 6. 对 v0.5 接口结论的域分层修正

[AH25／AH131–133 到 Hall 的加权对偶](ah25-ah133-hall-dual-adapter-20261128.md) 对 **work／source records** 的结论仍然成立：那些对象只有 recordwise signed work 或 positive variation，尚未定义共同父空间上的 actual \(E_r\) 与 joint capacity。

本篇新增的是另一层：

1. 对 **AH95–96 physical collision records**，共同父空间、payment windows 与 Hall NONDUPLICATION 已由原历史给出；
2. 对 **source-quotient / pair-provenance records**，仍缺从这些 atoms 到物理窗口的合法映射 \(\pi\)；
3. 一旦 \(\pi\) 定义，global Hall 精确分解为逐窗口 fibre Hall；若实际记录获准使用整个 coarse window，才进一步缩成 (8) 的 uniform fibre-load bound。

这两条记录域不可互相替代，也不矛盾。

## 7. 当前桥接子目标

当前可执行桥接子目标收缩为

\[
\boxed{\texttt{XI-FIRST-SINGULAR-FIBER-LOAD-01}.}
\]

在固定合法阈值对及一条 AH96 余终两两不交物理窗口抽取上，需要：

1. 定义 authorized source-quotient / pair-provenance 记录集 \(\mathcal R_{\rm src}\)；
2. 构造与 authorized replay 相容的
   \[
   \pi:\mathcal R_{\rm src}\to\{I_{n_k}\};
   \]
3. 证明 actual payment regions 的 fibre typing \(E_r\subseteq I_{\pi(r)}\)，并支付下列二者之一：
   - 一般分支：\(\inf_k\eta_k>0\)；
   - coarse-window 分支：授权 \(E_r=I_{\pi(r)}\)，再证明 uniform fibre load；
4. 在 coarse-window 分支中，以 \(d_r=\alpha_0\Xi(r)^{-1}\) 证明统一单窗口负载界
   \[
   \boxed{
   \sum_{\pi(r)=k}\alpha_0\Xi(r)^{-1}
   \le
   C\,\mu_u(I_{n_k})
   \quad\text{对所有 }k,
   }
   \tag{11}
   \]
   其中 \(C\) 与 \(k\) 无关。

在 coarse-window carrier 已获授权的前件下，由定理 2，(11) 立即给 source-expanded family 的 uniform Hall margin 至少 \(C^{-1}\)。若只有 \(E_r\subseteq I_{n_k}\)，还必须支付 (10a) 的 intra-window Hall margin。

若 replay quotient 最终证明每个物理 occurrence 只保留一个 record，则纤维负载退化为 AH95 的 singleton bound；若一个窗口保留多个 atoms，则必须支付其总 reciprocal-\(\Xi\) 负载，不能靠“每个 atom 单独有 provenance”替代。

这只是 NONDUPLICATION 桥。主任务 \(\texttt{XI-NS-GROWTH-01}\) 仍须在同一 source-owned family 上独立证明 divergent demand，或给出满足完整同父首次奇异前件的真实 collapse realization。

## 8. BRK 账本核对

本轮回读 `NS_INTERACTION_DEV_V01`：

- contract：`4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5`；
- head：`945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`；
- scope 仍仅为 normalized periodic smooth instantaneous fields；
- consumers、payments、verified results 仍为空；
- `joint-budget` 仍是 unknown singleton，无 relation、无 active certificate、无 settlement；
- fixed-additive budget 没有 mathematical bound mapping，也不支持 general sharing / measure overlap；
- real dynamics、infinite scale 与 cross-component object binding 均未建立；
- 对“source quotient / physical window / fibre load / reciprocal Xi”的 textual debt search 没有命中。

所以 (5)–(11) 是公开研究工件中的手工解析结论，不是 BRK production debt payment。尤其不能把 AH95–96 的全空间同父历史对象写进当前瞬时周期 contract。

## 9. 结论

\[
\boxed{
\begin{array}{c}
\text{AH95 singleton payment}
+\text{AH96 disjoint physical extraction}
\\[1mm]\Longrightarrow\\[-1mm]
\text{physical-window Hall / weighted NONDUPLICATION};
\\[3mm]
\text{source-expanded Hall margin}=\inf_k\eta_k;
\\[2mm]
E_r=I_{\pi(r)}\ \text{时}\quad
\eta_k=
\displaystyle\frac{\mu_u(I_k)}
{\sum_{\pi(r)=k}d_r};
\\[3mm]
\text{remaining bridges: }\pi,\ \text{carrier authorization/fibre Hall, and divergent demand}.
\end{array}
}
\]

这一步把 Hall 墙切成了两个不同层级：物理窗口层已经通过；source quotient 层仍需可明确否证的纤维映射与 fibre Hall。若 whole-window carrier 获得授权，后者精确退化为纤维负载控制；若未获授权，还保留窗口内部 Hall 义务。Ξ 的真正主墙仍是同一 source-owned 抽取上的 cross-record growth／anti-lacunarity。
