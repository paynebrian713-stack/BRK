# AH55／AH60／AH81–83／AH95–96：有限能量 owner 规范化与精确 replay-anchor descent

研究日期：2026-11-29（Asia/Shanghai）。  
Git 基准：BRK main 5f2ef0958ea234aff448e80b690dc771a38029c9。  
任务：NS-01 / XI-NS-GROWTH-01；父前置为 **XI-REPLAY-ANCHOR-DESCENT-01**。本轮支付其 full-history 子结果 **XI-FULL-HISTORY-OWNER-REPLAY-DESCENT-01**，并把当前立即缺口缩成 **XI-REDUCED-RECORD-OWNER-LIFT-01**。  
证据等级：私有恢复源定向核对 + 完整手工解析证明；未 Lean、未 core-bound、未结清任何 NS／Gate P／Ξ／BRK 根义务。

本轮结论是：AH55 的 full authorized replay orbit 自带一个此前没有显式利用的规范截面。非零 \(\dot h(t)\) 产生的空间常数不在 \(L^2(\mathbb R^3)\)，所以每个 full replay chart 在每个 preterminal time 都有唯一的 constant owner \(c(t)\)，使速度减去 \(c(t)\) 后回到 \(L^2\)。积分 \(c(t)\) 恢复移动坐标，得到原 finite-energy parent 的一个静态空间平移。

因此，在 **full history + transported record anchor** 的范围内，可以先回到有限能量 owner，再计算 record-max、first-hit landscape、\(B,L,\Xi\)、physical interval 与父耗散；这些量在 authorized replay 下精确不变，不需要既有条件桥中的 \(H_n/M_n\to0\)。

但 ordinary／reduced local record 看不到全空间 \(L^2\) 尾：在有界 cylinder 上任何常向量都属于 \(L^2\)，故不能从 local data 唯一恢复 owner。AH81 也把 reduced frozen consumer 到 full record 的 factorization 明列为未付，AH83 则严格区分 full parent record 与 ordinary local backend record。所以本轮没有完成 reduced raw record 的全域 descent，也没有完成 canonical occurrence selection 或 reciprocal-\(\Xi\) growth。

## 1. 私有来源、指纹与读取边界

以下恢复包只在项目本地定向读取；完整原文没有上传公开仓库：

| 恢复包 | 字节 / LF 数 | SHA-256 | 本轮使用范围 |
| --- | ---: | --- | --- |
| REC-AH-08A_AH51-56.md | 30,261 / 1,056 | 0dc76075eb6ee19c26e103e01b63082d8759be2705f0c1dc039490d84280fc8c | AH55，700–803 行：authorized replay 公式、same-parent chart 语义、history-fibre quotient 与 record covariance 未付边界 |
| REC-AH-08B_AH57-62.md | 29,244 / 769 | 9c561589315fd6c1db5541c4b8624fd99505ecac5abc7dd12e406ba3322dcbdb | AH60，426–565 行：\(F_n(A)\)、first-hit \(B_n(\eta)\) 与 centered absolute-age state |
| REC-AH-08F_AH81-86.md | 31,426 / 973 | 474f4ce3c6184c9d21ad400395c89b55bb7e2ed1d2a0ca4649a3b5cc330a5fc5 | AH81–83，145–193、320–405 行：accelerated pressure、reduced/full record 边界及 ordinary local consumer |
| REC-AH-08H_AH93-96.md | 26,001 / 851 | 3fa6fd18d9fd888d566511ee84ed55bacec6b0077d315f99801fe5d83485b934 | AH95–96，400–548、702–746 行：实际 payment、\(\Xi\)、physical intervals 与 summability |

公开直接依赖：

- [固定记录上的条件 replay 协变桥](growth-replay-descent-20261128.md)；
- [固定抽取的锚定 occurrence 商](fixed-extraction-anchored-occurrence-conservativity-20261129.md)；
- [consumer／payment quotient 保守性](consumer-vs-payment-quotient-conservativity-20261128.md)。

本篇不重复径向内核、乘积空间引理、v0.6 fibre-load 或 v0.9 Hall 证明。

## 2. 为什么 raw chart 的 \(\Xi\) 不是 orbit function

AH55 的 authorized replay 为
\[
v(x,t)=u(x-h(t),t)+\dot h(t),
\tag{2.1}
\]
\[
q(x,t)=p(x-h(t),t)-\ddot h(t)\cdot x,
\tag{2.2}
\]
其中 \(u(\cdot,t)\in L^2(\mathbb R^3)\) 是 finite-energy parent；\(v\) 只是同一 physical history 的 chart representation。

先记录一个精确的一侧界。

**引理 2.1（finite-energy constant-shift floor）。** 若
\[
f\in L^2(\mathbb R^3;\mathbb R^3)\cap L^\infty(\mathbb R^3;\mathbb R^3),
\qquad c\in\mathbb R^3,
\]
则
\[
\boxed{
\|f+c\|_\infty
\ge
\max\!\left\{|c|,\frac12\|f\|_\infty\right\}.
}
\tag{2.3}
\]

**证明。** 对任意 \(\varepsilon>0\)，集合 \(\{|f|<\varepsilon\}\) 必非零测；否则 \(\|f\|_2=\infty\)。故
\[
\|f+c\|_\infty\ge |c|-\varepsilon,
\]
令 \(\varepsilon\downarrow0\) 得第一项。又
\[
\|f\|_\infty
\le
\|f+c\|_\infty+|c|
\le
2\|f+c\|_\infty.
\]
证毕。

若固定同一 physical time labels，并令
\[
M=\sup_{t\in K}\|u(t)\|_\infty,
\qquad
M'=\sup_{t\in K}\|v(t)\|_\infty,
\]
则
\[
M'\ge\frac12M.
\tag{2.4}
\]
沿用既有桥的准确绑定
\[
B=M^2\tau,\qquad L=M^2\ell,\qquad
\Xi=\frac{M^2\ell}{\sqrt\tau},
\tag{2.5}
\]
可得
\[
\Xi'\ge\frac14\Xi,
\qquad
\frac1{\Xi'}\le\frac4\Xi.
\tag{2.6}
\]

所以在 frozen labels 上，raw replay 不会把一个已可和的 reciprocal-\(\Xi\) family 变成发散 family。但 (2.6) 只有一侧：取大常速度 boost 可把单条记录的 \(M'\) 与 \(\Xi'\) 任意增大。故 raw chart \(\Xi\) 不是 replay-orbit 上的逐项函数；要获得 exact invariance，必须选规范代表或加入统一 replay bound。

既有 [条件 replay 桥](growth-replay-descent-20261128.md) 走第二条路：若 \(H_n/M_n\to0\)，则 raw chart \(\Xi'_n/\Xi_n\to1\)。本篇改走第一条路：利用 full finite-energy owner 给出 exact section。

## 3. 定理一：full replay orbit 的有限能量 owner 截面

令 \(J\subset\mathbb R\) 是连通 preterminal interval，\(u,p\) 是其上的光滑 finite-energy NSE history，且 \(h\in C^2(J;\mathbb R^3)\)。令 \(v,q\) 如 (2.1)–(2.2)。

对每个 \(t\in J\)，定义
\[
\mathsf C_v(t)
:=
\left\{
c\in\mathbb R^3:
v(\cdot,t)-c\in L^2(\mathbb R^3)
\right\}.
\tag{3.1}
\]

**定理 3.1（unique constant owner）。** 对每个 \(t\in J\)，
\[
\boxed{
\mathsf C_v(t)=\{\dot h(t)\}.
}
\tag{3.2}
\]

**证明。** 由 (2.1)，
\[
v(\cdot,t)-\dot h(t)=u(\cdot-h(t),t)\in L^2,
\]
所以 \(\dot h(t)\in\mathsf C_v(t)\)。若 \(c_1,c_2\in\mathsf C_v(t)\)，则常函数
\[
c_1-c_2
=
(v-c_2)-(v-c_1)
\]
属于 \(L^2(\mathbb R^3)\)。非零常函数不属于该空间，故 \(c_1=c_2\)。证毕。

记唯一元素为 \(c_v(t)\)。固定 \(t_0\in J\)，定义
\[
H_v(t):=\int_{t_0}^t c_v(s)\,ds.
\tag{3.3}
\]
再定义 owner-normalized velocity 与 pressure
\[
\mathcal S_v(z,t)
:=
v(z+H_v(t),t)-c_v(t),
\tag{3.4}
\]
\[
\mathcal P_v(z,t)
:=
q(z+H_v(t),t)
+\dot c_v(t)\cdot(z+H_v(t)).
\tag{3.5}
\]

**定理 3.2（finite-energy owner section）。** 有
\[
H_v(t)=h(t)-h(t_0),
\tag{3.6}
\]
并且
\[
\boxed{
\mathcal S_v(z,t)=u(z-h(t_0),t),
\qquad
\mathcal P_v(z,t)=p(z-h(t_0),t)
}
\tag{3.7}
\]
（pressure 允许通常的纯时间 gauge）。因此 \((\mathcal S_v,\mathcal P_v)\) 是原 finite-energy parent 的静态空间平移。

**证明。** 定理 3.1 给 \(c_v=\dot h\)，所以 (3.6) 成立。代入 (2.1)：
\[
\mathcal S_v(z,t)
=
u(z+H_v(t)-h(t),t)
=
u(z-h(t_0),t).
\]
再由 \(\dot c_v=\ddot h\) 和 (2.2) 得
\[
\mathcal P_v(z,t)
=
p(z-h(t_0),t).
\]
证毕。

**唯一性范围。** 选择不同 \(t_0\) 或给 \(H_v\) 加常向量，只会改变静态空间平移。因此一个 full authorized replay orbit 有唯一的 finite-energy parent class
\[
[\mathcal S_v]_{\rm static\ translation}.
\tag{3.8}
\]
这不是从 ordinary local record 恢复 global parent；它使用了 full-space \(L^2\) owner 条件。

## 4. 定理二：transported decorated records 的精确 descent

考虑一条 full decorated record \(r\)，包含：

1. full replay chart \((v,q)\)；
2. physical time labels \(K_r,I_r,t_{c,r}\)；
3. 随 chart 一起运输的 spatial record/root anchor \(x_r(t)\)；
4. 固定阈值对 \((\lambda,\kappa)\)。

令 \((\widehat u,\widehat p)=(\mathcal S_v,\mathcal P_v)\)，并规范化 anchor：
\[
\widehat x_r(t):=x_r(t)-H_v(t).
\tag{4.1}
\]

若 \(r\) 是 parent record \(r_0\) 在 replay \(h\) 下的 transported image，则
\[
x_r(t)=x_{r_0}(t)+h(t),
\]
从而
\[
\widehat x_r(t)=x_{r_0}(t)+h(t_0),
\tag{4.2}
\]
即只差静态平移。

### 4.1 owner-normalized record scale

定义
\[
\widehat M_r
:=
\sup_{t\in K_r,\ z\in\mathbb R^3}
|\widehat u(z,t)|.
\tag{4.3}
\]
由 (3.7)，\(\widehat M_r\) 与原 parent record 的 \(M_r\) 精确相等。

物理时间不被 AH55 replay 改变，所以
\[
\widehat\tau_r=\tau_r,
\qquad
\widehat\ell_r=\ell_r.
\tag{4.4}
\]
因而
\[
\widehat B_r=\widehat M_r^2\widehat\tau_r=B_r,
\tag{4.5}
\]
\[
\widehat L_r=\widehat M_r^2\widehat\ell_r=L_r,
\tag{4.6}
\]
\[
\boxed{
\widehat\Xi_r
=
\frac{\widehat M_r^2\widehat\ell_r}{\sqrt{\widehat\tau_r}}
=
\Xi_r.
}
\tag{4.7}
\]

这里没有 \(H_r/M_r\to0\) 前件。

### 4.2 first-hit landscape

AH60 使用
\[
F_r(A)=A(e^{A\Delta}|W_r(-A)|^2)(0),
\qquad
B_r(\eta)=\inf\{A:F_r(A)\ge\eta\}.
\tag{4.8}
\]

在 owner-normalized field 上，以 \(\widehat x_r\)、同一时间标签和同一 \(\widehat M_r\) 构造 centered rescaling \(\widehat W_r\)。由 (3.7) 与 (4.2)，该 centered rescaling 与 parent 的 \(W_{r_0}\) 精确相同；等价地，heat semigroup 的 translation covariance 给
\[
(e^{A\Delta}|\widehat u(\cdot,t)|^2)(\widehat x_r(t))
=
(e^{A\Delta}|u(\cdot,t)|^2)(x_{r_0}(t)).
\tag{4.9}
\]
因此
\[
\widehat F_r(A)=F_{r_0}(A)
\quad\forall A>0,
\tag{4.10}
\]
\[
\boxed{
\widehat B_r(\eta)=B_{r_0}(\eta)
\quad\forall\eta.
}
\tag{4.11}
\]

于是固定 \((\lambda,\kappa)\) 时，first-hit endpoints、physical collision interval
\[
I_r^{\lambda\mid\kappa},
\]
absolute width \(L_r\) 与 \(\Xi_r\) 都精确下降。

### 4.3 父耗散与 demand

空间平移和常速度项都不改变梯度：
\[
\nabla v(x,t)=\nabla u(x-h(t),t).
\]
因此
\[
\boxed{
\mu_v(I)=\mu_u(I)
}
\tag{4.12}
\]
对每个相同 physical interval 成立。结合 (4.7)，AH95 demand
\[
d_r=c_{\lambda,\kappa}\Xi_r^{-1}
\tag{4.13}
\]
在 owner-normalized full decorated replay orbit 上精确不变。

**定理 4.1（full-history exact replay-anchor descent）。** 映射
\[
r
\longmapsto
\left(
[\widehat u]_{\rm static\ translation},
\lambda,\kappa,
I_r^{\lambda\mid\kappa},
\widehat\Xi_r,
\mu_{\widehat u}|_{I_r}
\right)
\tag{4.14}
\]
在 transported full decorated records 的 authorized replay orbit 上是良定义的 orbit invariant。

这正好把 v0.9 的 physical identity、quantitative payload 与 replay witness 合并为一个 exact full-history certificate。

## 5. 与 fixed-extraction Hall 的组合

在一条 AH96 不交抽取上，用 (4.14) 作为 occurrence anchor。则：

- internal replay／threshold／detector labels 先落到同一 owner-normalized occurrence；
- 不同 physical intervals 仍保持 additive；
- \(\Xi\) 与 AH95 demand 精确不变；
- \(\mu_u|_I\) 精确不变；
- v0.9 的全部 raw Hall cuts 与 additive consumer quotient Hall 下界保持不变。

所以 **full decorated history 层的 replay covariance 已经支付**。既有 \(H_n/M_n\to0\) 引理仍有用途：若研究者坚持在未 owner-normalize 的 raw chart 上直接比较 \(\Xi\)，它提供一个条件性近似桥；但它不再是 full orbit exact descent 的必要前件。

## 6. 为什么 reduced／ordinary record 仍不能免费下降

定理 3.1 的唯一性来自全空间事实：
\[
\text{nonzero constant}\notin L^2(\mathbb R^3).
\]
在任意有界 cylinder \(Q\) 上，
\[
\text{every constant}\in L^2(Q).
\]
所以仅凭 ordinary local velocity／pressure data，集合
\[
\{c:v-c\in L^2_{\rm loc}\}
\]
无法选出唯一 owner。local jets、fixed cylinder \(A,C,D,E\) 或 future output 相同，也不能恢复 \(c_v,H_v\) 与 full parent identity。

这与直接源完全一致：

- AH55 的 quotient 明确位于 **history fibre**，并把 frozen-root／record replay covariance列为未付；
- AH81 把 reduced frozen consumer \(\to\) full record projection 列为未付；
- AH83 区分
  \[
  \pi_{\rm rec}^{full}
  =
  (\text{full record state},\text{parent identity})
  \]
  与只读 local data 的 \(\pi_{\rm rec}^{ord}\)；
- first-singular parent label 不得被 ordinary backend 当作 badness oracle。

因此，(4.14) 不能被 ordinary backend 当作局部正则性判别输入。它是 payment／identity ledger 的 full-history metadata；analytic backend 仍只读其获授权的 local data。

还剩两个具体接口：

1. **owner lift：**实际 AH95–96 raw record 是否保留 full parent link，或至少保留 \(c_v,H_v\) replay cocycle，使它能提升为 (4.14)；
2. **record-action／selector equivariance：**authorized replay 是否运输已有 record anchor，还是在新 chart 中独立重跑 record-max／first-hit selector。定理 4.1 支付前者；若独立重跑选择到另一个 maximizer／occurrence，必须声明为另一条 physical record，不能由 future equality 自动合并。

## 7. 已支付、未支付与当前前沿

### 已支付

本轮支付 scoped
\[
\boxed{\texttt{XI-FULL-HISTORY-OWNER-REPLAY-DESCENT-01}.}
\]

精确内容：

1. full AH55 replay chart 的 constant owner 在每个时刻唯一；
2. 积分 owner velocity 后恢复 finite-energy parent，唯一到静态平移；
3. transported decorated record 的 \(M\)、first-hit \(F\)、全部 \(B(\eta)\)、\(L\)、\(\Xi\)、physical interval 与父耗散精确不变；
4. AH95 demand 与 v0.9 fixed-extraction Hall certificate 精确下降；
5. 不需要小换图速度；
6. raw chart reciprocal-\(\Xi\) 至少满足一侧稳定界 (2.6)。

### 未支付

1. reduced/local raw record 到 full owner record 的恢复或 consumer-safe enrichment；
2. actual AH record selector 对 replay 的 equivariance；
3. 未附 parent link 的 local chart如何判定两个 records 是 aliases 还是 additive occurrences；
4. full frozen CKN pressure/corona consumer 的全部 covariance；本轮只规范化 AH55 affine pressure并服务 payment identity；
5. canonical/source-owned cross-record selection；
6. reciprocal-\(\Xi\) divergent growth；
7. 同父 first-singular NS realization或排除。

### 当前立即子目标

父义务 **XI-REPLAY-ANCHOR-DESCENT-01** 现在只剩
\[
\boxed{\texttt{XI-REDUCED-RECORD-OWNER-LIFT-01}.}
\]

成功标准：证明实际 AH95–96 record 类型具有以下至少一种结构：

- 保留 full parent/history reference 与 transported record anchor；
- 保留足以恢复 \(c_v,H_v\) 的 replay cocycle；
- 或给出一个 consumer-safe enrichment，并证明忘却 enrichment 不改变 ordinary backend、同时 payment ledger 可通过 (4.14) 唯一下降。

还需明确 selector 行为：transport existing record，或把独立 re-extraction 产生的新 anchor 记作不同 occurrence。若这些结构在完整 AH 条件下不存在，也接受构造两个 reduced records indistinguishable、但 owner anchors／payment identities 不同的真实反例。

支付 owner lift 后，主增长义务仍为在同一 source-owned occurrence family 上证明 reciprocal-\(\Xi\) divergence；本轮没有推进该增长输入。

## 8. BRK 账本刷新

本轮重新读取：

- research id：NS_INTERACTION_DEV_V01；
- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9。

结果仍为：

- 五项根义务均 not-individually-certified；
- consumers、payments、verified results 为空；
- scope 仍是 normalized periodic smooth instantaneous fields，不覆盖本篇同父全历史；
- real dynamics、infinite scale、cross-component binding 与 mathematical bound mapping 未建立；
- 本轮没有 production settlement、consumer change 或 history pruning。

## 9. 为什么本轮不新建 Lean 任务

定理 2.1、3.1–3.2 与 4.1 是初等的 \(L^2(\mathbb R^3)\) 常向量唯一性、坐标代入和 heat-semigroup translation covariance。当前风险不在代数步骤，而在 actual AH reduced record 是否携带 full owner／anchor 信息。形式化抽象 section 不会支付这个对象绑定；待 record type 与 owner lift 冻结后，再决定是否为组合引理建立 Lean 任务。

## 10. 本轮裁定

\[
\boxed{
\begin{array}{c}
\text{a full authorized replay orbit has a unique finite-energy owner}\\
\text{modulo static spatial translation};\\
\text{owner normalization exactly removes arbitrary boost size};\\
M,\ F,\ B,\ L,\ \Xi,\ I,\ \mu_u|_I
\text{ then descend exactly};\\
\text{so full decorated-history replay covariance is paid};\\
\text{but local/reduced records cannot recover the owner from local }L^2;\\
\text{the remaining replay debt is the reduced-record owner/anchor lift};\\
\text{canonical occurrence growth and the }\Xi\text{ wall remain open}.
\end{array}}
\]

这一步把 v0.9 的 replay covariance 缺口从“需要控制任意换图速度”改写为更精确的类型问题：full history 可由 finite-energy owner 规范化精确下降；真正未付的是 reduced record 是否保留足够的 owner cocycle 与 record action。它没有把 full-history metadata 变成 ordinary badness oracle，也没有取得同父 first-singular NS 历史结论。
