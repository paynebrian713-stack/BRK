# AH55／AH70／AH78–83／AH92：consumer-null 商与 payment identity 的保守性判据

研究日期：2026-11-28（Asia/Shanghai）。  
初始审查基准：BRK main ab3f38ee669ec638a52fb56c62164fbf436873af；并发重放基准：82890e4bdaba66a69de8ddddea8d3ca5d73876fc。  
任务：NS-01 / XI-NS-GROWTH-01；主目标仍是 XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01，本轮新增其前置子目标 **XI-OCCURRENCE-QUOTIENT-CONSERVATIVITY-01**。  
证据等级：直接源定向审查 + 有限测度族手工解析定理；未 Lean、未 core-bound、未结清任何 NS／Gate P／Ξ／BRK 根义务。

本轮回答：若两个 AH records 对 global regularity、PDE future 或某个 reduced consumer 给出相同结果，能否把它们当作同一个 physical occurrence，并只保留一份 \(\Xi^{-1}\) demand？

一般不能。future-null equivalence 是消费者商；payment identity 是物理发生商。消费者商可以合并输出，但只要被合并的 occurrences 物理上不同，需求必须相加、载体必须取并。否则可能把发散 demand 人工变成可和；即使采用正确的加法聚合，quotient Hall 也只检查 class-saturated cuts，仍可能隐藏类内 Hall collapse。

## 1. 私有来源、指纹与读取边界

以下恢复包只在项目本地定向读取，没有复制到公开仓库：

| 恢复包 | 字节 / LF 数 | SHA-256 | 本轮使用范围 |
| --- | ---: | --- | --- |
| REC-AH-08A_AH51-56.md | 30,261 / 1,056 | 0dc76075eb6ee19c26e103e01b63082d8759be2705f0c1dc039490d84280fc8c | AH55，约 667–807 行 |
| REC-AH-08D_AH69-74.md | 30,834 / 634 | 91906f712fd2ba29d79e0e9e9cdf423c17ed27829033698b71d48c0b455376b0 | AH70，约 144–229 行 |
| REC-AH-08E_AH75-80.md | 26,543 / 559 | 2653379ffe5e6b75627b8aeb98b317ede7bb2b26799de3a641999994aaad78d8 | AH78–79，约 284–425 行 |
| REC-AH-08F_AH81-86.md | 31,426 / 973 | 474f4ce3c6184c9d21ad400395c89b55bb7e2ed1d2a0ca4649a3b5cc330a5fc5 | AH81–83，约 75–410 行 |
| REC-AH-08G_AH87-92.md | 33,266 / 1,134 | 49801408bdd5057b9f196d259f615edd47569d1d52b539dec2c09109820baa6c | AH92，约 839–1055 行 |

行号是恢复包内定位，不代替原始聊天。完整私有源仍未公开入库。

## 2. 直接源已经区分三种“相同”

### 2.1 AH55：authorized replay 只支付 task-relative future-null

AH55 把 replay 明确定义为同一 physical parent/history 的 chart replay，而不是第二个 finite-energy parent。若两个 representations 属于同一 authorized full replay orbit，global smoothness／singularity predicate 相同：

\[
\sim_{\rm rep}
\subseteq
\mathsf K^+_{\rm global-reg}.
\]

但 AH55 同时把 frozen-root／record consumer replay covariance 与 first-singular genealogy compatibility 列为未付。因此：

\[
\boxed{
\text{global-regularity future-null}
\not\Rightarrow
\text{frozen occurrence payment alias}.
}
\]

### 2.2 AH70：full marked root field 是 future state，不是 payment identity

AH70 的 full marked root field 包括完整 velocity field、owner/address labels 与合法 continuation data。对 same-parent preterminal NSE，相同 full marked root field 给相同 deterministic PDE future；被该 state 吸收的 pre-root detail 是 PDE-future-null。

这是 Markov/future factorization。AH70 没有证明不同物理 collision occurrences 因 future 相同就共享一份 demand 或一个 payment window。它还明确撤销 raw loop count／genealogy BV 作为 invariant currency。

### 2.3 AH78–79：源内已有 consumer-null 但 occurrence-nontrivial 的方向

AH78 证明，在对应 source-null fixed-gap branch 中，nonzero relative holonomy 是 genuine same-parent occurrence ancestry token，不能由 common global translation 消去。

AH79 又证明：forgetful projection 到 actual parent solution 会忘掉 pure-address representation；同一 parent 的纯地址表示差，对 parent-only／global-regularity target 是 null direction。同时 AH79 明说 occurrence-level holonomy remains genuine，并把

- representation direction 是否被目标 quotient；
- holonomy value 是否为 bad-root certificate

分开。

因此 AH78–79 已经提供本轮最关键的类型分离：

\[
\boxed{
\text{consumer can forget an occurrence-level token}.
}
\]

这不自动产生两个独立 occurrences，但足以否定“consumer kernel = physical occurrence identity”的类型推断。

### 2.4 AH81–83：full-record factorization 仍是 consumer-side

AH81 在 terminal-anchored pure-transport 分支上给出 scoped inclusion

\[
\operatorname{KerPair}(\pi_{\rm full\ record})
\subset
\mathsf K^+_{\rm PDE}
\cap
\mathsf K^+_{\rm REG}
\cap
\mathsf K^+_{\rm SR}.
\]

同时，reduced frozen consumer 到 full record projection 的 factorization 仍未支付。

AH82 进一步说明 threshold subpairs 可以让同一 physical occurrence 携带不同 \(O\)，但 subdivision 不产生 certificate multiplicity。AH83 把

\[
\pi_{\rm rec}^{full}
=
(\text{full record state},\text{parent identity})
\]

与 ordinary local record 分开；first-singular parent label 不能被 ordinary backend 当作 badness oracle。

所以 full record + parent identity 是一个合法的 same-parent future-typing object，却仍不是自动的 occurrence count、carrier 或 demand law。

### 2.5 AH92：pair provenance 是 endpoint，不是 packing theorem

AH92 把 two-copy pair provenance 定为 representation-invariant endpoint，并证明 M branch 每 occurrence 有 \(\Xi^{-1}\) parent payment，但把 M occurrences 的 non-Zeno packing 明列为未付。pair provenance 因而可以参与 occurrence identity，却没有生成 occurrence 数量、分离载体或 demand growth。

## 3. 定理 A：加法 quotient 精确保留总 demand，但只保留 saturated Hall cuts

设 \((X,\mu)\) 是测度空间，\(\mathcal F\) 是有限 physical occurrence family。每个 \(o\in\mathcal F\) 有 demand \(d_o>0\) 与 measurable carrier \(E_o\subseteq X\)。定义 raw Hall margin

\[
\eta_{\rm raw}(\mathcal F)
=
\min_{\varnothing\ne J\subseteq\mathcal F}
\frac{\mu(\bigcup_{o\in J}E_o)}
{\sum_{o\in J}d_o}.
\]

令 \(\sim\) 是任意 consumer equivalence，\(\mathcal C=\mathcal F/\!\sim\)。对每个 class \(C\in\mathcal C\) 定义保守聚合

\[
D_C=\sum_{o\in C}d_o,
\qquad
U_C=\bigcup_{o\in C}E_o.
\]

quotient margin 为

\[
\eta_Q(\mathcal C)
=
\min_{\varnothing\ne K\subseteq\mathcal C}
\frac{\mu(\bigcup_{C\in K}U_C)}
{\sum_{C\in K}D_C}.
\]

**定理 A。**

\[
\sum_{C\in\mathcal C}D_C
=
\sum_{o\in\mathcal F}d_o,
\]

且

\[
\boxed{
\eta_{\rm raw}(\mathcal F)
\le
\eta_Q(\mathcal C).
}
\]

更精确地，\(\eta_Q\) 等于 raw Hall ratio 在所有非空 class-saturated subsets 上的最小值。

**证明。** demand 恒等式只是按 partition 重排有限非负和。每个 \(K\subseteq\mathcal C\) 对应 saturated set \(J_K=\bigcup_{C\in K}C\)，并且

\[
\bigcup_{C\in K}U_C
=
\bigcup_{o\in J_K}E_o,
\qquad
\sum_{C\in K}D_C
=
\sum_{o\in J_K}d_o.
\]

所以 quotient cuts 正好是 raw cuts 的 saturated 子族。raw minimum 取在更多 subsets 上，故不大于 quotient minimum。证毕。

**严格性例子。** 取 \(X=[0,1]\)、Lebesgue measure、一个 class \(C=\{1,2\}\)，\(d_1=d_2=1\)，

\[
E_1=[0,\varepsilon],
\qquad
E_2=[0,1],
\qquad
0<\varepsilon<1/2.
\]

则

\[
\eta_Q=\frac12,
\qquad
\eta_{\rm raw}\le\varepsilon.
\]

consumer quotient 的单个 class cut 看起来有正 margin，却隐藏了 occurrence \(1\) 的内部 Hall collapse。

因此，即便 demand 与 carrier 使用正确的加法／并集聚合，

\[
\boxed{
\text{positive quotient Hall}
\not\Rightarrow
\text{positive raw Hall}.
}
\]

## 4. 定理 B：用一个 representative demand 去重可改变发散类型

设 classes

\[
C_k=\{(k,j):1\le j\le k\},
\qquad
d_{k,j}=k^{-2}.
\]

允许同一 class 内所有 occurrences 对给定 consumer 输出相同。raw total demand 为

\[
\sum_{k\ge1}\sum_{j=1}^k d_{k,j}
=
\sum_{k\ge1}\frac1k
=
\infty.
\]

若因 consumer equality 而每 class 只保留一个 representative demand，则

\[
\sum_{k\ge1}d_{k,1}
=
\sum_{k\ge1}\frac1{k^2}
<
\infty.
\]

所以 future-equivalent physical occurrences 不能按“留一个代表”去重。对 countable nonnegative families，唯一无损的 class demand 是

\[
D_C=\sum_{o\in C}d_o,
\]

并由 Tonelli 保持总 demand。

这与 v0.7 的 presentation-multiplicity no-go 是相反方向的配对纪律：

- 同一 physical occurrence 的内部 labels 不能各收一份 demand；
- 不同 physical occurrences 即便 future-equivalent，也不能只留一份 demand。

## 5. 定理 C：何时 quotient Hall 不丢 cuts

在定理 A 的有限设置中，若每个 class 内所有 occurrence carriers 完全相同：

\[
E_o=U_C
\qquad(o\in C),
\]

则

\[
\boxed{
\eta_{\rm raw}=\eta_Q.
}
\]

**证明。** 任取非空 raw subset \(J\)，令 \(K\) 为被 \(J\) 碰到的 classes。whole-carrier 条件给

\[
\bigcup_{o\in J}E_o
=
\bigcup_{C\in K}U_C,
\]

而

\[
\sum_{o\in J}d_o
\le
\sum_{C\in K}D_C.
\]

故 \(J\) 的 ratio 不小于对应 saturated quotient ratio，得到 \(\eta_{\rm raw}\ge\eta_Q\)。结合定理 A 即得等号。证毕。

这正是 v0.6 whole-window carrier 公式的 quotient 版本。若 class 内 carriers 不相同，就必须保留 class-internal Hall；若各 class 的 union carriers 两两不交，v0.6 的 fibre decomposition 给

\[
\eta_{\rm raw}
=
\inf_C\eta_C,
\]

其中 \(\eta_C\) 是 class 内全部 finite cuts 的 Hall margin。只知道 \(U_C\) 与 \(D_C\) 不够。

## 6. 三种 quotient 角色不能混用

正确顺序是

\[
R_{\rm presentation}
\xrightarrow{\ q_{\rm alias}\ }
\mathcal O_{\rm physical}
\xrightarrow{\ q_{\rm consumer}\ }
\mathcal C_{\rm future}.
\]

### 6.1 Presentation alias

threshold、truncation、固定窗口切片等若只是同一 occurrence 的内部 representation，应先通过 \(q_{\rm alias}\) 幂等去重；intrinsic demand 只在 \(\mathcal O_{\rm physical}\) 上定义一次，不能对 labels 求和。

### 6.2 Physical occurrence

这是 Hall-growth 消费者的原生索引域。每个 occurrence 必须有 source-owned identity、actual \(E_o\) 与 \(d_o=c_0\Xi(o)^{-1}\)。

### 6.3 Consumer quotient

若多个 physical occurrences 对某个 future consumer 等价，仍须用

\[
D_C=\sum_{o\in C}d_o,
\qquad
U_C=\bigcup_{o\in C}E_o.
\]

该 quotient 默认只保留 saturated cuts。要恢复 full Hall，必须再付 whole-carrier、class-internal Hall 或其它精确 cut-preservation theorem。

AH55／70／79／81 支付的是不同范围的 consumer-nullity；它们不能直接充当 \(q_{\rm alias}\)。

## 7. 当前需要的 carrier-conservative occurrence quotient

当前 AH 主线需要定义

\[
q_{\rm occ}:
R_{\rm AH}
\longrightarrow
\mathcal O_\star
\]

并支付至少四项：

1. **Alias correctness：**只有已证明属于同一 physical parent/history occurrence 的 representations 才幂等合并；future equality 本身不够。
2. **Replay covariance：**authorized replay 必须保持或精确变换 root／record anchors、physical payment region、\(\Xi\) 与 parent measure；AH55 当前只支付 global-regularity predicate。
3. **Role declaration：**每个 fibre 明确是 aliases 还是多个 additive physical occurrences；不能在同一 fibre 中临时切换计数规则。
4. **Hall fidelity：**任何进一步 consumer quotient 要么保留全部 raw cuts，要么给出 class-internal Hall／whole-carrier theorem；只检查 saturated cuts不能冒充 occurrence-level NONDUPLICATION。

AH78–79 的 relative holonomy 是一个必要压力测试：它可以被 parent-only regularity consumer 忘掉，却仍是 occurrence ancestry token。因此一个候选 \(q_{\rm occ}\) 若仅按 parent/global future 输出定义，会过粗。

AH83 的 full record + parent identity 可以作为 key 的一部分；AH92 pair provenance也可作为候选 component。但现有源没有把它们与 AH95–96 的 \(I_o,\Xi(o)\) 及 canonical cross-record generation 同时绑定。

## 8. 对 Hall-growth 主线的影响

v0.7 的主消费者不变：

\[
\sum_{o\in\mathcal F_N}\Xi(o)^{-1}\to\infty,
\]

\[
\inf_N
\min_{\varnothing\ne J\subseteq\mathcal F_N}
\frac{\mu_u(\bigcup_{o\in J}E_o)}
{\sum_{o\in J}\Xi(o)^{-1}}
>0.
\]

但在证明这两式以前，必须先知道 \(\mathcal F_N\) 的 occurrence identity 对 payment ledger 是保守的。否则：

- quotient 太细：内部 labels 产生伪 demand；
- quotient 太粗：future-equivalent occurrences 被去重，真实 demand 被删；
- 加法 quotient 正确但只检查 saturated cuts：内部 Hall collapse 被隐藏。

因此当前可执行子目标为

\[
\boxed{
\text{XI-OCCURRENCE-QUOTIENT-CONSERVATIVITY-01}
}
\]

隶属

\[
\text{XI-FIRST-SINGULAR-OCCURRENCE-HALL-GROWTH-01}.
\]

**成功标准。** 对真实 AH first-singular records 定义 \(q_{\rm occ}\)，证明上节四项，并把 AH95–96 physical windows 与 \(\Xi\) 下推到 \(\mathcal O_\star\)；或给出一个满足完整 AH 条件的反例，证明任一候选 future quotient 必然丢失 demand 或 Hall cuts。

这不是把 identity 当成新终点。保守 occurrence quotient 支付后，仍须在同一 family 上证明 GROWTH + HALL。

## 9. BRK 账本核验

本轮重新读取：

- research id：NS_INTERACTION_DEV_V01；
- contract：4a3ce246aadf243db2764871c13eeb5270b4f9b2570a8d9ab810668382586bf5；
- head：945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9。

结果：

- “consumer quotient / payment quotient / future-null / occurrence identity / Hall growth”相关债务文本检索无匹配；只表示无文本命中；
- joint-budget 仍是 unknown singleton，无证书边、无合并、settlement=false；
- history compatibility 仍为空的 abstract finite model；real dynamics、infinite scale 与 cross-component object binding 均未建立；
- budget slots 为空，mathematical bound mapping 未建立，general sharing／measure overlap 不受支持。

PR #33 的 projection certificate 只覆盖其冻结抽象投影引理，不能认证本轮 occurrence/payment typing。没有 production consumer、payment、verified result 或根债务变化。

## 10. 为什么本轮不新建 Lean 任务

定理 A–C 是有限集合、非负求和与并集 cuts 的直接解析结论。形式化它们不会自动定义：

- AH physical occurrence；
- replay covariance；
- actual \(E_o\)；
- \(\Xi(o)\) demand binding；
- first-singular generation；
- real same-parent history。

当前关键是把消费者商与支付商绑定到真实 PDE 对象。若 \(q_{\rm occ}\) 的类型与 covariance 日后冻结，再形式核验其组合引理。

## 11. 本轮裁定

\[
\boxed{
\begin{array}{c}
\text{presentation aliases must be deduplicated before demand assignment};\\
\text{future-equivalent physical occurrences must remain additive};\\
\text{additive consumer quotient preserves total demand but only saturated Hall cuts};\\
\text{full Hall is recovered only with an internal cut-preservation theorem};\\
\text{AH consumer-nullity does not yet define a carrier-conservative occurrence quotient}.
\end{array}
}
\]

本轮把 v0.7 的“occurrence identity 尚缺”改写成了一个精确、可否证的保守商条件，并用 AH78–79 的 occurrence-genuine／parent-consumer-null 分离说明该条件不是形式主义。它没有支付真实 occurrence quotient、GROWTH、HALL 或同父 NS 历史。
