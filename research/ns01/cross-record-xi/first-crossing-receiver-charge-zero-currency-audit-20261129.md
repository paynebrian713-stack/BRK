# Ξ v0.18：first-crossing receiver charge 审计、零 crossing currency 与 joint-source 重开条件

日期：2026-11-29（Asia/Shanghai）。  
仓库基准：main 8b0f6e85b9e7c63bf51e3400ce71fc7544df99fb。  
直接来源：

- [Ξ v0.15 局部 matched balance 与 carrier matrix](radial-local-matched-balance-offdiagonal-separator-20261129.md)，blob 18b2a9558e6979cd5ca87bf8261950872f6959df；
- [Ξ v0.16 initial-empty 非对角分离](initial-empty-offdiagonal-incidence-separator-20261129.md)，blob 87a0f251d44dba805b6f7da102123e3dd296b727；
- [Ξ v0.17 NS-154 source-row incidence 审计](ns154-backward-deletion-source-row-incidence-audit-20261129.md)，blob 74d67a37a04e379885fb00130f0e24b18380bf61；
- [NS-154 matched threshold memory](../radial-stretch/NS-154-matched-threshold-memory-20261129.md)，blob 90405af8e071566bfc9b5a1077b7c1795fb36a34；
- [NS-155 two-clock memory](../radial-stretch/NS-155-two-clock-memory-20261129.md)，blob 02a988c09bf80a4d7532e609024b84b9f33b3b72。

证据状态：真实正规 NS 场上的 first-crossing 恒等观察、现有局部 matched-balance 的精确代入、阈值函数的解析尺度审计及有限矩阵逻辑。没有构造新的 separated-threshold NS separator，没有证明 first-singular incidence 不可能，未 Lean、未独立同行复核，不结清 NS、Gate P、Ξ 或 BRK 根义务。

## 1. 本轮精确问题与结论

v0.17 留下的第三个候选是：若远区 receiver 在 selected high-source 出生前已经越过接收阈值 \(k\)，能否按首次越阈时间

\[
\tau_k(x)
=
\inf\{s\ge a:|\mathcal F(s,x)|>k\}
\tag{1.1}
\]

把它独立收费，从 global positive memory work 中删除，迫使剩余 work 回到 terminal-near column？

本轮结论是否定的，但作用域严格限定为：

\[
\boxed{
\tau_k\text{-only column metadata}
+
\text{现有 matched/complementary entropy receipts}
\text{ 不产生独立 first-crossing payment。}
}
\tag{1.2}
\]

原因有四层：

1. matched entropy \(\beta_k\) 和 receiver density \(H_k\) 在首次 crossing 上都为零，故 moving hit cutoff 没有正原子费用；
2. 全历史 hit cutoff 在当前 receiver support 上恒等于 \(1\)，代入局部余额只会退化回 global matched balance；
3. 固定“早已越阈”集合虽能细分 receiver columns，却引入未付的 transport/diffusion cutoff leakage 和 rest-source work；
4. \(\tau_k\) 只作用于 columns，不携带 v0.17 首先缺失的 physical source-row ownership。

因此 scoped 停止的是“仅靠 receiver first-crossing 时间给先行远区 column 收费”的版本，不停止任何真正包含 source mask、两点传播核或新独立预算的 joint PDE theorem。

## 2. 冻结对象

在真实三维全空间光滑轴对称无外力 NS 的正规窗口 \([a,T]\) 上，沿用

\[
\mathcal F=f/r,
\qquad
U=u^r/r,
\qquad
H_k(\mathcal F)=(\mathcal F^2-k^2)_+,
\tag{2.1}
\]

并假设 initial-empty

\[
\|\mathcal F(a)\|_\infty<k.
\tag{2.2}
\]

NS-154 的 matched entropy 是偶凸 \(C^1\) 函数

\[
\beta_k(x)=0\quad(|x|\le k),
\tag{2.3}
\]

\[
\beta_k(x)
=
\frac{x^2}{3}+k^2-\frac43k^{3/2}\sqrt{|x|}
\quad(|x|>k),
\tag{2.4}
\]

满足

\[
2x\beta_k'(x)-\beta_k(x)=H_k(x),
\tag{2.5}
\]

\[
\beta_k(k)=\beta_k'(k)=0,
\qquad
\frac13w_k^2\le\beta_k\le\frac12w_k^2,
\quad
w_k=(|x|-k)_+.
\tag{2.6}
\]

对光滑 cutoff \(q\)，v0.15 的局部余额为

\[
\frac{d}{dt}\mathcal E_{k,q}
+\nu\mathcal D_{k,q}
=
-\int qUH_k(\mathcal F)r^2\,dA
+
\int r^2\beta_k(\mathcal F)
(\partial_tq+b\cdot\nabla q+\nu\Delta_{\rm ax}q)\,dA.
\tag{2.7}
\]

若 \(U=U_p+U_{\rm rest}\)，其中 \(U_p\) 是某个 physical source mask \(p\) 的实际 Hodge row，则

\[
\mathcal W_{p\to k}^{q}[s,t]
=
\mathcal E_{k,q}(t)-\mathcal E_{k,q}(s)
+\nu\int_s^t\mathcal D_{k,q}
-\mathcal C_{k,q}[s,t]
-\mathcal W_{{\rm rest}\to k}^{q}[s,t].
\tag{2.8}
\]

本轮只检查 (1.1) 能否自动支付 (2.8) 右侧缺项。

## 3. 定理 A：history-hit cutoff 对 matched receiver 是恒等的

由 \(\mathcal F\) 的正规时间连续性，定义

\[
q_{\rm hit}(t,x)
=
\mathbf 1_{\{t>\tau_k(x)\}},
\tag{3.1}
\]

未 crossing 的点取 \(\tau_k=\infty\)。则逐点有

\[
q_{\rm hit}(t,x)H_k(\mathcal F(t,x))
=
H_k(\mathcal F(t,x)),
\tag{3.2}
\]

\[
q_{\rm hit}(t,x)\beta_k(\mathcal F(t,x))
=
\beta_k(\mathcal F(t,x)).
\tag{3.3}
\]

证明很直接：若当前 \(|\mathcal F(t,x)|>k\)，时间连续性使 crossing 已在严格更早时发生，故 \(q_{\rm hit}=1\)；若当前不在高区，则 \(H_k=\beta_k=0\)。

同理，对 matched dissipation density

\[
d_k
=
r^2\beta_k''(\mathcal F)|\nabla\mathcal F|^2
+\beta_k(\mathcal F)
\tag{3.4}
\]

有

\[
q_{\rm hit}d_k=d_k
\quad\text{a.e.}
\tag{3.5}
\]

因为低区 \(\beta_k''=0\)，阈值等值集的弱高区梯度项 a.e. 为零。

所以即使能把非光滑 \(q_{\rm hit}\) 合法代入 (2.7)，全部 receiver、entropy 与 matched-dissipation 项都原样返回 global identity。它没有把当前 active receivers 分成早/晚 columns；它只在已经退出高区、因而当前 receiver density 为零的点保存历史标记。

### 3.1 首次 crossing 没有 matched-entropy 原子

在 \(t=\tau_k(x)\) 的有限 crossing 点，连续性给

\[
|\mathcal F(\tau_k(x),x)|=k.
\tag{3.6}
\]

形式上

\[
\partial_t(q_{\rm hit}\beta_k(\mathcal F))
=
q_{\rm hit}\partial_t\beta_k(\mathcal F)
+
\delta_{t=\tau_k(x)}
\beta_k(\mathcal F(\tau_k(x),x)).
\tag{3.7}
\]

但第二项系数为

\[
\beta_k(\pm k)=0.
\tag{3.8}
\]

同样

\[
H_k(\pm k)=0.
\tag{3.9}
\]

更严格地，(3.3) 已作为点态恒等式说明分布导数没有额外正测度。故 matched entropy/H-receiver 不会在首次越阈瞬间生成一笔可独立消费的 crossing fee。

## 4. 定理 B：early-hit column 的局部余额仍含全部旧债

若要区分 selected source time \(\sigma\) 之前已经越阈的 receiver，必须改用固定集合

\[
E_\sigma
=
\{x:\tau_k(x)\le\sigma\},
\qquad
e_\sigma=\mathbf 1_{E_\sigma}.
\tag{4.1}
\]

对 \(t\ge\sigma\)，

\[
H_k
=
e_\sigma H_k+(1-e_\sigma)H_k
\tag{4.2}
\]

确实给出 early/late receiver-column 分解。但 \(e_\sigma\) 一般只可测，不能直接代入需要光滑 \(q\) 的 (2.7)。取任意光滑近似 \(q_{\sigma,\varepsilon}\) 后，early-column source-row work 的精确式仍是

\[
\begin{aligned}
\mathcal W_{p,\mathrm{early}}[\,\sigma,t\,]
={}&
\mathcal E_{k,q_{\sigma,\varepsilon}}(t)
-
\mathcal E_{k,q_{\sigma,\varepsilon}}(\sigma)
+
\nu\int_\sigma^t
\mathcal D_{k,q_{\sigma,\varepsilon}}
\\
&-
\mathcal C_{k,q_{\sigma,\varepsilon}}[\sigma,t]
-
\mathcal W_{{\rm rest}\to k}^{q_{\sigma,\varepsilon}}[\sigma,t].
\end{aligned}
\tag{4.3}
\]

首次越阈数据没有控制

\[
b\cdot\nabla q_{\sigma,\varepsilon},
\qquad
\nu\Delta_{\rm ax}q_{\sigma,\varepsilon},
\tag{4.4}
\]

也没有控制同一 early column 上的

\[
\mathcal W_{{\rm rest}\to k}^{q_{\sigma,\varepsilon}}.
\tag{4.5}
\]

当前假设没有 crossing-set 的统一横截性、曲率、尺度或 material deformation 界。随着近似宽度缩小，\(\nabla q\) 和 \(\Delta q\) 可分别具有 inverse-width 与 inverse-width-squared 成本；现有 \(P_c\)、memory age 和 initial-empty 不支付这些量。

因此 first crossing 只提供一个未来依赖的 column set，不提供 (4.3) 所需的 local carrier budget。

### 4.1 三种规避方式都改变了问题

1. 若把 \(E_\sigma\) 沿真实 \(b\) 输运，使 \((\partial_t+b\cdot\nabla)q=0\)，仍保留 \(\nu\Delta_{\rm ax}q\)，并需支付边界在变形下的梯度增长；而 diffusive \(\mathcal F\)-crossing 本来也不是 material-particle 标签。
2. 若令 \(q\) 解伴随 cutoff 方程以消去全部 \(\mathcal C_{k,q}\)，则 \(q\) 立即扩散，不再是 early-hit 指示；还需一个新的 first-hit-set 到 adjoint weight 的 recovery theorem。
3. 若不用空间 cutoff，只按 global first crossing 时间分段，则没有 terminal-near/far column 信息，不能服务 incidence consumer。

这些都可能成为新 PDE 路线，但都不是 \(\tau_k\) 自带的收费。

## 5. 定理 C：matched crossing stock 与 source-specific work 存在一阶/二阶失配

令

\[
x=k+w,\qquad w>0.
\tag{5.1}
\]

则精确有

\[
H_k(x)=2kw+w^2,
\tag{5.2}
\]

而 (2.6) 给

\[
\frac13w^2\le\beta_k(x)\le\frac12w^2.
\tag{5.3}
\]

从而

\[
\frac{H_k(x)}{\beta_k(x)}
\ge
\frac{4k}{w}
\longrightarrow\infty
\qquad(w\downarrow0).
\tag{5.4}
\]

更精细的展开是

\[
\beta_k(k+w)
=
\frac12w^2-\frac{w^3}{12k}
+O\!\left(\frac{w^4}{k^2}\right).
\tag{5.5}
\]

所以 receiver 刚越阈时：

- matched entropy/质量及固定尺度 matched dissipation 是二阶 \(O(w^2)\)；
- source-row work density \(-U_pH_k\) 在给定非零 \(U_p\) 下是一阶 \(O(w)\)。

这排除任何只靠 pointwise/static receiver matched stock 的统一估计

\[
[-U_pH_k]_+
\le
C\bigl(\beta_k+\text{matched receiver dissipation density}\bigr)
\tag{5.6}
\]

而不再加入把 \(U_p\) 与 receiver excess \(w\) 联合起来的前件。

一个纯解析的局部幅度测试如下：在固定离轴时空柱内取固定 \(V\le-v_0<0\)，令 receiver excess 与其全部固定尺度空间导数为 \(O(\epsilon)\)。则

\[
-\int VH_k r^2
\asymp\epsilon,
\tag{5.7}
\]

而 entropy、matched dissipation 及固定 cutoff leakage 全为

\[
O(\epsilon^2).
\tag{5.8}
\]

这不是 NS 解构造；它只证明 (5.6) 不能从阈值代数和现有 receiver-side quantities 得到。真实 PDE 若要战胜 (5.4)，必须提供新的 source–receiver correlation。v0.15 的远距 Hodge separator 说明这种 correlation 绝非纯局部代数事实。

## 6. complementary entropy 不能免费补上 crossing fee

NS-154 §3 的 complementary entropy

\[
B_k(x)
=
\begin{cases}
x^2/2,& |x|\le k,\\
k|x|-k^2/2,& |x|>k
\end{cases}
\tag{6.1}
\]

满足

\[
B_k(k)=k^2/2.
\tag{6.2}
\]

因此若形式上把 \(q_{\rm hit}\) 与 \(B_k\) 相乘，\(\partial_tq_{\rm hit}\) 会产生一个看似正的 \(k^2/2\) crossing atom。这不构成现成支付，原因是：

1. \(q_{\rm hit}(t,x)\) 具有同一 moving spatial boundary，\(b\cdot\nabla q+\nu\Delta q\) 与时间原子必须一起保留；当前没有控制其总符号或大小；
2. \(B_k\) 的 compression weight 是 \(2xB_k'(x)-B_k(x)\)，不是 \(H_k(x)\)；高区二者分别为 order \(k|x|\) 与 \(x^2\)，阈值分离 \(\ell/k\to\infty\) 时失配反而增大；
3. §3 的 global fixed-\(k\) 余额不提供 varying \(k_j\)、history-hit sets 上的共同父有限预算；
4. 一个点 crossing 后可在同一 column 上接受任意长的后续 source-specific signed interaction；一次 volume fee 不控制 (4.3) 的 future work、rest-source cancellation 或 leakage。

若改用硬占据 \(\mathbf1_{\{|\mathcal F|>k\}}\)、crossing count、level-set flux 或 running maximum，便引入新的 local-time/界面消费者。它们可能有研究价值，但当前没有 parent budget、source-row binding 或跨事件 nonduplication，不能冒充已有 matched-entropy 支付。

## 7. 定理 D：first-crossing 只细分 columns，不能恢复 source row

\(\tau_k\) 完全由 full field \(\mathcal F\) 与 receiver threshold \(k\) 决定；它不随 physical source-density partition \(p_\alpha\) 改变。故任何 first-crossing 分类只把

\[
W_{\alpha\gamma}
\]

的 receiver index \(\gamma\) 继续细分成 early/late 子列。

v0.17 的非负矩阵 separator 在任意这种列细分后仍成立：可让 row 1 独占 terminal arrival，让 row 2 的全部 positive work 落在任意指定的 early-far 子列。于是

\[
\sum_\alpha J_{\alpha\delta}>0,
\qquad
\sum_{\alpha,\gamma}W_{\alpha\gamma}>0
\tag{7.1}
\]

仍不推出一个同一 localized source row 同时承担 arrival 与 work。

所以 first-crossing charge 即使解决了某个 column 费用，也没有触及更早的

\[
\textbf{XI-FIRST-SINGULAR-SOURCE-ROW-COHERENCE-01}.
\tag{7.2}
\]

这正是 representation-churn 的删除测试：新增 receiver labels 而不改变 source–receiver joint observable，不算 common-carrier 推进。

## 8. scoped 负结果与重开条件

本轮 scoped 负结果记为

\[
\textbf{XI-FIRST-CROSSING-RECEIVER-CHARGE-ALONE-NOGO-01}.
\tag{8.1}
\]

它支付的内容只有：

> 以 full-field receiver first-crossing time \(\tau_k\) 单独细分 columns，并复用 NS-154 的 matched/complementary entropy receipts，不能产生独立、source-owned、leakage-paid 的 early-receiver charge。

它不排除：

1. source-conditioned 的两点 source–receiver kernel；
2. 带 physical source mask \(p_j\) 的 joint first-hit observable；
3. 新的 level-set/local-time 定理及其独立 parent budget；
4. separated-threshold first-singular dynamics 本身产生 near incidence；
5. 对特定 canonical carrier 的 adjoint recovery 与 leakage estimate。

若重开 first-crossing 路线，至少必须同时给出：

\[
p_j
\quad\text{(representation-invariant source owner)},
\tag{8.2}
\]

\[
q_j
\quad\text{(与 terminal cell 及 crossing history 绑定的 receiver weight)},
\tag{8.3}
\]

\[
\mathcal W_j^{\rm joint}(p_j,q_j)
\ge cP_{c,j},
\tag{8.4}
\]

以及

\[
|\mathcal C_{k_j,q_j}|
+
|\mathcal W_{{\rm rest}\to k_j}^{q_j}|
+
\text{cross-event overlap}
\le\varepsilon_jP_{c,j}.
\tag{8.5}
\]

式 (8.2)–(8.5) 已经是新的 joint PDE theorem，而不是 \(\tau_k\) 的记账推论。

## 9. 债务迁移与下一有界动作

父债保持：

\[
\textbf{XI-FIRST-SINGULAR-COFINAL-INCIDENCE-01},
\]

并继续分为

\[
\textbf{XI-FIRST-SINGULAR-SOURCE-ROW-COHERENCE-01},
\]

\[
\textbf{XI-FIRST-SINGULAR-ROW-NEAR-COLUMN-01},
\]

\[
\textbf{XI-RADIAL-CARRIER-LEAKAGE-PAYMENT-01}.
\]

first-crossing-alone 路线停止后，下一项改为对阈值分离本身做真实有限 NS deletion test：

\[
\textbf{XI-SEPARATED-THRESHOLD-INITIAL-EMPTY-OFFDIAGONAL-TEST-01}.
\tag{9.1}
\]

具体只审计 v0.16 构造在 \(k<\ell\) 时的承重项。在 source-core cutoff \(q_A\) 的支撑内若 \(|\mathcal F|>\ell\)，则

\[
H_k(\mathcal F)
=
H_\ell(\mathcal F)+(\ell^2-k^2).
\tag{9.2}
\]

因此 equal-threshold 构造中 near receiver 只有 newborn order 的关键阶数差会消失；在观察区间 \(I\) 上，source-core 的 near contribution 精确分成

\[
-(\ell^2-k^2)
\int_I\!\int q_AU_A r^2\,dA\,ds
-
\int_I\!\int q_AU_AH_\ell r^2\,dA\,ds.
\tag{9.3}
\]

near cutoff 位于 \(\{k<|\mathcal F|\le\ell\}\) 的 collar 部分不并入 (9.3)，必须作为独立 transition/cutoff 项保留。下一步必须逐项判定 (9.3) 及该 collar：

- 若 self-source/Hodge 结构使它非正或可独立支付，可尝试构造 separated-threshold far-column separator；
- 若它具有统一正下界，则这才是阈值分离可能提供 near incidence 的真实 PDE 机制；
- 若符号仍不定且只能引入新未付 norm，则停止 finite separator 扩展，转向 source-row coherence。

不先构造完整 cofinal family，不再增加 receiver-only labels。

## 10. BRK 与作用域

本轮刷新所得 BRK 现态仍为：

- research id：NS_INTERACTION_DEV_V01；
- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9；
- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- scope：normalized periodic smooth instantaneous fields；
- consumers、payments、verified results 为空；
- 五项根义务均未单独认证；
- history real dynamics/infinite scale、cross-object binding 与 mathematical-bound mapping 未建立。

在线 intuition 只给 representation-churn 的启发性信号；它不是路线不可能的证书。本轮结论来自上述手工恒等与信息审计。没有适合当前 frozen contract 的新 Lean target，不新建工作区、不修改生产 contract、不把 Git 合并记作 settlement。

## 11. 结论

\[
\boxed{
\begin{array}{c}
\text{receiver 首次越阈时间是 column metadata，}\\
\text{不是 source ownership，也不是自动 payment。}\\
\beta_k\text{ 与 }H_k\text{ 在 crossing 上为零，}\\
q_{\rm hit}\text{ 在 active receiver support 上恒等于 }1,\\
q_{\rm early}\text{ 又带来未付 cutoff leakage 与 rest-source work。}\\
\text{因此 }\tau_k\text{-only 收费路线停止；}\\
\text{下一步只检查 }\ell>k\text{ 时 near leading work 的真实符号。}
\end{array}
}
\]
