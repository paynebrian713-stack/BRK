# AH25 原文接入：two-copy work 配对与 bonding 量词修订

日期：2026-11-28（Asia/Shanghai）。初始 Git 基准：`432569e00f281bd6e900b53b55c39960a7d981e7`；整合时对齐 `cade9fe842846b2ba7983cd5b687e4e04976cfd6` 的 Ξ v0.4／Hall 前沿和径向交接。本篇继续 [AH131–133 work 审查](ah131-133-work-ownership-audit.md)，不更换 Ξ 消费者，不重开 ordinary packing，不声明 fresh-carrier 已成立。

## 1. 取得的原文和本轮范围

用户提供 `AH25.md`，原始字节26434、1940行，SHA-256：

`93928bdedb11ab855d6985e1692d8af7fe7a89ff78736ba6bbb72761b2b34982`。

头部 Gate 为 P2Q14C12-A1AH25，日期2026-08-18，与 manifest 的 AH25 条目语义相符。manifest 只登记了原 basename，没有提供可比对的该原件哈希；本轮冻结的是用户提供的这一字节版本，不声称已核验它与历史 inventory 原文件逐字节相同。原文件保持不变，不公开上传全文。

直接复核范围：§0–2 的 owner/source 类型，§9–14 的 Oseen／projective tensor／native-query 接口，§15 的误差量词，§16 的 heat identity，以及 §25–27 的未付边界。本轮没有重新证明全文全部 PDE、地址与 Fourier 定量结论。

本文的新增证据为完整手工解析核对，未 Lean 认证、未 core binding。原文的 PARTIAL-PASS、PAID 是历史研究状态，不能直接作为当前验证器证书。

## 2. 原文真正定义了什么

AH25 §9–12 的对象是

\[
\mathcal H=L^2_\sigma(\mathbb R^3),\qquad
\mathcal X=\mathcal H\widehat\otimes_\pi\mathcal H,
\quad T(t)=v(t)\otimes v(t).
\]

取同一光滑物理父轨迹的 one-sided Oseen 演化 U：

\[
\partial_th+\mathbb P[(v\cdot\nabla)h]=\Delta h,
\qquad v(t)=U_v(t,r)v(r).
\]

在足够正则且分部积分合法的预终止区间，divergence-free 使
\(\tfrac12\partial_t\|h\|_2^2=-\|\nabla h\|_2^2\)，故 \(\|U_v(t,r)\|\le1\)。本篇沿用原文的同父演化及其存在性前件，不重建完整 Oseen 适定性理论。

对有限张量和，逐项使用收缩并取 projective norm 的下确界，再延拓到完备化，得到

\[
\|U_v(t,r)\otimes_\pi U_v(t,r)\|\le1,
\quad T(t)=U_v^{(2)}(t,r)T(r).
\]

这保留了原文正确的二次 provenance 传递结构。它没有定义可计数 source atoms、跨记录等价关系或单个 atom 的正费用。

原文的 \(\Xi_\eta\in\mathcal X^*\) 是一个双线性查询泛函；当前任务的 \(\Xi_n=\Lambda_nL_n>0\) 是标量 rate 权重。**二者同形符号不代表存在绑定等式。**

## 3. 实际 work 测试如何进入这个空间

### 3.1 非散度自由 cutoff 测试不能直接代入原 native family

AH131 的实际 work 含 \(\phi=G_\Theta\chi_RZ\)。即使 Z 散度为零，φ 一般也不是。AH25 §11 原本要求散度自由的 Schwartz 测试 η，因此不能直接把 η 写成 φ。

对一个固定的 \(\phi\in C_c^\infty(\mathbb R^3;\mathbb R^3)\)，令 \(\eta=\mathbb P\phi\)。定义

\[
\mathscr L_\phi(h,k)=-\int(h\otimes k):\nabla(\mathbb P\phi)\,dx.
\tag{1}
\]

它是 \(h,k\in\mathcal H\) 上的真实有界双线性形式，且

\[
|\mathscr L_\phi(h,k)|\le K_\phi\|h\|_2\|k\|_2,
\quad K_\phi:=\|\nabla\mathbb P\phi\|_{L^\infty}<\infty.
\tag{2}
\]

此处矩阵范数可取 Frobenius 范数。固定光滑紧支撑测试的有限性，可由 Fourier 表示核对：Leray 符号 \(P(\xi)=I-\xi\otimes\xi/|\xi|^2\) 有界，\(|\xi|\widehat\phi(\xi)\) 可积，故 \(K_\phi\le C_{FT}\int|\xi||\widehat\phi(\xi)|d\xi\)。这不是声称 Leray 在一般 W¹,∞ 上有统一有界性，更不是已取得与 n 无关的 K。

对有限张量和将(2)逐项相加，再取 projective norm 下确界，\(\mathscr L_\phi\) 唯一延拓到 \(\mathcal X^*\)，范数不超过 K。由分布的 Leray 自伴性及分部积分，

\[
\boxed{\langle\mathbb P\nabla\!\cdot(v\otimes v),\phi\rangle
=\mathscr L_\phi[v\otimes v].}
\tag{3}
\]

这不是在任意 L² 双空间核上无前件取对角 trace，而是由有界双线性形式定义 projective-tensor 泛函。

**目录边界。** \(\mathbb P\phi\) 一般不再紧支撑，也不自动是 Schwartz；有界梯度只保证这里的 ambient 泛函存在。它是否属于预先指定的 native family，仍是必须证明的 catalogue/bonding 义务。不能用“泛函已经存在”自动扩大消费者目录。

### 3.2 时间积分的实际 work 也可精确回拉

固定一个预终止父轨迹 v，固定其时间区间 \([t_0,t_1]\)，取 \(r\le t_0\)。令实际测试族 \(\phi_t\) 及系数 a(t) 满足：每条 scalar pairing 可测且

\[
\int_{t_0}^{t_1}|a(t)|K_{\phi_t}\,dt<\infty.
\]

定义一个有界双线性形式

\[
\mathcal T_r(h,k)=\int_{t_0}^{t_1}a(t)
\mathscr L_{\phi_t}(U_v(t,r)h,U_v(t,r)k)\,dt.
\tag{4}
\]

由(2)和收缩，\(\|\mathcal T_r\|_{\mathcal X^*}\le\int|a|K_{\phi_t}\)。再令 \(h=k=v(r)\)，得到真实函数积分恒等式

\[
\boxed{\int_{t_0}^{t_1}a(t)\langle Q_v(t),\phi_t\rangle dt
=\mathcal T_r[v(r)\otimes v(r)].}
\tag{5}
\]

该构造通过 scalar pairing 定义，无需未经证明地假设 adjoint 族在 \(\mathcal X^*\) 中 Bochner 范数可积。也不要求正 work，不消除 signed cancellation。

若 φ 从 v 的实际 work 测试生成，(4)中的 parent 与测试必须先一并冻结；改变父轨迹时不可仍把同一个测试算作自动保留的共同消费者。这是同父 provenance，不是跨父轨迹统一可观测性。

### 3.3 self-similar owner 到物理父轨迹的准确缩放

AH131 的 V 是 owner-clean 坐标场；不能不经转换就把它直接放入物理 U_v。若实际标签给出

\[
x=b(s)+\lambda(s)y,\quad t=t(s),\quad t'(s)>0,\quad
V(s,y)=\lambda(s)v(t(s),b(s)+\lambda(s)y),
\]

则 Leray 的平移／正 dilation 协变给
\(Q_V(s,y)=\lambda(s)^3Q_v(t,x)\)。对实际测试 φ_s，定义
\(\Phi_t(x)=\phi_s((x-b(s))/\lambda(s))\)，空间换元给

\[
\langle Q_V(s),\phi_s\rangle_{dy}=\langle Q_v(t),\Phi_t\rangle_{dx}.
\]

因此 \(2\rho\int\langle Q_V,\phi_s\rangle ds\) 可接入(5)，系数为
\(a(t)=2\rho/t'(s(t))\)。同时

\[
K_{\Phi_t}=\lambda(s)^{-1}K_{\phi_s},\quad
\int|a|K_{\Phi_t}dt=2\rho\int\lambda(s)^{-1}K_{\phi_s}ds.
\tag{6}
\]

同一次空间换元还给出 \(\|V(s)\|_2^2=\lambda(s)^{-1}\|v(t(s))\|_2^2\)。这解释了逆长度能量因子的来源；只有实际记录的 \(\ell=\lambda\) 绑定成立时，才可识别为原文的 \(E_0/\ell\)。这里 λ、b、t 和有限能量 owner 必须来自实际记录，不是事后可自由指定的参数。上述恒等式展示了回拉的尺度成本，并不提供统一 norm／payment margin。

只将二次 leg Q 接入(5)，不把 \(R^{src}=Q-d^*\cdot\nabla V\) 的输运减项或 address flux 冒充纯 quadratic token。它们继续使用 [work 审查](ah131-133-work-ownership-audit.md) 中明确区分的配对。

## 4. AH25 §15 的量词错误及修正版

原文 §14 定义 \(b=\operatorname{dist}_{\mathcal X^*}(\Theta,\mathfrak N)\)，其中 native family \(\mathfrak N\) 已预先固定。§15 随后对一个候选 native 测试 L 使用
\(|(\Theta-L)(T)|\le b\|T\|\)。**对任意候选 L，这不成立。** 下确界距离是所有候选 norm error 的下界，不是任一候选的上界。

正确写法是

\[
|(\Theta-L)(T)|\le\|\Theta-L\|\,\|T\|\quad\text{对每个指定 L},
\tag{7}
\]

或对任意 \(\varepsilon>0\)，选择满足
\(\|\Theta-L_\varepsilon\|<b+\varepsilon\) 的 ε-optimal native 测试，得到

\[
|(\Theta-L_\varepsilon)(T)|\le(b+\varepsilon)\|T\|.
\tag{8}
\]

这里还假定 native family 非空且距离有限，不默认最近点存在。若 \(\|T\|\le E_0/\ell\)，则 \(b=o(\ell)\) 配合选择 \(\varepsilon=o(\ell)\)，足以得到某个 native 近似的 token error 为 o(1)。

**第二项修订。** 从这个上界不能推出：对一条实际二次 pair 的 token error 趋零，必有 b=o(ℓ)。例如在 \(\mathbb R^2\) 的 projective pair space 上，取
\(F(h,k)=h_1k_2-h_2k_1\)、native family={0}。则 \(\|F\|=1\)，距离为1，但 F(v,v)=0 对所有 v 成立。这是明确的泛函量词反例，不是 NS realization，也不宣称它属于实际 AH native catalogue。

若 \(E_0>0,\ell>0\)，且要求的是整个 \(\mathcal X\) norm ball 上的最坏误差，则有

\[
\inf_{L\in\mathfrak N}\sup_{\|T\|\le E_0/\ell}|(\Theta-L)(T)|=E_0b/\ell.
\tag{9}
\]

在这个更强的 uniform worst-case 消费者中，b=o(ℓ) 才是准确的等价条件。实际正二次 pairs 是更小的集合，不能不证明 norming/coercivity 就交换这些量词。因此保留原文的 inverse-scale **充分预算条件**，撤回它对单条实际 pair 的未经证明必要性解释；不据此改变当前消费者。

这两项修订不推翻 §9–12 的 exact provenance identity，也不证明 native bonding 不可能。它们限制的是 §15 的候选选择与结论强度。

## 5. 对当前跨记录目标的实际增量

已取得并核对 AH25 的实际 projective domain、对偶测试和同父传递；(1)–(6)给出了光滑 cutoff quadratic work 接入该 ambient pair space 的明确条件、真实积分回拉和尺度系数，不再停留于“有 two-copy provenance”一句话。

仍未支付：实际 AH131 记录的完整 λ/b/t/owner adapter 与 \(\int|a|K\) 控制；最佳输运 d* 的具体优化域／度量；投影 work 测试属于预先 native family 的证明；统一 native bonding 与 dual efficiency；source atoms/replay quotient、Ξ rate 权重和 fresh-carrier／Hall joint payment。

本轮初始检索时，同仓库 PR #16 正在处理 finite Hall capacity，整合前已经合入。本文已读取 [有限 Hall 容量](finite-hall-capacity-20261128.md) 及 Ξ v0.4 的相关消费者与适用边界，不重复该工作、不修改其 allocation 条件；provenance 的精确回拉不是某族 payment regions 已满足 Hall cuts 的证据。当前主子目标以 STATUS 的 `XI-FIRST-SINGULAR-HALL-MARGIN-01` 为准。

BRK state／contract／frontier 已刷新，head 同为 `945c0429521d99cc33b9e1b22ea51b3ea9e52d7ba4ad25ea9816d952790feda9`。未提交新 Lean 任务、没有新证书、没有数值实验、没有 core 写入或债务结清。本篇为手工解析且有明确演化／查询前件，不是完整 AH25 或 AH131 的形式化验收。

下一项恢复对象不再是 AH25：它已经取得。接续应固定实际 AH131 work query、最佳输运及其物理 chart，逐项验证(1)–(6)的前件并修正 native-bonding 量词。没有这些对象，不把 ambient query extension 当成新增消费者，也不自动生成可计数原子或重开普通 packing。
