# Ξ v0.17：NS-154 §7 反向删除审计、source-row coherence 与最小 joint-incidence 目标

日期：2026-11-29（Asia/Shanghai）。  
仓库基准：main 48bc471e368e3155fdd4e22eb2557396fe0ce874。  
直接来源：

- [Ξ v0.15 局部 matched balance 与 carrier matrix](radial-local-matched-balance-offdiagonal-separator-20261129.md)，blob 18b2a9558e6979cd5ca87bf8261950872f6959df；
- [Ξ v0.16 initial-empty 非对角分离](initial-empty-offdiagonal-incidence-separator-20261129.md)，blob 87a0f251d44dba805b6f7da102123e3dd296b727；
- [NS-150 同父新生到达](../radial-stretch/NS-150-stage-audit-fresh-birth-20261129.md)，blob 01752c6bada1b53af1ab3a82e4eec0e660f18b56；
- [NS-152 高振幅源到达](../radial-stretch/NS-152-high-amplitude-source-20261129.md)，blob 8e5d9b7a838e7fd6bbfc58b9b859fd835320550b；
- [NS-154 matched threshold memory](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)，blob 90405af8e071566bfc9b5a1077b7c1795fb36a34。

证据状态：对已公开解析工件的量词、线性分解和逻辑蕴含做手工审计；新增的是一个精确的有限矩阵不可辨识结论及债务分解。本文没有构造新的 first-singular NS 解族，没有把代数 separator 升级为真实 PDE 反例，未 Lean、未独立同行复核，不结清 NS、Gate P、Ξ 或 BRK 根义务。

## 1. 结论先行

NS-154 §7 的加强条件全部保留后，现有回执仍只给出：

1. 同一全局高源标签在终端球有正 signed arrival；
2. 同一全局高源标签对全空间 matched receiver 有正长龄累计功；
3. 窗口同父、余终且时间不交；
4. 起点阈值为空，且高源阈值可远高于接收阈值。

这些事实没有给出一个 joint observable，说明“终端到达由哪一片物理 source spacetime 产生”与“正长龄功由哪一片 source、在哪个 receiver column 支付”是同一份贡献。更准确地说，当前链条在 common-carrier 之前缺两次绑定：

\[
\text{aggregate label}
\longrightarrow
\text{arrival-owning physical source row}
\longrightarrow
\text{near-terminal receiver column}.
\tag{1.1}
\]

第一箭头尚未由 NS-154 §7 支付；即使人工支付第一箭头，v0.16 又证明 initial-empty 单独不能支付第二箭头。

因此本轮的 backward deletion 裁定是：

\[
\boxed{
\text{NS-154 §7 现有 aggregate receipts 的联合，
本身不蕴含 source-row / receiver-column joint incidence。}
}
\tag{1.2}
\]

这不是说阈值分离、同父首次奇异结构在真实 PDE 中永远无用；而是说当前已证明的使用方式只产生全局标量与时间信息。若要继续 incidence 路线，必须加入一个新的、显式含有共同 source mask 与共同空间 carrier 的 PDE 命题，不能再从现有回执重排得到。

## 2. 把 NS-154 §7 写成 source–receiver 数据

固定 NS-154 §7 的一个事件窗口 \([a,t]\)、阈值 \(k<\ell\)、终端球/cell \(\delta\) 及其有界测试 \(\phi_\delta\)。取任意有限 physical source-density partition

\[
p_\alpha\ge0,
\qquad
\sum_\alpha p_\alpha=1,
\tag{2.1}
\]

并按 v0.15 定义实际标签

\[
(\partial_s+b\cdot\nabla-\nu\mathcal L_5)\Omega_\alpha
=
\partial_z\!\left(p_\alpha H_\ell(\mathcal F)\right),
\qquad
\Omega_\alpha(a)=0.
\tag{2.2}
\]

于是

\[
\Omega_{>\ell}=\sum_\alpha\Omega_\alpha,
\qquad
U_{>\ell}=\sum_\alpha U_\alpha.
\tag{2.3}
\]

定义 terminal signed-arrival row

\[
J_{\alpha\delta}
:=
\langle\phi_\delta,\Omega_\alpha(t)\rangle_{dA}.
\tag{2.4}
\]

这里使用 signed pairing，而不是把每个 row 的绝对值相加，因为 NS-152.7 的实际回执正是对全新生终端符号测试的高源 signed contribution。线性给

\[
J_\delta
:=
\langle\phi_\delta,\Omega_{>\ell}(t)\rangle_{dA}
=
\sum_\alpha J_{\alpha\delta}.
\tag{2.5}
\]

再取 receiver partition

\[
q_\gamma\ge0,
\qquad
\sum_\gamma q_\gamma=1.
\tag{2.6}
\]

把 NS-154 §6 的耗散年龄查询同时按 source density \(p_\alpha\) 线性分解，记相应长龄径向速度为 \(U_{\alpha,\mathrm{mem}}\)，并定义

\[
W^{\mathrm{mem}}_{\alpha\gamma}
:=
-\int_a^t\!\int
q_\gamma U_{\alpha,\mathrm{mem}}
H_k(\mathcal F)\,r^2\,dA\,ds.
\tag{2.7}
\]

该年龄切分随接收时刻查询，但对 source density 仍是线性的；因此

\[
W^{\mathrm{mem}}
=
\sum_{\alpha,\gamma}
W^{\mathrm{mem}}_{\alpha\gamma}.
\tag{2.8}
\]

NS-154 §7 实际给出的两条正回执可写为

\[
J_\delta>\frac{5\nu}{72},
\tag{2.9}
\]

\[
W^{\mathrm{mem}}
\ge
\left(\frac12-\varepsilon\right)P_c(a,t).
\tag{2.10}
\]

式 (2.9) 是 arrival matrix 的总行和；式 (2.10) 是 work matrix 的全部元素总和。二者共享“全局高源标签”这一粗索引，但没有一个已证不等式比较 \(J_{\alpha\delta}\) 与同一 \(\alpha\) 的 row work

\[
R_\alpha:=\sum_\gamma W^{\mathrm{mem}}_{\alpha\gamma}.
\tag{2.11}
\]

更没有比较它与终端邻域中的 near-column work

\[
N_{\alpha\delta}
:=
\sum_{\gamma\sim\delta}
W^{\mathrm{mem}}_{\alpha\gamma}.
\tag{2.12}
\]

## 3. 定理 A：aggregate arrival 与 aggregate work 不选择同一 source row

**命题 A（有限矩阵不可辨识）。** 给定任意 \(A_0>0\)、\(D>0\)，存在两个 source rows 与 near/far 两个 receiver columns 的非负数据，使

\[
\sum_\alpha J_{\alpha\delta}=A_0,
\qquad
\sum_{\alpha,\gamma}W_{\alpha\gamma}=D,
\tag{3.1}
\]

但不存在任何 row \(\alpha\) 同时满足

\[
J_{\alpha\delta}>0,
\qquad
\sum_\gamma W_{\alpha\gamma}>0.
\tag{3.2}
\]

**证明。** 取

\[
\begin{array}{c|c|cc}
 &J_{\alpha\delta}&W_{\alpha,\mathrm{near}}&W_{\alpha,\mathrm{far}}\\
\hline
\alpha=1&A_0&0&0\\
\alpha=2&0&0&D
\end{array}
\tag{3.3}
\]

即可。全部数据均非负，故该分离不依赖 signed cancellation。若要求 work 为长耗散年龄贡献，就把 \(D\) 全部登记为第二行的 memory work；结论不变。证毕。

这个命题只说明**当前回执所保留的信息不足**，不声称表 (3.3) 已由一条真实 NS 历史实现。它的作用是阻止以下错误推理：

\[
\sum_\alpha J_{\alpha\delta}>0,
\quad
\sum_\alpha R_\alpha>0
\quad\Longrightarrow\quad
\exists\alpha:\ J_{\alpha\delta}>0,\ R_\alpha>0.
\tag{3.4}
\]

即便所有 row work 均非负，(3.4) 仍然错误。若允许实际 signed work，信息缺口只会更大。

### 3.1 为什么把全部 source 称作一个 row 没有解决问题

令 \(p\equiv1\) 时，确实可把整个 \(H_\ell\) 标签视为一个粗 row，于是 (2.9) 与 (2.10) 形式上属于“同一 row”。但这个 row 覆盖窗口内所有 source spacetime，已经遗忘终端 arrival 的物理来源；它不能充当 source-owned local carrier。

反过来，一旦把 source 细分到物理 cells，uniform arrival 可能被任意细分稀释。故真正的 row 不能只是任意标签编号。它必须由一个 representation-invariant 的物理 source mask、source tube 或有界重数的 canonical source decomposition 给出。

因此缺口不是“给矩阵加一个 row 名字”，而是：

\[
\text{从 aggregate label 中恢复一份物理、可定位、不可由别名细分伪造的 source owner。}
\tag{3.5}
\]

## 4. 定理 B：即使 row 已绑定，near column 仍是独立义务

人工假设已经选得同一 row \(\alpha_\star\)，并且

\[
J_{\alpha_\star\delta}\ge A_0,
\qquad
R_{\alpha_\star}\ge D.
\tag{4.1}
\]

这些条件仍不推出 near incidence。代数上可取

\[
W_{\alpha_\star,\mathrm{near}}=\eta D,
\qquad
W_{\alpha_\star,\mathrm{far}}=(1-\eta)D,
\qquad
\eta\downarrow0.
\tag{4.2}
\]

更重要的是，v0.16 已把 (4.2) 的 \(\eta\to0\) 机制实现为真实有限正规 NS 历史：起点同阈值全局为空，同一 actual row 在源区有 terminal arrival 和正总 work，但

\[
\frac{|W_{\alpha_\star,\mathrm{near}}|}
{W_{\alpha_\star,\mathrm{far}}}
\longrightarrow0,
\tag{4.3}
\]

且 far column 可跨过任意预设有限抛物 aperture。

v0.16 只取 \(k=\ell\)，故它不是真实 PDE 层面对 NS-154 §7 分离阈值版本的反例；但它严格证明 row coherence 与 column incidence 是两个不同命题，不能用一个“同一高源标签”同时代替。

## 5. NS-154 §7 的 backward deletion audit

下面逐项检查 v0.16 尚未使用的结构。裁定问题不是“它在未来是否可能有用”，而是“当前已证明的哪一条式子把 source row 与 receiver column 联合起来”。

| 结构 | 当前实际作用 | 未提供的信息 | 裁定 |
| --- | --- | --- | --- |
| \(k>\|\mathcal F(a)\|_\infty\) | 清空起点 matched receiver 和新高源标签 | 后续哪一处先越 \(k\)，以及哪个 \(k\)-receiver 为 arrival row 支付 | 只给 initial-empty |
| \(\ell\ge m k\), \(m\to\infty\) | 分开高振幅 source 与较低阈值 receiver；支付 low/intermediate source error | 空间位置、source row、receiver column；尤其不禁止远区停在 \(k<|\mathcal F|<\ell\) 而只做 receiver | amplitude-only |
| first-singular \(P_c\to\infty\) | 使固定参数余量可被 \(\varepsilon P_c\) 吸收，产生大 global demand | demand 由哪个 source row、哪个 receiver column承担 | global scalar |
| 长耗散年龄 \(W_{\mathrm{mem}}\gtrsim P_c\) | 排除全部正功来自最近耗散年龄 | memory source 的空间 owner 与终端球、receiver column 的共同位置 | time-only query |
| NS-150/152 terminal selection | 选择终端球 \(\delta\)、符号测试 \(\phi_\delta\) 并给 aggregate high-source arrival | 产生该 arrival 的 canonical source row；该 row 的正 work | terminal-column only |
| 同一父解 | 防止把不同初值族误称为同一历史 | 单个窗口内部的 row/column incidence | history identity only |
| 余终、严格时间不交窗口 | 支付跨事件的时间 nonduplication | 每个窗口内部 spatial nonduplication；远区 receiver 的归属 | inter-event only |
| 先选 \(a,k,\ell\)，后取足够晚 \(t\) | 固定参数误差后用 \(P_c\) 增长压过余量 | first \(k\)-crossing 规则、远区先行 receiver 禁令或收费 | no spatial selector |
| \(k_j\uparrow\infty\)、\(\sqrt{M/k_j}\to0\) | 高阈值/近轴尺度信息 | source–receiver joint support | scale-only |

因此，四类额外结构——阈值分离、同父余终、首次奇异统一 demand、终端选择——在当前证明中分别进入 amplitude、history、scalar budget 与 terminal observation；没有一项进入一个共同的 source-space × receiver-space 量。

特别地，阈值分离并不在逻辑上禁止下面的顺序：

\[
\text{远区 }B\text{ 先越 }k\text{ 但保持低于 }\ell,
\qquad
\text{源区 }A\text{ 后越 }\ell.
\tag{5.1}
\]

v0.16 没有完成 \(\ell/k\to\infty\) 下的真实 work separator，所以本文不把 (5.1) 宣称为已实现的分离阈值 PDE 反例；它只说明当前选择顺序没有写入排除此机制的条件。若阈值分离真能排除 (5.1)，那必须是一条新的动力学估计，而不是 NS-154 §7 已有量词本身。

## 6. 量词审计：现有结论在哪一步断开

NS-154 §7 的实际顺序是：

\[
a_j
\ \to\
(m_j,\varepsilon_j)
\ \to\
k_j>\|\mathcal F(a_j)\|_\infty
\ \to\
\ell_j\ge m_jk_j
\ \to\
(R_j,t_j)\text{ sufficiently late}.
\tag{6.1}
\]

随后得到同一全局标签的两条结论：

\[
J_{j,\delta_j}^{\mathrm{global}}>5\nu/72,
\tag{6.2}
\]

\[
W_{j,\mathrm{mem}}^{\mathrm{global}}
\ge(1/2-\varepsilon_j)P_{c,j}.
\tag{6.3}
\]

从 (6.2) 分解 source rows，只能得到某些 rows 的 signed arrival 总和为正；从 (6.3) 分解 work matrix，只能得到所有 rows/columns 的总和很大。要走到 common carrier，至少还需两条不存在的箭头：

\[
\begin{aligned}
(6.2)+(6.3)
&\not\Longrightarrow
\exists p_j:
J_j(p_j;\delta_j)\gtrsim\nu,\
W_j^{\mathrm{mem}}(p_j;1)\gtrsim P_{c,j},
\\
&\not\Longrightarrow
\exists p_j,q_j\sim\delta_j:
J_j(p_j;\delta_j)\gtrsim\nu,\
W_j^{\mathrm{mem}}(p_j;q_j)\gtrsim P_{c,j}.
\end{aligned}
\tag{6.4}
\]

第一行是 source-row coherence；第二行是 row-to-near-column incidence。NS-154 §7 当前停在两行之前。

## 7. 债务分解与不可再用 aggregate receipts 替代的目标

本轮 scoped 负结果记为

\[
\textbf{XI-NS154-AGGREGATE-TO-JOINT-INCIDENCE-NOGO-01}.
\tag{7.1}
\]

它只支付：NS-154 §7 的现有 aggregate receipt set 不能通过有限求和逻辑推出 joint incidence。它不支付任何真实 first-singular PDE no-go。

父债

\[
\textbf{XI-FIRST-SINGULAR-COFINAL-INCIDENCE-01}
\]

保留为 umbrella，并拆为：

### 7.1 XI-FIRST-SINGULAR-SOURCE-ROW-COHERENCE-01

在每个同父 cofinal event 中，构造一个 representation-invariant 的物理 source mask/tube \(p_j\)，而不是任意可细分的 row 名字，使

\[
J_j(p_j;\phi_j)\ge c_A\nu,
\qquad
W^{\mathrm{mem}}_j(p_j;1)\ge c_RP_{c,j},
\tag{7.2}
\]

其中 \(c_A,c_R>0\) 与 \(j\) 无关；并说明 source mask 的 refinement、replay 与 occurrence quotient 不会复制或稀释需求。

### 7.2 XI-FIRST-SINGULAR-ROW-NEAR-COLUMN-01

对同一个 \(p_j\)，构造终端 cell \(\delta_j\) 附近的 authorized receiver cutoff \(q_j\)，使

\[
W^{\mathrm{mem}}_j(p_j;q_j)
\ge c_NP_{c,j},
\qquad
c_N>0\text{ 与 }j\text{ 无关}.
\tag{7.3}
\]

该命题必须真实使用 v0.16 未具备的分离阈值、同父 first-singular 或先行 receiver 收费结构；否则会被 v0.16 的 finite equal-threshold separator 阻断。

### 7.3 representation-invariant 的直接版本

若不分两步，最小信息类型可直接写为：

> 对每个选中事件，产生同一个物理 source mask \(p_j\) 与同一个 source-owned parabolic carrier \(Q_j\)，使 terminal arrival、demand-sized positive memory work 及 receiver cutoff 同时由 \(Q_j\) 承担，并且该陈述在 source-label refinement 下不变。

也就是同时给

\[
J_j(p_j;\phi_j)\ge c_A\nu,
\qquad
W^{\mathrm{mem}}_j(p_j;q_j)\ge c_WP_{c,j},
\qquad
\operatorname{supp}\phi_j,\operatorname{supp}q_j,
\operatorname{owner}(p_j)\subset Q_j.
\tag{7.4}
\]

这里的“最小”只指必须新增 joint source/carrier 信息；(7.4) 不是唯一可能的技术表述。

完成 (7.2)–(7.4) 后，仍须另付

\[
\textbf{XI-RADIAL-CARRIER-LEAKAGE-PAYMENT-01},
\]

包括 moving-cutoff leakage、old/low/other-source work、far columns 与跨事件 overlap。之后才可进入 full-velocity 的

\[
\textbf{XI-COMMON-CARRIER-TO-AH-FIRST-HIT-01},
\]

处理 pressure、Gaussian transport、moving-anchor flux 与 actual \(M,B,L,\Xi\) crossing。

## 8. 下一有界动作

不再尝试从 NS-154 §7 的同一组全局不等式中“选一个好 row”。下一步只接受以下三种之一：

1. **正向 PDE 定理：**给出 (7.2) 的 physical source mask/tube 与统一 row-coherence；
2. **分离阈值真实 separator：**在有限正规 NS 中实现 \(k<\ell\)、initial-empty、同一 arrival row 的正总 work 仍由远区 \(k\)-receiver 主导，从而进一步停止 threshold-separation incidence；
3. **先行 receiver 收费：**证明所有在 arrival-source 出生前越 \(k\) 的远区 receiver，其对 memory work 的正贡献可由独立、同父可和预算支付；剩余 work 才可能进入 near column。

仅再次得到 global \(P_c\)、global memory age、aggregate high-source arrival、矩阵总正值或时间不交，不计为 incidence 推进。

其中最窄的下一攻击点是第三项：定义

\[
\tau_k(x)=\inf\{s\ge a:|\mathcal F(s,x)|>k\}
\tag{8.1}
\]

的合法 first-crossing receiver 分层，检查 \(\tau_k\) 早于 selected high-source ownership 的 far columns 是否具有独立熵/耗散收费。若 first-crossing 分层只重写 receiver labels、仍无 source mask correlation，应立即停止该子路线。

## 9. BRK 与作用域

本轮刷新所得 BRK 现态仍为：

- research id：NS_INTERACTION_DEV_V01；
- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；
- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- scope：normalized periodic smooth instantaneous fields；
- consumers、payments、verified results 为空；
- consumer-control、commutator、joint-budget、scale-uniformity、formal-binding 五项根义务未单独认证；
- real dynamics、infinite history、cross-object binding 与 mathematical-bound mapping 未建立。

命题 A 是有限矩阵逻辑，不是当前 BRK frozen contract 的新消费者或债务结算；v0.16 的真实有限 NS separator 也不在该冻结域内。本轮不新建 Lean 工作区，不修改生产 contract，不把 Git 合并视为证书。

## 10. 结论

\[
\boxed{
\begin{array}{c}
\text{NS-154 §7 已把同一 global high-source label 的 arrival 与 memory work}\\
\text{放进同一个同父、余终、initial-empty 事件，}\\
\text{但它没有恢复 arrival-owning physical source row，}\\
\text{也没有把该 row 的 demand-sized work 压回 terminal-near receiver column。}\\
\text{aggregate label}\neq\text{localized source owner},\\
\text{same row}\neq\text{same receiver column}.\\
\text{因此下一步必须新增 joint source/carrier PDE 信息，}\\
\text{不能再重排现有 global receipts。}
\end{array}
}
\]
